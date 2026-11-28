# irix4cc

Runs the IRIX 4 **MIPS compilers 2.10** (IRIS Development Option 4.0, 1991–92) on a modern
host. This is the compiler generation that built the PS1 BIOS: its assembler still encodes
`move` as `addu` (3.x and every later IDO use `or`).

```sh
tools/irix4cc/irix4cc cc -c -EL -O2 -G 0 -Iinclude -o foo.o foo.c
tools/irix4cc/irix4cc --trace cc ...           # log every system call and exec
tools/irix4cc/irix4cc /usr/lib/uopt ...        # run any single IRIX 4 binary
```

Output is a MIPS ECOFF object: little-endian code, with headers in the host's (big-endian)
byte order, exactly as the original toolchain wrote it on an SGI. `tools/match.py` reads it directly.

## Setup: build the sysroot from your own discs

Nothing from SGI ships with this project.

```sh
tools/irix4cc/mksysroot.py --ido  "IRIS Development Option 4.0 812-0017-001.iso" \
                           --irix "IRIX 4.0.2 (February 1992).iso" \
                           --out  ref/irix4-root
```

- **IDO 4.0** provides `cc` (driver), `acpp`/`accom`, `uopt`, `ugen`, `as1`, `ld`, libraries and headers.
- **IRIX 4.0.x base OS** provides `/lib/libc_s`, the static shared C library that the
  compiler binaries are linked against.

The script checks the code-generating binaries against a SHA1 manifest. Set
`IRIX4_ROOT` to use a sysroot somewhere other than `ref/irix4-root`.

## How it works

- `irix4cc.py` loads the big-endian ECOFF executable plus `/lib/libc_s` (at its fixed
  address, `0x0F801000`) into a Unicorn MIPS32 CPU and implements the ~40 SVR3/IRIX system
  calls the tools use (`SYS_*` numbers + 1000).
- **fork + exec:** the `cc` driver forks and execs each stage. The parent is snapshotted
  at `fork`, the exec'd program runs to completion in a fresh CPU, then the parent resumes
  with the child's exit status for `wait`. Children run between emulation slices because
  Unicorn can't nest `emu_start`.
- **Paths:** `/usr`, `/lib`, `/bin`, `/tmp` map into the sysroot. Every other path (relative
  or host-absolute) passes through unchanged.

### ABI details that matter
- The kernel only writes `v1` for two-value calls (fork, wait, getpid…). libc depends on
  it surviving otherwise; for example, `sbrk` keeps the old break in `v1`.
- Errors are reported with `a3 = 1` and errno in `v0`.
- Unicorn reports PC already *past* the `syscall` instruction.

### Unicorn workaround
Unicorn 2.1.x leaks a TCG temporary per translated MIPS instruction, so a straight-line
block of about 500 instructions crashes the host process (reproduced on arm64 and x86-64).
`uopt` has such runs in its table initialisers. The loader finds straight-line runs of 256
or more instructions and cuts them every 200 with Unicorn "exits". A one-instruction code
hook records where execution stopped, because PC isn't reliable after an exit.

## Other MIPS systems

`IRIX4_OS=newsos` (Sony NEWS-OS 4.x), `IRIX4_OS=osf1` (DEC OSF/1 1.x, little-endian) and
`IRIX4_OS=riscos5` (MIPS RISC/os 5.x SVR3 binaries: its struct stat; syscall 169 is fcntl).

RISC/os 5.01's MIPS compilers 3.11 are SVR4-style dynamically linked ECOFF (`.dynamic`,
`.liblist`, quickstarted). Instead of running `/lib/rld`, the loader maps the libraries at their
fixed addresses (searched under `<root>/svr3/lib`, `<root>/svr3/lib/cmplrs/cc`, ...), fills
undefined GOT entries and R_MIPS_REL32 words that are still 0 (libc's `_curbrk = _end`), applies
the conflict lists (`_iob`, `exit`, ...), stubs `_rld_new_interface`, and sets GOT[0] so crt1
skips loading rld. Sysroot: `usr/lib/cmplrs/cc3.11/<pass>` (names without the `3.11` suffix),
`usr/lib/cmplrs/driver -> cc3.11` (the driver finds its passes under /usr/lib/cmplrs/<argv0>),
`svr3/lib/{libc.so,libbsd.so}`, `svr3/lib/cmplrs/cc/libmld.so` (from the 5.01 root package,
ro501pk_2_subpkg1). Then `irix4cc /usr/lib/cmplrs/cc3.11/driver -c -O1 -G 0 -EL foo.c` works.

## Status / roadmap
- Verified: the full `cc` pipeline (acpp → accom → uopt → ugen → as1) produces objects that
  match the PS1 BIOS byte-for-byte (`bcopy`, `bzero`, `bcmp`).
- The whole BIOS builds with it: 2.10 `cc` for C, `as0`/`as1` for converted asm and IRIX 4 `ld`
  for each segment reproduce the ROM's SHA1 (about 6 s on 8 cores).
- `as1` limits found along the way (all are 256-entry tables): procedures per file, labels per
  procedure, and `.word`s following a real instruction. `tools/asm2mips.py` stays under all three.
- Portability: the native toolchain is `tools/recomp` (static recompilation). irix4cc stays
  as the reference that the recompiled tools are checked against.
