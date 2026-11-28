/*
 * install_bps: NON_MATCHING in src/dtlh2000/rom/bp.c; its words as the ROM has them (dtlh2000).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	install_bps 2
install_bps:
	.frame	$sp, 0, $31
	.word	0x3C02A001	# lui         $v0, 0xA001
	.word	0x3C04A001	# lui         $a0, 0xA001
	.word	0x2484B6F0	# addiu       $a0, $a0, -0x4910
	.word	0x2442B650	# addiu       $v0, $v0, -0x49B0
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x8C430000	# lw          $v1, 0x0($v0)
	.word	0x00000000	# nop
	.word	0x1060000B	# beqz        $v1, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x10A30009	# beq         $a1, $v1, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x8C43000C	# lw          $v1, 0xC($v0)
	.word	0x3C0FBFC0	# lui         $t7, 0xBFC0
	.word	0x8C6E0000	# lw          $t6, 0x0($v1)
	.word	0x00000000	# nop
	.word	0xAC4E0008	# sw          $t6, 0x8($v0)
	.word	0x8DEF39F0	# lw          $t7, 0x39F0($t7)
	.word	0x00000000	# nop
	.word	0xAC6F0000	# sw          $t7, 0x0($v1)
	.word	0x24420010	# addiu       $v0, $v0, 0x10
	.word	0x0044082B	# sltu        $at, $v0, $a0
	.word	0x1420FFEF	# bnez        $at, . + 4 + (-0x11 << 2)
	.word	0x00000000	# nop
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	install_bps
	.set	reorder
