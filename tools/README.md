# Tools

## The build (run by ninja)

| Tool | What |
|---|---|
| `splicecc.py` | compiles a C file with NON_MATCHING functions: the compiler's assembly, with the committed words of those functions in their place |
| `mkexterns.py` | the absolute symbols one segment's link needs from the others, per program (the shell has its own namespace) |
| `objsyms.py` | the labels of a hand-written or data-as-code object, for `mkexterns.py` |
| `ecoff2bin.py` | a linked ECOFF segment → its bytes |
| `asm2mips.py` | a splat listing → MIPS assembler syntax (only while a piece is still a listing) |
| `frombios.py` | a piece of another BIOS's built image (SCPH-5903's first half is SCPH-5000's) |
| `binpatch.py` | the byte patches two original ROMs carry in compiled code (SCPH-5903's `run_shell`, DTL-H1100's license checks; `configure.py`'s `BIN_PATCHES`) |
| `sha1check.py` | the final check: `<file>: OK` |
| `nmfit.py` | `--non-matching` builds only: checks before each link that the C drafts fit the ROM's layout (data stays at the ROM's addresses), and names the drafts that grew |
| `shell/pack.py`, `shell/packrom.py`, `shell/unpack.py` | the v4.x shells' compression: the original compressor, reconstructed byte-exact; the ROM piece around it; the decompressor |
| `buildall.sh` | configure and build every BIOS, printing ninja's verdict for each |

## Matching

| Tool | What |
|---|---|
| `nmstatus.py` | how close each NON_MATCHING function's C is; `-d FUNC`: words and C side by side |
| `progress.py` | the matching progress tables (headline, per segment, per image); `--readme` updates README.md |
| `check.py` | a C file against a splat listing of the code it replaces (`-d FUNC`: one function) |
| `match.py`, `fdiff.py` | a function in an object against the ROM; an aligned diff of two code ranges |
| `osize.py` | objects whose size differs from their place in the layout |
| `linejoin.py` | join statements onto one line (as1 schedules within a source line) |
| `xmap.py` | map one BIOS's functions and data onto another's (porting a shell) |

## Making sources from a ROM

| Tool | What |
|---|---|
| `shell/assets.py` | the shells' images and sounds → `src/shell/assets/*.h`, `--font` → `src/font/` (names: `shell/asset_names.txt`) |
| `shell/genshell.py` | a first shell layout from `xmap.py`'s mapping |
| `listing2src.py` | a piece that stays the ROM's words → committed source (labels global, disassembly comments) |

These need a ROM in `roms/` and splat (`.venv/bin/pip install 'splat64[mips]'`;
`./configure.py --bios <bios> --split`). The build itself needs neither.
