/*
 * shellpack/stub: the start of a packed shell (v4.x BIOSes, ROM 0x18000).
 *
 * The ROM's boot code copies the shell area to 0x80030000 and jumps to its start, as it does for
 * an unpacked shell. This stub moves the payload and the decompressor that follows it out of the
 * way, up to COPY_BASE (the shell unpacks over this area), flushes the instruction cache through
 * A(44h) FlushCache and jumps to the decompressor's copy. The return address is kept in s7 for
 * the shell (the decompressor restores ra from it).
 *
 * Not MIPS cc output: written by hand, with GNU-style register moves (`or rd, zero, rs`) and
 * an unconditional branch spelled bgez zero (decompress.s). The words are as in the ROM.
 */
#include "shellpack.h"

	.set	noreorder
	.set	noat
	.text

	.ent	shell_stub
	.globl	shell_stub
shell_stub:
	lui	a0, HI(SHELL_BASE + STUB_SIZE)		/* from: the payload, right after us */
	addiu	a0, a0, LO(SHELL_BASE + STUB_SIZE)
	lui	a1, HI(COPY_BASE)			/* to */
	lui	t0, HI(SHELL_PACKED + DECOMPRESS_SIZE)	/* bytes: payload and decompressor */
	addiu	t0, t0, LO(SHELL_PACKED + DECOMPRESS_SIZE)
copy:
	lw	t1, 0(a0)
	addi	a0, a0, 4
	addi	t0, t0, -4
	sw	t1, 0(a1)
	addi	a1, a1, 4
	bgtz	t0, copy
	nop
	or	s7, zero, ra
	addiu	t2, zero, 0xA0				/* A(44h) FlushCache */
	addiu	t1, zero, 0x44
	jal	t2
	nop
	j	JTARGET(DECOMPRESS)
	nop
	.end	shell_stub
