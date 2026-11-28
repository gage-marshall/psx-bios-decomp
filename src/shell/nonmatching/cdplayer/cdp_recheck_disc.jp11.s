/*
 * cdp_recheck_disc: NON_MATCHING in src/shell/cdplayer.c; its words as the ROM has them (jp11).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_recheck_disc 2
cdp_recheck_disc:
	.frame	$sp, 0, $31
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCEC414	# lw          $t6, -0x3BEC($t6)
	.word	0x27BDFFE0	# addiu       $sp, $sp, -0x20
	.word	0x11C0002D	# beqz        $t6, . + 4 + (0x2D << 2)
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	jal	cdp_check_disc_status
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x04410003	# bgez        $v0, . + 4 + (0x3 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x10000027	# b           . + 4 + (0x27 << 2)
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFC418	# lw          $t7, -0x3BE8($t7)
	.word	0x00000000	# nop
	.word	0x15E00006	# bnez        $t7, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18C41C	# lw          $t8, -0x3BE4($t8)
	.word	0x00000000	# nop
	.word	0x1300001D	# beqz        $t8, . + 4 + (0x1D << 2)
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39C414	# lw          $t9, -0x3BEC($t9)
	.word	0x00000000	# nop
	.word	0x17200006	# bnez        $t9, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08C410	# lw          $t0, -0x3BF0($t0)
	.word	0x00000000	# nop
	.word	0x11000003	# beqz        $t0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	jal	cdp_read_toc
	.word	0xAFA3001C	# sw          $v1, 0x1C($sp)
	.word	0x8FA3001C	# lw          $v1, 0x1C($sp)
	.word	0x1040000B	# beqz        $v0, . + 4 + (0xB << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20C498	# sw          $zero, -0x3B68($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0xAC29C450	# sw          $t1, -0x3BB0($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20C414	# sw          $zero, -0x3BEC($at)
	jal	cdp_update_ui
	.word	0xAFA3001C	# sw          $v1, 0x1C($sp)
	.word	0x8FA3001C	# lw          $v1, 0x1C($sp)
	.word	0x00000000	# nop
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0020	# addiu       $sp, $sp, 0x20
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	cdp_recheck_disc
	.set	reorder
