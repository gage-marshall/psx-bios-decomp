# Sony NEWS-OS 2.11 compilers

The PS1 BIOS compiler is MIPS compilers 2.11 as shipped with Sony NEWS-OS 4.2.1R (disc
"RELEASE_421A_RD", 1993-06-30, package CC.211). Unpatched, it builds the whole ROM byte-exact.

Setup (the disc image is not in the repo):

    mkdir -p ref/newsos && 7zz x -oref/newsos "ref/Sony NEWS-OS 4.2.1R.7z"
    7zz e -oref/newsos "ref/newsos/Sony NEWS-OS 4.2.1R/newsos4.2.1Rad.iso" CC.211
    mkdir -p ref/newsos/cc211 && uncompress -c < ref/newsos/CC.211 | tar -xf - -C ref/newsos/cc211

`ninja` statically recompiles the driver, cpp, ccom, uopt, ugen, as0, as1 and ld 2.11 into
build/news-native (tools/recomp/build.py --os newsos) and builds the ROM with them (default
`--toolchain news`, linking with ld 2.11 too). `tools/news/cc211` is a cc front door: native
tools when built, else the originals in tools/irix4cc with `IRIX4_OS=newsos` (4.3BSD system
calls: wait4 on 7, BSD stat/open flags, getpagesize, dup2, ...).

Flags: `-O2 -G 0`; ccom's chars are signed by default, so files the BIOS built with unsigned
chars need `-unsigned` (configure adds it to every file cflags.yaml doesn't mark `-signed`).
uopt 2.11 has no `-do_opt_saved_regs`: its default already matches the ROM.
