/*
 * ptr_poll_input: NON_MATCHING in src/shell/pointer.c; its words as the ROM has them (eu20).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	ptr_poll_input 2
ptr_poll_input:
	.frame	$sp, 0, $31
	.word	0x27BDFFB8	# addiu       $sp, $sp, -0x48
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFA40048	# sw          $a0, 0x48($sp)
	.word	0xAFA5004C	# sw          $a1, 0x4C($sp)
	.word	0xAFA60050	# sw          $a2, 0x50($sp)
	.word	0x27A60040	# addiu       $a2, $sp, 0x40
	.word	0x27A50044	# addiu       $a1, $sp, 0x44
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	ptr_read_pad
	.word	0x27A70034	# addiu       $a3, $sp, 0x34
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410008	# bne         $v0, $at, . + 4 + (0x8 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x27A50044	# addiu       $a1, $sp, 0x44
	.word	0x27A60040	# addiu       $a2, $sp, 0x40
	jal	ptr_read_pad
	.word	0x27A70034	# addiu       $a3, $sp, 0x34
	.word	0x10000001	# b           . + 4 + (0x1 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x3C0E8007	# lui         $t6, 0x8007
	.word	0x8DCE7564	# lw          $t6, 0x7564($t6)
	.word	0x00000000	# nop
	.word	0x15C0001A	# bnez        $t6, . + 4 + (0x1A << 2)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x3C0F8006	# lui         $t7, 0x8006
	.word	0x3C198006	# lui         $t9, 0x8006
	.word	0x8F3945B4	# lw          $t9, 0x45B4($t9)
	.word	0x8DEF45B0	# lw          $t7, 0x45B0($t7)
	.word	0x8FB80044	# lw          $t8, 0x44($sp)
	.word	0x8FA80040	# lw          $t0, 0x40($sp)
	.word	0xAFA3002C	# sw          $v1, 0x2C($sp)
	.word	0x01F82021	# addu        $a0, $t7, $t8
	jal	ptr_set_position
	.word	0x03282821	# addu        $a1, $t9, $t0
	.word	0x3C098006	# lui         $t1, 0x8006
	.word	0x8D2945B0	# lw          $t1, 0x45B0($t1)
	.word	0x8FAA0048	# lw          $t2, 0x48($sp)
	.word	0x8FA3002C	# lw          $v1, 0x2C($sp)
	.word	0xAD490000	# sw          $t1, 0x0($t2)
	.word	0x3C0B8006	# lui         $t3, 0x8006
	.word	0x8D6B45B4	# lw          $t3, 0x45B4($t3)
	.word	0x8FAC004C	# lw          $t4, 0x4C($sp)
	.word	0x00000000	# nop
	.word	0xAD8B0000	# sw          $t3, 0x0($t4)
	.word	0x8FAE0050	# lw          $t6, 0x50($sp)
	.word	0x8FAD0034	# lw          $t5, 0x34($sp)
	.word	0x00000000	# nop
	.word	0xADCD0000	# sw          $t5, 0x0($t6)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x27BD0048	# addiu       $sp, $sp, 0x48
	.word	0x03E00008	# jr          $ra
	.word	0x00601021	# addu        $v0, $v1, $zero
	.end	ptr_poll_input
	.set	reorder
