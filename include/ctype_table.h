/*
 * The character class table, as an initializer: entry 0 is EOF (-1), then one entry per
 * character 0x00-0x7F (the classic Unix _ctype_, indexed as (table + 1)[c]). Both the ROM
 * (rom/ctype.c) and the kernel (kernel/ctype.c) have a copy.
 */
#define _U 0x01         /* upper case */
#define _L 0x02         /* lower case */
#define _N 0x04         /* digit */
#define _S 0x08         /* space */
#define _P 0x10         /* punctuation */
#define _C 0x20         /* control */
#define _X 0x40         /* hex digit (with _U or _L) */
#define _B 0x80         /* blank */
    0,               /* EOF */
    _C, _C, _C, _C, _C, _C, _C, _C,   /* 0x00 */
    _C, _S, _S, _S, _S, _S, _C, _C,   /* 0x08 */
    _C, _C, _C, _C, _C, _C, _C, _C,   /* 0x10 */
    _C, _C, _C, _C, _C, _C, _C, _C,   /* 0x18 */
    _S|_P, _P, _P, _P, _P, _P, _P, _P,   /* 0x20 */
    _P, _P, _P, _P, _P, _P, _P, _P,   /* 0x28 */
    _N, _N, _N, _N, _N, _N, _N, _N,   /* 0x30 */
    _N, _N, _P, _P, _P, _P, _P, _P,   /* 0x38 */
    _P, _U|_X, _U|_X, _U|_X, _U|_X, _U|_X, _U|_X, _U,   /* 0x40 */
    _U, _U, _U, _U, _U, _U, _U, _U,   /* 0x48 */
    _U, _U, _U, _U, _U, _U, _U, _U,   /* 0x50 */
    _U, _U, _U, _P, _P, _P, _P, _P,   /* 0x58 */
    _P, _L|_X, _L|_X, _L|_X, _L|_X, _L|_X, _L|_X, _L,   /* 0x60 */
    _L, _L, _L, _L, _L, _L, _L, _L,   /* 0x68 */
    _L, _L, _L, _L, _L, _L, _L, _L,   /* 0x70 */
    _L, _L, _L, _P, _P, _P, _P, _C,   /* 0x78 */
