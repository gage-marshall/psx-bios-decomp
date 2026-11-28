/*
 * _mcrd_writefile_step: NON_MATCHING in src/shell/libmcrd/mcrd.c; its words as the ROM has them (v44).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	_mcrd_writefile_step 2
_mcrd_writefile_step:
	.frame	$sp, 0, $31
	.word	0x27BDFFE0	# addiu       $sp, $sp, -0x20
	.word	0xAFA40020	# sw          $a0, 0x20($sp)
	.word	0x8FAE0020	# lw          $t6, 0x20($sp)
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x8DC20000	# lw          $v0, 0x0($t6)
	.word	0x10000074	# b           . + 4 + (0x74 << 2)
	.word	0x00000000	# nop
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C048004	# lui         $a0, 0x8004
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22A9D0	# sw          $v0, -0x5630($at)
	jal	_mcrd_push_step
	.word	0x2484FC18	# addiu       $a0, $a0, -0x3E8
	.word	0x8FB80020	# lw          $t8, 0x20($sp)
	.word	0x240F000A	# addiu       $t7, $zero, 0xA
	.word	0x10000074	# b           . + 4 + (0x74 << 2)
	.word	0xAF0F0000	# sw          $t7, 0x0($t8)
	.word	0x3C19800C	# lui         $t9, 0x800C
	.word	0x8F39AAFC	# lw          $t9, -0x5504($t9)
	.word	0x00000000	# nop
	.word	0x13200003	# beqz        $t9, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x1000006E	# b           . + 4 + (0x6E << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x3C04800C	# lui         $a0, 0x800C
	.word	0x2484AB18	# addiu       $a0, $a0, -0x54E8
	jal	func_8005AAF0
	.word	0x34058001	# ori         $a1, $zero, 0x8001
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0x04410006	# bgez        $v0, . + 4 + (0x6 << 2)
	.word	0xAC22AB08	# sw          $v0, -0x54F8($at)
	.word	0x24080005	# addiu       $t0, $zero, 0x5
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC28AAFC	# sw          $t0, -0x5504($at)
	.word	0x10000062	# b           . + 4 + (0x62 << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x3C04800C	# lui         $a0, 0x800C
	.word	0x3C05800C	# lui         $a1, 0x800C
	.word	0x8CA5AB0C	# lw          $a1, -0x54F4($a1)
	.word	0x8C84AB08	# lw          $a0, -0x54F8($a0)
	jal	B_lseek
	.word	0x00003021	# addu        $a2, $zero, $zero
	.word	0x3C05800C	# lui         $a1, 0x800C
	.word	0x8CA5AB0C	# lw          $a1, -0x54F4($a1)
	.word	0x00000000	# nop
	.word	0x1045000D	# beq         $v0, $a1, . + 4 + (0xD << 2)
	.word	0x8FAB0020	# lw          $t3, 0x20($sp)
	.word	0x3C04800C	# lui         $a0, 0x800C
	.word	0x8C84AB08	# lw          $a0, -0x54F8($a0)
	jal	B_lseek
	.word	0x00003021	# addu        $a2, $zero, $zero
	.word	0x3C09800C	# lui         $t1, 0x800C
	.word	0x8D29AB0C	# lw          $t1, -0x54F4($t1)
	.word	0x00000000	# nop
	.word	0x10490004	# beq         $v0, $t1, . + 4 + (0x4 << 2)
	.word	0x8FAB0020	# lw          $t3, 0x20($sp)
	.word	0x1000FFF6	# b           . + 4 + (-0xA << 2)
	.word	0x01202821	# addu        $a1, $t1, $zero
	.word	0x8FAB0020	# lw          $t3, 0x20($sp)
	.word	0x240A0014	# addiu       $t2, $zero, 0x14
	.word	0x10000047	# b           . + 4 + (0x47 << 2)
	.word	0xAD6A0000	# sw          $t2, 0x0($t3)
	jal	_mcrd_clear_events
	.word	0x00000000	# nop
	.word	0x3C04800C	# lui         $a0, 0x800C
	.word	0x3C05800C	# lui         $a1, 0x800C
	.word	0x3C06800C	# lui         $a2, 0x800C
	.word	0x8CC6AB10	# lw          $a2, -0x54F0($a2)
	.word	0x8CA5AB14	# lw          $a1, -0x54EC($a1)
	.word	0x8C84AB08	# lw          $a0, -0x54F8($a0)
	jal	func_8005AB20
	.word	0x00000000	# nop
	.word	0x1040000C	# beqz        $v0, . + 4 + (0xC << 2)
	.word	0x8FAD0020	# lw          $t5, 0x20($sp)
	.word	0x3C04800C	# lui         $a0, 0x800C
	.word	0x3C05800C	# lui         $a1, 0x800C
	.word	0x3C06800C	# lui         $a2, 0x800C
	.word	0x8CC6AB10	# lw          $a2, -0x54F0($a2)
	.word	0x8CA5AB14	# lw          $a1, -0x54EC($a1)
	.word	0x8C84AB08	# lw          $a0, -0x54F8($a0)
	jal	func_8005AB20
	.word	0x00000000	# nop
	.word	0x1440FFF7	# bnez        $v0, . + 4 + (-0x9 << 2)
	.word	0x00000000	# nop
	.word	0x8FAD0020	# lw          $t5, 0x20($sp)
	.word	0x240C001E	# addiu       $t4, $zero, 0x1E
	.word	0x1000002D	# b           . + 4 + (0x2D << 2)
	.word	0xADAC0000	# sw          $t4, 0x0($t5)
	jal	_mcrd_test_sw
	.word	0x00000000	# nop
	.word	0x1040002A	# beqz        $v0, . + 4 + (0x2A << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	jal	_mcrd_wait_sw
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x1441000D	# bne         $v0, $at, . + 4 + (0xD << 2)
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42A9D0	# lw          $v0, -0x5630($v0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0xAC22A9D0	# sw          $v0, -0x5630($at)
	.word	0x28410010	# slti        $at, $v0, 0x10
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x8FAF0020	# lw          $t7, 0x20($sp)
	.word	0x240E000B	# addiu       $t6, $zero, 0xB
	.word	0x10000018	# b           . + 4 + (0x18 << 2)
	.word	0xADEE0000	# sw          $t6, 0x0($t7)
	jal	_mcrd_result
	.word	0x00000000	# nop
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC22AAFC	# sw          $v0, -0x5504($at)
	.word	0x3C04800C	# lui         $a0, 0x800C
	.word	0x8C84AB08	# lw          $a0, -0x54F8($a0)
	jal	func_8005AB10
	.word	0x00000000	# nop
	.word	0x2418FFFF	# addiu       $t8, $zero, -0x1
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC38AB08	# sw          $t8, -0x54F8($at)
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x1040FF8C	# beqz        $v0, . + 4 + (-0x74 << 2)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x1041FF94	# beq         $v0, $at, . + 4 + (-0x6C << 2)
	.word	0x2401000B	# addiu       $at, $zero, 0xB
	.word	0x1041FFA5	# beq         $v0, $at, . + 4 + (-0x5B << 2)
	.word	0x24010014	# addiu       $at, $zero, 0x14
	.word	0x1041FFBD	# beq         $v0, $at, . + 4 + (-0x43 << 2)
	.word	0x2401001E	# addiu       $at, $zero, 0x1E
	.word	0x1041FFD5	# beq         $v0, $at, . + 4 + (-0x2B << 2)
	.word	0x00000000	# nop
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0020	# addiu       $sp, $sp, 0x20
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	_mcrd_writefile_step
	.set	reorder
