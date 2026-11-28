/*
 * ptr_update_press_anim_and_draw: NON_MATCHING in src/shell/pointer.c; its words as the ROM has them (eu21).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	ptr_update_press_anim_and_draw 2
ptr_update_press_anim_and_draw:
	.frame	$sp, 0, $31
	.word	0x3C0E8007	# lui         $t6, 0x8007
	.word	0x8DCE780C	# lw          $t6, 0x780C($t6)
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x15C10055	# bne         $t6, $at, . + 4 + (0x55 << 2)
	.word	0x00805821	# addu        $t3, $a0, $zero
	.word	0x3C0F8006	# lui         $t7, 0x8006
	.word	0x8DEF4664	# lw          $t7, 0x4664($t7)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC204660	# sw          $zero, 0x4660($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x25F8FFFA	# addiu       $t8, $t7, -0x6
	.word	0xAC384664	# sw          $t8, 0x4664($at)
	jal	obj_get_sprite
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	.word	0x3C198006	# lui         $t9, 0x8006
	.word	0x8F394660	# lw          $t9, 0x4660($t9)
	.word	0x240C0080	# addiu       $t4, $zero, 0x80
	.word	0x01991823	# subu        $v1, $t4, $t9
	.word	0x04610003	# bgez        $v1, . + 4 + (0x3 << 2)
	.word	0x00404021	# addu        $t0, $v0, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00035023	# negu        $t2, $v1
	.word	0x00605021	# addu        $t2, $v1, $zero
	.word	0x3145007F	# andi        $a1, $t2, 0x7F
	.word	0x24A5000F	# addiu       $a1, $a1, 0xF
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC281714	# sw          $t0, 0x1714($at)
	.word	0x00A03021	# addu        $a2, $a1, $zero
	.word	0x00A03821	# addu        $a3, $a1, $zero
	jal	spr_set_color
	.word	0x01002021	# addu        $a0, $t0, $zero
	jal	obj_get_sprite
	.word	0x24040004	# addiu       $a0, $zero, 0x4
	.word	0x3C0D8006	# lui         $t5, 0x8006
	.word	0x8DAD4664	# lw          $t5, 0x4664($t5)
	.word	0x240E0080	# addiu       $t6, $zero, 0x80
	.word	0x01CD1823	# subu        $v1, $t6, $t5
	.word	0x04610003	# bgez        $v1, . + 4 + (0x3 << 2)
	.word	0x00404021	# addu        $t0, $v0, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00035023	# negu        $t2, $v1
	.word	0x00605021	# addu        $t2, $v1, $zero
	.word	0x3145007F	# andi        $a1, $t2, 0x7F
	.word	0x24A5000F	# addiu       $a1, $a1, 0xF
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC281714	# sw          $t0, 0x1714($at)
	.word	0x00A03021	# addu        $a2, $a1, $zero
	.word	0x00A03821	# addu        $a3, $a1, $zero
	jal	spr_set_color
	.word	0x01002021	# addu        $a0, $t0, $zero
	.word	0x3C0F8006	# lui         $t7, 0x8006
	.word	0x8DEF4660	# lw          $t7, 0x4660($t7)
	.word	0x00000000	# nop
	.word	0x29E10002	# slti        $at, $t7, 0x2
	.word	0x1020000E	# beqz        $at, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	jal	obj_get_sprite
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	.word	0x00404021	# addu        $t0, $v0, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC281714	# sw          $t0, 0x1714($at)
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x24050080	# addiu       $a1, $zero, 0x80
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	jal	spr_set_color
	.word	0x24070080	# addiu       $a3, $zero, 0x80
	.word	0x241800FF	# addiu       $t8, $zero, 0xFF
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC384660	# sw          $t8, 0x4660($at)
	.word	0x3C0C8006	# lui         $t4, 0x8006
	.word	0x8D8C4664	# lw          $t4, 0x4664($t4)
	.word	0x00000000	# nop
	.word	0x29810002	# slti        $at, $t4, 0x2
	.word	0x1020009B	# beqz        $at, . + 4 + (0x9B << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	jal	obj_get_sprite
	.word	0x24040004	# addiu       $a0, $zero, 0x4
	.word	0x00404021	# addu        $t0, $v0, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC281714	# sw          $t0, 0x1714($at)
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x24050080	# addiu       $a1, $zero, 0x80
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	jal	spr_set_color
	.word	0x24070080	# addiu       $a3, $zero, 0x80
	.word	0x241900FF	# addiu       $t9, $zero, 0xFF
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x1000008C	# b           . + 4 + (0x8C << 2)
	.word	0xAC394664	# sw          $t9, 0x4664($at)
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x8C634658	# lw          $v1, 0x4658($v1)
	.word	0x00000000	# nop
	.word	0x18600038	# blez        $v1, . + 4 + (0x38 << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C421710	# lw          $v0, 0x1710($v0)
	.word	0x2463FFFF	# addiu       $v1, $v1, -0x1
	.word	0x14600008	# bnez        $v1, . + 4 + (0x8 << 2)
	.word	0x24420018	# addiu       $v0, $v0, 0x18
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC234658	# sw          $v1, 0x4658($at)
	.word	0x3C0E00F0	# lui         $t6, 0xF0
	.word	0x35CE00F0	# ori         $t6, $t6, 0xF0
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x1000007B	# b           . + 4 + (0x7B << 2)
	.word	0xAC2E77FC	# sw          $t6, 0x77FC($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC234658	# sw          $v1, 0x4658($at)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x0061001A	# div         $zero, $v1, $at
	.word	0x00006810	# mfhi        $t5
	.word	0x15A00021	# bnez        $t5, . + 4 + (0x21 << 2)
	.word	0x00000000	# nop
	.word	0x84430010	# lh          $v1, 0x10($v0)
	.word	0x84450012	# lh          $a1, 0x12($v0)
	.word	0x84480020	# lh          $t0, 0x20($v0)
	.word	0x84490022	# lh          $t1, 0x22($v0)
	.word	0x2463FFFF	# addiu       $v1, $v1, -0x1
	.word	0x24A50001	# addiu       $a1, $a1, 0x1
	.word	0x2508FFFF	# addiu       $t0, $t0, -0x1
	.word	0x2529FFFF	# addiu       $t1, $t1, -0x1
	.word	0x844F0008	# lh          $t7, 0x8($v0)
	.word	0x844A000A	# lh          $t2, 0xA($v0)
	.word	0xA44F0008	# sh          $t7, 0x8($v0)
	.word	0xA44A000A	# sh          $t2, 0xA($v0)
	.word	0x84460018	# lh          $a2, 0x18($v0)
	.word	0x8447001A	# lh          $a3, 0x1A($v0)
	.word	0xA4460018	# sh          $a2, 0x18($v0)
	.word	0xA447001A	# sh          $a3, 0x1A($v0)
	.word	0x00094C00	# sll         $t1, $t1, 16
	.word	0x00084400	# sll         $t0, $t0, 16
	.word	0x00052C00	# sll         $a1, $a1, 16
	.word	0x00031C00	# sll         $v1, $v1, 16
	.word	0x00031C03	# sra         $v1, $v1, 16
	.word	0xA4430010	# sh          $v1, 0x10($v0)
	.word	0x00052C03	# sra         $a1, $a1, 16
	.word	0x00084403	# sra         $t0, $t0, 16
	.word	0x00094C03	# sra         $t1, $t1, 16
	.word	0xA4490022	# sh          $t1, 0x22($v0)
	.word	0xA4480020	# sh          $t0, 0x20($v0)
	.word	0xA4450012	# sh          $a1, 0x12($v0)
	jal	ptr_debug_stub_10
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x10000055	# b           . + 4 + (0x55 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	jal	ptr_debug_stub_10
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x10000051	# b           . + 4 + (0x51 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C028006	# lui         $v0, 0x8006
	.word	0x8C42465C	# lw          $v0, 0x465C($v0)
	.word	0x00000000	# nop
	.word	0x10400020	# beqz        $v0, . + 4 + (0x20 << 2)
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x2442FFFE	# addiu       $v0, $v0, -0x2
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x00022840	# sll         $a1, $v0, 1
	.word	0x8D081714	# lw          $t0, 0x1714($t0)
	.word	0x24A5FFF8	# addiu       $a1, $a1, -0x8
	.word	0x30A5007F	# andi        $a1, $a1, 0x7F
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC22465C	# sw          $v0, 0x465C($at)
	.word	0x00A03021	# addu        $a2, $a1, $zero
	.word	0x00A03821	# addu        $a3, $a1, $zero
	jal	spr_set_color
	.word	0x01002021	# addu        $a0, $t0, $zero
	.word	0x3C028006	# lui         $v0, 0x8006
	.word	0x8C42465C	# lw          $v0, 0x465C($v0)
	.word	0x00000000	# nop
	.word	0x1C40003B	# bgtz        $v0, . + 4 + (0x3B << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D081714	# lw          $t0, 0x1714($t0)
	.word	0x3C1800F0	# lui         $t8, 0xF0
	.word	0x371800F0	# ori         $t8, $t8, 0xF0
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC3877FC	# sw          $t8, 0x77FC($at)
	.word	0x24050080	# addiu       $a1, $zero, 0x80
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x24070080	# addiu       $a3, $zero, 0x80
	jal	spr_set_color
	.word	0x01002021	# addu        $a0, $t0, $zero
	.word	0x1000002E	# b           . + 4 + (0x2E << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x01602021	# addu        $a0, $t3, $zero
	jal	ptr_debug_stub_10
	.word	0xAFAB0018	# sw          $t3, 0x18($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C421718	# lw          $v0, 0x1718($v0)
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
	.word	0x3C0C8007	# lui         $t4, 0x8007
	.word	0x8D8C780C	# lw          $t4, 0x780C($t4)
	.word	0x00000000	# nop
	.word	0x1580000D	# bnez        $t4, . + 4 + (0xD << 2)
	.word	0x00000000	# nop
	.word	0x3C198007	# lui         $t9, 0x8007
	.word	0x8F397804	# lw          $t9, 0x7804($t9)
	.word	0x3C0D800A	# lui         $t5, 0x800A
	.word	0x001970C0	# sll         $t6, $t9, 3
	.word	0x01D97023	# subu        $t6, $t6, $t9
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x25AD4234	# addiu       $t5, $t5, 0x4234
	.word	0x01CD2821	# addu        $a1, $t6, $t5
	jal	ptr_debug_stub_16
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0F8007	# lui         $t7, 0x8007
	.word	0x8DEF7804	# lw          $t7, 0x7804($t7)
	.word	0x3C0C800A	# lui         $t4, 0x800A
	.word	0x000FC0C0	# sll         $t8, $t7, 3
	.word	0x030FC023	# subu        $t8, $t8, $t7
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x258C4234	# addiu       $t4, $t4, 0x4234
	.word	0x030C2821	# addu        $a1, $t8, $t4
	jal	menu_draw_pointer_sprite
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	ptr_update_press_anim_and_draw
	.set	reorder
