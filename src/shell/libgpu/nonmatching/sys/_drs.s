/*
 * _drs: NON_MATCHING in src/shell/libgpu/sys.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	_drs 2
_drs:
	.frame	$sp, 0, $31
	.word	0x27BDFFB0	# addiu       $sp, $sp, -0x50
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0xAFB10018	# sw          $s1, 0x18($sp)
	.word	0x848E0000	# lh          $t6, 0x0($a0)
	.word	0x00A08821	# addu        $s1, $a1, $zero
	.word	0xA7AE0048	# sh          $t6, 0x48($sp)
	.word	0x848F0002	# lh          $t7, 0x2($a0)
	.word	0x00000000	# nop
	.word	0xA7AF004A	# sh          $t7, 0x4A($sp)
	.word	0x84980004	# lh          $t8, 0x4($a0)
	.word	0x00000000	# nop
	.word	0xA7B8004C	# sh          $t8, 0x4C($sp)
	.word	0x84990006	# lh          $t9, 0x6($a0)
	.word	0x87A8004C	# lh          $t0, 0x4C($sp)
	.word	0xA7B9004E	# sh          $t9, 0x4E($sp)
	.word	0x05010004	# bgez        $t0, . + 4 + (0x4 << 2)
	.word	0x87A9004C	# lh          $t1, 0x4C($sp)
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0xA7A0004C	# sh          $zero, 0x4C($sp)
	.word	0x87A9004C	# lh          $t1, 0x4C($sp)
	.word	0x00000000	# nop
	.word	0x29210400	# slti        $at, $t1, 0x400
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x87A3004C	# lh          $v1, 0x4C($sp)
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x240303FF	# addiu       $v1, $zero, 0x3FF
	.word	0x87A3004C	# lh          $v1, 0x4C($sp)
	.word	0x00000000	# nop
	.word	0xA7A3004C	# sh          $v1, 0x4C($sp)
	.word	0x87AA004E	# lh          $t2, 0x4E($sp)
	.word	0x00000000	# nop
	.word	0x05410003	# bgez        $t2, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000018	# b           . + 4 + (0x18 << 2)
	.word	0xA7A0004E	# sh          $zero, 0x4E($sp)
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C639294	# lw          $v1, -0x6D6C($v1)
	.word	0x00000000	# nop
	.word	0x10600004	# beqz        $v1, . + 4 + (0x4 << 2)
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x240203FF	# addiu       $v0, $zero, 0x3FF
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x87AB004E	# lh          $t3, 0x4E($sp)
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
	.word	0x87A3004E	# lh          $v1, 0x4E($sp)
	.word	0x00000000	# nop
	.word	0xA7A3004E	# sh          $v1, 0x4E($sp)
	.word	0x87AC004C	# lh          $t4, 0x4C($sp)
	.word	0x87AD004E	# lh          $t5, 0x4E($sp)
	.word	0x00000000	# nop
	.word	0x018D0019	# multu       $t4, $t5
	.word	0x00003812	# mflo        $a3
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0x04E10002	# bgez        $a3, . + 4 + (0x2 << 2)
	.word	0x00E00821	# addu        $at, $a3, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00013843	# sra         $a3, $at, 1
	.word	0x14E00003	# bnez        $a3, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x1000005F	# b           . + 4 + (0x5F << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C068008	# lui         $a2, 0x8008
	.word	0x8CC692E4	# lw          $a2, -0x6D1C($a2)
	.word	0xAFB00024	# sw          $s0, 0x24($sp)
	.word	0x8CCE0000	# lw          $t6, 0x0($a2)
	.word	0x3C100400	# lui         $s0, 0x400
	.word	0x01D07824	# and         $t7, $t6, $s0
	.word	0x15E00016	# bnez        $t7, . + 4 + (0x16 << 2)
	.word	0x00000000	# nop
	.word	0xAFA70044	# sw          $a3, 0x44($sp)
	.word	0x8FA70044	# lw          $a3, 0x44($sp)
	jal	gpu_timeout_check
	.word	0x00000000	# nop
	.word	0x10400006	# beqz        $v0, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C068008	# lui         $a2, 0x8008
	.word	0x8CC692E4	# lw          $a2, -0x6D1C($a2)
	.word	0x8FA70044	# lw          $a3, 0x44($sp)
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x3C068008	# lui         $a2, 0x8008
	.word	0x8CC692E4	# lw          $a2, -0x6D1C($a2)
	.word	0x00000000	# nop
	.word	0x8CD80000	# lw          $t8, 0x0($a2)
	.word	0x00000000	# nop
	.word	0x0310C824	# and         $t9, $t8, $s0
	.word	0x1320FFF0	# beqz        $t9, . + 4 + (-0x10 << 2)
	.word	0x8FA70044	# lw          $a3, 0x44($sp)
	.word	0x8FA70044	# lw          $a3, 0x44($sp)
	.word	0x00000000	# nop
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x8CA592E0	# lw          $a1, -0x6D20($a1)
	.word	0x3C080100	# lui         $t0, 0x100
	.word	0x3C09C000	# lui         $t1, 0xC000
	.word	0xACA80000	# sw          $t0, 0x0($a1)
	.word	0xACA90000	# sw          $t1, 0x0($a1)
	.word	0x8FAA0048	# lw          $t2, 0x48($sp)
	.word	0x3C020800	# lui         $v0, 0x800
	.word	0xACAA0000	# sw          $t2, 0x0($a1)
	.word	0x8FAB004C	# lw          $t3, 0x4C($sp)
	.word	0x00000000	# nop
	.word	0xACAB0000	# sw          $t3, 0x0($a1)
	.word	0x8CCC0000	# lw          $t4, 0x0($a2)
	.word	0x00000000	# nop
	.word	0x01826824	# and         $t5, $t4, $v0
	.word	0x15A00006	# bnez        $t5, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x8CCE0000	# lw          $t6, 0x0($a2)
	.word	0x00000000	# nop
	.word	0x01C27824	# and         $t7, $t6, $v0
	.word	0x11E0FFFC	# beqz        $t7, . + 4 + (-0x4 << 2)
	.word	0x00000000	# nop
	.word	0x04E10004	# bgez        $a3, . + 4 + (0x4 << 2)
	.word	0x30E4000F	# andi        $a0, $a3, 0xF
	.word	0x10800002	# beqz        $a0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x2484FFF0	# addiu       $a0, $a0, -0x10
	.word	0x00801821	# addu        $v1, $a0, $zero
	.word	0x10600007	# beqz        $v1, . + 4 + (0x7 << 2)
	.word	0x2482FFFF	# addiu       $v0, $a0, -0x1
	.word	0x8CB80000	# lw          $t8, 0x0($a1)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x2442FFFF	# addiu       $v0, $v0, -0x1
	.word	0x26310004	# addiu       $s1, $s1, 0x4
	.word	0x1460FFFB	# bnez        $v1, . + 4 + (-0x5 << 2)
	.word	0xAE38FFFC	# sw          $t8, -0x4($s1)
	.word	0x04E10002	# bgez        $a3, . + 4 + (0x2 << 2)
	.word	0x00E00821	# addu        $at, $a3, $zero
	.word	0x2421000F	# addiu       $at, $at, 0xF
	.word	0x00011103	# sra         $v0, $at, 4
	.word	0x10400017	# beqz        $v0, . + 4 + (0x17 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C639300	# lw          $v1, -0x6D00($v1)
	.word	0x3C190400	# lui         $t9, 0x400
	.word	0x37390003	# ori         $t9, $t9, 0x3
	.word	0xACD90000	# sw          $t9, 0x0($a2)
	.word	0x8C680000	# lw          $t0, 0x0($v1)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x35090800	# ori         $t1, $t0, 0x800
	.word	0xAC690000	# sw          $t1, 0x0($v1)
	.word	0x8D4A92E8	# lw          $t2, -0x6D18($t2)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0xAD510000	# sw          $s1, 0x0($t2)
	.word	0x8DAD92EC	# lw          $t5, -0x6D14($t5)
	.word	0x00025C00	# sll         $t3, $v0, 16
	.word	0x356C0010	# ori         $t4, $t3, 0x10
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0xADAC0000	# sw          $t4, 0x0($t5)
	.word	0x8DEF92F0	# lw          $t7, -0x6D10($t7)
	.word	0x3C0E0100	# lui         $t6, 0x100
	.word	0x35CE0200	# ori         $t6, $t6, 0x200
	.word	0xADEE0000	# sw          $t6, 0x0($t7)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x8FB10018	# lw          $s1, 0x18($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0050	# addiu       $sp, $sp, 0x50
	.end	_drs
	.set	reorder
