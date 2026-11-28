/*
 * atoi: NON_MATCHING in src/rom/stdlib.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	atoi 2
atoi:
	.frame	$sp, 0, $31
	.word	0x27BDFFB0	# addiu       $sp, $sp, -0x50
	.word	0xAFB00014	# sw          $s0, 0x14($sp)
	.word	0xAFB60020	# sw          $s6, 0x20($sp)
	.word	0x00808021	# addu        $s0, $a0, $zero
	.word	0xAFB5001C	# sw          $s5, 0x1C($sp)
	.word	0xAFB20018	# sw          $s2, 0x18($sp)
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0x24160001	# addiu       $s6, $zero, 0x1
	.word	0x2415000A	# addiu       $s5, $zero, 0xA
	.word	0x16000003	# bnez        $s0, . + 4 + (0x3 << 2)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x10000055	# b           . + 4 + (0x55 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0xAFB10030	# sw          $s1, 0x30($sp)
	.word	0x82040000	# lb          $a0, 0x0($s0)
	.word	0x3C02BFC1	# lui         $v0, 0xBFC1
	.word	0x2442DDB0	# addiu       $v0, $v0, -0x2250
	.word	0x308E00FF	# andi        $t6, $a0, 0xFF
	.word	0x004E7821	# addu        $t7, $v0, $t6
	.word	0x81F80001	# lb          $t8, 0x1($t7)
	.word	0x00000000	# nop
	.word	0x33190008	# andi        $t9, $t8, 0x8
	.word	0x1320000A	# beqz        $t9, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x82040001	# lb          $a0, 0x1($s0)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x308800FF	# andi        $t0, $a0, 0xFF
	.word	0x00484821	# addu        $t1, $v0, $t0
	.word	0x812A0001	# lb          $t2, 0x1($t1)
	.word	0x00000000	# nop
	.word	0x314B0008	# andi        $t3, $t2, 0x8
	.word	0x1560FFF8	# bnez        $t3, . + 4 + (-0x8 << 2)
	.word	0x00000000	# nop
	.word	0x2402002D	# addiu       $v0, $zero, 0x2D
	.word	0x14440006	# bne         $v0, $a0, . + 4 + (0x6 << 2)
	.word	0x24010030	# addiu       $at, $zero, 0x30
	.word	0x82040001	# lb          $a0, 0x1($s0)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x1044FFFD	# beq         $v0, $a0, . + 4 + (-0x3 << 2)
	.word	0x0016B023	# negu        $s6, $s6
	.word	0x24010030	# addiu       $at, $zero, 0x30
	.word	0x14810017	# bne         $a0, $at, . + 4 + (0x17 << 2)
	.word	0x00000000	# nop
	.word	0x82040001	# lb          $a0, 0x1($s0)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0x00801021	# addu        $v0, $a0, $zero
	.word	0x82040001	# lb          $a0, 0x1($s0)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x1000000F	# b           . + 4 + (0xF << 2)
	.word	0x24150010	# addiu       $s5, $zero, 0x10
	.word	0x82040001	# lb          $a0, 0x1($s0)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0x24150002	# addiu       $s5, $zero, 0x2
	.word	0x24010042	# addiu       $at, $zero, 0x42
	.word	0x1041FFFA	# beq         $v0, $at, . + 4 + (-0x6 << 2)
	.word	0x24010058	# addiu       $at, $zero, 0x58
	.word	0x1041FFF4	# beq         $v0, $at, . + 4 + (-0xC << 2)
	.word	0x24010062	# addiu       $at, $zero, 0x62
	.word	0x1041FFF6	# beq         $v0, $at, . + 4 + (-0xA << 2)
	.word	0x24010078	# addiu       $at, $zero, 0x78
	.word	0x1041FFF0	# beq         $v0, $at, . + 4 + (-0x10 << 2)
	.word	0x00000000	# nop
	.word	0x24150008	# addiu       $s5, $zero, 0x8
	jal	todigit
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x0055082B	# sltu        $at, $v0, $s5
	.word	0x10200017	# beqz        $at, . + 4 + (0x17 << 2)
	.word	0x00408821	# addu        $s1, $v0, $zero
	.word	0x240CFFFF	# addiu       $t4, $zero, -0x1
	.word	0x0195001B	# divu        $zero, $t4, $s5
	.word	0xAFB40028	# sw          $s4, 0x28($sp)
	.word	0xAFB3002C	# sw          $s3, 0x2C($sp)
	.word	0x2413FFFF	# addiu       $s3, $zero, -0x1
	.word	0x0000A012	# mflo        $s4
	.word	0x16A00002	# bnez        $s5, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x02550019	# multu       $s2, $s5
	.word	0x82040000	# lb          $a0, 0x0($s0)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x00009012	# mflo        $s2
	.word	0x02519021	# addu        $s2, $s2, $s1
	jal	todigit
	.word	0x00000000	# nop
	.word	0x0055082B	# sltu        $at, $v0, $s5
	.word	0x1420FFF7	# bnez        $at, . + 4 + (-0x9 << 2)
	.word	0x00408821	# addu        $s1, $v0, $zero
	.word	0x8FB3002C	# lw          $s3, 0x2C($sp)
	.word	0x8FB40028	# lw          $s4, 0x28($sp)
	.word	0x00000000	# nop
	.word	0x02560019	# multu       $s2, $s6
	.word	0x8FB10030	# lw          $s1, 0x30($sp)
	.word	0x00001012	# mflo        $v0
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB00014	# lw          $s0, 0x14($sp)
	.word	0x8FB20018	# lw          $s2, 0x18($sp)
	.word	0x8FB5001C	# lw          $s5, 0x1C($sp)
	.word	0x8FB60020	# lw          $s6, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0050	# addiu       $sp, $sp, 0x50
	.end	atoi
	.set	reorder
