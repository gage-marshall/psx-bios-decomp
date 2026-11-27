/*
 * GTE (cop2) command instructions for the hand-written assembly sources: the MIPS assembler
 * has no mnemonics for them, so each is a .word. The encodings are the ones the BIOS uses
 * (Sony's, with their extra bits); sf = shift fraction (1: results >> 12), and for MVMVA
 * mx = matrix (0 rotation, 1 light, 2 colour), v = vector (0-2 V0-V2, 3 IR),
 * cv = translation vector (0 TR, 1 BK, 2 FC, 3 none), lm = clamp IR to 0..
 */
#ifndef GTE_H
#define GTE_H

#define RTPS    .word   0x4A180001      /* perspective transform, one vertex */
#define RTPT    .word   0x4A280030      /* perspective transform, three vertices */
#define NCLIP   .word   0x4B400006      /* normal clipping (winding of SXY0-2) */
#define AVSZ3   .word   0x4B58002D      /* average of three Z values */
#define AVSZ4   .word   0x4B68002E      /* average of four Z values */
#define DPCS    .word   0x4A780010      /* depth cue, single */
#define DPCT    .word   0x4AF8002A      /* depth cue, triple */
#define DPCL    .word   0x4A680029      /* depth cue, light colour */
#define INTPL   .word   0x4A980011      /* interpolate IR to the far colour */
#define NCS     .word   0x4AC8041E      /* normal colour, single */
#define NCT     .word   0x4AD80420      /* normal colour, triple */
#define NCDS    .word   0x4AE80413      /* normal colour depth cue, single */
#define NCDT    .word   0x4AF80416      /* normal colour depth cue, triple */
#define NCCS    .word   0x4B08041B      /* normal colour colour, single */
#define NCCT    .word   0x4B18043F      /* normal colour colour, triple */
#define CDP     .word   0x4B280414      /* colour depth cue */
#define CC      .word   0x4B38041C      /* colour colour */

#define SQR(sf)     .word   0x4AA00428 | ((sf) << 19)          /* square of IR */
#define OP(sf)      .word   0x4B70000C | ((sf) << 19)          /* outer product */
#define GPF(sf)     .word   0x4B90003D | ((sf) << 19)          /* general purpose interpolation */
#define GPL(sf)     .word   0x4BA0003E | ((sf) << 19)          /* ... with base */
#define MVMVA(sf, mx, v, cv, lm) \
    .word   0x4A400012 | ((sf) << 19) | ((mx) << 17) | ((v) << 15) | ((cv) << 13) | ((lm) << 10)

#endif
