/*
 * mc_select_entry: NON_MATCHING in src/shell/memcard.c; its words as the ROM has them (v41).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	mc_select_entry 2
mc_select_entry:
	.frame	$sp, 0, $31
	.word	0x27BDFF68	# addiu       $sp, $sp, -0x98
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	.word	0xAFB20028	# sw          $s2, 0x28($sp)
	.word	0xAFB00020	# sw          $s0, 0x20($sp)
	.word	0x1480000C	# bnez        $a0, . + 4 + (0xC << 2)
	.word	0xAFB10024	# sw          $s1, 0x24($sp)
	.word	0x3C0F8012	# lui         $t7, 0x8012
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x25EF3CD0	# addiu       $t7, $t7, 0x3CD0
	.word	0xAFAE0090	# sw          $t6, 0x90($sp)
	.word	0xAFAF003C	# sw          $t7, 0x3C($sp)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x24120001	# addiu       $s2, $zero, 0x1
	.word	0x10000033	# b           . + 4 + (0x33 << 2)
	.word	0xAFAF0038	# sw          $t7, 0x38($sp)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x1481000C	# bne         $a0, $at, . + 4 + (0xC << 2)
	.word	0x2881003C	# slti        $at, $a0, 0x3C
	.word	0x3C188012	# lui         $t8, 0x8012
	.word	0x27184290	# addiu       $t8, $t8, 0x4290
	.word	0xAFA00090	# sw          $zero, 0x90($sp)
	.word	0xAFB8003C	# sw          $t8, 0x3C($sp)
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x24110002	# addiu       $s1, $zero, 0x2
	.word	0x24120003	# addiu       $s2, $zero, 0x3
	.word	0x10000026	# b           . + 4 + (0x26 << 2)
	.word	0xAFB80038	# sw          $t8, 0x38($sp)
	.word	0x2881003C	# slti        $at, $a0, 0x3C
	.word	0x10200007	# beqz        $at, . + 4 + (0x7 << 2)
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0xAFB90090	# sw          $t9, 0x90($sp)
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0x2485FFE3	# addiu       $a1, $a0, -0x1D
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0xAFA00090	# sw          $zero, 0x90($sp)
	.word	0x2485FFC5	# addiu       $a1, $a0, -0x3B
	.word	0x00037080	# sll         $t6, $v1, 2
	.word	0x01C37023	# subu        $t6, $t6, $v1
	.word	0x0005C080	# sll         $t8, $a1, 2
	.word	0x0305C023	# subu        $t8, $t8, $a1
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x01C37023	# subu        $t6, $t6, $v1
	.word	0x0018C0C0	# sll         $t8, $t8, 3
	.word	0x3C0F8012	# lui         $t7, 0x8012
	.word	0x25EF3CD0	# addiu       $t7, $t7, 0x3CD0
	.word	0x0305C023	# subu        $t8, $t8, $a1
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x01CF2021	# addu        $a0, $t6, $t7
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x00983021	# addu        $a2, $a0, $t8
	.word	0x8CC20010	# lw          $v0, 0x10($a2)
	.word	0x00000000	# nop
	.word	0x00028A03	# sra         $s1, $v0, 8
	.word	0x323100FF	# andi        $s1, $s1, 0xFF
	.word	0x16200005	# bnez        $s1, . + 4 + (0x5 << 2)
	.word	0x305200FF	# andi        $s2, $v0, 0xFF
	.word	0x16400003	# bnez        $s2, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x24120001	# addiu       $s2, $zero, 0x1
	.word	0xAFA4003C	# sw          $a0, 0x3C($sp)
	.word	0xAFA60038	# sw          $a2, 0x38($sp)
	.word	0x8FB90038	# lw          $t9, 0x38($sp)
	.word	0x3C0C8009	# lui         $t4, 0x8009
	.word	0x8D8CEC88	# lw          $t4, -0x1378($t4)
	.word	0x8F2E0018	# lw          $t6, 0x18($t9)
	.word	0x00000000	# nop
	.word	0x158E0006	# bne         $t4, $t6, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x3C108009	# lui         $s0, 0x8009
	.word	0x1000014E	# b           . + 4 + (0x14E << 2)
	.word	0x2610F040	# addiu       $s0, $s0, -0xFC0
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x000D7880	# sll         $t7, $t5, 2
	.word	0x01ED7823	# subu        $t7, $t7, $t5
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01ED7823	# subu        $t7, $t7, $t5
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x8F184A68	# lw          $t8, 0x4A68($t8)
	.word	0x01ED7823	# subu        $t7, $t7, $t5
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01ED7821	# addu        $t7, $t7, $t5
	.word	0x0018C8C0	# sll         $t9, $t8, 3
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x0338C823	# subu        $t9, $t9, $t8
	.word	0x01ED7821	# addu        $t7, $t7, $t5
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x2718F3C8	# addiu       $t8, $t8, -0xC38
	.word	0x01F97021	# addu        $t6, $t7, $t9
	.word	0x01D81021	# addu        $v0, $t6, $t8
	.word	0x844FFF72	# lh          $t7, -0x8E($v0)
	.word	0x27A40068	# addiu       $a0, $sp, 0x68
	.word	0xA7AF0068	# sh          $t7, 0x68($sp)
	.word	0x8459FF74	# lh          $t9, -0x8C($v0)
	.word	0x00000000	# nop
	.word	0xA7B9006A	# sh          $t9, 0x6A($sp)
	.word	0x844EFF76	# lh          $t6, -0x8A($v0)
	.word	0x00000000	# nop
	.word	0xA7AE006C	# sh          $t6, 0x6C($sp)
	.word	0x8458FF78	# lh          $t8, -0x88($v0)
	jal	vram_free_pixel_rect
	.word	0xA7B8006E	# sh          $t8, 0x6E($sp)
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x000D7880	# sll         $t7, $t5, 2
	.word	0x01ED7823	# subu        $t7, $t7, $t5
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01ED7823	# subu        $t7, $t7, $t5
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x8F394A68	# lw          $t9, 0x4A68($t9)
	.word	0x01ED7823	# subu        $t7, $t7, $t5
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01ED7821	# addu        $t7, $t7, $t5
	.word	0x001970C0	# sll         $t6, $t9, 3
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01D97023	# subu        $t6, $t6, $t9
	.word	0x01ED7821	# addu        $t7, $t7, $t5
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x2739F3C8	# addiu       $t9, $t9, -0xC38
	.word	0x01EEC021	# addu        $t8, $t7, $t6
	.word	0x03191021	# addu        $v0, $t8, $t9
	.word	0x844FFF6A	# lh          $t7, -0x96($v0)
	.word	0x27A40068	# addiu       $a0, $sp, 0x68
	.word	0xA7AF0068	# sh          $t7, 0x68($sp)
	.word	0x844EFF6C	# lh          $t6, -0x94($v0)
	.word	0x00000000	# nop
	.word	0xA7AE006A	# sh          $t6, 0x6A($sp)
	.word	0x8458FF6E	# lh          $t8, -0x92($v0)
	.word	0x00000000	# nop
	.word	0xA7B8006C	# sh          $t8, 0x6C($sp)
	.word	0x8459FF70	# lh          $t9, -0x90($v0)
	jal	vram_free_clut_rect
	.word	0xA7B9006E	# sh          $t9, 0x6E($sp)
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x3C108009	# lui         $s0, 0x8009
	.word	0x000D78C0	# sll         $t7, $t5, 3
	.word	0x0011C0C0	# sll         $t8, $s1, 3
	.word	0x00112A40	# sll         $a1, $s1, 9
	.word	0x01ED7823	# subu        $t7, $t7, $t5
	.word	0x2610F040	# addiu       $s0, $s0, -0xFC0
	.word	0x000F7980	# sll         $t7, $t7, 6
	.word	0x00B12821	# addu        $a1, $a1, $s1
	.word	0x0311C023	# subu        $t8, $t8, $s1
	.word	0x3C018016	# lui         $at, 0x8016
	.word	0x34217000	# ori         $at, $at, 0x7000
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x00052980	# sll         $a1, $a1, 6
	.word	0x020F7021	# addu        $t6, $s0, $t7
	.word	0x01D82021	# addu        $a0, $t6, $t8
	.word	0x00A12821	# addu        $a1, $a1, $at
	jal	spr_init_from_tim
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x8F39AD40	# lw          $t9, -0x52C0($t9)
	.word	0x00000000	# nop
	.word	0x13200004	# beqz        $t9, . + 4 + (0x4 << 2)
	.word	0x2406019B	# addiu       $a2, $zero, 0x19B
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x240601C2	# addiu       $a2, $zero, 0x1C2
	.word	0x2406019B	# addiu       $a2, $zero, 0x19B
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x0011C0C0	# sll         $t8, $s1, 3
	.word	0x000D78C0	# sll         $t7, $t5, 3
	.word	0x01ED7823	# subu        $t7, $t7, $t5
	.word	0x000F7980	# sll         $t7, $t7, 6
	.word	0x0311C023	# subu        $t8, $t8, $s1
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x020F7021	# addu        $t6, $s0, $t7
	.word	0x01D82021	# addu        $a0, $t6, $t8
	jal	spr_set_position
	.word	0x240500C0	# addiu       $a1, $zero, 0xC0
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x001170C0	# sll         $t6, $s1, 3
	.word	0x000DC8C0	# sll         $t9, $t5, 3
	.word	0x032DC823	# subu        $t9, $t9, $t5
	.word	0x0019C980	# sll         $t9, $t9, 6
	.word	0x01D17023	# subu        $t6, $t6, $s1
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x02197821	# addu        $t7, $s0, $t9
	.word	0x01EE2021	# addu        $a0, $t7, $t6
	.word	0x24050100	# addiu       $a1, $zero, 0x100
	jal	spr_set_size
	.word	0x24060020	# addiu       $a2, $zero, 0x20
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x001178C0	# sll         $t7, $s1, 3
	.word	0x000DC0C0	# sll         $t8, $t5, 3
	.word	0x030DC023	# subu        $t8, $t8, $t5
	.word	0x0018C180	# sll         $t8, $t8, 6
	.word	0x01F17823	# subu        $t7, $t7, $s1
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x0218C821	# addu        $t9, $s0, $t8
	.word	0x032F2021	# addu        $a0, $t9, $t7
	jal	spr_set_shade_tex
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x000D7080	# sll         $t6, $t5, 2
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x8F184A68	# lw          $t8, 0x4A68($t8)
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01CD7021	# addu        $t6, $t6, $t5
	.word	0x0018C8C0	# sll         $t9, $t8, 3
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x0338C823	# subu        $t9, $t9, $t8
	.word	0x01CD7021	# addu        $t6, $t6, $t5
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x2718F3C8	# addiu       $t8, $t8, -0xC38
	.word	0x01D97821	# addu        $t7, $t6, $t9
	.word	0x01F81021	# addu        $v0, $t7, $t8
	.word	0x844EFFE2	# lh          $t6, -0x1E($v0)
	.word	0x27A40068	# addiu       $a0, $sp, 0x68
	.word	0xA7AE0068	# sh          $t6, 0x68($sp)
	.word	0x8459FFE4	# lh          $t9, -0x1C($v0)
	.word	0x00000000	# nop
	.word	0xA7B9006A	# sh          $t9, 0x6A($sp)
	.word	0x844FFFE6	# lh          $t7, -0x1A($v0)
	.word	0x00000000	# nop
	.word	0xA7AF006C	# sh          $t7, 0x6C($sp)
	.word	0x8458FFE8	# lh          $t8, -0x18($v0)
	jal	vram_free_pixel_rect
	.word	0xA7B8006E	# sh          $t8, 0x6E($sp)
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x000D7080	# sll         $t6, $t5, 2
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x8F394A68	# lw          $t9, 0x4A68($t9)
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01CD7021	# addu        $t6, $t6, $t5
	.word	0x001978C0	# sll         $t7, $t9, 3
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01F97823	# subu        $t7, $t7, $t9
	.word	0x01CD7021	# addu        $t6, $t6, $t5
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x2739F3C8	# addiu       $t9, $t9, -0xC38
	.word	0x01CFC021	# addu        $t8, $t6, $t7
	.word	0x03191021	# addu        $v0, $t8, $t9
	.word	0x844EFFDA	# lh          $t6, -0x26($v0)
	.word	0x27A40068	# addiu       $a0, $sp, 0x68
	.word	0xA7AE0068	# sh          $t6, 0x68($sp)
	.word	0x844FFFDC	# lh          $t7, -0x24($v0)
	.word	0x00000000	# nop
	.word	0xA7AF006A	# sh          $t7, 0x6A($sp)
	.word	0x8458FFDE	# lh          $t8, -0x22($v0)
	.word	0x00000000	# nop
	.word	0xA7B8006C	# sh          $t8, 0x6C($sp)
	.word	0x8459FFE0	# lh          $t9, -0x20($v0)
	jal	vram_free_clut_rect
	.word	0xA7B9006E	# sh          $t9, 0x6E($sp)
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x0012C0C0	# sll         $t8, $s2, 3
	.word	0x000D70C0	# sll         $t6, $t5, 3
	.word	0x00122A40	# sll         $a1, $s2, 9
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x00B22821	# addu        $a1, $a1, $s2
	.word	0x0312C023	# subu        $t8, $t8, $s2
	.word	0x3C018016	# lui         $at, 0x8016
	.word	0x34217000	# ori         $at, $at, 0x7000
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x00052980	# sll         $a1, $a1, 6
	.word	0x020E7821	# addu        $t7, $s0, $t6
	.word	0x01F82021	# addu        $a0, $t7, $t8
	.word	0x00A12821	# addu        $a1, $a1, $at
	jal	spr_init_from_tim
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x8F39AD40	# lw          $t9, -0x52C0($t9)
	.word	0x00000000	# nop
	.word	0x13200004	# beqz        $t9, . + 4 + (0x4 << 2)
	.word	0x2406019B	# addiu       $a2, $zero, 0x19B
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x240601C2	# addiu       $a2, $zero, 0x1C2
	.word	0x2406019B	# addiu       $a2, $zero, 0x19B
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x0012C0C0	# sll         $t8, $s2, 3
	.word	0x000D70C0	# sll         $t6, $t5, 3
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x0312C023	# subu        $t8, $t8, $s2
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x020E7821	# addu        $t7, $s0, $t6
	.word	0x01F82021	# addu        $a0, $t7, $t8
	jal	spr_set_position
	.word	0x240501C0	# addiu       $a1, $zero, 0x1C0
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x001278C0	# sll         $t7, $s2, 3
	.word	0x000DC8C0	# sll         $t9, $t5, 3
	.word	0x032DC823	# subu        $t9, $t9, $t5
	.word	0x0019C980	# sll         $t9, $t9, 6
	.word	0x01F27823	# subu        $t7, $t7, $s2
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x02197021	# addu        $t6, $s0, $t9
	.word	0x01CF2021	# addu        $a0, $t6, $t7
	.word	0x24050100	# addiu       $a1, $zero, 0x100
	jal	spr_set_size
	.word	0x24060020	# addiu       $a2, $zero, 0x20
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x001270C0	# sll         $t6, $s2, 3
	.word	0x000DC0C0	# sll         $t8, $t5, 3
	.word	0x030DC023	# subu        $t8, $t8, $t5
	.word	0x0018C180	# sll         $t8, $t8, 6
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x0218C821	# addu        $t9, $s0, $t8
	.word	0x032E2021	# addu        $a0, $t9, $t6
	jal	spr_set_shade_tex
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x8FA3003C	# lw          $v1, 0x3C($sp)
	.word	0x3C0C8009	# lui         $t4, 0x8009
	.word	0x8D8CEC88	# lw          $t4, -0x1378($t4)
	.word	0x8C6F0018	# lw          $t7, 0x18($v1)
	.word	0x00000000	# nop
	.word	0x158F0006	# bne         $t4, $t7, . + 4 + (0x6 << 2)
	.word	0x8FB80090	# lw          $t8, 0x90($sp)
	.word	0x8C6A0008	# lw          $t2, 0x8($v1)
	.word	0x8C6B000C	# lw          $t3, 0xC($v1)
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0x00000000	# nop
	.word	0x8FB80090	# lw          $t8, 0x90($sp)
	.word	0x3C0E8012	# lui         $t6, 0x8012
	.word	0x0018C880	# sll         $t9, $t8, 2
	.word	0x0338C823	# subu        $t9, $t9, $t8
	.word	0x0019C8C0	# sll         $t9, $t9, 3
	.word	0x0338C823	# subu        $t9, $t9, $t8
	.word	0x0019C980	# sll         $t9, $t9, 6
	.word	0x25CE3CD0	# addiu       $t6, $t6, 0x3CD0
	.word	0x032E1021	# addu        $v0, $t9, $t6
	.word	0x8C4A0008	# lw          $t2, 0x8($v0)
	.word	0x8C4B000C	# lw          $t3, 0xC($v0)
	.word	0x00000000	# nop
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x00602821	# addu        $a1, $v1, $zero
	.word	0x24090010	# addiu       $t1, $zero, 0x10
	.word	0x8CAF0018	# lw          $t7, 0x18($a1)
	.word	0x00000000	# nop
	.word	0x118F001E	# beq         $t4, $t7, . + 4 + (0x1E << 2)
	.word	0x00000000	# nop
	.word	0x000D70C0	# sll         $t6, $t5, 3
	.word	0x8CB9000C	# lw          $t9, 0xC($a1)
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x001178C0	# sll         $t7, $s1, 3
	.word	0x8CB80008	# lw          $t8, 0x8($a1)
	.word	0x01F17823	# subu        $t7, $t7, $s1
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x020E1021	# addu        $v0, $s0, $t6
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x032B4023	# subu        $t0, $t9, $t3
	.word	0x004F1821	# addu        $v1, $v0, $t7
	.word	0x0012C8C0	# sll         $t9, $s2, 3
	.word	0x030A3023	# subu        $a2, $t8, $t2
	.word	0x90780024	# lbu         $t8, 0x24($v1)
	.word	0x0332C823	# subu        $t9, $t9, $s2
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x00592021	# addu        $a0, $v0, $t9
	.word	0xACB80000	# sw          $t8, 0x0($a1)
	.word	0x908E0024	# lbu         $t6, 0x24($a0)
	.word	0x00000000	# nop
	.word	0xACAE0004	# sw          $t6, 0x4($a1)
	.word	0x906F0025	# lbu         $t7, 0x25($v1)
	.word	0x00000000	# nop
	.word	0x01E6C021	# addu        $t8, $t7, $a2
	.word	0xACB80008	# sw          $t8, 0x8($a1)
	.word	0x90990025	# lbu         $t9, 0x25($a0)
	.word	0x00000000	# nop
	.word	0x03287021	# addu        $t6, $t9, $t0
	.word	0xACAE000C	# sw          $t6, 0xC($a1)
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0x14E9FFDD	# bne         $a3, $t1, . + 4 + (-0x23 << 2)
	.word	0x24A5005C	# addiu       $a1, $a1, 0x5C
	.word	0x8FAF0038	# lw          $t7, 0x38($sp)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x8DEC0018	# lw          $t4, 0x18($t7)
	.word	0x00000000	# nop
	.word	0xAC2CEC88	# sw          $t4, -0x1378($at)
	.word	0x000DC0C0	# sll         $t8, $t5, 3
	.word	0x000D7880	# sll         $t7, $t5, 2
	.word	0x01ED7823	# subu        $t7, $t7, $t5
	.word	0x030DC023	# subu        $t8, $t8, $t5
	.word	0x0018C180	# sll         $t8, $t8, 6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01ED7823	# subu        $t7, $t7, $t5
	.word	0x0218C821	# addu        $t9, $s0, $t8
	.word	0x001170C0	# sll         $t6, $s1, 3
	.word	0x01D17023	# subu        $t6, $t6, $s1
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x8F184A68	# lw          $t8, 0x4A68($t8)
	.word	0x01ED7823	# subu        $t7, $t7, $t5
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x032E2021	# addu        $a0, $t9, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01ED7821	# addu        $t7, $t7, $t5
	.word	0x0018C8C0	# sll         $t9, $t8, 3
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x0338C823	# subu        $t9, $t9, $t8
	.word	0x01ED7821	# addu        $t7, $t7, $t5
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x2718F2E8	# addiu       $t8, $t8, -0xD18
	.word	0x01F97021	# addu        $t6, $t7, $t9
	.word	0x01D82821	# addu        $a1, $t6, $t8
	jal	util_copy_bytes_b
	.word	0x24060070	# addiu       $a2, $zero, 0x70
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x001270C0	# sll         $t6, $s2, 3
	.word	0x000D78C0	# sll         $t7, $t5, 3
	.word	0x000DC080	# sll         $t8, $t5, 2
	.word	0x030DC023	# subu        $t8, $t8, $t5
	.word	0x01ED7823	# subu        $t7, $t7, $t5
	.word	0x000F7980	# sll         $t7, $t7, 6
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x020FC821	# addu        $t9, $s0, $t7
	.word	0x030DC023	# subu        $t8, $t8, $t5
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x3C0F8009	# lui         $t7, 0x8009
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x8DEF4A68	# lw          $t7, 0x4A68($t7)
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x030DC023	# subu        $t8, $t8, $t5
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x032E2021	# addu        $a0, $t9, $t6
	.word	0x030DC021	# addu        $t8, $t8, $t5
	.word	0x000FC8C0	# sll         $t9, $t7, 3
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x032FC823	# subu        $t9, $t9, $t7
	.word	0x030DC021	# addu        $t8, $t8, $t5
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x3C0F8009	# lui         $t7, 0x8009
	.word	0x25EFF358	# addiu       $t7, $t7, -0xCA8
	.word	0x03197021	# addu        $t6, $t8, $t9
	.word	0x01CF2821	# addu        $a1, $t6, $t7
	jal	util_copy_bytes_b
	.word	0x24060070	# addiu       $a2, $zero, 0x70
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x000DC080	# sll         $t8, $t5, 2
	.word	0x030DC023	# subu        $t8, $t8, $t5
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x030DC023	# subu        $t8, $t8, $t5
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x8F394A68	# lw          $t9, 0x4A68($t9)
	.word	0x030DC023	# subu        $t8, $t8, $t5
	.word	0x8FAA0038	# lw          $t2, 0x38($sp)
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x030DC021	# addu        $t8, $t8, $t5
	.word	0x001970C0	# sll         $t6, $t9, 3
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x01D97023	# subu        $t6, $t6, $t9
	.word	0x030DC021	# addu        $t8, $t8, $t5
	.word	0x8D430000	# lw          $v1, 0x0($t2)
	.word	0x8D460008	# lw          $a2, 0x8($t2)
	.word	0x8D48000C	# lw          $t0, 0xC($t2)
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x8D470004	# lw          $a3, 0x4($t2)
	.word	0x2739F3C8	# addiu       $t9, $t9, -0xC38
	.word	0x030E7821	# addu        $t7, $t8, $t6
	.word	0x01F91021	# addu        $v0, $t7, $t9
	.word	0xA043FF44	# sb          $v1, -0xBC($v0)
	.word	0xA043FF54	# sb          $v1, -0xAC($v0)
	.word	0xA047FFB4	# sb          $a3, -0x4C($v0)
	.word	0xA047FFC4	# sb          $a3, -0x3C($v0)
	.word	0x246500FF	# addiu       $a1, $v1, 0xFF
	.word	0x30A500FF	# andi        $a1, $a1, 0xFF
	.word	0xA045FF4C	# sb          $a1, -0xB4($v0)
	.word	0xA045FF5C	# sb          $a1, -0xA4($v0)
	.word	0x30C400FF	# andi        $a0, $a2, 0xFF
	.word	0xA044FF45	# sb          $a0, -0xBB($v0)
	.word	0xA044FF4D	# sb          $a0, -0xB3($v0)
	.word	0x24C9000F	# addiu       $t1, $a2, 0xF
	.word	0x2505000F	# addiu       $a1, $t0, 0xF
	.word	0x24E400FF	# addiu       $a0, $a3, 0xFF
	.word	0x312900FF	# andi        $t1, $t1, 0xFF
	.word	0xA049FF55	# sb          $t1, -0xAB($v0)
	.word	0x308400FF	# andi        $a0, $a0, 0xFF
	.word	0x30A500FF	# andi        $a1, $a1, 0xFF
	.word	0x310300FF	# andi        $v1, $t0, 0xFF
	.word	0xA049FF5D	# sb          $t1, -0xA3($v0)
	.word	0xA043FFB5	# sb          $v1, -0x4B($v0)
	.word	0xA043FFBD	# sb          $v1, -0x43($v0)
	.word	0xA045FFC5	# sb          $a1, -0x3B($v0)
	.word	0xA045FFCD	# sb          $a1, -0x33($v0)
	.word	0xA044FFBC	# sb          $a0, -0x44($v0)
	.word	0xA044FFCC	# sb          $a0, -0x34($v0)
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8FB20028	# lw          $s2, 0x28($sp)
	.word	0x8FB10024	# lw          $s1, 0x24($sp)
	.word	0x8FB00020	# lw          $s0, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0098	# addiu       $sp, $sp, 0x98
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.end	mc_select_entry
	.set	reorder
