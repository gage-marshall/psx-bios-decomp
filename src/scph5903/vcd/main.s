/*
 * scph5903/vcd/main: SCPH-5903's Video CD control module, main (its own code, MIPS cc 3.x: not the BIOS compiler)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_main
vcd_main:
	.word	0x27BDFFC8	/* addiu       $sp, $sp, -0x38 */
	.globl	D_80010004
D_80010004:
	.word	0xAFA40038	/* sw          $a0, 0x38($sp) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x8FB00038	/* lw          $s0, 0x38($sp) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0x12000008	/* beqz        $s0, . + 4 + (0x8 << 2) */
	.word	0xAC206FA0	/* sw          $zero, 0x6FA0($at) */
	.word	0x24010001	/* addiu       $at, $zero, 0x1 */
	.word	0x12010009	/* beq         $s0, $at, . + 4 + (0x9 << 2) */
	.word	0x24010002	/* addiu       $at, $zero, 0x2 */
	.word	0x1201000B	/* beq         $s0, $at, . + 4 + (0xB << 2) */
	.word	0x00000000	/* nop */
	.word	0x1000000B	/* b           . + 4 + (0xB << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C00406B	/* jal         func_800101AC */
	.word	0x00000000	/* nop */
	.word	0x10000008	/* b           . + 4 + (0x8 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C0040CB	/* jal         func_8001032C */
	.word	0x00000000	/* nop */
	.word	0x10000004	/* b           . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C004836	/* jal         func_800120D8 */
	.word	0x00000000	/* nop */
	.word	0x00001025	/* move        $v0, $zero */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0038	/* addiu       $sp, $sp, 0x38 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
