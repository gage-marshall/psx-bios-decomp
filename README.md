# PlayStation BIOS decompilation

A matching decompilation of the PlayStation (PS1) BIOS: one source tree that builds **all 25
known BIOS images** byte for byte, from the DTL-H2000 development board's ROM to the PS one's v4.5,
with the compiler Sony built them with. No ROM is needed to build; each image is checked against
its SHA1.

**Thanks** to [garrettjwilke](https://github.com/garrettjwilke), the first outside contributor,
for sixteen more matching functions, a stack of documented dead ends and tools for checking
matches across all the shells; and to
[shoui520](https://github.com/shoui520), whose matching decompilation of the PSP's PS1 BIOS
([psp2](https://github.com/shoui520/psp2)), built with the same compiler, showed us the source
forms of nine of the last unmatched ROM functions.

![SCPH-5501 built from this source with two images swapped, booting a game in DuckStation](docs/demo.gif)

*Because it is source, it can be changed: SCPH-5501 rebuilt with the boot screen's PlayStation
wordmark and logo model replaced (two assets and one line of `src/shell/intro.c`), booting a
retail game in DuckStation.*

## Build

```sh
python3 -m venv .venv && .venv/bin/pip install pyyaml rabbitizer
./configure.py                 # picks the bundled toolchain for this host (see below)
ninja                          # -> build/scph5501.bin: OK
./configure.py --bios scph1002_v22 && ninja -f build/scph1002_v22/build.ninja
tools/buildall.sh              # every BIOS, each with ninja's own verdict
```

`--bios` picks the image (default `scph5501`; the list is `configure.py`'s `TARGETS`). A build is
right when ninja prints `build/<bios>.bin: OK`, and only then.

Requirements: `ninja`, Python 3.9 or newer with `pyyaml` (and `rabbitizer` for the tools), and the
toolchain.

### The toolchain

The BIOS was built with **MIPS compilers 2.11 as shipped on Sony NEWS-OS 4.2.1R** (1993), on
Sony's own NEWS workstations. Two objects come from older Sony compilers: one library object of
the v1.x shells from the previous release, 2.0, and one object of the v1.0 shell from the 1991
build of 2.11 (`docs/toolchain.md`). [newscc](https://github.com/gage-marshall/newscc) recompiles those
binaries to native executables; unpatched, they reproduce every byte. The release archive bundles
newscc's prebuilt toolchains in `newscc-bin/` (macOS arm64, Linux x86-64 and arm64); configure
picks the one for the host by itself, or takes `--newscc PREFIX`. Without them (a git clone
has no `newscc-bin/`) it builds the toolchain with newscc, a submodule in `newscc/`
(`git clone --recursive`, or `git submodule update --init`), from the NEWS-OS disc's `CC.200`,
`CC.211` and `MAN` packages placed in `ref/newsos/` (and, for SCPH-1000, the NEWS-OS 4.1R kit's
`root.cc_tar.Z`, `root.cc211_tar.Z` and `root.man_tar.Z` in `ref/newsos-nwf672r/`); or point `--newscc` at a prefix unzipped from
[newscc's releases](https://github.com/gage-marshall/newscc/releases)
(0.4.0 or later: the v1.x images need cc 2.0, SCPH-1000 the 1991 build).

## The BIOSes

| Target | BIOS | | Target | BIOS |
|---|---|---|---|---|
| `dtlh2000` | DTL-H2000 (development board) | | `scph5000` | v2.2 Japan |
| `scph1000` | v1.0 Japan | | `scph5903` | v2.2 Video CD (HK/TW, 1 MB) |
| `scph3000` | v1.1 Japan | | `scph5500` | v3.0 Japan |
| `scph1001_v20` | v2.0 USA | | `scph5501` | v3.0 USA |
| `scph1002_v20` | v2.0 Europe | | `scph5502` | v3.0 Europe |
| `scph1001_v21` | v2.1 USA | | `scph7000` | v4.0 Japan |
| `scph1002_v21` | v2.1 Europe | | `scph7001` | v4.1 USA |
| `scph3500` | v2.1 Japan | | `scph7002` | v4.1 Europe |
| `scph1001_v22` | v2.2 USA | | `scph7000w` | v4.1 Net Yaroze |
| `scph1002_v22` | v2.2 Europe | | `scph100` | v4.3 Japan (PS one) |
| `dtlh1100` | v2.2 debugging station | | `scph101_v44`, `scph102_v44` | v4.4 USA / Europe (PS one) |
| | | | `scph101_v45`, `scph102_v45` | v4.5 USA / Europe (PS one) |

Each image has three parts. The **ROM code** runs in place from `0xBFC00000`: reset, the boot
sequence, the A/B/C function tables, the CD and memory card drivers and the TTY. The **kernel** is
copied to RAM at `0x500`. The **shell** is the boot logo, the main menu, the memory card manager and
the CD player, copied to `0x80030000` and stored compressed from v4.0. The font sits after them. The
ROM code and kernel exist in three builds (DTL-H2000, v1.0–v2.0, v2.1–v4.5); the shell was rebuilt
for nearly every release. One codebase covers them all: the differences are `#ifdef`s on the
`BIOS_<TARGET>` and `SHELL_<ID>` macros (`include/version.h`).

## Progress

<!-- progress: tools/progress.py --readme -->
**99.9% of functions match** across all 25 BIOS images (32,080 of 32,084; the rest are C drafts whose code the build still splices in).

| Segment | Functions (all images) | NON_MATCHING | Matching |
|---|---|---|---|
| rom | 8,195 | 0 | 100.0% |
| kernel | 4,723 | 0 | 100.0% |
| shell | 19,166 | 4 | 99.9% |

| Image | Functions | NON_MATCHING | Matching | ROM | Kernel | Shell |
|---|---|---|---|---|---|---|
| `scph5501` | 1,294 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `dtlh2000` | 606 | 0 | 100.0% | 100.0% | 100.0% | - |
| `scph1000` | 1,243 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph3000` | 1,223 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph1001_v20` | 1,274 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph1002_v20` | 1,262 | 1 | 99.9% | 100.0% | 100.0% | 99.8% |
| `scph1001_v21` | 1,294 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph1002_v21` | 1,282 | 1 | 99.9% | 100.0% | 100.0% | 99.8% |
| `scph3500` | 1,251 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph1001_v22` | 1,294 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `dtlh1100` | 1,251 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph1002_v22` | 1,282 | 1 | 99.9% | 100.0% | 100.0% | 99.8% |
| `scph5000` | 1,251 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph5903` | 1,296 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph5502` | 1,282 | 1 | 99.9% | 100.0% | 100.0% | 99.8% |
| `scph5500` | 1,251 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph7000` | 1,382 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph7001` | 1,382 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph7002` | 1,382 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph7000w` | 1,382 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph100` | 1,384 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph101_v44` | 1,384 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph102_v44` | 1,384 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph101_v45` | 1,384 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
| `scph102_v45` | 1,384 | 0 | 100.0% | 100.0% | 100.0% | 100.0% |
<!-- /progress -->

One function is still open: `mc_select_entry` in the three European shells (four images). Its draft is 8 instructions
from the ROM's 624; the comment above it in `src/shell/memcard.c` says what is left.

## Layout

| Path | What |
|---|---|
| `src/rom`, `src/kernel`, `src/shell`, `src/font` | the source, SCPH-5501's and shared |
| `src/<bios>/` | code only one BIOS family has |
| `src/**/nonmatching/` | the words of functions whose C doesn't match yet (see below) |
| `src/shell/assets/` | the shell's images and sounds, as C initializers |
| `scph5501.yaml`, `bios/<bios>/`, `bios/shell/<id>/` | each image's layout (splat format), symbols and .bss |
| `include/` | headers, `version.h` |
| `tools/` | the build and the matching tools (`tools/README.md`) |
| `docs/` | how it all fits together (start with `docs/shell.md` and `docs/codegen-patterns.md`) |

## Rules

- **No post-processing of compiler output.** Every byte of an object built from C comes from the
  compiler. The one exception repeats patches the originals carry: two images are retail code
  edited in the binary (SCPH-5903's `run_shell`: four bytes of SCPH-5501's code; DTL-H1100's
  license checks: 29 instructions of the Japanese v2.2 shell overwritten by `nop`s), and the build
  makes the same edits to the compiled code (`tools/binpatch.py`, `configure.py`'s `BIN_PATCHES`,
  documented at each function). A function that doesn't match yet keeps its C draft in the source, marked
  `/* NON_MATCHING: <why> */`, and the build puts the original's words in its place from
  `src/<dir>/nonmatching/<file>/<func>.s` (`<func>.<build>.s` where a build's words differ).
  Each is a self-contained task: improve the C until it compiles to those words.
- **Data as code is source; ROM images are not.** Tables, strings, images and the code nobody
  compiled with this toolchain are committed as source. That covers the PsyQ-built sound scope
  graphics of the v4.x shells and the Video CD module of SCPH-5903 (`src/shell/sgfx/`,
  `src/scph5903/vcd/`), kept as the ROM's words. BIOS images and splat output are never committed.
- **Readable 1990s C.** Source-level tricks are fine as long as a person can still follow the code.

## Matching

`tools/nmstatus.py` lists the NON_MATCHING functions, ranked by how close their C is, and
`tools/nmstatus.py -d <func>` shows a function's words and its C's code side by side.
`docs/codegen-patterns.md` collects what moves 2.11's code generation (it is surprisingly
sensitive: `?:` temporaries are shared between statements, statements on one line are scheduled
together, a global counted in place stays in a register...), and `docs/matching.md` describes the
workflow.
