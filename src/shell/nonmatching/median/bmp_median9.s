/*
 * bmp_median9: NON_MATCHING in src/shell/median.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	bmp_median9 2
bmp_median9:
	.frame	$sp, 0, $31
	.word	0x8C820000	# lw          $v0, 0x0($a0)
	.word	0x8CAA0000	# lw          $t2, 0x0($a1)
	.word	0x24840004	# addiu       $a0, $a0, 0x4
	.word	0x8C830000	# lw          $v1, 0x0($a0)
	.word	0x8C870004	# lw          $a3, 0x4($a0)
	.word	0x24A50004	# addiu       $a1, $a1, 0x4
	.word	0x8CA90000	# lw          $t1, 0x0($a1)
	.word	0x8CA80004	# lw          $t0, 0x4($a1)
	.word	0x01426023	# subu        $t4, $t2, $v0
	.word	0x24840004	# addiu       $a0, $a0, 0x4
	.word	0x24A50004	# addiu       $a1, $a1, 0x4
	.word	0x05810003	# bgez        $t4, . + 4 + (0x3 << 2)
	.word	0x01805821	# addu        $t3, $t4, $zero
	.word	0x004B1021	# addu        $v0, $v0, $t3
	.word	0x014B5023	# subu        $t2, $t2, $t3
	.word	0x01232823	# subu        $a1, $t1, $v1
	.word	0x04A10003	# bgez        $a1, . + 4 + (0x3 << 2)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	.word	0x00641821	# addu        $v1, $v1, $a0
	.word	0x01244823	# subu        $t1, $t1, $a0
	.word	0x01072823	# subu        $a1, $t0, $a3
	.word	0x04A10003	# bgez        $a1, . + 4 + (0x3 << 2)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	.word	0x00E43821	# addu        $a3, $a3, $a0
	.word	0x01044023	# subu        $t0, $t0, $a0
	.word	0x00622823	# subu        $a1, $v1, $v0
	.word	0x04A10003	# bgez        $a1, . + 4 + (0x3 << 2)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	.word	0x00441021	# addu        $v0, $v0, $a0
	.word	0x00641823	# subu        $v1, $v1, $a0
	.word	0x00E22823	# subu        $a1, $a3, $v0
	.word	0x04A10002	# bgez        $a1, . + 4 + (0x2 << 2)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	.word	0x00E43823	# subu        $a3, $a3, $a0
	.word	0x01092023	# subu        $a0, $t0, $t1
	.word	0x04810003	# bgez        $a0, . + 4 + (0x3 << 2)
	.word	0x00801021	# addu        $v0, $a0, $zero
	.word	0x01224821	# addu        $t1, $t1, $v0
	.word	0x01024023	# subu        $t0, $t0, $v0
	.word	0x010A2023	# subu        $a0, $t0, $t2
	.word	0x04810002	# bgez        $a0, . + 4 + (0x2 << 2)
	.word	0x00801021	# addu        $v0, $a0, $zero
	.word	0x01425021	# addu        $t2, $t2, $v0
	.word	0x8CC20000	# lw          $v0, 0x0($a2)
	.word	0x24C60004	# addiu       $a2, $a2, 0x4
	.word	0x00622823	# subu        $a1, $v1, $v0
	.word	0x04A10003	# bgez        $a1, . + 4 + (0x3 << 2)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	.word	0x00441021	# addu        $v0, $v0, $a0
	.word	0x00641823	# subu        $v1, $v1, $a0
	.word	0x01474023	# subu        $t0, $t2, $a3
	.word	0x05010003	# bgez        $t0, . + 4 + (0x3 << 2)
	.word	0x01002021	# addu        $a0, $t0, $zero
	.word	0x00E43821	# addu        $a3, $a3, $a0
	.word	0x01445023	# subu        $t2, $t2, $a0
	.word	0x00E22823	# subu        $a1, $a3, $v0
	.word	0x04A10003	# bgez        $a1, . + 4 + (0x3 << 2)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	.word	0x00441021	# addu        $v0, $v0, $a0
	.word	0x00E43823	# subu        $a3, $a3, $a0
	.word	0x01222823	# subu        $a1, $t1, $v0
	.word	0x04A10002	# bgez        $a1, . + 4 + (0x2 << 2)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	.word	0x01244823	# subu        $t1, $t1, $a0
	.word	0x012A2023	# subu        $a0, $t1, $t2
	.word	0x04810003	# bgez        $a0, . + 4 + (0x3 << 2)
	.word	0x00801021	# addu        $v0, $a0, $zero
	.word	0x01425021	# addu        $t2, $t2, $v0
	.word	0x01224823	# subu        $t1, $t1, $v0
	.word	0x01232823	# subu        $a1, $t1, $v1
	.word	0x00A01021	# addu        $v0, $a1, $zero
	.word	0x04A10002	# bgez        $a1, . + 4 + (0x2 << 2)
	.word	0x01474023	# subu        $t0, $t2, $a3
	.word	0x00621821	# addu        $v1, $v1, $v0
	.word	0x8CC20000	# lw          $v0, 0x0($a2)
	.word	0x24C60004	# addiu       $a2, $a2, 0x4
	.word	0x00622823	# subu        $a1, $v1, $v0
	.word	0x04A10003	# bgez        $a1, . + 4 + (0x3 << 2)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	.word	0x00441021	# addu        $v0, $v0, $a0
	.word	0x00641823	# subu        $v1, $v1, $a0
	.word	0x05010003	# bgez        $t0, . + 4 + (0x3 << 2)
	.word	0x01002021	# addu        $a0, $t0, $zero
	.word	0x00E43821	# addu        $a3, $a3, $a0
	.word	0x01445023	# subu        $t2, $t2, $a0
	.word	0x00E22823	# subu        $a1, $a3, $v0
	.word	0x04A10002	# bgez        $a1, . + 4 + (0x2 << 2)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	.word	0x00E43823	# subu        $a3, $a3, $a0
	.word	0x01432023	# subu        $a0, $t2, $v1
	.word	0x04810002	# bgez        $a0, . + 4 + (0x2 << 2)
	.word	0x00801021	# addu        $v0, $a0, $zero
	.word	0x00621821	# addu        $v1, $v1, $v0
	.word	0x8CC20000	# lw          $v0, 0x0($a2)
	.word	0x00E32823	# subu        $a1, $a3, $v1
	.word	0x04A10003	# bgez        $a1, . + 4 + (0x3 << 2)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	.word	0x00641821	# addu        $v1, $v1, $a0
	.word	0x00E43823	# subu        $a3, $a3, $a0
	.word	0x00E22823	# subu        $a1, $a3, $v0
	.word	0x04A10002	# bgez        $a1, . + 4 + (0x2 << 2)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	.word	0x00441021	# addu        $v0, $v0, $a0
	.word	0x00622823	# subu        $a1, $v1, $v0
	.word	0x04A10002	# bgez        $a1, . + 4 + (0x2 << 2)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	.word	0x00641823	# subu        $v1, $v1, $a0
	.word	0x03E00008	# jr          $ra
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0x00000000	# nop
	.end	bmp_median9
	.set	reorder
