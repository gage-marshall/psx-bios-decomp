/*
 * cdp_handle_pad_buttons: NON_MATCHING in src/scph1000/shell/cdplayer.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_handle_pad_buttons 2
cdp_handle_pad_buttons:
	.frame	$sp, 0, $31
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCECC04	# lw          $t6, -0x33FC($t6)
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0x15C0005D	# bnez        $t6, . + 4 + (0x5D << 2)
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFCC00	# lw          $t7, -0x3400($t7)
	.word	0x00000000	# nop
	.word	0x15E00059	# bnez        $t7, . + 4 + (0x59 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC3C	# lw          $v0, -0x33C4($v0)
	.word	0x24010002	# addiu       $at, $zero, 0x2
	.word	0x10410003	# beq         $v0, $at, . + 4 + (0x3 << 2)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x14410010	# bne         $v0, $at, . + 4 + (0x10 << 2)
	.word	0x3C010800	# lui         $at, 0x800
	.word	0x3C188006	# lui         $t8, 0x8006
	.word	0x8F18721C	# lw          $t8, 0x721C($t8)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x1701000B	# bne         $t8, $at, . + 4 + (0xB << 2)
	.word	0x3C010800	# lui         $at, 0x800
	jal	cdp_recheck_disc
	.word	0xAFA40018	# sw          $a0, 0x18($sp)
	.word	0x8FA40018	# lw          $a0, 0x18($sp)
	.word	0x04410006	# bgez        $v0, . + 4 + (0x6 << 2)
	.word	0x3C010800	# lui         $at, 0x800
	jal	cdp_recheck_disc
	.word	0xAFA40018	# sw          $a0, 0x18($sp)
	.word	0x8FA40018	# lw          $a0, 0x18($sp)
	.word	0x00000000	# nop
	.word	0x3C010800	# lui         $at, 0x800
	.word	0x34210800	# ori         $at, $at, 0x800
	.word	0x0081C824	# and         $t9, $a0, $at
	.word	0x13200014	# beqz        $t9, . + 4 + (0x14 << 2)
	.word	0x3C010100	# lui         $at, 0x100
	.word	0x3C088006	# lui         $t0, 0x8006
	.word	0x8D08721C	# lw          $t0, 0x721C($t0)
	.word	0x24020033	# addiu       $v0, $zero, 0x33
	.word	0x15020005	# bne         $t0, $v0, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_toggle_pause
	.word	0x00000000	# nop
	.word	0x10000036	# b           . + 4 + (0x36 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C098006	# lui         $t1, 0x8006
	.word	0x8D29721C	# lw          $t1, 0x721C($t1)
	.word	0x00000000	# nop
	.word	0x11220031	# beq         $t1, $v0, . + 4 + (0x31 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	jal	cdp_play_track
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x1000002D	# b           . + 4 + (0x2D << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C010100	# lui         $at, 0x100
	.word	0x34210100	# ori         $at, $at, 0x100
	.word	0x00815024	# and         $t2, $a0, $at
	.word	0x11400006	# beqz        $t2, . + 4 + (0x6 << 2)
	.word	0x3C010008	# lui         $at, 0x8
	jal	cdp_stop
	.word	0x00000000	# nop
	.word	0x10000024	# b           . + 4 + (0x24 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C010008	# lui         $at, 0x8
	.word	0x34210008	# ori         $at, $at, 0x8
	.word	0x00815824	# and         $t3, $a0, $at
	.word	0x11600006	# beqz        $t3, . + 4 + (0x6 << 2)
	.word	0x3C010004	# lui         $at, 0x4
	jal	cdp_next_track
	.word	0x00000000	# nop
	.word	0x1000001B	# b           . + 4 + (0x1B << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C010004	# lui         $at, 0x4
	.word	0x34210004	# ori         $at, $at, 0x4
	.word	0x00816024	# and         $t4, $a0, $at
	.word	0x11800006	# beqz        $t4, . + 4 + (0x6 << 2)
	.word	0x3C010002	# lui         $at, 0x2
	jal	cdp_prev_track
	.word	0x00000000	# nop
	.word	0x10000012	# b           . + 4 + (0x12 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C010002	# lui         $at, 0x2
	.word	0x34210002	# ori         $at, $at, 0x2
	.word	0x00816824	# and         $t5, $a0, $at
	.word	0x11A00006	# beqz        $t5, . + 4 + (0x6 << 2)
	.word	0x3C010001	# lui         $at, 0x1
	jal	cdp_start_fast_forward
	.word	0x00000000	# nop
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x34210001	# ori         $at, $at, 0x1
	.word	0x00817024	# and         $t6, $a0, $at
	.word	0x11C00004	# beqz        $t6, . + 4 + (0x4 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	jal	cdp_start_rewind
	.word	0x00000000	# nop
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	cdp_handle_pad_buttons
	.set	reorder
