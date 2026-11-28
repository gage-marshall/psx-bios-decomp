/*
 * cdp_cycle_time_display: NON_MATCHING in src/scph1000/shell/cdplayer.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_cycle_time_display 2
cdp_cycle_time_display:
	.frame	$sp, 0, $31
	.word	0x3C0E8006	# lui         $t6, 0x8006
	.word	0x8DCE721C	# lw          $t6, 0x721C($t6)
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x15C10022	# bne         $t6, $at, . + 4 + (0x22 << 2)
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CD74	# lw          $v0, -0x328C($v0)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x14410010	# bne         $v0, $at, . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A5A40C	# addiu       $a1, $a1, -0x5BF4
	.word	0x2484A3E8	# addiu       $a0, $a0, -0x5C18
	.word	0x00003021	# addu        $a2, $zero, $zero
	jal	cdp_show_message
	.word	0x24070028	# addiu       $a3, $zero, 0x28
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC60	# sw          $zero, -0x33A0($at)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_update_time_display
	.word	0xAC22CD74	# sw          $v0, -0x328C($at)
	.word	0x10000052	# b           . + 4 + (0x52 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A5A454	# addiu       $a1, $a1, -0x5BAC
	.word	0x2484A430	# addiu       $a0, $a0, -0x5BD0
	.word	0x00003021	# addu        $a2, $zero, $zero
	jal	cdp_show_message
	.word	0x24070028	# addiu       $a3, $zero, 0x28
	.word	0x24020003	# addiu       $v0, $zero, 0x3
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_update_time_display
	.word	0xAC22CD74	# sw          $v0, -0x328C($at)
	.word	0x10000045	# b           . + 4 + (0x45 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CD74	# lw          $v0, -0x328C($v0)
	.word	0x00000000	# nop
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x1040002D	# beqz        $v0, . + 4 + (0x2D << 2)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x10410007	# beq         $v0, $at, . + 4 + (0x7 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22CD74	# sw          $v0, -0x328C($at)
	.word	0x24010002	# addiu       $at, $zero, 0x2
	.word	0x1041000E	# beq         $v0, $at, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x10000025	# b           . + 4 + (0x25 << 2)
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24A5A49C	# addiu       $a1, $a1, -0x5B64
	.word	0x2484A478	# addiu       $a0, $a0, -0x5B88
	.word	0x00003021	# addu        $a2, $zero, $zero
	.word	0x24070028	# addiu       $a3, $zero, 0x28
	jal	cdp_show_message
	.word	0xAC22CD74	# sw          $v0, -0x328C($at)
	.word	0x10000024	# b           . + 4 + (0x24 << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFCD80	# lw          $t7, -0x3280($t7)
	.word	0x00000000	# nop
	.word	0x11E0000C	# beqz        $t7, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A5A4E4	# addiu       $a1, $a1, -0x5B1C
	.word	0x2484A4C0	# addiu       $a0, $a0, -0x5B40
	.word	0x00003021	# addu        $a2, $zero, $zero
	jal	cdp_show_message
	.word	0x24070028	# addiu       $a3, $zero, 0x28
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000014	# b           . + 4 + (0x14 << 2)
	.word	0xAC22CD74	# sw          $v0, -0x328C($at)
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A5A52C	# addiu       $a1, $a1, -0x5AD4
	.word	0x2484A508	# addiu       $a0, $a0, -0x5AF8
	.word	0x00003021	# addu        $a2, $zero, $zero
	jal	cdp_show_message
	.word	0x24070028	# addiu       $a3, $zero, 0x28
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A5A574	# addiu       $a1, $a1, -0x5A8C
	.word	0x2484A550	# addiu       $a0, $a0, -0x5AB0
	.word	0x00003021	# addu        $a2, $zero, $zero
	jal	cdp_show_message
	.word	0x24070028	# addiu       $a3, $zero, 0x28
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22CD74	# sw          $v0, -0x328C($at)
	.word	0x3C188006	# lui         $t8, 0x8006
	.word	0x8F18721C	# lw          $t8, 0x721C($t8)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x17010004	# bne         $t8, $at, . + 4 + (0x4 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	jal	cdp_update_time_display
	.word	0x00000000	# nop
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	cdp_cycle_time_display
	.set	reorder
