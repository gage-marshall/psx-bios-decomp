/*
 * MemCardAccept: NON_MATCHING in src/shell/libmcrd/mcrd.c; its words as the ROM has them (v43).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	MemCardAccept 2
MemCardAccept:
	.frame	$sp, 0, $31
	.word	0x3C0E800C	# lui         $t6, 0x800C
	.word	0x8DCEAAD8	# lw          $t6, -0x5528($t6)
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x11C00006	# beqz        $t6, . + 4 + (0x6 << 2)
	.word	0x00801821	# addu        $v1, $a0, $zero
	.word	0x3C048008	# lui         $a0, 0x8008
	jal	func_8005A950
	.word	0x2484A7D8	# addiu       $a0, $a0, -0x5828
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x240F0002	# addiu       $t7, $zero, 0x2
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC2FAAD8	# sw          $t7, -0x5528($at)
	.word	0xAC20AADC	# sw          $zero, -0x5524($at)
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0x3C048004	# lui         $a0, 0x8004
	.word	0xAC20AAE0	# sw          $zero, -0x5520($at)
	.word	0xAC23AAE4	# sw          $v1, -0x551C($at)
	jal	_mcrd_push_step
	.word	0x2484FE64	# addiu       $a0, $a0, -0x19C
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	MemCardAccept
	.set	reorder
