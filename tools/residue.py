#!/usr/bin/env python3
"""Classify what's left in each NON_MATCHING function (src/ + nonmatching.yaml).

For every differing instruction (check.py -d), ignoring relocation placeholders:
  cmp-swap  beq/bne with the two registers exchanged
  regs      same opcode and non-register operands, only register numbers differ
  offset    same opcode and registers, an immediate differs (stack slots, frame size)
  struct    different opcode, or extra/missing instructions
"""
import re, subprocess, sys, yaml

REG = re.compile(r"\$\d+")


def classify(l, r):
    lo, ro = l.split()[0] if l.strip() else "", r.split()[0] if r.strip() else ""
    if not lo or not ro or lo != ro:
        return "struct"
    la, ra = l.split(None, 1)[1] if " " in l.strip() else "", r.split(None, 1)[1] if " " in r.strip() else ""
    if lo == "jal" or (ra.endswith(",0") or ra.endswith("+0x0") or ra.endswith(",+0x0")) and REG.findall(la) == REG.findall(ra):
        return None  # relocation placeholder
    lr, rr = REG.findall(la), REG.findall(ra)
    if REG.sub("R", la) == REG.sub("R", ra):
        if lo in ("beq", "bne") and lr[:2] == rr[1::-1]:
            return "cmp-swap"
        return "regs"
    if lr == rr:
        return "offset"
    return "struct"


def main():
    nm = yaml.safe_load(open("nonmatching.yaml"))["files"]
    only = set(sys.argv[1:])
    for c, v in nm.items():
        src = f"src/{c}.c"
        flags = "-O2 -G 0 " + ("-unsigned" if c == "rom/cdrom" else "-signed")
        funcs = re.findall(r"/\* NON_MATCHING:.*?\*/\n[^\n]*?\b(\w+)\s*\(", open(src).read(), re.S)
        for fn in funcs:
            if only and fn not in only:
                continue
            out = subprocess.run(["python3", "tools/check.py", src, f"asm/{v['asm']}.s", "--cflags", flags,
                                  "-d", fn], capture_output=True, text=True).stdout
            cnt = {}
            for line in out.splitlines():
                if not line.startswith(" ~") and not line.startswith(" +") and not line.startswith(" -"):
                    continue
                body = line[2:].split(None, 1)[1] if len(line[2:].split(None, 1)) > 1 else ""
                l, _, r = body.partition("|")
                k = classify(l.strip(), r.strip()) if line.startswith(" ~") else "struct"
                if k:
                    cnt[k] = cnt.get(k, 0) + 1
            kinds = " ".join(f"{k}={cnt[k]}" for k in ("cmp-swap", "regs", "offset", "struct") if k in cnt)
            print(f"{c:13} {fn:22} {kinds or 'MATCH'}")


if __name__ == "__main__":
    main()
