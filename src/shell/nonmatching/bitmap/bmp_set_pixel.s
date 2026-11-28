/*
 * bmp_set_pixel: NON_MATCHING in src/shell/bitmap.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	bmp_set_pixel 2
bmp_set_pixel:
	.frame	$sp, 0, $31
	.word	0x00052C00	# sll         $a1, $a1, 16
	.word	0x00052C03	# sra         $a1, $a1, 16
	.word	0x00063400	# sll         $a2, $a2, 16
	.word	0x00063403	# sra         $a2, $a2, 16
	.word	0x04A00036	# bltz        $a1, . + 4 + (0x36 << 2)
	.word	0x00E05821	# addu        $t3, $a3, $zero
	.word	0x04C00034	# bltz        $a2, . + 4 + (0x34 << 2)
	.word	0x00000000	# nop
	.word	0x848E0000	# lh          $t6, 0x0($a0)
	.word	0x00000000	# nop
	.word	0x00AE082A	# slt         $at, $a1, $t6
	.word	0x1020002F	# beqz        $at, . + 4 + (0x2F << 2)
	.word	0x00000000	# nop
	.word	0x848F0002	# lh          $t7, 0x2($a0)
	.word	0x00000000	# nop
	.word	0x00CF082A	# slt         $at, $a2, $t7
	.word	0x1020002A	# beqz        $at, . + 4 + (0x2A << 2)
	.word	0x00000000	# nop
	.word	0x84870006	# lh          $a3, 0x6($a0)
	.word	0x24180020	# addiu       $t8, $zero, 0x20
	.word	0x0307001B	# divu        $zero, $t8, $a3
	.word	0x00A01821	# addu        $v1, $a1, $zero
	.word	0x24190020	# addiu       $t9, $zero, 0x20
	.word	0x03275023	# subu        $t2, $t9, $a3
	.word	0x84990004	# lh          $t9, 0x4($a0)
	.word	0x240DFFFF	# addiu       $t5, $zero, -0x1
	.word	0x014D7004	# sllv        $t6, $t5, $t2
	.word	0x8C98000C	# lw          $t8, 0xC($a0)
	.word	0x00004012	# mflo        $t0
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x0068001B	# divu        $zero, $v1, $t0
	.word	0x00001010	# mfhi        $v0
	.word	0x01427823	# subu        $t7, $t2, $v0
	.word	0x004E4806	# srlv        $t1, $t6, $v0
	.word	0x03260019	# multu       $t9, $a2
	.word	0x01EB5804	# sllv        $t3, $t3, $t7
	.word	0x00006812	# mflo        $t5
	.word	0x000D7080	# sll         $t6, $t5, 2
	.word	0x030E6021	# addu        $t4, $t8, $t6
	.word	0x0068001B	# divu        $zero, $v1, $t0
	.word	0x0120C027	# not         $t8, $t1
	.word	0x00007812	# mflo        $t7
	.word	0x000FC880	# sll         $t9, $t7, 2
	.word	0x01996021	# addu        $t4, $t4, $t9
	.word	0x8D8D0000	# lw          $t5, 0x0($t4)
	.word	0x00000000	# nop
	.word	0x01B87024	# and         $t6, $t5, $t8
	.word	0x01CB7825	# or          $t7, $t6, $t3
	.word	0xAD8F0000	# sw          $t7, 0x0($t4)
	.word	0x14E00002	# bnez        $a3, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x15000002	# bnez        $t0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x15000002	# bnez        $t0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	bmp_set_pixel
	.set	reorder
