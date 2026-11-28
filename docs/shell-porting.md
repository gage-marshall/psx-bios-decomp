# Porting the shell to another BIOS

How the US v2.1/v2.2 shell (`bios/shell/us21`, commit 4e819a6) was brought into the shared
sources; the same steps work for the other shells. Every BIOS's ROM code and kernel already build
from source; a derived BIOS's shell is a binary piece until it gets a description here.

## 1. Set up the shell description

- `configure.py`: add the BIOSes that share the shell to `SHELLS` (`"scph3500": "jp21"`, ...).
  BIOSes share a shell when their shell bytes are identical (`tools/shell/assets.py --all` lists
  them together in its manifest).
- `include/version.h`: a `SHELL_<ID>` macro defined for those BIOS IDs (`BIOS_<ID>` macros: see
  configure.py's `DERIVED` keys, upper-cased).
- `bios/shell/<id>/`:
  - `shell.yaml`: to start, one listing and one data piece, then the font as a binary:
    ```
    - name: shell
      type: code
      start: 0x18000
      vram: 0x80030000
      bss_size: 0
      subsegments:
        - [0x18000, asm, <id>/shell/all]
        - [<code end>, data, <id>/shell/data]
    - [0x64000, bin, fonts]
    ```
    The code end is the end of the last BIOS call stub (`li t2,0xA0/B0/C0; jr t2; li t1,n`).
  - `symbol_addrs.txt`: a comment line to start.
  - `bss.yaml`: `shell: {vram: 0x8007C000, end: 0x800DFFB0, owners: []}` to start (fixed in step 3).
- `./configure.py --bios <one of them> --split && ninja -f build/<bios>/build.ninja`: must say OK.

### Packed shells (v4.x)

The v4.x BIOSes store the shell compressed: at ROM 0x18000 a stub, the packed image, the
decompressor, zeros, then the font. Their shell.yaml says so with `packed: <ROM end>` on the shell
segment (where the next ROM piece starts: 0x64000, 0x66000 for v4.0J). configure then writes
`build/<bios>/unpacked.bin` (the ROM with that area replaced by the unpacked shell,
tools/shell/unpack.py) and splits that instead of the ROM: offsets in shell.yaml, xmap and
splicecc are in the unpacked image, the shell at 0x18000 as usual, and the font piece starts right
after the shell (`- [0x18000 + unpacked size, bin, fonts]`; configure checks it). The build links
build/<bios>/shell.bin as for any shell, packs it (tools/shell/pack.py, the original tool's
rules), assembles src/shellpack/stub.s and decompress.s with the payload size
(build/<bios>/shellsize.h) and lays out the ROM piece (tools/shell/packrom.py).

## 2. Map SCPH-5501's files onto it

```
tools/xmap.py <bios> --segments shell --detail > detail.txt   # per function: found where, or not
tools/xmap.py <bios> --segments shell --data   > data.txt     # each data piece's new place
tools/xmap.py <bios> --segments shell --symbols > syms.txt
tools/xmap.py <bios> --segments shell --bss    > bss.txt
tools/shell/genshell.py detail.txt data.txt pieces.txt <id>
```
  (SCPH-5903's shell is at ROM 0x80000: give genshell.py the shell's ROM start as a 5th argument,
  and list the ROM pieces around it in shell.yaml as binaries; see bios/shell/vcd22/shell.yaml.)
- Put pieces.txt into shell.yaml (the full piece list, as SCPH-5501's shell). Fix by hand: the
  first piece starts at 0x18000; sort the libapi stubs by address if their order changed; drop a
  `.data` piece whose file has no data in this shell (two pieces at one address).
- symbol_addrs.txt: syms.txt's lines in the shell range (0x80030000-0x80200000). Short functions
  xmap can't match: place them by their neighbours when the gap equals SCPH-5501's. bss.yaml: the
  owners from bss.txt; vram = right after the shell's .data, end shifted like the owners.
- Shell bss and commons usually move as a whole (us21: -0x40): add SCPH-5501's missing bss names
  and the `D_<address>` names the shell C code uses there, shifted (`link_symbols.txt` for D_ ones).
  The SHA1 check catches a wrong guess; a variable that moved differently shows up as a few words.

- An object ends after its last function's `jr ra` and delay slot (xmap's sizes stop one word
  short): pad that to 16 for the next piece. Zero words (nops) between two functions of one
  file mean an object boundary SCPH-5501 doesn't show (its text happened to end on 16 bytes
  there): split the C file (jp21 found menuinit.c, cdctrl.c, tim.c and libetc/sio.c so; .rdata
  and .data split at the same 16-byte places). Pieces moved to another place in the link order
  (jp21: tim.c after object.c, pad.c before sio.c) get their own entry where they are.
- The shell's data may run past 0x64000 (jp21: to 0x64BF0): the font piece then starts at the
  next 0x2000 (`- [0x66000, bin, fonts]`).

## 3. Build, then fix the differences

```
./configure.py --bios <bios> --update-nonmatching   # run twice if configure.py just changed
ninja -f build/<bios>/build.ninja -k 0              # first: missing symbols ("no address for")
./configure.py --bios <bios>                         # then normal builds
tools/osize.py <bios> shell                          # objects whose size differs from the slot
tools/fdiff.py roms/3.0a_SCPH-5501.bin <addr> roms/<this>.bin <addr> <len>   # what changed
```
- `--update-nonmatching` writes each NON_MATCHING function's code for this shell as
  `src/.../nonmatching/<file>/<func>.<id>.s` (only where it differs from SCPH-5501's): commit them.
- Differences go in the shared C file under `#ifdef SHELL_<ID>` / `#ifndef`, written as the
  original would have been (us21: a call that came later, a pointer advanced once instead of twice,
  a new frame-wait block). Read the function's disassembly; keep the code idiomatic.
- Hand-written assembly with split %hi/%lo words (fixmath.s, libgte/transform.s): per-shell word
  macros at the top of the file.
- A NON_MATCHING marker for one shell only goes inside an `#ifdef SHELL_<ID>` right above the
  function (splicecc skips the preprocessor lines between the comment and the definition).
- Padding at a 16-byte boundary inside a file, or a run of functions found elsewhere, means a
  separate object (cdctrl.c, menuinit.c, tim.c, libetc/sio.c): give it its own piece where the
  shell links it (the US v2.0 shell links tim.c after object.c).
- Check the .data too: a file that includes asset headers, initialised tables or rcsid strings
  may differ (link with a high bss address and compare each data symbol with the symbol file).
  A file's data follows the order of first declaration, `extern` lines included (the European
  v2.0 menudata.c moves menu_console_tim's extern and definition to the end); a static array of
  8 bytes or more is 8-aligned in .bss (the European v2.0 pointer.c's eight corner ints are
  scalars for that reason).
- A shell between two ported ones (eu20 = eu21's European code + us20's v2.0 differences): map
  it with `tools/xmap.py <bios> --from <each> --segments shell --detail/--symbols` and take each
  file's pieces and symbols from the shell it matches; a group macro (SHELL_V20) for what they share.
- Last words that differ: line layout (as1 won't fill a delay slot across source lines: see
  docs/codegen-patterns.md), a variable's address, register allocation. A function that can't be
  matched in a reasonable time: NON_MATCHING for that shell only, with a note.
- Done when `ninja` says `build/<bios>/<bios>.bin: OK` for every BIOS sharing the shell, and
  `tools/buildall.sh` still passes for all 25.

## Rules

- Never post-process compiler output; never commit ROM images or splat output. Data as code
  (C initializers, the asset headers in src/shell/assets/) is source.
- The shell assets are already headers: `src/shell/assets/MANIFEST.txt` says which shell has which
  at what address; include `assets/<name>.h` where SCPH-5501's code includes its counterpart.
- Judge byte-exactness only by ninja's own `.bin: OK` line.
- Delete files only by explicit name (no globs with rm).
