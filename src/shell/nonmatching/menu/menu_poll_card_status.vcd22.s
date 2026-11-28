/*
 * menu_poll_card_status: NON_MATCHING in src/shell/menu.c; its words as the ROM has them (vcd22).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	menu_poll_card_status 2
menu_poll_card_status:
	.frame	$sp, 0, $31
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE9F7C	# lw          $t6, -0x6084($t6)
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0x11C00004	# beqz        $t6, . + 4 + (0x4 << 2)
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x15C100B6	# bne         $t6, $at, . + 4 + (0xB6 << 2)
	.word	0x00000000	# nop
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C639F84	# lw          $v1, -0x607C($v1)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x2862003D	# slti        $v0, $v1, 0x3D
	.word	0x38420001	# xori        $v0, $v0, 0x1
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x104000AE	# beqz        $v0, . + 4 + (0xAE << 2)
	.word	0xAC239F84	# sw          $v1, -0x607C($at)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF9F7C	# lw          $t7, -0x6084($t7)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x15E10008	# bne         $t7, $at, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x3C188006	# lui         $t8, 0x8006
	.word	0x8F186A88	# lw          $t8, 0x6A88($t8)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x13010003	# beq         $t8, $at, . + 4 + (0x3 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x100000C5	# b           . + 4 + (0xC5 << 2)
	.word	0xAC20B014	# sw          $zero, -0x4FEC($at)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC239F84	# sw          $v1, -0x607C($at)
	jal	cdp_check_disc_status
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F399F48	# lw          $t9, -0x60B8($t9)
	.word	0x00000000	# nop
	.word	0x1320000E	# beqz        $t9, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x3C088006	# lui         $t0, 0x8006
	.word	0x8D08B014	# lw          $t0, -0x4FEC($t0)
	.word	0x00000000	# nop
	.word	0x15000009	# bnez        $t0, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	jal	cdp_reset_ui_for_no_disc
	.word	0x00000000	# nop
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC209F88	# sw          $zero, -0x6078($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xAC29B014	# sw          $t1, -0x4FEC($at)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4A9F44	# lw          $t2, -0x60BC($t2)
	.word	0x00000000	# nop
	.word	0x11400004	# beqz        $t2, . + 4 + (0x4 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC20B014	# sw          $zero, -0x4FEC($at)
	jal	cdp_check_disc_status
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6B9F48	# lw          $t3, -0x60B8($t3)
	.word	0x00000000	# nop
	.word	0x1560007E	# bnez        $t3, . + 4 + (0x7E << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8C9F44	# lw          $t4, -0x60BC($t4)
	.word	0x00000000	# nop
	.word	0x15800079	# bnez        $t4, . + 4 + (0x79 << 2)
	.word	0x00000000	# nop
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DAD9F88	# lw          $t5, -0x6078($t5)
	.word	0x00000000	# nop
	.word	0x15A00074	# bnez        $t5, . + 4 + (0x74 << 2)
	.word	0x00000000	# nop
	jal	cdp_check_disc_status
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x18400070	# blez        $v0, . + 4 + (0x70 << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE9F7C	# lw          $t6, -0x6084($t6)
	.word	0x00000000	# nop
	.word	0x15C0005B	# bnez        $t6, . + 4 + (0x5B << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF9F4C	# lw          $t7, -0x60B4($t7)
	.word	0x00000000	# nop
	.word	0x11E0002E	# beqz        $t7, . + 4 + (0x2E << 2)
	.word	0x00000000	# nop
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F189F40	# lw          $t8, -0x60C0($t8)
	.word	0x00000000	# nop
	.word	0x13000003	# beqz        $t8, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	jal	cd_cmd_readtoc
	.word	0x00000000	# nop
	jal	cdp_check_disc_status
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x1840005B	# blez        $v0, . + 4 + (0x5B << 2)
	.word	0x00000000	# nop
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F399F4C	# lw          $t9, -0x60B4($t9)
	.word	0x00000000	# nop
	.word	0x13200056	# beqz        $t9, . + 4 + (0x56 << 2)
	.word	0x00000000	# nop
	jal	VSync
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	ResetGraph
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	jal	shell_check_disc_and_show_logo
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x1840004E	# blez        $v0, . + 4 + (0x4E << 2)
	.word	0x00000000	# nop
	jal	PadStop
	.word	0x00000000	# nop
	.word	0x24080001	# addiu       $t0, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC289F88	# sw          $t0, -0x6078($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC209F48	# sw          $zero, -0x60B8($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC209F44	# sw          $zero, -0x60BC($at)
	jal	VSync
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	ResetGraph
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	jal	cdp_remove_event_handlers
	.word	0x00000000	# nop
	jal	gfx_stop_frame_queue
	.word	0x00000000	# nop
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000005C	# b           . + 4 + (0x5C << 2)
	.word	0xAC299F78	# sw          $t1, -0x6088($at)
	jal	cdp_check_video_cd
	.word	0x00000000	# nop
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4A9F4C	# lw          $t2, -0x60B4($t2)
	.word	0x00000000	# nop
	.word	0x1540000A	# bnez        $t2, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6B9F50	# lw          $t3, -0x60B0($t3)
	.word	0x00000000	# nop
	.word	0x15600005	# bnez        $t3, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x240C0004	# addiu       $t4, $zero, 0x4
	.word	0x3C01800F	# lui         $at, 0x800F
	.word	0x1000004C	# b           . + 4 + (0x4C << 2)
	.word	0xAC2CA8D0	# sw          $t4, -0x5730($at)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DAD9F50	# lw          $t5, -0x60B0($t5)
	.word	0x00000000	# nop
	.word	0x11A00024	# beqz        $t5, . + 4 + (0x24 << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE9F68	# lw          $t6, -0x6098($t6)
	.word	0x00000000	# nop
	.word	0x15C0001F	# bnez        $t6, . + 4 + (0x1F << 2)
	.word	0x00000000	# nop
	jal	cdp_read_toc
	.word	0x00000000	# nop
	.word	0x1040001B	# beqz        $v0, . + 4 + (0x1B << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC209F54	# sw          $zero, -0x60AC($at)
	.word	0x3C01800F	# lui         $at, 0x800F
	.word	0x240F0003	# addiu       $t7, $zero, 0x3
	.word	0xAC2FA8D0	# sw          $t7, -0x5730($at)
	jal	cdp_set_ui_ready
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x24180001	# addiu       $t8, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000034	# b           . + 4 + (0x34 << 2)
	.word	0xAC389F80	# sw          $t8, -0x6080($at)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F399F7C	# lw          $t9, -0x6084($t9)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x1721000C	# bne         $t9, $at, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	jal	cdp_read_toc
	.word	0x00000000	# nop
	.word	0x10400008	# beqz        $v0, . + 4 + (0x8 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC209F54	# sw          $zero, -0x60AC($at)
	jal	cdp_set_ui_ready
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x24080001	# addiu       $t0, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000024	# b           . + 4 + (0x24 << 2)
	.word	0xAC289F80	# sw          $t0, -0x6080($at)
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D299F7C	# lw          $t1, -0x6084($t1)
	.word	0x00000000	# nop
	.word	0x15200020	# bnez        $t1, . + 4 + (0x20 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4A9F4C	# lw          $t2, -0x60B4($t2)
	.word	0x00000000	# nop
	.word	0x1540001B	# bnez        $t2, . + 4 + (0x1B << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6B9F50	# lw          $t3, -0x60B0($t3)
	.word	0x00000000	# nop
	.word	0x15600016	# bnez        $t3, . + 4 + (0x16 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8C9F48	# lw          $t4, -0x60B8($t4)
	.word	0x00000000	# nop
	.word	0x15800011	# bnez        $t4, . + 4 + (0x11 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DAD9F44	# lw          $t5, -0x60BC($t5)
	.word	0x00000000	# nop
	.word	0x15A0000C	# bnez        $t5, . + 4 + (0xC << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE9F68	# lw          $t6, -0x6098($t6)
	.word	0x00000000	# nop
	.word	0x11C00007	# beqz        $t6, . + 4 + (0x7 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	jal	cdp_check_video_cd
	.word	0x00000000	# nop
	.word	0x240F0004	# addiu       $t7, $zero, 0x4
	.word	0x3C01800F	# lui         $at, 0x800F
	.word	0xAC2FA8D0	# sw          $t7, -0x5730($at)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	menu_poll_card_status
	.set	reorder
