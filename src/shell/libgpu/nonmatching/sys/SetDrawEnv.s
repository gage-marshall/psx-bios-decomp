/*
 * SetDrawEnv: NON_MATCHING in src/shell/libgpu/sys.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SetDrawEnv 2
SetDrawEnv:
	.frame	$sp, 0, $31
	.word	0x27BDFFB0	# addiu       $sp, $sp, -0x50
	.word	0xAFB20020	# sw          $s2, 0x20($sp)
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0x00A08021	# addu        $s0, $a1, $zero
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFB1001C	# sw          $s1, 0x1C($sp)
	.word	0x00809021	# addu        $s2, $a0, $zero
	.word	0x86040000	# lh          $a0, 0x0($s0)
	.word	0x86050002	# lh          $a1, 0x2($s0)
	jal	gpu_cmd_drawarea_tl
	.word	0x00000000	# nop
	.word	0xAE420004	# sw          $v0, 0x4($s2)
	.word	0x86190006	# lh          $t9, 0x6($s0)
	.word	0x86180002	# lh          $t8, 0x2($s0)
	.word	0x860F0000	# lh          $t7, 0x0($s0)
	.word	0x860E0004	# lh          $t6, 0x4($s0)
	.word	0x03192821	# addu        $a1, $t8, $t9
	.word	0x01CF2021	# addu        $a0, $t6, $t7
	.word	0x24110002	# addiu       $s1, $zero, 0x2
	.word	0x2484FFFF	# addiu       $a0, $a0, -0x1
	jal	gpu_cmd_drawarea_br
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0x00114080	# sll         $t0, $s1, 2
	.word	0x02481821	# addu        $v1, $s2, $t0
	.word	0xAC620000	# sw          $v0, 0x0($v1)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x8605000A	# lh          $a1, 0xA($s0)
	.word	0x86040008	# lh          $a0, 0x8($s0)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	jal	gpu_cmd_drawoffset
	.word	0xAFA3002C	# sw          $v1, 0x2C($sp)
	.word	0x8FA3002C	# lw          $v1, 0x2C($sp)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0xAC620000	# sw          $v0, 0x0($v1)
	.word	0x96060014	# lhu         $a2, 0x14($s0)
	.word	0x92050016	# lbu         $a1, 0x16($s0)
	.word	0x92040017	# lbu         $a0, 0x17($s0)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	jal	gpu_cmd_drawmode
	.word	0xAFA3002C	# sw          $v1, 0x2C($sp)
	.word	0x8FA3002C	# lw          $v1, 0x2C($sp)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0xAC620000	# sw          $v0, 0x0($v1)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0xAFA3002C	# sw          $v1, 0x2C($sp)
	jal	gpu_cmd_texwindow
	.word	0x2604000C	# addiu       $a0, $s0, 0xC
	.word	0x8FA3002C	# lw          $v1, 0x2C($sp)
	.word	0x3C09E600	# lui         $t1, 0xE600
	.word	0xAC620000	# sw          $v0, 0x0($v1)
	.word	0xAC690004	# sw          $t1, 0x4($v1)
	.word	0x920A0018	# lbu         $t2, 0x18($s0)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x1140007B	# beqz        $t2, . + 4 + (0x7B << 2)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x860B0000	# lh          $t3, 0x0($s0)
	.word	0x00000000	# nop
	.word	0xA7AB003C	# sh          $t3, 0x3C($sp)
	.word	0x860C0002	# lh          $t4, 0x2($s0)
	.word	0x00000000	# nop
	.word	0xA7AC003E	# sh          $t4, 0x3E($sp)
	.word	0x860D0004	# lh          $t5, 0x4($s0)
	.word	0x00000000	# nop
	.word	0xA7AD0040	# sh          $t5, 0x40($sp)
	.word	0x860E0006	# lh          $t6, 0x6($s0)
	.word	0x87AF0040	# lh          $t7, 0x40($sp)
	.word	0xA7AE0042	# sh          $t6, 0x42($sp)
	.word	0x05E10004	# bgez        $t7, . + 4 + (0x4 << 2)
	.word	0x87B80040	# lh          $t8, 0x40($sp)
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0xA7A00040	# sh          $zero, 0x40($sp)
	.word	0x87B80040	# lh          $t8, 0x40($sp)
	.word	0x00000000	# nop
	.word	0x2B010400	# slti        $at, $t8, 0x400
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x87A20040	# lh          $v0, 0x40($sp)
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x240203FF	# addiu       $v0, $zero, 0x3FF
	.word	0x87A20040	# lh          $v0, 0x40($sp)
	.word	0x00000000	# nop
	.word	0xA7A20040	# sh          $v0, 0x40($sp)
	.word	0x87B90042	# lh          $t9, 0x42($sp)
	.word	0x00000000	# nop
	.word	0x07210003	# bgez        $t9, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000018	# b           . + 4 + (0x18 << 2)
	.word	0xA7A00042	# sh          $zero, 0x42($sp)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C849294	# lw          $a0, -0x6D6C($a0)
	.word	0x00000000	# nop
	.word	0x10800004	# beqz        $a0, . + 4 + (0x4 << 2)
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x240203FF	# addiu       $v0, $zero, 0x3FF
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x87A80042	# lh          $t0, 0x42($sp)
	.word	0x00000000	# nop
	.word	0x0048082A	# slt         $at, $v0, $t0
	.word	0x10200008	# beqz        $at, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x10800004	# beqz        $a0, . + 4 + (0x4 << 2)
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x240203FF	# addiu       $v0, $zero, 0x3FF
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x87A40042	# lh          $a0, 0x42($sp)
	.word	0x00000000	# nop
	.word	0xA7A40042	# sh          $a0, 0x42($sp)
	.word	0x87A9003C	# lh          $t1, 0x3C($sp)
	.word	0x00000000	# nop
	.word	0x312A003F	# andi        $t2, $t1, 0x3F
	.word	0x15400007	# bnez        $t2, . + 4 + (0x7 << 2)
	.word	0x87AD003C	# lh          $t5, 0x3C($sp)
	.word	0x87AB0040	# lh          $t3, 0x40($sp)
	.word	0x00000000	# nop
	.word	0x316C003F	# andi        $t4, $t3, 0x3F
	.word	0x11800026	# beqz        $t4, . + 4 + (0x26 << 2)
	.word	0x00000000	# nop
	.word	0x87AD003C	# lh          $t5, 0x3C($sp)
	.word	0x860E0008	# lh          $t6, 0x8($s0)
	.word	0x87B8003E	# lh          $t8, 0x3E($sp)
	.word	0x01AE7823	# subu        $t7, $t5, $t6
	.word	0xA7AF003C	# sh          $t7, 0x3C($sp)
	.word	0x8619000A	# lh          $t9, 0xA($s0)
	.word	0x3C016000	# lui         $at, 0x6000
	.word	0x03194023	# subu        $t0, $t8, $t9
	.word	0xA7A8003E	# sh          $t0, 0x3E($sp)
	.word	0x9209001B	# lbu         $t1, 0x1B($s0)
	.word	0x920C001A	# lbu         $t4, 0x1A($s0)
	.word	0x00095400	# sll         $t2, $t1, 16
	.word	0x920F0019	# lbu         $t7, 0x19($s0)
	.word	0x01415825	# or          $t3, $t2, $at
	.word	0x000C6A00	# sll         $t5, $t4, 8
	.word	0x016D7025	# or          $t6, $t3, $t5
	.word	0x01CFC025	# or          $t8, $t6, $t7
	.word	0xAC780000	# sw          $t8, 0x0($v1)
	.word	0x8FB9003C	# lw          $t9, 0x3C($sp)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0xAC790004	# sw          $t9, 0x4($v1)
	.word	0x8FA80040	# lw          $t0, 0x40($sp)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0xAC680004	# sw          $t0, 0x4($v1)
	.word	0x87A9003C	# lh          $t1, 0x3C($sp)
	.word	0x860A0008	# lh          $t2, 0x8($s0)
	.word	0x87AB003E	# lh          $t3, 0x3E($sp)
	.word	0x012A6021	# addu        $t4, $t1, $t2
	.word	0xA7AC003C	# sh          $t4, 0x3C($sp)
	.word	0x860D000A	# lh          $t5, 0xA($s0)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x016D7021	# addu        $t6, $t3, $t5
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x10000015	# b           . + 4 + (0x15 << 2)
	.word	0xA7AE003E	# sh          $t6, 0x3E($sp)
	.word	0x920F001B	# lbu         $t7, 0x1B($s0)
	.word	0x9208001A	# lbu         $t0, 0x1A($s0)
	.word	0x3C010200	# lui         $at, 0x200
	.word	0x000FC400	# sll         $t8, $t7, 16
	.word	0x920C0019	# lbu         $t4, 0x19($s0)
	.word	0x0301C825	# or          $t9, $t8, $at
	.word	0x00084A00	# sll         $t1, $t0, 8
	.word	0x03295025	# or          $t2, $t9, $t1
	.word	0x014C5825	# or          $t3, $t2, $t4
	.word	0xAC6B0000	# sw          $t3, 0x0($v1)
	.word	0x8FAD003C	# lw          $t5, 0x3C($sp)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0xAC6D0004	# sw          $t5, 0x4($v1)
	.word	0x8FAE0040	# lw          $t6, 0x40($sp)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0xAC6EFFFC	# sw          $t6, -0x4($v1)
	.word	0x8E420000	# lw          $v0, 0x0($s2)
	.word	0x322F00FF	# andi        $t7, $s1, 0xFF
	.word	0x25F8FFFF	# addiu       $t8, $t7, -0x1
	.word	0x00024602	# srl         $t0, $v0, 24
	.word	0x0308C826	# xor         $t9, $t8, $t0
	.word	0x00194E00	# sll         $t1, $t9, 24
	.word	0x01225026	# xor         $t2, $t1, $v0
	.word	0xAE4A0000	# sw          $t2, 0x0($s2)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB20020	# lw          $s2, 0x20($sp)
	.word	0x8FB1001C	# lw          $s1, 0x1C($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0050	# addiu       $sp, $sp, 0x50
	.end	SetDrawEnv
	.set	reorder
