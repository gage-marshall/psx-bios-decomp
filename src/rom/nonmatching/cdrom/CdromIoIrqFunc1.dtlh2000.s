/*
 * CdromIoIrqFunc1: NON_MATCHING in src/rom/cdrom.c; its words as the ROM has them (dtlh2000).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	CdromIoIrqFunc1 2
CdromIoIrqFunc1:
	.frame	$sp, 0, $31
	.word	0x3C03BFC1	# lui         $v1, 0xBFC1
	.word	0x8C6356D4	# lw          $v1, 0x56D4($v1)
	.word	0x27BDFFB8	# addiu       $sp, $sp, -0x48
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x8C6E0004	# lw          $t6, 0x4($v1)
	.word	0x00000000	# nop
	.word	0x31CF0004	# andi        $t7, $t6, 0x4
	.word	0x15E00003	# bnez        $t7, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000076	# b           . + 4 + (0x76 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8C620000	# lw          $v0, 0x0($v1)
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0x30580004	# andi        $t8, $v0, 0x4
	.word	0x17000003	# bnez        $t8, . + 4 + (0x3 << 2)
	.word	0xAC2293D0	# sw          $v0, -0x6C30($at)
	.word	0x1000006F	# b           . + 4 + (0x6F << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	.word	0x3C05BFC1	# lui         $a1, 0xBFC1
	.word	0x8CA556C4	# lw          $a1, 0x56C4($a1)
	.word	0x8C8456B8	# lw          $a0, 0x56B8($a0)
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0xA0860000	# sb          $a2, 0x0($a0)
	.word	0x90A20000	# lbu         $v0, 0x0($a1)
	.word	0x00000000	# nop
	.word	0x30470007	# andi        $a3, $v0, 0x7
	.word	0x30E700FF	# andi        $a3, $a3, 0xFF
	.word	0x10E00017	# beqz        $a3, . + 4 + (0x17 << 2)
	.word	0x30430018	# andi        $v1, $v0, 0x18
	.word	0xA0860000	# sb          $a2, 0x0($a0)
	.word	0x24190007	# addiu       $t9, $zero, 0x7
	.word	0xA0B90000	# sb          $t9, 0x0($a1)
	.word	0xAFA00028	# sw          $zero, 0x28($sp)
	.word	0x8FA80028	# lw          $t0, 0x28($sp)
	.word	0x00000000	# nop
	.word	0x29010004	# slti        $at, $t0, 0x4
	.word	0x1020000E	# beqz        $at, . + 4 + (0xE << 2)
	.word	0x30430018	# andi        $v1, $v0, 0x18
	.word	0x8FA90028	# lw          $t1, 0x28($sp)
	.word	0x00000000	# nop
	.word	0xAC090000	# sw          $t1, 0x0($zero)
	.word	0x8FAA0028	# lw          $t2, 0x28($sp)
	.word	0x00000000	# nop
	.word	0x254B0001	# addiu       $t3, $t2, 0x1
	.word	0xAFAB0028	# sw          $t3, 0x28($sp)
	.word	0x8FAC0028	# lw          $t4, 0x28($sp)
	.word	0x00000000	# nop
	.word	0x29810004	# slti        $at, $t4, 0x4
	.word	0x1420FFF5	# bnez        $at, . + 4 + (-0xB << 2)
	.word	0x00000000	# nop
	.word	0x30430018	# andi        $v1, $v0, 0x18
	.word	0x306300FF	# andi        $v1, $v1, 0xFF
	.word	0x10600016	# beqz        $v1, . + 4 + (0x16 << 2)
	.word	0x00E01021	# addu        $v0, $a3, $zero
	.word	0xA0860000	# sb          $a2, 0x0($a0)
	.word	0xA0A30000	# sb          $v1, 0x0($a1)
	.word	0xAFA00028	# sw          $zero, 0x28($sp)
	.word	0x8FAD0028	# lw          $t5, 0x28($sp)
	.word	0x00000000	# nop
	.word	0x29A10004	# slti        $at, $t5, 0x4
	.word	0x1020000E	# beqz        $at, . + 4 + (0xE << 2)
	.word	0x00E01021	# addu        $v0, $a3, $zero
	.word	0x8FAE0028	# lw          $t6, 0x28($sp)
	.word	0x00000000	# nop
	.word	0xAC0E0000	# sw          $t6, 0x0($zero)
	.word	0x8FAF0028	# lw          $t7, 0x28($sp)
	.word	0x00000000	# nop
	.word	0x25F80001	# addiu       $t8, $t7, 0x1
	.word	0xAFB80028	# sw          $t8, 0x28($sp)
	.word	0x8FB90028	# lw          $t9, 0x28($sp)
	.word	0x00000000	# nop
	.word	0x2B210004	# slti        $at, $t9, 0x4
	.word	0x1420FFF5	# bnez        $at, . + 4 + (-0xB << 2)
	.word	0x00000000	# nop
	.word	0x00E01021	# addu        $v0, $a3, $zero
	.word	0x2448FFFF	# addiu       $t0, $v0, -0x1
	.word	0x2D010005	# sltiu       $at, $t0, 0x5
	.word	0x10200021	# beqz        $at, . + 4 + (0x21 << 2)
	.word	0x00000000	# nop
	.word	0x00084080	# sll         $t0, $t0, 2
	.word	0x3C01BFC1	# lui         $at, 0xBFC1
	.word	0x00280821	# addu        $at, $at, $t0
	.word	0x8C282340	# lw          $t0, 0x2340($at)
	.word	0x00000000	# nop
	.word	0x01000008	# jr          $t0
	.word	0x00000000	# nop
LBFC0C6D4:
	jal	cd_int1
	.word	0xAFA30018	# sw          $v1, 0x18($sp)
	.word	0x8FA30018	# lw          $v1, 0x18($sp)
	.word	0x10000019	# b           . + 4 + (0x19 << 2)
	.word	0x00000000	# nop
LBFC0C6E8:
	jal	cd_int2
	.word	0xAFA30018	# sw          $v1, 0x18($sp)
	.word	0x8FA30018	# lw          $v1, 0x18($sp)
	.word	0x10000014	# b           . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
LBFC0C6FC:
	jal	cd_int3
	.word	0xAFA30018	# sw          $v1, 0x18($sp)
	.word	0x8FA30018	# lw          $v1, 0x18($sp)
	.word	0x1000000F	# b           . + 4 + (0xF << 2)
	.word	0x00000000	# nop
LBFC0C710:
	jal	cd_int4
	.word	0xAFA30018	# sw          $v1, 0x18($sp)
	.word	0x8FA30018	# lw          $v1, 0x18($sp)
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0x00000000	# nop
LBFC0C724:
	jal	cd_int5
	.word	0xAFA30018	# sw          $v1, 0x18($sp)
	.word	0x8FA30018	# lw          $v1, 0x18($sp)
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x14600003	# bnez        $v1, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000001	# b           . + 4 + (0x1 << 2)
	.word	0x00000000	# nop
	.word	0x1060000B	# beqz        $v1, . + 4 + (0xB << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x30690010	# andi        $t1, $v1, 0x10
	.word	0x11200005	# beqz        $t1, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cd_xfer_sector
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	jal	cd_xfer_sector
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0048	# addiu       $sp, $sp, 0x48
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	CdromIoIrqFunc1
	.set	reorder
	.rdata
	.align	2
	.word	LBFC0C6D4
	.word	LBFC0C6E8
	.word	LBFC0C6FC
	.word	LBFC0C710
	.word	LBFC0C724
	.text
