#!/usr/bin/env python3
"""Apply a byte patch that the original ROM itself carries (run by ninja).

    tools/binpatch.py IN OUT OFFSET:OLD:NEW [OFFSET:OLD:NEW ...]     (all hex)

The one use is SCPH-5903's run_shell (src/rom/main.c): Sony made that ROM by editing bytes of
SCPH-5501's built v2.2 code, which left an instruction pair no compiler or assembler emits for
the new value. The build repeats the edit: each byte must hold OLD (what the compiler produced)
and becomes NEW. Anything else is an error, so the patch cannot hide a difference.
The table is configure.py's BIN_PATCHES. This is the only post-processing of compiler output in
the build (README, Rules); do not add to it to make a function "match".
"""
import sys


def main():
    src, dst, patches = sys.argv[1], sys.argv[2], sys.argv[3:]
    data = bytearray(open(src, "rb").read())
    for p in patches:
        off, old, new = (int(x, 16) for x in p.split(":"))
        if data[off] != old:
            sys.exit(f"binpatch: {src}+{off:#x} is {data[off]:#04x}, expected {old:#04x} (the compiled code changed?)")
        data[off] = new
    open(dst, "wb").write(data)


if __name__ == "__main__":
    main()
