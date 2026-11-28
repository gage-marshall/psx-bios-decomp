/*
 * menu_add_line: NON_MATCHING in src/shell/dispbuf.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	menu_add_line 2
menu_add_line:
	.frame	$sp, 0, $31
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BCD60	# lw          $t3, -0x32A0($t3)
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x00801821	# addu        $v1, $a0, $zero
	.word	0x000B7100	# sll         $t6, $t3, 4
	.word	0x846F0000	# lh          $t7, 0x0($v1)
	.word	0x00CE1021	# addu        $v0, $a2, $t6
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x00220821	# addu        $at, $at, $v0
	.word	0xA42F92B0	# sh          $t7, -0x6D50($at)
	.word	0x84670002	# lh          $a3, 0x2($v1)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x00220821	# addu        $at, $at, $v0
	.word	0xA42792B2	# sh          $a3, -0x6D4E($at)
	.word	0x00A04821	# addu        $t1, $a1, $zero
	.word	0x85280000	# lh          $t0, 0x0($t1)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x00220821	# addu        $at, $at, $v0
	.word	0xA42892B4	# sh          $t0, -0x6D4C($at)
	.word	0x852A0002	# lh          $t2, 0x2($t1)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x00220821	# addu        $at, $at, $v0
	.word	0xA42A92B6	# sh          $t2, -0x6D4A($at)
	.word	0x340192A8	# ori         $at, $zero, 0x92A8
	.word	0x00412821	# addu        $a1, $v0, $at
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x256B0001	# addiu       $t3, $t3, 0x1
	.word	0xAC2BCD60	# sw          $t3, -0x32A0($at)
	jal	AddPrim
	.word	0x24C41048	# addiu       $a0, $a2, 0x1048
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	menu_add_line
	.set	reorder
