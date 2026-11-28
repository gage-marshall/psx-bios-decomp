/*
 * cdp_handle_number_key: NON_MATCHING in src/scph1000/shell/cdplayer.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_handle_number_key 2
cdp_handle_number_key:
	.frame	$sp, 0, $31
	.word	0x27BDFF50	# addiu       $sp, $sp, -0xB0
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0x00808021	# addu        $s0, $a0, $zero
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	jal	cdp_handle_pad_buttons
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x3C0100F0	# lui         $at, 0xF0
	.word	0x342100F0	# ori         $at, $at, 0xF0
	.word	0x02017024	# and         $t6, $s0, $at
	.word	0x11C001F7	# beqz        $t6, . + 4 + (0x1F7 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	jal	obj_get_selected_id
	.word	0x00000000	# nop
	.word	0x28410015	# slti        $at, $v0, 0x15
	.word	0x10200133	# beqz        $at, . + 4 + (0x133 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFCD84	# lw          $t7, -0x327C($t7)
	.word	0x00000000	# nop
	.word	0x15E00006	# bnez        $t7, . + 4 + (0x6 << 2)
	.word	0x2841000A	# slti        $at, $v0, 0xA
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x90A5CC85	# lbu         $a1, -0x337B($a1)
	.word	0x10000030	# b           . + 4 + (0x30 << 2)
	.word	0x2406FFFF	# addiu       $a2, $zero, -0x1
	.word	0x2841000A	# slti        $at, $v0, 0xA
	.word	0x14200002	# bnez        $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CD98	# lw          $t8, -0x3268($t8)
	.word	0x2406FFFF	# addiu       $a2, $zero, -0x1
	.word	0x1306000E	# beq         $t8, $a2, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x0018C880	# sll         $t9, $t8, 2
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x0338C821	# addu        $t9, $t9, $t8
	.word	0x90A5CC85	# lbu         $a1, -0x337B($a1)
	.word	0xAC23CD9C	# sw          $v1, -0x3264($at)
	.word	0x0019C840	# sll         $t9, $t9, 1
	.word	0x03231821	# addu        $v1, $t9, $v1
	.word	0x00A3082B	# sltu        $at, $a1, $v1
	.word	0x1420001C	# bnez        $at, . + 4 + (0x1C << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000001A	# b           . + 4 + (0x1A << 2)
	.word	0xAC26CD98	# sw          $a2, -0x3268($at)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x00031080	# sll         $v0, $v1, 2
	.word	0x90A5CC85	# lbu         $a1, -0x337B($a1)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x00431021	# addu        $v0, $v0, $v1
	.word	0xAC23CD98	# sw          $v1, -0x3268($at)
	.word	0x00021040	# sll         $v0, $v0, 1
	.word	0x00A2082B	# sltu        $at, $a1, $v0
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC26CD98	# sw          $a2, -0x3268($at)
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08CD74	# lw          $t0, -0x328C($t0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC28CC80	# sw          $t0, -0x3380($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24090004	# addiu       $t1, $zero, 0x4
	.word	0xAC29CD74	# sw          $t1, -0x328C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22CC7C	# sw          $v0, -0x3384($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x240A0002	# addiu       $t2, $zero, 0x2
	.word	0xAC2ACD84	# sw          $t2, -0x327C($at)
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BCD88	# lw          $t3, -0x3278($t3)
	.word	0x00000000	# nop
	.word	0x11600080	# beqz        $t3, . + 4 + (0x80 << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CCD84	# lw          $t4, -0x327C($t4)
	.word	0x00000000	# nop
	.word	0x15800048	# bnez        $t4, . + 4 + (0x48 << 2)
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084CC84	# lbu         $a0, -0x337C($a0)
	.word	0x00000000	# nop
	.word	0x0064082B	# sltu        $at, $v1, $a0
	.word	0x142001A9	# bnez        $at, . + 4 + (0x1A9 << 2)
	.word	0x00A3082B	# sltu        $at, $a1, $v1
	.word	0x142001A8	# bnez        $at, . + 4 + (0x1A8 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C078008	# lui         $a3, 0x8008
	.word	0x8CE7CD8C	# lw          $a3, -0x3274($a3)
	.word	0x00000000	# nop
	.word	0x14E0001B	# bnez        $a3, . + 4 + (0x1B << 2)
	.word	0x28E10063	# slti        $at, $a3, 0x63
	.word	0x00801021	# addu        $v0, $a0, $zero
	.word	0x00A2082B	# sltu        $at, $a1, $v0
	.word	0x14200016	# bnez        $at, . + 4 + (0x16 << 2)
	.word	0x00408021	# addu        $s0, $v0, $zero
	.word	0x2A010015	# slti        $at, $s0, 0x15
	.word	0x10200014	# beqz        $at, . + 4 + (0x14 << 2)
	.word	0x28E10063	# slti        $at, $a3, 0x63
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	jal	cdp_set_track_button_scale
	.word	0xAFA300A8	# sw          $v1, 0xA8($sp)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x90A5CC85	# lbu         $a1, -0x337B($a1)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x8FA300A8	# lw          $v1, 0xA8($sp)
	.word	0x00B0082B	# sltu        $at, $a1, $s0
	.word	0x14200005	# bnez        $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x3C078008	# lui         $a3, 0x8008
	.word	0x8CE7CD8C	# lw          $a3, -0x3274($a3)
	.word	0x1000FFF0	# b           . + 4 + (-0x10 << 2)
	.word	0x2A010015	# slti        $at, $s0, 0x15
	.word	0x3C078008	# lui         $a3, 0x8008
	.word	0x8CE7CD8C	# lw          $a3, -0x3274($a3)
	.word	0x00000000	# nop
	.word	0x28E10063	# slti        $at, $a3, 0x63
	.word	0x10200186	# beqz        $at, . + 4 + (0x186 << 2)
	.word	0x28610015	# slti        $at, $v1, 0x15
	.word	0x10200009	# beqz        $at, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	jal	cdp_set_track_button_scale
	.word	0xAFA300A8	# sw          $v1, 0xA8($sp)
	.word	0x3C078008	# lui         $a3, 0x8008
	.word	0x8FA300A8	# lw          $v1, 0xA8($sp)
	.word	0x8CE7CD8C	# lw          $a3, -0x3274($a3)
	.word	0x00000000	# nop
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0x00076880	# sll         $t5, $a3, 2
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x002D0821	# addu        $at, $at, $t5
	.word	0xAC23B188	# sw          $v1, -0x4E78($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C0E8006	# lui         $t6, 0x8006
	.word	0x8DCE721C	# lw          $t6, 0x721C($t6)
	.word	0xAC27CD8C	# sw          $a3, -0x3274($at)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x15C10003	# bne         $t6, $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	jal	cdp_add_track_to_program_time
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x3C078008	# lui         $a3, 0x8008
	.word	0x8CE7CD8C	# lw          $a3, -0x3274($a3)
	jal	cdp_show_program_step
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x10000169	# b           . + 4 + (0x169 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFCD84	# lw          $t7, -0x327C($t7)
	.word	0x00000000	# nop
	.word	0x11E00164	# beqz        $t7, . + 4 + (0x164 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CD98	# lw          $t8, -0x3268($t8)
	.word	0x00000000	# nop
	.word	0x1706015F	# bne         $t8, $a2, . + 4 + (0x15F << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C078008	# lui         $a3, 0x8008
	.word	0x8CE7CD8C	# lw          $a3, -0x3274($a3)
	.word	0x00000000	# nop
	.word	0x28E10063	# slti        $at, $a3, 0x63
	.word	0x10200159	# beqz        $at, . + 4 + (0x159 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0x0007C880	# sll         $t9, $a3, 2
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x00390821	# addu        $at, $at, $t9
	.word	0xAC23B188	# sw          $v1, -0x4E78($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C088006	# lui         $t0, 0x8006
	.word	0x8D08721C	# lw          $t0, 0x721C($t0)
	.word	0xAC27CD8C	# sw          $a3, -0x3274($at)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x15010006	# bne         $t0, $at, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x00602021	# addu        $a0, $v1, $zero
	jal	cdp_add_track_to_program_time
	.word	0xAFA300A8	# sw          $v1, 0xA8($sp)
	.word	0x8FA300A8	# lw          $v1, 0xA8($sp)
	.word	0x00000000	# nop
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC23CC7C	# sw          $v1, -0x3384($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC23CC60	# sw          $v1, -0x33A0($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4ACC80	# lw          $t2, -0x3380($t2)
	.word	0xAC29CD84	# sw          $t1, -0x327C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_update_time_display
	.word	0xAC2ACD74	# sw          $t2, -0x328C($at)
	.word	0x3C078008	# lui         $a3, 0x8008
	.word	0x8CE7CD8C	# lw          $a3, -0x3274($a3)
	jal	cdp_show_program_step
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x10000136	# b           . + 4 + (0x136 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BCD80	# lw          $t3, -0x3280($t3)
	.word	0x00000000	# nop
	.word	0x15600131	# bnez        $t3, . + 4 + (0x131 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084CC84	# lbu         $a0, -0x337C($a0)
	.word	0x00000000	# nop
	.word	0x0064082B	# sltu        $at, $v1, $a0
	.word	0x1420012A	# bnez        $at, . + 4 + (0x12A << 2)
	.word	0x00A3082B	# sltu        $at, $a1, $v1
	.word	0x14200129	# bnez        $at, . + 4 + (0x129 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CCD84	# lw          $t4, -0x327C($t4)
	.word	0x00000000	# nop
	.word	0x1580003A	# bnez        $t4, . + 4 + (0x3A << 2)
	.word	0x00000000	# nop
	.word	0x00801021	# addu        $v0, $a0, $zero
	.word	0x0043082A	# slt         $at, $v0, $v1
	.word	0x1020000D	# beqz        $at, . + 4 + (0xD << 2)
	.word	0x00408021	# addu        $s0, $v0, $zero
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	jal	cdp_set_track_button_scale
	.word	0xAFA300A8	# sw          $v1, 0xA8($sp)
	.word	0x8FA300A8	# lw          $v1, 0xA8($sp)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x0203082A	# slt         $at, $s0, $v1
	.word	0x1420FFF9	# bnez        $at, . + 4 + (-0x7 << 2)
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x90A5CC85	# lbu         $a1, -0x337B($a1)
	.word	0x00000000	# nop
	.word	0x00A3082B	# sltu        $at, $a1, $v1
	.word	0x1420000F	# bnez        $at, . + 4 + (0xF << 2)
	.word	0x00608021	# addu        $s0, $v1, $zero
	.word	0x2A010015	# slti        $at, $s0, 0x15
	.word	0x1020000D	# beqz        $at, . + 4 + (0xD << 2)
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	jal	cdp_set_track_button_scale
	.word	0xAFA300A8	# sw          $v1, 0xA8($sp)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x90A5CC85	# lbu         $a1, -0x337B($a1)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x8FA300A8	# lw          $v1, 0xA8($sp)
	.word	0x00B0082B	# sltu        $at, $a1, $s0
	.word	0x1020FFF4	# beqz        $at, . + 4 + (-0xC << 2)
	.word	0x2A010015	# slti        $at, $s0, 0x15
	.word	0x00602021	# addu        $a0, $v1, $zero
	jal	cdp_select_track
	.word	0xAFA300A8	# sw          $v1, 0xA8($sp)
	.word	0x3C0D8006	# lui         $t5, 0x8006
	.word	0x8DAD721C	# lw          $t5, 0x721C($t5)
	.word	0x8FA300A8	# lw          $v1, 0xA8($sp)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15A10009	# bne         $t5, $at, . + 4 + (0x9 << 2)
	.word	0x00037080	# sll         $t6, $v1, 2
	.word	0x00603021	# addu        $a2, $v1, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC26CC70	# sw          $a2, -0x3390($at)
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x100000F3	# b           . + 4 + (0xF3 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x00037080	# sll         $t6, $v1, 2
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x008E2021	# addu        $a0, $a0, $t6
	.word	0x8C84B188	# lw          $a0, -0x4E78($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x100000EB	# b           . + 4 + (0xEB << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFCD84	# lw          $t7, -0x327C($t7)
	.word	0x00000000	# nop
	.word	0x11E000E6	# beqz        $t7, . + 4 + (0xE6 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CD98	# lw          $t8, -0x3268($t8)
	.word	0x00000000	# nop
	.word	0x170600E1	# bne         $t8, $a2, . + 4 + (0xE1 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x00602021	# addu        $a0, $v1, $zero
	jal	cdp_select_track
	.word	0xAFA300A8	# sw          $v1, 0xA8($sp)
	.word	0x8FA300A8	# lw          $v1, 0xA8($sp)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC23CC7C	# sw          $v1, -0x3384($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08CC80	# lw          $t0, -0x3380($t0)
	.word	0xAC39CD84	# sw          $t9, -0x327C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C098006	# lui         $t1, 0x8006
	.word	0x8D29721C	# lw          $t1, 0x721C($t1)
	.word	0xAC28CD74	# sw          $t0, -0x328C($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15210009	# bne         $t1, $at, . + 4 + (0x9 << 2)
	.word	0x00035080	# sll         $t2, $v1, 2
	.word	0x00603021	# addu        $a2, $v1, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC26CC70	# sw          $a2, -0x3390($at)
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x100000C8	# b           . + 4 + (0xC8 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x00035080	# sll         $t2, $v1, 2
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x008A2021	# addu        $a0, $a0, $t2
	.word	0x8C84B188	# lw          $a0, -0x4E78($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x100000C0	# b           . + 4 + (0xC0 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x24010015	# addiu       $at, $zero, 0x15
	.word	0x144100BD	# bne         $v0, $at, . + 4 + (0xBD << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BCD80	# lw          $t3, -0x3280($t3)
	.word	0x00000000	# nop
	.word	0x156000B8	# bnez        $t3, . + 4 + (0xB8 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x90A5CC85	# lbu         $a1, -0x337B($a1)
	.word	0x00000000	# nop
	.word	0x2CA10015	# sltiu       $at, $a1, 0x15
	.word	0x142000B2	# bnez        $at, . + 4 + (0xB2 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CCD84	# lw          $t4, -0x327C($t4)
	.word	0x00000000	# nop
	.word	0x1180007B	# beqz        $t4, . + 4 + (0x7B << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADCC80	# lw          $t5, -0x3380($t5)
	.word	0xAC20CD84	# sw          $zero, -0x327C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCECD88	# lw          $t6, -0x3278($t6)
	.word	0xAC2DCD74	# sw          $t5, -0x328C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x11C00007	# beqz        $t6, . + 4 + (0x7 << 2)
	.word	0xAC20CC7C	# sw          $zero, -0x3384($at)
	.word	0x3C068008	# lui         $a2, 0x8008
	.word	0x8CC6CC70	# lw          $a2, -0x3390($a2)
	jal	cdp_show_program_step
	.word	0x00C02021	# addu        $a0, $a2, $zero
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A5A214	# addiu       $a1, $a1, -0x5DEC
	.word	0x2484A1F0	# addiu       $a0, $a0, -0x5E10
	.word	0x00003021	# addu        $a2, $zero, $zero
	jal	cdp_show_message
	.word	0x24070028	# addiu       $a3, $zero, 0x28
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x90A5CC85	# lbu         $a1, -0x337B($a1)
	.word	0x24100001	# addiu       $s0, $zero, 0x1
	.word	0x00B0082B	# sltu        $at, $a1, $s0
	.word	0x1420000C	# bnez        $at, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	jal	obj_get_sprite
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x24050003	# addiu       $a1, $zero, 0x3
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x90A5CC85	# lbu         $a1, -0x337B($a1)
	.word	0x00000000	# nop
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x24010015	# addiu       $at, $zero, 0x15
	.word	0x1601FFF0	# bne         $s0, $at, . + 4 + (-0x10 << 2)
	.word	0x00B0082B	# sltu        $at, $a1, $s0
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFCD88	# lw          $t7, -0x3278($t7)
	.word	0x00000000	# nop
	.word	0x11E00028	# beqz        $t7, . + 4 + (0x28 << 2)
	.word	0x00000000	# nop
	.word	0x3C078008	# lui         $a3, 0x8008
	.word	0x8CE7CD8C	# lw          $a3, -0x3274($a3)
	.word	0x3C068008	# lui         $a2, 0x8008
	.word	0x8CC6CC70	# lw          $a2, -0x3390($a2)
	.word	0x24E50001	# addiu       $a1, $a3, 0x1
	.word	0x00C5082A	# slt         $at, $a2, $a1
	.word	0x10200036	# beqz        $at, . + 4 + (0x36 << 2)
	.word	0x00C08021	# addu        $s0, $a2, $zero
	.word	0x3C198012	# lui         $t9, 0x8012
	.word	0x2739B188	# addiu       $t9, $t9, -0x4E78
	.word	0x0010C080	# sll         $t8, $s0, 2
	.word	0x03191821	# addu        $v1, $t8, $t9
	.word	0x8C640000	# lw          $a0, 0x0($v1)
	.word	0x00000000	# nop
	.word	0x28810015	# slti        $at, $a0, 0x15
	.word	0x14200006	# bnez        $at, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C098012	# lui         $t1, 0x8012
	.word	0x2529B188	# addiu       $t1, $t1, -0x4E78
	.word	0x00054080	# sll         $t0, $a1, 2
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0x01091021	# addu        $v0, $t0, $t1
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	jal	cdp_set_track_button_scale
	.word	0xAFA30024	# sw          $v1, 0x24($sp)
	.word	0x3C078008	# lui         $a3, 0x8008
	.word	0x8CE7CD8C	# lw          $a3, -0x3274($a3)
	.word	0x3C0B8012	# lui         $t3, 0x8012
	.word	0x24E50001	# addiu       $a1, $a3, 0x1
	.word	0x00055080	# sll         $t2, $a1, 2
	.word	0x256BB188	# addiu       $t3, $t3, -0x4E78
	.word	0x8FA30024	# lw          $v1, 0x24($sp)
	.word	0x014B1021	# addu        $v0, $t2, $t3
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x0062082B	# sltu        $at, $v1, $v0
	.word	0x1420FFE8	# bnez        $at, . + 4 + (-0x18 << 2)
	.word	0x00000000	# nop
	.word	0x10000017	# b           . + 4 + (0x17 << 2)
	.word	0x00000000	# nop
	.word	0x3C068008	# lui         $a2, 0x8008
	.word	0x8CC6CC70	# lw          $a2, -0x3390($a2)
	.word	0x00000000	# nop
	.word	0x00C5082B	# sltu        $at, $a2, $a1
	.word	0x10200011	# beqz        $at, . + 4 + (0x11 << 2)
	.word	0x00C08021	# addu        $s0, $a2, $zero
	.word	0x2A010015	# slti        $at, $s0, 0x15
	.word	0x1020000A	# beqz        $at, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x00106080	# sll         $t4, $s0, 2
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x008C2021	# addu        $a0, $a0, $t4
	.word	0x8C84B188	# lw          $a0, -0x4E78($a0)
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x90A5CC85	# lbu         $a1, -0x337B($a1)
	.word	0x00000000	# nop
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x0205082B	# sltu        $at, $s0, $a1
	.word	0x1420FFF2	# bnez        $at, . + 4 + (-0xE << 2)
	.word	0x2A010015	# slti        $at, $s0, 0x15
	jal	obj_get_sprite
	.word	0x2404000A	# addiu       $a0, $zero, 0xA
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x24050003	# addiu       $a1, $zero, 0x3
	jal	obj_get_sprite
	.word	0x24040016	# addiu       $a0, $zero, 0x16
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x240503FE	# addiu       $a1, $zero, 0x3FE
	.word	0x10000033	# b           . + 4 + (0x33 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x240D0001	# addiu       $t5, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2DCD84	# sw          $t5, -0x327C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x240EFFFF	# addiu       $t6, $zero, -0x1
	.word	0xAC2ECD98	# sw          $t6, -0x3268($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CD9C	# sw          $zero, -0x3264($at)
	.word	0x24040027	# addiu       $a0, $zero, 0x27
	jal	cdp_set_display_digit
	.word	0x24050032	# addiu       $a1, $zero, 0x32
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A5A25C	# addiu       $a1, $a1, -0x5DA4
	.word	0x2484A238	# addiu       $a0, $a0, -0x5DC8
	.word	0x00003021	# addu        $a2, $zero, $zero
	jal	cdp_show_message
	.word	0x24070028	# addiu       $a3, $zero, 0x28
	.word	0x24100001	# addiu       $s0, $zero, 0x1
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2401000B	# addiu       $at, $zero, 0xB
	.word	0x1601FFFB	# bne         $s0, $at, . + 4 + (-0x5 << 2)
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x2410000B	# addiu       $s0, $zero, 0xB
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	jal	obj_get_sprite
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x240503FE	# addiu       $a1, $zero, 0x3FE
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x24010015	# addiu       $at, $zero, 0x15
	.word	0x1601FFF6	# bne         $s0, $at, . + 4 + (-0xA << 2)
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	obj_get_sprite
	.word	0x2404000A	# addiu       $a0, $zero, 0xA
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x240503FE	# addiu       $a1, $zero, 0x3FE
	jal	obj_get_sprite
	.word	0x24040016	# addiu       $a0, $zero, 0x16
	.word	0x00402021	# addu        $a0, $v0, $zero
	jal	spr_set_depth
	.word	0x24050003	# addiu       $a1, $zero, 0x3
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD00B0	# addiu       $sp, $sp, 0xB0
	.end	cdp_handle_number_key
	.set	reorder
