/*
 * ptr_check_hot_buttons: NON_MATCHING in src/shell/pointer.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	ptr_check_hot_buttons 2
ptr_check_hot_buttons:
	.frame	$sp, 0, $31
	.word	0x3C0E8006	# lui         $t6, 0x8006
	.word	0x8DCE6F14	# lw          $t6, 0x6F14($t6)
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x11C00008	# beqz        $t6, . + 4 + (0x8 << 2)
	.word	0x00804021	# addu        $t0, $a0, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC206F14	# sw          $zero, 0x6F14($at)
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	ptr_debug_stub_14
	.word	0xAFA80018	# sw          $t0, 0x18($sp)
	.word	0x8FA80018	# lw          $t0, 0x18($sp)
	.word	0x00000000	# nop
	jal	obj_get_selected_id
	.word	0xAFA80018	# sw          $t0, 0x18($sp)
	.word	0x3C048011	# lui         $a0, 0x8011
	.word	0x8FA80018	# lw          $t0, 0x18($sp)
	.word	0x24840F08	# addiu       $a0, $a0, 0xF08
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x8C830004	# lw          $v1, 0x4($a0)
	.word	0x00000000	# nop
	.word	0x14600003	# bnez        $v1, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x14430003	# bne         $v0, $v1, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x1000FFF5	# b           . + 4 + (-0xB << 2)
	.word	0x24840688	# addiu       $a0, $a0, 0x688
	.word	0x3C048011	# lui         $a0, 0x8011
	.word	0x3C0500F0	# lui         $a1, 0xF0
	.word	0x3C068004	# lui         $a2, 0x8004
	la	$7, cdp_exit_to_main_menu
	.word	0x24C6992C	# addiu       $a2, $a2, -0x66D4
	.word	0x34A500F0	# ori         $a1, $a1, 0xF0
	.word	0x24840F08	# addiu       $a0, $a0, 0xF08
	.word	0x8C830004	# lw          $v1, 0x4($a0)
	.word	0x00000000	# nop
	.word	0x10600019	# beqz        $v1, . + 4 + (0x19 << 2)
	.word	0x00000000	# nop
	.word	0x14430015	# bne         $v0, $v1, . + 4 + (0x15 << 2)
	.word	0x00000000	# nop
	.word	0x8C830034	# lw          $v1, 0x34($a0)
	.word	0x00000000	# nop
	.word	0x14C30008	# bne         $a2, $v1, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x01057824	# and         $t7, $t0, $a1
	.word	0x11E00005	# beqz        $t7, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	ptr_start_press_anim
	.word	0x00000000	# nop
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0x2402FFFE	# addiu       $v0, $zero, -0x2
	.word	0x14E30008	# bne         $a3, $v1, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x0105C024	# and         $t8, $t0, $a1
	.word	0x13000005	# beqz        $t8, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	ptr_start_press_anim
	.word	0x00000000	# nop
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0x2402FFFE	# addiu       $v0, $zero, -0x2
	.word	0x1000FFE5	# b           . + 4 + (-0x1B << 2)
	.word	0x24840688	# addiu       $a0, $a0, 0x688
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	ptr_check_hot_buttons
	.set	reorder
