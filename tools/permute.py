#!/usr/bin/env python3
"""Set up (and optionally run) decomp-permuter for one function.

    tools/permute.py wip/rom/string.c asm/rom/text_3190.s strpbrk --cflags "-O2 -G 0 -Wo,-do_opt_saved_regs -signed"
    tools/permute.py ... --run [-- permuter args, e.g. -j8 --stop-on-zero]

Creates build/permute/<func>/ with:
  base.c       the C file preprocessed (host cpp) and stripped to the one function
  target.o     the function's splat asm assembled by GNU as (ELF; symbols/relocs by name)
  compile.sh   BIOS toolchain driver (build/bios-native) -> tools/ecoff2elf.py (ELF for objdump)
  settings.toml
Score 0 means the compiled function matches the ROM.
"""
import argparse
import os
import re
import shutil
import stat
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PERMUTER = os.path.join(ROOT, "tools/decomp-permuter")


def extract_asm(asm_path, func):
    lines = open(asm_path).read().splitlines()
    out, inside = [], False
    for line in lines:
        if re.match(rf"^glabel {re.escape(func)}\b", line):
            inside = True
        if inside:
            out.append(line)
        if inside and re.match(rf"^endlabel {re.escape(func)}\b", line):
            break
    if not out:
        sys.exit(f"{func} not found in {asm_path}")
    head = ['.include "macro.inc"', ".set noat", ".set noreorder", '.section .text, "ax"']
    return "\n".join(head + out) + "\n"


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("c_file")
    ap.add_argument("asm_file")
    ap.add_argument("func")
    ap.add_argument("--cflags", default="-O2 -G 0 -Wo,-do_opt_saved_regs")
    ap.add_argument("--run", action="store_true")
    ap.add_argument("permuter_args", nargs=argparse.REMAINDER)
    a = ap.parse_args()

    d = os.path.join(ROOT, "build/permute", a.func)
    shutil.rmtree(d, ignore_errors=True)
    os.makedirs(d)

    # base.c: preprocess our headers in, then keep only the target function's body
    pre = subprocess.run(["cc", "-E", "-P", "-nostdinc", f"-I{ROOT}/include", "-x", "c", a.c_file],
                         capture_output=True, text=True, check=True).stdout
    base = os.path.join(d, "base.c")
    open(base, "w").write(pre)
    subprocess.run([sys.executable, os.path.join(PERMUTER, "strip_other_fns.py"), base, a.func], check=True)

    # target.o
    ts = os.path.join(d, "target.s")
    open(ts, "w").write(extract_asm(a.asm_file, a.func))
    subprocess.run(["mipsel-linux-gnu-as", "-EL", "-march=r3000", "-mtune=r3000", "-no-pad-sections", "-G0",
                    f"-I{ROOT}/include", "-o", os.path.join(d, "target.o"), ts], check=True)

    # compile.sh: invoked as ./compile.sh input.c -o output.o
    cs = os.path.join(d, "compile.sh")
    open(cs, "w").write(f"""#!/bin/sh
set -e
TMP=$(mktemp -t permute.XXXXXX)
IRIX4_ROOT={ROOT}/ref/irix4-root IRIX4_TIME=0 IRIX4_NATIVE={ROOT}/build/bios-native {ROOT}/build/bios-native/usr/lib/driver -c -EL {a.cflags} -w \\
    -I{ROOT}/include -o "$TMP.o" "$1"
python3 {ROOT}/tools/ecoff2elf.py "$TMP.o" "$3"
rm -f "$TMP" "$TMP.o"
""")
    os.chmod(cs, os.stat(cs).st_mode | stat.S_IEXEC)

    open(os.path.join(d, "settings.toml"), "w").write(
        f'func_name = "{a.func}"\ncompiler_type = "ido"\n'
        f'objdump_command = "mipsel-linux-gnu-objdump -drz -m mips:3000"\n')
    print(f"set up {d}")
    if a.run:
        args = a.permuter_args[1:] if a.permuter_args[:1] == ["--"] else a.permuter_args
        os.execv(sys.executable, [sys.executable, os.path.join(PERMUTER, "permuter.py"), d] + args)


if __name__ == "__main__":
    main()
