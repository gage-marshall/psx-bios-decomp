#!/usr/bin/env python3
"""Try alternative bodies for one function: tools/decomp/try.py file.c asm.s func variants.py
variants.py defines VARIANTS = {"name": "full C function text", ...}."""
import re, subprocess, sys, os, runpy
src, asm, func, vfile = sys.argv[1:5]
text = open(src).read()
m = re.search(r'^[^\n]*\b' + func + r'\s*\([^\n]*\)\s*\n\{.*?^\}\n', text, re.S | re.M)
if not m:
    sys.exit(f"{func} not found in {src}")
tmp = os.path.join("build/check", "try_" + os.path.basename(src))
for name, body in runpy.run_path(vfile)["VARIANTS"].items():
    open(tmp, "w").write(text[:m.start()] + body.strip("\n") + "\n" + text[m.end():])
    out = subprocess.run([sys.executable, "tools/check.py", "--cflags", os.environ.get("TRY_CFLAGS", "-O2 -G 0 -Wo,-do_opt_saved_regs"), tmp, asm], capture_output=True, text=True).stdout
    line = next((l for l in out.splitlines()
                 if len(l.split()) > 1 and l.split()[1].rstrip(":") == func), "?")
    print(f"{name:20} {line.strip()}")
