/*
 * cdp_update_time_display: NON_MATCHING in src/shell/cdplayer.c; its words as the ROM has them (v41).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_update_time_display 2
cdp_update_time_display:
	.frame	$sp, 0, $31
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x8DCEAD8C	# lw          $t6, -0x5274($t6)
	.word	0x27BDFFD8	# addiu       $sp, $sp, -0x28
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x15C1007F	# bne         $t6, $at, . + 4 + (0x7F << 2)
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x3C058009	# lui         $a1, 0x8009
	.word	0x8CA5AEA0	# lw          $a1, -0x5160($a1)
	jal	cdp_build_time_display
	.word	0x27A4001C	# addiu       $a0, $sp, 0x1C
	.word	0x93A2001D	# lbu         $v0, 0x1D($sp)
	.word	0x00000000	# nop
	.word	0x00027902	# srl         $t7, $v0, 4
	.word	0x2DE1000A	# sltiu       $at, $t7, 0xA
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x3058000F	# andi        $t8, $v0, 0xF
	.word	0x3042000F	# andi        $v0, $v0, 0xF
	.word	0x304200FF	# andi        $v0, $v0, 0xFF
	.word	0x3058000F	# andi        $t8, $v0, 0xF
	.word	0x2F01000A	# sltiu       $at, $t8, 0xA
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x24040029	# addiu       $a0, $zero, 0x29
	.word	0x304200F0	# andi        $v0, $v0, 0xF0
	.word	0x304200FF	# andi        $v0, $v0, 0xFF
	.word	0x24040029	# addiu       $a0, $zero, 0x29
	.word	0x00022902	# srl         $a1, $v0, 4
	jal	cdp_set_display_digit
	.word	0xA3A2001D	# sb          $v0, 0x1D($sp)
	.word	0x93A2001D	# lbu         $v0, 0x1D($sp)
	.word	0x2404002A	# addiu       $a0, $zero, 0x2A
	jal	cdp_set_display_digit
	.word	0x3045000F	# andi        $a1, $v0, 0xF
	.word	0x93A5001F	# lbu         $a1, 0x1F($sp)
	.word	0x2404002B	# addiu       $a0, $zero, 0x2B
	jal	cdp_set_display_digit
	.word	0x00052902	# srl         $a1, $a1, 4
	.word	0x93A5001F	# lbu         $a1, 0x1F($sp)
	.word	0x2404002C	# addiu       $a0, $zero, 0x2C
	jal	cdp_set_display_digit
	.word	0x30A5000F	# andi        $a1, $a1, 0xF
	.word	0x93A50020	# lbu         $a1, 0x20($sp)
	.word	0x2404002D	# addiu       $a0, $zero, 0x2D
	jal	cdp_set_display_digit
	.word	0x00052902	# srl         $a1, $a1, 4
	.word	0x93A50020	# lbu         $a1, 0x20($sp)
	.word	0x2404002E	# addiu       $a0, $zero, 0x2E
	jal	cdp_set_display_digit
	.word	0x30A5000F	# andi        $a1, $a1, 0xF
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x8F39AD8C	# lw          $t9, -0x5274($t9)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x17210002	# bne         $t9, $at, . + 4 + (0x2 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x24020002	# addiu       $v0, $zero, 0x2
	.word	0x93A8001E	# lbu         $t0, 0x1E($sp)
	.word	0x00000000	# nop
	.word	0x1500001A	# bnez        $t0, . + 4 + (0x1A << 2)
	.word	0x93AF001C	# lbu         $t7, 0x1C($sp)
	.word	0x3C098009	# lui         $t1, 0x8009
	.word	0x8D29AD40	# lw          $t1, -0x52C0($t1)
	.word	0x00000000	# nop
	.word	0x11200004	# beqz        $t1, . + 4 + (0x4 << 2)
	.word	0x2406005E	# addiu       $a2, $zero, 0x5E
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x24060051	# addiu       $a2, $zero, 0x51
	.word	0x2406005E	# addiu       $a2, $zero, 0x5E
	.word	0x3C0A8009	# lui         $t2, 0x8009
	.word	0x8D4AAD84	# lw          $t2, -0x527C($t2)
	.word	0x000260C0	# sll         $t4, $v0, 3
	.word	0x000A58C0	# sll         $t3, $t2, 3
	.word	0x01826023	# subu        $t4, $t4, $v0
	.word	0x016A5823	# subu        $t3, $t3, $t2
	.word	0x000B5AC0	# sll         $t3, $t3, 11
	.word	0x000C6100	# sll         $t4, $t4, 4
	.word	0x3C0E8011	# lui         $t6, 0x8011
	.word	0x25CE41F4	# addiu       $t6, $t6, 0x41F4
	.word	0x016C6821	# addu        $t5, $t3, $t4
	.word	0x01AE2021	# addu        $a0, $t5, $t6
	jal	spr_set_position
	.word	0x240500B8	# addiu       $a1, $zero, 0xB8
	.word	0x10000034	# b           . + 4 + (0x34 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x93AF001C	# lbu         $t7, 0x1C($sp)
	.word	0x00000000	# nop
	.word	0x11E00019	# beqz        $t7, . + 4 + (0x19 << 2)
	.word	0x00000000	# nop
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x8F18AD40	# lw          $t8, -0x52C0($t8)
	.word	0x00000000	# nop
	.word	0x13000004	# beqz        $t8, . + 4 + (0x4 << 2)
	.word	0x2406005E	# addiu       $a2, $zero, 0x5E
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x24060051	# addiu       $a2, $zero, 0x51
	.word	0x2406005E	# addiu       $a2, $zero, 0x5E
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x8F39AD84	# lw          $t9, -0x527C($t9)
	.word	0x000248C0	# sll         $t1, $v0, 3
	.word	0x001940C0	# sll         $t0, $t9, 3
	.word	0x01224823	# subu        $t1, $t1, $v0
	.word	0x01194023	# subu        $t0, $t0, $t9
	.word	0x000842C0	# sll         $t0, $t0, 11
	.word	0x00094900	# sll         $t1, $t1, 4
	.word	0x3C0B8011	# lui         $t3, 0x8011
	.word	0x256B41F4	# addiu       $t3, $t3, 0x41F4
	.word	0x01095021	# addu        $t2, $t0, $t1
	.word	0x014B2021	# addu        $a0, $t2, $t3
	jal	spr_set_position
	.word	0x240500B8	# addiu       $a1, $zero, 0xB8
	.word	0x10000018	# b           . + 4 + (0x18 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0C8009	# lui         $t4, 0x8009
	.word	0x8D8CAD40	# lw          $t4, -0x52C0($t4)
	.word	0x00000000	# nop
	.word	0x11800004	# beqz        $t4, . + 4 + (0x4 << 2)
	.word	0x2406005E	# addiu       $a2, $zero, 0x5E
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x24060051	# addiu       $a2, $zero, 0x51
	.word	0x2406005E	# addiu       $a2, $zero, 0x5E
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DADAD84	# lw          $t5, -0x527C($t5)
	.word	0x000278C0	# sll         $t7, $v0, 3
	.word	0x000D70C0	# sll         $t6, $t5, 3
	.word	0x01E27823	# subu        $t7, $t7, $v0
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E72C0	# sll         $t6, $t6, 11
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x3C198011	# lui         $t9, 0x8011
	.word	0x273941F4	# addiu       $t9, $t9, 0x41F4
	.word	0x01CFC021	# addu        $t8, $t6, $t7
	.word	0x03192021	# addu        $a0, $t8, $t9
	jal	spr_set_position
	.word	0x240500DA	# addiu       $a1, $zero, 0xDA
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0028	# addiu       $sp, $sp, 0x28
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	cdp_update_time_display
	.set	reorder
