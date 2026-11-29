#!/usr/bin/env python3
"""Check that a NON_MATCHING build's code still fits the ROM's layout, before linking it.

    tools/nmfit.py FIT.json OBJECT...

configure.py --non-matching writes FIT.json for each linked segment: the segment's text and data
addresses and, for each C object, its place in the ROM and the ROM addresses of its symbols. The
build keeps the ROM's layout (data and .bss at fixed addresses: other code reaches them by
absolute address), so the C drafts of the NON_MATCHING functions must not make the code (.text)
bigger than the ROM's in total. Prints the spare bytes; when the code doesn't fit (or has under 64 bytes
to spare), lists the functions whose drafts are larger than the ROM's, and exits 1 if it doesn't
fit, so ninja stops before ld's "Output sections overlap".
"""
import json
import os
import subprocess
import sys

TOOLS = "build/newscc/usr/bin"
ENV = dict(os.environ, NEWSCC_TIME="0")


def sections(obj):
    out = subprocess.run([f"{TOOLS}/size2.11", "-A", obj], capture_output=True, text=True, env=ENV).stdout
    return {p[0]: int(p[1]) for p in (l.split() for l in out.splitlines()) if len(p) >= 2 and p[0].startswith(".")}


def text_symbols(obj):
    """{name: offset} of the object's text symbols"""
    out = subprocess.run([f"{TOOLS}/nm2.11", "-n", obj], capture_output=True, text=True, env=ENV).stdout
    return {p[2]: int(p[0], 16) for p in (l.split() for l in out.splitlines()) if len(p) == 3 and p[1] in "Tt"}


def sizes(starts, end):
    """{name: size} from {name: start} and the end of the last one"""
    order = sorted(starts.items(), key=lambda kv: kv[1])
    return {n: (order[i + 1][1] if i + 1 < len(order) else end) - a for i, (n, a) in enumerate(order)}


def main():
    fit = json.load(open(sys.argv[1]))
    objs = sys.argv[2:]
    budget = ((fit["data"] + 15) & ~15) - fit["text"]   # (ld rounds -D up to 16 bytes)
    used = sum(s.get(".text", 0) for s in map(sections, objs))    # (.rdata goes after -D, with the data)
    spare = budget - used
    seg = fit["segment"]
    if spare >= 64:
        print(f"{seg}: NON_MATCHING drafts fit, {spare} bytes to spare")
        return
    grown, misordered = [], []
    for o in fit["objects"]:
        if not os.path.exists(o["obj"]):
            continue
        draft = text_symbols(o["obj"])
        rom = {n: a for n, a in o["syms"].items() if n in draft}
        if not rom:
            continue
        tsize = sections(o["obj"]).get(".text", 0)
        if sorted(rom, key=rom.get) != sorted(rom, key=draft.get):
            # the symbol file orders this object's functions differently from the C (a misnamed
            # symbol): per-function sizes would be wrong, so give the object's growth instead
            misordered.append(o["obj"])
            if tsize > o["hi"] - o["lo"]:
                grown.append((tsize - (o["hi"] - o["lo"]), "(whole object)", o["obj"]))
            continue
        dsz = sizes({n: draft[n] for n in rom}, tsize)
        rsz = sizes(rom, o["hi"])
        grown += [(dsz[n] - rsz[n], n, o["obj"]) for n in rom if dsz[n] > rsz[n]]
    for obj in misordered:
        print(f"{seg}: {obj}: the symbol file's function order differs from the C's (a misnamed symbol?)",
              file=sys.stderr)
    if spare >= 0 and not grown:
        print(f"{seg}: NON_MATCHING drafts fit, {spare} bytes to spare")
        return
    head = (f"{seg}: NON_MATCHING drafts are {-spare} bytes larger than the ROM's code" if spare < 0 else
            f"{seg}: NON_MATCHING drafts fit, but only {spare} bytes to spare")
    print(head + (" (data and .bss stay at the ROM's addresses, so the code cannot grow);"
                  " drafts larger than the ROM's function:" if grown else ""), file=sys.stderr)
    for d, n, obj in sorted(grown, reverse=True):
        print(f"  {d:+6d}  {n}  ({obj})", file=sys.stderr)
    if spare < 0:
        sys.exit(1)


if __name__ == "__main__":
    main()
