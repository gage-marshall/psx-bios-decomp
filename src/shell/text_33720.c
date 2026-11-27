/*
 * shell: fixed-point vector/matrix math helpers (GTE based: matrix setup, vector ops, square
 * root, normalise). Every function here uses cop2 registers or hand-scheduled integer code,
 * so none can be expressed in C.
 */
#include "common.h"

/* hand-written asm: func_8004B720 (GTE / hand-scheduled integer code) */
/* hand-written asm: func_8004B788 (GTE / hand-scheduled integer code) */
/* hand-written asm: func_8004B7DC (GTE / hand-scheduled integer code) */
/* hand-written asm: func_8004B830 (GTE / hand-scheduled integer code) */
/* hand-written asm: func_8004B8BC (GTE / hand-scheduled integer code) */
/* hand-written asm: func_8004B948 (GTE / hand-scheduled integer code) */
/* hand-written asm: func_8004B9A8 (GTE / hand-scheduled integer code) */
/* hand-written asm: func_8004BA20 (GTE / hand-scheduled integer code) */
/* hand-written asm: func_8004BAE8 (GTE / hand-scheduled integer code) */
/* hand-written asm: func_8004BBB0 (GTE / hand-scheduled integer code) */
/* hand-written asm: func_8004BC34 (GTE / hand-scheduled integer code) */
/* hand-written asm: func_8004BCC8 (GTE / hand-scheduled integer code) */
/* hand-written asm: func_8004BD54 (GTE / hand-scheduled integer code) */
/* hand-written asm: func_8004BDD4 (GTE / hand-scheduled integer code) */
/* hand-written asm: func_8004BE50 (GTE / hand-scheduled integer code) */
