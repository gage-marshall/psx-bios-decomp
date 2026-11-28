/*
 * _dws: NON_MATCHING in src/shell/libgpu/sys.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	_dws 2
_dws:
	.frame	$sp, 0, $31
	.word	0x27BDFFC0	# addiu       $sp, $sp, -0x40
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFB10020	# sw          $s1, 0x20($sp)
	.word	0xAFB0001C	# sw          $s0, 0x1C($sp)
	.word	0x848E0000	# lh          $t6, 0x0($a0)
	.word	0x00A08821	# addu        $s1, $a1, $zero
	.word	0xA7AE0028	# sh          $t6, 0x28($sp)
	.word	0x848F0002	# lh          $t7, 0x2($a0)
	.word	0x00003021	# addu        $a2, $zero, $zero
	.word	0xA7AF002A	# sh          $t7, 0x2A($sp)
	.word	0x84980004	# lh          $t8, 0x4($a0)
	.word	0x00000000	# nop
	.word	0xA7B8002C	# sh          $t8, 0x2C($sp)
	.word	0x84990006	# lh          $t9, 0x6($a0)
	.word	0x87A8002C	# lh          $t0, 0x2C($sp)
	.word	0xA7B9002E	# sh          $t9, 0x2E($sp)
	.word	0x05010004	# bgez        $t0, . + 4 + (0x4 << 2)
	.word	0x87A9002C	# lh          $t1, 0x2C($sp)
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0xA7A0002C	# sh          $zero, 0x2C($sp)
	.word	0x87A9002C	# lh          $t1, 0x2C($sp)
	.word	0x00000000	# nop
	.word	0x29210400	# slti        $at, $t1, 0x400
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x87A3002C	# lh          $v1, 0x2C($sp)
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x240303FF	# addiu       $v1, $zero, 0x3FF
	.word	0x87A3002C	# lh          $v1, 0x2C($sp)
	.word	0x00000000	# nop
	.word	0xA7A3002C	# sh          $v1, 0x2C($sp)
	.word	0x87AA002E	# lh          $t2, 0x2E($sp)
	.word	0x00000000	# nop
	.word	0x05410003	# bgez        $t2, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000018	# b           . + 4 + (0x18 << 2)
	.word	0xA7A0002E	# sh          $zero, 0x2E($sp)
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C639294	# lw          $v1, -0x6D6C($v1)
	.word	0x00000000	# nop
	.word	0x10600004	# beqz        $v1, . + 4 + (0x4 << 2)
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x240203FF	# addiu       $v0, $zero, 0x3FF
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x87AB002E	# lh          $t3, 0x2E($sp)
	.word	0x00000000	# nop
	.word	0x004B082A	# slt         $at, $v0, $t3
	.word	0x10200008	# beqz        $at, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x10600004	# beqz        $v1, . + 4 + (0x4 << 2)
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x240203FF	# addiu       $v0, $zero, 0x3FF
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x87A3002E	# lh          $v1, 0x2E($sp)
	.word	0x00000000	# nop
	.word	0xA7A3002E	# sh          $v1, 0x2E($sp)
	.word	0x87AC0028	# lh          $t4, 0x28($sp)
	.word	0x00000000	# nop
	.word	0x29810400	# slti        $at, $t4, 0x400
	.word	0x14200009	# bnez        $at, . + 4 + (0x9 << 2)
	.word	0x87AF002C	# lh          $t7, 0x2C($sp)
	.word	0x258DFC00	# addiu       $t5, $t4, -0x400
	.word	0x05A10002	# bgez        $t5, . + 4 + (0x2 << 2)
	.word	0x01A00821	# addu        $at, $t5, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00017043	# sra         $t6, $at, 1
	.word	0xA7AE0028	# sh          $t6, 0x28($sp)
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x87AF002C	# lh          $t7, 0x2C($sp)
	.word	0x87B8002E	# lh          $t8, 0x2E($sp)
	.word	0xAFA60030	# sw          $a2, 0x30($sp)
	.word	0x01F80019	# multu       $t7, $t8
	.word	0x0000C812	# mflo        $t9
	.word	0x27280001	# addiu       $t0, $t9, 0x1
	.word	0x05010002	# bgez        $t0, . + 4 + (0x2 << 2)
	.word	0x01000821	# addu        $at, $t0, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00014843	# sra         $t1, $at, 1
	jal	gpu_timeout_arm
	.word	0xAFA9003C	# sw          $t1, 0x3C($sp)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4A92E4	# lw          $t2, -0x6D1C($t2)
	.word	0x3C100400	# lui         $s0, 0x400
	.word	0x8D4B0000	# lw          $t3, 0x0($t2)
	.word	0x00000000	# nop
	.word	0x01706024	# and         $t4, $t3, $s0
	.word	0x1580000D	# bnez        $t4, . + 4 + (0xD << 2)
	.word	0x00000000	# nop
	jal	gpu_timeout_check
	.word	0x00000000	# nop
	.word	0x14400009	# bnez        $v0, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DAD92E4	# lw          $t5, -0x6D1C($t5)
	.word	0x00000000	# nop
	.word	0x8DAE0000	# lw          $t6, 0x0($t5)
	.word	0x00000000	# nop
	.word	0x01D07824	# and         $t7, $t6, $s0
	.word	0x11E0FFF5	# beqz        $t7, . + 4 + (-0xB << 2)
	.word	0x00000000	# nop
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x8CA592E0	# lw          $a1, -0x6D20($a1)
	.word	0x3C180100	# lui         $t8, 0x100
	.word	0xACB80000	# sw          $t8, 0x0($a1)
	.word	0x8FB90030	# lw          $t9, 0x30($sp)
	.word	0x00000000	# nop
	.word	0x13200005	# beqz        $t9, . + 4 + (0x5 << 2)
	.word	0x3C09A000	# lui         $t1, 0xA000
	.word	0x3C08B000	# lui         $t0, 0xB000
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0xACA80000	# sw          $t0, 0x0($a1)
	.word	0x3C09A000	# lui         $t1, 0xA000
	.word	0xACA90000	# sw          $t1, 0x0($a1)
	.word	0x8FA6003C	# lw          $a2, 0x3C($sp)
	.word	0x8FAA0028	# lw          $t2, 0x28($sp)
	.word	0x00000000	# nop
	.word	0xACAA0000	# sw          $t2, 0x0($a1)
	.word	0x8FAB002C	# lw          $t3, 0x2C($sp)
	.word	0x00000000	# nop
	.word	0xACAB0000	# sw          $t3, 0x0($a1)
	.word	0x04C10004	# bgez        $a2, . + 4 + (0x4 << 2)
	.word	0x30C4000F	# andi        $a0, $a2, 0xF
	.word	0x10800002	# beqz        $a0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x2484FFF0	# addiu       $a0, $a0, -0x10
	.word	0x00801821	# addu        $v1, $a0, $zero
	.word	0x10600007	# beqz        $v1, . + 4 + (0x7 << 2)
	.word	0x2482FFFF	# addiu       $v0, $a0, -0x1
	.word	0x8E2C0000	# lw          $t4, 0x0($s1)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x2442FFFF	# addiu       $v0, $v0, -0x1
	.word	0x26310004	# addiu       $s1, $s1, 0x4
	.word	0x1460FFFB	# bnez        $v1, . + 4 + (-0x5 << 2)
	.word	0xACAC0000	# sw          $t4, 0x0($a1)
	.word	0x04C10002	# bgez        $a2, . + 4 + (0x2 << 2)
	.word	0x00C00821	# addu        $at, $a2, $zero
	.word	0x2421000F	# addiu       $at, $at, 0xF
	.word	0x00011103	# sra         $v0, $at, 4
	.word	0x10400019	# beqz        $v0, . + 4 + (0x19 << 2)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8C639300	# lw          $v1, -0x6D00($v1)
	.word	0x8DCE92E4	# lw          $t6, -0x6D1C($t6)
	.word	0x3C0D0400	# lui         $t5, 0x400
	.word	0x35AD0002	# ori         $t5, $t5, 0x2
	.word	0xADCD0000	# sw          $t5, 0x0($t6)
	.word	0x8C6F0000	# lw          $t7, 0x0($v1)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x35F80800	# ori         $t8, $t7, 0x800
	.word	0xAC780000	# sw          $t8, 0x0($v1)
	.word	0x8F3992E8	# lw          $t9, -0x6D18($t9)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0xAF310000	# sw          $s1, 0x0($t9)
	.word	0x8D4A92EC	# lw          $t2, -0x6D14($t2)
	.word	0x00024400	# sll         $t0, $v0, 16
	.word	0x35090010	# ori         $t1, $t0, 0x10
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0xAD490000	# sw          $t1, 0x0($t2)
	.word	0x8D8C92F0	# lw          $t4, -0x6D10($t4)
	.word	0x3C0B0100	# lui         $t3, 0x100
	.word	0x356B0201	# ori         $t3, $t3, 0x201
	.word	0xAD8B0000	# sw          $t3, 0x0($t4)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB0001C	# lw          $s0, 0x1C($sp)
	.word	0x8FB10020	# lw          $s1, 0x20($sp)
	.word	0x27BD0040	# addiu       $sp, $sp, 0x40
	.word	0x03E00008	# jr          $ra
	.word	0x00001021	# addu        $v0, $zero, $zero
	.end	_dws
	.set	reorder
