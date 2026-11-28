/*
 * ptr_update_press_anim_and_draw: NON_MATCHING in src/shell/pointer.c; its words as the ROM has them (eu20).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	ptr_update_press_anim_and_draw 2
ptr_update_press_anim_and_draw:
	.frame	$sp, 0, $31
	.word	0x3C0E8007	# lui         $t6, 0x8007
	.word	0x8DCE74C4	# lw          $t6, 0x74C4($t6)
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x15C10055	# bne         $t6, $at, . + 4 + (0x55 << 2)
	.word	0x00806021	# addu        $t4, $a0, $zero
	.word	0x3C0F8006	# lui         $t7, 0x8006
	.word	0x8DEF4330	# lw          $t7, 0x4330($t7)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC20432C	# sw          $zero, 0x432C($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x25F8FFFA	# addiu       $t8, $t7, -0x6
	.word	0xAC384330	# sw          $t8, 0x4330($at)
	jal	obj_get_sprite
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	.word	0x3C198006	# lui         $t9, 0x8006
	.word	0x8F39432C	# lw          $t9, 0x432C($t9)
	.word	0x240D0080	# addiu       $t5, $zero, 0x80
	.word	0x01B91823	# subu        $v1, $t5, $t9
	.word	0x04610003	# bgez        $v1, . + 4 + (0x3 << 2)
	.word	0x00404021	# addu        $t0, $v0, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00031023	# negu        $v0, $v1
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0x3045007F	# andi        $a1, $v0, 0x7F
	.word	0x24A5000F	# addiu       $a1, $a1, 0xF
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2813F4	# sw          $t0, 0x13F4($at)
	.word	0x00A03021	# addu        $a2, $a1, $zero
	.word	0x00A03821	# addu        $a3, $a1, $zero
	jal	spr_set_color
	.word	0x01002021	# addu        $a0, $t0, $zero
	jal	obj_get_sprite
	.word	0x24040004	# addiu       $a0, $zero, 0x4
	.word	0x3C0E8006	# lui         $t6, 0x8006
	.word	0x8DCE4330	# lw          $t6, 0x4330($t6)
	.word	0x240F0080	# addiu       $t7, $zero, 0x80
	.word	0x01EE1823	# subu        $v1, $t7, $t6
	.word	0x04610003	# bgez        $v1, . + 4 + (0x3 << 2)
	.word	0x00404021	# addu        $t0, $v0, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00031023	# negu        $v0, $v1
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0x3045007F	# andi        $a1, $v0, 0x7F
	.word	0x24A5000F	# addiu       $a1, $a1, 0xF
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2813F4	# sw          $t0, 0x13F4($at)
	.word	0x00A03021	# addu        $a2, $a1, $zero
	.word	0x00A03821	# addu        $a3, $a1, $zero
	jal	spr_set_color
	.word	0x01002021	# addu        $a0, $t0, $zero
	.word	0x3C188006	# lui         $t8, 0x8006
	.word	0x8F18432C	# lw          $t8, 0x432C($t8)
	.word	0x00000000	# nop
	.word	0x2B010002	# slti        $at, $t8, 0x2
	.word	0x1020000E	# beqz        $at, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	jal	obj_get_sprite
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	.word	0x00404021	# addu        $t0, $v0, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2813F4	# sw          $t0, 0x13F4($at)
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x24050080	# addiu       $a1, $zero, 0x80
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	jal	spr_set_color
	.word	0x24070080	# addiu       $a3, $zero, 0x80
	.word	0x240D00FF	# addiu       $t5, $zero, 0xFF
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2D432C	# sw          $t5, 0x432C($at)
	.word	0x3C198006	# lui         $t9, 0x8006
	.word	0x8F394330	# lw          $t9, 0x4330($t9)
	.word	0x00000000	# nop
	.word	0x2B210002	# slti        $at, $t9, 0x2
	.word	0x10200093	# beqz        $at, . + 4 + (0x93 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	jal	obj_get_sprite
	.word	0x24040004	# addiu       $a0, $zero, 0x4
	.word	0x00404021	# addu        $t0, $v0, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2813F4	# sw          $t0, 0x13F4($at)
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x24050080	# addiu       $a1, $zero, 0x80
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	jal	spr_set_color
	.word	0x24070080	# addiu       $a3, $zero, 0x80
	.word	0x240F00FF	# addiu       $t7, $zero, 0xFF
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000084	# b           . + 4 + (0x84 << 2)
	.word	0xAC2F4330	# sw          $t7, 0x4330($at)
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x8C634324	# lw          $v1, 0x4324($v1)
	.word	0x00000000	# nop
	.word	0x18600030	# blez        $v1, . + 4 + (0x30 << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C4213D0	# lw          $v0, 0x13D0($v0)
	.word	0x2463FFFF	# addiu       $v1, $v1, -0x1
	.word	0x14600008	# bnez        $v1, . + 4 + (0x8 << 2)
	.word	0x24420018	# addiu       $v0, $v0, 0x18
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC234324	# sw          $v1, 0x4324($at)
	.word	0x3C0E00F0	# lui         $t6, 0xF0
	.word	0x35CE00F0	# ori         $t6, $t6, 0xF0
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000073	# b           . + 4 + (0x73 << 2)
	.word	0xAC2E74B4	# sw          $t6, 0x74B4($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC234324	# sw          $v1, 0x4324($at)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x0061001A	# div         $zero, $v1, $at
	.word	0x0000C010	# mfhi        $t8
	.word	0x17000019	# bnez        $t8, . + 4 + (0x19 << 2)
	.word	0x00000000	# nop
	.word	0x84450010	# lh          $a1, 0x10($v0)
	.word	0x84470020	# lh          $a3, 0x20($v0)
	.word	0x84490012	# lh          $t1, 0x12($v0)
	.word	0x844B0022	# lh          $t3, 0x22($v0)
	.word	0x84430008	# lh          $v1, 0x8($v0)
	.word	0x84460018	# lh          $a2, 0x18($v0)
	.word	0xA4430008	# sh          $v1, 0x8($v0)
	.word	0xA4460018	# sh          $a2, 0x18($v0)
	.word	0x8448000A	# lh          $t0, 0xA($v0)
	.word	0x844A001A	# lh          $t2, 0x1A($v0)
	.word	0xA448000A	# sh          $t0, 0xA($v0)
	.word	0xA44A001A	# sh          $t2, 0x1A($v0)
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0xA4450010	# sh          $a1, 0x10($v0)
	.word	0x24E7FFFF	# addiu       $a3, $a3, -0x1
	.word	0x25290001	# addiu       $t1, $t1, 0x1
	.word	0x256BFFFF	# addiu       $t3, $t3, -0x1
	.word	0xA44B0022	# sh          $t3, 0x22($v0)
	.word	0xA4490012	# sh          $t1, 0x12($v0)
	.word	0xA4470020	# sh          $a3, 0x20($v0)
	jal	ptr_debug_stub_10
	.word	0x01802021	# addu        $a0, $t4, $zero
	.word	0x10000055	# b           . + 4 + (0x55 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	jal	ptr_debug_stub_10
	.word	0x01802021	# addu        $a0, $t4, $zero
	.word	0x10000051	# b           . + 4 + (0x51 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C028006	# lui         $v0, 0x8006
	.word	0x8C424328	# lw          $v0, 0x4328($v0)
	.word	0x00000000	# nop
	.word	0x10400020	# beqz        $v0, . + 4 + (0x20 << 2)
	.word	0x01802021	# addu        $a0, $t4, $zero
	.word	0x2442FFFE	# addiu       $v0, $v0, -0x2
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x00022840	# sll         $a1, $v0, 1
	.word	0x8D0813F4	# lw          $t0, 0x13F4($t0)
	.word	0x24A5FFF8	# addiu       $a1, $a1, -0x8
	.word	0x30A5007F	# andi        $a1, $a1, 0x7F
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC224328	# sw          $v0, 0x4328($at)
	.word	0x00A03021	# addu        $a2, $a1, $zero
	.word	0x00A03821	# addu        $a3, $a1, $zero
	jal	spr_set_color
	.word	0x01002021	# addu        $a0, $t0, $zero
	.word	0x3C028006	# lui         $v0, 0x8006
	.word	0x8C424328	# lw          $v0, 0x4328($v0)
	.word	0x00000000	# nop
	.word	0x1440003B	# bnez        $v0, . + 4 + (0x3B << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D0813F4	# lw          $t0, 0x13F4($t0)
	.word	0x3C0D00F0	# lui         $t5, 0xF0
	.word	0x35AD00F0	# ori         $t5, $t5, 0xF0
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2D74B4	# sw          $t5, 0x74B4($at)
	.word	0x24050080	# addiu       $a1, $zero, 0x80
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x24070080	# addiu       $a3, $zero, 0x80
	jal	spr_set_color
	.word	0x01002021	# addu        $a0, $t0, $zero
	.word	0x1000002E	# b           . + 4 + (0x2E << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x01802021	# addu        $a0, $t4, $zero
	jal	ptr_debug_stub_10
	.word	0xAFAC0018	# sw          $t4, 0x18($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C4213F8	# lw          $v0, 0x13F8($v0)
	.word	0x8FAC0018	# lw          $t4, 0x18($sp)
	.word	0x24010010	# addiu       $at, $zero, 0x10
	.word	0x14410007	# bne         $v0, $at, . + 4 + (0x7 << 2)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	ptr_draw_cursor
	.word	0x01802821	# addu        $a1, $t4, $zero
	.word	0x10000020	# b           . + 4 + (0x20 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x1041001D	# beq         $v0, $at, . + 4 + (0x1D << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C198007	# lui         $t9, 0x8007
	.word	0x8F3974C4	# lw          $t9, 0x74C4($t9)
	.word	0x00000000	# nop
	.word	0x1720000D	# bnez        $t9, . + 4 + (0xD << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8007	# lui         $t7, 0x8007
	.word	0x8DEF74BC	# lw          $t7, 0x74BC($t7)
	.word	0x3C18800A	# lui         $t8, 0x800A
	.word	0x000F70C0	# sll         $t6, $t7, 3
	.word	0x01CF7023	# subu        $t6, $t6, $t7
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x27183F14	# addiu       $t8, $t8, 0x3F14
	.word	0x01D82821	# addu        $a1, $t6, $t8
	jal	ptr_debug_stub_16
	.word	0x01802021	# addu        $a0, $t4, $zero
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0D8007	# lui         $t5, 0x8007
	.word	0x8DAD74BC	# lw          $t5, 0x74BC($t5)
	.word	0x3C0F800A	# lui         $t7, 0x800A
	.word	0x000DC8C0	# sll         $t9, $t5, 3
	.word	0x032DC823	# subu        $t9, $t9, $t5
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x25EF3F14	# addiu       $t7, $t7, 0x3F14
	.word	0x032F2821	# addu        $a1, $t9, $t7
	jal	menu_draw_pointer_sprite
	.word	0x01802021	# addu        $a0, $t4, $zero
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	ptr_update_press_anim_and_draw
	.set	reorder
