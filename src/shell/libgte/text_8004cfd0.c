/*
 * shell: Sony libgte (geometry transformation engine library), second part: matrix and
 * vector routines written in assembly (hand-written asm, see the per-function comments):
 * matrix multiply / compose (MulMatrix, MulMatrix0, ApplyMatrix), scale and
 * rotate, perspective transformation (RotTransPers & friends), the matrix stack
 * (PushMatrix/PopMatrix, "Can't pop matrix"), and vector helpers (OuterProduct,
 * SquareRoot, ...). All of it uses GTE (cop2) instructions or is hand-scheduled, so
 * none of it can be written as C for this compiler; nothing here is compiled from C.
 */
#include "common.h"

/* hand-written asm: func_8004CFD0 (GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2) */
/* hand-written asm: func_8004D158 (GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2) */
/* hand-written asm: func_8004D27C (GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2) */
/* hand-written asm: func_8004D378 (GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2) */
/* hand-written asm: func_8004D4A0 (GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2) */
/* hand-written asm: func_8004D5C8 (GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2) */
/* hand-written asm: func_8004D6C8 (GTE cop2: ctc2, mfc2, mtc2, mvmva) */
/* hand-written asm: func_8004D7F4 (GTE cop2: ctc2, mtc2, mvmva, swc2) */
/* hand-written asm: func_8004D85C (GTE cop2: ctc2, mtc2, mvmva, swc2) */
/* hand-written asm: func_8004D89C (hand-scheduled) */
/* hand-written asm: func_8004D8C0 (hand-scheduled) */
/* hand-written asm: func_8004D9E4 (hand-scheduled) */
/* hand-written asm: func_8004DB08 (GTE cop2: ctc2) */
/* hand-written asm: func_8004DB38 (GTE cop2: ctc2) */
/* hand-written asm: func_8004DB68 (GTE cop2: ctc2) */
/* hand-written asm: func_8004DB98 (GTE cop2: ctc2) */
/* hand-written asm: func_8004DBB8 (GTE cop2: cfc2; calls func_8005A950) */
/* hand-written asm: func_8004DC58 (GTE cop2: ctc2; calls func_8005A950) */
/* hand-written asm: func_8004DCF8 (GTE cop2: cfc2) */
/* hand-written asm: func_8004DD40 (GTE cop2: cfc2) */
/* hand-written asm: func_8004DD88 (GTE cop2: cfc2) */
/* hand-written asm: func_8004DDD0 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: func_8004DE04 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: func_8004DE60 (GTE cop2: cfc2, lwc2, mvmva, swc2) */
/* hand-written asm: func_8004DE94 (GTE cop2: cfc2, lwc2, mvmva, swc2) */
/* hand-written asm: func_8004DEC8 (GTE cop2: lwc2, mvmva, swc2) */
/* hand-written asm: func_8004DEF0 (GTE cop2: lwc2, mvmva, swc2) */
/* hand-written asm: func_8004DF1C (GTE cop2: lwc2, mtc2, swc2) */
/* hand-written asm: func_8004DF48 (GTE cop2: lwc2, mtc2, swc2) */
/* hand-written asm: func_8004DF68 (GTE cop2: lwc2, mtc2, swc2) */
/* hand-written asm: func_8004DFA8 (GTE cop2: lwc2, mtc2, swc2) */
/* hand-written asm: func_8004DFD0 (GTE cop2: lwc2, swc2) */
/* hand-written asm: func_8004E000 (GTE cop2: lwc2, swc2) */
/* hand-written asm: func_8004E030 (GTE cop2: lwc2, swc2) */
/* hand-written asm: func_8004E054 (GTE cop2: lwc2, swc2) */
/* hand-written asm: func_8004E098 (GTE cop2: lwc2, mtc2, swc2) */
/* hand-written asm: func_8004E0C4 (GTE cop2: lwc2, swc2) */
/* hand-written asm: func_8004E110 (GTE cop2: lwc2, swc2) */
/* hand-written asm: func_8004E134 (GTE cop2: lwc2, swc2) */
/* hand-written asm: func_8004E17C (GTE cop2: lwc2, mtc2, swc2) */
/* hand-written asm: func_8004E1A8 (GTE cop2: lwc2, swc2) */
/* hand-written asm: func_8004E1D0 (GTE cop2: mfc2, mtc2) */
/* hand-written asm: func_8004E1FC (GTE cop2: lwc2, mfc2) */
/* hand-written asm: func_8004E224 (GTE cop2: lwc2, mfc2) */
/* hand-written asm: func_8004E24C (GTE cop2: lwc2, mfc2) */
/* hand-written asm: func_8004E274 (GTE cop2: mfc2) */
/* hand-written asm: func_8004E28C (GTE cop2: mfc2, mtc2) */
/* hand-written asm: func_8004E2B0 (GTE cop2: mfc2) */
/* hand-written asm: func_8004E2C4 (GTE cop2: mfc2, mtc2) */
/* hand-written asm: func_8004E2EC (GTE cop2: mfc2) */
/* hand-written asm: func_8004E300 (GTE cop2: cfc2, ctc2, lwc2, swc2) */
/* hand-written asm: func_8004E35C (GTE cop2: cfc2, ctc2, lwc2, swc2) */
/* hand-written asm: func_8004E3B8 (GTE cop2: mfc2, mtc2) */
/* hand-written asm: func_8004E3D0 (GTE cop2: cfc2, lwc2, swc2) */
/* hand-written asm: func_8004E420 (GTE cop2: cfc2, lwc2, swc2) */
/* hand-written asm: func_8004E488 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: func_8004E50C (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: func_8004E56C (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: func_8004E5F4 (GTE cop2: cfc2, lwc2, mfc2) */
/* hand-written asm: func_8004E628 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: func_8004E6B4 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: func_8004E770 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: func_8004E804 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: func_8004E8B0 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: func_8004E970 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: func_8004E9C8 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: func_8004EA6C (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: func_8004EB44 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: func_8004EC1C (GTE cop2: cfc2, lwc2, mfc2, mvmva, swc2) */
/* hand-written asm: func_8004EC90 (GTE cop2: lwc2, mtc2, mvmva, swc2) */
/* hand-written asm: func_8004ECD4 (GTE cop2: lwc2, mvmva, swc2) */
