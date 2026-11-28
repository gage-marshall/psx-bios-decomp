/*
 * cdp_update_transport_highlight: NON_MATCHING in src/shell/cdplayer.c; its words as the ROM has them (v41).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_update_transport_highlight 2
cdp_update_transport_highlight:
	.frame	$sp, 0, $31
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x8DCEAD8C	# lw          $t6, -0x5274($t6)
	.word	0x27BDFFC8	# addiu       $sp, $sp, -0x38
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x15C10066	# bne         $t6, $at, . + 4 + (0x66 << 2)
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x8CA54588	# lw          $a1, 0x4588($a1)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x00A01021	# addu        $v0, $a1, $zero
	.word	0x244FFFCE	# addiu       $t7, $v0, -0x32
	.word	0x2DE1000A	# sltiu       $at, $t7, 0xA
	.word	0x1020001B	# beqz        $at, . + 4 + (0x1B << 2)
	.word	0x2401003A	# addiu       $at, $zero, 0x3A
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x002F0821	# addu        $at, $at, $t7
	.word	0x8C2F87CC	# lw          $t7, -0x7834($at)
	.word	0x00000000	# nop
	.word	0x01E00008	# jr          $t7
	.word	0x00000000	# nop
L80032C88:
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0x240700CB	# addiu       $a3, $zero, 0xCB
L80032C90:
	.word	0x1000000F	# b           . + 4 + (0xF << 2)
	.word	0x240700CC	# addiu       $a3, $zero, 0xCC
L80032C98:
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0x240700CD	# addiu       $a3, $zero, 0xCD
L80032CA0:
	.word	0x3C028009	# lui         $v0, 0x8009
	.word	0x8C42ADA4	# lw          $v0, -0x525C($v0)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x24010002	# addiu       $at, $zero, 0x2
	.word	0x10000006	# b           . + 4 + (0x6 << 2)
	.word	0x240700CA	# addiu       $a3, $zero, 0xCA
	.word	0x24010002	# addiu       $at, $zero, 0x2
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x2401003A	# addiu       $at, $zero, 0x3A
	.word	0x10000001	# b           . + 4 + (0x1 << 2)
	.word	0x240700CE	# addiu       $a3, $zero, 0xCE
L80032CD0:
	.word	0x2401003A	# addiu       $at, $zero, 0x3A
	.word	0x10A10004	# beq         $a1, $at, . + 4 + (0x4 << 2)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x14A10039	# bne         $a1, $at, . + 4 + (0x39 << 2)
	.word	0x00000000	# nop
	.word	0xAFA30030	# sw          $v1, 0x30($sp)
	.word	0x27A40024	# addiu       $a0, $sp, 0x24
	.word	0x27A50020	# addiu       $a1, $sp, 0x20
	.word	0x27A60018	# addiu       $a2, $sp, 0x18
	jal	ptr_poll_input
	.word	0xAFA70034	# sw          $a3, 0x34($sp)
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x8CA54588	# lw          $a1, 0x4588($a1)
	.word	0x8FA30030	# lw          $v1, 0x30($sp)
	.word	0x8FA70034	# lw          $a3, 0x34($sp)
	.word	0x2401003A	# addiu       $at, $zero, 0x3A
	.word	0x10A10005	# beq         $a1, $at, . + 4 + (0x5 << 2)
	.word	0x8FA20018	# lw          $v0, 0x18($sp)
	.word	0x8FA20018	# lw          $v0, 0x18($sp)
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x8FA20018	# lw          $v0, 0x18($sp)
	.word	0x3C0100F0	# lui         $at, 0xF0
	.word	0x342100F0	# ori         $at, $at, 0xF0
	.word	0x0041C024	# and         $t8, $v0, $at
	.word	0x17000006	# bnez        $t8, . + 4 + (0x6 << 2)
	.word	0x3C010002	# lui         $at, 0x2
	.word	0x34210002	# ori         $at, $at, 0x2
	.word	0x0041C824	# and         $t9, $v0, $at
	.word	0x17200003	# bnez        $t9, . + 4 + (0x3 << 2)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x14A1000A	# bne         $a1, $at, . + 4 + (0xA << 2)
	.word	0x3C0100F0	# lui         $at, 0xF0
	.word	0x342100F0	# ori         $at, $at, 0xF0
	.word	0x00414024	# and         $t0, $v0, $at
	.word	0x15000006	# bnez        $t0, . + 4 + (0x6 << 2)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x34210001	# ori         $at, $at, 0x1
	.word	0x00414824	# and         $t1, $v0, $at
	.word	0x15200002	# bnez        $t1, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x10600010	# beqz        $v1, . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0x3C0A8009	# lui         $t2, 0x8009
	.word	0x8D4AADAC	# lw          $t2, -0x5254($t2)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x1541000B	# bne         $t2, $at, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x24050033	# addiu       $a1, $zero, 0x33
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC254588	# sw          $a1, 0x4588($at)
	.word	0xAFA30030	# sw          $v1, 0x30($sp)
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	cdp_play_track
	.word	0xAFA70034	# sw          $a3, 0x34($sp)
	.word	0x8FA30030	# lw          $v1, 0x30($sp)
	.word	0x8FA70034	# lw          $a3, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x14600006	# bnez        $v1, . + 4 + (0x6 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x10E00004	# beqz        $a3, . + 4 + (0x4 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	jal	cdp_highlight_transport_button
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0038	# addiu       $sp, $sp, 0x38
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	cdp_update_transport_highlight
	.set	reorder
	.rdata
	.align	2
	.word	L80032C90
	.word	L80032C88
	.word	L80032C98
	.word	L80032CD0
	.word	L80032CD0
	.word	L80032CD0
	.word	L80032CD0
	.word	L80032CD0
	.word	L80032CA0
	.word	L80032CA0
	.text
