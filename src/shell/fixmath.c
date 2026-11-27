/*
 * shell: fixed-point vector/matrix math helpers (GTE based: matrix setup, vector ops, square
 * root, normalise). Every function here uses cop2 registers or hand-scheduled integer code,
 * so none can be expressed in C.
 */
#include "common.h"

/* hand-written asm: fx_init_gte (GTE / hand-scheduled integer code) */
/* hand-written asm: fx_vec32_weighted_sum (GTE / hand-scheduled integer code) */
/* hand-written asm: fx_vec32_weighted_sum_raw (GTE / hand-scheduled integer code) */
/* hand-written asm: fx_vec16_weighted_sum (GTE / hand-scheduled integer code) */
/* hand-written asm: fx_vec16_weighted_sum_raw (GTE / hand-scheduled integer code) */
/* hand-written asm: fx_vec2_u8_weighted_sum (GTE / hand-scheduled integer code) */
/* hand-written asm: fx_vec3_u8_weighted_sum (GTE / hand-scheduled integer code) */
/* hand-written asm: fx_vec32_normalize (GTE / hand-scheduled integer code) */
/* hand-written asm: fx_vec16_normalize (GTE / hand-scheduled integer code) */
/* hand-written asm: fx_sqrt_int (GTE / hand-scheduled integer code) */
/* hand-written asm: fx_sqrt_fixed (GTE / hand-scheduled integer code) */
/* hand-written asm: fx_rsqrt_setup (GTE / hand-scheduled integer code) */
/* hand-written asm: fx_vec16_add_scaled_array (GTE / hand-scheduled integer code) */
/* hand-written asm: fx_vec16_lerp (GTE / hand-scheduled integer code) */
/* hand-written asm: fx_vec2_u8_lerp (GTE / hand-scheduled integer code) */
