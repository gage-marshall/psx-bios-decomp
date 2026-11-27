/*
 * rom/vectors: Copy the A0/B0/C0 call vectors and the A function table into RAM.
 * Functions: init_a0_b0_c0_vectors, copy_a_table
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	init_a0_b0_c0_vectors
	.set	reorder
	.set	at
	.globl	init_a0_b0_c0_vectors
init_a0_b0_c0_vectors:
	la	a0, D_A0000510
	la	a1, D_A0000540
	li	a2, 0xA0
LBFC042B4:
	lw	a3, 0x0(a0)
	addi	a0, a0, 0x4
	addi	a2, a2, 0x4
	sw	a3, -0x4(a2)
	bne	a0, a1, LBFC042B4
	j	ra
	.set	noat
	.set	noreorder
	.end	init_a0_b0_c0_vectors

	.ent	copy_a_table
	.set	reorder
	.set	at
	.globl	copy_a_table
copy_a_table:
	la	a0, D_BFC04300
	la	a1, D_BFC04604
	li	a2, 0x200
LBFC042E4:
	lw	a3, 0x0(a0)
	addi	a0, a0, 0x4
	addi	a2, a2, 0x4
	sw	a3, -0x4(a2)
	bne	a0, a1, LBFC042E4
	j	ra
	.set	noat
	.set	noreorder
	.end	copy_a_table

