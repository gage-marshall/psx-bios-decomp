/*
 * run_shell: NON_MATCHING in src/rom/main.c; its words as the ROM has them (scph5903).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	run_shell 2
run_shell:
	.frame	$sp, 0, $31
	.word	0x27BDFFE0	# addiu       $sp, $sp, -0x20
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0xAFA40020	# sw          $a0, 0x20($sp)
	.word	0x3C05BFC8	# lui         $a1, 0xBFC8
	.word	0x3C060004	# lui         $a2, 0x4
	.word	0x34C6DFF0	# ori         $a2, $a2, 0xDFF0
	.word	0x34A50000	# ori         $a1, $a1, 0x0
	jal	memcpy
	.word	0x3C048003	# lui         $a0, 0x8003
	jal	FlushCache
	.word	0x00000000	# nop
	.word	0x8FA40020	# lw          $a0, 0x20($sp)
	.word	0x3C0E8003	# lui         $t6, 0x8003
	.word	0x01C0F809	# jalr        $t6
	.word	0x00000000	# nop
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0020	# addiu       $sp, $sp, 0x20
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	run_shell
	.set	reorder
