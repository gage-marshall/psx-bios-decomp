/*
 * shell/libapi/cardcall (v1.0J only): the memory card BIOS calls, reached uncached. Each entry
 * jumps to its own second half through KSEG1 (address | 0xA0000000) and that half is an ordinary
 * BIOS call stub (li t2; jr t2; li t1): the dispatch then runs with the instruction cache
 * bypassed. One object, the seven entries back to back (0x24 bytes each, no padding); the later
 * shells call the card functions through plain 16-byte stubs (src/shell/libapi/).
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

#define UNCACHED_CALL(name, table, num)					\
	.ent	name;							\
	.globl	name;							\
name:									\
	la	t1, 1f;			/* the stub half below */	\
	lui	$1, 0xA000;		/* at */			\
	or	t1, t1, $1;		/* ... in KSEG1 (uncached) */	\
	j	t1;							\
	nop;								\
1:	li	t2, table;		/* the dispatcher */		\
	j	t2;							\
	li	t1, num;		/* (delay slot) function number */ \
	.end	name

UNCACHED_CALL(_card_info, 0xA0, 0xAB)		/* A(ABh) _card_info(port) */
UNCACHED_CALL(A__card_load, 0xA0, 0xAC)		/* A(ACh) _card_load(port) */
UNCACHED_CALL(_card_auto, 0xA0, 0xAD)		/* A(ADh) _card_auto(flag) */
UNCACHED_CALL(A_card_write_test, 0xA0, 0xAF)	/* A(AFh) card_write_test(port) */
UNCACHED_CALL(B__card_write, 0xB0, 0x4E)	/* B(4Eh) _card_write(port, sector, buf) */
UNCACHED_CALL(B__card_read, 0xB0, 0x4F)		/* B(4Fh) _card_read(port, sector, buf) */
UNCACHED_CALL(B__new_card, 0xB0, 0x50)		/* B(50h) _new_card() */
