/*
 * shellpack/decompress: the decompressor at the end of a packed shell (v4.x BIOSes).
 *
 * Runs from its copy at DECOMPRESS (stub.s put it there with the payload, which now starts at
 * COPY_BASE) and unpacks the payload to SHELL_BASE. The format (tools/shell/unpack.py):
 *   header   24-bit little-endian unpacked size, one pad byte
 *   groups   a 32-bit big-endian control word, then 30 items: the top 30 bits flag each item
 *            (MSB first) a copy (1) or a literal byte (0); the low 2 bits are the mode m
 *   copy     16-bit big-endian p: offset (p & (0x3FFF >> m)) + 1 back, length (p >> (14 - m)) + 3
 * The stream ends when the output reaches the size (possibly in the middle of a group). Then
 * the rest of memory up to this routine is zeroed (the shell's .bss and the payload's copy),
 * the instruction cache flushed and the shell entered with the ra the stub saved in s7.
 *
 * Hand-written (not MIPS cc output, see stub.s); the words are as in the ROM.
 */
#include "shellpack.h"

	.set	noreorder
	.set	noat
	.text

	.ent	shell_decompress
	.globl	shell_decompress
shell_decompress:
	lui	a0, HI(COPY_BASE)		/* a0: the packed stream */
	lui	a1, HI(SHELL_BASE)		/* a1: output */
	lbu	a2, 2(a0)			/* a2: output end = output + size */
	lbu	$at, 1(a0)
	sll	a2, a2, 8
	or	a2, a2, $at
	lbu	$at, 0(a0)
	sll	a2, a2, 8
	or	a2, a2, $at
	addu	a2, a2, a1
	addiu	a0, a0, 4
	ori	t2, zero, 30			/* t2: items left in the group */
group:
	lbu	v0, 0(a0)			/* v0: control word (flags shift out at the top) */
	lbu	$at, 1(a0)
	sll	v0, v0, 8
	or	v0, v0, $at
	lbu	$at, 2(a0)
	sll	v0, v0, 8
	or	v0, v0, $at
	lbu	$at, 3(a0)
	sll	v0, v0, 8
	or	v0, v0, $at
	addiu	a0, a0, 4
	andi	$at, v0, 3			/* mode */
	ori	t0, zero, 14			/* t0: length shift */
	ori	t1, zero, 0x3FFF		/* t1: offset mask */
	sub	t0, t0, $at
	srl	t1, t1, $at
item:
	lbu	$at, 0(a0)
	bltz	v0, copy
	addi	a0, a0, 1
	sb	$at, 0(a1)			/* literal */
	bgez	zero, next
	addi	a1, a1, 1
copy:
	lbu	a3, 0(a0)
	sll	$at, $at, 8
	addi	a0, a0, 1
	or	$at, $at, a3
	and	a3, $at, t1
	addi	a3, a3, 1
	sub	a3, a1, a3			/* a3: source = output - offset */
	srl	v1, $at, t0
	addi	v1, v1, 2			/* v1: length - 1 */
copybyte:
	lbu	$at, 0(a3)
	addi	a3, a3, 1
	sb	$at, 0(a1)
	addi	a1, a1, 1
	bnez	v1, copybyte
	addi	v1, v1, -1
next:
	beq	a1, a2, done
	addi	t2, t2, -1
	bnez	t2, item
	sll	v0, v0, 1
	bgez	zero, group
	ori	t2, zero, 30
done:
	lui	a0, HI(DECOMPRESS)		/* zero up to this routine */
	addiu	a0, a0, LO(DECOMPRESS)
clear:
	sw	zero, 0(a1)
	addi	a1, a1, 4
	bne	a0, a1, clear
	nop
	addiu	t2, zero, 0xA0			/* A(44h) FlushCache */
	addiu	t1, zero, 0x44
	jal	t2
	nop
	or	ra, zero, s7
	j	JTARGET(SHELL_BASE)
	nop
	.end	shell_decompress
