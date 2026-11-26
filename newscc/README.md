# newscc: Sony NEWS-OS MIPS compilers 2.11, natively recompiled

`newscc` turns the C compiler suite of **Sony NEWS-OS 4.2.1R** (1993), *MIPS compilers 2.11*
for Sony's NEWS MIPS workstations, into native programs for modern macOS and Linux. It is a
static recompilation: each original MIPS executable is translated to C and compiled for the
host, so the 1993 compiler runs unmodified, behaves exactly as it did on a NEWS workstation, and
produces byte-identical output.

This is the compiler Sony built the PlayStation BIOS with: unpatched, newscc rebuilds the
SCPH-5501 BIOS ROM byte for byte (see the scph5501 project's `docs/toolchain.md`).

## What's in a build

`mkdist.py` reads two packages from the NEWS-OS 4.2.1R distribution disc and produces an
install prefix laid out like NEWS-OS:

| Path | Contents |
|---|---|
| `usr/bin/` | `cc`, `cc2.11`, `as2.11`, `ld2.11`, `ar2.11`, `nm2.11`, `size2.11`, `strip2.11`, `dis2.11`, `odump2.11`, ... (the package's own links) |
| `usr/lib/cmplrs/cc2.11/` | the compiler passes: `driver`, `cpp`, `ccom`, `uopt`, `ugen`, `as0`, `as1`, `ld`, `umerge`, `ujoin`, `uld`, `usplit`, `btou`, `utob`, `cord`, `ftoc`, `pixie`, `prof`, `lint1`/`lint2`, ... |
| `usr/include/`, `usr/lib/*.a`, `crt0.o` | NEWS-OS headers, libraries and startup files, as shipped (MIPS objects for linking) |
| `usr/man/man1/` | the tools' original manual pages (`cc.1`, `as.1`, `ld.1`, ...) from the MAN package |

Every MIPS executable is native; everything else is copied from the disc unchanged.

```sh
python3 mkdist.py --cc CC.211 --man MAN --out /opt/newscc     # ~30 s on 8 cores
/opt/newscc/usr/bin/cc -c -O2 hello.c                          # big-endian, as on NEWS
/opt/newscc/usr/bin/cc -c -EL -O2 -G 0 foo.c                   # little-endian (e.g. PlayStation)
/opt/newscc/usr/bin/dis2.11 foo.o
man -M /opt/newscc/usr/man cc
```

`CC.211` and `MAN` are the compress'd tar files at the root of the disc (volume set
`RELEASE_421A_RD`); an already extracted directory works too. Requirements: Python 3 with
`rabbitizer` (`pip install rabbitizer`), a C compiler (`$CC`, default `cc`), `tar` and
`uncompress` or `gzip`.

## Using it

The programs find their prefix from their own location: no configuration. Optional environment:

| Variable | Meaning |
|---|---|
| `NEWSCC_TIME` | fixed clock value (e.g. `0`) so objects carry a reproducible timestamp |
| `NEWSCC_TMP` | host directory to use as the compiler's `/tmp` (default: a private one) |
| `NEWSCC_PREFIX` | override the prefix |
| `NEWSCC_TRACE` | report system calls the runtime doesn't implement |

Guest paths under `/usr`, `/lib` and `/bin` resolve into the prefix; other paths (your sources,
`-I` directories, outputs) are host paths as given.

## How it works

- `recomp.py` translates a big-endian MIPS I ECOFF executable, statically linked NEWS-OS libc
  included, into portable C: one C function per discovered function, enterable at any resume
  point, delay slots inline. Words in `.text` that aren't executable code (NEWS-OS libc keeps
  tables there) become traps that report themselves if ever reached.
- `runtime.c` provides guest memory (a 4 GiB reservation, words in host order with byte/halfword
  address swizzling), the loader, dispatch, and the 4.3BSD system calls the tools use (`wait4`,
  BSD `stat` and `open` flags, `getpagesize`, `dup2`, `writev`, ...). File descriptors, `fork`,
  `exec` and `wait` are the host's, so the 1993 driver runs the other recompiled passes itself.
- `ecoff.py` is a dependency-free ECOFF reader.

## Status

- Verified: the driver, cpp, ccom, uopt, ugen, as0, as1 and ld rebuild the PlayStation BIOS
  byte-exact, and agree with the original binaries run in an emulator; ar, nm, size, dis and
  strip work on the objects they produce.
- Built but not exercised: `pixie`, `prof`, `cord`, `ftoc`, `lint`, `mkshlib`, `ppu`, the
  u-code tools beyond the `cc -O2` path. `dbx` and `gcore` (in `usr/arch/`) need `ptrace` and
  are not expected to work.
- Hosts: little-endian POSIX (macOS arm64 tested; Linux x86-64 expected).
