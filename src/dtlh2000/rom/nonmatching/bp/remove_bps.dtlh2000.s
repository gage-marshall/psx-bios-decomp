/*
 * remove_bps: NON_MATCHING in src/dtlh2000/rom/bp.c; its words as the ROM has them (dtlh2000).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	remove_bps 2
remove_bps:
	.frame	$sp, 0, $31
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0x3C03A001	# lui         $v1, 0xA001
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x2463B2D0	# addiu       $v1, $v1, -0x4D30
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x24040028	# addiu       $a0, $zero, 0x28
	.word	0x3C0EA000	# lui         $t6, 0xA000
	.word	0x8DCE0108	# lw          $t6, 0x108($t6)
	.word	0x0002C080	# sll         $t8, $v0, 2
	.word	0x8DCF0000	# lw          $t7, 0x0($t6)
	.word	0x3C0AA000	# lui         $t2, 0xA000
	.word	0x01F8C821	# addu        $t9, $t7, $t8
	.word	0x8F290008	# lw          $t1, 0x8($t9)
	.word	0x00026080	# sll         $t4, $v0, 2
	.word	0xAC690000	# sw          $t1, 0x0($v1)
	.word	0x8D4A0108	# lw          $t2, 0x108($t2)
	.word	0x3C0FA000	# lui         $t7, 0xA000
	.word	0x8D4B0000	# lw          $t3, 0x0($t2)
	.word	0x0002C880	# sll         $t9, $v0, 2
	.word	0x016C6821	# addu        $t5, $t3, $t4
	.word	0x8DAE000C	# lw          $t6, 0xC($t5)
	.word	0x3C0BA000	# lui         $t3, 0xA000
	.word	0xAC6E0004	# sw          $t6, 0x4($v1)
	.word	0x8DEF0108	# lw          $t7, 0x108($t7)
	.word	0x00026880	# sll         $t5, $v0, 2
	.word	0x8DF80000	# lw          $t8, 0x0($t7)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0x03194821	# addu        $t1, $t8, $t9
	.word	0x8D2A0010	# lw          $t2, 0x10($t1)
	.word	0x24630010	# addiu       $v1, $v1, 0x10
	.word	0xAC6AFFF8	# sw          $t2, -0x8($v1)
	.word	0x8D6B0108	# lw          $t3, 0x108($t3)
	.word	0x00000000	# nop
	.word	0x8D6C0000	# lw          $t4, 0x0($t3)
	.word	0x00000000	# nop
	.word	0x018D7021	# addu        $t6, $t4, $t5
	.word	0x8DCF0014	# lw          $t7, 0x14($t6)
	.word	0x1444FFE0	# bne         $v0, $a0, . + 4 + (-0x20 << 2)
	.word	0xAC6FFFFC	# sw          $t7, -0x4($v1)
	.word	0x3C18A001	# lui         $t8, 0xA001
	.word	0x8F18B360	# lw          $t8, -0x4CA0($t8)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x0301C824	# and         $t9, $t8, $at
	.word	0x13200005	# beqz        $t9, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x3C04A001	# lui         $a0, 0xA001
	.word	0x8C84B350	# lw          $a0, -0x4CB0($a0)
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0x24840004	# addiu       $a0, $a0, 0x4
	.word	0x3C04A001	# lui         $a0, 0xA001
	.word	0x8C84B350	# lw          $a0, -0x4CB0($a0)
	.word	0x00000000	# nop
	jal	find_bp
	.word	0x00000000	# nop
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0x3C04A001	# lui         $a0, 0xA001
	.word	0x3C07A001	# lui         $a3, 0xA001
	.word	0xAC229268	# sw          $v0, -0x6D98($at)
	.word	0x24E7B6F0	# addiu       $a3, $a3, -0x4910
	.word	0x2484B650	# addiu       $a0, $a0, -0x49B0
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x24060002	# addiu       $a2, $zero, 0x2
	.word	0x24080003	# addiu       $t0, $zero, 0x3
	.word	0x8C830000	# lw          $v1, 0x0($a0)
	.word	0x00000000	# nop
	.word	0x10600017	# beqz        $v1, . + 4 + (0x17 << 2)
	.word	0x00000000	# nop
	.word	0x10A30007	# beq         $a1, $v1, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x8C890008	# lw          $t1, 0x8($a0)
	.word	0x8C8A000C	# lw          $t2, 0xC($a0)
	.word	0x00000000	# nop
	.word	0xAD490000	# sw          $t1, 0x0($t2)
	.word	0x8C830000	# lw          $v1, 0x0($a0)
	.word	0x00000000	# nop
	.word	0x15030003	# bne         $t0, $v1, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x14460003	# bne         $v0, $a2, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x14C30004	# bne         $a2, $v1, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0xAC800000	# sw          $zero, 0x0($a0)
	.word	0x8C830000	# lw          $v1, 0x0($a0)
	.word	0x00000000	# nop
	.word	0x14A30004	# bne         $a1, $v1, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x8C8B0004	# lw          $t3, 0x4($a0)
	.word	0x00000000	# nop
	.word	0xAC8B0000	# sw          $t3, 0x0($a0)
	.word	0x24840010	# addiu       $a0, $a0, 0x10
	.word	0x0087082B	# sltu        $at, $a0, $a3
	.word	0x1420FFE3	# bnez        $at, . + 4 + (-0x1D << 2)
	.word	0x00000000	# nop
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	remove_bps
	.set	reorder
