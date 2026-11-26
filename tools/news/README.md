# Sony NEWS-OS 2.11 compilers

The PS1 BIOS compiler is MIPS compilers 2.11 as shipped with Sony NEWS-OS 4.2.1R (disc
"RELEASE_421A_RD", 1993-06-30, package CC.211). Unpatched, it builds the whole ROM byte-exact.

Setup (the disc image is not in the repo):

    mkdir -p ref/newsos && 7zz x -oref/newsos "ref/Sony NEWS-OS 4.2.1R.7z"
    7zz e -oref/newsos "ref/newsos/Sony NEWS-OS 4.2.1R/newsos4.2.1Rad.iso" CC.211
    7zz e -oref/newsos "ref/newsos/Sony NEWS-OS 4.2.1R/newsos4.2.1Rad.iso" MAN
    # only for the emulator fallback (tools/irix4cc):
    mkdir -p ref/newsos/cc211 && uncompress -c < ref/newsos/CC.211 | tar -xf - -C ref/newsos/cc211

`ninja` builds newscc (`newscc/`, the native recompilation of the whole CC.211 package) into
build/newscc from ref/newsos/CC.211 and ref/newsos/MAN, and builds the ROM with its cc and ld
(default `--toolchain news`). `tools/news/cc211` is a cc front door: native
tools when built, else the originals in tools/irix4cc with `IRIX4_OS=newsos` (4.3BSD system
calls: wait4 on 7, BSD stat/open flags, getpagesize, dup2, ...).

Flags: `-O2 -G 0`; ccom's chars are signed by default, so files the BIOS built with unsigned
chars need `-unsigned` (configure adds it to every file cflags.yaml doesn't mark `-signed`).
uopt 2.11 has no `-do_opt_saved_regs`: its default already matches the ROM.
