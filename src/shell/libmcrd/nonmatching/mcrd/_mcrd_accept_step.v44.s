/*
 * _mcrd_accept_step: NON_MATCHING in src/shell/libmcrd/mcrd.c; its words as the ROM has them (v44).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	_mcrd_accept_step 2
_mcrd_accept_step:
	.frame	$sp, 0, $31
	.word	0x27BDFFE0	# addiu       $sp, $sp, -0x20
	.word	0xAFA40020	# sw          $a0, 0x20($sp)
	.word	0x8FAE0020	# lw          $t6, 0x20($sp)
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x8DC20000	# lw          $v0, 0x0($t6)
	.word	0x10000074	# b           . + 4 + (0x74 << 2)
	.word	0x00000000	# nop
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC20AB60	# sw          $zero, -0x54A0($at)
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC20AB5C	# sw          $zero, -0x54A4($at)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C01800C	# lui         $at, 0x800C
	la	$4, _mcrd_exist_step
	jal	_mcrd_push_step
	.word	0xAC22AB58	# sw          $v0, -0x54A8($at)
	.word	0x8FB80020	# lw          $t8, 0x20($sp)
	.word	0x240F000A	# addiu       $t7, $zero, 0xA
	.word	0x10000070	# b           . + 4 + (0x70 << 2)
	.word	0xAF0F0000	# sw          $t7, 0x0($t8)
	.word	0x3C02800C	# lui         $v0, 0x800C
	.word	0x8C42AAFC	# lw          $v0, -0x5504($v0)
	.word	0x00000000	# nop
	.word	0x1040000F	# beqz        $v0, . + 4 + (0xF << 2)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x14410011	# bne         $v0, $at, . + 4 + (0x11 << 2)
	.word	0x00000000	# nop
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x3C01800C	# lui         $at, 0x800C
	jal	_mcrd_clear_events
	.word	0xAC39AB60	# sw          $t9, -0x54A0($at)
	.word	0x3C04800C	# lui         $a0, 0x800C
	.word	0x8C84AB04	# lw          $a0, -0x54FC($a0)
	jal	A_card_write_test
	.word	0x00000000	# nop
	.word	0x8FA90020	# lw          $t1, 0x20($sp)
	.word	0x24080015	# addiu       $t0, $zero, 0x15
	.word	0x1000005D	# b           . + 4 + (0x5D << 2)
	.word	0xAD280000	# sw          $t0, 0x0($t1)
	.word	0x8FAB0020	# lw          $t3, 0x20($sp)
	.word	0x240A001E	# addiu       $t2, $zero, 0x1E
	.word	0x10000059	# b           . + 4 + (0x59 << 2)
	.word	0xAD6A0000	# sw          $t2, 0x0($t3)
	.word	0x10000058	# b           . + 4 + (0x58 << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	jal	_mcrd_test_hw
	.word	0x00000000	# nop
	.word	0x10400054	# beqz        $v0, . + 4 + (0x54 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	jal	_mcrd_wait_hw
	.word	0x00000000	# nop
	.word	0x8FAD0020	# lw          $t5, 0x20($sp)
	.word	0x240C001E	# addiu       $t4, $zero, 0x1E
	.word	0xADAC0000	# sw          $t4, 0x0($t5)
	jal	_mcrd_clear_events
	.word	0x00000000	# nop
	.word	0x3C04800C	# lui         $a0, 0x800C
	.word	0x8C84AB04	# lw          $a0, -0x54FC($a0)
	jal	A__card_load
	.word	0x00000000	# nop
	.word	0x8FAE0020	# lw          $t6, 0x20($sp)
	.word	0x00000000	# nop
	.word	0x8DCF0000	# lw          $t7, 0x0($t6)
	.word	0x00000000	# nop
	.word	0x25F80001	# addiu       $t8, $t7, 0x1
	.word	0x10000041	# b           . + 4 + (0x41 << 2)
	.word	0xADD80000	# sw          $t8, 0x0($t6)
	jal	_mcrd_test_sw
	.word	0x00000000	# nop
	.word	0x1040003E	# beqz        $v0, . + 4 + (0x3E << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	jal	_mcrd_wait_sw
	.word	0x00000000	# nop
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0x10000026	# b           . + 4 + (0x26 << 2)
	.word	0xAC22AB5C	# sw          $v0, -0x54A4($at)
	.word	0x24190004	# addiu       $t9, $zero, 0x4
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC39AAFC	# sw          $t9, -0x5504($at)
	.word	0x10000034	# b           . + 4 + (0x34 << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x3C08800C	# lui         $t0, 0x800C
	.word	0x8D08AB60	# lw          $t0, -0x54A0($t0)
	.word	0x00000000	# nop
	.word	0x11000005	# beqz        $t0, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x24090003	# addiu       $t1, $zero, 0x3
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0xAC29AAFC	# sw          $t1, -0x5504($at)
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC20AAFC	# sw          $zero, -0x5504($at)
	.word	0x10000027	# b           . + 4 + (0x27 << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x3C02800C	# lui         $v0, 0x800C
	.word	0x8C42AB58	# lw          $v0, -0x54A8($v0)
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0xAC22AB58	# sw          $v0, -0x54A8($at)
	.word	0x28410010	# slti        $at, $v0, 0x10
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x8FAA0020	# lw          $t2, 0x20($sp)
	.word	0x1000001B	# b           . + 4 + (0x1B << 2)
	.word	0xAD400000	# sw          $zero, 0x0($t2)
	.word	0x3C04800C	# lui         $a0, 0x800C
	.word	0x8C84AB5C	# lw          $a0, -0x54A4($a0)
	jal	_mcrd_result
	.word	0x00000000	# nop
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC22AAFC	# sw          $v0, -0x5504($at)
	.word	0x10000014	# b           . + 4 + (0x14 << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x1040FFDF	# beqz        $v0, . + 4 + (-0x21 << 2)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x1041FFEA	# beq         $v0, $at, . + 4 + (-0x16 << 2)
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0x1041FFD7	# beq         $v0, $at, . + 4 + (-0x29 << 2)
	.word	0x24190004	# addiu       $t9, $zero, 0x4
	.word	0x1000FFF1	# b           . + 4 + (-0xF << 2)
	.word	0x00000000	# nop
	.word	0x1040FF8C	# beqz        $v0, . + 4 + (-0x74 << 2)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x1041FF98	# beq         $v0, $at, . + 4 + (-0x68 << 2)
	.word	0x24010015	# addiu       $at, $zero, 0x15
	.word	0x1041FFAF	# beq         $v0, $at, . + 4 + (-0x51 << 2)
	.word	0x2401001E	# addiu       $at, $zero, 0x1E
	.word	0x1041FFB6	# beq         $v0, $at, . + 4 + (-0x4A << 2)
	.word	0x2401001F	# addiu       $at, $zero, 0x1F
	.word	0x1041FFC1	# beq         $v0, $at, . + 4 + (-0x3F << 2)
	.word	0x00000000	# nop
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0020	# addiu       $sp, $sp, 0x20
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	_mcrd_accept_step
	.set	reorder
