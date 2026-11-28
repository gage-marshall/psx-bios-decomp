/*
 * RotMatrixZ: NON_MATCHING in src/shell/libgte/regmat.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	RotMatrixZ 2
RotMatrixZ:
	.frame	$sp, 0, $31
	.word	0x27BDFFD8	# addiu       $sp, $sp, -0x28
	.word	0xAFA40028	# sw          $a0, 0x28($sp)
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x87A40028	# lh          $a0, 0x28($sp)
	jal	rcos
	.word	0xAFA5002C	# sw          $a1, 0x2C($sp)
	.word	0x8FA5002C	# lw          $a1, 0x2C($sp)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x87A40028	# lh          $a0, 0x28($sp)
	jal	rsin
	.word	0xAFA30024	# sw          $v1, 0x24($sp)
	.word	0x8FA5002C	# lw          $a1, 0x2C($sp)
	.word	0x8FA30024	# lw          $v1, 0x24($sp)
	.word	0x84A40000	# lh          $a0, 0x0($a1)
	.word	0x84A60006	# lh          $a2, 0x6($a1)
	.word	0x00640019	# multu       $v1, $a0
	.word	0x84A70002	# lh          $a3, 0x2($a1)
	.word	0x84A80008	# lh          $t0, 0x8($a1)
	.word	0x84A90004	# lh          $t1, 0x4($a1)
	.word	0x84AA000A	# lh          $t2, 0xA($a1)
	.word	0x00007012	# mflo        $t6
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00460019	# multu       $v0, $a2
	.word	0x00007812	# mflo        $t7
	.word	0x01CF5823	# subu        $t3, $t6, $t7
	.word	0x000B5B03	# sra         $t3, $t3, 12
	.word	0x00670019	# multu       $v1, $a3
	.word	0x000B5C00	# sll         $t3, $t3, 16
	.word	0x000B5C03	# sra         $t3, $t3, 16
	.word	0xA4AB0000	# sh          $t3, 0x0($a1)
	.word	0x0000C012	# mflo        $t8
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00480019	# multu       $v0, $t0
	.word	0x0000C812	# mflo        $t9
	.word	0x03196023	# subu        $t4, $t8, $t9
	.word	0x000C6303	# sra         $t4, $t4, 12
	.word	0x00690019	# multu       $v1, $t1
	.word	0x000C6400	# sll         $t4, $t4, 16
	.word	0x000C6403	# sra         $t4, $t4, 16
	.word	0xA4AC0002	# sh          $t4, 0x2($a1)
	.word	0x00007012	# mflo        $t6
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x004A0019	# multu       $v0, $t2
	.word	0x00007812	# mflo        $t7
	.word	0x01CF6823	# subu        $t5, $t6, $t7
	.word	0x000D6B03	# sra         $t5, $t5, 12
	.word	0x00440019	# multu       $v0, $a0
	.word	0x000D6C00	# sll         $t5, $t5, 16
	.word	0x000D6C03	# sra         $t5, $t5, 16
	.word	0xA4AD0004	# sh          $t5, 0x4($a1)
	.word	0x0000C012	# mflo        $t8
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00660019	# multu       $v1, $a2
	.word	0x0000C812	# mflo        $t9
	.word	0x03197021	# addu        $t6, $t8, $t9
	.word	0x000E7B03	# sra         $t7, $t6, 12
	.word	0x00470019	# multu       $v0, $a3
	.word	0xA4AF0006	# sh          $t7, 0x6($a1)
	.word	0x0000C012	# mflo        $t8
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00680019	# multu       $v1, $t0
	.word	0x0000C812	# mflo        $t9
	.word	0x03197021	# addu        $t6, $t8, $t9
	.word	0x000E7B03	# sra         $t7, $t6, 12
	.word	0x00490019	# multu       $v0, $t1
	.word	0xA4AF0008	# sh          $t7, 0x8($a1)
	.word	0x00A01021	# addu        $v0, $a1, $zero
	.word	0x0000C012	# mflo        $t8
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x006A0019	# multu       $v1, $t2
	.word	0x0000C812	# mflo        $t9
	.word	0x03197021	# addu        $t6, $t8, $t9
	.word	0x000E7B03	# sra         $t7, $t6, 12
	.word	0xA4AF000A	# sh          $t7, 0xA($a1)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0028	# addiu       $sp, $sp, 0x28
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	RotMatrixZ
	.set	reorder
