/*
 * notps_build_text_sprites: NON_MATCHING in src/shell/notps.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	notps_build_text_sprites 2
notps_build_text_sprites:
	.frame	$sp, 0, $31
	.word	0x27BDFFD0	# addiu       $sp, $sp, -0x30
	.word	0xAFB20028	# sw          $s2, 0x28($sp)
	.word	0xAFB00020	# sw          $s0, 0x20($sp)
	.word	0xAFB10024	# sw          $s1, 0x24($sp)
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	.word	0x3C118012	# lui         $s1, 0x8012
	.word	0x3C108012	# lui         $s0, 0x8012
	.word	0x3C128012	# lui         $s2, 0x8012
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAFA40030	# sw          $a0, 0x30($sp)
	.word	0xAC22CC2C	# sw          $v0, -0x33D4($at)
	.word	0x2652EEA0	# addiu       $s2, $s2, -0x1160
	.word	0x2610EDC0	# addiu       $s0, $s0, -0x1240
	.word	0x2631EE30	# addiu       $s1, $s1, -0x11D0
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC2C	# lw          $v0, -0x33D4($v0)
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x00027080	# sll         $t6, $v0, 2
	.word	0x01C27021	# addu        $t6, $t6, $v0
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01C27021	# addu        $t6, $t6, $v0
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x020E2021	# addu        $a0, $s0, $t6
	.word	0x24A575B0	# addiu       $a1, $a1, 0x75B0
	jal	spr_init_from_tim
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFCC2C	# lw          $t7, -0x33D4($t7)
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x000FC080	# sll         $t8, $t7, 2
	.word	0x030FC021	# addu        $t8, $t8, $t7
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x030FC021	# addu        $t8, $t8, $t7
	.word	0x0018C180	# sll         $t8, $t8, 6
	.word	0x02382021	# addu        $a0, $s1, $t8
	.word	0x24A58590	# addiu       $a1, $a1, -0x7A70
	jal	spr_init_from_tim
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39CC2C	# lw          $t9, -0x33D4($t9)
	.word	0x24050080	# addiu       $a1, $zero, 0x80
	.word	0x00194080	# sll         $t0, $t9, 2
	.word	0x01194021	# addu        $t0, $t0, $t9
	.word	0x00084080	# sll         $t0, $t0, 2
	.word	0x01194021	# addu        $t0, $t0, $t9
	.word	0x00084180	# sll         $t0, $t0, 6
	.word	0x02082021	# addu        $a0, $s0, $t0
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	jal	spr_set_color
	.word	0x24070080	# addiu       $a3, $zero, 0x80
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29CC2C	# lw          $t1, -0x33D4($t1)
	.word	0x24050080	# addiu       $a1, $zero, 0x80
	.word	0x00095080	# sll         $t2, $t1, 2
	.word	0x01495021	# addu        $t2, $t2, $t1
	.word	0x000A5080	# sll         $t2, $t2, 2
	.word	0x01495021	# addu        $t2, $t2, $t1
	.word	0x000A5180	# sll         $t2, $t2, 6
	.word	0x022A2021	# addu        $a0, $s1, $t2
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	jal	spr_set_color
	.word	0x24070080	# addiu       $a3, $zero, 0x80
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x240D0122	# addiu       $t5, $zero, 0x122
	.word	0x01A2001A	# div         $zero, $t5, $v0
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BCC2C	# lw          $t3, -0x33D4($t3)
	.word	0x24050148	# addiu       $a1, $zero, 0x148
	.word	0x000B6080	# sll         $t4, $t3, 2
	.word	0x018B6021	# addu        $t4, $t4, $t3
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x018B6021	# addu        $t4, $t4, $t3
	.word	0x000C6180	# sll         $t4, $t4, 6
	.word	0x020C2021	# addu        $a0, $s0, $t4
	.word	0x14400002	# bnez        $v0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x15A10002	# bne         $t5, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x00003012	# mflo        $a2
	jal	spr_set_position
	.word	0x00000000	# nop
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x24180026	# addiu       $t8, $zero, 0x26
	.word	0x0302001A	# div         $zero, $t8, $v0
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCECC2C	# lw          $t6, -0x33D4($t6)
	.word	0x240500C8	# addiu       $a1, $zero, 0xC8
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x01EE7821	# addu        $t7, $t7, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01EE7821	# addu        $t7, $t7, $t6
	.word	0x000F7980	# sll         $t7, $t7, 6
	.word	0x020F2021	# addu        $a0, $s0, $t7
	.word	0x14400002	# bnez        $v0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x17010002	# bne         $t8, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x00003012	# mflo        $a2
	jal	spr_set_size
	.word	0x00000000	# nop
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x24090193	# addiu       $t1, $zero, 0x193
	.word	0x0122001A	# div         $zero, $t1, $v0
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39CC2C	# lw          $t9, -0x33D4($t9)
	.word	0x24050168	# addiu       $a1, $zero, 0x168
	.word	0x00194080	# sll         $t0, $t9, 2
	.word	0x01194021	# addu        $t0, $t0, $t9
	.word	0x00084080	# sll         $t0, $t0, 2
	.word	0x01194021	# addu        $t0, $t0, $t9
	.word	0x00084180	# sll         $t0, $t0, 6
	.word	0x02282021	# addu        $a0, $s1, $t0
	.word	0x14400002	# bnez        $v0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x15210002	# bne         $t1, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x00003012	# mflo        $a2
	jal	spr_set_position
	.word	0x00000000	# nop
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x240C0008	# addiu       $t4, $zero, 0x8
	.word	0x0182001A	# div         $zero, $t4, $v0
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4ACC2C	# lw          $t2, -0x33D4($t2)
	.word	0x24050014	# addiu       $a1, $zero, 0x14
	.word	0x000A5880	# sll         $t3, $t2, 2
	.word	0x016A5821	# addu        $t3, $t3, $t2
	.word	0x000B5880	# sll         $t3, $t3, 2
	.word	0x016A5821	# addu        $t3, $t3, $t2
	.word	0x000B5980	# sll         $t3, $t3, 6
	.word	0x022B2021	# addu        $a0, $s1, $t3
	.word	0x14400002	# bnez        $v0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x15810002	# bne         $t4, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x00003012	# mflo        $a2
	jal	spr_set_size
	.word	0x00000000	# nop
	.word	0x8FAD0030	# lw          $t5, 0x30($sp)
	.word	0x00000000	# nop
	.word	0x11A0005E	# beqz        $t5, . + 4 + (0x5E << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCECC2C	# lw          $t6, -0x33D4($t6)
	.word	0x3C188012	# lui         $t8, 0x8012
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x01EE7821	# addu        $t7, $t7, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01EE7821	# addu        $t7, $t7, $t6
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x000F7980	# sll         $t7, $t7, 6
	.word	0x2718F060	# addiu       $t8, $t8, -0xFA0
	.word	0x3C058012	# lui         $a1, 0x8012
	.word	0x24190010	# addiu       $t9, $zero, 0x10
	.word	0xA020AFB8	# sb          $zero, -0x5048($at)
	.word	0xAFB90010	# sw          $t9, 0x10($sp)
	.word	0x24A5AFA8	# addiu       $a1, $a1, -0x5058
	.word	0x01F82021	# addu        $a0, $t7, $t8
	.word	0x240601D6	# addiu       $a2, $zero, 0x1D6
	jal	notps_draw_text
	.word	0x24070168	# addiu       $a3, $zero, 0x168
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08CC2C	# lw          $t0, -0x33D4($t0)
	.word	0x3C0A8012	# lui         $t2, 0x8012
	.word	0x00084880	# sll         $t1, $t0, 2
	.word	0x01284821	# addu        $t1, $t1, $t0
	.word	0x00094880	# sll         $t1, $t1, 2
	.word	0x01284821	# addu        $t1, $t1, $t0
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x00094980	# sll         $t1, $t1, 6
	.word	0x254AEFF0	# addiu       $t2, $t2, -0x1010
	.word	0x3C058012	# lui         $a1, 0x8012
	.word	0x240B0010	# addiu       $t3, $zero, 0x10
	.word	0xA020AFA8	# sb          $zero, -0x5058($at)
	.word	0xAFAB0010	# sw          $t3, 0x10($sp)
	.word	0x24A5AF98	# addiu       $a1, $a1, -0x5068
	.word	0x012A2021	# addu        $a0, $t1, $t2
	.word	0x24060118	# addiu       $a2, $zero, 0x118
	jal	notps_draw_text
	.word	0x24070168	# addiu       $a3, $zero, 0x168
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CCC2C	# lw          $t4, -0x33D4($t4)
	.word	0x3C0E8012	# lui         $t6, 0x8012
	.word	0x000C6880	# sll         $t5, $t4, 2
	.word	0x01AC6821	# addu        $t5, $t5, $t4
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x01AC6821	# addu        $t5, $t5, $t4
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x000D6980	# sll         $t5, $t5, 6
	.word	0x25CEEF80	# addiu       $t6, $t6, -0x1080
	.word	0x3C058012	# lui         $a1, 0x8012
	.word	0x240F0010	# addiu       $t7, $zero, 0x10
	.word	0xA020AF98	# sb          $zero, -0x5068($at)
	.word	0xAFAF0010	# sw          $t7, 0x10($sp)
	.word	0x24A5AF88	# addiu       $a1, $a1, -0x5078
	.word	0x01AE2021	# addu        $a0, $t5, $t6
	.word	0x240601CD	# addiu       $a2, $zero, 0x1CD
	jal	notps_draw_text
	.word	0x24070154	# addiu       $a3, $zero, 0x154
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CC2C	# lw          $t8, -0x33D4($t8)
	.word	0x3C088012	# lui         $t0, 0x8012
	.word	0x0018C880	# sll         $t9, $t8, 2
	.word	0x0338C821	# addu        $t9, $t9, $t8
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x0338C821	# addu        $t9, $t9, $t8
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x0019C980	# sll         $t9, $t9, 6
	.word	0x2508EF10	# addiu       $t0, $t0, -0x10F0
	.word	0x3C058012	# lui         $a1, 0x8012
	.word	0x24090010	# addiu       $t1, $zero, 0x10
	.word	0xA020AF88	# sb          $zero, -0x5078($at)
	.word	0xAFA90010	# sw          $t1, 0x10($sp)
	.word	0x24A5AF78	# addiu       $a1, $a1, -0x5088
	.word	0x03282021	# addu        $a0, $t9, $t0
	.word	0x2406015D	# addiu       $a2, $zero, 0x15D
	jal	notps_draw_text
	.word	0x24070154	# addiu       $a3, $zero, 0x154
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC2C	# lw          $v0, -0x33D4($v0)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x00025080	# sll         $t2, $v0, 2
	.word	0x01425021	# addu        $t2, $t2, $v0
	.word	0x000A5080	# sll         $t2, $t2, 2
	.word	0x01425021	# addu        $t2, $t2, $v0
	.word	0x000A5180	# sll         $t2, $t2, 6
	.word	0x240B0004	# addiu       $t3, $zero, 0x4
	.word	0xAFAB0010	# sw          $t3, 0x10($sp)
	.word	0x024A2021	# addu        $a0, $s2, $t2
	.word	0x24A5CCE0	# addiu       $a1, $a1, -0x3320
	.word	0x24060140	# addiu       $a2, $zero, 0x140
	jal	notps_draw_text
	.word	0x24070190	# addiu       $a3, $zero, 0x190
	.word	0x10000010	# b           . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC2C	# lw          $v0, -0x33D4($v0)
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x00026080	# sll         $t4, $v0, 2
	.word	0x01826021	# addu        $t4, $t4, $v0
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x01826021	# addu        $t4, $t4, $v0
	.word	0x000C6180	# sll         $t4, $t4, 6
	.word	0x240D0004	# addiu       $t5, $zero, 0x4
	.word	0xAFAD0010	# sw          $t5, 0x10($sp)
	.word	0x024C2021	# addu        $a0, $s2, $t4
	.word	0x24A58620	# addiu       $a1, $a1, -0x79E0
	.word	0x24060140	# addiu       $a2, $zero, 0x140
	jal	notps_draw_text
	.word	0x24070190	# addiu       $a3, $zero, 0x190
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC2C	# lw          $v0, -0x33D4($v0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0xAC22CC2C	# sw          $v0, -0x33D4($at)
	.word	0x28410002	# slti        $at, $v0, 0x2
	.word	0x1420FEF9	# bnez        $at, . + 4 + (-0x107 << 2)
	.word	0x00000000	# nop
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8FB00020	# lw          $s0, 0x20($sp)
	.word	0x8FB10024	# lw          $s1, 0x24($sp)
	.word	0x8FB20028	# lw          $s2, 0x28($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0030	# addiu       $sp, $sp, 0x30
	.end	notps_build_text_sprites
	.set	reorder
