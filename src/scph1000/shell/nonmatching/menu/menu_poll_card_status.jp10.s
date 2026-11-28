/*
 * menu_poll_card_status: NON_MATCHING in src/scph1000/shell/menu.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	menu_poll_card_status 2
menu_poll_card_status:
	.frame	$sp, 0, $31
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCECC3C	# lw          $t6, -0x33C4($t6)
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0x11C00004	# beqz        $t6, . + 4 + (0x4 << 2)
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x15C100B0	# bne         $t6, $at, . + 4 + (0xB0 << 2)
	.word	0x00000000	# nop
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63CC44	# lw          $v1, -0x33BC($v1)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x2862003D	# slti        $v0, $v1, 0x3D
	.word	0x38420001	# xori        $v0, $v0, 0x1
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x104000A8	# beqz        $v0, . + 4 + (0xA8 << 2)
	.word	0xAC23CC44	# sw          $v1, -0x33BC($at)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFCC3C	# lw          $t7, -0x33C4($t7)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x15E10008	# bne         $t7, $at, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x3C188006	# lui         $t8, 0x8006
	.word	0x8F18721C	# lw          $t8, 0x721C($t8)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x13010003	# beq         $t8, $at, . + 4 + (0x3 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x100000C3	# b           . + 4 + (0xC3 << 2)
	.word	0xAC2097B8	# sw          $zero, -0x6848($at)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC23CC44	# sw          $v1, -0x33BC($at)
	jal	cdp_check_disc_status
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39CC04	# lw          $t9, -0x33FC($t9)
	.word	0x00000000	# nop
	.word	0x1320000E	# beqz        $t9, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x3C088006	# lui         $t0, 0x8006
	.word	0x8D0897B8	# lw          $t0, -0x6848($t0)
	.word	0x00000000	# nop
	.word	0x15000009	# bnez        $t0, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	jal	cdp_reset_ui_for_no_disc
	.word	0x00000000	# nop
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC48	# sw          $zero, -0x33B8($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xAC2997B8	# sw          $t1, -0x6848($at)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4ACC00	# lw          $t2, -0x3400($t2)
	.word	0x00000000	# nop
	.word	0x11400004	# beqz        $t2, . + 4 + (0x4 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2097B8	# sw          $zero, -0x6848($at)
	jal	cdp_check_disc_status
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BCC04	# lw          $t3, -0x33FC($t3)
	.word	0x00000000	# nop
	.word	0x15600078	# bnez        $t3, . + 4 + (0x78 << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CCC00	# lw          $t4, -0x3400($t4)
	.word	0x00000000	# nop
	.word	0x15800073	# bnez        $t4, . + 4 + (0x73 << 2)
	.word	0x00000000	# nop
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADCC48	# lw          $t5, -0x33B8($t5)
	.word	0x00000000	# nop
	.word	0x15A0006E	# bnez        $t5, . + 4 + (0x6E << 2)
	.word	0x00000000	# nop
	jal	cdp_check_disc_status
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x1840006A	# blez        $v0, . + 4 + (0x6A << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCECC3C	# lw          $t6, -0x33C4($t6)
	.word	0x00000000	# nop
	.word	0x15C00053	# bnez        $t6, . + 4 + (0x53 << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFCC08	# lw          $t7, -0x33F8($t7)
	.word	0x00000000	# nop
	.word	0x11E00019	# beqz        $t7, . + 4 + (0x19 << 2)
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	jal	printf
	.word	0x248497BC	# addiu       $a0, $a0, -0x6844
	jal	PadStop
	.word	0x00000000	# nop
	jal	ResetGraph
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	jal	shell_check_disc_and_show_logo
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x24180001	# addiu       $t8, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC38CC48	# sw          $t8, -0x33B8($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC04	# sw          $zero, -0x33FC($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC00	# sw          $zero, -0x3400($at)
	jal	ResetGraph
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	jal	cdp_remove_event_handlers
	.word	0x00000000	# nop
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000006F	# b           . + 4 + (0x6F << 2)
	.word	0xAC39CC38	# sw          $t9, -0x33C8($at)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08CC08	# lw          $t0, -0x33F8($t0)
	.word	0x00000000	# nop
	.word	0x15000010	# bnez        $t0, . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29CC0C	# lw          $t1, -0x33F4($t1)
	.word	0x00000000	# nop
	.word	0x1520000B	# bnez        $t1, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	jal	SetGraphDebug
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x240A0004	# addiu       $t2, $zero, 0x4
	.word	0x3C018011	# lui         $at, 0x8011
	.word	0xAC2A8140	# sw          $t2, -0x7EC0($at)
	.word	0x3C018011	# lui         $at, 0x8011
	.word	0xAC208144	# sw          $zero, -0x7EBC($at)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x1000005B	# b           . + 4 + (0x5B << 2)
	.word	0xAC20D57C	# sw          $zero, -0x2A84($at)
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BCC0C	# lw          $t3, -0x33F4($t3)
	.word	0x00000000	# nop
	.word	0x1160002F	# beqz        $t3, . + 4 + (0x2F << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CCC20	# lw          $t4, -0x33E0($t4)
	.word	0x00000000	# nop
	.word	0x1580002A	# bnez        $t4, . + 4 + (0x2A << 2)
	.word	0x00000000	# nop
	jal	SetGraphDebug
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	jal	cdp_read_toc
	.word	0x00000000	# nop
	.word	0x10400024	# beqz        $v0, . + 4 + (0x24 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC10	# sw          $zero, -0x33F0($at)
	.word	0x3C018011	# lui         $at, 0x8011
	.word	0x240D0003	# addiu       $t5, $zero, 0x3
	.word	0xAC2D8140	# sw          $t5, -0x7EC0($at)
	.word	0x3C018011	# lui         $at, 0x8011
	.word	0xAC208144	# sw          $zero, -0x7EBC($at)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xAC20D57C	# sw          $zero, -0x2A84($at)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x240E0003	# addiu       $t6, $zero, 0x3
	.word	0xAC2ED570	# sw          $t6, -0x2A90($at)
	jal	cdp_set_ui_ready
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x240F0001	# addiu       $t7, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000003A	# b           . + 4 + (0x3A << 2)
	.word	0xAC2FCC40	# sw          $t7, -0x33C0($at)
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CC3C	# lw          $t8, -0x33C4($t8)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x1701000E	# bne         $t8, $at, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	jal	SetGraphDebug
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	jal	cdp_read_toc
	.word	0x00000000	# nop
	.word	0x10400008	# beqz        $v0, . + 4 + (0x8 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC10	# sw          $zero, -0x33F0($at)
	jal	cdp_set_ui_ready
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000028	# b           . + 4 + (0x28 << 2)
	.word	0xAC39CC40	# sw          $t9, -0x33C0($at)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08CC3C	# lw          $t0, -0x33C4($t0)
	.word	0x00000000	# nop
	.word	0x15000024	# bnez        $t0, . + 4 + (0x24 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29CC08	# lw          $t1, -0x33F8($t1)
	.word	0x00000000	# nop
	.word	0x1520001F	# bnez        $t1, . + 4 + (0x1F << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4ACC0C	# lw          $t2, -0x33F4($t2)
	.word	0x00000000	# nop
	.word	0x1540001A	# bnez        $t2, . + 4 + (0x1A << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BCC04	# lw          $t3, -0x33FC($t3)
	.word	0x00000000	# nop
	.word	0x15600015	# bnez        $t3, . + 4 + (0x15 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CCC00	# lw          $t4, -0x3400($t4)
	.word	0x00000000	# nop
	.word	0x15800010	# bnez        $t4, . + 4 + (0x10 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADCC20	# lw          $t5, -0x33E0($t5)
	.word	0x00000000	# nop
	.word	0x11A0000B	# beqz        $t5, . + 4 + (0xB << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	jal	SetGraphDebug
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x240E0004	# addiu       $t6, $zero, 0x4
	.word	0x3C018011	# lui         $at, 0x8011
	.word	0xAC2E8140	# sw          $t6, -0x7EC0($at)
	.word	0x3C018011	# lui         $at, 0x8011
	.word	0xAC208144	# sw          $zero, -0x7EBC($at)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xAC20D57C	# sw          $zero, -0x2A84($at)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.end	menu_poll_card_status
	.set	reorder
