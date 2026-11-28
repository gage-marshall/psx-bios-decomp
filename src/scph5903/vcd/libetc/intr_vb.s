/*
 * scph5903/vcd/libetc/intr_vb: SCPH-5903's Video CD control module: the PsyQ SDK's libetc/intr_vb (1996 libetc, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_startIntrVSync
vcd_startIntrVSync:
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A324	/* lw          $v1, -0x5CDC($v1) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x24020107	/* addiu       $v0, $zero, 0x107 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0xAC20A320	/* sw          $zero, -0x5CE0($at) */
	.word	0x2484A300	/* addiu       $a0, $a0, -0x5D00 */
	.word	0x0C004B55	/* jal         vcd_vb_memclr */
	.word	0x24050008	/* addiu       $a1, $zero, 0x8 */
	.word	0x3C058001	/* lui         $a1, 0x8001 */
	.word	0x24A52CB4	/* addiu       $a1, $a1, 0x2CB4 */
	.word	0x0C0048EC	/* jal         vcd_InterruptCallback */
	.word	0x00002021	/* addu        $a0, $zero, $zero */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x3C028001	/* lui         $v0, 0x8001 */
	.word	0x24422D28	/* addiu       $v0, $v0, 0x2D28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_trapIntrVSync
vcd_trapIntrVSync:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A320	/* lw          $v0, -0x5CE0($v0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0xAC22A320	/* sw          $v0, -0x5CE0($at) */
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x3C108002	/* lui         $s0, 0x8002 */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x8C42A320	/* lw          $v0, -0x5CE0($v0) */
	.word	0x00008821	/* addu        $s1, $zero, $zero */
	.word	0x2610A300	/* addiu       $s0, $s0, -0x5D00 */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0x8E020000	/* lw          $v0, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x26100004	/* addiu       $s0, $s0, 0x4 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00000000	/* nop */
	.word	0x26310001	/* addiu       $s1, $s1, 0x1 */
	.word	0x2A220008	/* slti        $v0, $s1, 0x8 */
	.word	0x1440FFF7	/* bnez        $v0, . + 4 + (-0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_setIntrVSync
vcd_setIntrVSync:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A300	/* addiu       $v0, $v0, -0x5D00 */
	.word	0x00042080	/* sll         $a0, $a0, 2 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x00000000	/* nop */
	.word	0x10A20002	/* beq         $a1, $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0xAC850000	/* sw          $a1, 0x0($a0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_vb_memclr
vcd_vb_memclr:
	.word	0x27BDFFF8	/* addiu       $sp, $sp, -0x8 */
	.word	0x10A00006	/* beqz        $a1, . + 4 + (0x6 << 2) */
	.word	0x24A2FFFF	/* addiu       $v0, $a1, -0x1 */
	.word	0x2403FFFF	/* addiu       $v1, $zero, -0x1 */
	.word	0xAC800000	/* sw          $zero, 0x0($a0) */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0x1443FFFD	/* bne         $v0, $v1, . + 4 + (-0x3 << 2) */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0008	/* addiu       $sp, $sp, 0x8 */
	.word	0x00000000	/* nop */
