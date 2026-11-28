/*
 * mc_build_card_labels: NON_MATCHING in src/shell/memcard.c; its words as the ROM has them (eu30).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	mc_build_card_labels 2
mc_build_card_labels:
	.frame	$sp, 0, $31
	.word	0x27BDFB68	# addiu       $sp, $sp, -0x498
	.word	0xAFB50028	# sw          $s5, 0x28($sp)
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	.word	0xAFB40024	# sw          $s4, 0x24($sp)
	.word	0xAFB30020	# sw          $s3, 0x20($sp)
	.word	0x0080A821	# addu        $s5, $a0, $zero
	.word	0xAFB2001C	# sw          $s2, 0x1C($sp)
	.word	0xAFB10018	# sw          $s1, 0x18($sp)
	.word	0xAFB00014	# sw          $s0, 0x14($sp)
	.word	0x27A40294	# addiu       $a0, $sp, 0x294
	jal	util_clear_bytes
	.word	0x24050201	# addiu       $a1, $zero, 0x201
	.word	0x27A40090	# addiu       $a0, $sp, 0x90
	jal	util_clear_bytes
	.word	0x24050201	# addiu       $a1, $zero, 0x201
	.word	0x16A0000B	# bnez        $s5, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A545AC	# addiu       $a1, $a1, 0x45AC
	jal	A_strcpy
	.word	0x27A40294	# addiu       $a0, $sp, 0x294
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A545D0	# addiu       $a1, $a1, 0x45D0
	jal	A_strcpy
	.word	0x27A40090	# addiu       $a0, $sp, 0x90
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0x00157080	# sll         $t6, $s5, 2
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A545F4	# addiu       $a1, $a1, 0x45F4
	jal	A_strcpy
	.word	0x27A40294	# addiu       $a0, $sp, 0x294
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A54618	# addiu       $a1, $a1, 0x4618
	jal	A_strcpy
	.word	0x27A40090	# addiu       $a0, $sp, 0x90
	.word	0x00157080	# sll         $t6, $s5, 2
	.word	0x01D57021	# addu        $t6, $t6, $s5
	.word	0x3C0F800B	# lui         $t7, 0x800B
	.word	0x25EFC480	# addiu       $t7, $t7, -0x3B80
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01CFA021	# addu        $s4, $t6, $t7
	.word	0x8E980004	# lw          $t8, 0x4($s4)
	.word	0x00009821	# addu        $s3, $zero, $zero
	.word	0x2719FFFF	# addiu       $t9, $t8, -0x1
	.word	0x1B20003D	# blez        $t9, . + 4 + (0x3D << 2)
	.word	0x2A61000F	# slti        $at, $s3, 0xF
	.word	0x00157100	# sll         $t6, $s5, 4
	.word	0x01D57023	# subu        $t6, $t6, $s5
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x25EFDA8C	# addiu       $t7, $t7, -0x2574
	.word	0x000E7240	# sll         $t6, $t6, 9
	.word	0x01CF9021	# addu        $s2, $t6, $t7
	jal	func_8005A960
	.word	0x02402021	# addu        $a0, $s2, $zero
	.word	0x28410020	# slti        $at, $v0, 0x20
	.word	0x1020000F	# beqz        $at, . + 4 + (0xF << 2)
	.word	0x00408021	# addu        $s0, $v0, $zero
	.word	0x27A40294	# addiu       $a0, $sp, 0x294
	.word	0x02402821	# addu        $a1, $s2, $zero
	jal	func_8005AAA0
	.word	0x02003021	# addu        $a2, $s0, $zero
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A5463C	# addiu       $a1, $a1, 0x463C
	jal	func_8005AA90
	.word	0x27A40294	# addiu       $a0, $sp, 0x294
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A54640	# addiu       $a1, $a1, 0x4640
	jal	func_8005AA90
	.word	0x27A40090	# addiu       $a0, $sp, 0x90
	.word	0x1000001E	# b           . + 4 + (0x1E << 2)
	.word	0x8E980004	# lw          $t8, 0x4($s4)
	.word	0x0015C100	# sll         $t8, $s5, 4
	.word	0x0315C023	# subu        $t8, $t8, $s5
	.word	0x0018C240	# sll         $t8, $t8, 9
	.word	0x0013CA40	# sll         $t9, $s3, 9
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x25EFDAAC	# addiu       $t7, $t7, -0x2554
	.word	0x03197021	# addu        $t6, $t8, $t9
	.word	0x01CF8821	# addu        $s1, $t6, $t7
	.word	0x27A40294	# addiu       $a0, $sp, 0x294
	.word	0x02402821	# addu        $a1, $s2, $zero
	jal	func_8005AAA0
	.word	0x24060020	# addiu       $a2, $zero, 0x20
	.word	0x2A010041	# slti        $at, $s0, 0x41
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x2606FFE0	# addiu       $a2, $s0, -0x20
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x24060020	# addiu       $a2, $zero, 0x20
	.word	0x2606FFE0	# addiu       $a2, $s0, -0x20
	.word	0x27A40090	# addiu       $a0, $sp, 0x90
	jal	func_8005AAA0
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x2A010040	# slti        $at, $s0, 0x40
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A54644	# addiu       $a1, $a1, 0x4644
	jal	func_8005AA90
	.word	0x27A40090	# addiu       $a0, $sp, 0x90
	.word	0x8E980004	# lw          $t8, 0x4($s4)
	.word	0x26730001	# addiu       $s3, $s3, 0x1
	.word	0x2719FFFF	# addiu       $t9, $t8, -0x1
	.word	0x0279082A	# slt         $at, $s3, $t9
	.word	0x1420FFCC	# bnez        $at, . + 4 + (-0x34 << 2)
	.word	0x26520200	# addiu       $s2, $s2, 0x200
	.word	0x2A61000F	# slti        $at, $s3, 0xF
	.word	0x10200010	# beqz        $at, . + 4 + (0x10 << 2)
	.word	0x00158240	# sll         $s0, $s5, 9
	.word	0x3C108006	# lui         $s0, 0x8006
	.word	0x3C118006	# lui         $s1, 0x8006
	.word	0x2631464C	# addiu       $s1, $s1, 0x464C
	.word	0x26104648	# addiu       $s0, $s0, 0x4648
	.word	0x27A40294	# addiu       $a0, $sp, 0x294
	jal	func_8005AA90
	.word	0x02002821	# addu        $a1, $s0, $zero
	.word	0x27A40090	# addiu       $a0, $sp, 0x90
	jal	func_8005AA90
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x26730001	# addiu       $s3, $s3, 0x1
	.word	0x2A61000F	# slti        $at, $s3, 0xF
	.word	0x1420FFF8	# bnez        $at, . + 4 + (-0x8 << 2)
	.word	0x27A40294	# addiu       $a0, $sp, 0x294
	.word	0x00158240	# sll         $s0, $s5, 9
	.word	0x02158021	# addu        $s0, $s0, $s5
	.word	0x3C018016	# lui         $at, 0x8016
	.word	0x34216000	# ori         $at, $at, 0x6000
	.word	0x001081C0	# sll         $s0, $s0, 7
	.word	0x02012021	# addu        $a0, $s0, $at
	.word	0x27A50294	# addiu       $a1, $sp, 0x294
	jal	mc_render_label_sprite
	.word	0x24060006	# addiu       $a2, $zero, 0x6
	.word	0x3C018016	# lui         $at, 0x8016
	.word	0x3421E040	# ori         $at, $at, 0xE040
	.word	0x00409021	# addu        $s2, $v0, $zero
	.word	0x02012021	# addu        $a0, $s0, $at
	.word	0x27A50090	# addiu       $a1, $sp, 0x90
	jal	mc_render_label_sprite
	.word	0x24060007	# addiu       $a2, $zero, 0x7
	.word	0x00157080	# sll         $t6, $s5, 2
	.word	0x01D57023	# subu        $t6, $t6, $s5
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x01D57023	# subu        $t6, $t6, $s5
	.word	0x3C148007	# lui         $s4, 0x8007
	.word	0x3C0F800B	# lui         $t7, 0x800B
	.word	0x8E9479B4	# lw          $s4, 0x79B4($s4)
	.word	0x25EF91A0	# addiu       $t7, $t7, -0x6E60
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x01CF2821	# addu        $a1, $t6, $t7
	.word	0x00124240	# sll         $t0, $s2, 9
	.word	0x01124021	# addu        $t0, $t0, $s2
	.word	0x3C018016	# lui         $at, 0x8016
	.word	0x0014C8C0	# sll         $t9, $s4, 3
	.word	0x34216000	# ori         $at, $at, 0x6000
	.word	0x00084180	# sll         $t0, $t0, 6
	.word	0x00A02021	# addu        $a0, $a1, $zero
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x0012C200	# sll         $t8, $s2, 8
	.word	0x0334C823	# subu        $t9, $t9, $s4
	.word	0x0019C980	# sll         $t9, $t9, 6
	.word	0x03026825	# or          $t5, $t8, $v0
	.word	0x25CE8048	# addiu       $t6, $t6, -0x7FB8
	.word	0x01014021	# addu        $t0, $t0, $at
	.word	0xAC880018	# sw          $t0, 0x18($a0)
	.word	0x032E8821	# addu        $s1, $t9, $t6
	.word	0xAC8D0010	# sw          $t5, 0x10($a0)
	.word	0x92290024	# lbu         $t1, 0x24($s1)
	.word	0x24A3005C	# addiu       $v1, $a1, 0x5C
	.word	0xAC890000	# sw          $t1, 0x0($a0)
	.word	0x922A0094	# lbu         $t2, 0x94($s1)
	.word	0x24130001	# addiu       $s3, $zero, 0x1
	.word	0xAC8A0004	# sw          $t2, 0x4($a0)
	.word	0x922B0025	# lbu         $t3, 0x25($s1)
	.word	0x241F0010	# addiu       $ra, $zero, 0x10
	.word	0xAC8B0008	# sw          $t3, 0x8($a0)
	.word	0x922C0095	# lbu         $t4, 0x95($s1)
	.word	0x24100020	# addiu       $s0, $zero, 0x20
	.word	0xAC8C000C	# sw          $t4, 0xC($a0)
	.word	0xAFA50060	# sw          $a1, 0x60($sp)
	.word	0x8FB20060	# lw          $s2, 0x60($sp)
	.word	0x24070030	# addiu       $a3, $zero, 0x30
	.word	0xAC6D0010	# sw          $t5, 0x10($v1)
	.word	0xAC680018	# sw          $t0, 0x18($v1)
	.word	0xAC690000	# sw          $t1, 0x0($v1)
	.word	0xAC6A0004	# sw          $t2, 0x4($v1)
	.word	0xAC6D006C	# sw          $t5, 0x6C($v1)
	.word	0xAC680074	# sw          $t0, 0x74($v1)
	.word	0xAC69005C	# sw          $t1, 0x5C($v1)
	.word	0xAC6A0060	# sw          $t2, 0x60($v1)
	.word	0xAC6D00C8	# sw          $t5, 0xC8($v1)
	.word	0xAC6800D0	# sw          $t0, 0xD0($v1)
	.word	0xAC6900B8	# sw          $t1, 0xB8($v1)
	.word	0xAC6A00BC	# sw          $t2, 0xBC($v1)
	.word	0x03E02021	# addu        $a0, $ra, $zero
	.word	0x00E03021	# addu        $a2, $a3, $zero
	.word	0x01647821	# addu        $t7, $t3, $a0
	.word	0xAC6F0008	# sw          $t7, 0x8($v1)
	.word	0x0184C021	# addu        $t8, $t4, $a0
	.word	0x02002821	# addu        $a1, $s0, $zero
	.word	0xAC78000C	# sw          $t8, 0xC($v1)
	.word	0x0186C021	# addu        $t8, $t4, $a2
	.word	0xAC7800C4	# sw          $t8, 0xC4($v1)
	.word	0x0165C821	# addu        $t9, $t3, $a1
	.word	0x01857021	# addu        $t6, $t4, $a1
	.word	0x01667821	# addu        $t7, $t3, $a2
	.word	0x24E70030	# addiu       $a3, $a3, 0x30
	.word	0x24010120	# addiu       $at, $zero, 0x120
	.word	0xAC6F00C0	# sw          $t7, 0xC0($v1)
	.word	0xAC6E0068	# sw          $t6, 0x68($v1)
	.word	0xAC790064	# sw          $t9, 0x64($v1)
	.word	0x26100030	# addiu       $s0, $s0, 0x30
	.word	0x27FF0030	# addiu       $ra, $ra, 0x30
	.word	0x14E1FFE0	# bne         $a3, $at, . + 4 + (-0x20 << 2)
	.word	0x24630114	# addiu       $v1, $v1, 0x114
	.word	0x00147080	# sll         $t6, $s4, 2
	.word	0x01D47023	# subu        $t6, $t6, $s4
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01D47023	# subu        $t6, $t6, $s4
	.word	0x3C108008	# lui         $s0, 0x8008
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x8E10DA78	# lw          $s0, -0x2588($s0)
	.word	0x01D47023	# subu        $t6, $t6, $s4
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x0015C8C0	# sll         $t9, $s5, 3
	.word	0x0335C823	# subu        $t9, $t9, $s5
	.word	0x01D47021	# addu        $t6, $t6, $s4
	.word	0x26100002	# addiu       $s0, $s0, 0x2
	.word	0x001078C0	# sll         $t7, $s0, 3
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x0019C940	# sll         $t9, $t9, 5
	.word	0x02392021	# addu        $a0, $s1, $t9
	.word	0x01D47021	# addu        $t6, $t6, $s4
	.word	0x01F07823	# subu        $t7, $t7, $s0
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x273982F8	# addiu       $t9, $t9, -0x7D08
	.word	0x01CFC021	# addu        $t8, $t6, $t7
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC30DA78	# sw          $s0, -0x2588($at)
	.word	0x03192821	# addu        $a1, $t8, $t9
	jal	util_copy_bytes
	.word	0x24060070	# addiu       $a2, $zero, 0x70
	.word	0x3C148007	# lui         $s4, 0x8007
	.word	0x8E9479B4	# lw          $s4, 0x79B4($s4)
	.word	0x00157840	# sll         $t7, $s5, 1
	.word	0x000FC0C0	# sll         $t8, $t7, 3
	.word	0x001470C0	# sll         $t6, $s4, 3
	.word	0x030FC023	# subu        $t8, $t8, $t7
	.word	0x01D47023	# subu        $t6, $t6, $s4
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x01D8C821	# addu        $t9, $t6, $t8
	.word	0x00147080	# sll         $t6, $s4, 2
	.word	0x01D47023	# subu        $t6, $t6, $s4
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01D47023	# subu        $t6, $t6, $s4
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x3C108008	# lui         $s0, 0x8008
	.word	0x01D47023	# subu        $t6, $t6, $s4
	.word	0x8E10DA78	# lw          $s0, -0x2588($s0)
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x01D47021	# addu        $t6, $t6, $s4
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x25EF80B8	# addiu       $t7, $t7, -0x7F48
	.word	0x0010C0C0	# sll         $t8, $s0, 3
	.word	0x032F2021	# addu        $a0, $t9, $t7
	.word	0x01D47021	# addu        $t6, $t6, $s4
	.word	0x0310C023	# subu        $t8, $t8, $s0
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x25EF8368	# addiu       $t7, $t7, -0x7C98
	.word	0x01D8C821	# addu        $t9, $t6, $t8
	.word	0x032F2821	# addu        $a1, $t9, $t7
	jal	util_copy_bytes
	.word	0x24060070	# addiu       $a2, $zero, 0x70
	.word	0x3C148007	# lui         $s4, 0x8007
	.word	0x8E9479B4	# lw          $s4, 0x79B4($s4)
	.word	0x3C108008	# lui         $s0, 0x8008
	.word	0x00147080	# sll         $t6, $s4, 2
	.word	0x01D47023	# subu        $t6, $t6, $s4
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01D47023	# subu        $t6, $t6, $s4
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01D47023	# subu        $t6, $t6, $s4
	.word	0x8E10DA78	# lw          $s0, -0x2588($s0)
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01D47021	# addu        $t6, $t6, $s4
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x0010C0C0	# sll         $t8, $s0, 3
	.word	0x01D47021	# addu        $t6, $t6, $s4
	.word	0x0310C023	# subu        $t8, $t8, $s0
	.word	0x8E430000	# lw          $v1, 0x0($s2)
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x25EF83D8	# addiu       $t7, $t7, -0x7C28
	.word	0x01D8C821	# addu        $t9, $t6, $t8
	.word	0x032F1021	# addu        $v0, $t9, $t7
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0xA044FF44	# sb          $a0, -0xBC($v0)
	.word	0x8E450008	# lw          $a1, 0x8($s2)
	.word	0x246800FF	# addiu       $t0, $v1, 0xFF
	.word	0x24A9000F	# addiu       $t1, $a1, 0xF
	.word	0x312900FF	# andi        $t1, $t1, 0xFF
	.word	0xA049FF5D	# sb          $t1, -0xA3($v0)
	.word	0x310800FF	# andi        $t0, $t0, 0xFF
	.word	0x30A700FF	# andi        $a3, $a1, 0xFF
	.word	0x30E600FF	# andi        $a2, $a3, 0xFF
	.word	0x310A00FF	# andi        $t2, $t0, 0xFF
	.word	0x312C00FF	# andi        $t4, $t1, 0xFF
	.word	0x308B00FF	# andi        $t3, $a0, 0xFF
	.word	0xA04BFF54	# sb          $t3, -0xAC($v0)
	.word	0xA04CFF55	# sb          $t4, -0xAB($v0)
	.word	0xA04AFF4C	# sb          $t2, -0xB4($v0)
	.word	0xA046FF45	# sb          $a2, -0xBB($v0)
	.word	0xA047FF4D	# sb          $a3, -0xB3($v0)
	.word	0xA048FF5C	# sb          $t0, -0xA4($v0)
	.word	0x8E4D0004	# lw          $t5, 0x4($s2)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x01A0F821	# addu        $ra, $t5, $zero
	.word	0xA05FFFB4	# sb          $ra, -0x4C($v0)
	.word	0x8E43000C	# lw          $v1, 0xC($s2)
	.word	0x25A500FF	# addiu       $a1, $t5, 0xFF
	.word	0x2467000F	# addiu       $a3, $v1, 0xF
	.word	0x30E700FF	# andi        $a3, $a3, 0xFF
	.word	0x30A500FF	# andi        $a1, $a1, 0xFF
	.word	0x306400FF	# andi        $a0, $v1, 0xFF
	.word	0x308600FF	# andi        $a2, $a0, 0xFF
	.word	0x30AA00FF	# andi        $t2, $a1, 0xFF
	.word	0x30EC00FF	# andi        $t4, $a3, 0xFF
	.word	0x33EB00FF	# andi        $t3, $ra, 0xFF
	.word	0xA04BFFC4	# sb          $t3, -0x3C($v0)
	.word	0xA04CFFC5	# sb          $t4, -0x3B($v0)
	.word	0xA04AFFBC	# sb          $t2, -0x44($v0)
	.word	0xA046FFB5	# sb          $a2, -0x4B($v0)
	.word	0xA044FFBD	# sb          $a0, -0x43($v0)
	.word	0xA045FFCC	# sb          $a1, -0x34($v0)
	.word	0xA047FFCD	# sb          $a3, -0x33($v0)
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8FB50028	# lw          $s5, 0x28($sp)
	.word	0x8FB40024	# lw          $s4, 0x24($sp)
	.word	0x8FB30020	# lw          $s3, 0x20($sp)
	.word	0x8FB2001C	# lw          $s2, 0x1C($sp)
	.word	0x8FB10018	# lw          $s1, 0x18($sp)
	.word	0x8FB00014	# lw          $s0, 0x14($sp)
	.word	0xAC207A5C	# sw          $zero, 0x7A5C($at)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0498	# addiu       $sp, $sp, 0x498
	.end	mc_build_card_labels
	.set	reorder
