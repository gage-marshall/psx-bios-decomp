/*
 * cdp_recheck_disc: NON_MATCHING in src/scph1000/shell/cdplayer.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_recheck_disc 2
cdp_recheck_disc:
	.frame	$sp, 0, $31
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCECC04	# lw          $t6, -0x33FC($t6)
	.word	0x27BDFFD0	# addiu       $sp, $sp, -0x30
	.word	0x11C0003A	# beqz        $t6, . + 4 + (0x3A << 2)
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	jal	cdp_check_disc_status
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFCC0C	# lw          $t7, -0x33F4($t7)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x3C068008	# lui         $a2, 0x8008
	.word	0x3C078008	# lui         $a3, 0x8008
	.word	0x8CE7CC08	# lw          $a3, -0x33F8($a3)
	.word	0x8CC6CC00	# lw          $a2, -0x3400($a2)
	.word	0x8CA5CC04	# lw          $a1, -0x33FC($a1)
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0xAFA2002C	# sw          $v0, 0x2C($sp)
	.word	0x24844C8C	# addiu       $a0, $a0, 0x4C8C
	jal	printf
	.word	0xAFAF0010	# sw          $t7, 0x10($sp)
	.word	0x8FA3002C	# lw          $v1, 0x2C($sp)
	.word	0x00000000	# nop
	.word	0x04610003	# bgez        $v1, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000025	# b           . + 4 + (0x25 << 2)
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CC08	# lw          $t8, -0x33F8($t8)
	.word	0x00000000	# nop
	.word	0x17000006	# bnez        $t8, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39CC0C	# lw          $t9, -0x33F4($t9)
	.word	0x00000000	# nop
	.word	0x1320001B	# beqz        $t9, . + 4 + (0x1B << 2)
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08CC04	# lw          $t0, -0x33FC($t0)
	.word	0x00000000	# nop
	.word	0x15000006	# bnez        $t0, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29CC00	# lw          $t1, -0x3400($t1)
	.word	0x00000000	# nop
	.word	0x11200003	# beqz        $t1, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x1000000F	# b           . + 4 + (0xF << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	jal	cdp_read_toc
	.word	0x00000000	# nop
	.word	0x10400008	# beqz        $v0, . + 4 + (0x8 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC8C	# sw          $zero, -0x3374($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x240A0001	# addiu       $t2, $zero, 0x1
	.word	0xAC2ACC40	# sw          $t2, -0x33C0($at)
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_update_ui
	.word	0xAC20CC04	# sw          $zero, -0x33FC($at)
	.word	0x8FA3002C	# lw          $v1, 0x2C($sp)
	.word	0x00000000	# nop
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x27BD0030	# addiu       $sp, $sp, 0x30
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	cdp_recheck_disc
	.set	reorder
