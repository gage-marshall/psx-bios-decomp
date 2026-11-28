/*
 * scph5903/vcd/libc/strlen: SCPH-5903's Video CD control module: the PsyQ SDK's libc/strlen (1996 libc, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_strlen
vcd_strlen:
	.word	0x14800004	/* bnez        $a0, . + 4 + (0x4 << 2) */
	.word	0x00001821	/* addu        $v1, $zero, $zero */
	.word	0x08005FE2	/* j           func_80017F88 */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x24630001	/* addiu       $v1, $v1, 0x1 */
	.word	0x80820000	/* lb          $v0, 0x0($a0) */
	.word	0x00000000	/* nop */
	.word	0x1440FFFC	/* bnez        $v0, . + 4 + (-0x4 << 2) */
	.word	0x24840001	/* addiu       $a0, $a0, 0x1 */
	.word	0x00601021	/* addu        $v0, $v1, $zero */
	.globl	func_80017F88
func_80017F88:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
