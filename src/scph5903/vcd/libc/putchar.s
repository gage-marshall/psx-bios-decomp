/*
 * scph5903/vcd/libc/putchar: SCPH-5903's Video CD control module: the PsyQ SDK's libc/putchar (1996 libc, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_putchar
vcd_putchar:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xA3A40010	/* sb          $a0, 0x10($sp) */
	.word	0x00042600	/* sll         $a0, $a0, 24 */
	.word	0x00042603	/* sra         $a0, $a0, 24 */
	.word	0x24020009	/* addiu       $v0, $zero, 0x9 */
	.word	0x1082000A	/* beq         $a0, $v0, . + 4 + (0xA << 2) */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0x2402000A	/* addiu       $v0, $zero, 0xA */
	.word	0x14820011	/* bne         $a0, $v0, . + 4 + (0x11 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C006180	/* jal         func_80018600 */
	.word	0x2404000D	/* addiu       $a0, $zero, 0xD */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC206F90	/* sw          $zero, 0x6F90($at) */
	.word	0x080061A7	/* j           func_8001869C */
	.word	0x24040001	/* addiu       $a0, $zero, 0x1 */
	.globl	func_80018640
func_80018640:
	.word	0x0C006180	/* jal         func_80018600 */
	.word	0x24040020	/* addiu       $a0, $zero, 0x20 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C426F90	/* lw          $v0, 0x6F90($v0) */
	.word	0x00000000	/* nop */
	.word	0x30420007	/* andi        $v0, $v0, 0x7 */
	.word	0x10400013	/* beqz        $v0, . + 4 + (0x13 << 2) */
	.word	0x00000000	/* nop */
	.word	0x08006190	/* j           func_80018640 */
	.word	0x00000000	/* nop */
	.word	0x93A20010	/* lbu         $v0, 0x10($sp) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8022A681	/* lb          $v0, -0x597F($at) */
	.word	0x00000000	/* nop */
	.word	0x30420097	/* andi        $v0, $v0, 0x97 */
	.word	0x10400006	/* beqz        $v0, . + 4 + (0x6 << 2) */
	.word	0x24040001	/* addiu       $a0, $zero, 0x1 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C426F90	/* lw          $v0, 0x6F90($v0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0xAC226F90	/* sw          $v0, 0x6F90($at) */
	.globl	func_8001869C
func_8001869C:
	.word	0x27A50010	/* addiu       $a1, $sp, 0x10 */
	.word	0x0C00621C	/* jal         func_80018870 */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
