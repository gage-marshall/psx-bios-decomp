/*
 * ptr_hit_test_buttons: NON_MATCHING in src/shell/pointer.c; its words as the ROM has them (eu30).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	ptr_hit_test_buttons 2
ptr_hit_test_buttons:
	.frame	$sp, 0, $31
	.word	0x27BDFFA8	# addiu       $sp, $sp, -0x58
	.word	0x3C0E8006	# lui         $t6, 0x8006
	.word	0xAFB10028	# sw          $s1, 0x28($sp)
	.word	0x8DCE4A74	# lw          $t6, 0x4A74($t6)
	.word	0xAFB00024	# sw          $s0, 0x24($sp)
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	.word	0xAFA60060	# sw          $a2, 0x60($sp)
	.word	0x00808021	# addu        $s0, $a0, $zero
	.word	0x00A08821	# addu        $s1, $a1, $zero
	.word	0x11C00005	# beqz        $t6, . + 4 + (0x5 << 2)
	.word	0xAFA70064	# sw          $a3, 0x64($sp)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC204A74	# sw          $zero, 0x4A74($at)
	jal	ptr_debug_stub_14
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	obj_get_selected_id
	.word	0x00000000	# nop
	.word	0x3C0A800D	# lui         $t2, 0x800D
	.word	0x254AC4C8	# addiu       $t2, $t2, -0x3B38
	.word	0x00004821	# addu        $t1, $zero, $zero
	.word	0x8D480004	# lw          $t0, 0x4($t2)
	.word	0x00000000	# nop
	.word	0x11000006	# beqz        $t0, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x14480004	# bne         $v0, $t0, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x8D430000	# lw          $v1, 0x0($t2)
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x1000FFF6	# b           . + 4 + (-0xA << 2)
	.word	0x254A0688	# addiu       $t2, $t2, 0x688
	.word	0x3C0F8007	# lui         $t7, 0x8007
	.word	0x8DEF79BC	# lw          $t7, 0x79BC($t7)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x15E1001B	# bne         $t7, $at, . + 4 + (0x1B << 2)
	.word	0x00000000	# nop
	.word	0x3C188006	# lui         $t8, 0x8006
	.word	0x8F184A5C	# lw          $t8, 0x4A5C($t8)
	.word	0x00000000	# nop
	.word	0x17000016	# bnez        $t8, . + 4 + (0x16 << 2)
	.word	0x2A0100BE	# slti        $at, $s0, 0xBE
	.word	0x14200009	# bnez        $at, . + 4 + (0x9 << 2)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x14610008	# bne         $v1, $at, . + 4 + (0x8 << 2)
	.word	0x2A0101A9	# slti        $at, $s0, 0x1A9
	.word	0x8FAE0068	# lw          $t6, 0x68($sp)
	.word	0x3C192000	# lui         $t9, 0x2000
	.word	0x37392000	# ori         $t9, $t9, 0x2000
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x100000DD	# b           . + 4 + (0xDD << 2)
	.word	0xADD90000	# sw          $t9, 0x0($t6)
	.word	0x2A0101A9	# slti        $at, $s0, 0x1A9
	.word	0x10200009	# beqz        $at, . + 4 + (0x9 << 2)
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0x14610007	# bne         $v1, $at, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x8FB80068	# lw          $t8, 0x68($sp)
	.word	0x3C0F8000	# lui         $t7, 0x8000
	.word	0x35EF8000	# ori         $t7, $t7, 0x8000
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x100000D2	# b           . + 4 + (0xD2 << 2)
	.word	0xAF0F0000	# sw          $t7, 0x0($t8)
	.word	0x3C198006	# lui         $t9, 0x8006
	.word	0x8F394A80	# lw          $t9, 0x4A80($t9)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x001970C0	# sll         $t6, $t9, 3
	.word	0x01D97023	# subu        $t6, $t6, $t9
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x25EF1A20	# addiu       $t7, $t7, 0x1A20
	.word	0x01CF1821	# addu        $v1, $t6, $t7
	.word	0x84780048	# lh          $t8, 0x48($v1)
	.word	0x846E0046	# lh          $t6, 0x46($v1)
	.word	0x3C0B8007	# lui         $t3, 0x8007
	.word	0x3C0A800D	# lui         $t2, 0x800D
	.word	0x3C1F800D	# lui         $ra, 0x800D
	.word	0x8D6B79B4	# lw          $t3, 0x79B4($t3)
	.word	0x27FFC504	# addiu       $ra, $ra, -0x3AFC
	.word	0x254AC4C8	# addiu       $t2, $t2, -0x3B38
	.word	0x00004821	# addu        $t1, $zero, $zero
	.word	0x240C0060	# addiu       $t4, $zero, 0x60
	.word	0x240D03FE	# addiu       $t5, $zero, 0x3FE
	.word	0x00000000	# nop
	.word	0x07010002	# bgez        $t8, . + 4 + (0x2 << 2)
	.word	0x03000821	# addu        $at, $t8, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x0001C843	# sra         $t9, $at, 1
	.word	0x02198021	# addu        $s0, $s0, $t9
	.word	0x00000000	# nop
	.word	0x05C10002	# bgez        $t6, . + 4 + (0x2 << 2)
	.word	0x01C00821	# addu        $at, $t6, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00017843	# sra         $t7, $at, 1
	.word	0x022F8821	# addu        $s1, $s1, $t7
	.word	0x8D480004	# lw          $t0, 0x4($t2)
	.word	0x00000000	# nop
	.word	0x1100008A	# beqz        $t0, . + 4 + (0x8A << 2)
	.word	0x00000000	# nop
	.word	0x8D580034	# lw          $t8, 0x34($t2)
	.word	0x00000000	# nop
	.word	0x13000086	# beqz        $t8, . + 4 + (0x86 << 2)
	.word	0x00000000	# nop
	.word	0x000BC8C0	# sll         $t9, $t3, 3
	.word	0x032BC823	# subu        $t9, $t9, $t3
	.word	0x0019C900	# sll         $t9, $t9, 4
	.word	0x01597021	# addu        $t6, $t2, $t9
	.word	0x8DCF00A8	# lw          $t7, 0xA8($t6)
	.word	0x00000000	# nop
	.word	0x11AF007E	# beq         $t5, $t7, . + 4 + (0x7E << 2)
	.word	0x00000000	# nop
	.word	0x0009C080	# sll         $t8, $t1, 2
	.word	0x0309C023	# subu        $t8, $t8, $t1
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x0309C021	# addu        $t8, $t8, $t1
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x0309C021	# addu        $t8, $t8, $t1
	.word	0x000B70C0	# sll         $t6, $t3, 3
	.word	0x01CB7023	# subu        $t6, $t6, $t3
	.word	0x0018C0C0	# sll         $t8, $t8, 3
	.word	0x03F8C821	# addu        $t9, $ra, $t8
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x032E1821	# addu        $v1, $t9, $t6
	.word	0xAFA30038	# sw          $v1, 0x38($sp)
	.word	0x8D440014	# lw          $a0, 0x14($t2)
	.word	0x8D460018	# lw          $a2, 0x18($t2)
	.word	0x846F0042	# lh          $t7, 0x42($v1)
	.word	0x84790044	# lh          $t9, 0x44($v1)
	.word	0x04810002	# bgez        $a0, . + 4 + (0x2 << 2)
	.word	0x00800821	# addu        $at, $a0, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x0001C043	# sra         $t8, $at, 1
	.word	0x01F82823	# subu        $a1, $t7, $t8
	.word	0x04C10002	# bgez        $a2, . + 4 + (0x2 << 2)
	.word	0x00C00821	# addu        $at, $a2, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00017043	# sra         $t6, $at, 1
	.word	0x00B0082A	# slt         $at, $a1, $s0
	.word	0x10200061	# beqz        $at, . + 4 + (0x61 << 2)
	.word	0x032E3823	# subu        $a3, $t9, $t6
	.word	0x00A47821	# addu        $t7, $a1, $a0
	.word	0x020F082A	# slt         $at, $s0, $t7
	.word	0x1020005D	# beqz        $at, . + 4 + (0x5D << 2)
	.word	0x00F1082A	# slt         $at, $a3, $s1
	.word	0x1020005B	# beqz        $at, . + 4 + (0x5B << 2)
	.word	0x00000000	# nop
	.word	0x00E6C021	# addu        $t8, $a3, $a2
	.word	0x0238082A	# slt         $at, $s1, $t8
	.word	0x10200058	# beqz        $at, . + 4 + (0x58 << 2)
	.word	0x25290001	# addiu       $t1, $t1, 0x1
	.word	0x10480019	# beq         $v0, $t0, . + 4 + (0x19 << 2)
	.word	0x8FB80038	# lw          $t8, 0x38($sp)
	.word	0x8D59002C	# lw          $t9, 0x2C($t2)
	.word	0x00000000	# nop
	.word	0x332E0020	# andi        $t6, $t9, 0x20
	.word	0x15C00014	# bnez        $t6, . + 4 + (0x14 << 2)
	.word	0x8FB80038	# lw          $t8, 0x38($sp)
	.word	0x3C0F8007	# lui         $t7, 0x8007
	.word	0x8DEF79BC	# lw          $t7, 0x79BC($t7)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x15E10009	# bne         $t7, $at, . + 4 + (0x9 << 2)
	.word	0x24010016	# addiu       $at, $zero, 0x16
	.word	0x15010008	# bne         $t0, $at, . + 4 + (0x8 << 2)
	.word	0x01002021	# addu        $a0, $t0, $zero
	.word	0x2404000A	# addiu       $a0, $zero, 0xA
	jal	obj_select
	.word	0xAFAA0034	# sw          $t2, 0x34($sp)
	.word	0x8FAA0034	# lw          $t2, 0x34($sp)
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x8FB80038	# lw          $t8, 0x38($sp)
	.word	0x01002021	# addu        $a0, $t0, $zero
	jal	obj_select
	.word	0xAFAA0034	# sw          $t2, 0x34($sp)
	.word	0x8FAA0034	# lw          $t2, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x8FB80038	# lw          $t8, 0x38($sp)
	.word	0x8FB90060	# lw          $t9, 0x60($sp)
	.word	0x3C0E8004	# lui         $t6, 0x8004
	.word	0xAF380000	# sw          $t8, 0x0($t9)
	.word	0x8D420034	# lw          $v0, 0x34($t2)
	.word	0x25CEAEE4	# addiu       $t6, $t6, -0x511C
	.word	0x15C20013	# bne         $t6, $v0, . + 4 + (0x13 << 2)
	.word	0x00000000	# nop
	.word	0x8D4F002C	# lw          $t7, 0x2C($t2)
	.word	0x00000000	# nop
	.word	0x31F80020	# andi        $t8, $t7, 0x20
	.word	0x1700002F	# bnez        $t8, . + 4 + (0x2F << 2)
	.word	0x00000000	# nop
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	jal	mc_select_entry
	.word	0xAFAA0034	# sw          $t2, 0x34($sp)
	.word	0x8FAA0034	# lw          $t2, 0x34($sp)
	jal	mc_select_entry
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x8FAA0034	# lw          $t2, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x8D440004	# lw          $a0, 0x4($t2)
	jal	mc_select_entry
	.word	0x00000000	# nop
	.word	0x10000022	# b           . + 4 + (0x22 << 2)
	.word	0x00000000	# nop
	.word	0x3C198006	# lui         $t9, 0x8006
	.word	0x8F394AA0	# lw          $t9, 0x4AA0($t9)
	.word	0x00000000	# nop
	.word	0x1320001D	# beqz        $t9, . + 4 + (0x1D << 2)
	.word	0x00000000	# nop
	la	$14, mc_handle_pad_no_card
	.word	0x15C2000B	# bne         $t6, $v0, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x8FAF0064	# lw          $t7, 0x64($sp)
	.word	0x3C0100F0	# lui         $at, 0xF0
	.word	0x342100F0	# ori         $at, $at, 0xF0
	.word	0x01E1C024	# and         $t8, $t7, $at
	.word	0x13000005	# beqz        $t8, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	ptr_start_press_anim
	.word	0x00000000	# nop
	.word	0x10000036	# b           . + 4 + (0x36 << 2)
	.word	0x2402FFFE	# addiu       $v0, $zero, -0x2
	la	$25, cdp_exit_to_main_menu
	.word	0x1722000B	# bne         $t9, $v0, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x8FAE0064	# lw          $t6, 0x64($sp)
	.word	0x3C0100F0	# lui         $at, 0xF0
	.word	0x342100F0	# ori         $at, $at, 0xF0
	.word	0x01C17824	# and         $t7, $t6, $at
	.word	0x11E00005	# beqz        $t7, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	ptr_start_press_anim
	.word	0x00000000	# nop
	.word	0x10000028	# b           . + 4 + (0x28 << 2)
	.word	0x2402FFFE	# addiu       $v0, $zero, -0x2
	.word	0x10000026	# b           . + 4 + (0x26 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x25290001	# addiu       $t1, $t1, 0x1
	.word	0x152CFF71	# bne         $t1, $t4, . + 4 + (-0x8F << 2)
	.word	0x254A0688	# addiu       $t2, $t2, 0x688
	.word	0x3C188007	# lui         $t8, 0x8007
	.word	0x8F1879BC	# lw          $t8, 0x79BC($t8)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x1701001E	# bne         $t8, $at, . + 4 + (0x1E << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C198006	# lui         $t9, 0x8006
	.word	0x8F394A5C	# lw          $t9, 0x4A5C($t9)
	.word	0x00000000	# nop
	.word	0x17200018	# bnez        $t9, . + 4 + (0x18 << 2)
	.word	0x2A210047	# slti        $at, $s1, 0x47
	.word	0x14200016	# bnez        $at, . + 4 + (0x16 << 2)
	.word	0x2A21014C	# slti        $at, $s1, 0x14C
	.word	0x10200014	# beqz        $at, . + 4 + (0x14 << 2)
	.word	0x2A01001B	# slti        $at, $s0, 0x1B
	.word	0x14200009	# bnez        $at, . + 4 + (0x9 << 2)
	.word	0x2A0100BD	# slti        $at, $s0, 0xBD
	.word	0x10200008	# beqz        $at, . + 4 + (0x8 << 2)
	.word	0x2A01019B	# slti        $at, $s0, 0x19B
	jal	mc_select_entry
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	jal	mc_select_entry
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x2A01019B	# slti        $at, $s0, 0x19B
	.word	0x14200007	# bnez        $at, . + 4 + (0x7 << 2)
	.word	0x2A01023D	# slti        $at, $s0, 0x23D
	.word	0x10200006	# beqz        $at, . + 4 + (0x6 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	jal	mc_select_entry
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	jal	mc_select_entry
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x8FB10028	# lw          $s1, 0x28($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0058	# addiu       $sp, $sp, 0x58
	.end	ptr_hit_test_buttons
	.set	reorder
