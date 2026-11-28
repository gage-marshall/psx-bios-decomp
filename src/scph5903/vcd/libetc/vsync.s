/*
 * scph5903/vcd/libetc/vsync: SCPH-5903's Video CD control module: the PsyQ SDK's libetc/vsync (1996 libetc, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_VSync
vcd_VSync:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2F0	/* lw          $v0, -0x5D10($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A2F4	/* lw          $v1, -0x5D0C($v1) */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x8C500000	/* lw          $s0, 0x0($v0) */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A2F8	/* lw          $v1, -0x5D08($v1) */
	.word	0x00000000	/* nop */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x04810005	/* bgez        $a0, . + 4 + (0x5 << 2) */
	.word	0x3051FFFF	/* andi        $s1, $v0, 0xFFFF */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A320	/* lw          $v0, -0x5CE0($v0) */
	.word	0x08004AEC	/* j           func_80012BB0 */
	.word	0x00000000	/* nop */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x10820036	/* beq         $a0, $v0, . + 4 + (0x36 << 2) */
	.word	0x02201021	/* addu        $v0, $s1, $zero */
	.word	0x18800007	/* blez        $a0, . + 4 + (0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2FC	/* lw          $v0, -0x5D04($v0) */
	.word	0x00000000	/* nop */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0x08004AC2	/* j           func_80012B08 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2FC	/* lw          $v0, -0x5D04($v0) */
	.word	0x00000000	/* nop */
	.globl	func_80012B08
func_80012B08:
	.word	0x18800002	/* blez        $a0, . + 4 + (0x2 << 2) */
	.word	0x00002821	/* addu        $a1, $zero, $zero */
	.word	0x2485FFFF	/* addiu       $a1, $a0, -0x1 */
	.word	0x0C004AF1	/* jal         vcd_v_wait */
	.word	0x00402021	/* addu        $a0, $v0, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2F0	/* lw          $v0, -0x5D10($v0) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C500000	/* lw          $s0, 0x0($v0) */
	.word	0x8C84A320	/* lw          $a0, -0x5CE0($a0) */
	.word	0x24050001	/* addiu       $a1, $zero, 0x1 */
	.word	0x0C004AF1	/* jal         vcd_v_wait */
	.word	0x24840001	/* addiu       $a0, $a0, 0x1 */
	.word	0x3C020008	/* lui         $v0, 0x8 */
	.word	0x02021024	/* and         $v0, $s0, $v0 */
	.word	0x10400010	/* beqz        $v0, . + 4 + (0x10 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A2F0	/* lw          $v1, -0x5D10($v1) */
	.word	0x00000000	/* nop */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0x02021026	/* xor         $v0, $s0, $v0 */
	.word	0x04400008	/* bltz        $v0, . + 4 + (0x8 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048000	/* lui         $a0, 0x8000 */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0x02021026	/* xor         $v0, $s0, $v0 */
	.word	0x00441024	/* and         $v0, $v0, $a0 */
	.word	0x1040FFFB	/* beqz        $v0, . + 4 + (-0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A320	/* lw          $v0, -0x5CE0($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A2F4	/* lw          $v1, -0x5D0C($v1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC22A2FC	/* sw          $v0, -0x5D04($at) */
	.word	0x8C630000	/* lw          $v1, 0x0($v1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x02201021	/* addu        $v0, $s1, $zero */
	.word	0xAC23A2F8	/* sw          $v1, -0x5D08($at) */
	.globl	func_80012BB0
func_80012BB0:
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_v_wait
vcd_v_wait:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0x00052BC0	/* sll         $a1, $a1, 15 */
	.word	0xAFA50010	/* sw          $a1, 0x10($sp) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A320	/* lw          $v0, -0x5CE0($v0) */
	.word	0x00000000	/* nop */
	.word	0x0044102A	/* slt         $v0, $v0, $a0 */
	.word	0x1040001A	/* beqz        $v0, . + 4 + (0x1A << 2) */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0x2403FFFF	/* addiu       $v1, $zero, -0x1 */
	.word	0x8FA20010	/* lw          $v0, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x8FA20010	/* lw          $v0, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x1443000B	/* bne         $v0, $v1, . + 4 + (0xB << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005FA8	/* jal         vcd_puts */
	.word	0x24848B50	/* addiu       $a0, $a0, -0x74B0 */
	.word	0x0C0061E8	/* jal         vcd_ChangeClearPAD */
	.word	0x00002021	/* addu        $a0, $zero, $zero */
	.word	0x24040003	/* addiu       $a0, $zero, 0x3 */
	.word	0x0C006208	/* jal         vcd_ChangeClearRCnt */
	.word	0x00002821	/* addu        $a1, $zero, $zero */
	.word	0x08004B13	/* j           func_80012C4C */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A320	/* lw          $v0, -0x5CE0($v0) */
	.word	0x00000000	/* nop */
	.word	0x0044102A	/* slt         $v0, $v0, $a0 */
	.word	0x1440FFE9	/* bnez        $v0, . + 4 + (-0x17 << 2) */
	.word	0x00000000	/* nop */
	.globl	func_80012C4C
func_80012C4C:
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
