/*
 * mc_select_entry: NON_MATCHING in src/shell/memcard.c; its words as the ROM has them (eu30).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	mc_select_entry 2
mc_select_entry:
	.frame	$sp, 0, $31
	.word	0x27BDFF28	# addiu       $sp, $sp, -0xD8
	.word	0xAFBF0044	# sw          $ra, 0x44($sp)
	.word	0xAFB70040	# sw          $s7, 0x40($sp)
	.word	0xAFB6003C	# sw          $s6, 0x3C($sp)
	.word	0xAFB40038	# sw          $s4, 0x38($sp)
	.word	0xAFB20034	# sw          $s2, 0x34($sp)
	.word	0xAFB10030	# sw          $s1, 0x30($sp)
	.word	0x1480000D	# bnez        $a0, . + 4 + (0xD << 2)
	.word	0xAFB0002C	# sw          $s0, 0x2C($sp)
	.word	0x3C18800B	# lui         $t8, 0x800B
	.word	0xAFA000C8	# sw          $zero, 0xC8($sp)
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x240F0001	# addiu       $t7, $zero, 0x1
	.word	0x271891A0	# addiu       $t8, $t8, -0x6E60
	.word	0xAFAE00D0	# sw          $t6, 0xD0($sp)
	.word	0xAFAF00C4	# sw          $t7, 0xC4($sp)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x0300B021	# addu        $s6, $t8, $zero
	.word	0x10000036	# b           . + 4 + (0x36 << 2)
	.word	0xAFB80074	# sw          $t8, 0x74($sp)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x1481000E	# bne         $a0, $at, . + 4 + (0xE << 2)
	.word	0x2881003C	# slti        $at, $a0, 0x3C
	.word	0x3C0F800B	# lui         $t7, 0x800B
	.word	0xAFA000D0	# sw          $zero, 0xD0($sp)
	.word	0x24190002	# addiu       $t9, $zero, 0x2
	.word	0x240E0003	# addiu       $t6, $zero, 0x3
	.word	0x25EF9760	# addiu       $t7, $t7, -0x68A0
	.word	0xAFB900C8	# sw          $t9, 0xC8($sp)
	.word	0xAFAE00C4	# sw          $t6, 0xC4($sp)
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x01E0B021	# addu        $s6, $t7, $zero
	.word	0x10000027	# b           . + 4 + (0x27 << 2)
	.word	0xAFAF0074	# sw          $t7, 0x74($sp)
	.word	0x2881003C	# slti        $at, $a0, 0x3C
	.word	0x10200007	# beqz        $at, . + 4 + (0x7 << 2)
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x24180001	# addiu       $t8, $zero, 0x1
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0xAFB800D0	# sw          $t8, 0xD0($sp)
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0x2485FFE3	# addiu       $a1, $a0, -0x1D
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0xAFA000D0	# sw          $zero, 0xD0($sp)
	.word	0x2485FFC5	# addiu       $a1, $a0, -0x3B
	.word	0x0003C880	# sll         $t9, $v1, 2
	.word	0x0323C823	# subu        $t9, $t9, $v1
	.word	0x00057880	# sll         $t7, $a1, 2
	.word	0x01E57823	# subu        $t7, $t7, $a1
	.word	0x0019C8C0	# sll         $t9, $t9, 3
	.word	0x0323C823	# subu        $t9, $t9, $v1
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x3C0E800B	# lui         $t6, 0x800B
	.word	0x25CE91A0	# addiu       $t6, $t6, -0x6E60
	.word	0x01E57823	# subu        $t7, $t7, $a1
	.word	0x0019C980	# sll         $t9, $t9, 6
	.word	0x032EB021	# addu        $s6, $t9, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x02CF3821	# addu        $a3, $s6, $t7
	.word	0x8CE20010	# lw          $v0, 0x10($a3)
	.word	0x00000000	# nop
	.word	0x00023203	# sra         $a2, $v0, 8
	.word	0x30C600FF	# andi        $a2, $a2, 0xFF
	.word	0x14C00005	# bnez        $a2, . + 4 + (0x5 << 2)
	.word	0x304400FF	# andi        $a0, $v0, 0xFF
	.word	0x14800003	# bnez        $a0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x00003021	# addu        $a2, $zero, $zero
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0xAFA400C4	# sw          $a0, 0xC4($sp)
	.word	0xAFA600C8	# sw          $a2, 0xC8($sp)
	.word	0xAFA70074	# sw          $a3, 0x74($sp)
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F1883CC	# lw          $t8, -0x7C34($t8)
	.word	0x00000000	# nop
	.word	0x17000006	# bnez        $t8, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C178008	# lui         $s7, 0x8008
	.word	0x3C148008	# lui         $s4, 0x8008
	.word	0x26948048	# addiu       $s4, $s4, -0x7FB8
	.word	0x10000172	# b           . + 4 + (0x172 << 2)
	.word	0x26F78218	# addiu       $s7, $s7, -0x7DE8
	.word	0xAFB5004C	# sw          $s5, 0x4C($sp)
	.word	0xAFBE0048	# sw          $fp, 0x48($sp)
	.word	0x3C198016	# lui         $t9, 0x8016
	.word	0xAFB30050	# sw          $s3, 0x50($sp)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3739E040	# ori         $t9, $t9, 0xE040
	.word	0x3C1E8016	# lui         $fp, 0x8016
	.word	0x3C158008	# lui         $s5, 0x8008
	.word	0x3C148008	# lui         $s4, 0x8008
	.word	0x3C178008	# lui         $s7, 0x8008
	.word	0xAC2083CC	# sw          $zero, -0x7C34($at)
	.word	0x26F78218	# addiu       $s7, $s7, -0x7DE8
	.word	0x26948048	# addiu       $s4, $s4, -0x7FB8
	.word	0x26B580B8	# addiu       $s5, $s5, -0x7F48
	.word	0x37DE6000	# ori         $fp, $fp, 0x6000
	.word	0xAFB90068	# sw          $t9, 0x68($sp)
	.word	0x00009821	# addu        $s3, $zero, $zero
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x24120010	# addiu       $s2, $zero, 0x10
	.word	0x3C0E8007	# lui         $t6, 0x8007
	.word	0x8DCE79B4	# lw          $t6, 0x79B4($t6)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01EE7821	# addu        $t7, $t7, $t6
	.word	0x8F39DA78	# lw          $t9, -0x2588($t9)
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01EE7821	# addu        $t7, $t7, $t6
	.word	0x001970C0	# sll         $t6, $t9, 3
	.word	0x01D97023	# subu        $t6, $t6, $t9
	.word	0x0011C8C0	# sll         $t9, $s1, 3
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x02EFC021	# addu        $t8, $s7, $t7
	.word	0x0331C823	# subu        $t9, $t9, $s1
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x030E7821	# addu        $t7, $t8, $t6
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x01F98021	# addu        $s0, $t7, $t9
	.word	0x86180052	# lh          $t8, 0x52($s0)
	.word	0x27A400A8	# addiu       $a0, $sp, 0xA8
	.word	0xA7B800A8	# sh          $t8, 0xA8($sp)
	.word	0x860E0054	# lh          $t6, 0x54($s0)
	.word	0x00000000	# nop
	.word	0xA7AE00AA	# sh          $t6, 0xAA($sp)
	.word	0x860F0056	# lh          $t7, 0x56($s0)
	.word	0x00000000	# nop
	.word	0xA7AF00AC	# sh          $t7, 0xAC($sp)
	.word	0x86190058	# lh          $t9, 0x58($s0)
	jal	vram_free_pixel_rect
	.word	0xA7B900AE	# sh          $t9, 0xAE($sp)
	.word	0x3C188007	# lui         $t8, 0x8007
	.word	0x8F1879B4	# lw          $t8, 0x79B4($t8)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x00187080	# sll         $t6, $t8, 2
	.word	0x01D87023	# subu        $t6, $t6, $t8
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01D87023	# subu        $t6, $t6, $t8
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01D87023	# subu        $t6, $t6, $t8
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01D87021	# addu        $t6, $t6, $t8
	.word	0x8F39DA78	# lw          $t9, -0x2588($t9)
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01D87021	# addu        $t6, $t6, $t8
	.word	0x0019C0C0	# sll         $t8, $t9, 3
	.word	0x0319C023	# subu        $t8, $t8, $t9
	.word	0x0011C8C0	# sll         $t9, $s1, 3
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x02EE7821	# addu        $t7, $s7, $t6
	.word	0x0331C823	# subu        $t9, $t9, $s1
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x01F87021	# addu        $t6, $t7, $t8
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x01D98021	# addu        $s0, $t6, $t9
	.word	0x860F004A	# lh          $t7, 0x4A($s0)
	.word	0x27A400A8	# addiu       $a0, $sp, 0xA8
	.word	0xA7AF00A8	# sh          $t7, 0xA8($sp)
	.word	0x8618004C	# lh          $t8, 0x4C($s0)
	.word	0x00000000	# nop
	.word	0xA7B800AA	# sh          $t8, 0xAA($sp)
	.word	0x860E004E	# lh          $t6, 0x4E($s0)
	.word	0x00000000	# nop
	.word	0xA7AE00AC	# sh          $t6, 0xAC($sp)
	.word	0x86190050	# lh          $t9, 0x50($s0)
	jal	vram_free_clut_rect
	.word	0xA7B900AE	# sh          $t9, 0xAE($sp)
	.word	0x3C0F8007	# lui         $t7, 0x8007
	.word	0x8DEF79B4	# lw          $t7, 0x79B4($t7)
	.word	0x0013C8C0	# sll         $t9, $s3, 3
	.word	0x000FC0C0	# sll         $t8, $t7, 3
	.word	0x030FC023	# subu        $t8, $t8, $t7
	.word	0x0018C180	# sll         $t8, $t8, 6
	.word	0x0333C823	# subu        $t9, $t9, $s3
	.word	0x0019C940	# sll         $t9, $t9, 5
	.word	0x02987021	# addu        $t6, $s4, $t8
	.word	0x01D92021	# addu        $a0, $t6, $t9
	.word	0x03C02821	# addu        $a1, $fp, $zero
	jal	spr_init_from_tim
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x3C0F8007	# lui         $t7, 0x8007
	.word	0x8DEF79B4	# lw          $t7, 0x79B4($t7)
	.word	0x0013C8C0	# sll         $t9, $s3, 3
	.word	0x000FC0C0	# sll         $t8, $t7, 3
	.word	0x030FC023	# subu        $t8, $t8, $t7
	.word	0x0018C180	# sll         $t8, $t8, 6
	.word	0x0333C823	# subu        $t9, $t9, $s3
	.word	0x0019C940	# sll         $t9, $t9, 5
	.word	0x02987021	# addu        $t6, $s4, $t8
	.word	0x01D92021	# addu        $a0, $t6, $t9
	.word	0x240500C2	# addiu       $a1, $zero, 0xC2
	jal	spr_set_position
	.word	0x24060196	# addiu       $a2, $zero, 0x196
	.word	0x3C0F8007	# lui         $t7, 0x8007
	.word	0x8DEF79B4	# lw          $t7, 0x79B4($t7)
	.word	0x0013C8C0	# sll         $t9, $s3, 3
	.word	0x000FC0C0	# sll         $t8, $t7, 3
	.word	0x030FC023	# subu        $t8, $t8, $t7
	.word	0x0018C180	# sll         $t8, $t8, 6
	.word	0x0333C823	# subu        $t9, $t9, $s3
	.word	0x0019C940	# sll         $t9, $t9, 5
	.word	0x02987021	# addu        $t6, $s4, $t8
	.word	0x01D92021	# addu        $a0, $t6, $t9
	.word	0x24050100	# addiu       $a1, $zero, 0x100
	jal	spr_set_size
	.word	0x24060020	# addiu       $a2, $zero, 0x20
	.word	0x3C0F8007	# lui         $t7, 0x8007
	.word	0x8DEF79B4	# lw          $t7, 0x79B4($t7)
	.word	0x0013C8C0	# sll         $t9, $s3, 3
	.word	0x000FC0C0	# sll         $t8, $t7, 3
	.word	0x030FC023	# subu        $t8, $t8, $t7
	.word	0x0018C180	# sll         $t8, $t8, 6
	.word	0x0333C823	# subu        $t9, $t9, $s3
	.word	0x0019C940	# sll         $t9, $t9, 5
	.word	0x02987021	# addu        $t6, $s4, $t8
	.word	0x01D92021	# addu        $a0, $t6, $t9
	jal	spr_set_shade_tex
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x3C0F8007	# lui         $t7, 0x8007
	.word	0x8DEF79B4	# lw          $t7, 0x79B4($t7)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x000FC080	# sll         $t8, $t7, 2
	.word	0x030FC023	# subu        $t8, $t8, $t7
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x030FC023	# subu        $t8, $t8, $t7
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x030FC023	# subu        $t8, $t8, $t7
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x030FC021	# addu        $t8, $t8, $t7
	.word	0x8F39DA78	# lw          $t9, -0x2588($t9)
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x030FC021	# addu        $t8, $t8, $t7
	.word	0x001978C0	# sll         $t7, $t9, 3
	.word	0x01F97823	# subu        $t7, $t7, $t9
	.word	0x0011C8C0	# sll         $t9, $s1, 3
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x02F87021	# addu        $t6, $s7, $t8
	.word	0x0331C823	# subu        $t9, $t9, $s1
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x01CFC021	# addu        $t8, $t6, $t7
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x03198021	# addu        $s0, $t8, $t9
	.word	0x860E00C2	# lh          $t6, 0xC2($s0)
	.word	0x27A400A8	# addiu       $a0, $sp, 0xA8
	.word	0xA7AE00A8	# sh          $t6, 0xA8($sp)
	.word	0x860F00C4	# lh          $t7, 0xC4($s0)
	.word	0x00000000	# nop
	.word	0xA7AF00AA	# sh          $t7, 0xAA($sp)
	.word	0x861800C6	# lh          $t8, 0xC6($s0)
	.word	0x00000000	# nop
	.word	0xA7B800AC	# sh          $t8, 0xAC($sp)
	.word	0x861900C8	# lh          $t9, 0xC8($s0)
	jal	vram_free_pixel_rect
	.word	0xA7B900AE	# sh          $t9, 0xAE($sp)
	.word	0x3C0E8007	# lui         $t6, 0x8007
	.word	0x8DCE79B4	# lw          $t6, 0x79B4($t6)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01EE7821	# addu        $t7, $t7, $t6
	.word	0x8F39DA78	# lw          $t9, -0x2588($t9)
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01EE7821	# addu        $t7, $t7, $t6
	.word	0x001970C0	# sll         $t6, $t9, 3
	.word	0x01D97023	# subu        $t6, $t6, $t9
	.word	0x0011C8C0	# sll         $t9, $s1, 3
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x02EFC021	# addu        $t8, $s7, $t7
	.word	0x0331C823	# subu        $t9, $t9, $s1
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x030E7821	# addu        $t7, $t8, $t6
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x01F98021	# addu        $s0, $t7, $t9
	.word	0x861800BA	# lh          $t8, 0xBA($s0)
	.word	0x27A400A8	# addiu       $a0, $sp, 0xA8
	.word	0xA7B800A8	# sh          $t8, 0xA8($sp)
	.word	0x860E00BC	# lh          $t6, 0xBC($s0)
	.word	0x00000000	# nop
	.word	0xA7AE00AA	# sh          $t6, 0xAA($sp)
	.word	0x860F00BE	# lh          $t7, 0xBE($s0)
	.word	0x00000000	# nop
	.word	0xA7AF00AC	# sh          $t7, 0xAC($sp)
	.word	0x861900C0	# lh          $t9, 0xC0($s0)
	jal	vram_free_clut_rect
	.word	0xA7B900AE	# sh          $t9, 0xAE($sp)
	.word	0x3C188007	# lui         $t8, 0x8007
	.word	0x8F1879B4	# lw          $t8, 0x79B4($t8)
	.word	0x0011C8C0	# sll         $t9, $s1, 3
	.word	0x001870C0	# sll         $t6, $t8, 3
	.word	0x01D87023	# subu        $t6, $t6, $t8
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x0331C823	# subu        $t9, $t9, $s1
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x02AE7821	# addu        $t7, $s5, $t6
	.word	0x8FA50068	# lw          $a1, 0x68($sp)
	.word	0x01F92021	# addu        $a0, $t7, $t9
	jal	spr_init_from_tim
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x3C188007	# lui         $t8, 0x8007
	.word	0x8F1879B4	# lw          $t8, 0x79B4($t8)
	.word	0x0011C8C0	# sll         $t9, $s1, 3
	.word	0x001870C0	# sll         $t6, $t8, 3
	.word	0x01D87023	# subu        $t6, $t6, $t8
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x0331C823	# subu        $t9, $t9, $s1
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x02AE7821	# addu        $t7, $s5, $t6
	.word	0x01F92021	# addu        $a0, $t7, $t9
	.word	0x240501C2	# addiu       $a1, $zero, 0x1C2
	jal	spr_set_position
	.word	0x24060196	# addiu       $a2, $zero, 0x196
	.word	0x3C188007	# lui         $t8, 0x8007
	.word	0x8F1879B4	# lw          $t8, 0x79B4($t8)
	.word	0x0011C8C0	# sll         $t9, $s1, 3
	.word	0x001870C0	# sll         $t6, $t8, 3
	.word	0x01D87023	# subu        $t6, $t6, $t8
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x0331C823	# subu        $t9, $t9, $s1
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x02AE7821	# addu        $t7, $s5, $t6
	.word	0x01F92021	# addu        $a0, $t7, $t9
	.word	0x24050100	# addiu       $a1, $zero, 0x100
	jal	spr_set_size
	.word	0x24060020	# addiu       $a2, $zero, 0x20
	.word	0x3C188007	# lui         $t8, 0x8007
	.word	0x8F1879B4	# lw          $t8, 0x79B4($t8)
	.word	0x0011C8C0	# sll         $t9, $s1, 3
	.word	0x001870C0	# sll         $t6, $t8, 3
	.word	0x01D87023	# subu        $t6, $t6, $t8
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x0331C823	# subu        $t9, $t9, $s1
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x02AE7821	# addu        $t7, $s5, $t6
	.word	0x01F92021	# addu        $a0, $t7, $t9
	jal	spr_set_shade_tex
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F181688	# lw          $t8, 0x1688($t8)
	.word	0x8ECE0018	# lw          $t6, 0x18($s6)
	.word	0x00000000	# nop
	.word	0x170E0006	# bne         $t8, $t6, . + 4 + (0x6 << 2)
	.word	0x8FAF00D0	# lw          $t7, 0xD0($sp)
	.word	0x8ECB0008	# lw          $t3, 0x8($s6)
	.word	0x8ECC000C	# lw          $t4, 0xC($s6)
	.word	0x1000000E	# b           . + 4 + (0xE << 2)
	.word	0x02C05021	# addu        $t2, $s6, $zero
	.word	0x8FAF00D0	# lw          $t7, 0xD0($sp)
	.word	0x3C18800B	# lui         $t8, 0x800B
	.word	0x000FC880	# sll         $t9, $t7, 2
	.word	0x032FC823	# subu        $t9, $t9, $t7
	.word	0x0019C8C0	# sll         $t9, $t9, 3
	.word	0x032FC823	# subu        $t9, $t9, $t7
	.word	0x0019C980	# sll         $t9, $t9, 6
	.word	0x271891A0	# addiu       $t8, $t8, -0x6E60
	.word	0x03381021	# addu        $v0, $t9, $t8
	.word	0x8C4B0008	# lw          $t3, 0x8($v0)
	.word	0x8C4C000C	# lw          $t4, 0xC($v0)
	.word	0x00000000	# nop
	.word	0x02C05021	# addu        $t2, $s6, $zero
	.word	0x3C198007	# lui         $t9, 0x8007
	.word	0x8F3979B4	# lw          $t9, 0x79B4($t9)
	.word	0x8D4E0008	# lw          $t6, 0x8($t2)
	.word	0x0019C0C0	# sll         $t8, $t9, 3
	.word	0x01CB1823	# subu        $v1, $t6, $t3
	.word	0x8D4F000C	# lw          $t7, 0xC($t2)
	.word	0x001370C0	# sll         $t6, $s3, 3
	.word	0x0319C023	# subu        $t8, $t8, $t9
	.word	0x0018C180	# sll         $t8, $t8, 6
	.word	0x01D37023	# subu        $t6, $t6, $s3
	.word	0x000E7140	# sll         $t6, $t6, 5
	.word	0x02986821	# addu        $t5, $s4, $t8
	.word	0x01EC4023	# subu        $t0, $t7, $t4
	.word	0x001178C0	# sll         $t7, $s1, 3
	.word	0x01AEF821	# addu        $ra, $t5, $t6
	.word	0x93E40024	# lbu         $a0, 0x24($ra)
	.word	0x01F17823	# subu        $t7, $t7, $s1
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x01AF8021	# addu        $s0, $t5, $t7
	.word	0xAD440000	# sw          $a0, 0x0($t2)
	.word	0x92050094	# lbu         $a1, 0x94($s0)
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0xAD450004	# sw          $a1, 0x4($t2)
	.word	0x93E60025	# lbu         $a2, 0x25($ra)
	.word	0x26C2005C	# addiu       $v0, $s6, 0x5C
	.word	0x00C3C821	# addu        $t9, $a2, $v1
	.word	0xAD590008	# sw          $t9, 0x8($t2)
	.word	0x92070095	# lbu         $a3, 0x95($s0)
	.word	0x00000000	# nop
	.word	0x00E8C021	# addu        $t8, $a3, $t0
	.word	0xAD58000C	# sw          $t8, 0xC($t2)
	.word	0xAC440000	# sw          $a0, 0x0($v0)
	.word	0xAC450004	# sw          $a1, 0x4($v0)
	.word	0xAC44005C	# sw          $a0, 0x5C($v0)
	.word	0x8C4E0008	# lw          $t6, 0x8($v0)
	.word	0x8C4F000C	# lw          $t7, 0xC($v0)
	.word	0xAC450060	# sw          $a1, 0x60($v0)
	.word	0x01CB1823	# subu        $v1, $t6, $t3
	.word	0x01EC4023	# subu        $t0, $t7, $t4
	.word	0xAC4400B8	# sw          $a0, 0xB8($v0)
	.word	0x8C4F0068	# lw          $t7, 0x68($v0)
	.word	0x8C4E0064	# lw          $t6, 0x64($v0)
	.word	0x00C3C821	# addu        $t9, $a2, $v1
	.word	0x00E8C021	# addu        $t8, $a3, $t0
	.word	0xAC590008	# sw          $t9, 0x8($v0)
	.word	0x01EC4023	# subu        $t0, $t7, $t4
	.word	0x01CB1823	# subu        $v1, $t6, $t3
	.word	0xAC58000C	# sw          $t8, 0xC($v0)
	.word	0x8C4E00C0	# lw          $t6, 0xC0($v0)
	.word	0x8C4F00C4	# lw          $t7, 0xC4($v0)
	.word	0x00E8C021	# addu        $t8, $a3, $t0
	.word	0x00C3C821	# addu        $t9, $a2, $v1
	.word	0xAC590064	# sw          $t9, 0x64($v0)
	.word	0xAC580068	# sw          $t8, 0x68($v0)
	.word	0x01CB1823	# subu        $v1, $t6, $t3
	.word	0x01EC4023	# subu        $t0, $t7, $t4
	.word	0x00E8C021	# addu        $t8, $a3, $t0
	.word	0x00C3C821	# addu        $t9, $a2, $v1
	.word	0x25290003	# addiu       $t1, $t1, 0x3
	.word	0xAC5900C0	# sw          $t9, 0xC0($v0)
	.word	0xAC5800C4	# sw          $t8, 0xC4($v0)
	.word	0xAC4500BC	# sw          $a1, 0xBC($v0)
	.word	0x1532FFE0	# bne         $t1, $s2, . + 4 + (-0x20 << 2)
	.word	0x24420114	# addiu       $v0, $v0, 0x114
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x8FAE0068	# lw          $t6, 0x68($sp)
	.word	0x34210080	# ori         $at, $at, 0x80
	.word	0x03C1F021	# addu        $fp, $fp, $at
	.word	0x26730001	# addiu       $s3, $s3, 0x1
	.word	0x01C17821	# addu        $t7, $t6, $at
	.word	0x2A610002	# slti        $at, $s3, 0x2
	.word	0xAFAF0068	# sw          $t7, 0x68($sp)
	.word	0x1420FEAA	# bnez        $at, . + 4 + (-0x156 << 2)
	.word	0x26310002	# addiu       $s1, $s1, 0x2
	.word	0x8FB90074	# lw          $t9, 0x74($sp)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x8F380018	# lw          $t8, 0x18($t9)
	.word	0x8FB30050	# lw          $s3, 0x50($sp)
	.word	0x8FB5004C	# lw          $s5, 0x4C($sp)
	.word	0x8FBE0048	# lw          $fp, 0x48($sp)
	.word	0xAC381688	# sw          $t8, 0x1688($at)
	.word	0x3C108007	# lui         $s0, 0x8007
	.word	0x8E1079B4	# lw          $s0, 0x79B4($s0)
	.word	0x8FB900C8	# lw          $t9, 0xC8($sp)
	.word	0x001070C0	# sll         $t6, $s0, 3
	.word	0x01D07023	# subu        $t6, $t6, $s0
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x028E7821	# addu        $t7, $s4, $t6
	.word	0x00107080	# sll         $t6, $s0, 2
	.word	0x01D07023	# subu        $t6, $t6, $s0
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01D07023	# subu        $t6, $t6, $s0
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01D07023	# subu        $t6, $t6, $s0
	.word	0x0019C0C0	# sll         $t8, $t9, 3
	.word	0x3C128008	# lui         $s2, 0x8008
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x0319C023	# subu        $t8, $t8, $t9
	.word	0x8E52DA78	# lw          $s2, -0x2588($s2)
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x01D07021	# addu        $t6, $t6, $s0
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01F82021	# addu        $a0, $t7, $t8
	.word	0x01D07021	# addu        $t6, $t6, $s0
	.word	0x001278C0	# sll         $t7, $s2, 3
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x01F27823	# subu        $t7, $t7, $s2
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x02EEC821	# addu        $t9, $s7, $t6
	.word	0x032F7021	# addu        $t6, $t9, $t7
	.word	0x01D82821	# addu        $a1, $t6, $t8
	jal	util_copy_bytes_b
	.word	0x24060070	# addiu       $a2, $zero, 0x70
	.word	0x3C108007	# lui         $s0, 0x8007
	.word	0x8E1079B4	# lw          $s0, 0x79B4($s0)
	.word	0x8FAE00C4	# lw          $t6, 0xC4($sp)
	.word	0x0010C8C0	# sll         $t9, $s0, 3
	.word	0x0330C823	# subu        $t9, $t9, $s0
	.word	0x0019C980	# sll         $t9, $t9, 6
	.word	0x02997821	# addu        $t7, $s4, $t9
	.word	0x0010C880	# sll         $t9, $s0, 2
	.word	0x0330C823	# subu        $t9, $t9, $s0
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x0330C823	# subu        $t9, $t9, $s0
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x0330C823	# subu        $t9, $t9, $s0
	.word	0x000EC0C0	# sll         $t8, $t6, 3
	.word	0x3C128008	# lui         $s2, 0x8008
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x030EC023	# subu        $t8, $t8, $t6
	.word	0x8E52DA78	# lw          $s2, -0x2588($s2)
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x0330C821	# addu        $t9, $t9, $s0
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x01F82021	# addu        $a0, $t7, $t8
	.word	0x0330C821	# addu        $t9, $t9, $s0
	.word	0x001278C0	# sll         $t7, $s2, 3
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x01F27823	# subu        $t7, $t7, $s2
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x02F97021	# addu        $t6, $s7, $t9
	.word	0x01CFC821	# addu        $t9, $t6, $t7
	.word	0x03382821	# addu        $a1, $t9, $t8
	jal	util_copy_bytes_b
	.word	0x24060070	# addiu       $a2, $zero, 0x70
	.word	0x3C108007	# lui         $s0, 0x8007
	.word	0x8E1079B4	# lw          $s0, 0x79B4($s0)
	.word	0x3C128008	# lui         $s2, 0x8008
	.word	0x00107080	# sll         $t6, $s0, 2
	.word	0x01D07023	# subu        $t6, $t6, $s0
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01D07023	# subu        $t6, $t6, $s0
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01D07023	# subu        $t6, $t6, $s0
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x8E52DA78	# lw          $s2, -0x2588($s2)
	.word	0x01D07021	# addu        $t6, $t6, $s0
	.word	0x8FB100C8	# lw          $s1, 0xC8($sp)
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01D07021	# addu        $t6, $t6, $s0
	.word	0x0012C8C0	# sll         $t9, $s2, 3
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x0332C823	# subu        $t9, $t9, $s2
	.word	0x0011C0C0	# sll         $t8, $s1, 3
	.word	0x8FAC0074	# lw          $t4, 0x74($sp)
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x02EE7821	# addu        $t7, $s7, $t6
	.word	0x0311C023	# subu        $t8, $t8, $s1
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x01F96821	# addu        $t5, $t7, $t9
	.word	0x01B81021	# addu        $v0, $t5, $t8
	.word	0x8D830008	# lw          $v1, 0x8($t4)
	.word	0x8D840000	# lw          $a0, 0x0($t4)
	.word	0x306500FF	# andi        $a1, $v1, 0xFF
	.word	0x2469000F	# addiu       $t1, $v1, 0xF
	.word	0x248700FF	# addiu       $a3, $a0, 0xFF
	.word	0x30E700FF	# andi        $a3, $a3, 0xFF
	.word	0x312900FF	# andi        $t1, $t1, 0xFF
	.word	0xA0490035	# sb          $t1, 0x35($v0)
	.word	0xA047002C	# sb          $a3, 0x2C($v0)
	.word	0xA0450025	# sb          $a1, 0x25($v0)
	.word	0xA045002D	# sb          $a1, 0x2D($v0)
	.word	0x3C0E8007	# lui         $t6, 0x8007
	.word	0xA0440024	# sb          $a0, 0x24($v0)
	.word	0xA0440034	# sb          $a0, 0x34($v0)
	.word	0x8DCE79B4	# lw          $t6, 0x79B4($t6)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01EE7821	# addu        $t7, $t7, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01EE7821	# addu        $t7, $t7, $t6
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x273983D8	# addiu       $t9, $t9, -0x7C28
	.word	0x01F91821	# addu        $v1, $t7, $t9
	.word	0x0012C0C0	# sll         $t8, $s2, 3
	.word	0x0312C023	# subu        $t8, $t8, $s2
	.word	0x001178C0	# sll         $t7, $s1, 3
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x01F17823	# subu        $t7, $t7, $s1
	.word	0x8FBF00C4	# lw          $ra, 0xC4($sp)
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x00787021	# addu        $t6, $v1, $t8
	.word	0x01CF2021	# addu        $a0, $t6, $t7
	.word	0x0012C8C0	# sll         $t9, $s2, 3
	.word	0x0332C823	# subu        $t9, $t9, $s2
	.word	0x001F70C0	# sll         $t6, $ra, 3
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x01DF7023	# subu        $t6, $t6, $ra
	.word	0x8D860004	# lw          $a2, 0x4($t4)
	.word	0x8D88000C	# lw          $t0, 0xC($t4)
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x0079C021	# addu        $t8, $v1, $t9
	.word	0x030E1021	# addu        $v0, $t8, $t6
	.word	0xA089FE7D	# sb          $t1, -0x183($a0)
	.word	0xA087FE7C	# sb          $a3, -0x184($a0)
	.word	0x001F78C0	# sll         $t7, $ra, 3
	.word	0x24CA00FF	# addiu       $t2, $a2, 0xFF
	.word	0x310500FF	# andi        $a1, $t0, 0xFF
	.word	0x250B000F	# addiu       $t3, $t0, 0xF
	.word	0x316B00FF	# andi        $t3, $t3, 0xFF
	.word	0x314A00FF	# andi        $t2, $t2, 0xFF
	.word	0x01FF7823	# subu        $t7, $t7, $ra
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0xA04AFE6C	# sb          $t2, -0x194($v0)
	.word	0xA04BFE75	# sb          $t3, -0x18B($v0)
	.word	0xA045FE65	# sb          $a1, -0x19B($v0)
	.word	0xA045FE6D	# sb          $a1, -0x193($v0)
	.word	0x2442FE40	# addiu       $v0, $v0, -0x1C0
	.word	0xA0460034	# sb          $a2, 0x34($v0)
	.word	0xA0460024	# sb          $a2, 0x24($v0)
	.word	0x01AF1021	# addu        $v0, $t5, $t7
	.word	0xA04A003C	# sb          $t2, 0x3C($v0)
	.word	0xA04B003D	# sb          $t3, 0x3D($v0)
	.word	0x8FBF0044	# lw          $ra, 0x44($sp)
	.word	0x8D990018	# lw          $t9, 0x18($t4)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x8FB70040	# lw          $s7, 0x40($sp)
	.word	0x8FB6003C	# lw          $s6, 0x3C($sp)
	.word	0x8FB40038	# lw          $s4, 0x38($sp)
	.word	0x8FB20034	# lw          $s2, 0x34($sp)
	.word	0x8FB10030	# lw          $s1, 0x30($sp)
	.word	0x8FB0002C	# lw          $s0, 0x2C($sp)
	.word	0x2484FE40	# addiu       $a0, $a0, -0x1C0
	.word	0x27BD00D8	# addiu       $sp, $sp, 0xD8
	.word	0x03E00008	# jr          $ra
	.word	0xAC391688	# sw          $t9, 0x1688($at)
	.end	mc_select_entry
	.set	reorder
