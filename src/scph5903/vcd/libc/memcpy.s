/*
 * scph5903/vcd/libc/memcpy: SCPH-5903's Video CD control module: the PsyQ SDK's libc/memcpy (1996 libc, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_memcpy
vcd_memcpy:
	.word	0x1080000A	/* beqz        $a0, . + 4 + (0xA << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x18C00007	/* blez        $a2, . + 4 + (0x7 << 2) */
	.word	0x00801821	/* addu        $v1, $a0, $zero */
	.word	0x90A20000	/* lbu         $v0, 0x0($a1) */
	.word	0x24A50001	/* addiu       $a1, $a1, 0x1 */
	.word	0x24C6FFFF	/* addiu       $a2, $a2, -0x1 */
	.word	0xA0820000	/* sb          $v0, 0x0($a0) */
	.word	0x1CC0FFFB	/* bgtz        $a2, . + 4 + (-0x5 << 2) */
	.word	0x24840001	/* addiu       $a0, $a0, 0x1 */
	.word	0x00601021	/* addu        $v0, $v1, $zero */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
