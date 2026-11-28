/*
 * rom/vectors: install the kernel call vectors and the A-function table.
 *
 * The BIOS has three entry points called with the function number in t1:
 *   A0 (0xA0) = A(nn) table in RAM at 0x200..0x504 (copied from ROM here)
 *   B0 (0xB0) = B(nn) table at 0x874 in the kernel image
 *   C0 (0xC0) = C(nn) table at 0x674 in the kernel image
 * Each vector is a 16-byte trampoline `la t0, dispatcher; j t0` copied from the
 * kernel image (0x510, 0x520, 0x530 -> table_dispatch and friends in
 * kernel/entry.s).  The ROM-side stubs (rom/stub/*.s, kernel/stub/*.s) do
 * `li t2, 0xA0|0xB0|0xC0; j t2; li t1, nn`.  The boot code (boot_system in
 * rom/main.c) calls copy_a_table then init_a0_b0_c0_vectors after copy_kernel.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/*
 * void init_a0_b0_c0_vectors(void): copy the three dispatch trampolines
 * (0xA0000510..0xA000053F, 12 words) to physical 0xA0, 0xB0 and 0xC0.
 * Clobbers a0-a3.  Assembled with .set reorder/at (la is a macro).
 */
	.ent	init_a0_b0_c0_vectors
	.set	reorder
	.set	at
	.globl	init_a0_b0_c0_vectors
init_a0_b0_c0_vectors:
	la	a0, kernel_vector_trampolines
	la	a1, kernel_vector_trampolines_end
	li	a2, 0xA0		/* destination: A0 vector (B0 and C0 follow) */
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

/*
 * void copy_a_table(void): copy the A(nn) function table from ROM (0xBFC04300
 * .. 0xBFC04603) to RAM at 0x200 (193 words).  Because the loop ends after
 * the word at 0xBFC04600, the last store lands at 0x500, the first word of the
 * kernel image copied earlier by copy_kernel; presumably the ROM word is the
 * same value, but this was not checked.  AdjustA0Table (kernel/entry.s) then
 * patches the file-I/O entries.  Clobbers a0-a3.
 */
	.ent	copy_a_table
	.set	reorder
	.set	at
	.globl	copy_a_table
copy_a_table:
	la	a0, a_table_rom
	la	a1, a_table_rom_end
	li	a2, 0x200		/* destination: A function table in RAM */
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

