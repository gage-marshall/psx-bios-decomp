/*
 * libapi: kernel entry stubs. Neither can be written in C.
 */
#include "common.h"

/* hand-written asm: SYS_EnterCriticalSection (syscall 0 with a0 = 1) */
/* hand-written asm: B_erase (BIOS B0 table jump stub, function 0x45: t2 = 0xB0, t1 = 0x45) */
