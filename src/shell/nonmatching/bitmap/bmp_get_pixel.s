/*
 * bmp_get_pixel: NON_MATCHING in src/shell/bitmap.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	bmp_get_pixel 2
bmp_get_pixel:
	.frame	$sp, 0, $31
	.word	0x00052C00	# sll         $a1, $a1, 16
	.word	0x00052C03	# sra         $a1, $a1, 16
	.word	0x00063400	# sll         $a2, $a2, 16
	.word	0x04A0000D	# bltz        $a1, . + 4 + (0xD << 2)
	.word	0x00063403	# sra         $a2, $a2, 16
	.word	0x04C0000B	# bltz        $a2, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x848E0000	# lh          $t6, 0x0($a0)
	.word	0x00000000	# nop
	.word	0x00AE082A	# slt         $at, $a1, $t6
	.word	0x10200006	# beqz        $at, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x848F0002	# lh          $t7, 0x2($a0)
	.word	0x00000000	# nop
	.word	0x00CF082A	# slt         $at, $a2, $t7
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x03E00008	# jr          $ra
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x84880006	# lh          $t0, 0x6($a0)
	.word	0x24180020	# addiu       $t8, $zero, 0x20
	.word	0x0308001B	# divu        $zero, $t8, $t0
	.word	0x00A03821	# addu        $a3, $a1, $zero
	.word	0x84980004	# lh          $t8, 0x4($a0)
	.word	0x24190020	# addiu       $t9, $zero, 0x20
	.word	0x03285823	# subu        $t3, $t9, $t0
	.word	0x240DFFFF	# addiu       $t5, $zero, -0x1
	.word	0x016D7004	# sllv        $t6, $t5, $t3
	.word	0x8C8F000C	# lw          $t7, 0xC($a0)
	.word	0x00004812	# mflo        $t1
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00E9001B	# divu        $zero, $a3, $t1
	.word	0x00001810	# mfhi        $v1
	.word	0x006E5006	# srlv        $t2, $t6, $v1
	.word	0x00000000	# nop
	.word	0x03060019	# multu       $t8, $a2
	.word	0x0000C812	# mflo        $t9
	.word	0x00196880	# sll         $t5, $t9, 2
	.word	0x01ED6021	# addu        $t4, $t7, $t5
	.word	0x00E9001B	# divu        $zero, $a3, $t1
	.word	0x01636823	# subu        $t5, $t3, $v1
	.word	0x00007012	# mflo        $t6
	.word	0x000EC080	# sll         $t8, $t6, 2
	.word	0x01986021	# addu        $t4, $t4, $t8
	.word	0x8D990000	# lw          $t9, 0x0($t4)
	.word	0x00000000	# nop
	.word	0x032A7824	# and         $t7, $t9, $t2
	.word	0x01AF1006	# srlv        $v0, $t7, $t5
	.word	0x15000002	# bnez        $t0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x15200002	# bnez        $t1, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x15200002	# bnez        $t1, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	bmp_get_pixel
	.set	reorder
