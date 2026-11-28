/*
 * SetDrawEnv: NON_MATCHING in src/scph1000/shell/libgpu/sys.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SetDrawEnv 2
SetDrawEnv:
	.frame	$sp, 0, $31
	.word	0x27BDFFB8	# addiu       $sp, $sp, -0x48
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
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0xAC620000	# sw          $v0, 0x0($v1)
	.word	0x92090018	# lbu         $t1, 0x18($s0)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x11200070	# beqz        $t1, . + 4 + (0x70 << 2)
	.word	0x00000000	# nop
	.word	0x860A0000	# lh          $t2, 0x0($s0)
	.word	0x00000000	# nop
	.word	0xA7AA0034	# sh          $t2, 0x34($sp)
	.word	0x860B0002	# lh          $t3, 0x2($s0)
	.word	0x00000000	# nop
	.word	0xA7AB0036	# sh          $t3, 0x36($sp)
	.word	0x860C0004	# lh          $t4, 0x4($s0)
	.word	0x00000000	# nop
	.word	0xA7AC0038	# sh          $t4, 0x38($sp)
	.word	0x860D0006	# lh          $t5, 0x6($s0)
	.word	0x87AE0038	# lh          $t6, 0x38($sp)
	.word	0xA7AD003A	# sh          $t5, 0x3A($sp)
	.word	0x1DC00005	# bgtz        $t6, . + 4 + (0x5 << 2)
	.word	0x87B80038	# lh          $t8, 0x38($sp)
	.word	0x240F0001	# addiu       $t7, $zero, 0x1
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0xA7AF0038	# sh          $t7, 0x38($sp)
	.word	0x87B80038	# lh          $t8, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x2B010400	# slti        $at, $t8, 0x400
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x87A20038	# lh          $v0, 0x38($sp)
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x240203FF	# addiu       $v0, $zero, 0x3FF
	.word	0x87A20038	# lh          $v0, 0x38($sp)
	.word	0x00000000	# nop
	.word	0xA7A20038	# sh          $v0, 0x38($sp)
	.word	0x87B9003A	# lh          $t9, 0x3A($sp)
	.word	0x00000000	# nop
	.word	0x1F200005	# bgtz        $t9, . + 4 + (0x5 << 2)
	.word	0x87A9003A	# lh          $t1, 0x3A($sp)
	.word	0x24080001	# addiu       $t0, $zero, 0x1
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0xA7A8003A	# sh          $t0, 0x3A($sp)
	.word	0x87A9003A	# lh          $t1, 0x3A($sp)
	.word	0x00000000	# nop
	.word	0x29210200	# slti        $at, $t1, 0x200
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x87A2003A	# lh          $v0, 0x3A($sp)
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x87A2003A	# lh          $v0, 0x3A($sp)
	.word	0x00000000	# nop
	.word	0xA7A2003A	# sh          $v0, 0x3A($sp)
	.word	0x87AA0034	# lh          $t2, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x314B003F	# andi        $t3, $t2, 0x3F
	.word	0x15600007	# bnez        $t3, . + 4 + (0x7 << 2)
	.word	0x87AE0034	# lh          $t6, 0x34($sp)
	.word	0x87AC0038	# lh          $t4, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x318D003F	# andi        $t5, $t4, 0x3F
	.word	0x11A00026	# beqz        $t5, . + 4 + (0x26 << 2)
	.word	0x00000000	# nop
	.word	0x87AE0034	# lh          $t6, 0x34($sp)
	.word	0x860F0008	# lh          $t7, 0x8($s0)
	.word	0x87B90036	# lh          $t9, 0x36($sp)
	.word	0x01CFC023	# subu        $t8, $t6, $t7
	.word	0xA7B80034	# sh          $t8, 0x34($sp)
	.word	0x8608000A	# lh          $t0, 0xA($s0)
	.word	0x3C016000	# lui         $at, 0x6000
	.word	0x03284823	# subu        $t1, $t9, $t0
	.word	0xA7A90036	# sh          $t1, 0x36($sp)
	.word	0x920A001B	# lbu         $t2, 0x1B($s0)
	.word	0x920D001A	# lbu         $t5, 0x1A($s0)
	.word	0x000A5C00	# sll         $t3, $t2, 16
	.word	0x92180019	# lbu         $t8, 0x19($s0)
	.word	0x01616025	# or          $t4, $t3, $at
	.word	0x000D7200	# sll         $t6, $t5, 8
	.word	0x018E7825	# or          $t7, $t4, $t6
	.word	0x01F8C825	# or          $t9, $t7, $t8
	.word	0xAC790000	# sw          $t9, 0x0($v1)
	.word	0x8FA80034	# lw          $t0, 0x34($sp)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0xAC680004	# sw          $t0, 0x4($v1)
	.word	0x8FA90038	# lw          $t1, 0x38($sp)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0xAC690004	# sw          $t1, 0x4($v1)
	.word	0x87AA0034	# lh          $t2, 0x34($sp)
	.word	0x860B0008	# lh          $t3, 0x8($s0)
	.word	0x87AC0036	# lh          $t4, 0x36($sp)
	.word	0x014B6821	# addu        $t5, $t2, $t3
	.word	0xA7AD0034	# sh          $t5, 0x34($sp)
	.word	0x860E000A	# lh          $t6, 0xA($s0)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x018E7821	# addu        $t7, $t4, $t6
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x10000015	# b           . + 4 + (0x15 << 2)
	.word	0xA7AF0036	# sh          $t7, 0x36($sp)
	.word	0x9218001B	# lbu         $t8, 0x1B($s0)
	.word	0x9209001A	# lbu         $t1, 0x1A($s0)
	.word	0x3C010200	# lui         $at, 0x200
	.word	0x0018CC00	# sll         $t9, $t8, 16
	.word	0x920D0019	# lbu         $t5, 0x19($s0)
	.word	0x03214025	# or          $t0, $t9, $at
	.word	0x00095200	# sll         $t2, $t1, 8
	.word	0x010A5825	# or          $t3, $t0, $t2
	.word	0x016D6025	# or          $t4, $t3, $t5
	.word	0xAC6C0000	# sw          $t4, 0x0($v1)
	.word	0x8FAE0034	# lw          $t6, 0x34($sp)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0xAC6E0004	# sw          $t6, 0x4($v1)
	.word	0x8FAF0038	# lw          $t7, 0x38($sp)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0xAC6FFFFC	# sw          $t7, -0x4($v1)
	.word	0x8E420000	# lw          $v0, 0x0($s2)
	.word	0x323800FF	# andi        $t8, $s1, 0xFF
	.word	0x2719FFFF	# addiu       $t9, $t8, -0x1
	.word	0x00024E02	# srl         $t1, $v0, 24
	.word	0x03294026	# xor         $t0, $t9, $t1
	.word	0x00085600	# sll         $t2, $t0, 24
	.word	0x01425826	# xor         $t3, $t2, $v0
	.word	0xAE4B0000	# sw          $t3, 0x0($s2)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB20020	# lw          $s2, 0x20($sp)
	.word	0x8FB1001C	# lw          $s1, 0x1C($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0048	# addiu       $sp, $sp, 0x48
	.end	SetDrawEnv
	.set	reorder
