/*
 * mc_upload_icons: NON_MATCHING in src/shell/memcard.c; its words as the ROM has them (v41).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	mc_upload_icons 2
mc_upload_icons:
	.frame	$sp, 0, $31
	.word	0x27BDFF08	# addiu       $sp, $sp, -0xF8
	.word	0xAFA400F8	# sw          $a0, 0xF8($sp)
	.word	0xAFA60100	# sw          $a2, 0x100($sp)
	.word	0xAFB50040	# sw          $s5, 0x40($sp)
	.word	0x8FA40100	# lw          $a0, 0x100($sp)
	.word	0xAFBF0044	# sw          $ra, 0x44($sp)
	.word	0x00E0A821	# addu        $s5, $a3, $zero
	.word	0xAFA500FC	# sw          $a1, 0xFC($sp)
	.word	0x27AE00D4	# addiu       $t6, $sp, 0xD4
	.word	0x27AF00CC	# addiu       $t7, $sp, 0xCC
	.word	0xAFAF0014	# sw          $t7, 0x14($sp)
	.word	0xAFAE0010	# sw          $t6, 0x10($sp)
	.word	0x24050010	# addiu       $a1, $zero, 0x10
	.word	0x24070001	# addiu       $a3, $zero, 0x1
	.word	0x24060010	# addiu       $a2, $zero, 0x10
	jal	vram_alloc_rects
	.word	0x00042080	# sll         $a0, $a0, 2
	.word	0x104000CE	# beqz        $v0, . + 4 + (0xCE << 2)
	.word	0x8FBF0044	# lw          $ra, 0x44($sp)
	.word	0xAFB10074	# sw          $s1, 0x74($sp)
	jal	vram_mark_pixel_rect
	.word	0x27A400D4	# addiu       $a0, $sp, 0xD4
	.word	0x87B800D4	# lh          $t8, 0xD4($sp)
	.word	0x87B900D6	# lh          $t9, 0xD6($sp)
	.word	0xAFB800E8	# sw          $t8, 0xE8($sp)
	.word	0x27A400CC	# addiu       $a0, $sp, 0xCC
	jal	vram_mark_clut_rect
	.word	0xAFB900E4	# sw          $t9, 0xE4($sp)
	.word	0x87AA00CC	# lh          $t2, 0xCC($sp)
	.word	0x87AB00CE	# lh          $t3, 0xCE($sp)
	.word	0x8FA600E8	# lw          $a2, 0xE8($sp)
	.word	0x8FA700E4	# lw          $a3, 0xE4($sp)
	.word	0xAFAA00E0	# sw          $t2, 0xE0($sp)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x00002821	# addu        $a1, $zero, $zero
	jal	GetTPage
	.word	0xAFAB00DC	# sw          $t3, 0xDC($sp)
	jal	gfx_get_hires_flag
	.word	0x00000000	# nop
	.word	0x8FA200E4	# lw          $v0, 0xE4($sp)
	.word	0x8FA300E8	# lw          $v1, 0xE8($sp)
	.word	0x8FAE0100	# lw          $t6, 0x100($sp)
	.word	0xA7A200C6	# sh          $v0, 0xC6($sp)
	.word	0x240C0004	# addiu       $t4, $zero, 0x4
	.word	0x240D0010	# addiu       $t5, $zero, 0x10
	.word	0xA7AC00C8	# sh          $t4, 0xC8($sp)
	.word	0xA7AD00CA	# sh          $t5, 0xCA($sp)
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x19C00098	# blez        $t6, . + 4 + (0x98 << 2)
	.word	0xA7A300C4	# sh          $v1, 0xC4($sp)
	.word	0x8FA600F8	# lw          $a2, 0xF8($sp)
	.word	0xAFB70058	# sw          $s7, 0x58($sp)
	.word	0x00066880	# sll         $t5, $a2, 2
	.word	0x01A66821	# addu        $t5, $t5, $a2
	.word	0xAFBE0054	# sw          $fp, 0x54($sp)
	.word	0x000D6900	# sll         $t5, $t5, 4
	.word	0x8FB900FC	# lw          $t9, 0xFC($sp)
	.word	0x01A66823	# subu        $t5, $t5, $a2
	.word	0xAFB0006C	# sw          $s0, 0x6C($sp)
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x001570C0	# sll         $t6, $s5, 3
	.word	0x01D57023	# subu        $t6, $t6, $s5
	.word	0x01A66823	# subu        $t5, $t5, $a2
	.word	0x0006C100	# sll         $t8, $a2, 4
	.word	0x00195240	# sll         $t2, $t9, 9
	.word	0xAFB20068	# sw          $s2, 0x68($sp)
	.word	0x3C198012	# lui         $t9, 0x8012
	.word	0x000D6900	# sll         $t5, $t5, 4
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x0306C023	# subu        $t8, $t8, $a2
	.word	0xAFB30064	# sw          $s3, 0x64($sp)
	.word	0x0018C240	# sll         $t8, $t8, 9
	.word	0x27394850	# addiu       $t9, $t9, 0x4850
	.word	0x3C0C8009	# lui         $t4, 0x8009
	.word	0xAFB40060	# sw          $s4, 0x60($sp)
	.word	0x258CB108	# addiu       $t4, $t4, -0x4EF8
	.word	0x030A5821	# addu        $t3, $t8, $t2
	.word	0xAFB6005C	# sw          $s6, 0x5C($sp)
	.word	0x24160010	# addiu       $s6, $zero, 0x10
	.word	0x016C9021	# addu        $s2, $t3, $t4
	.word	0x0000A021	# addu        $s4, $zero, $zero
	.word	0x24150001	# addiu       $s5, $zero, 0x1
	.word	0x04610004	# bgez        $v1, . + 4 + (0x4 << 2)
	.word	0x306F003F	# andi        $t7, $v1, 0x3F
	.word	0x11E00002	# beqz        $t7, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x25EFFFC0	# addiu       $t7, $t7, -0x40
	.word	0xAFAF0098	# sw          $t7, 0x98($sp)
	.word	0x01AE7821	# addu        $t7, $t5, $t6
	.word	0x01F98021	# addu        $s0, $t7, $t9
	.word	0x26130018	# addiu       $s3, $s0, 0x18
	.word	0x04410004	# bgez        $v0, . + 4 + (0x4 << 2)
	.word	0x305700FF	# andi        $s7, $v0, 0xFF
	.word	0x12E00002	# beqz        $s7, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x26F7FF00	# addiu       $s7, $s7, -0x100
	.word	0x32F700FF	# andi        $s7, $s7, 0xFF
	.word	0x04410004	# bgez        $v0, . + 4 + (0x4 << 2)
	.word	0x305E00FF	# andi        $fp, $v0, 0xFF
	.word	0x13C00002	# beqz        $fp, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x27DEFF00	# addiu       $fp, $fp, -0x100
	.word	0x27DE000F	# addiu       $fp, $fp, 0xF
	.word	0x33DE00FF	# andi        $fp, $fp, 0xFF
	.word	0x27A400C4	# addiu       $a0, $sp, 0xC4
	jal	LoadImage
	.word	0x02402821	# addu        $a1, $s2, $zero
	.word	0xA6150000	# sh          $s5, 0x0($s0)
	jal	SetPolyFT4
	.word	0x02602021	# addu        $a0, $s3, $zero
	.word	0xA6000042	# sh          $zero, 0x42($s0)
	.word	0xA6000044	# sh          $zero, 0x44($s0)
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x24050020	# addiu       $a1, $zero, 0x20
	jal	spr_set_size
	.word	0x24060020	# addiu       $a2, $zero, 0x20
	.word	0x8FA600E8	# lw          $a2, 0xE8($sp)
	.word	0x8FA700E4	# lw          $a3, 0xE4($sp)
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	GetTPage
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0xA6020040	# sh          $v0, 0x40($s0)
	.word	0xA6000020	# sh          $zero, 0x20($s0)
	.word	0xA6000022	# sh          $zero, 0x22($s0)
	.word	0xA600002A	# sh          $zero, 0x2A($s0)
	.word	0xA6000030	# sh          $zero, 0x30($s0)
	.word	0x86040046	# lh          $a0, 0x46($s0)
	.word	0x86050048	# lh          $a1, 0x48($s0)
	.word	0xA6040038	# sh          $a0, 0x38($s0)
	.word	0xA605003A	# sh          $a1, 0x3A($s0)
	.word	0x86180040	# lh          $t8, 0x40($s0)
	.word	0x00043400	# sll         $a2, $a0, 16
	.word	0x00053C00	# sll         $a3, $a1, 16
	.word	0xA618002E	# sh          $t8, 0x2E($s0)
	.word	0x00073C03	# sra         $a3, $a3, 16
	.word	0x00063403	# sra         $a2, $a2, 16
	.word	0xA6060028	# sh          $a2, 0x28($s0)
	.word	0xA6070032	# sh          $a3, 0x32($s0)
	.word	0x8FAA0098	# lw          $t2, 0x98($sp)
	.word	0xA21E003D	# sb          $fp, 0x3D($s0)
	.word	0x01541821	# addu        $v1, $t2, $s4
	.word	0xA21E0035	# sb          $fp, 0x35($s0)
	.word	0x2469000F	# addiu       $t1, $v1, 0xF
	.word	0x312900FF	# andi        $t1, $t1, 0xFF
	.word	0x00604021	# addu        $t0, $v1, $zero
	.word	0xA2080024	# sb          $t0, 0x24($s0)
	.word	0x310B00FF	# andi        $t3, $t0, 0xFF
	.word	0xA20B0034	# sb          $t3, 0x34($s0)
	.word	0xA209002C	# sb          $t1, 0x2C($s0)
	.word	0xA209003C	# sb          $t1, 0x3C($s0)
	.word	0xA217002D	# sb          $s7, 0x2D($s0)
	.word	0xA2170025	# sb          $s7, 0x25($s0)
	.word	0x8FA500DC	# lw          $a1, 0xDC($sp)
	.word	0x8FA400E0	# lw          $a0, 0xE0($sp)
	jal	GetClut
	.word	0x00000000	# nop
	.word	0xA6020026	# sh          $v0, 0x26($s0)
	.word	0x8FAC00E8	# lw          $t4, 0xE8($sp)
	.word	0x240E0004	# addiu       $t6, $zero, 0x4
	.word	0xA60C0052	# sh          $t4, 0x52($s0)
	.word	0x8FAD00E4	# lw          $t5, 0xE4($sp)
	.word	0xA60E0056	# sh          $t6, 0x56($s0)
	.word	0xA6160058	# sh          $s6, 0x58($s0)
	.word	0xA60D0054	# sh          $t5, 0x54($s0)
	.word	0x8FAF00E0	# lw          $t7, 0xE0($sp)
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0xA60F004A	# sh          $t7, 0x4A($s0)
	.word	0x8FB900DC	# lw          $t9, 0xDC($sp)
	.word	0xA616004E	# sh          $s6, 0x4E($s0)
	.word	0xA6150050	# sh          $s5, 0x50($s0)
	.word	0x24050080	# addiu       $a1, $zero, 0x80
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x24070080	# addiu       $a3, $zero, 0x80
	jal	spr_set_color
	.word	0xA619004C	# sh          $t9, 0x4C($s0)
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	spr_set_depth
	.word	0x24050203	# addiu       $a1, $zero, 0x203
	.word	0x87B800C4	# lh          $t8, 0xC4($sp)
	.word	0x8FAB0100	# lw          $t3, 0x100($sp)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x270A0004	# addiu       $t2, $t8, 0x4
	.word	0xA7AA00C4	# sh          $t2, 0xC4($sp)
	.word	0x26520080	# addiu       $s2, $s2, 0x80
	.word	0x26100070	# addiu       $s0, $s0, 0x70
	.word	0x26730070	# addiu       $s3, $s3, 0x70
	.word	0x122B0006	# beq         $s1, $t3, . + 4 + (0x6 << 2)
	.word	0x26940010	# addiu       $s4, $s4, 0x10
	.word	0x8FA600F8	# lw          $a2, 0xF8($sp)
	.word	0x8FA300E8	# lw          $v1, 0xE8($sp)
	.word	0x8FA200E4	# lw          $v0, 0xE4($sp)
	.word	0x1000FFA9	# b           . + 4 + (-0x57 << 2)
	.word	0x27A400C4	# addiu       $a0, $sp, 0xC4
	.word	0x8FB0006C	# lw          $s0, 0x6C($sp)
	.word	0x8FB20068	# lw          $s2, 0x68($sp)
	.word	0x8FB30064	# lw          $s3, 0x64($sp)
	.word	0x8FB40060	# lw          $s4, 0x60($sp)
	.word	0x8FB6005C	# lw          $s6, 0x5C($sp)
	.word	0x8FB70058	# lw          $s7, 0x58($sp)
	.word	0x8FBE0054	# lw          $fp, 0x54($sp)
	.word	0x00000000	# nop
	.word	0x8FB900F8	# lw          $t9, 0xF8($sp)
	.word	0x8FAD00DC	# lw          $t5, 0xDC($sp)
	.word	0x8FAC00E0	# lw          $t4, 0xE0($sp)
	.word	0x8FAA00FC	# lw          $t2, 0xFC($sp)
	.word	0x0019C100	# sll         $t8, $t9, 4
	.word	0x0319C023	# subu        $t8, $t8, $t9
	.word	0xA7AD00C6	# sh          $t5, 0xC6($sp)
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x0018C240	# sll         $t8, $t8, 9
	.word	0xA7AC00C4	# sh          $t4, 0xC4($sp)
	.word	0x000A5A40	# sll         $t3, $t2, 9
	.word	0x240E0010	# addiu       $t6, $zero, 0x10
	.word	0x240F0001	# addiu       $t7, $zero, 0x1
	.word	0x030B6021	# addu        $t4, $t8, $t3
	.word	0x25ADB0E8	# addiu       $t5, $t5, -0x4F18
	.word	0xA7AE00C8	# sh          $t6, 0xC8($sp)
	.word	0xA7AF00CA	# sh          $t7, 0xCA($sp)
	.word	0x018D2821	# addu        $a1, $t4, $t5
	jal	LoadImage
	.word	0x27A400C4	# addiu       $a0, $sp, 0xC4
	.word	0x8FB10074	# lw          $s1, 0x74($sp)
	.word	0x00000000	# nop
	.word	0x8FBF0044	# lw          $ra, 0x44($sp)
	.word	0x8FB50040	# lw          $s5, 0x40($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD00F8	# addiu       $sp, $sp, 0xF8
	.end	mc_upload_icons
	.set	reorder
