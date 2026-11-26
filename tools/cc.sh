#!/usr/bin/env bash
# Compile one C file to a MIPS ELF object with a period-accurate compiler.
#
#   tools/cc.sh <compiler> <in.c> <out.o> [extra cc1 flags...]
#
# Compilers:
#   ido5.3  ido7.1                                   (IDO static recomp, native; -EL -mips1
#                                                    -non_shared. IDOFLAGS default "-O2 -G 0")
#   gcc-2.5.7  gcc-2.6.0  gcc-2.6.3  gcc-2.8.0       (Linux i386 build, run via Docker)
#   gcc-2.7.2  gcc-2.7.2-cdk  gcc-2.8.1              (native macOS arm64 build)
#   psyq3.3 psyq3.5 psyq3.6   (old-gcc 2.6.0/2.6.3 stand-in + maspsx; DOS originals)
#   psyq4.0 psyq4.1 psyq4.3 psyq4.4 psyq4.5 psyq4.6
#                                                    (SN CC1PSX.EXE via wibo + maspsx)
#
# Environment overrides:
#   CC1FLAGS   default "-O2 -G0"
#   CPPFLAGS   extra preprocessor flags (e.g. -Iinclude)
#   ASM        "gnu" (plain GNU as) or "maspsx" (ASPSX emulation). Default: maspsx
#              for psyq*, gnu for plain gcc.
#   ASPSX_VERSION  override the maspsx --aspsx-version (psyq default is derived)
#   KEEP=1     keep the .i and .s intermediates next to the object
set -euo pipefail

TOOLS=$(cd "$(dirname "$0")" && pwd)
ROOT=$(dirname "$TOOLS")

if [ $# -lt 3 ]; then
    sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'
    exit 2
fi
COMPILER=$1 IN=$2 OUT=$3
shift 3

CC1FLAGS=${CC1FLAGS:--O2 -G0}
CPPFLAGS=${CPPFLAGS:-}
AS=${MIPS_AS:-mipsel-linux-gnu-as}
GNU_ASFLAGS="-EL -march=r3000 -mtune=r3000 -no-pad-sections -O1 -G0"

mkdir -p "$(dirname "$OUT")"

# --- IDO: its own driver does cpp+compile+assemble ---------------------------
case "$COMPILER" in
    ido5.3|ido7.1)
        IDOFLAGS=${IDOFLAGS:--O2 -G 0}
        # asm-processor splices `#pragma GLOBAL_ASM("file.s")` blocks into the
        # IDO object; it is a pass-through for files without them.
        python3 "$TOOLS/asm-processor/build.py" \
            --asm-prelude "$ROOT/include/prelude.inc" --convert-statics no --drop-mdebug-gptab \
            "$TOOLS/ido/${COMPILER#ido}/cc" -- \
            $AS -EL -march=r3000 -mtune=r3000 -no-pad-sections -G0 -I"$ROOT/include" -- \
            -c -EL -mips1 -non_shared $IDOFLAGS -I"$ROOT/include" $CPPFLAGS "$@" -o "$OUT" "$IN"
        exit 0
        ;;
esac
BASE=${OUT%.o}
I=$BASE.i
S=$BASE.s
[ "${KEEP:-0}" = 1 ] || trap 'rm -f "$I" "$S"' EXIT

# --- preprocess: GNU cpp 2.7.2 (native) with the defines CCPSX passes -------
"$TOOLS/gcc/gcc-2.7.2-psx-macos/cpp" -undef -lang-c \
    -D__GNUC__=2 -D__OPTIMIZE__ \
    -Dmips -D__mips__ -D__mips -Dpsx -D__psx__ -D__psx \
    -D_PSYQ -D__EXTENSIONS__ -D_MIPSEL -D__CHAR_UNSIGNED__ \
    -D_LANGUAGE_C -DLANGUAGE_C \
    $CPPFLAGS "$IN" "$I"

# --- compile -----------------------------------------------------------------
default_asm=gnu
aspsx=
case "$COMPILER" in
    gcc-2.5.7|gcc-2.6.0|gcc-2.6.3|gcc-2.8.0)
        # paths must be relative to (or under) the mounted project root
        "$TOOLS/bin/linux-exec" "$TOOLS/gcc/$COMPILER-psx/cc1" -quiet $CC1FLAGS "$@" "$I" -o "$S"
        ;;
    gcc-2.7.2|gcc-2.8.1)
        "$TOOLS/gcc/$COMPILER-psx-macos/cc1" -quiet $CC1FLAGS "$@" "$I" -o "$S"
        ;;
    gcc-2.7.2-cdk)
        "$TOOLS/gcc/gcc-2.7.2-cdk-macos/cc1" -quiet $CC1FLAGS "$@" "$I" -o "$S"
        ;;
    psyq3.3|psyq3.5|psyq3.6)
        # PSY-Q 3.x CC1PSX.EXE is a DOS-extender binary (wibo can't run it).
        # Substitute the equivalent old-gcc build (3.3/3.5 = GCC 2.6.0,
        # 3.6 = GCC 2.6.3) + maspsx emulating that release's ASPSX.
        case "$COMPILER" in psyq3.6) g=gcc-2.6.3 ;; *) g=gcc-2.6.0 ;; esac
        "$TOOLS/bin/linux-exec" "$TOOLS/gcc/$g-psx/cc1" -quiet $CC1FLAGS "$@" "$I" -o "$S"
        default_asm=maspsx
        case "$COMPILER" in psyq3.3) aspsx=2.21 ;; *) aspsx=2.34 ;; esac
        ;;
    psyq*)
        v=${COMPILER#psyq}
        [ -d "$TOOLS/psyq/$v" ] || { echo "unknown PSY-Q version: $v" >&2; exit 2; }
        "$TOOLS/bin/wibo" "$TOOLS/psyq/$v/CC1PSX.EXE" -quiet $CC1FLAGS "$@" "$I" -o "$S"
        default_asm=maspsx
        case "$v" in
            3.3) aspsx=2.21 ;; 3.5|3.6) aspsx=2.34 ;; 4.0) aspsx=2.56 ;;
            4.1) aspsx=2.67 ;; 4.3) aspsx=2.77 ;; 4.4) aspsx=2.79 ;;
            4.5) aspsx=2.81 ;; 4.6) aspsx=2.86 ;;
        esac
        ;;
    *)
        echo "unknown compiler: $COMPILER" >&2; exit 2 ;;
esac

# --- assemble ----------------------------------------------------------------
case "${ASM:-$default_asm}" in
    gnu)
        cat "$TOOLS/asm/gnu-compat.inc" "$S" | $AS $GNU_ASFLAGS -o "$OUT"
        ;;
    maspsx)
        aspsx=${ASPSX_VERSION:-${aspsx:-2.34}}
        python3 "$TOOLS/maspsx/maspsx.py" --aspsx-version="$aspsx" < "$S" \
            | $AS $GNU_ASFLAGS -o "$OUT"
        ;;
    *)
        echo "unknown ASM mode: $ASM" >&2; exit 2 ;;
esac
