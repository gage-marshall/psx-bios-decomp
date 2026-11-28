/*
 * ptr_update_press_anim_and_draw: NON_MATCHING in src/shell/pointer.c; its words as the ROM has them (v45).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	ptr_update_press_anim_and_draw 2
ptr_update_press_anim_and_draw:
	.frame	$sp, 0, $31
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x8DCE09DC	# lw          $t6, 0x9DC($t6)
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x11C10084	# beq         $t6, $at, . + 4 + (0x84 << 2)
	.word	0x00805821	# addu        $t3, $a0, $zero
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63A534	# lw          $v1, -0x5ACC($v1)
	.word	0x00000000	# nop
	.word	0x18600038	# blez        $v1, . + 4 + (0x38 << 2)
	.word	0x00000000	# nop
	.word	0x3C02800C	# lui         $v0, 0x800C
	.word	0x8C42A8B0	# lw          $v0, -0x5750($v0)
	.word	0x2463FFFF	# addiu       $v1, $v1, -0x1
	.word	0x14600008	# bnez        $v1, . + 4 + (0x8 << 2)
	.word	0x24420018	# addiu       $v0, $v0, 0x18
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC23A534	# sw          $v1, -0x5ACC($at)
	.word	0x3C0F00F0	# lui         $t7, 0xF0
	.word	0x35EF00F0	# ori         $t7, $t7, 0xF0
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x10000073	# b           . + 4 + (0x73 << 2)
	.word	0xAC2F09CC	# sw          $t7, 0x9CC($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC23A534	# sw          $v1, -0x5ACC($at)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x0061001A	# div         $zero, $v1, $at
	.word	0x0000C010	# mfhi        $t8
	.word	0x17000021	# bnez        $t8, . + 4 + (0x21 << 2)
	.word	0x00000000	# nop
	.word	0x84450010	# lh          $a1, 0x10($v0)
	.word	0x84460012	# lh          $a2, 0x12($v0)
	.word	0x84490020	# lh          $t1, 0x20($v0)
	.word	0x844A0022	# lh          $t2, 0x22($v0)
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0x24C60001	# addiu       $a2, $a2, 0x1
	.word	0x2529FFFF	# addiu       $t1, $t1, -0x1
	.word	0x254AFFFF	# addiu       $t2, $t2, -0x1
	.word	0x84590008	# lh          $t9, 0x8($v0)
	.word	0x8443000A	# lh          $v1, 0xA($v0)
	.word	0xA4590008	# sh          $t9, 0x8($v0)
	.word	0xA443000A	# sh          $v1, 0xA($v0)
	.word	0x84470018	# lh          $a3, 0x18($v0)
	.word	0x8448001A	# lh          $t0, 0x1A($v0)
	.word	0xA4470018	# sh          $a3, 0x18($v0)
	.word	0xA448001A	# sh          $t0, 0x1A($v0)
	.word	0x000A5400	# sll         $t2, $t2, 16
	.word	0x00094C00	# sll         $t1, $t1, 16
	.word	0x00063400	# sll         $a2, $a2, 16
	.word	0x00052C00	# sll         $a1, $a1, 16
	.word	0x00052C03	# sra         $a1, $a1, 16
	.word	0xA4450010	# sh          $a1, 0x10($v0)
	.word	0x00063403	# sra         $a2, $a2, 16
	.word	0x00094C03	# sra         $t1, $t1, 16
	.word	0x000A5403	# sra         $t2, $t2, 16
	.word	0xA44A0022	# sh          $t2, 0x22($v0)
	.word	0xA4490020	# sh          $t1, 0x20($v0)
	.word	0xA4460012	# sh          $a2, 0x12($v0)
	jal	ptr_debug_stub_10
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x1000004D	# b           . + 4 + (0x4D << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	jal	ptr_debug_stub_10
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x10000049	# b           . + 4 + (0x49 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42A538	# lw          $v0, -0x5AC8($v0)
	.word	0x00000000	# nop
	.word	0x10400018	# beqz        $v0, . + 4 + (0x18 << 2)
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x2442FFFE	# addiu       $v0, $v0, -0x2
	.word	0x00022840	# sll         $a1, $v0, 1
	.word	0x24A5FFF8	# addiu       $a1, $a1, -0x8
	.word	0x3C04800C	# lui         $a0, 0x800C
	.word	0x8C84A8B4	# lw          $a0, -0x574C($a0)
	.word	0x30A5007F	# andi        $a1, $a1, 0x7F
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22A538	# sw          $v0, -0x5AC8($at)
	.word	0x00A03021	# addu        $a2, $a1, $zero
	jal	spr_set_color
	.word	0x00A03821	# addu        $a3, $a1, $zero
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42A538	# lw          $v0, -0x5AC8($v0)
	.word	0x00000000	# nop
	.word	0x28410005	# slti        $at, $v0, 0x5
	.word	0x10200033	# beqz        $at, . + 4 + (0x33 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0C00F0	# lui         $t4, 0xF0
	.word	0x358C00F0	# ori         $t4, $t4, 0xF0
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x1000002D	# b           . + 4 + (0x2D << 2)
	.word	0xAC2C09CC	# sw          $t4, 0x9CC($at)
	.word	0x01602021	# addu        $a0, $t3, $zero
	jal	ptr_debug_stub_10
	.word	0xAFAB0018	# sw          $t3, 0x18($sp)
	.word	0x3C02800C	# lui         $v0, 0x800C
	.word	0x8C42A8B8	# lw          $v0, -0x5748($v0)
	.word	0x8FAB0018	# lw          $t3, 0x18($sp)
	.word	0x24010010	# addiu       $at, $zero, 0x10
	.word	0x14410007	# bne         $v0, $at, . + 4 + (0x7 << 2)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	ptr_draw_cursor
	.word	0x01602821	# addu        $a1, $t3, $zero
	.word	0x10000020	# b           . + 4 + (0x20 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x1041001D	# beq         $v0, $at, . + 4 + (0x1D << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DAD09DC	# lw          $t5, 0x9DC($t5)
	.word	0x00000000	# nop
	.word	0x15A0000D	# bnez        $t5, . + 4 + (0xD << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x8DCE09D4	# lw          $t6, 0x9D4($t6)
	.word	0x3C188012	# lui         $t8, 0x8012
	.word	0x000E78C0	# sll         $t7, $t6, 3
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x271865F4	# addiu       $t8, $t8, 0x65F4
	.word	0x01F82821	# addu        $a1, $t7, $t8
	jal	ptr_debug_stub_16
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x8F3909D4	# lw          $t9, 0x9D4($t9)
	.word	0x3C0D8012	# lui         $t5, 0x8012
	.word	0x001960C0	# sll         $t4, $t9, 3
	.word	0x01996023	# subu        $t4, $t4, $t9
	.word	0x000C6100	# sll         $t4, $t4, 4
	.word	0x25AD65F4	# addiu       $t5, $t5, 0x65F4
	.word	0x018D2821	# addu        $a1, $t4, $t5
	jal	menu_draw_pointer_sprite
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	ptr_update_press_anim_and_draw
	.set	reorder
