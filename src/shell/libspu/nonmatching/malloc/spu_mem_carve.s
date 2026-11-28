/*
 * spu_mem_carve: NON_MATCHING in src/shell/libspu/malloc.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	spu_mem_carve 2
spu_mem_carve:
	.frame	$sp, 0, $31
	.word	0x3C08800E	# lui         $t0, 0x800E
	.word	0x8D08EE84	# lw          $t0, -0x117C($t0)
	.word	0x000470C0	# sll         $t6, $a0, 3
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x010E1021	# addu        $v0, $t0, $t6
	.word	0x8C470000	# lw          $a3, 0x0($v0)
	.word	0x8DEF9F6C	# lw          $t7, -0x6094($t7)
	.word	0x8C490004	# lw          $t1, 0x4($v0)
	.word	0x27BDFFD0	# addiu       $sp, $sp, -0x30
	.word	0x15E00003	# bnez        $t7, . + 4 + (0x3 << 2)
	.word	0x00E01821	# addu        $v1, $a3, $zero
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0x00005821	# addu        $t3, $zero, $zero
	.word	0x3C188014	# lui         $t8, 0x8014
	.word	0x8F18E44C	# lw          $t8, -0x1BB4($t8)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x0018C880	# sll         $t9, $t8, 2
	.word	0x01D97021	# addu        $t6, $t6, $t9
	.word	0x8DCE9950	# lw          $t6, -0x66B0($t6)
	.word	0x3C19800E	# lui         $t9, 0x800E
	.word	0x8F39EE80	# lw          $t9, -0x1180($t9)
	.word	0x3C0F0001	# lui         $t7, 0x1
	.word	0x01EEC023	# subu        $t8, $t7, $t6
	.word	0x03385804	# sllv        $t3, $t8, $t9
	.word	0x3C014000	# lui         $at, 0x4000
	.word	0x00616024	# and         $t4, $v1, $at
	.word	0x11800009	# beqz        $t4, . + 4 + (0x9 << 2)
	.word	0x3C010FFF	# lui         $at, 0xFFF
	.word	0x3421FFFF	# ori         $at, $at, 0xFFFF
	.word	0x00612024	# and         $a0, $v1, $at
	.word	0x00A45023	# subu        $t2, $a1, $a0
	.word	0x012A7823	# subu        $t7, $t1, $t2
	.word	0xAFAF0000	# sw          $t7, 0x0($sp)
	.word	0x8FAE0000	# lw          $t6, 0x0($sp)
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0x01CB6823	# subu        $t5, $t6, $t3
	.word	0x3C010FFF	# lui         $at, 0xFFF
	.word	0x3421FFFF	# ori         $at, $at, 0xFFFF
	.word	0x00612024	# and         $a0, $v1, $at
	.word	0x00A45023	# subu        $t2, $a1, $a0
	.word	0x012AC023	# subu        $t8, $t1, $t2
	.word	0xAFB80000	# sw          $t8, 0x0($sp)
	.word	0x8FAD0000	# lw          $t5, 0x0($sp)
	.word	0x00000000	# nop
	.word	0x01A6082A	# slt         $at, $t5, $a2
	.word	0x10200003	# beqz        $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x100000A1	# b           . + 4 + (0xA1 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x1180003F	# beqz        $t4, . + 4 + (0x3F << 2)
	.word	0x00000000	# nop
	.word	0x1940001E	# blez        $t2, . + 4 + (0x1E << 2)
	.word	0x00000000	# nop
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F399C34	# lw          $t9, -0x63CC($t9)
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D299C38	# lw          $t1, -0x63C8($t1)
	.word	0x272FFFFE	# addiu       $t7, $t9, -0x2
	.word	0x01E9082A	# slt         $at, $t7, $t1
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x000970C0	# sll         $t6, $t1, 3
	.word	0x10000093	# b           . + 4 + (0x93 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x000970C0	# sll         $t6, $t1, 3
	.word	0x010E3821	# addu        $a3, $t0, $t6
	.word	0x8CF80000	# lw          $t8, 0x0($a3)
	.word	0x3C010FFF	# lui         $at, 0xFFF
	.word	0x3421FFFF	# ori         $at, $at, 0xFFFF
	.word	0x0301C824	# and         $t9, $t8, $at
	.word	0xACF90000	# sw          $t9, 0x0($a3)
	.word	0x8CEF0000	# lw          $t7, 0x0($a3)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x25290001	# addiu       $t1, $t1, 0x1
	.word	0x01E17025	# or          $t6, $t7, $at
	.word	0xACEE0000	# sw          $t6, 0x0($a3)
	.word	0xACEA0004	# sw          $t2, 0x4($a3)
	.word	0x24E70008	# addiu       $a3, $a3, 0x8
	.word	0x0009C0C0	# sll         $t8, $t1, 3
	.word	0x01183821	# addu        $a3, $t0, $t8
	.word	0xACE50000	# sw          $a1, 0x0($a3)
	.word	0x10000013	# b           . + 4 + (0x13 << 2)
	.word	0xACE60004	# sw          $a2, 0x4($a3)
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8D299C38	# lw          $t1, -0x63C8($t1)
	.word	0x8F399C34	# lw          $t9, -0x63CC($t9)
	.word	0x00000000	# nop
	.word	0x0139082A	# slt         $at, $t1, $t9
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x000978C0	# sll         $t7, $t1, 3
	.word	0x10000076	# b           . + 4 + (0x76 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x000978C0	# sll         $t7, $t1, 3
	.word	0x010F3821	# addu        $a3, $t0, $t7
	.word	0x8CEE0000	# lw          $t6, 0x0($a3)
	.word	0x3C010FFF	# lui         $at, 0xFFF
	.word	0x3421FFFF	# ori         $at, $at, 0xFFFF
	.word	0x01C1C024	# and         $t8, $t6, $at
	.word	0xACF80000	# sw          $t8, 0x0($a3)
	.word	0xACE60004	# sw          $a2, 0x4($a3)
	.word	0x008AC821	# addu        $t9, $a0, $t2
	.word	0x03267821	# addu        $t7, $t9, $a2
	.word	0x3C014000	# lui         $at, 0x4000
	.word	0x01E17025	# or          $t6, $t7, $at
	.word	0xACEE0008	# sw          $t6, 0x8($a3)
	.word	0x8FB80000	# lw          $t8, 0x0($sp)
	.word	0x25290001	# addiu       $t1, $t1, 0x1
	.word	0x0306C823	# subu        $t9, $t8, $a2
	.word	0xACF9000C	# sw          $t9, 0xC($a3)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24E70008	# addiu       $a3, $a3, 0x8
	.word	0x10000060	# b           . + 4 + (0x60 << 2)
	.word	0xAC299C38	# sw          $t1, -0x63C8($at)
	.word	0x19400038	# blez        $t2, . + 4 + (0x38 << 2)
	.word	0x00CD082A	# slt         $at, $a2, $t5
	.word	0x15A6000B	# bne         $t5, $a2, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF9C34	# lw          $t7, -0x63CC($t7)
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D299C38	# lw          $t1, -0x63C8($t1)
	.word	0x25EEFFFE	# addiu       $t6, $t7, -0x2
	.word	0x01C9082A	# slt         $at, $t6, $t1
	.word	0x1020000E	# beqz        $at, . + 4 + (0xE << 2)
	.word	0x0009C8C0	# sll         $t9, $t1, 3
	.word	0x10000053	# b           . + 4 + (0x53 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8D299C38	# lw          $t1, -0x63C8($t1)
	.word	0x8F189C34	# lw          $t8, -0x63CC($t8)
	.word	0x00000000	# nop
	.word	0x0138082A	# slt         $at, $t1, $t8
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x0009C8C0	# sll         $t9, $t1, 3
	.word	0x10000049	# b           . + 4 + (0x49 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x0009C8C0	# sll         $t9, $t1, 3
	.word	0x01193821	# addu        $a3, $t0, $t9
	.word	0xAC4A0004	# sw          $t2, 0x4($v0)
	.word	0x8CEF0000	# lw          $t7, 0x0($a3)
	.word	0x8CEE0004	# lw          $t6, 0x4($a3)
	.word	0xACE50000	# sw          $a1, 0x0($a3)
	.word	0x01A6082A	# slt         $at, $t5, $a2
	.word	0xACE60004	# sw          $a2, 0x4($a3)
	.word	0xACEF0008	# sw          $t7, 0x8($a3)
	.word	0x24E70008	# addiu       $a3, $a3, 0x8
	.word	0x25290001	# addiu       $t1, $t1, 0x1
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0xACEE0004	# sw          $t6, 0x4($a3)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000038	# b           . + 4 + (0x38 << 2)
	.word	0xAC299C38	# sw          $t1, -0x63C8($at)
	.word	0x8CF80000	# lw          $t8, 0x0($a3)
	.word	0x8CF90004	# lw          $t9, 0x4($a3)
	.word	0x008A7821	# addu        $t7, $a0, $t2
	.word	0x01E67021	# addu        $t6, $t7, $a2
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0xACF80008	# sw          $t8, 0x8($a3)
	.word	0x01C1C025	# or          $t8, $t6, $at
	.word	0xACF9000C	# sw          $t9, 0xC($a3)
	.word	0x01A6C823	# subu        $t9, $t5, $a2
	.word	0xACF80000	# sw          $t8, 0x0($a3)
	.word	0xACF90004	# sw          $t9, 0x4($a3)
	.word	0x25290001	# addiu       $t1, $t1, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24E70008	# addiu       $a3, $a3, 0x8
	.word	0x10000028	# b           . + 4 + (0x28 << 2)
	.word	0xAC299C38	# sw          $t1, -0x63C8($at)
	.word	0x00CD082A	# slt         $at, $a2, $t5
	.word	0x14200005	# bnez        $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D299C38	# lw          $t1, -0x63C8($t1)
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0x3C010FFF	# lui         $at, 0xFFF
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8D299C38	# lw          $t1, -0x63C8($t1)
	.word	0x8DEF9C34	# lw          $t7, -0x63CC($t7)
	.word	0x00000000	# nop
	.word	0x012F082A	# slt         $at, $t1, $t7
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x3C010FFF	# lui         $at, 0xFFF
	.word	0x10000018	# b           . + 4 + (0x18 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C010FFF	# lui         $at, 0xFFF
	.word	0x3421FFFF	# ori         $at, $at, 0xFFFF
	.word	0x00E17024	# and         $t6, $a3, $at
	.word	0x00CD082A	# slt         $at, $a2, $t5
	.word	0xAC4E0000	# sw          $t6, 0x0($v0)
	.word	0x10200010	# beqz        $at, . + 4 + (0x10 << 2)
	.word	0xAC460004	# sw          $a2, 0x4($v0)
	.word	0x0009C0C0	# sll         $t8, $t1, 3
	.word	0x01183821	# addu        $a3, $t0, $t8
	.word	0x8CF90000	# lw          $t9, 0x0($a3)
	.word	0x00867021	# addu        $t6, $a0, $a2
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0xACF90008	# sw          $t9, 0x8($a3)
	.word	0x8CEF0004	# lw          $t7, 0x4($a3)
	.word	0x01C1C025	# or          $t8, $t6, $at
	.word	0xACF80000	# sw          $t8, 0x0($a3)
	.word	0x01A6C823	# subu        $t9, $t5, $a2
	.word	0xACF90004	# sw          $t9, 0x4($a3)
	.word	0x25290001	# addiu       $t1, $t1, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xACEF000C	# sw          $t7, 0xC($a3)
	.word	0xAC299C38	# sw          $t1, -0x63C8($at)
	.word	0x00A01021	# addu        $v0, $a1, $zero
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0030	# addiu       $sp, $sp, 0x30
	.end	spu_mem_carve
	.set	reorder
