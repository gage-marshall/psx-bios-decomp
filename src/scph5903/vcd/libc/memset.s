/*
 * scph5903/vcd/libc/memset: SCPH-5903's Video CD control module: the PsyQ SDK's libc/memset (1996 libc, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_memset
vcd_memset:
	.word	0x10800008	/* beqz        $a0, . + 4 + (0x8 << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x18C00006	/* blez        $a2, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x00801021	/* addu        $v0, $a0, $zero */
	.word	0xA0850000	/* sb          $a1, 0x0($a0) */
	.word	0x24C6FFFF	/* addiu       $a2, $a2, -0x1 */
	.word	0x1CC0FFFD	/* bgtz        $a2, . + 4 + (-0x3 << 2) */
	.word	0x24840001	/* addiu       $a0, $a0, 0x1 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
