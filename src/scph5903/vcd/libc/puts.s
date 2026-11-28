/*
 * scph5903/vcd/libc/puts: SCPH-5903's Video CD control module: the PsyQ SDK's libc/puts (1996 libc, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_puts
vcd_puts:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x16000006	/* bnez        $s0, . + 4 + (0x6 << 2) */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x3C108002	/* lui         $s0, 0x8002 */
	.word	0x08005FB2	/* j           func_80017EC8 */
	.word	0x26108FA0	/* addiu       $s0, $s0, -0x7060 */
	.word	0x0C006180	/* jal         func_80018600 */
	.word	0x00042603	/* sra         $a0, $a0, 24 */
	.globl	func_80017EC8
func_80017EC8:
	.word	0x92040000	/* lbu         $a0, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x00042600	/* sll         $a0, $a0, 24 */
	.word	0x1480FFFA	/* bnez        $a0, . + 4 + (-0x6 << 2) */
	.word	0x26100001	/* addiu       $s0, $s0, 0x1 */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x00000000	/* nop */
