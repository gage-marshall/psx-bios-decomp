/*
 * obj_update_and_draw_all: NON_MATCHING in src/shell/object.c; its words as the ROM has them (us20).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	obj_update_and_draw_all 2
obj_update_and_draw_all:
	.frame	$sp, 0, $31
	.word	0x27BDFF50	# addiu       $sp, $sp, -0xB0
	.word	0xAFB5003C	# sw          $s5, 0x3C($sp)
	.word	0xAFBE0048	# sw          $fp, 0x48($sp)
	.word	0xAFB60040	# sw          $s6, 0x40($sp)
	.word	0xAFB70044	# sw          $s7, 0x44($sp)
	.word	0xAFBF004C	# sw          $ra, 0x4C($sp)
	.word	0xAFB40038	# sw          $s4, 0x38($sp)
	.word	0xAFB20030	# sw          $s2, 0x30($sp)
	.word	0xAFB30034	# sw          $s3, 0x34($sp)
	.word	0xAFB00028	# sw          $s0, 0x28($sp)
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0xAFB1002C	# sw          $s1, 0x2C($sp)
	.word	0x3C1E8011	# lui         $fp, 0x8011
	.word	0x3C068013	# lui         $a2, 0x8013
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0xAFA400B0	# sw          $a0, 0xB0($sp)
	.word	0x24C67B20	# addiu       $a2, $a2, 0x7B20
	.word	0x27DE0820	# addiu       $fp, $fp, 0x820
	.word	0x2417FFFE	# addiu       $s7, $zero, -0x2
	.word	0x24160002	# addiu       $s6, $zero, 0x2
	.word	0xAFA000AC	# sw          $zero, 0xAC($sp)
	.word	0x8FC30004	# lw          $v1, 0x4($fp)
	.word	0x00000000	# nop
	.word	0x1060046B	# beqz        $v1, . + 4 + (0x46B << 2)
	.word	0x8FB900AC	# lw          $t9, 0xAC($sp)
	.word	0x8FC20030	# lw          $v0, 0x30($fp)
	.word	0x00000000	# nop
	.word	0x1040001A	# beqz        $v0, . + 4 + (0x1A << 2)
	.word	0x00000000	# nop
	.word	0x8FAF00AC	# lw          $t7, 0xAC($sp)
	.word	0x3C0E8007	# lui         $t6, 0x8007
	.word	0x000FC080	# sll         $t8, $t7, 2
	.word	0x030FC023	# subu        $t8, $t8, $t7
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x030FC021	# addu        $t8, $t8, $t7
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x0015C8C0	# sll         $t9, $s5, 3
	.word	0x8DCE7CC4	# lw          $t6, 0x7CC4($t6)
	.word	0x0335C823	# subu        $t9, $t9, $s5
	.word	0x030FC021	# addu        $t8, $t8, $t7
	.word	0x0018C0C0	# sll         $t8, $t8, 3
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x3C098011	# lui         $t1, 0x8011
	.word	0x2529085C	# addiu       $t1, $t1, 0x85C
	.word	0x03194021	# addu        $t0, $t8, $t9
	.word	0x01C32026	# xor         $a0, $t6, $v1
	.word	0x2C840001	# sltiu       $a0, $a0, 0x1
	.word	0x0040F809	# jalr        $v0
	.word	0x01092821	# addu        $a1, $t0, $t1
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x3C068013	# lui         $a2, 0x8013
	.word	0x1000044D	# b           . + 4 + (0x44D << 2)
	.word	0x24C67B20	# addiu       $a2, $a2, 0x7B20
	.word	0x3C0A8007	# lui         $t2, 0x8007
	.word	0x8D4A7CC4	# lw          $t2, 0x7CC4($t2)
	.word	0x00000000	# nop
	.word	0x154300C1	# bne         $t2, $v1, . + 4 + (0xC1 << 2)
	.word	0x00000000	# nop
	.word	0x8FC2002C	# lw          $v0, 0x2C($fp)
	.word	0x00000000	# nop
	.word	0x304B00F0	# andi        $t3, $v0, 0xF0
	.word	0x156000BC	# bnez        $t3, . + 4 + (0xBC << 2)
	.word	0x00000000	# nop
	.word	0x304C0004	# andi        $t4, $v0, 0x4
	.word	0x1180004A	# beqz        $t4, . + 4 + (0x4A << 2)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x8FC20684	# lw          $v0, 0x684($fp)
	.word	0x2418001E	# addiu       $t8, $zero, 0x1E
	.word	0x0302001A	# div         $zero, $t8, $v0
	.word	0x8FCD067C	# lw          $t5, 0x67C($fp)
	.word	0x00000000	# nop
	.word	0x25AE0001	# addiu       $t6, $t5, 0x1
	.word	0xAFCE067C	# sw          $t6, 0x67C($fp)
	.word	0x8FCF067C	# lw          $t7, 0x67C($fp)
	.word	0x14400002	# bnez        $v0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x17010002	# bne         $t8, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x0000C812	# mflo        $t9
	.word	0x032F082A	# slt         $at, $t9, $t7
	.word	0x10200033	# beqz        $at, . + 4 + (0x33 << 2)
	.word	0x00000000	# nop
	.word	0x8FC80680	# lw          $t0, 0x680($fp)
	.word	0x00156880	# sll         $t5, $s5, 2
	.word	0x25090001	# addiu       $t1, $t0, 0x1
	.word	0xAFC90680	# sw          $t1, 0x680($fp)
	.word	0x8FAB00AC	# lw          $t3, 0xAC($sp)
	.word	0x01B56821	# addu        $t5, $t5, $s5
	.word	0x000B6080	# sll         $t4, $t3, 2
	.word	0x018B6023	# subu        $t4, $t4, $t3
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x018B6021	# addu        $t4, $t4, $t3
	.word	0x000C6100	# sll         $t4, $t4, 4
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x001550C0	# sll         $t2, $s5, 3
	.word	0x8FC30680	# lw          $v1, 0x680($fp)
	.word	0x01555023	# subu        $t2, $t2, $s5
	.word	0x01B56821	# addu        $t5, $t5, $s5
	.word	0x018B6021	# addu        $t4, $t4, $t3
	.word	0x000C60C0	# sll         $t4, $t4, 3
	.word	0x000D6940	# sll         $t5, $t5, 5
	.word	0x000A5100	# sll         $t2, $t2, 4
	.word	0x3C188011	# lui         $t8, 0x8011
	.word	0x2718093C	# addiu       $t8, $t8, 0x93C
	.word	0x03CA2021	# addu        $a0, $fp, $t2
	.word	0x018D7021	# addu        $t6, $t4, $t5
	.word	0x0062082A	# slt         $at, $v1, $v0
	.word	0x01D82821	# addu        $a1, $t6, $t8
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x2484003C	# addiu       $a0, $a0, 0x3C
	.word	0xAFC00680	# sw          $zero, 0x680($fp)
	.word	0x8FC30680	# lw          $v1, 0x680($fp)
	.word	0x00000000	# nop
	.word	0x000378C0	# sll         $t7, $v1, 3
	.word	0x01E37823	# subu        $t7, $t7, $v1
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x00AFC821	# addu        $t9, $a1, $t7
	.word	0x2728006C	# addiu       $t0, $t9, 0x6C
	.word	0x00804821	# addu        $t1, $a0, $zero
	.word	0x8F210000	# lw          $at, 0x0($t9)
	.word	0x2739000C	# addiu       $t9, $t9, 0xC
	.word	0xAD210000	# sw          $at, 0x0($t1)
	.word	0x8F21FFF8	# lw          $at, -0x8($t9)
	.word	0x2529000C	# addiu       $t1, $t1, 0xC
	.word	0xAD21FFF8	# sw          $at, -0x8($t1)
	.word	0x8F21FFFC	# lw          $at, -0x4($t9)
	.word	0x1728FFF8	# bne         $t9, $t0, . + 4 + (-0x8 << 2)
	.word	0xAD21FFFC	# sw          $at, -0x4($t1)
	.word	0x8F210000	# lw          $at, 0x0($t9)
	.word	0x00000000	# nop
	.word	0xAD210000	# sw          $at, 0x0($t1)
	.word	0xAFC0067C	# sw          $zero, 0x67C($fp)
	.word	0x8FC2002C	# lw          $v0, 0x2C($fp)
	.word	0x00000000	# nop
	.word	0x304A0002	# andi        $t2, $v0, 0x2
	.word	0x1140001B	# beqz        $t2, . + 4 + (0x1B << 2)
	.word	0x304F0001	# andi        $t7, $v0, 0x1
	.word	0x8FAB00AC	# lw          $t3, 0xAC($sp)
	.word	0x3C038007	# lui         $v1, 0x8007
	.word	0x000B6080	# sll         $t4, $t3, 2
	.word	0x018B6023	# subu        $t4, $t4, $t3
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x018B6021	# addu        $t4, $t4, $t3
	.word	0x8C637CC8	# lw          $v1, 0x7CC8($v1)
	.word	0x000C6100	# sll         $t4, $t4, 4
	.word	0x001568C0	# sll         $t5, $s5, 3
	.word	0x01B56823	# subu        $t5, $t5, $s5
	.word	0x018B6021	# addu        $t4, $t4, $t3
	.word	0x000C60C0	# sll         $t4, $t4, 3
	.word	0x000D6900	# sll         $t5, $t5, 4
	.word	0x3C188011	# lui         $t8, 0x8011
	.word	0x2718085C	# addiu       $t8, $t8, 0x85C
	.word	0x018D7021	# addu        $t6, $t4, $t5
	.word	0x01D82021	# addu        $a0, $t6, $t8
	.word	0x00602821	# addu        $a1, $v1, $zero
	.word	0x00603021	# addu        $a2, $v1, $zero
	jal	spr_set_color
	.word	0x00603821	# addu        $a3, $v1, $zero
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x8FC2002C	# lw          $v0, 0x2C($fp)
	.word	0x00000000	# nop
	.word	0x304F0001	# andi        $t7, $v0, 0x1
	.word	0x11E00023	# beqz        $t7, . + 4 + (0x23 << 2)
	.word	0x304C0008	# andi        $t4, $v0, 0x8
	.word	0x8FA800AC	# lw          $t0, 0xAC($sp)
	.word	0x8FC50678	# lw          $a1, 0x678($fp)
	.word	0x0008C880	# sll         $t9, $t0, 2
	.word	0x0328C823	# subu        $t9, $t9, $t0
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x0328C821	# addu        $t9, $t9, $t0
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x3C098011	# lui         $t1, 0x8011
	.word	0x001550C0	# sll         $t2, $s5, 3
	.word	0x0328C821	# addu        $t9, $t9, $t0
	.word	0x0019C8C0	# sll         $t9, $t9, 3
	.word	0x01555023	# subu        $t2, $t2, $s5
	.word	0x2529085C	# addiu       $t1, $t1, 0x85C
	.word	0x0329A021	# addu        $s4, $t9, $t1
	.word	0x000A5100	# sll         $t2, $t2, 4
	.word	0x028A2021	# addu        $a0, $s4, $t2
	.word	0x00A03021	# addu        $a2, $a1, $zero
	jal	spr_set_color
	.word	0x00A03821	# addu        $a3, $a1, $zero
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x001558C0	# sll         $t3, $s5, 3
	.word	0x8CA57CD8	# lw          $a1, 0x7CD8($a1)
	.word	0x01755823	# subu        $t3, $t3, $s5
	.word	0x000B5900	# sll         $t3, $t3, 4
	.word	0x028B2021	# addu        $a0, $s4, $t3
	jal	spr_set_scale
	.word	0x00A03021	# addu        $a2, $a1, $zero
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x8FC2002C	# lw          $v0, 0x2C($fp)
	.word	0x00000000	# nop
	.word	0x304C0008	# andi        $t4, $v0, 0x8
	.word	0x1180001F	# beqz        $t4, . + 4 + (0x1F << 2)
	.word	0x00000000	# nop
	.word	0x8FAD00AC	# lw          $t5, 0xAC($sp)
	.word	0x3C188011	# lui         $t8, 0x8011
	.word	0x000D7080	# sll         $t6, $t5, 2
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01CD7021	# addu        $t6, $t6, $t5
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x01CD7021	# addu        $t6, $t6, $t5
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x2718085C	# addiu       $t8, $t8, 0x85C
	.word	0x30430080	# andi        $v1, $v0, 0x80
	.word	0x10600003	# beqz        $v1, . + 4 + (0x3 << 2)
	.word	0x01D8A021	# addu        $s4, $t6, $t8
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x240600FF	# addiu       $a2, $zero, 0xFF
	.word	0x00003021	# addu        $a2, $zero, $zero
	.word	0x10600004	# beqz        $v1, . + 4 + (0x4 << 2)
	.word	0x240700FF	# addiu       $a3, $zero, 0xFF
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x240700FF	# addiu       $a3, $zero, 0xFF
	.word	0x001578C0	# sll         $t7, $s5, 3
	.word	0x01F57823	# subu        $t7, $t7, $s5
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x028F2021	# addu        $a0, $s4, $t7
	jal	spr_set_color
	.word	0x240500FF	# addiu       $a1, $zero, 0xFF
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x00000000	# nop
	.word	0x3C088007	# lui         $t0, 0x8007
	.word	0x8D087CC0	# lw          $t0, 0x7CC0($t0)
	.word	0x3C038011	# lui         $v1, 0x8011
	.word	0x0008C880	# sll         $t9, $t0, 2
	.word	0x0328C823	# subu        $t9, $t9, $t0
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x0328C821	# addu        $t9, $t9, $t0
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x0328C821	# addu        $t9, $t9, $t0
	.word	0x0019C8C0	# sll         $t9, $t9, 3
	.word	0x00791821	# addu        $v1, $v1, $t9
	.word	0x8C630820	# lw          $v1, 0x820($v1)
	.word	0x1000033B	# b           . + 4 + (0x33B << 2)
	.word	0x8FC20000	# lw          $v0, 0x0($fp)
	.word	0x8FC2002C	# lw          $v0, 0x2C($fp)
	.word	0x00000000	# nop
	.word	0x30490004	# andi        $t1, $v0, 0x4
	.word	0x11200064	# beqz        $t1, . + 4 + (0x64 << 2)
	.word	0x304B0010	# andi        $t3, $v0, 0x10
	.word	0x8FC20684	# lw          $v0, 0x684($fp)
	.word	0x240F001E	# addiu       $t7, $zero, 0x1E
	.word	0x01E2001A	# div         $zero, $t7, $v0
	.word	0x8FCA067C	# lw          $t2, 0x67C($fp)
	.word	0x3C0E8011	# lui         $t6, 0x8011
	.word	0x254B0001	# addiu       $t3, $t2, 0x1
	.word	0xAFCB067C	# sw          $t3, 0x67C($fp)
	.word	0x8FAC00AC	# lw          $t4, 0xAC($sp)
	.word	0x8FD8067C	# lw          $t8, 0x67C($fp)
	.word	0x000C6880	# sll         $t5, $t4, 2
	.word	0x01AC6823	# subu        $t5, $t5, $t4
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x01AC6821	# addu        $t5, $t5, $t4
	.word	0x000D6900	# sll         $t5, $t5, 4
	.word	0x01AC6821	# addu        $t5, $t5, $t4
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x25CE085C	# addiu       $t6, $t6, 0x85C
	.word	0x01AEA021	# addu        $s4, $t5, $t6
	.word	0x14400002	# bnez        $v0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x15E10002	# bne         $t7, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x00004012	# mflo        $t0
	.word	0x0118082A	# slt         $at, $t0, $t8
	.word	0x10200033	# beqz        $at, . + 4 + (0x33 << 2)
	.word	0x00000000	# nop
	.word	0x8FD90680	# lw          $t9, 0x680($fp)
	.word	0x00156880	# sll         $t5, $s5, 2
	.word	0x27290001	# addiu       $t1, $t9, 0x1
	.word	0xAFC90680	# sw          $t1, 0x680($fp)
	.word	0x8FAB00AC	# lw          $t3, 0xAC($sp)
	.word	0x01B56821	# addu        $t5, $t5, $s5
	.word	0x000B6080	# sll         $t4, $t3, 2
	.word	0x018B6023	# subu        $t4, $t4, $t3
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x018B6021	# addu        $t4, $t4, $t3
	.word	0x000C6100	# sll         $t4, $t4, 4
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x001550C0	# sll         $t2, $s5, 3
	.word	0x8FC30680	# lw          $v1, 0x680($fp)
	.word	0x01555023	# subu        $t2, $t2, $s5
	.word	0x01B56821	# addu        $t5, $t5, $s5
	.word	0x018B6021	# addu        $t4, $t4, $t3
	.word	0x000C60C0	# sll         $t4, $t4, 3
	.word	0x000D6940	# sll         $t5, $t5, 5
	.word	0x000A5100	# sll         $t2, $t2, 4
	.word	0x3C0F8011	# lui         $t7, 0x8011
	.word	0x25EF093C	# addiu       $t7, $t7, 0x93C
	.word	0x03CA2021	# addu        $a0, $fp, $t2
	.word	0x018D7021	# addu        $t6, $t4, $t5
	.word	0x0062082A	# slt         $at, $v1, $v0
	.word	0x01CF2821	# addu        $a1, $t6, $t7
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x2484003C	# addiu       $a0, $a0, 0x3C
	.word	0xAFC00680	# sw          $zero, 0x680($fp)
	.word	0x8FC30680	# lw          $v1, 0x680($fp)
	.word	0x00000000	# nop
	.word	0x0003C0C0	# sll         $t8, $v1, 3
	.word	0x0303C023	# subu        $t8, $t8, $v1
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x00B84021	# addu        $t0, $a1, $t8
	.word	0x2519006C	# addiu       $t9, $t0, 0x6C
	.word	0x00804821	# addu        $t1, $a0, $zero
	.word	0x8D010000	# lw          $at, 0x0($t0)
	.word	0x2508000C	# addiu       $t0, $t0, 0xC
	.word	0xAD210000	# sw          $at, 0x0($t1)
	.word	0x8D01FFF8	# lw          $at, -0x8($t0)
	.word	0x2529000C	# addiu       $t1, $t1, 0xC
	.word	0xAD21FFF8	# sw          $at, -0x8($t1)
	.word	0x8D01FFFC	# lw          $at, -0x4($t0)
	.word	0x1519FFF8	# bne         $t0, $t9, . + 4 + (-0x8 << 2)
	.word	0xAD21FFFC	# sw          $at, -0x4($t1)
	.word	0x8D010000	# lw          $at, 0x0($t0)
	.word	0x00000000	# nop
	.word	0xAD210000	# sw          $at, 0x0($t1)
	.word	0xAFC0067C	# sw          $zero, 0x67C($fp)
	.word	0x8FC50678	# lw          $a1, 0x678($fp)
	.word	0x001550C0	# sll         $t2, $s5, 3
	.word	0x01555023	# subu        $t2, $t2, $s5
	.word	0x000A5100	# sll         $t2, $t2, 4
	.word	0x028A2021	# addu        $a0, $s4, $t2
	.word	0x00000000	# nop
	.word	0x04A10002	# bgez        $a1, . + 4 + (0x2 << 2)
	.word	0x00A00821	# addu        $at, $a1, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00012843	# sra         $a1, $at, 1
	.word	0x00A03021	# addu        $a2, $a1, $zero
	jal	spr_set_color
	.word	0x00A03821	# addu        $a3, $a1, $zero
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x8FC2002C	# lw          $v0, 0x2C($fp)
	.word	0x00000000	# nop
	.word	0x304B0010	# andi        $t3, $v0, 0x10
	.word	0x116000CB	# beqz        $t3, . + 4 + (0xCB << 2)
	.word	0x8FAE00AC	# lw          $t6, 0xAC($sp)
	.word	0x8FC40004	# lw          $a0, 0x4($fp)
	.word	0x00009021	# addu        $s2, $zero, $zero
	jal	obj_count_by_id_alt
	.word	0x0000A821	# addu        $s5, $zero, $zero
	.word	0x18400012	# blez        $v0, . + 4 + (0x12 << 2)
	.word	0x00000000	# nop
	.word	0x240D0020	# addiu       $t5, $zero, 0x20
	.word	0x01A2001A	# div         $zero, $t5, $v0
	.word	0x3C0C8007	# lui         $t4, 0x8007
	.word	0x8D8C7CEC	# lw          $t4, 0x7CEC($t4)
	.word	0x00007012	# mflo        $t6
	.word	0x018E7823	# subu        $t7, $t4, $t6
	.word	0x14400002	# bnez        $v0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x15A10002	# bne         $t5, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2F7CEC	# sw          $t7, 0x7CEC($at)
	.word	0x3C188007	# lui         $t8, 0x8007
	.word	0x8F187CEC	# lw          $t8, 0x7CEC($t8)
	.word	0x00000000	# nop
	.word	0x0701008C	# bgez        $t8, . + 4 + (0x8C << 2)
	.word	0x8FA800AC	# lw          $t0, 0xAC($sp)
	.word	0x3C198007	# lui         $t9, 0x8007
	.word	0x8F397CC0	# lw          $t9, 0x7CC0($t9)
	.word	0x8FC30004	# lw          $v1, 0x4($fp)
	.word	0x00194080	# sll         $t0, $t9, 2
	.word	0x01194023	# subu        $t0, $t0, $t9
	.word	0x00084080	# sll         $t0, $t0, 2
	.word	0x01194021	# addu        $t0, $t0, $t9
	.word	0x00084100	# sll         $t0, $t0, 4
	.word	0x3C098011	# lui         $t1, 0x8011
	.word	0x240B1000	# addiu       $t3, $zero, 0x1000
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x01194021	# addu        $t0, $t0, $t9
	.word	0x000840C0	# sll         $t0, $t0, 3
	.word	0xAC2B7CEC	# sw          $t3, 0x7CEC($at)
	.word	0x25290820	# addiu       $t1, $t1, 0x820
	.word	0x00608021	# addu        $s0, $v1, $zero
	.word	0x2A01003C	# slti        $at, $s0, 0x3C
	.word	0x01095021	# addu        $t2, $t0, $t1
	.word	0x10200006	# beqz        $at, . + 4 + (0x6 << 2)
	.word	0xAFAA0054	# sw          $t2, 0x54($sp)
	.word	0x240D002D	# addiu       $t5, $zero, 0x2D
	.word	0xAFAD0094	# sw          $t5, 0x94($sp)
	.word	0x2402001E	# addiu       $v0, $zero, 0x1E
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0x0000A021	# addu        $s4, $zero, $zero
	.word	0x240C004B	# addiu       $t4, $zero, 0x4B
	.word	0xAFAC0094	# sw          $t4, 0x94($sp)
	.word	0x2402003C	# addiu       $v0, $zero, 0x3C
	.word	0x24140001	# addiu       $s4, $zero, 0x1
	.word	0x0050082A	# slt         $at, $v0, $s0
	.word	0x10200009	# beqz        $at, . + 4 + (0x9 << 2)
	.word	0x00408821	# addu        $s1, $v0, $zero
	jal	obj_count_by_id_alt
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x0230082A	# slt         $at, $s1, $s0
	.word	0x1420FFFB	# bnez        $at, . + 4 + (-0x5 << 2)
	.word	0x02429021	# addu        $s2, $s2, $v0
	.word	0x8FC30004	# lw          $v1, 0x4($fp)
	.word	0x00000000	# nop
	jal	obj_remove_by_id
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x8FAE0094	# lw          $t6, 0x94($sp)
	.word	0x26110001	# addiu       $s1, $s0, 0x1
	.word	0x25CFFFFF	# addiu       $t7, $t6, -0x1
	.word	0x020F082A	# slt         $at, $s0, $t7
	.word	0x1020004B	# beqz        $at, . + 4 + (0x4B << 2)
	.word	0x00000000	# nop
	.word	0x02202021	# addu        $a0, $s1, $zero
	jal	obj_count_by_id_alt
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x18400041	# blez        $v0, . + 4 + (0x41 << 2)
	.word	0x00409821	# addu        $s3, $v0, $zero
	jal	obj_find_slot_by_id
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x1041003D	# beq         $v0, $at, . + 4 + (0x3D << 2)
	.word	0x8FAF0094	# lw          $t7, 0x94($sp)
	.word	0x0002C080	# sll         $t8, $v0, 2
	.word	0x0302C023	# subu        $t8, $t8, $v0
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x0302C021	# addu        $t8, $t8, $v0
	.word	0x00146900	# sll         $t5, $s4, 4
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x01B46823	# subu        $t5, $t5, $s4
	.word	0x0302C021	# addu        $t8, $t8, $v0
	.word	0x3C198011	# lui         $t9, 0x8011
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x00126080	# sll         $t4, $s2, 2
	.word	0x3C0F8006	# lui         $t7, 0x8006
	.word	0x27390820	# addiu       $t9, $t9, 0x820
	.word	0x0018C0C0	# sll         $t8, $t8, 3
	.word	0x25EF6574	# addiu       $t7, $t7, 0x6574
	.word	0x01AC7021	# addu        $t6, $t5, $t4
	.word	0x03193021	# addu        $a2, $t8, $t9
	.word	0x00024880	# sll         $t1, $v0, 2
	.word	0x01CF1821	# addu        $v1, $t6, $t7
	.word	0x84780000	# lh          $t8, 0x0($v1)
	.word	0x01224823	# subu        $t1, $t1, $v0
	.word	0x3C0A800F	# lui         $t2, 0x800F
	.word	0x254ACBF8	# addiu       $t2, $t2, -0x3408
	.word	0x000948C0	# sll         $t1, $t1, 3
	.word	0x2628FFFF	# addiu       $t0, $s1, -0x1
	.word	0x012A2821	# addu        $a1, $t1, $t2
	.word	0x27190019	# addiu       $t9, $t8, 0x19
	.word	0xACC80004	# sw          $t0, 0x4($a2)
	.word	0xACB90008	# sw          $t9, 0x8($a1)
	.word	0x8CC4000C	# lw          $a0, 0xC($a2)
	.word	0x84680002	# lh          $t0, 0x2($v1)
	.word	0x8CAA0008	# lw          $t2, 0x8($a1)
	.word	0x8CCB0010	# lw          $t3, 0x10($a2)
	.word	0x25090019	# addiu       $t1, $t0, 0x19
	.word	0x008A082A	# slt         $at, $a0, $t2
	.word	0xACA9000C	# sw          $t1, 0xC($a1)
	.word	0xACA40000	# sw          $a0, 0x0($a1)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x24150001	# addiu       $s5, $zero, 0x1
	.word	0x10200003	# beqz        $at, . + 4 + (0x3 << 2)
	.word	0xACAB0004	# sw          $t3, 0x4($a1)
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0xACB60010	# sw          $s6, 0x10($a1)
	.word	0xACB70010	# sw          $s7, 0x10($a1)
	.word	0x8CAB000C	# lw          $t3, 0xC($a1)
	.word	0x8CAD0004	# lw          $t5, 0x4($a1)
	.word	0x00000000	# nop
	.word	0x01AB082A	# slt         $at, $t5, $t3
	.word	0x10200003	# beqz        $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0xACB60014	# sw          $s6, 0x14($a1)
	.word	0xACB70014	# sw          $s7, 0x14($a1)
	.word	0x8CCC002C	# lw          $t4, 0x2C($a2)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x0213082A	# slt         $at, $s0, $s3
	.word	0x358E0040	# ori         $t6, $t4, 0x40
	.word	0x1420FFC1	# bnez        $at, . + 4 + (-0x3F << 2)
	.word	0xACCE002C	# sw          $t6, 0x2C($a2)
	.word	0x8FAF0094	# lw          $t7, 0x94($sp)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x022F082A	# slt         $at, $s1, $t7
	.word	0x1420FFB8	# bnez        $at, . + 4 + (-0x48 << 2)
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x16A00002	# bnez        $s5, . + 4 + (0x2 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC209860	# sw          $zero, -0x67A0($at)
	.word	0x8FB80054	# lw          $t8, 0x54($sp)
	.word	0x00000000	# nop
	.word	0x8F190004	# lw          $t9, 0x4($t8)
	.word	0x00000000	# nop
	.word	0x17200003	# bnez        $t9, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	jal	obj_select
	.word	0x24040006	# addiu       $a0, $zero, 0x6
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x3C068013	# lui         $a2, 0x8013
	.word	0x10000278	# b           . + 4 + (0x278 << 2)
	.word	0x24C67B20	# addiu       $a2, $a2, 0x7B20
	.word	0x8FA800AC	# lw          $t0, 0xAC($sp)
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x00084880	# sll         $t1, $t0, 2
	.word	0x01284823	# subu        $t1, $t1, $t0
	.word	0x00094880	# sll         $t1, $t1, 2
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x01284821	# addu        $t1, $t1, $t0
	.word	0x00094900	# sll         $t1, $t1, 4
	.word	0x8FC50678	# lw          $a1, 0x678($fp)
	.word	0x3C0A8011	# lui         $t2, 0x8011
	.word	0x01284821	# addu        $t1, $t1, $t0
	.word	0x001558C0	# sll         $t3, $s5, 3
	.word	0x000948C0	# sll         $t1, $t1, 3
	.word	0x254A085C	# addiu       $t2, $t2, 0x85C
	.word	0x01755823	# subu        $t3, $t3, $s5
	.word	0x000B5900	# sll         $t3, $t3, 4
	.word	0x012AA021	# addu        $s4, $t1, $t2
	.word	0x028B2021	# addu        $a0, $s4, $t3
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x00A03021	# addu        $a2, $a1, $zero
	jal	spr_set_color
	.word	0x00A03821	# addu        $a3, $a1, $zero
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x3C0C8007	# lui         $t4, 0x8007
	.word	0x8D8C7CEC	# lw          $t4, 0x7CEC($t4)
	.word	0x001568C0	# sll         $t5, $s5, 3
	.word	0x01B56823	# subu        $t5, $t5, $s5
	.word	0x000D6900	# sll         $t5, $t5, 4
	.word	0x028D2021	# addu        $a0, $s4, $t5
	.word	0x01802821	# addu        $a1, $t4, $zero
	jal	spr_set_scale
	.word	0x01803021	# addu        $a2, $t4, $zero
	.word	0x100001F8	# b           . + 4 + (0x1F8 << 2)
	.word	0x00000000	# nop
	.word	0x8FAE00AC	# lw          $t6, 0xAC($sp)
	.word	0x3C188011	# lui         $t8, 0x8011
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01EE7821	# addu        $t7, $t7, $t6
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x01EE7821	# addu        $t7, $t7, $t6
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x2718085C	# addiu       $t8, $t8, 0x85C
	.word	0x30590020	# andi        $t9, $v0, 0x20
	.word	0x1320014E	# beqz        $t9, . + 4 + (0x14E << 2)
	.word	0x01F8A021	# addu        $s4, $t7, $t8
	.word	0x8FC50678	# lw          $a1, 0x678($fp)
	.word	0x001540C0	# sll         $t0, $s5, 3
	.word	0x01154023	# subu        $t0, $t0, $s5
	.word	0x00084100	# sll         $t0, $t0, 4
	.word	0x02882021	# addu        $a0, $s4, $t0
	.word	0x00000000	# nop
	.word	0x04A10002	# bgez        $a1, . + 4 + (0x2 << 2)
	.word	0x00A00821	# addu        $at, $a1, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00012843	# sra         $a1, $at, 1
	.word	0x00A03021	# addu        $a2, $a1, $zero
	jal	spr_set_color
	.word	0x00A03821	# addu        $a3, $a1, $zero
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D299864	# lw          $t1, -0x679C($t1)
	.word	0x8FD00004	# lw          $s0, 0x4($fp)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x15210083	# bne         $t1, $at, . + 4 + (0x83 << 2)
	.word	0x00000000	# nop
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4A9868	# lw          $t2, -0x6798($t2)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x11410004	# beq         $t2, $at, . + 4 + (0x4 << 2)
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0x1550007C	# bne         $t2, $s0, . + 4 + (0x7C << 2)
	.word	0x00000000	# nop
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DAD9868	# lw          $t5, -0x6798($t5)
	.word	0xAC2B9860	# sw          $t3, -0x67A0($at)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x15A1005A	# bne         $t5, $at, . + 4 + (0x5A << 2)
	.word	0x2A01003C	# slti        $at, $s0, 0x3C
	.word	0x10200006	# beqz        $at, . + 4 + (0x6 << 2)
	.word	0x24130001	# addiu       $s3, $zero, 0x1
	.word	0x00009821	# addu        $s3, $zero, $zero
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0x2612FFE2	# addiu       $s2, $s0, -0x1E
	.word	0x24130001	# addiu       $s3, $zero, 0x1
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x2612FFC4	# addiu       $s2, $s0, -0x3C
	.word	0x00136080	# sll         $t4, $s3, 2
	.word	0x00127080	# sll         $t6, $s2, 2
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x01936023	# subu        $t4, $t4, $s3
	.word	0x000C60C0	# sll         $t4, $t4, 3
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x01936023	# subu        $t4, $t4, $s3
	.word	0x000C6180	# sll         $t4, $t4, 6
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x3C18800F	# lui         $t8, 0x800F
	.word	0x2718D570	# addiu       $t8, $t8, -0x2A90
	.word	0x018E7821	# addu        $t7, $t4, $t6
	jal	mc_copy_file_step
	.word	0x01F82821	# addu        $a1, $t7, $t8
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x1041000A	# beq         $v0, $at, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x8C846568	# lw          $a0, 0x6568($a0)
	jal	obj_select
	.word	0xAC309868	# sw          $s0, -0x6798($at)
	jal	mc_select_entry
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000034	# b           . + 4 + (0x34 << 2)
	.word	0x8FAE00AC	# lw          $t6, 0xAC($sp)
	.word	0x3C028011	# lui         $v0, 0x8011
	.word	0x3C068013	# lui         $a2, 0x8013
	.word	0x24C67B20	# addiu       $a2, $a2, 0x7B20
	.word	0x24420820	# addiu       $v0, $v0, 0x820
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x8C59002C	# lw          $t9, 0x2C($v0)
	.word	0x00000000	# nop
	.word	0x33280020	# andi        $t0, $t9, 0x20
	.word	0x11000002	# beqz        $t0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0xAC400004	# sw          $zero, 0x4($v0)
	.word	0x24420688	# addiu       $v0, $v0, 0x688
	.word	0x1446FFF8	# bne         $v0, $a2, . + 4 + (-0x8 << 2)
	.word	0x2A41000F	# slti        $at, $s2, 0xF
	.word	0x1020001B	# beqz        $at, . + 4 + (0x1B << 2)
	.word	0x26510001	# addiu       $s1, $s2, 0x1
	.word	0x00134880	# sll         $t1, $s3, 2
	.word	0x00115080	# sll         $t2, $s1, 2
	.word	0x01515023	# subu        $t2, $t2, $s1
	.word	0x01334823	# subu        $t1, $t1, $s3
	.word	0x000948C0	# sll         $t1, $t1, 3
	.word	0x000A50C0	# sll         $t2, $t2, 3
	.word	0x01515023	# subu        $t2, $t2, $s1
	.word	0x01334823	# subu        $t1, $t1, $s3
	.word	0x00094980	# sll         $t1, $t1, 6
	.word	0x000A5080	# sll         $t2, $t2, 2
	.word	0x3C0D800F	# lui         $t5, 0x800F
	.word	0x25ADD4F8	# addiu       $t5, $t5, -0x2B08
	.word	0x012A5821	# addu        $t3, $t1, $t2
	.word	0x016D8021	# addu        $s0, $t3, $t5
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	util_clear_bytes
	.word	0x2405005C	# addiu       $a1, $zero, 0x5C
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x2A210010	# slti        $at, $s1, 0x10
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x2610005C	# addiu       $s0, $s0, 0x5C
	.word	0x3C068013	# lui         $a2, 0x8013
	.word	0x1000FFF7	# b           . + 4 + (-0x9 << 2)
	.word	0x24C67B20	# addiu       $a2, $a2, 0x7B20
	.word	0x3C068013	# lui         $a2, 0x8013
	.word	0x24C67B20	# addiu       $a2, $a2, 0x7B20
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC209860	# sw          $zero, -0x67A0($at)
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x240CFFFF	# addiu       $t4, $zero, -0x1
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x100001D0	# b           . + 4 + (0x1D0 << 2)
	.word	0xAC2C9864	# sw          $t4, -0x679C($at)
	.word	0x8FAE00AC	# lw          $t6, 0xAC($sp)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC2E9730	# sw          $t6, -0x68D0($at)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF986C	# lw          $t7, -0x6794($t7)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x15E10011	# bne         $t7, $at, . + 4 + (0x11 << 2)
	.word	0x00000000	# nop
	.word	0x8FB800AC	# lw          $t8, 0xAC($sp)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x00184080	# sll         $t0, $t8, 2
	.word	0x3C198014	# lui         $t9, 0x8014
	.word	0x3C09800F	# lui         $t1, 0x800F
	.word	0xAC389864	# sw          $t8, -0x679C($at)
	.word	0x01184023	# subu        $t0, $t0, $t8
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x000840C0	# sll         $t0, $t0, 3
	.word	0x2529CBF8	# addiu       $t1, $t1, -0x3408
	.word	0x2739DD48	# addiu       $t9, $t9, -0x22B8
	.word	0x01098021	# addu        $s0, $t0, $t1
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0xAC38986C	# sw          $t8, -0x6794($at)
	.word	0x1000001C	# b           . + 4 + (0x1C << 2)
	.word	0x03199821	# addu        $s3, $t8, $t9
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x3C068013	# lui         $a2, 0x8013
	.word	0x100001B3	# b           . + 4 + (0x1B3 << 2)
	.word	0x24C67B20	# addiu       $a2, $a2, 0x7B20
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4A9864	# lw          $t2, -0x679C($t2)
	.word	0x8FAB00AC	# lw          $t3, 0xAC($sp)
	.word	0x00000000	# nop
	.word	0x114B0007	# beq         $t2, $t3, . + 4 + (0x7 << 2)
	.word	0x8FAD00AC	# lw          $t5, 0xAC($sp)
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x3C068013	# lui         $a2, 0x8013
	.word	0x100001A8	# b           . + 4 + (0x1A8 << 2)
	.word	0x24C67B20	# addiu       $a2, $a2, 0x7B20
	.word	0x8FAD00AC	# lw          $t5, 0xAC($sp)
	.word	0x3C0C8014	# lui         $t4, 0x8014
	.word	0x000D7080	# sll         $t6, $t5, 2
	.word	0x3C0F800F	# lui         $t7, 0x800F
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x25EFCBF8	# addiu       $t7, $t7, -0x3408
	.word	0x258CDD48	# addiu       $t4, $t4, -0x22B8
	.word	0x01CF8021	# addu        $s0, $t6, $t7
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x01AC9821	# addu        $s3, $t5, $t4
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x0015C0C0	# sll         $t8, $s5, 3
	.word	0x0315C023	# subu        $t8, $t8, $s5
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x03D84021	# addu        $t0, $fp, $t8
	.word	0xAD1900A8	# sw          $t9, 0xA8($t0)
	.word	0x82690000	# lb          $t1, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x15200019	# bnez        $t1, . + 4 + (0x19 << 2)
	.word	0x00000000	# nop
	.word	0x8E030010	# lw          $v1, 0x10($s0)
	.word	0x8FCA000C	# lw          $t2, 0xC($fp)
	.word	0x00000000	# nop
	.word	0x01435821	# addu        $t3, $t2, $v1
	.word	0x04600007	# bltz        $v1, . + 4 + (0x7 << 2)
	.word	0xAFCB000C	# sw          $t3, 0xC($fp)
	.word	0x8E020008	# lw          $v0, 0x8($s0)
	.word	0x8FCC000C	# lw          $t4, 0xC($fp)
	.word	0x00000000	# nop
	.word	0x0182082A	# slt         $at, $t4, $v0
	.word	0x10200009	# beqz        $at, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x0461004A	# bgez        $v1, . + 4 + (0x4A << 2)
	.word	0x00000000	# nop
	.word	0x8E020008	# lw          $v0, 0x8($s0)
	.word	0x8FCD000C	# lw          $t5, 0xC($fp)
	.word	0x00000000	# nop
	.word	0x01A2082A	# slt         $at, $t5, $v0
	.word	0x10200044	# beqz        $at, . + 4 + (0x44 << 2)
	.word	0x00000000	# nop
	.word	0xAFC2000C	# sw          $v0, 0xC($fp)
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x10000040	# b           . + 4 + (0x40 << 2)
	.word	0xA26E0000	# sb          $t6, 0x0($s3)
	.word	0x8E030014	# lw          $v1, 0x14($s0)
	.word	0x8FCF0010	# lw          $t7, 0x10($fp)
	.word	0x00000000	# nop
	.word	0x01E3C021	# addu        $t8, $t7, $v1
	.word	0x04600007	# bltz        $v1, . + 4 + (0x7 << 2)
	.word	0xAFD80010	# sw          $t8, 0x10($fp)
	.word	0x8E02000C	# lw          $v0, 0xC($s0)
	.word	0x8FD90010	# lw          $t9, 0x10($fp)
	.word	0x00000000	# nop
	.word	0x0322082A	# slt         $at, $t9, $v0
	.word	0x10200009	# beqz        $at, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x04610032	# bgez        $v1, . + 4 + (0x32 << 2)
	.word	0x00000000	# nop
	.word	0x8E02000C	# lw          $v0, 0xC($s0)
	.word	0x8FC80010	# lw          $t0, 0x10($fp)
	.word	0x00000000	# nop
	.word	0x0102082A	# slt         $at, $t0, $v0
	.word	0x1020002C	# beqz        $at, . + 4 + (0x2C << 2)
	.word	0x00000000	# nop
	.word	0x8FC9002C	# lw          $t1, 0x2C($fp)
	.word	0x001558C0	# sll         $t3, $s5, 3
	.word	0x2401FFDF	# addiu       $at, $zero, -0x21
	.word	0x01755823	# subu        $t3, $t3, $s5
	.word	0x000B5900	# sll         $t3, $t3, 4
	.word	0x01215024	# and         $t2, $t1, $at
	.word	0xAFC20010	# sw          $v0, 0x10($fp)
	.word	0xAFCA002C	# sw          $t2, 0x2C($fp)
	.word	0x028B2021	# addu        $a0, $s4, $t3
	jal	spr_set_depth
	.word	0x24050203	# addiu       $a1, $zero, 0x203
	.word	0xA2600000	# sb          $zero, 0x0($s3)
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DAD9730	# lw          $t5, -0x68D0($t5)
	.word	0x3C0F8011	# lui         $t7, 0x8011
	.word	0x000D7080	# sll         $t6, $t5, 2
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01CD7021	# addu        $t6, $t6, $t5
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x01CD7021	# addu        $t6, $t6, $t5
	.word	0x240CFFFF	# addiu       $t4, $zero, -0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x25EF0820	# addiu       $t7, $t7, 0x820
	.word	0xAC2C9864	# sw          $t4, -0x679C($at)
	.word	0x01CF1021	# addu        $v0, $t6, $t7
	.word	0x8C58067C	# lw          $t8, 0x67C($v0)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0xAFD8067C	# sw          $t8, 0x67C($fp)
	.word	0x8C590680	# lw          $t9, 0x680($v0)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0xAFD90680	# sw          $t9, 0x680($fp)
	.word	0x8D089868	# lw          $t0, -0x6798($t0)
	.word	0x00000000	# nop
	.word	0x15010004	# bne         $t0, $at, . + 4 + (0x4 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC209860	# sw          $zero, -0x67A0($at)
	jal	mc_select_entry
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x00000000	# nop
	.word	0x8FC50678	# lw          $a1, 0x678($fp)
	.word	0x001548C0	# sll         $t1, $s5, 3
	.word	0x01354823	# subu        $t1, $t1, $s5
	.word	0x00094900	# sll         $t1, $t1, 4
	.word	0x02892021	# addu        $a0, $s4, $t1
	.word	0x00A03021	# addu        $a2, $a1, $zero
	jal	spr_set_color
	.word	0x00A03821	# addu        $a3, $a1, $zero
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x8FC5000C	# lw          $a1, 0xC($fp)
	.word	0x001550C0	# sll         $t2, $s5, 3
	.word	0x01555023	# subu        $t2, $t2, $s5
	.word	0x000A5100	# sll         $t2, $t2, 4
	.word	0x8FC60010	# lw          $a2, 0x10($fp)
	jal	spr_set_position
	.word	0x028A2021	# addu        $a0, $s4, $t2
	.word	0x8FCB0684	# lw          $t3, 0x684($fp)
	.word	0x00000000	# nop
	.word	0x19600020	# blez        $t3, . + 4 + (0x20 << 2)
	.word	0x00000000	# nop
	.word	0x8FAC00AC	# lw          $t4, 0xAC($sp)
	.word	0x3C0E8011	# lui         $t6, 0x8011
	.word	0x000C6880	# sll         $t5, $t4, 2
	.word	0x01AC6823	# subu        $t5, $t5, $t4
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x01AC6821	# addu        $t5, $t5, $t4
	.word	0x000D6900	# sll         $t5, $t5, 4
	.word	0x01AC6821	# addu        $t5, $t5, $t4
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x25CE093C	# addiu       $t6, $t6, 0x93C
	.word	0x01AE8021	# addu        $s0, $t5, $t6
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x0011C8C0	# sll         $t9, $s1, 3
	.word	0x00157880	# sll         $t7, $s5, 2
	.word	0x01F57821	# addu        $t7, $t7, $s5
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01F57821	# addu        $t7, $t7, $s5
	.word	0x000F7940	# sll         $t7, $t7, 5
	.word	0x0331C823	# subu        $t9, $t9, $s1
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x020FC021	# addu        $t8, $s0, $t7
	.word	0x8FC5000C	# lw          $a1, 0xC($fp)
	.word	0x8FC60010	# lw          $a2, 0x10($fp)
	jal	spr_set_position
	.word	0x03192021	# addu        $a0, $t8, $t9
	.word	0x8FC80684	# lw          $t0, 0x684($fp)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x0228082A	# slt         $at, $s1, $t0
	.word	0x1420FFED	# bnez        $at, . + 4 + (-0x13 << 2)
	.word	0x00000000	# nop
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D299864	# lw          $t1, -0x679C($t1)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x15210005	# bne         $t1, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x10000104	# b           . + 4 + (0x104 << 2)
	.word	0xAFA000AC	# sw          $zero, 0xAC($sp)
	.word	0x1000009E	# b           . + 4 + (0x9E << 2)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x304A0040	# andi        $t2, $v0, 0x40
	.word	0x1140008A	# beqz        $t2, . + 4 + (0x8A << 2)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x8FAC00AC	# lw          $t4, 0xAC($sp)
	.word	0x001558C0	# sll         $t3, $s5, 3
	.word	0x000C7080	# sll         $t6, $t4, 2
	.word	0x01755823	# subu        $t3, $t3, $s5
	.word	0x3C0D8014	# lui         $t5, 0x8014
	.word	0x3C0F800F	# lui         $t7, 0x800F
	.word	0x01CC7023	# subu        $t6, $t6, $t4
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x25EFCBF8	# addiu       $t7, $t7, -0x3408
	.word	0x25ADDD48	# addiu       $t5, $t5, -0x22B8
	.word	0x000B5900	# sll         $t3, $t3, 4
	.word	0x028B2021	# addu        $a0, $s4, $t3
	.word	0x01CF8021	# addu        $s0, $t6, $t7
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x00008821	# addu        $s1, $zero, $zero
	jal	spr_set_depth
	.word	0x018D9821	# addu        $s3, $t4, $t5
	.word	0x82780000	# lb          $t8, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x17000019	# bnez        $t8, . + 4 + (0x19 << 2)
	.word	0x00000000	# nop
	.word	0x8E030010	# lw          $v1, 0x10($s0)
	.word	0x8FD9000C	# lw          $t9, 0xC($fp)
	.word	0x00000000	# nop
	.word	0x03234021	# addu        $t0, $t9, $v1
	.word	0x04600007	# bltz        $v1, . + 4 + (0x7 << 2)
	.word	0xAFC8000C	# sw          $t0, 0xC($fp)
	.word	0x8E020008	# lw          $v0, 0x8($s0)
	.word	0x8FC9000C	# lw          $t1, 0xC($fp)
	.word	0x00000000	# nop
	.word	0x0122082A	# slt         $at, $t1, $v0
	.word	0x10200009	# beqz        $at, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x0461002F	# bgez        $v1, . + 4 + (0x2F << 2)
	.word	0x00000000	# nop
	.word	0x8E020008	# lw          $v0, 0x8($s0)
	.word	0x8FCA000C	# lw          $t2, 0xC($fp)
	.word	0x00000000	# nop
	.word	0x0142082A	# slt         $at, $t2, $v0
	.word	0x10200029	# beqz        $at, . + 4 + (0x29 << 2)
	.word	0x00000000	# nop
	.word	0xAFC2000C	# sw          $v0, 0xC($fp)
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0x10000025	# b           . + 4 + (0x25 << 2)
	.word	0xA26B0000	# sb          $t3, 0x0($s3)
	.word	0x8E030014	# lw          $v1, 0x14($s0)
	.word	0x8FCD0010	# lw          $t5, 0x10($fp)
	.word	0x00000000	# nop
	.word	0x01A36021	# addu        $t4, $t5, $v1
	.word	0x04600007	# bltz        $v1, . + 4 + (0x7 << 2)
	.word	0xAFCC0010	# sw          $t4, 0x10($fp)
	.word	0x8E02000C	# lw          $v0, 0xC($s0)
	.word	0x8FCE0010	# lw          $t6, 0x10($fp)
	.word	0x00000000	# nop
	.word	0x01C2082A	# slt         $at, $t6, $v0
	.word	0x10200009	# beqz        $at, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x04610017	# bgez        $v1, . + 4 + (0x17 << 2)
	.word	0x00000000	# nop
	.word	0x8E02000C	# lw          $v0, 0xC($s0)
	.word	0x8FCF0010	# lw          $t7, 0x10($fp)
	.word	0x00000000	# nop
	.word	0x01E2082A	# slt         $at, $t7, $v0
	.word	0x10200011	# beqz        $at, . + 4 + (0x11 << 2)
	.word	0x00000000	# nop
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x8FD8002C	# lw          $t8, 0x2C($fp)
	.word	0x001540C0	# sll         $t0, $s5, 3
	.word	0x2401FFBF	# addiu       $at, $zero, -0x41
	.word	0x01154023	# subu        $t0, $t0, $s5
	.word	0x00084100	# sll         $t0, $t0, 4
	.word	0x0301C824	# and         $t9, $t8, $at
	.word	0xAFC20010	# sw          $v0, 0x10($fp)
	.word	0xAFD9002C	# sw          $t9, 0x2C($fp)
	.word	0x02882021	# addu        $a0, $s4, $t0
	jal	spr_set_depth
	.word	0x24050203	# addiu       $a1, $zero, 0x203
	.word	0xA2600000	# sb          $zero, 0x0($s3)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC209860	# sw          $zero, -0x67A0($at)
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x8FC50678	# lw          $a1, 0x678($fp)
	.word	0x001548C0	# sll         $t1, $s5, 3
	.word	0x01354823	# subu        $t1, $t1, $s5
	.word	0x00094900	# sll         $t1, $t1, 4
	.word	0x02892021	# addu        $a0, $s4, $t1
	.word	0x00A03021	# addu        $a2, $a1, $zero
	jal	spr_set_color
	.word	0x00A03821	# addu        $a3, $a1, $zero
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x8FC5000C	# lw          $a1, 0xC($fp)
	.word	0x001550C0	# sll         $t2, $s5, 3
	.word	0x01555023	# subu        $t2, $t2, $s5
	.word	0x000A5100	# sll         $t2, $t2, 4
	.word	0x8FC60010	# lw          $a2, 0x10($fp)
	jal	spr_set_position
	.word	0x028A2021	# addu        $a0, $s4, $t2
	.word	0x8FCB0684	# lw          $t3, 0x684($fp)
	.word	0x00000000	# nop
	.word	0x19600033	# blez        $t3, . + 4 + (0x33 << 2)
	.word	0x00000000	# nop
	.word	0x8FAD00AC	# lw          $t5, 0xAC($sp)
	.word	0x3C0E8011	# lui         $t6, 0x8011
	.word	0x000D6080	# sll         $t4, $t5, 2
	.word	0x018D6023	# subu        $t4, $t4, $t5
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x018D6021	# addu        $t4, $t4, $t5
	.word	0x000C6100	# sll         $t4, $t4, 4
	.word	0x018D6021	# addu        $t4, $t4, $t5
	.word	0x000C60C0	# sll         $t4, $t4, 3
	.word	0x25CE093C	# addiu       $t6, $t6, 0x93C
	.word	0x018E8021	# addu        $s0, $t4, $t6
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x0011C8C0	# sll         $t9, $s1, 3
	.word	0x00157880	# sll         $t7, $s5, 2
	.word	0x01F57821	# addu        $t7, $t7, $s5
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01F57821	# addu        $t7, $t7, $s5
	.word	0x000F7940	# sll         $t7, $t7, 5
	.word	0x0331C823	# subu        $t9, $t9, $s1
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x020FC021	# addu        $t8, $s0, $t7
	.word	0x8FC5000C	# lw          $a1, 0xC($fp)
	.word	0x8FC60010	# lw          $a2, 0x10($fp)
	jal	spr_set_position
	.word	0x03192021	# addu        $a0, $t8, $t9
	.word	0x8FC80684	# lw          $t0, 0x684($fp)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x0228082A	# slt         $at, $s1, $t0
	.word	0x1420FFED	# bnez        $at, . + 4 + (-0x13 << 2)
	.word	0x00000000	# nop
	.word	0x10000012	# b           . + 4 + (0x12 << 2)
	.word	0x00000000	# nop
	.word	0x001548C0	# sll         $t1, $s5, 3
	.word	0x01354823	# subu        $t1, $t1, $s5
	.word	0x00094900	# sll         $t1, $t1, 4
	.word	0x02892021	# addu        $a0, $s4, $t1
	.word	0x24051000	# addiu       $a1, $zero, 0x1000
	jal	spr_set_scale
	.word	0x24061000	# addiu       $a2, $zero, 0x1000
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x8FC50678	# lw          $a1, 0x678($fp)
	.word	0x001550C0	# sll         $t2, $s5, 3
	.word	0x01555023	# subu        $t2, $t2, $s5
	.word	0x000A5100	# sll         $t2, $t2, 4
	.word	0x028A2021	# addu        $a0, $s4, $t2
	.word	0x00A03021	# addu        $a2, $a1, $zero
	jal	spr_set_color
	.word	0x00A03821	# addu        $a3, $a1, $zero
	.word	0x3C0B8007	# lui         $t3, 0x8007
	.word	0x8D6B7CC0	# lw          $t3, 0x7CC0($t3)
	.word	0x3C038011	# lui         $v1, 0x8011
	.word	0x000B6880	# sll         $t5, $t3, 2
	.word	0x01AB6823	# subu        $t5, $t5, $t3
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x01AB6821	# addu        $t5, $t5, $t3
	.word	0x000D6900	# sll         $t5, $t5, 4
	.word	0x01AB6821	# addu        $t5, $t5, $t3
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x006D1821	# addu        $v1, $v1, $t5
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x8C630820	# lw          $v1, 0x820($v1)
	.word	0x00000000	# nop
	.word	0x8FC20000	# lw          $v0, 0x0($fp)
	.word	0x00000000	# nop
	.word	0x10620020	# beq         $v1, $v0, . + 4 + (0x20 << 2)
	.word	0x00000000	# nop
	.word	0x1040001E	# beqz        $v0, . + 4 + (0x1E << 2)
	.word	0x24010064	# addiu       $at, $zero, 0x64
	.word	0x1041001C	# beq         $v0, $at, . + 4 + (0x1C << 2)
	.word	0x00000000	# nop
	.word	0x8FAC00AC	# lw          $t4, 0xAC($sp)
	.word	0x8FC50678	# lw          $a1, 0x678($fp)
	.word	0x000C7080	# sll         $t6, $t4, 2
	.word	0x01CC7023	# subu        $t6, $t6, $t4
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01CC7021	# addu        $t6, $t6, $t4
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x001578C0	# sll         $t7, $s5, 3
	.word	0x01F57823	# subu        $t7, $t7, $s5
	.word	0x01CC7021	# addu        $t6, $t6, $t4
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x3C198011	# lui         $t9, 0x8011
	.word	0x2739085C	# addiu       $t9, $t9, 0x85C
	.word	0x01CFC021	# addu        $t8, $t6, $t7
	.word	0x03192021	# addu        $a0, $t8, $t9
	.word	0x00000000	# nop
	.word	0x04A10002	# bgez        $a1, . + 4 + (0x2 << 2)
	.word	0x00A00821	# addu        $at, $a1, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00012843	# sra         $a1, $at, 1
	.word	0x00A03021	# addu        $a2, $a1, $zero
	jal	spr_set_color
	.word	0x00A03821	# addu        $a3, $a1, $zero
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x00000000	# nop
	.word	0x3C088007	# lui         $t0, 0x8007
	.word	0x8D087CE8	# lw          $t0, 0x7CE8($t0)
	.word	0x00000000	# nop
	.word	0x19000025	# blez        $t0, . + 4 + (0x25 << 2)
	.word	0x00000000	# nop
	.word	0x3C108009	# lui         $s0, 0x8009
	.word	0x261096F0	# addiu       $s0, $s0, -0x6910
	.word	0x8E090000	# lw          $t1, 0x0($s0)
	.word	0x8FCA0004	# lw          $t2, 0x4($fp)
	.word	0x00000000	# nop
	.word	0x152A0018	# bne         $t1, $t2, . + 4 + (0x18 << 2)
	.word	0x00000000	# nop
	.word	0x8FAB00AC	# lw          $t3, 0xAC($sp)
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x000B6880	# sll         $t5, $t3, 2
	.word	0x01AB6823	# subu        $t5, $t5, $t3
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x01AB6821	# addu        $t5, $t5, $t3
	.word	0x000D6900	# sll         $t5, $t5, 4
	.word	0x001560C0	# sll         $t4, $s5, 3
	.word	0x8CA57CCC	# lw          $a1, 0x7CCC($a1)
	.word	0x01956023	# subu        $t4, $t4, $s5
	.word	0x01AB6821	# addu        $t5, $t5, $t3
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x000C6100	# sll         $t4, $t4, 4
	.word	0x3C0F8011	# lui         $t7, 0x8011
	.word	0x25EF085C	# addiu       $t7, $t7, 0x85C
	.word	0x01AC7021	# addu        $t6, $t5, $t4
	.word	0x01CF2021	# addu        $a0, $t6, $t7
	.word	0x00A03021	# addu        $a2, $a1, $zero
	jal	spr_set_color
	.word	0x00A03821	# addu        $a3, $a1, $zero
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x00000000	# nop
	.word	0x3C188007	# lui         $t8, 0x8007
	.word	0x8F187CE8	# lw          $t8, 0x7CE8($t8)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x0258082A	# slt         $at, $s2, $t8
	.word	0x1420FFDF	# bnez        $at, . + 4 + (-0x21 << 2)
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x3C068013	# lui         $a2, 0x8013
	.word	0x24C67B20	# addiu       $a2, $a2, 0x7B20
	.word	0x8FB900AC	# lw          $t9, 0xAC($sp)
	.word	0x27DE0688	# addiu       $fp, $fp, 0x688
	.word	0x27280001	# addiu       $t0, $t9, 0x1
	.word	0x29010060	# slti        $at, $t0, 0x60
	.word	0x1420FB8E	# bnez        $at, . + 4 + (-0x472 << 2)
	.word	0xAFA800AC	# sw          $t0, 0xAC($sp)
	.word	0xAFA000AC	# sw          $zero, 0xAC($sp)
	.word	0x3C1E8011	# lui         $fp, 0x8011
	.word	0x27DE0820	# addiu       $fp, $fp, 0x820
	.word	0x24100060	# addiu       $s0, $zero, 0x60
	.word	0x241103FE	# addiu       $s1, $zero, 0x3FE
	.word	0x8FC90004	# lw          $t1, 0x4($fp)
	.word	0x00000000	# nop
	.word	0x1120001E	# beqz        $t1, . + 4 + (0x1E << 2)
	.word	0x8FA800AC	# lw          $t0, 0xAC($sp)
	.word	0x001550C0	# sll         $t2, $s5, 3
	.word	0x01555023	# subu        $t2, $t2, $s5
	.word	0x000A5100	# sll         $t2, $t2, 4
	.word	0x03CA5821	# addu        $t3, $fp, $t2
	.word	0x8D6D00A8	# lw          $t5, 0xA8($t3)
	.word	0x00000000	# nop
	.word	0x122D0016	# beq         $s1, $t5, . + 4 + (0x16 << 2)
	.word	0x8FA800AC	# lw          $t0, 0xAC($sp)
	.word	0x8FAC00AC	# lw          $t4, 0xAC($sp)
	.word	0x001578C0	# sll         $t7, $s5, 3
	.word	0x000C7080	# sll         $t6, $t4, 2
	.word	0x01CC7023	# subu        $t6, $t6, $t4
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01CC7021	# addu        $t6, $t6, $t4
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x01F57823	# subu        $t7, $t7, $s5
	.word	0x01CC7021	# addu        $t6, $t6, $t4
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x3C198011	# lui         $t9, 0x8011
	.word	0x2739085C	# addiu       $t9, $t9, 0x85C
	.word	0x01CFC021	# addu        $t8, $t6, $t7
	.word	0x8FA400B0	# lw          $a0, 0xB0($sp)
	jal	spr_add_to_ot_by_depth
	.word	0x03192821	# addu        $a1, $t8, $t9
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x8EB597BC	# lw          $s5, -0x6844($s5)
	.word	0x00000000	# nop
	.word	0x8FA800AC	# lw          $t0, 0xAC($sp)
	.word	0x27DE0688	# addiu       $fp, $fp, 0x688
	.word	0x25090001	# addiu       $t1, $t0, 0x1
	.word	0x1530FFDC	# bne         $t1, $s0, . + 4 + (-0x24 << 2)
	.word	0xAFA900AC	# sw          $t1, 0xAC($sp)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4A9788	# lw          $t2, -0x6878($t2)
	.word	0x00000000	# nop
	.word	0x11400005	# beqz        $t2, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x24051000	# addiu       $a1, $zero, 0x1000
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0xAC257CD8	# sw          $a1, 0x7CD8($at)
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x8CA57CDC	# lw          $a1, 0x7CDC($a1)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC257CD8	# sw          $a1, 0x7CD8($at)
	.word	0x3C028007	# lui         $v0, 0x8007
	.word	0x3C038007	# lui         $v1, 0x8007
	.word	0x8C637CC8	# lw          $v1, 0x7CC8($v1)
	.word	0x8C427CD4	# lw          $v0, 0x7CD4($v0)
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x8CA57CCC	# lw          $a1, 0x7CCC($a1)
	.word	0x00621821	# addu        $v1, $v1, $v0
	.word	0x0065082A	# slt         $at, $v1, $a1
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0xAC237CC8	# sw          $v1, 0x7CC8($at)
	.word	0x3C0B8007	# lui         $t3, 0x8007
	.word	0x8D6B7CD0	# lw          $t3, 0x7CD0($t3)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC237CC8	# sw          $v1, 0x7CC8($at)
	.word	0x0163082A	# slt         $at, $t3, $v1
	.word	0x14200005	# bnez        $at, . + 4 + (0x5 << 2)
	.word	0x8FBF004C	# lw          $ra, 0x4C($sp)
	.word	0x00021023	# negu        $v0, $v0
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC227CD4	# sw          $v0, 0x7CD4($at)
	.word	0x8FBF004C	# lw          $ra, 0x4C($sp)
	.word	0x8FB00028	# lw          $s0, 0x28($sp)
	.word	0x8FB1002C	# lw          $s1, 0x2C($sp)
	.word	0x8FB20030	# lw          $s2, 0x30($sp)
	.word	0x8FB30034	# lw          $s3, 0x34($sp)
	.word	0x8FB40038	# lw          $s4, 0x38($sp)
	.word	0x8FB5003C	# lw          $s5, 0x3C($sp)
	.word	0x8FB60040	# lw          $s6, 0x40($sp)
	.word	0x8FB70044	# lw          $s7, 0x44($sp)
	.word	0x8FBE0048	# lw          $fp, 0x48($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD00B0	# addiu       $sp, $sp, 0xB0
	.end	obj_update_and_draw_all
	.set	reorder
