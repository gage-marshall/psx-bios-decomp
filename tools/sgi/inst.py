#!/usr/bin/env python3
"""Extract files from an IRIX 4.x `inst` distribution (product.idb + .sw archives).

    tools/sgi/inst.py <dist_dir> <product> <outdir> [path-substring ...]

e.g. tools/sgi/inst.py ref/efs-ido4.0 dev ref/ido4.0 usr/lib/
Archive layout: 13-byte header ("im001V400P15\0"), then per file (in idb order): u16 BE path
length, path, then `cmpsize` bytes of Unix compress (.Z) data, or `size`
raw bytes for files stored uncompressed.
"""
import os
import re
import subprocess
import sys


def parse_idb(path):
    entries = []
    for line in open(path, encoding="latin1"):
        parts = line.split()
        if len(parts) < 7 or parts[0] != "f":
            continue
        dst, sub = parts[4], parts[6]
        attrs = dict(re.findall(r"(\w+)\(([^)]*)\)", line))
        entries.append(dict(path=dst, sub=sub, size=int(attrs.get("size", 0)),
                            cmpsize=int(attrs["cmpsize"]) if "cmpsize" in attrs else None,
                            mode=int(parts[1], 8)))
    return entries


def main():
    if len(sys.argv) < 4:
        sys.exit(__doc__)
    dist, product, out = sys.argv[1:4]
    want = sys.argv[4:]
    entries = parse_idb(os.path.join(dist, f"{product}.idb"))
    by_archive = {}
    for e in entries:
        archive = ".".join(e["sub"].split(".")[:2])  # dev.cmplrs_sw.base -> dev.cmplrs_sw
        by_archive.setdefault(archive, []).append(e)
    n = 0
    for archive, files in by_archive.items():
        apath = os.path.join(dist, archive)
        if not os.path.exists(apath):
            continue
        index = {}
        for e in files:  # a path may appear once per machine variant; consume in order
            index.setdefault(e["path"], []).append(e)
        with open(apath, "rb") as f:
            f.read(13)
            while True:
                hdr = f.read(2)
                if len(hdr) < 2:
                    break
                name = f.read(int.from_bytes(hdr, "big")).decode("latin1")
                cands = index.get(name)
                e = cands.pop(0) if cands else None
                if e is None:
                    print(f"warning: {archive}: lost sync at offset {f.tell()}; "
                          f"skipping rest of archive", file=sys.stderr)
                    break
                blob = f.read(e["cmpsize"] if e["cmpsize"] is not None else e["size"])
                if want and not any(w in name for w in want):
                    continue
                if e["cmpsize"] is not None:
                    blob = subprocess.run(["gzip", "-dc"], input=blob,
                                          capture_output=True, check=True).stdout
                if len(blob) != e["size"]:
                    print(f"warning: {name}: size {len(blob)} != {e['size']}; skipped", file=sys.stderr)
                    continue
                dst = os.path.join(out, name)
                os.makedirs(os.path.dirname(dst), exist_ok=True)
                with open(dst, "wb") as o:
                    o.write(blob)
                os.chmod(dst, e["mode"] | 0o200)
                n += 1
    print(f"extracted {n} files to {out}")


if __name__ == "__main__":
    main()
