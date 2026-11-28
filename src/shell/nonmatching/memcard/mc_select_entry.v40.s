/*
 * mc_select_entry: NON_MATCHING in src/shell/memcard.c; its words as the ROM has them (v40).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	mc_select_entry 2
mc_select_entry:
	.frame	$sp, 0, $31
	.word	0x27BDFF60	# addiu       $sp, $sp, -0xA0
	.word	0xAFBF0034	# sw          $ra, 0x34($sp)
	.word	0xAFB40030	# sw          $s4, 0x30($sp)
	.word	0xAFB20028	# sw          $s2, 0x28($sp)
	.word	0xAFB3002C	# sw          $s3, 0x2C($sp)
	.word	0xAFB00020	# sw          $s0, 0x20($sp)
	.word	0x1480000C	# bnez        $a0, . + 4 + (0xC << 2)
	.word	0xAFB10024	# sw          $s1, 0x24($sp)
	.word	0x3C0F8012	# lui         $t7, 0x8012
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x25EF4B00	# addiu       $t7, $t7, 0x4B00
	.word	0xAFAE0098	# sw          $t6, 0x98($sp)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x24120001	# addiu       $s2, $zero, 0x1
	.word	0xAFAF0040	# sw          $t7, 0x40($sp)
	.word	0x10000032	# b           . + 4 + (0x32 << 2)
	.word	0x01E0A021	# addu        $s4, $t7, $zero
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x1481000C	# bne         $a0, $at, . + 4 + (0xC << 2)
	.word	0x2881003C	# slti        $at, $a0, 0x3C
	.word	0x3C188012	# lui         $t8, 0x8012
	.word	0x271850C0	# addiu       $t8, $t8, 0x50C0
	.word	0xAFA00098	# sw          $zero, 0x98($sp)
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x24110002	# addiu       $s1, $zero, 0x2
	.word	0x24120003	# addiu       $s2, $zero, 0x3
	.word	0xAFB80040	# sw          $t8, 0x40($sp)
	.word	0x10000025	# b           . + 4 + (0x25 << 2)
	.word	0x0300A021	# addu        $s4, $t8, $zero
	.word	0x2881003C	# slti        $at, $a0, 0x3C
	.word	0x10200007	# beqz        $at, . + 4 + (0x7 << 2)
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0xAFB90098	# sw          $t9, 0x98($sp)
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0x2485FFE3	# addiu       $a1, $a0, -0x1D
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0xAFA00098	# sw          $zero, 0x98($sp)
	.word	0x2485FFC5	# addiu       $a1, $a0, -0x3B
	.word	0x00036880	# sll         $t5, $v1, 2
	.word	0x01A36823	# subu        $t5, $t5, $v1
	.word	0x00057880	# sll         $t7, $a1, 2
	.word	0x01E57823	# subu        $t7, $t7, $a1
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x01A36823	# subu        $t5, $t5, $v1
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x3C0E8012	# lui         $t6, 0x8012
	.word	0x25CE4B00	# addiu       $t6, $t6, 0x4B00
	.word	0x01E57823	# subu        $t7, $t7, $a1
	.word	0x000D6980	# sll         $t5, $t5, 6
	.word	0x01AE2021	# addu        $a0, $t5, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x008FA021	# addu        $s4, $a0, $t7
	.word	0x8E820010	# lw          $v0, 0x10($s4)
	.word	0x00000000	# nop
	.word	0x00028A03	# sra         $s1, $v0, 8
	.word	0x323100FF	# andi        $s1, $s1, 0xFF
	.word	0x16200005	# bnez        $s1, . + 4 + (0x5 << 2)
	.word	0x305200FF	# andi        $s2, $v0, 0xFF
	.word	0x16400003	# bnez        $s2, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x24120001	# addiu       $s2, $zero, 0x1
	.word	0xAFA40040	# sw          $a0, 0x40($sp)
	.word	0x3C0C8009	# lui         $t4, 0x8009
	.word	0x8D8CFD20	# lw          $t4, -0x2E0($t4)
	.word	0x8E980018	# lw          $t8, 0x18($s4)
	.word	0x00000000	# nop
	.word	0x15980006	# bne         $t4, $t8, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x8E73BDDC	# lw          $s3, -0x4224($s3)
	.word	0x3C108009	# lui         $s0, 0x8009
	.word	0x1000013E	# b           . + 4 + (0x13E << 2)
	.word	0x26100220	# addiu       $s0, $s0, 0x220
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x8E73BDDC	# lw          $s3, -0x4224($s3)
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x0013C880	# sll         $t9, $s3, 2
	.word	0x0333C823	# subu        $t9, $t9, $s3
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x0333C823	# subu        $t9, $t9, $s3
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x0333C823	# subu        $t9, $t9, $s3
	.word	0x8DADC110	# lw          $t5, -0x3EF0($t5)
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x0333C821	# addu        $t9, $t9, $s3
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x000D70C0	# sll         $t6, $t5, 3
	.word	0x0333C821	# addu        $t9, $t9, $s3
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x271805B0	# addiu       $t8, $t8, 0x5B0
	.word	0x032E7821	# addu        $t7, $t9, $t6
	.word	0x01F81021	# addu        $v0, $t7, $t8
	.word	0x844DFF72	# lh          $t5, -0x8E($v0)
	.word	0x27A40070	# addiu       $a0, $sp, 0x70
	.word	0xA7AD0070	# sh          $t5, 0x70($sp)
	.word	0x8459FF74	# lh          $t9, -0x8C($v0)
	.word	0x00000000	# nop
	.word	0xA7B90072	# sh          $t9, 0x72($sp)
	.word	0x844EFF76	# lh          $t6, -0x8A($v0)
	.word	0x00000000	# nop
	.word	0xA7AE0074	# sh          $t6, 0x74($sp)
	.word	0x844FFF78	# lh          $t7, -0x88($v0)
	jal	vram_free_pixel_rect
	.word	0xA7AF0076	# sh          $t7, 0x76($sp)
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x8E73BDDC	# lw          $s3, -0x4224($s3)
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x0013C080	# sll         $t8, $s3, 2
	.word	0x0313C023	# subu        $t8, $t8, $s3
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x0313C023	# subu        $t8, $t8, $s3
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x0313C023	# subu        $t8, $t8, $s3
	.word	0x8DADC110	# lw          $t5, -0x3EF0($t5)
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x0313C021	# addu        $t8, $t8, $s3
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x000DC8C0	# sll         $t9, $t5, 3
	.word	0x0313C021	# addu        $t8, $t8, $s3
	.word	0x032DC823	# subu        $t9, $t9, $t5
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x3C0F8009	# lui         $t7, 0x8009
	.word	0x25EF05B0	# addiu       $t7, $t7, 0x5B0
	.word	0x03197021	# addu        $t6, $t8, $t9
	.word	0x01CF1021	# addu        $v0, $t6, $t7
	.word	0x844DFF6A	# lh          $t5, -0x96($v0)
	.word	0x27A40070	# addiu       $a0, $sp, 0x70
	.word	0xA7AD0070	# sh          $t5, 0x70($sp)
	.word	0x8458FF6C	# lh          $t8, -0x94($v0)
	.word	0x00000000	# nop
	.word	0xA7B80072	# sh          $t8, 0x72($sp)
	.word	0x8459FF6E	# lh          $t9, -0x92($v0)
	.word	0x00000000	# nop
	.word	0xA7B90074	# sh          $t9, 0x74($sp)
	.word	0x844EFF70	# lh          $t6, -0x90($v0)
	jal	vram_free_clut_rect
	.word	0xA7AE0076	# sh          $t6, 0x76($sp)
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x8E73BDDC	# lw          $s3, -0x4224($s3)
	.word	0x3C108009	# lui         $s0, 0x8009
	.word	0x001378C0	# sll         $t7, $s3, 3
	.word	0x0011C0C0	# sll         $t8, $s1, 3
	.word	0x00112A40	# sll         $a1, $s1, 9
	.word	0x01F37823	# subu        $t7, $t7, $s3
	.word	0x26100220	# addiu       $s0, $s0, 0x220
	.word	0x000F7980	# sll         $t7, $t7, 6
	.word	0x00B12821	# addu        $a1, $a1, $s1
	.word	0x0311C023	# subu        $t8, $t8, $s1
	.word	0x3C018016	# lui         $at, 0x8016
	.word	0x34217000	# ori         $at, $at, 0x7000
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x00052980	# sll         $a1, $a1, 6
	.word	0x020F6821	# addu        $t5, $s0, $t7
	.word	0x01B82021	# addu        $a0, $t5, $t8
	.word	0x00A12821	# addu        $a1, $a1, $at
	jal	spr_init_from_tim
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x8E73BDDC	# lw          $s3, -0x4224($s3)
	.word	0x001178C0	# sll         $t7, $s1, 3
	.word	0x0013C8C0	# sll         $t9, $s3, 3
	.word	0x0333C823	# subu        $t9, $t9, $s3
	.word	0x0019C980	# sll         $t9, $t9, 6
	.word	0x01F17823	# subu        $t7, $t7, $s1
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x02197021	# addu        $t6, $s0, $t9
	.word	0x01CF2021	# addu        $a0, $t6, $t7
	.word	0x240500C0	# addiu       $a1, $zero, 0xC0
	jal	spr_set_position
	.word	0x2406019B	# addiu       $a2, $zero, 0x19B
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x8E73BDDC	# lw          $s3, -0x4224($s3)
	.word	0x0011C8C0	# sll         $t9, $s1, 3
	.word	0x001368C0	# sll         $t5, $s3, 3
	.word	0x01B36823	# subu        $t5, $t5, $s3
	.word	0x000D6980	# sll         $t5, $t5, 6
	.word	0x0331C823	# subu        $t9, $t9, $s1
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x020DC021	# addu        $t8, $s0, $t5
	.word	0x03192021	# addu        $a0, $t8, $t9
	.word	0x24050100	# addiu       $a1, $zero, 0x100
	jal	spr_set_size
	.word	0x24060020	# addiu       $a2, $zero, 0x20
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x8E73BDDC	# lw          $s3, -0x4224($s3)
	.word	0x001168C0	# sll         $t5, $s1, 3
	.word	0x001370C0	# sll         $t6, $s3, 3
	.word	0x01D37023	# subu        $t6, $t6, $s3
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x01B16823	# subu        $t5, $t5, $s1
	.word	0x000D6900	# sll         $t5, $t5, 4
	.word	0x020E7821	# addu        $t7, $s0, $t6
	.word	0x01ED2021	# addu        $a0, $t7, $t5
	jal	spr_set_shade_tex
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x8E73BDDC	# lw          $s3, -0x4224($s3)
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x0013C080	# sll         $t8, $s3, 2
	.word	0x0313C023	# subu        $t8, $t8, $s3
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x0313C023	# subu        $t8, $t8, $s3
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x0313C023	# subu        $t8, $t8, $s3
	.word	0x8F39C110	# lw          $t9, -0x3EF0($t9)
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x0313C021	# addu        $t8, $t8, $s3
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x001970C0	# sll         $t6, $t9, 3
	.word	0x0313C021	# addu        $t8, $t8, $s3
	.word	0x01D97023	# subu        $t6, $t6, $t9
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x25AD05B0	# addiu       $t5, $t5, 0x5B0
	.word	0x030E7821	# addu        $t7, $t8, $t6
	.word	0x01ED1021	# addu        $v0, $t7, $t5
	.word	0x8459FFE2	# lh          $t9, -0x1E($v0)
	.word	0x27A40070	# addiu       $a0, $sp, 0x70
	.word	0xA7B90070	# sh          $t9, 0x70($sp)
	.word	0x8458FFE4	# lh          $t8, -0x1C($v0)
	.word	0x00000000	# nop
	.word	0xA7B80072	# sh          $t8, 0x72($sp)
	.word	0x844EFFE6	# lh          $t6, -0x1A($v0)
	.word	0x00000000	# nop
	.word	0xA7AE0074	# sh          $t6, 0x74($sp)
	.word	0x844FFFE8	# lh          $t7, -0x18($v0)
	jal	vram_free_pixel_rect
	.word	0xA7AF0076	# sh          $t7, 0x76($sp)
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x8E73BDDC	# lw          $s3, -0x4224($s3)
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x00136880	# sll         $t5, $s3, 2
	.word	0x01B36823	# subu        $t5, $t5, $s3
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x01B36823	# subu        $t5, $t5, $s3
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x01B36823	# subu        $t5, $t5, $s3
	.word	0x8F39C110	# lw          $t9, -0x3EF0($t9)
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x01B36821	# addu        $t5, $t5, $s3
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x0019C0C0	# sll         $t8, $t9, 3
	.word	0x01B36821	# addu        $t5, $t5, $s3
	.word	0x0319C023	# subu        $t8, $t8, $t9
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x000D6900	# sll         $t5, $t5, 4
	.word	0x3C0F8009	# lui         $t7, 0x8009
	.word	0x25EF05B0	# addiu       $t7, $t7, 0x5B0
	.word	0x01B87021	# addu        $t6, $t5, $t8
	.word	0x01CF1021	# addu        $v0, $t6, $t7
	.word	0x8459FFDA	# lh          $t9, -0x26($v0)
	.word	0x27A40070	# addiu       $a0, $sp, 0x70
	.word	0xA7B90070	# sh          $t9, 0x70($sp)
	.word	0x844DFFDC	# lh          $t5, -0x24($v0)
	.word	0x00000000	# nop
	.word	0xA7AD0072	# sh          $t5, 0x72($sp)
	.word	0x8458FFDE	# lh          $t8, -0x22($v0)
	.word	0x00000000	# nop
	.word	0xA7B80074	# sh          $t8, 0x74($sp)
	.word	0x844EFFE0	# lh          $t6, -0x20($v0)
	jal	vram_free_clut_rect
	.word	0xA7AE0076	# sh          $t6, 0x76($sp)
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x8E73BDDC	# lw          $s3, -0x4224($s3)
	.word	0x001268C0	# sll         $t5, $s2, 3
	.word	0x001378C0	# sll         $t7, $s3, 3
	.word	0x00122A40	# sll         $a1, $s2, 9
	.word	0x01F37823	# subu        $t7, $t7, $s3
	.word	0x000F7980	# sll         $t7, $t7, 6
	.word	0x00B22821	# addu        $a1, $a1, $s2
	.word	0x01B26823	# subu        $t5, $t5, $s2
	.word	0x3C018016	# lui         $at, 0x8016
	.word	0x34217000	# ori         $at, $at, 0x7000
	.word	0x000D6900	# sll         $t5, $t5, 4
	.word	0x00052980	# sll         $a1, $a1, 6
	.word	0x020FC821	# addu        $t9, $s0, $t7
	.word	0x032D2021	# addu        $a0, $t9, $t5
	.word	0x00A12821	# addu        $a1, $a1, $at
	jal	spr_init_from_tim
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x8E73BDDC	# lw          $s3, -0x4224($s3)
	.word	0x001278C0	# sll         $t7, $s2, 3
	.word	0x0013C0C0	# sll         $t8, $s3, 3
	.word	0x0313C023	# subu        $t8, $t8, $s3
	.word	0x0018C180	# sll         $t8, $t8, 6
	.word	0x01F27823	# subu        $t7, $t7, $s2
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x02187021	# addu        $t6, $s0, $t8
	.word	0x01CF2021	# addu        $a0, $t6, $t7
	.word	0x240501C0	# addiu       $a1, $zero, 0x1C0
	jal	spr_set_position
	.word	0x2406019B	# addiu       $a2, $zero, 0x19B
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x8E73BDDC	# lw          $s3, -0x4224($s3)
	.word	0x0012C0C0	# sll         $t8, $s2, 3
	.word	0x0013C8C0	# sll         $t9, $s3, 3
	.word	0x0333C823	# subu        $t9, $t9, $s3
	.word	0x0019C980	# sll         $t9, $t9, 6
	.word	0x0312C023	# subu        $t8, $t8, $s2
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x02196821	# addu        $t5, $s0, $t9
	.word	0x01B82021	# addu        $a0, $t5, $t8
	.word	0x24050100	# addiu       $a1, $zero, 0x100
	jal	spr_set_size
	.word	0x24060020	# addiu       $a2, $zero, 0x20
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x8E73BDDC	# lw          $s3, -0x4224($s3)
	.word	0x0012C8C0	# sll         $t9, $s2, 3
	.word	0x001370C0	# sll         $t6, $s3, 3
	.word	0x01D37023	# subu        $t6, $t6, $s3
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x0332C823	# subu        $t9, $t9, $s2
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x020E7821	# addu        $t7, $s0, $t6
	.word	0x01F92021	# addu        $a0, $t7, $t9
	jal	spr_set_shade_tex
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x8FA30040	# lw          $v1, 0x40($sp)
	.word	0x3C0C8009	# lui         $t4, 0x8009
	.word	0x8D8CFD20	# lw          $t4, -0x2E0($t4)
	.word	0x8C6D0018	# lw          $t5, 0x18($v1)
	.word	0x00000000	# nop
	.word	0x158D0006	# bne         $t4, $t5, . + 4 + (0x6 << 2)
	.word	0x8FB80098	# lw          $t8, 0x98($sp)
	.word	0x8C6A0008	# lw          $t2, 0x8($v1)
	.word	0x8C6B000C	# lw          $t3, 0xC($v1)
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0x00000000	# nop
	.word	0x8FB80098	# lw          $t8, 0x98($sp)
	.word	0x3C0F8012	# lui         $t7, 0x8012
	.word	0x00187080	# sll         $t6, $t8, 2
	.word	0x01D87023	# subu        $t6, $t6, $t8
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x01D87023	# subu        $t6, $t6, $t8
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x25EF4B00	# addiu       $t7, $t7, 0x4B00
	.word	0x01CF1021	# addu        $v0, $t6, $t7
	.word	0x8C4A0008	# lw          $t2, 0x8($v0)
	.word	0x8C4B000C	# lw          $t3, 0xC($v0)
	.word	0x00000000	# nop
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x8E73BDDC	# lw          $s3, -0x4224($s3)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x00602821	# addu        $a1, $v1, $zero
	.word	0x24090010	# addiu       $t1, $zero, 0x10
	.word	0x8CB90018	# lw          $t9, 0x18($a1)
	.word	0x00000000	# nop
	.word	0x1199001E	# beq         $t4, $t9, . + 4 + (0x1E << 2)
	.word	0x00000000	# nop
	.word	0x001370C0	# sll         $t6, $s3, 3
	.word	0x8CAD0008	# lw          $t5, 0x8($a1)
	.word	0x01D37023	# subu        $t6, $t6, $s3
	.word	0x001178C0	# sll         $t7, $s1, 3
	.word	0x01F17823	# subu        $t7, $t7, $s1
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x020E1021	# addu        $v0, $s0, $t6
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x01AA3023	# subu        $a2, $t5, $t2
	.word	0x004F1821	# addu        $v1, $v0, $t7
	.word	0x001268C0	# sll         $t5, $s2, 3
	.word	0x8CB8000C	# lw          $t8, 0xC($a1)
	.word	0x90790024	# lbu         $t9, 0x24($v1)
	.word	0x01B26823	# subu        $t5, $t5, $s2
	.word	0x000D6900	# sll         $t5, $t5, 4
	.word	0x004D2021	# addu        $a0, $v0, $t5
	.word	0x030B4023	# subu        $t0, $t8, $t3
	.word	0xACB90000	# sw          $t9, 0x0($a1)
	.word	0x90980024	# lbu         $t8, 0x24($a0)
	.word	0x00000000	# nop
	.word	0xACB80004	# sw          $t8, 0x4($a1)
	.word	0x906E0025	# lbu         $t6, 0x25($v1)
	.word	0x00000000	# nop
	.word	0x01C67821	# addu        $t7, $t6, $a2
	.word	0xACAF0008	# sw          $t7, 0x8($a1)
	.word	0x90990025	# lbu         $t9, 0x25($a0)
	.word	0x00000000	# nop
	.word	0x03286821	# addu        $t5, $t9, $t0
	.word	0xACAD000C	# sw          $t5, 0xC($a1)
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0x14E9FFDD	# bne         $a3, $t1, . + 4 + (-0x23 << 2)
	.word	0x24A5005C	# addiu       $a1, $a1, 0x5C
	.word	0x8E8C0018	# lw          $t4, 0x18($s4)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC2CFD20	# sw          $t4, -0x2E0($at)
	.word	0x0013C880	# sll         $t9, $s3, 2
	.word	0x0333C823	# subu        $t9, $t9, $s3
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x0333C823	# subu        $t9, $t9, $s3
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x0013C0C0	# sll         $t8, $s3, 3
	.word	0x0313C023	# subu        $t8, $t8, $s3
	.word	0x0333C823	# subu        $t9, $t9, $s3
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADC110	# lw          $t5, -0x3EF0($t5)
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x0018C180	# sll         $t8, $t8, 6
	.word	0x001178C0	# sll         $t7, $s1, 3
	.word	0x01F17823	# subu        $t7, $t7, $s1
	.word	0x02187021	# addu        $t6, $s0, $t8
	.word	0x0333C821	# addu        $t9, $t9, $s3
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x000DC0C0	# sll         $t8, $t5, 3
	.word	0x01CF2021	# addu        $a0, $t6, $t7
	.word	0x0333C821	# addu        $t9, $t9, $s3
	.word	0x030DC023	# subu        $t8, $t8, $t5
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x3C0F8009	# lui         $t7, 0x8009
	.word	0x25EF04D0	# addiu       $t7, $t7, 0x4D0
	.word	0x03387021	# addu        $t6, $t9, $t8
	.word	0x01CF2821	# addu        $a1, $t6, $t7
	jal	util_copy_bytes_b
	.word	0x24060070	# addiu       $a2, $zero, 0x70
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x8E73BDDC	# lw          $s3, -0x4224($s3)
	.word	0x3C0F8009	# lui         $t7, 0x8009
	.word	0x00137080	# sll         $t6, $s3, 2
	.word	0x01D37023	# subu        $t6, $t6, $s3
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01D37023	# subu        $t6, $t6, $s3
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x001368C0	# sll         $t5, $s3, 3
	.word	0x01B36823	# subu        $t5, $t5, $s3
	.word	0x01D37023	# subu        $t6, $t6, $s3
	.word	0x8DEFC110	# lw          $t7, -0x3EF0($t7)
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x000D6980	# sll         $t5, $t5, 6
	.word	0x0012C0C0	# sll         $t8, $s2, 3
	.word	0x0312C023	# subu        $t8, $t8, $s2
	.word	0x020DC821	# addu        $t9, $s0, $t5
	.word	0x01D37021	# addu        $t6, $t6, $s3
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x000F68C0	# sll         $t5, $t7, 3
	.word	0x03382021	# addu        $a0, $t9, $t8
	.word	0x01D37021	# addu        $t6, $t6, $s3
	.word	0x01AF6823	# subu        $t5, $t5, $t7
	.word	0x000D6900	# sll         $t5, $t5, 4
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x27180540	# addiu       $t8, $t8, 0x540
	.word	0x01CDC821	# addu        $t9, $t6, $t5
	.word	0x03382821	# addu        $a1, $t9, $t8
	jal	util_copy_bytes_b
	.word	0x24060070	# addiu       $a2, $zero, 0x70
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x8E73BDDC	# lw          $s3, -0x4224($s3)
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x00137880	# sll         $t7, $s3, 2
	.word	0x01F37823	# subu        $t7, $t7, $s3
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01F37823	# subu        $t7, $t7, $s3
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01F37823	# subu        $t7, $t7, $s3
	.word	0x8DCEC110	# lw          $t6, -0x3EF0($t6)
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01F37821	# addu        $t7, $t7, $s3
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x000E68C0	# sll         $t5, $t6, 3
	.word	0x01F37821	# addu        $t7, $t7, $s3
	.word	0x01AE6823	# subu        $t5, $t5, $t6
	.word	0x8E830000	# lw          $v1, 0x0($s4)
	.word	0x8E860008	# lw          $a2, 0x8($s4)
	.word	0x8E88000C	# lw          $t0, 0xC($s4)
	.word	0x000D6900	# sll         $t5, $t5, 4
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x8E870004	# lw          $a3, 0x4($s4)
	.word	0x271805B0	# addiu       $t8, $t8, 0x5B0
	.word	0x01EDC821	# addu        $t9, $t7, $t5
	.word	0x03381021	# addu        $v0, $t9, $t8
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
	.word	0x308400FF	# andi        $a0, $a0, 0xFF
	.word	0x30A500FF	# andi        $a1, $a1, 0xFF
	.word	0x310300FF	# andi        $v1, $t0, 0xFF
	.word	0xA049FF55	# sb          $t1, -0xAB($v0)
	.word	0xA049FF5D	# sb          $t1, -0xA3($v0)
	.word	0xA043FFB5	# sb          $v1, -0x4B($v0)
	.word	0xA043FFBD	# sb          $v1, -0x43($v0)
	.word	0xA045FFC5	# sb          $a1, -0x3B($v0)
	.word	0xA045FFCD	# sb          $a1, -0x33($v0)
	.word	0xA044FFBC	# sb          $a0, -0x44($v0)
	.word	0xA044FFCC	# sb          $a0, -0x34($v0)
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x8FB40030	# lw          $s4, 0x30($sp)
	.word	0x8FB3002C	# lw          $s3, 0x2C($sp)
	.word	0x8FB20028	# lw          $s2, 0x28($sp)
	.word	0x8FB10024	# lw          $s1, 0x24($sp)
	.word	0x8FB00020	# lw          $s0, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD00A0	# addiu       $sp, $sp, 0xA0
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.end	mc_select_entry
	.set	reorder
