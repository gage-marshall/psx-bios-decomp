/*
 * menu_poll_card_status: NON_MATCHING in src/shell/menu.c; its words as the ROM has them (us20).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	menu_poll_card_status 2
menu_poll_card_status:
	.frame	$sp, 0, $31
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE97C4	# lw          $t6, -0x683C($t6)
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0x11C00004	# beqz        $t6, . + 4 + (0x4 << 2)
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x15C100A2	# bne         $t6, $at, . + 4 + (0xA2 << 2)
	.word	0x00000000	# nop
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C6397CC	# lw          $v1, -0x6834($v1)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x2862003D	# slti        $v0, $v1, 0x3D
	.word	0x38420001	# xori        $v0, $v0, 0x1
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x1040009A	# beqz        $v0, . + 4 + (0x9A << 2)
	.word	0xAC2397CC	# sw          $v1, -0x6834($at)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF97C4	# lw          $t7, -0x683C($t7)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x15E10008	# bne         $t7, $at, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x3C188006	# lui         $t8, 0x8006
	.word	0x8F1862F8	# lw          $t8, 0x62F8($t8)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x13010003	# beq         $t8, $at, . + 4 + (0x3 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x100000AF	# b           . + 4 + (0xAF << 2)
	.word	0xAC20A8C4	# sw          $zero, -0x573C($at)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2397CC	# sw          $v1, -0x6834($at)
	jal	cdp_check_disc_status
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F399794	# lw          $t9, -0x686C($t9)
	.word	0x00000000	# nop
	.word	0x1320000E	# beqz        $t9, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x3C088006	# lui         $t0, 0x8006
	.word	0x8D08A8C4	# lw          $t0, -0x573C($t0)
	.word	0x00000000	# nop
	.word	0x15000009	# bnez        $t0, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	jal	cdp_reset_ui_for_no_disc
	.word	0x00000000	# nop
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2097D0	# sw          $zero, -0x6830($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xAC29A8C4	# sw          $t1, -0x573C($at)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4A9790	# lw          $t2, -0x6870($t2)
	.word	0x00000000	# nop
	.word	0x11400004	# beqz        $t2, . + 4 + (0x4 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC20A8C4	# sw          $zero, -0x573C($at)
	jal	cdp_check_disc_status
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6B9794	# lw          $t3, -0x686C($t3)
	.word	0x00000000	# nop
	.word	0x1560006A	# bnez        $t3, . + 4 + (0x6A << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8C9790	# lw          $t4, -0x6870($t4)
	.word	0x00000000	# nop
	.word	0x15800065	# bnez        $t4, . + 4 + (0x65 << 2)
	.word	0x00000000	# nop
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DAD97D0	# lw          $t5, -0x6830($t5)
	.word	0x00000000	# nop
	.word	0x15A00060	# bnez        $t5, . + 4 + (0x60 << 2)
	.word	0x00000000	# nop
	jal	cdp_check_disc_status
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x1840005C	# blez        $v0, . + 4 + (0x5C << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE97C4	# lw          $t6, -0x683C($t6)
	.word	0x00000000	# nop
	.word	0x15C00047	# bnez        $t6, . + 4 + (0x47 << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF9798	# lw          $t7, -0x6868($t7)
	.word	0x00000000	# nop
	.word	0x11E0001C	# beqz        $t7, . + 4 + (0x1C << 2)
	.word	0x00000000	# nop
	jal	VSync
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	ResetGraph
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	jal	shell_check_disc_and_show_logo
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x1840004A	# blez        $v0, . + 4 + (0x4A << 2)
	.word	0x00000000	# nop
	jal	PadStop
	.word	0x00000000	# nop
	.word	0x24180001	# addiu       $t8, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC3897D0	# sw          $t8, -0x6830($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC209794	# sw          $zero, -0x686C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC209790	# sw          $zero, -0x6870($at)
	jal	VSync
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	ResetGraph
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	jal	cdp_remove_event_handlers
	.word	0x00000000	# nop
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000058	# b           . + 4 + (0x58 << 2)
	.word	0xAC3997C0	# sw          $t9, -0x6840($at)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D089798	# lw          $t0, -0x6868($t0)
	.word	0x00000000	# nop
	.word	0x1500000A	# bnez        $t0, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29979C	# lw          $t1, -0x6864($t1)
	.word	0x00000000	# nop
	.word	0x15200005	# bnez        $t1, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x240A0004	# addiu       $t2, $zero, 0x4
	.word	0x3C01800F	# lui         $at, 0x800F
	.word	0x1000004A	# b           . + 4 + (0x4A << 2)
	.word	0xAC2AA120	# sw          $t2, -0x5EE0($at)
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6B979C	# lw          $t3, -0x6864($t3)
	.word	0x00000000	# nop
	.word	0x11600024	# beqz        $t3, . + 4 + (0x24 << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8C97B0	# lw          $t4, -0x6850($t4)
	.word	0x00000000	# nop
	.word	0x1580001F	# bnez        $t4, . + 4 + (0x1F << 2)
	.word	0x00000000	# nop
	jal	cdp_read_toc
	.word	0x00000000	# nop
	.word	0x1040001B	# beqz        $v0, . + 4 + (0x1B << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2097A0	# sw          $zero, -0x6860($at)
	.word	0x3C01800F	# lui         $at, 0x800F
	.word	0x240D0003	# addiu       $t5, $zero, 0x3
	.word	0xAC2DA120	# sw          $t5, -0x5EE0($at)
	jal	cdp_set_ui_ready
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000032	# b           . + 4 + (0x32 << 2)
	.word	0xAC2E97C8	# sw          $t6, -0x6838($at)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF97C4	# lw          $t7, -0x683C($t7)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x15E1000C	# bne         $t7, $at, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	jal	cdp_read_toc
	.word	0x00000000	# nop
	.word	0x10400008	# beqz        $v0, . + 4 + (0x8 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2097A0	# sw          $zero, -0x6860($at)
	jal	cdp_set_ui_ready
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x24180001	# addiu       $t8, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000022	# b           . + 4 + (0x22 << 2)
	.word	0xAC3897C8	# sw          $t8, -0x6838($at)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F3997C4	# lw          $t9, -0x683C($t9)
	.word	0x00000000	# nop
	.word	0x1720001E	# bnez        $t9, . + 4 + (0x1E << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D089798	# lw          $t0, -0x6868($t0)
	.word	0x00000000	# nop
	.word	0x15000019	# bnez        $t0, . + 4 + (0x19 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29979C	# lw          $t1, -0x6864($t1)
	.word	0x00000000	# nop
	.word	0x15200014	# bnez        $t1, . + 4 + (0x14 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4A9794	# lw          $t2, -0x686C($t2)
	.word	0x00000000	# nop
	.word	0x1540000F	# bnez        $t2, . + 4 + (0xF << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6B9790	# lw          $t3, -0x6870($t3)
	.word	0x00000000	# nop
	.word	0x1560000A	# bnez        $t3, . + 4 + (0xA << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8C97B0	# lw          $t4, -0x6850($t4)
	.word	0x00000000	# nop
	.word	0x11800005	# beqz        $t4, . + 4 + (0x5 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x240D0004	# addiu       $t5, $zero, 0x4
	.word	0x3C01800F	# lui         $at, 0x800F
	.word	0xAC2DA120	# sw          $t5, -0x5EE0($at)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.end	menu_poll_card_status
	.set	reorder
