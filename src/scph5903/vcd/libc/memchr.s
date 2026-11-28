/*
 * scph5903/vcd/libc/memchr: SCPH-5903's Video CD control module: the PsyQ SDK's libc/memchr (1996 libc, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_memchr
vcd_memchr:
	.word	0x10800011	/* beqz        $a0, . + 4 + (0x11 << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x18C0000F	/* blez        $a2, . + 4 + (0xF << 2) */
	.word	0x00000000	/* nop */
	.word	0x080061D4	/* j           func_80018750 */
	.word	0x24C6FFFF	/* addiu       $a2, $a2, -0x1 */
	.word	0x080061DE	/* j           func_80018778 */
	.word	0x2482FFFF	/* addiu       $v0, $a0, -0x1 */
	.globl	func_80018750
func_80018750:
	.word	0x04C00009	/* bltz        $a2, . + 4 + (0x9 << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x30A500FF	/* andi        $a1, $a1, 0xFF */
	.word	0x90820000	/* lbu         $v0, 0x0($a0) */
	.word	0x00000000	/* nop */
	.word	0x1045FFF8	/* beq         $v0, $a1, . + 4 + (-0x8 << 2) */
	.word	0x24840001	/* addiu       $a0, $a0, 0x1 */
	.word	0x24C6FFFF	/* addiu       $a2, $a2, -0x1 */
	.word	0x04C1FFFA	/* bgez        $a2, . + 4 + (-0x6 << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.globl	func_80018778
func_80018778:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
