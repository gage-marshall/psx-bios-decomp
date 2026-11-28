/*
 * qsort_sub: NON_MATCHING in src/rom/qsort.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	qsort_sub 2
qsort_sub:
	.frame	$sp, 0, $31
	.word	0x27BDFFC8	# addiu       $sp, $sp, -0x38
	.word	0xAFB70030	# sw          $s7, 0x30($sp)
	.word	0xAFB6002C	# sw          $s6, 0x2C($sp)
	.word	0xAFB50028	# sw          $s5, 0x28($sp)
	.word	0xAFB40024	# sw          $s4, 0x24($sp)
	.word	0xAFBF0034	# sw          $ra, 0x34($sp)
	.word	0xAFB30020	# sw          $s3, 0x20($sp)
	.word	0xAFB2001C	# sw          $s2, 0x1C($sp)
	.word	0xAFB10018	# sw          $s1, 0x18($sp)
	.word	0x00C0A021	# addu        $s4, $a2, $zero
	.word	0x00A0A821	# addu        $s5, $a1, $zero
	.word	0x00E0B021	# addu        $s6, $a3, $zero
	.word	0x0080B821	# addu        $s7, $a0, $zero
	.word	0xAFB00014	# sw          $s0, 0x14($sp)
	.word	0x02F5082A	# slt         $at, $s7, $s5
	.word	0x10200044	# beqz        $at, . + 4 + (0x44 << 2)
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x02F52021	# addu        $a0, $s7, $s5
	.word	0x04810002	# bgez        $a0, . + 4 + (0x2 << 2)
	.word	0x00800821	# addu        $at, $a0, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00012043	# sra         $a0, $at, 1
	.word	0x02A02821	# addu        $a1, $s5, $zero
	jal	qsort_swap
	.word	0x02803021	# addu        $a2, $s4, $zero
	.word	0x02B7082A	# slt         $at, $s5, $s7
	.word	0x26F1FFFF	# addiu       $s1, $s7, -0x1
	.word	0x1420002C	# bnez        $at, . + 4 + (0x2C << 2)
	.word	0x02A08021	# addu        $s0, $s5, $zero
	.word	0x02910019	# multu       $s4, $s1
	.word	0x00009012	# mflo        $s2
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x02950019	# multu       $s4, $s5
	.word	0x00009812	# mflo        $s3
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x3C02A001	# lui         $v0, 0xA001
	.word	0x8C429020	# lw          $v0, -0x6FE0($v0)
	.word	0x02549021	# addu        $s2, $s2, $s4
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x00522021	# addu        $a0, $v0, $s2
	.word	0x02C0F809	# jalr        $s6
	.word	0x00532821	# addu        $a1, $v0, $s3
	.word	0x04410003	# bgez        $v0, . + 4 + (0x3 << 2)
	.word	0x0230082A	# slt         $at, $s1, $s0
	.word	0x1420FFF6	# bnez        $at, . + 4 + (-0xA << 2)
	.word	0x00000000	# nop
	.word	0x2610FFFF	# addiu       $s0, $s0, -0x1
	.word	0x0230082A	# slt         $at, $s1, $s0
	.word	0x1020000C	# beqz        $at, . + 4 + (0xC << 2)
	.word	0x0230082A	# slt         $at, $s1, $s0
	.word	0x02900019	# multu       $s4, $s0
	.word	0x3C02A001	# lui         $v0, 0xA001
	.word	0x8C429020	# lw          $v0, -0x6FE0($v0)
	.word	0x00000000	# nop
	.word	0x00532821	# addu        $a1, $v0, $s3
	.word	0x00007012	# mflo        $t6
	.word	0x004E2021	# addu        $a0, $v0, $t6
	.word	0x02C0F809	# jalr        $s6
	.word	0x00000000	# nop
	.word	0x1C40FFF2	# bgtz        $v0, . + 4 + (-0xE << 2)
	.word	0x0230082A	# slt         $at, $s1, $s0
	.word	0x10200006	# beqz        $at, . + 4 + (0x6 << 2)
	.word	0x0230082A	# slt         $at, $s1, $s0
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x02002821	# addu        $a1, $s0, $zero
	jal	qsort_swap
	.word	0x02803021	# addu        $a2, $s4, $zero
	.word	0x0230082A	# slt         $at, $s1, $s0
	.word	0x1420FFDE	# bnez        $at, . + 4 + (-0x22 << 2)
	.word	0x00000000	# nop
	.word	0x02A02021	# addu        $a0, $s5, $zero
	.word	0x02202821	# addu        $a1, $s1, $zero
	jal	qsort_swap
	.word	0x02803021	# addu        $a2, $s4, $zero
	.word	0x02E02021	# addu        $a0, $s7, $zero
	.word	0x2625FFFF	# addiu       $a1, $s1, -0x1
	.word	0x02803021	# addu        $a2, $s4, $zero
	jal	qsort_sub
	.word	0x02C03821	# addu        $a3, $s6, $zero
	.word	0x1000FFBC	# b           . + 4 + (-0x44 << 2)
	.word	0x26370001	# addiu       $s7, $s1, 0x1
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x8FB00014	# lw          $s0, 0x14($sp)
	.word	0x8FB10018	# lw          $s1, 0x18($sp)
	.word	0x8FB2001C	# lw          $s2, 0x1C($sp)
	.word	0x8FB30020	# lw          $s3, 0x20($sp)
	.word	0x8FB40024	# lw          $s4, 0x24($sp)
	.word	0x8FB50028	# lw          $s5, 0x28($sp)
	.word	0x8FB6002C	# lw          $s6, 0x2C($sp)
	.word	0x8FB70030	# lw          $s7, 0x30($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0038	# addiu       $sp, $sp, 0x38
	.end	qsort_sub
	.set	reorder
