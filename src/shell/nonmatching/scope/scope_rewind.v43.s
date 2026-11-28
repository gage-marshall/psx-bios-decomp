/*
 * scope_rewind: NON_MATCHING in src/shell/scope.c; its words as the ROM has them (v43).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	scope_rewind 2
scope_rewind:
	.frame	$sp, 0, $31
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC20471C	# sw          $zero, 0x471C($at)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x240E00AC	# addiu       $t6, $zero, 0xAC
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0xAC2E4738	# sw          $t6, 0x4738($at)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x8C844950	# lw          $a0, 0x4950($a0)
	jal	sgfx_set_param_a
	.word	0x00000000	# nop
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x8C844954	# lw          $a0, 0x4954($a0)
	jal	sgfx_set_param_b
	.word	0x00000000	# nop
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC204734	# sw          $zero, 0x4734($at)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.end	scope_rewind
	.set	reorder
