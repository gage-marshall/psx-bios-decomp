# recomp: MIPS compilers 2.10 (IRIX 4), statically recompiled to native code

The PlayStation BIOS compiler itself, Sony NEWS-OS's MIPS compilers 2.11, has its own
self-contained recompilation in `newscc/`. This directory is the IRIX 2.10 stand-in
(`--toolchain native`).

Translates the IRIX 4 binaries of the MIPS compilers 2.10 (IDO 4.0): `cc` driver, `cpp`,
`acpp`, `accom`, `uopt`, `ugen`, `as0`, `as1` and `ld`. Each becomes portable C that the host
compiler builds into a native executable. `tools/irix4cc` (the emulator) is the reference: the
native tools must produce byte-identical output.

```sh
tools/recomp/build.py --root ref/irix4-root --out build/irix4-native   # ~40 s, 8 cores
IRIX4_ROOT=$PWD/ref/irix4-root build/irix4-native/usr/lib/driver -c -EL -O2 -G 0 foo.c
```

`./configure.py` (default `--toolchain native`) does this automatically as part of `ninja`.

## Verification
- **Whole BIOS build:** all 215 outputs (every object, all three linked segments and their
  images) are byte-identical between the native tools and irix4cc. Both reproduce the ROM's SHA1.
- **Hosts:** macOS arm64 (clang) and Linux x86-64 (GCC 13, musl) produce identical objects.
- **Speed:** a full ROM build takes about 1.3 s natively versus about 6 s under irix4cc.

## Design
- **Everything is recompiled, including `/lib/libc_s`.** The 2.10 tools call libc through
  `libc_s`'s fixed jump table, and some also make system calls directly. Translating libc too
  avoids an IRIX libc ABI layer; only system calls are native (`runtime.c`, a C port of
  irix4cc's syscall layer).
- **Processes are real.** Guest file descriptors are host descriptors and `fork`/`exec`/`wait`
  are host calls, so the 1992 driver runs the other recompiled stages itself. `exec("/usr/lib/x")`
  runs `$IRIX4_NATIVE/usr/lib/x`.
- **Memory:** the 32-bit guest address space is a 4 GiB host reservation. Words are stored in
  host order; bytes use `addr ^ 3` and halfwords `addr ^ 2` (big-endian guest on a
  little-endian host).
- **Control flow:** each discovered function is `uint32_t f_X(uint32_t pc)`, enterable at its
  entry or any resume point (return addresses, jump-table targets, code pointers found in data
  or built by `lui`/`addiu`). `jr ra` returns the target. After every call the caller checks it
  got its own return address back; otherwise it jumps to the target if that's one of its resume
  points, or returns it upward. So `longjmp`, tail jumps and computed jumps need no special cases.
- Delay slots are executed inline, after the branch condition has been captured.

## Environment
| Variable | Meaning |
|---|---|
| `IRIX4_ROOT` | sysroot for guest `/usr`, `/lib`, `/bin` (headers, libraries) |
| `IRIX4_NATIVE` | where the native tools live (default: derived from `argv[0]`) |
| `IRIX4_TMP` | guest `/tmp`; a private directory is created and removed if unset |
| `IRIX4_TIME` | fixed `time()` value, for reproducible object timestamps |

## Limitations
- POSIX hosts only (`mmap`, `fork`, `execve`). Windows would need WSL, or a port to
  `VirtualAlloc` plus spawn-style process creation for the driver.
- Little-endian hosts only (the word-swapped memory layout).
- Building needs the original binaries (`tools/irix4cc/mksysroot.py`) plus Python with rabbitizer
  (no Unicorn: the ECOFF loader is the dependency-free `tools/sgi/ecoff.py`).
