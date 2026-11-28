/*
 * scph5903/vcd/libetc/pad: SCPH-5903's Video CD control module: the PsyQ SDK's libetc/pad (1996 libetc, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_PadInit
vcd_PadInit:
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC246FA8	/* sw          $a0, 0x6FA8($at) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x0C0048E0	/* jal         vcd_ResetCallback */
	.word	0xAC22AA30	/* sw          $v0, -0x55D0($at) */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x24A5AA30	/* addiu       $a1, $a1, -0x55D0 */
	.word	0x3C042000	/* lui         $a0, 0x2000 */
	.word	0x0C0061EC	/* jal         vcd_PAD_init */
	.word	0x34840001	/* ori         $a0, $a0, 0x1 */
	.word	0x0C0061E8	/* jal         vcd_ChangeClearPAD */
	.word	0x00002021	/* addu        $a0, $zero, $zero */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_PadRead
vcd_PadRead:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x0C0061F0	/* jal         vcd_PAD_dr */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42AA30	/* lw          $v0, -0x55D0($v0) */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00021027	/* nor         $v0, $zero, $v0 */
	.globl	vcd_PadStop
vcd_PadStop:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x0C0061F4	/* jal         vcd_StopPAD */
	.word	0x00000000	/* nop */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
