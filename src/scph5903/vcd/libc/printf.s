/*
 * scph5903/vcd/libc/printf: SCPH-5903's Video CD control module: the PsyQ SDK's libc/printf (1996 libc, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_printf
vcd_printf:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0x00801021	/* addu        $v0, $a0, $zero */
	.word	0xAFA5001C	/* sw          $a1, 0x1C($sp) */
	.word	0xAFA60020	/* sw          $a2, 0x20($sp) */
	.word	0xAFA20018	/* sw          $v0, 0x18($sp) */
	.word	0x27A6001C	/* addiu       $a2, $sp, 0x1C */
	.word	0x00402821	/* addu        $a1, $v0, $zero */
	.word	0x24040001	/* addiu       $a0, $zero, 0x1 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x0C005FE4	/* jal         func_80017F90 */
	.word	0xAFA70024	/* sw          $a3, 0x24($sp) */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
