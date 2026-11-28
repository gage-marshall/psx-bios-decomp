/*
 * shell_check_disc_and_show_logo: NON_MATCHING in src/shell/main.c; its words as the ROM has them (dtlh1100).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	shell_check_disc_and_show_logo 2
shell_check_disc_and_show_logo:
	.frame	$sp, 0, $31
	.word	0x27BDFFE0	# addiu       $sp, $sp, -0x20
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0x00808021	# addu        $s0, $a0, $zero
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x3C048006	# lui         $a0, 0x8006
	jal	disc_check_license
	.word	0x2484CC30	# addiu       $a0, $a0, -0x33D0
	.word	0x04410003	# bgez        $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000033	# b           . + 4 + (0x33 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCECBFC	# lw          $t6, -0x3404($t6)
	.word	0x00000000	# nop
	.word	0x11C0000E	# beqz        $t6, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	jal	notps_build_text_sprites
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	jal	notps_build_text_sprites
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	jal	gfx_stop_frame_queue
	.word	0x00000000	# nop
	jal	SetGraphDebug
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x16000005	# bnez        $s0, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	audio_init_mixer
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	audio_set_master_volume
	.word	0x2404005E	# addiu       $a0, $zero, 0x5E
	jal	intro_run_scene
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	notps_fade_in
	.word	0x00000000	# nop
	jal	jingle_step_script2
	.word	0x00000000	# nop
	.word	0x24100001	# addiu       $s0, $zero, 0x1
	.word	0x14500007	# bne         $v0, $s0, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	jal	VSync
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	jingle_step_script2
	.word	0x00000000	# nop
	.word	0x1050FFFB	# beq         $v0, $s0, . + 4 + (-0x5 << 2)
	.word	0x00000000	# nop
	jal	VSync
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	ResetGraph
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0020	# addiu       $sp, $sp, 0x20
	.end	shell_check_disc_and_show_logo
	.set	reorder
