/*
 * cdp_get_program_seconds: NON_MATCHING in src/shell/cdplayer.c; its words as the ROM has them (us20).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_get_program_seconds 2
cdp_get_program_seconds:
	.frame	$sp, 0, $31
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C429934	# lw          $v0, -0x66CC($v0)
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.end	cdp_get_program_seconds
	.set	reorder
