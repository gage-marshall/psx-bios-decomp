/*
 * MemCardAccept: NON_MATCHING in src/shell/libmcrd/mcrd.c; its words as the ROM has them (v41).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	MemCardAccept 2
MemCardAccept:
	.frame	$sp, 0, $31
	.word	0x3C0E800B	# lui         $t6, 0x800B
	.word	0x8DCE4DC8	# lw          $t6, 0x4DC8($t6)
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x11C00006	# beqz        $t6, . + 4 + (0x6 << 2)
	.word	0x00801821	# addu        $v1, $a0, $zero
	.word	0x3C048007	# lui         $a0, 0x8007
	jal	func_8005A950
	.word	0x24844BB8	# addiu       $a0, $a0, 0x4BB8
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x240F0002	# addiu       $t7, $zero, 0x2
	.word	0x3C01800B	# lui         $at, 0x800B
	.word	0xAC2F4DC8	# sw          $t7, 0x4DC8($at)
	.word	0xAC204DCC	# sw          $zero, 0x4DCC($at)
	.word	0x3C01800B	# lui         $at, 0x800B
	.word	0x3C048004	# lui         $a0, 0x8004
	.word	0xAC204DD0	# sw          $zero, 0x4DD0($at)
	.word	0xAC234DD4	# sw          $v1, 0x4DD4($at)
	jal	_mcrd_push_step
	.word	0x2484F8F4	# addiu       $a0, $a0, -0x70C
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	MemCardAccept
	.set	reorder
