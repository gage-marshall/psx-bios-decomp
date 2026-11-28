/*
 * _mcrd_result: NON_MATCHING in src/shell/libmcrd/mcrd.c; its words as the ROM has them (v43).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	_mcrd_result 2
_mcrd_result:
	.frame	$sp, 0, $31
	.word	0x00801021	# addu        $v0, $a0, $zero
	.word	0x2C410005	# sltiu       $at, $v0, 0x5
	.word	0x10200010	# beqz        $at, . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0x00027080	# sll         $t6, $v0, 2
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x002E0821	# addu        $at, $at, $t6
	.word	0x8C2E91B0	# lw          $t6, -0x6E50($at)
	.word	0x00000000	# nop
	.word	0x01C00008	# jr          $t6
	.word	0x00000000	# nop
L80041458:
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0x00001821	# addu        $v1, $zero, $zero
L80041460:
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x24030001	# addiu       $v1, $zero, 0x1
L80041468:
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0x24030003	# addiu       $v1, $zero, 0x3
L80041470:
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x24030002	# addiu       $v1, $zero, 0x2
L80041478:
	.word	0x10000001	# b           . + 4 + (0x1 << 2)
	.word	0x34838000	# ori         $v1, $a0, 0x8000
	.word	0x03E00008	# jr          $ra
	.word	0x00601021	# addu        $v0, $v1, $zero
	.end	_mcrd_result
	.set	reorder
	.rdata
	.align	2
	.word	L80041458
	.word	L80041470
	.word	L80041460
	.word	L80041478
	.word	L80041468
	.text
