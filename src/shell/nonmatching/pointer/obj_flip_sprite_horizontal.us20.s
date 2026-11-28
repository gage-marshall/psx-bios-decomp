/*
 * obj_flip_sprite_horizontal: NON_MATCHING in src/shell/pointer.c; its words as the ROM has them (us20).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	obj_flip_sprite_horizontal 2
obj_flip_sprite_horizontal:
	.frame	$sp, 0, $31
	.word	0x908E002C	# lbu         $t6, 0x2C($a0)
	.word	0x9082002D	# lbu         $v0, 0x2D($a0)
	.word	0xA08E0024	# sb          $t6, 0x24($a0)
	.word	0xA0820025	# sb          $v0, 0x25($a0)
	.word	0x9086003C	# lbu         $a2, 0x3C($a0)
	.word	0x9087003D	# lbu         $a3, 0x3D($a0)
	.word	0xA0860034	# sb          $a2, 0x34($a0)
	.word	0xA0870035	# sb          $a3, 0x35($a0)
	.word	0x90890035	# lbu         $t1, 0x35($a0)
	.word	0x90880034	# lbu         $t0, 0x34($a0)
	.word	0x90850025	# lbu         $a1, 0x25($a0)
	.word	0x90830024	# lbu         $v1, 0x24($a0)
	.word	0xA089003D	# sb          $t1, 0x3D($a0)
	.word	0xA088003C	# sb          $t0, 0x3C($a0)
	.word	0xA085002D	# sb          $a1, 0x2D($a0)
	.word	0x03E00008	# jr          $ra
	.word	0xA083002C	# sb          $v1, 0x2C($a0)
	.end	obj_flip_sprite_horizontal
	.set	reorder
