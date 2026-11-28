/*
 * scope_checksum: NON_MATCHING in src/shell/scope.c; its words as the ROM has them (v41).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	scope_checksum 2
scope_checksum:
	.frame	$sp, 0, $31
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C038012	# lui         $v1, 0x8012
	.word	0x3C058012	# lui         $a1, 0x8012
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x24A5C1F0	# addiu       $a1, $a1, -0x3E10
	.word	0x2463DE10	# addiu       $v1, $v1, -0x21F0
	.word	0x8CAE2AA4	# lw          $t6, 0x2AA4($a1)
	.word	0x94AF2AAA	# lhu         $t7, 0x2AAA($a1)
	.word	0x8CB82AAC	# lw          $t8, 0x2AAC($a1)
	.word	0x004E1021	# addu        $v0, $v0, $t6
	.word	0x94B92AB2	# lhu         $t9, 0x2AB2($a1)
	.word	0x004F1021	# addu        $v0, $v0, $t7
	.word	0x8CA82AB4	# lw          $t0, 0x2AB4($a1)
	.word	0x00581021	# addu        $v0, $v0, $t8
	.word	0x94A92ABA	# lhu         $t1, 0x2ABA($a1)
	.word	0x00591021	# addu        $v0, $v0, $t9
	.word	0x8CAA2ABC	# lw          $t2, 0x2ABC($a1)
	.word	0x00481021	# addu        $v0, $v0, $t0
	.word	0x94AB2AC2	# lhu         $t3, 0x2AC2($a1)
	.word	0x00491021	# addu        $v0, $v0, $t1
	.word	0x24A50020	# addiu       $a1, $a1, 0x20
	.word	0x004A1021	# addu        $v0, $v0, $t2
	.word	0x14A3FFEF	# bne         $a1, $v1, . + 4 + (-0x11 << 2)
	.word	0x004B1021	# addu        $v0, $v0, $t3
	.word	0x03E00008	# jr          $ra
	.word	0xAC820000	# sw          $v0, 0x0($a0)
	.end	scope_checksum
	.set	reorder
