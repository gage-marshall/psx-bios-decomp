/*
 * cdp_play_track: NON_MATCHING in src/scph1000/shell/cdctrl.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_play_track 2
cdp_play_track:
	.frame	$sp, 0, $31
	.word	0x27BDFFD8	# addiu       $sp, $sp, -0x28
	.word	0x10800005	# beqz        $a0, . + 4 + (0x5 << 2)
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC74	# sw          $zero, -0x338C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC78	# sw          $zero, -0x3388($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x148000A8	# bnez        $a0, . + 4 + (0xA8 << 2)
	.word	0xAC24CCC4	# sw          $a0, -0x333C($at)
	jal	cdp_get_program_flag
	.word	0x00000000	# nop
	.word	0x10400031	# beqz        $v0, . + 4 + (0x31 << 2)
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C84721C	# lw          $a0, 0x721C($a0)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x1481001B	# bne         $a0, $at, . + 4 + (0x1B << 2)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x3C0E8012	# lui         $t6, 0x8012
	.word	0x8DCEB18C	# lw          $t6, -0x4E74($t6)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2ECCC4	# sw          $t6, -0x333C($at)
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_get_program_count
	.word	0xAC23CC70	# sw          $v1, -0x3390($at)
	.word	0x1440000C	# bnez        $v0, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	jal	cdp_reset_play_mode
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63CC70	# lw          $v1, -0x3390($v1)
	.word	0x3C028012	# lui         $v0, 0x8012
	.word	0x2442B188	# addiu       $v0, $v0, -0x4E78
	.word	0x00037880	# sll         $t7, $v1, 2
	.word	0x004FC021	# addu        $t8, $v0, $t7
	.word	0x8F190000	# lw          $t9, 0x0($t8)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC39CCC4	# sw          $t9, -0x333C($at)
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C84721C	# lw          $a0, 0x721C($a0)
	.word	0x10000092	# b           . + 4 + (0x92 << 2)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x1481008F	# bne         $a0, $at, . + 4 + (0x8F << 2)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08CC50	# lw          $t0, -0x33B0($t0)
	.word	0x00000000	# nop
	.word	0x1100008A	# beqz        $t0, . + 4 + (0x8A << 2)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63CC70	# lw          $v1, -0x3390($v1)
	.word	0x3C028012	# lui         $v0, 0x8012
	.word	0x2442B188	# addiu       $v0, $v0, -0x4E78
	.word	0x00034880	# sll         $t1, $v1, 2
	.word	0x00495021	# addu        $t2, $v0, $t1
	.word	0x8D4B0000	# lw          $t3, 0x0($t2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000007F	# b           . + 4 + (0x7F << 2)
	.word	0xAC2BCCC4	# sw          $t3, -0x333C($at)
	jal	cdp_get_shuffle_flag
	.word	0x00000000	# nop
	.word	0x1040002A	# beqz        $v0, . + 4 + (0x2A << 2)
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C84721C	# lw          $a0, 0x721C($a0)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x14810014	# bne         $a0, $at, . + 4 + (0x14 << 2)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63CC70	# lw          $v1, -0x3390($v1)
	.word	0x3C028012	# lui         $v0, 0x8012
	.word	0x2442B188	# addiu       $v0, $v0, -0x4E78
	.word	0x00036080	# sll         $t4, $v1, 2
	.word	0x004C6821	# addu        $t5, $v0, $t4
	.word	0x8DAE0000	# lw          $t6, 0x0($t5)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1460006C	# bnez        $v1, . + 4 + (0x6C << 2)
	.word	0xAC2ECCC4	# sw          $t6, -0x333C($at)
	.word	0x3C0F8012	# lui         $t7, 0x8012
	.word	0x8DEFB18C	# lw          $t7, -0x4E74($t7)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2FCCC4	# sw          $t7, -0x333C($at)
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000064	# b           . + 4 + (0x64 << 2)
	.word	0xAC23CC70	# sw          $v1, -0x3390($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x14810062	# bne         $a0, $at, . + 4 + (0x62 << 2)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CC50	# lw          $t8, -0x33B0($t8)
	.word	0x00000000	# nop
	.word	0x1300005D	# beqz        $t8, . + 4 + (0x5D << 2)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63CC70	# lw          $v1, -0x3390($v1)
	.word	0x3C028012	# lui         $v0, 0x8012
	.word	0x2442B188	# addiu       $v0, $v0, -0x4E78
	.word	0x0003C880	# sll         $t9, $v1, 2
	.word	0x00594021	# addu        $t0, $v0, $t9
	.word	0x8D090000	# lw          $t1, 0x0($t0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000052	# b           . + 4 + (0x52 << 2)
	.word	0xAC29CCC4	# sw          $t1, -0x333C($at)
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C84721C	# lw          $a0, 0x721C($a0)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x14810031	# bne         $a0, $at, . + 4 + (0x31 << 2)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63CC70	# lw          $v1, -0x3390($v1)
	.word	0x3C028012	# lui         $v0, 0x8012
	.word	0x2442B188	# addiu       $v0, $v0, -0x4E78
	.word	0x00035080	# sll         $t2, $v1, 2
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0x004A5821	# addu        $t3, $v0, $t2
	.word	0x8D6C0000	# lw          $t4, 0x0($t3)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1460000B	# bnez        $v1, . + 4 + (0xB << 2)
	.word	0xAC2CCCC4	# sw          $t4, -0x333C($at)
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x9063CC84	# lbu         $v1, -0x337C($v1)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x00036880	# sll         $t5, $v1, 2
	.word	0x004D7021	# addu        $t6, $v0, $t5
	.word	0x8DCF0000	# lw          $t7, 0x0($t6)
	.word	0x00000000	# nop
	.word	0xAC2FCCC4	# sw          $t7, -0x333C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC23CC70	# sw          $v1, -0x3390($at)
	jal	cdp_get_digit_entry_state
	.word	0x00000000	# nop
	.word	0x14400012	# bnez        $v0, . + 4 + (0x12 << 2)
	.word	0x00000000	# nop
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C63CC70	# lw          $v1, -0x3390($v1)
	.word	0x9042CC84	# lbu         $v0, -0x337C($v0)
	.word	0x00000000	# nop
	.word	0x0043082A	# slt         $at, $v0, $v1
	.word	0x1020000A	# beqz        $at, . + 4 + (0xA << 2)
	.word	0x00408021	# addu        $s0, $v0, $zero
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63CC70	# lw          $v1, -0x3390($v1)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x0203082A	# slt         $at, $s0, $v1
	.word	0x1420FFF9	# bnez        $at, . + 4 + (-0x7 << 2)
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C84721C	# lw          $a0, 0x721C($a0)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x1000001F	# b           . + 4 + (0x1F << 2)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x1481001C	# bne         $a0, $at, . + 4 + (0x1C << 2)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CC50	# lw          $t8, -0x33B0($t8)
	.word	0x00000000	# nop
	.word	0x13000017	# beqz        $t8, . + 4 + (0x17 << 2)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63CC70	# lw          $v1, -0x3390($v1)
	.word	0x3C028012	# lui         $v0, 0x8012
	.word	0x2442B188	# addiu       $v0, $v0, -0x4E78
	.word	0x0003C880	# sll         $t9, $v1, 2
	.word	0x00594021	# addu        $t0, $v0, $t9
	.word	0x8D090000	# lw          $t1, 0x0($t0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0xAC29CCC4	# sw          $t1, -0x333C($at)
	.word	0x3C0A8006	# lui         $t2, 0x8006
	.word	0x8D4A722C	# lw          $t2, 0x722C($t2)
	.word	0x00000000	# nop
	.word	0x11400004	# beqz        $t2, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2B7234	# sw          $t3, 0x7234($at)
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C84721C	# lw          $a0, 0x721C($a0)
	.word	0x00000000	# nop
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x14810003	# bne         $a0, $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	jal	cdp_set_time_mode
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC207210	# sw          $zero, 0x7210($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC58	# sw          $zero, -0x33A8($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC54	# sw          $zero, -0x33AC($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x240C0033	# addiu       $t4, $zero, 0x33
	.word	0xAC2CCC5C	# sw          $t4, -0x33A4($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADCCC4	# lw          $t5, -0x333C($t5)
	.word	0xAC20CC50	# sw          $zero, -0x33B0($at)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x01A1001A	# div         $zero, $t5, $at
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x24080014	# addiu       $t0, $zero, 0x14
	.word	0x27BD0028	# addiu       $sp, $sp, 0x28
	.word	0x00007012	# mflo        $t6
	.word	0x000E7900	# sll         $t7, $t6, 4
	.word	0x0000C010	# mfhi        $t8
	.word	0x01F8C825	# or          $t9, $t7, $t8
	.word	0xAC39CCC4	# sw          $t9, -0x333C($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x03E00008	# jr          $ra
	.word	0xAC287218	# sw          $t0, 0x7218($at)
	.end	cdp_play_track
	.set	reorder
