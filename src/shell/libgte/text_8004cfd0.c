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

/* hand-written asm: CompMatrix (GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2) */
/* hand-written asm: MulMatrix0 (GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2) */
/* hand-written asm: MulRotMatrix0 (GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2) */
/* hand-written asm: MulMatrix (GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2) */
/* hand-written asm: MulMatrix2 (GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2) */
/* hand-written asm: MulRotMatrix (GTE cop2: ctc2, mfc2, mtc2, mvmva, swc2) */
/* hand-written asm: gte_MulMatrixToRot (GTE cop2: ctc2, mfc2, mtc2, mvmva) */
/* hand-written asm: ApplyMatrix (GTE cop2: ctc2, mtc2, mvmva, swc2) */
/* hand-written asm: ApplyRotMatrix (GTE cop2: ctc2, mtc2, mvmva, swc2) */
/* hand-written asm: TransMatrix (hand-scheduled) */
/* hand-written asm: ScaleMatrixL (hand-scheduled) */
/* hand-written asm: ScaleMatrix (hand-scheduled) */
/* hand-written asm: SetRotMatrix (GTE cop2: ctc2) */
/* hand-written asm: SetLightMatrix (GTE cop2: ctc2) */
/* hand-written asm: SetColorMatrix (GTE cop2: ctc2) */
/* hand-written asm: SetTransMatrix (GTE cop2: ctc2) */
/* hand-written asm: PushMatrix (GTE cop2: cfc2; calls func_8005A950) */
/* hand-written asm: PopMatrix (GTE cop2: ctc2; calls func_8005A950) */
/* hand-written asm: ReadRotMatrix (GTE cop2: cfc2) */
/* hand-written asm: ReadLightMatrix (GTE cop2: cfc2) */
/* hand-written asm: ReadColorMatrix (GTE cop2: cfc2) */
/* hand-written asm: RotTransPers (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: RotTransPers3 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: RotTrans (GTE cop2: cfc2, lwc2, mvmva, swc2) */
/* hand-written asm: gte_RotTransRaw (GTE cop2: cfc2, lwc2, mvmva, swc2) */
/* hand-written asm: LocalLight (GTE cop2: lwc2, mvmva, swc2) */
/* hand-written asm: LightColor (GTE cop2: lwc2, mvmva, swc2) */
/* hand-written asm: DpqColorLight (GTE cop2: lwc2, mtc2, swc2) */
/* hand-written asm: DpqColor (GTE cop2: lwc2, mtc2, swc2) */
/* hand-written asm: DpqColor3 (GTE cop2: lwc2, mtc2, swc2) */
/* hand-written asm: Intpl (GTE cop2: lwc2, mtc2, swc2) */
/* hand-written asm: Square12 (GTE cop2: lwc2, swc2) */
/* hand-written asm: Square0 (GTE cop2: lwc2, swc2) */
/* hand-written asm: NormalColor (GTE cop2: lwc2, swc2) */
/* hand-written asm: NormalColor3 (GTE cop2: lwc2, swc2) */
/* hand-written asm: NormalColorDpq (GTE cop2: lwc2, mtc2, swc2) */
/* hand-written asm: NormalColorDpq3 (GTE cop2: lwc2, swc2) */
/* hand-written asm: NormalColorCol (GTE cop2: lwc2, swc2) */
/* hand-written asm: NormalColorCol3 (GTE cop2: lwc2, swc2) */
/* hand-written asm: ColorDpq (GTE cop2: lwc2, mtc2, swc2) */
/* hand-written asm: ColorCol (GTE cop2: lwc2, swc2) */
/* hand-written asm: NormalClip (GTE cop2: mfc2, mtc2) */
/* hand-written asm: gte_nclip_packed4 (GTE cop2: lwc2, mfc2) */
/* hand-written asm: gte_nclip_packed8 (GTE cop2: lwc2, mfc2) */
/* hand-written asm: gte_nclip_packed12 (GTE cop2: lwc2, mfc2) */
/* hand-written asm: gte_nclip (GTE cop2: mfc2) */
/* hand-written asm: AverageSZ3 (GTE cop2: mfc2, mtc2) */
/* hand-written asm: gte_avsz3 (GTE cop2: mfc2) */
/* hand-written asm: AverageSZ4 (GTE cop2: mfc2, mtc2) */
/* hand-written asm: gte_avsz4 (GTE cop2: mfc2) */
/* hand-written asm: OuterProduct12 (GTE cop2: cfc2, ctc2, lwc2, swc2) */
/* hand-written asm: OuterProduct0 (GTE cop2: cfc2, ctc2, lwc2, swc2) */
/* hand-written asm: gte_lzc (GTE cop2: mfc2, mtc2) */
/* hand-written asm: RotTransPersN (GTE cop2: cfc2, lwc2, swc2) */
/* hand-written asm: RotTransPers3N (GTE cop2: cfc2, lwc2, swc2) */
/* hand-written asm: RotTransPers4 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: RotAverage3 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: RotAverage4 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: gte_RotTransPersNclip (GTE cop2: cfc2, lwc2, mfc2) */
/* hand-written asm: gte_RotNclip3 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: gte_RotNclip4 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: RotAverageNclip3 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: gte_RotAverageNclip3Cull (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: RotAverageNclip4 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: RotColorDpq (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: RotColorDpq3 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: RotAverageNclipColorDpq3 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: RotAverageNclipColorCol3 (GTE cop2: cfc2, lwc2, mfc2, swc2) */
/* hand-written asm: RotColorMatDpq (GTE cop2: cfc2, lwc2, mfc2, mvmva, swc2) */
/* hand-written asm: ColorMatDpq (GTE cop2: lwc2, mtc2, mvmva, swc2) */
/* hand-written asm: ColorMatCol (GTE cop2: lwc2, mvmva, swc2) */
