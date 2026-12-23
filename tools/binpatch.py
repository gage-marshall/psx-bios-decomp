#!/usr/bin/env python3
"""Apply byte patches that the original ROMs themselves carry (run by ninja).

    tools/binpatch.py IN OUT OFFSET:OLD:NEW [OFFSET:OLD:NEW ...]
    (OFFSET in hex; OLD and NEW are hex byte strings of the same length)

Two original images are retail code edited in the binary, leaving code no compiler or assembler
produces: SCPH-5903's run_shell (src/rom/main.c: memcpy immediates) and DTL-H1100's license
checks (src/shell/main.c, src/shell/disccheck.c: instructions overwritten by nops). The build
repeats those edits: each range must hold OLD (what the compiler produced) and becomes NEW.
Anything else is an error, so a patch cannot hide a difference.
The table is configure.py's BIN_PATCHES. This is the only post-processing of compiler output in
the build (README, Rules); do not add to it to make a function "match".
"""
import sys


def main():
    src, dst, patches = sys.argv[1], sys.argv[2], sys.argv[3:]
    data = bytearray(open(src, "rb").read())
    for p in patches:
        off, old, new = p.split(":")
        off, old, new = int(off, 16), bytes.fromhex(old), bytes.fromhex(new)
        if len(old) != len(new):
            sys.exit(f"binpatch: {p}: old and new differ in length")
        if data[off:off + len(old)] != old:
            sys.exit(f"binpatch: {src}+{off:#x} is {data[off:off + len(old)].hex()}, expected {old.hex()} "
                     "(the compiled code changed?)")
        data[off:off + len(new)] = new
    open(dst, "wb").write(data)


if __name__ == "__main__":
    main()
