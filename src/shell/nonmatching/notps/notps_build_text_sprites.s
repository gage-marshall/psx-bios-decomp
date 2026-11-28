/*
 * notps_build_text_sprites: NON_MATCHING in src/shell/notps.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	notps_build_text_sprites 2
notps_build_text_sprites:
	.frame	$sp, 0, $31
	.word	0x27BDFEE8	# addiu       $sp, $sp, -0x118
	.word	0xAFB70048	# sw          $s7, 0x48($sp)
	.word	0xAFB60044	# sw          $s6, 0x44($sp)
	.word	0xAFB50040	# sw          $s5, 0x40($sp)
	.word	0xAFB30038	# sw          $s3, 0x38($sp)
	.word	0xAFB4003C	# sw          $s4, 0x3C($sp)
	.word	0xAFBF004C	# sw          $ra, 0x4C($sp)
	.word	0xAFB20034	# sw          $s2, 0x34($sp)
	.word	0xAFB10030	# sw          $s1, 0x30($sp)
	.word	0x3C13800F	# lui         $s3, 0x800F
	.word	0x3C158014	# lui         $s5, 0x8014
	.word	0x3C168014	# lui         $s6, 0x8014
	.word	0x3C178014	# lui         $s7, 0x8014
	.word	0xAFB0002C	# sw          $s0, 0x2C($sp)
	.word	0xAFA40118	# sw          $a0, 0x118($sp)
	.word	0x26F782E8	# addiu       $s7, $s7, -0x7D18
	.word	0x26D68278	# addiu       $s6, $s6, -0x7D88
	.word	0x26B58208	# addiu       $s5, $s5, -0x7DF8
	.word	0x2673D0E8	# addiu       $s3, $s3, -0x2F18
	.word	0x0000A021	# addu        $s4, $zero, $zero
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE9E2C	# lw          $t6, -0x61D4($t6)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x11C00004	# beqz        $t6, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x24636FA0	# addiu       $v1, $v1, 0x6FA0
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x24637F80	# addiu       $v1, $v1, 0x7F80
	.word	0x02A02021	# addu        $a0, $s5, $zero
	.word	0x00602821	# addu        $a1, $v1, $zero
	jal	spr_init_from_tim
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A58F60	# addiu       $a1, $a1, -0x70A0
	.word	0x02C02021	# addu        $a0, $s6, $zero
	jal	spr_init_from_tim
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x02A02021	# addu        $a0, $s5, $zero
	.word	0x24050080	# addiu       $a1, $zero, 0x80
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	jal	spr_set_color
	.word	0x24070080	# addiu       $a3, $zero, 0x80
	.word	0x02C02021	# addu        $a0, $s6, $zero
	.word	0x24050080	# addiu       $a1, $zero, 0x80
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	jal	spr_set_color
	.word	0x24070080	# addiu       $a3, $zero, 0x80
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x240F0122	# addiu       $t7, $zero, 0x122
	.word	0x01E3001A	# div         $zero, $t7, $v1
	.word	0x02A02021	# addu        $a0, $s5, $zero
	.word	0x24050148	# addiu       $a1, $zero, 0x148
	.word	0x14600002	# bnez        $v1, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14610004	# bne         $v1, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x15E10002	# bne         $t7, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x00003012	# mflo        $a2
	jal	spr_set_position
	.word	0x00000000	# nop
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x24180026	# addiu       $t8, $zero, 0x26
	.word	0x0303001A	# div         $zero, $t8, $v1
	.word	0x02A02021	# addu        $a0, $s5, $zero
	.word	0x240500C8	# addiu       $a1, $zero, 0xC8
	.word	0x14600002	# bnez        $v1, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14610004	# bne         $v1, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x17010002	# bne         $t8, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x00003012	# mflo        $a2
	jal	spr_set_size
	.word	0x00000000	# nop
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x24190193	# addiu       $t9, $zero, 0x193
	.word	0x0323001A	# div         $zero, $t9, $v1
	.word	0x02C02021	# addu        $a0, $s6, $zero
	.word	0x2405016C	# addiu       $a1, $zero, 0x16C
	.word	0x14600002	# bnez        $v1, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14610004	# bne         $v1, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x17210002	# bne         $t9, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x00003012	# mflo        $a2
	jal	spr_set_position
	.word	0x00000000	# nop
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x24080008	# addiu       $t0, $zero, 0x8
	.word	0x0103001A	# div         $zero, $t0, $v1
	.word	0x02C02021	# addu        $a0, $s6, $zero
	.word	0x24050014	# addiu       $a1, $zero, 0x14
	.word	0x14600002	# bnez        $v1, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14610004	# bne         $v1, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x15010002	# bne         $t0, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x00003012	# mflo        $a2
	jal	spr_set_size
	.word	0x00000000	# nop
	jal	func_8005A960
	.word	0x02602021	# addu        $a0, $s3, $zero
	.word	0x1840000F	# blez        $v0, . + 4 + (0xF << 2)
	.word	0x03B25821	# addu        $t3, $sp, $s2
	.word	0x27A90118	# addiu       $t1, $sp, 0x118
	.word	0x02498021	# addu        $s0, $s2, $t1
	.word	0x02728821	# addu        $s1, $s3, $s2
	.word	0x822A0000	# lb          $t2, 0x0($s1)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x02602021	# addu        $a0, $s3, $zero
	jal	func_8005A960
	.word	0xA20AFF6B	# sb          $t2, -0x95($s0)
	.word	0x0242082A	# slt         $at, $s2, $v0
	.word	0x1420FFF7	# bnez        $at, . + 4 + (-0x9 << 2)
	.word	0x00000000	# nop
	.word	0x03B25821	# addu        $t3, $sp, $s2
	.word	0xA1600084	# sb          $zero, 0x84($t3)
	.word	0x8FAC0118	# lw          $t4, 0x118($sp)
	.word	0x00000000	# nop
	.word	0x1180007D	# beqz        $t4, . + 4 + (0x7D << 2)
	.word	0x00000000	# nop
	.word	0x00146880	# sll         $t5, $s4, 2
	.word	0x01B46821	# addu        $t5, $t5, $s4
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x01B46821	# addu        $t5, $t5, $s4
	.word	0x3C0E8014	# lui         $t6, 0x8014
	.word	0x25CE8518	# addiu       $t6, $t6, -0x7AE8
	.word	0x000D6980	# sll         $t5, $t5, 6
	.word	0x01AE8021	# addu        $s0, $t5, $t6
	.word	0x00147880	# sll         $t7, $s4, 2
	.word	0x01F47821	# addu        $t7, $t7, $s4
	.word	0x00146880	# sll         $t5, $s4, 2
	.word	0x0014C880	# sll         $t9, $s4, 2
	.word	0x00145080	# sll         $t2, $s4, 2
	.word	0x01545021	# addu        $t2, $t2, $s4
	.word	0x0334C821	# addu        $t9, $t9, $s4
	.word	0x01B46821	# addu        $t5, $t5, $s4
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01F47821	# addu        $t7, $t7, $s4
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x000A5080	# sll         $t2, $t2, 2
	.word	0x3C188014	# lui         $t8, 0x8014
	.word	0x271884A8	# addiu       $t8, $t8, -0x7B58
	.word	0x01545021	# addu        $t2, $t2, $s4
	.word	0x0334C821	# addu        $t9, $t9, $s4
	.word	0x01B46821	# addu        $t5, $t5, $s4
	.word	0x000F7980	# sll         $t7, $t7, 6
	.word	0x3C0E8014	# lui         $t6, 0x8014
	.word	0x3C088014	# lui         $t0, 0x8014
	.word	0x3C0B8014	# lui         $t3, 0x8014
	.word	0x256B83C8	# addiu       $t3, $t3, -0x7C38
	.word	0x25088438	# addiu       $t0, $t0, -0x7BC8
	.word	0x25CE8358	# addiu       $t6, $t6, -0x7CA8
	.word	0x01F89021	# addu        $s2, $t7, $t8
	.word	0x000D6980	# sll         $t5, $t5, 6
	.word	0x0019C980	# sll         $t9, $t9, 6
	.word	0x000A5180	# sll         $t2, $t2, 6
	.word	0x014B6021	# addu        $t4, $t2, $t3
	.word	0x03284821	# addu        $t1, $t9, $t0
	.word	0x01AE7821	# addu        $t7, $t5, $t6
	.word	0xAFAF0058	# sw          $t7, 0x58($sp)
	.word	0xAFA90060	# sw          $t1, 0x60($sp)
	.word	0x24110016	# addiu       $s1, $zero, 0x16
	.word	0xAFAC005C	# sw          $t4, 0x5C($sp)
	jal	func_8005A960
	.word	0x27A400C4	# addiu       $a0, $sp, 0xC4
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x1441000B	# bne         $v0, $at, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x24180010	# addiu       $t8, $zero, 0x10
	.word	0x2411FFFC	# addiu       $s1, $zero, -0x4
	.word	0xAFB80010	# sw          $t8, 0x10($sp)
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x27A500C4	# addiu       $a1, $sp, 0xC4
	.word	0x24060214	# addiu       $a2, $zero, 0x214
	jal	notps_draw_text
	.word	0x24070168	# addiu       $a3, $zero, 0x168
	.word	0x10000019	# b           . + 4 + (0x19 << 2)
	.word	0x24090010	# addiu       $t1, $zero, 0x10
	jal	func_8005A960
	.word	0x27A400C4	# addiu       $a0, $sp, 0xC4
	.word	0x24010006	# addiu       $at, $zero, 0x6
	.word	0x1441000B	# bne         $v0, $at, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x24190010	# addiu       $t9, $zero, 0x10
	.word	0x2411FFF2	# addiu       $s1, $zero, -0xE
	.word	0xAFB90010	# sw          $t9, 0x10($sp)
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x27A500C4	# addiu       $a1, $sp, 0xC4
	.word	0x24060212	# addiu       $a2, $zero, 0x212
	jal	notps_draw_text
	.word	0x24070168	# addiu       $a3, $zero, 0x168
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0x24090010	# addiu       $t1, $zero, 0x10
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24080010	# addiu       $t0, $zero, 0x10
	.word	0xAFA80010	# sw          $t0, 0x10($sp)
	.word	0x24A58FF0	# addiu       $a1, $a1, -0x7010
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x24060240	# addiu       $a2, $zero, 0x240
	jal	notps_draw_text
	.word	0x24070168	# addiu       $a3, $zero, 0x168
	.word	0x24090010	# addiu       $t1, $zero, 0x10
	.word	0xA3A000C4	# sb          $zero, 0xC4($sp)
	.word	0xAFA90010	# sw          $t1, 0x10($sp)
	.word	0x02402021	# addu        $a0, $s2, $zero
	.word	0x27A500B4	# addiu       $a1, $sp, 0xB4
	.word	0x262601C0	# addiu       $a2, $s1, 0x1C0
	jal	notps_draw_text
	.word	0x24070168	# addiu       $a3, $zero, 0x168
	.word	0x8FA40060	# lw          $a0, 0x60($sp)
	.word	0x240A0010	# addiu       $t2, $zero, 0x10
	.word	0xA3A000B4	# sb          $zero, 0xB4($sp)
	.word	0xAFAA0010	# sw          $t2, 0x10($sp)
	.word	0x27A500A4	# addiu       $a1, $sp, 0xA4
	.word	0x26260104	# addiu       $a2, $s1, 0x104
	jal	notps_draw_text
	.word	0x24070168	# addiu       $a3, $zero, 0x168
	.word	0x8FA4005C	# lw          $a0, 0x5C($sp)
	.word	0x240B0010	# addiu       $t3, $zero, 0x10
	.word	0xA3A000A4	# sb          $zero, 0xA4($sp)
	.word	0xAFAB0010	# sw          $t3, 0x10($sp)
	.word	0x27A50094	# addiu       $a1, $sp, 0x94
	.word	0x240601CD	# addiu       $a2, $zero, 0x1CD
	jal	notps_draw_text
	.word	0x24070154	# addiu       $a3, $zero, 0x154
	.word	0x8FA40058	# lw          $a0, 0x58($sp)
	.word	0x240C0010	# addiu       $t4, $zero, 0x10
	.word	0xA3A00094	# sb          $zero, 0x94($sp)
	.word	0xAFAC0010	# sw          $t4, 0x10($sp)
	.word	0x27A50084	# addiu       $a1, $sp, 0x84
	.word	0x2406015D	# addiu       $a2, $zero, 0x15D
	jal	notps_draw_text
	.word	0x24070154	# addiu       $a3, $zero, 0x154
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x240D0004	# addiu       $t5, $zero, 0x4
	.word	0xAFAD0010	# sw          $t5, 0x10($sp)
	.word	0x24A59F1C	# addiu       $a1, $a1, -0x60E4
	.word	0x02E02021	# addu        $a0, $s7, $zero
	.word	0x24060140	# addiu       $a2, $zero, 0x140
	jal	notps_draw_text
	.word	0x24070190	# addiu       $a3, $zero, 0x190
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0x26940001	# addiu       $s4, $s4, 0x1
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x240E0004	# addiu       $t6, $zero, 0x4
	.word	0xAFAE0010	# sw          $t6, 0x10($sp)
	.word	0x24A58FF4	# addiu       $a1, $a1, -0x700C
	.word	0x02E02021	# addu        $a0, $s7, $zero
	.word	0x24060140	# addiu       $a2, $zero, 0x140
	jal	notps_draw_text
	.word	0x24070190	# addiu       $a3, $zero, 0x190
	.word	0x26940001	# addiu       $s4, $s4, 0x1
	.word	0x2A810002	# slti        $at, $s4, 0x2
	.word	0x26B50540	# addiu       $s5, $s5, 0x540
	.word	0x26D60540	# addiu       $s6, $s6, 0x540
	.word	0x1420FEFF	# bnez        $at, . + 4 + (-0x101 << 2)
	.word	0x26F70540	# addiu       $s7, $s7, 0x540
	.word	0x8FBF004C	# lw          $ra, 0x4C($sp)
	.word	0x8FB0002C	# lw          $s0, 0x2C($sp)
	.word	0x8FB10030	# lw          $s1, 0x30($sp)
	.word	0x8FB20034	# lw          $s2, 0x34($sp)
	.word	0x8FB30038	# lw          $s3, 0x38($sp)
	.word	0x8FB4003C	# lw          $s4, 0x3C($sp)
	.word	0x8FB50040	# lw          $s5, 0x40($sp)
	.word	0x8FB60044	# lw          $s6, 0x44($sp)
	.word	0x8FB70048	# lw          $s7, 0x48($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0118	# addiu       $sp, $sp, 0x118
	.end	notps_build_text_sprites
	.set	reorder
