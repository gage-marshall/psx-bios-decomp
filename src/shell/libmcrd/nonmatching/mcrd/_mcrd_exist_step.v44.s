/*
 * _mcrd_exist_step: NON_MATCHING in src/shell/libmcrd/mcrd.c; its words as the ROM has them (v44).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	_mcrd_exist_step 2
_mcrd_exist_step:
	.frame	$sp, 0, $31
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x00801821	# addu        $v1, $a0, $zero
	.word	0x8C620000	# lw          $v0, 0x0($v1)
	.word	0x10000069	# b           . + 4 + (0x69 << 2)
	.word	0x00000000	# nop
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC22AB50	# sw          $v0, -0x54B0($at)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC24AB54	# sw          $a0, -0x54AC($at)
	jal	_mcrd_clear_events
	.word	0xAFA30018	# sw          $v1, 0x18($sp)
	.word	0x8FA30018	# lw          $v1, 0x18($sp)
	.word	0x240E000A	# addiu       $t6, $zero, 0xA
	.word	0xAC6E0000	# sw          $t6, 0x0($v1)
	.word	0x3C04800C	# lui         $a0, 0x800C
	.word	0x8C84AB04	# lw          $a0, -0x54FC($a0)
	jal	func_8005AB50
	.word	0xAFA30018	# sw          $v1, 0x18($sp)
	.word	0x8FA30018	# lw          $v1, 0x18($sp)
	.word	0x00000000	# nop
	.word	0x8C6F0000	# lw          $t7, 0x0($v1)
	.word	0x00000000	# nop
	.word	0x25F80001	# addiu       $t8, $t7, 0x1
	.word	0x10000059	# b           . + 4 + (0x59 << 2)
	.word	0xAC780000	# sw          $t8, 0x0($v1)
	jal	_mcrd_test_sw
	.word	0xAFA30018	# sw          $v1, 0x18($sp)
	.word	0x8FA30018	# lw          $v1, 0x18($sp)
	.word	0x10400055	# beqz        $v0, . + 4 + (0x55 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	jal	_mcrd_wait_sw
	.word	0xAFA30018	# sw          $v1, 0x18($sp)
	.word	0x8FA30018	# lw          $v1, 0x18($sp)
	.word	0x10400016	# beqz        $v0, . + 4 + (0x16 << 2)
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x10410029	# beq         $v0, $at, . + 4 + (0x29 << 2)
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0x14410033	# bne         $v0, $at, . + 4 + (0x33 << 2)
	.word	0x00000000	# nop
	.word	0x3C08800C	# lui         $t0, 0x800C
	.word	0x8D08AB04	# lw          $t0, -0x54FC($t0)
	.word	0x3C19800C	# lui         $t9, 0x800C
	.word	0x8F39AAF0	# lw          $t9, -0x5510($t9)
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0x01095004	# sllv        $t2, $t1, $t0
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0x032A5825	# or          $t3, $t9, $t2
	.word	0xAC2BAAF0	# sw          $t3, -0x5510($at)
	.word	0x3C01800C	# lui         $at, 0x800C
	jal	_mcrd_result
	.word	0xAC24AB54	# sw          $a0, -0x54AC($at)
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC22AAFC	# sw          $v0, -0x5504($at)
	.word	0x1000003B	# b           . + 4 + (0x3B << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x3C0C800C	# lui         $t4, 0x800C
	.word	0x8D8CAB04	# lw          $t4, -0x54FC($t4)
	.word	0x3C0E800C	# lui         $t6, 0x800C
	.word	0x8DCEAAF0	# lw          $t6, -0x5510($t6)
	.word	0x240D0001	# addiu       $t5, $zero, 0x1
	.word	0x018D1004	# sllv        $v0, $t5, $t4
	.word	0x01C27824	# and         $t7, $t6, $v0
	.word	0x15E00007	# bnez        $t7, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x3C18800C	# lui         $t8, 0x800C
	.word	0x8F18AAF0	# lw          $t8, -0x5510($t8)
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0x03024825	# or          $t1, $t8, $v0
	.word	0x24040004	# addiu       $a0, $zero, 0x4
	.word	0xAC29AAF0	# sw          $t1, -0x5510($at)
	.word	0x3C01800C	# lui         $at, 0x800C
	jal	_mcrd_result
	.word	0xAC24AB54	# sw          $a0, -0x54AC($at)
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC22AAFC	# sw          $v0, -0x5504($at)
	.word	0x10000025	# b           . + 4 + (0x25 << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x3C02800C	# lui         $v0, 0x800C
	.word	0x8C42AB50	# lw          $v0, -0x54B0($v0)
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0xAC22AB50	# sw          $v0, -0x54B0($at)
	.word	0x28410010	# slti        $at, $v0, 0x10
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC24AB54	# sw          $a0, -0x54AC($at)
	.word	0x2408000A	# addiu       $t0, $zero, 0xA
	.word	0x10000018	# b           . + 4 + (0x18 << 2)
	.word	0xAC680000	# sw          $t0, 0x0($v1)
	.word	0x3C0A800C	# lui         $t2, 0x800C
	.word	0x8D4AAB04	# lw          $t2, -0x54FC($t2)
	.word	0x3C19800C	# lui         $t9, 0x800C
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0x8F39AAF0	# lw          $t9, -0x5510($t9)
	.word	0x014B6804	# sllv        $t5, $t3, $t2
	.word	0x01A06027	# not         $t4, $t5
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0x032C7024	# and         $t6, $t9, $t4
	.word	0xAC2EAAF0	# sw          $t6, -0x5510($at)
	.word	0x3C01800C	# lui         $at, 0x800C
	jal	_mcrd_result
	.word	0xAC24AB54	# sw          $a0, -0x54AC($at)
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC22AAFC	# sw          $v0, -0x5504($at)
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x1040FF97	# beqz        $v0, . + 4 + (-0x69 << 2)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x1041FFA0	# beq         $v0, $at, . + 4 + (-0x60 << 2)
	.word	0x2401000B	# addiu       $at, $zero, 0xB
	.word	0x1041FFA9	# beq         $v0, $at, . + 4 + (-0x57 << 2)
	.word	0x00000000	# nop
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	_mcrd_exist_step
	.set	reorder
