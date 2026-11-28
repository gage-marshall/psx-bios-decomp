/*
 * cdp_poll_events: NON_MATCHING in src/shell/cdctrl.c; its words as the ROM has them (v45).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_poll_events 2
cdp_poll_events:
	.frame	$sp, 0, $31
	.word	0x27BDFF88	# addiu       $sp, $sp, -0x78
	.word	0x3C048009	# lui         $a0, 0x8009
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x8C840A30	# lw          $a0, 0xA30($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410091	# bne         $v0, $at, . + 4 + (0x91 << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42A1C0	# lw          $v0, -0x5E40($v0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20A1D0	# sw          $zero, -0x5E30($at)
	.word	0x244EFFFE	# addiu       $t6, $v0, -0x2
	.word	0x2DC10018	# sltiu       $at, $t6, 0x18
	.word	0x1020005B	# beqz        $at, . + 4 + (0x5B << 2)
	.word	0x00000000	# nop
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x002E0821	# addu        $at, $at, $t6
	.word	0x8C2E917C	# lw          $t6, -0x6E84($at)
	.word	0x00000000	# nop
	.word	0x01C00008	# jr          $t6
	.word	0x00000000	# nop
L80036990:
	.word	0x240F0032	# addiu       $t7, $zero, 0x32
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2FA1C8	# sw          $t7, -0x5E38($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24180032	# addiu       $t8, $zero, 0x32
	jal	cdp_update_time_display
	.word	0xAC38A1C0	# sw          $t8, -0x5E40($at)
	.word	0x1000004B	# b           . + 4 + (0x4B << 2)
	.word	0x00000000	# nop
L800369B4:
	.word	0x24190034	# addiu       $t9, $zero, 0x34
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC39A1C8	# sw          $t9, -0x5E38($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24080034	# addiu       $t0, $zero, 0x34
	.word	0xAC28A1C0	# sw          $t0, -0x5E40($at)
	.word	0x3C018009	# lui         $at, 0x8009
	jal	cdp_update_time_display
	.word	0xAC2009F4	# sw          $zero, 0x9F4($at)
	.word	0x10000040	# b           . + 4 + (0x40 << 2)
	.word	0x00000000	# nop
L800369E0:
	.word	0x24090036	# addiu       $t1, $zero, 0x36
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000003C	# b           . + 4 + (0x3C << 2)
	.word	0xAC29A1C0	# sw          $t1, -0x5E40($at)
L800369F0:
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC2009FC	# sw          $zero, 0x9FC($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x240A0035	# addiu       $t2, $zero, 0x35
	.word	0x3C028009	# lui         $v0, 0x8009
	.word	0x8C420A00	# lw          $v0, 0xA00($v0)
	.word	0xAC2AA1C0	# sw          $t2, -0x5E40($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC2009F4	# sw          $zero, 0x9F4($at)
	.word	0x244BFFCE	# addiu       $t3, $v0, -0x32
	.word	0x2D61000A	# sltiu       $at, $t3, 0xA
	.word	0x1020002F	# beqz        $at, . + 4 + (0x2F << 2)
	.word	0x00000000	# nop
	.word	0x000B5880	# sll         $t3, $t3, 2
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x002B0821	# addu        $at, $at, $t3
	.word	0x8C2B9154	# lw          $t3, -0x6EAC($at)
	.word	0x00000000	# nop
	.word	0x01600008	# jr          $t3
	.word	0x00000000	# nop
L80036A40:
	.word	0x2404000B	# addiu       $a0, $zero, 0xB
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000024	# b           . + 4 + (0x24 << 2)
	.word	0xAC24A1C4	# sw          $a0, -0x5E3C($at)
L80036A50:
	.word	0x240C0034	# addiu       $t4, $zero, 0x34
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2CA1C0	# sw          $t4, -0x5E40($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x240D0034	# addiu       $t5, $zero, 0x34
	.word	0x1000001D	# b           . + 4 + (0x1D << 2)
	.word	0xAC2DA1C8	# sw          $t5, -0x5E38($at)
L80036A6C:
	.word	0x24040014	# addiu       $a0, $zero, 0x14
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000019	# b           . + 4 + (0x19 << 2)
	.word	0xAC24A1C4	# sw          $a0, -0x5E3C($at)
L80036A7C:
	.word	0x24040012	# addiu       $a0, $zero, 0x12
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000015	# b           . + 4 + (0x15 << 2)
	.word	0xAC24A1C4	# sw          $a0, -0x5E3C($at)
L80036A8C:
	.word	0x24040013	# addiu       $a0, $zero, 0x13
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0xAC24A1C4	# sw          $a0, -0x5E3C($at)
L80036A9C:
	.word	0x240E0037	# addiu       $t6, $zero, 0x37
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0xAC2EA1C0	# sw          $t6, -0x5E40($at)
L80036AAC:
	.word	0x240F0038	# addiu       $t7, $zero, 0x38
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xAC2FA1C0	# sw          $t7, -0x5E40($at)
L80036ABC:
	.word	0x2418003D	# addiu       $t8, $zero, 0x3D
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0xAC38A1C0	# sw          $t8, -0x5E40($at)
L80036ACC:
	.word	0x2419003E	# addiu       $t9, $zero, 0x3E
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000001	# b           . + 4 + (0x1 << 2)
	.word	0xAC39A1C0	# sw          $t9, -0x5E40($at)
L80036ADC:
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x8CA5A1CC	# lw          $a1, -0x5E34($a1)
	.word	0x00000000	# nop
	.word	0x10A0002A	# beqz        $a1, . + 4 + (0x2A << 2)
	.word	0x00000000	# nop
	.word	0x3C048009	# lui         $a0, 0x8009
	.word	0x24080001	# addiu       $t0, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x90840CA8	# lbu         $a0, 0xCA8($a0)
	jal	cdp_start_command
	.word	0xAC28A1D0	# sw          $t0, -0x5E30($at)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x8CA5A1CC	# lw          $a1, -0x5E34($a1)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x18A0001C	# blez        $a1, . + 4 + (0x1C << 2)
	.word	0x00000000	# nop
	.word	0x30A30003	# andi        $v1, $a1, 0x3
	.word	0x1060000B	# beqz        $v1, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x3C098009	# lui         $t1, 0x8009
	.word	0x25290CA8	# addiu       $t1, $t1, 0xCA8
	.word	0x00891021	# addu        $v0, $a0, $t1
	.word	0x904A0001	# lbu         $t2, 0x1($v0)
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x1464FFFC	# bne         $v1, $a0, . + 4 + (-0x4 << 2)
	.word	0xA04AFFFF	# sb          $t2, -0x1($v0)
	.word	0x1085000F	# beq         $a0, $a1, . + 4 + (0xF << 2)
	.word	0x00000000	# nop
	.word	0x3C0B8009	# lui         $t3, 0x8009
	.word	0x256B0CA8	# addiu       $t3, $t3, 0xCA8
	.word	0x008B1021	# addu        $v0, $a0, $t3
	.word	0x00AB1821	# addu        $v1, $a1, $t3
	.word	0x904C0001	# lbu         $t4, 0x1($v0)
	.word	0x904D0002	# lbu         $t5, 0x2($v0)
	.word	0x904E0003	# lbu         $t6, 0x3($v0)
	.word	0x904F0004	# lbu         $t7, 0x4($v0)
	.word	0xA04C0000	# sb          $t4, 0x0($v0)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0xA04DFFFD	# sb          $t5, -0x3($v0)
	.word	0xA04EFFFE	# sb          $t6, -0x2($v0)
	.word	0x1443FFF7	# bne         $v0, $v1, . + 4 + (-0x9 << 2)
	.word	0xA04FFFFF	# sb          $t7, -0x1($v0)
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC25A1CC	# sw          $a1, -0x5E34($at)
	.word	0x3C048009	# lui         $a0, 0x8009
	.word	0x8C840B44	# lw          $a0, 0xB44($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x144100A1	# bne         $v0, $at, . + 4 + (0xA1 << 2)
	.word	0x00000000	# nop
	jal	SYS_ExitCriticalSection
	.word	0x00000000	# nop
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18A1C8	# lw          $t8, -0x5E38($t8)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x1301009A	# beq         $t8, $at, . + 4 + (0x9A << 2)
	.word	0x00000000	# nop
	.word	0x3C028009	# lui         $v0, 0x8009
	.word	0x8C420A28	# lw          $v0, 0xA28($v0)
	.word	0x00000000	# nop
	.word	0x10400004	# beqz        $v0, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x2442FFFF	# addiu       $v0, $v0, -0x1
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC220A28	# sw          $v0, 0xA28($at)
	.word	0x3C048009	# lui         $a0, 0x8009
	jal	cdc_get_position
	.word	0x24840A40	# addiu       $a0, $a0, 0xA40
	.word	0x3C048009	# lui         $a0, 0x8009
	.word	0x90840A41	# lbu         $a0, 0xA41($a0)
	jal	cdp_bcd_to_int
	.word	0x00000000	# nop
	.word	0x3C048009	# lui         $a0, 0x8009
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x90840A42	# lbu         $a0, 0xA42($a0)
	.word	0x3C018009	# lui         $at, 0x8009
	jal	cdp_bcd_to_int
	.word	0xAC230A04	# sw          $v1, 0xA04($at)
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x93390A44	# lbu         $t9, 0xA44($t9)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x33280080	# andi        $t0, $t9, 0x80
	.word	0x1100000E	# beqz        $t0, . + 4 + (0xE << 2)
	.word	0xAC220A4C	# sw          $v0, 0xA4C($at)
	.word	0x3C048009	# lui         $a0, 0x8009
	.word	0x90840A43	# lbu         $a0, 0xA43($a0)
	jal	cdp_bcd_to_int
	.word	0x00000000	# nop
	.word	0x3C048009	# lui         $a0, 0x8009
	.word	0x90840A44	# lbu         $a0, 0xA44($a0)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC220A14	# sw          $v0, 0xA14($at)
	jal	cdp_bcd_to_int
	.word	0x3084007F	# andi        $a0, $a0, 0x7F
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0xAC220A18	# sw          $v0, 0xA18($at)
	.word	0x3C048009	# lui         $a0, 0x8009
	.word	0x90840A43	# lbu         $a0, 0xA43($a0)
	jal	cdp_bcd_to_int
	.word	0x00000000	# nop
	.word	0x3C048009	# lui         $a0, 0x8009
	.word	0x90840A44	# lbu         $a0, 0xA44($a0)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC220A08	# sw          $v0, 0xA08($at)
	jal	cdp_bcd_to_int
	.word	0x3084007F	# andi        $a0, $a0, 0x7F
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC220A0C	# sw          $v0, 0xA0C($at)
	.word	0x3C038009	# lui         $v1, 0x8009
	.word	0x8C630A04	# lw          $v1, 0xA04($v1)
	.word	0x00000000	# nop
	.word	0x1460000D	# bnez        $v1, . + 4 + (0xD << 2)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC200A4C	# sw          $zero, 0xA4C($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC200A08	# sw          $zero, 0xA08($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0xAC290A0C	# sw          $t1, 0xA0C($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC200A14	# sw          $zero, 0xA14($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x240A0001	# addiu       $t2, $zero, 0x1
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0xAC2A0A18	# sw          $t2, 0xA18($at)
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BA218	# lw          $t3, -0x5DE8($t3)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x106B0038	# beq         $v1, $t3, . + 4 + (0x38 << 2)
	.word	0xAC230A04	# sw          $v1, 0xA04($at)
	jal	cdp_get_program_flag
	.word	0x00000000	# nop
	.word	0x14400034	# bnez        $v0, . + 4 + (0x34 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_shuffle_flag
	.word	0x00000000	# nop
	.word	0x14400030	# bnez        $v0, . + 4 + (0x30 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_repeat_mode
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x1041002B	# beq         $v0, $at, . + 4 + (0x2B << 2)
	.word	0x00000000	# nop
	.word	0x3C038009	# lui         $v1, 0x8009
	.word	0x8C630A04	# lw          $v1, 0xA04($v1)
	.word	0x3C018009	# lui         $at, 0x8009
	jal	cdp_get_digit_entry_state
	.word	0xAC230A10	# sw          $v1, 0xA10($at)
	.word	0x14400024	# bnez        $v0, . + 4 + (0x24 << 2)
	.word	0x00000000	# nop
	.word	0x3C038009	# lui         $v1, 0x8009
	.word	0x3C028009	# lui         $v0, 0x8009
	.word	0x8C630A04	# lw          $v1, 0xA04($v1)
	.word	0x90420A24	# lbu         $v0, 0xA24($v0)
	.word	0xAFB1002C	# sw          $s1, 0x2C($sp)
	.word	0x0043082A	# slt         $at, $v0, $v1
	.word	0x1020000A	# beqz        $at, . + 4 + (0xA << 2)
	.word	0x00408821	# addu        $s1, $v0, $zero
	.word	0x02202021	# addu        $a0, $s1, $zero
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	.word	0x3C038009	# lui         $v1, 0x8009
	.word	0x8C630A04	# lw          $v1, 0xA04($v1)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x0223082A	# slt         $at, $s1, $v1
	.word	0x1420FFF8	# bnez        $at, . + 4 + (-0x8 << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8009	# lui         $t4, 0x8009
	.word	0x918C0A25	# lbu         $t4, 0xA25($t4)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC230A04	# sw          $v1, 0xA04($at)
	.word	0x006C082B	# sltu        $at, $v1, $t4
	.word	0x1020000A	# beqz        $at, . + 4 + (0xA << 2)
	.word	0x00608821	# addu        $s1, $v1, $zero
	.word	0x02202021	# addu        $a0, $s1, $zero
	jal	cdp_set_track_button_scale
	.word	0x2405002C	# addiu       $a1, $zero, 0x2C
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x91AD0A25	# lbu         $t5, 0xA25($t5)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x022D082B	# sltu        $at, $s1, $t5
	.word	0x1420FFF8	# bnez        $at, . + 4 + (-0x8 << 2)
	.word	0x00000000	# nop
	.word	0x8FB1002C	# lw          $s1, 0x2C($sp)
	.word	0x00000000	# nop
	jal	cdp_get_time_mode
	.word	0x00000000	# nop
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0x1441000C	# bne         $v0, $at, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x8DCE0A1C	# lw          $t6, 0xA1C($t6)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x01C1001A	# div         $zero, $t6, $at
	.word	0x00007810	# mfhi        $t7
	.word	0x11E00005	# beqz        $t7, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x3C048009	# lui         $a0, 0x8009
	.word	0x8C840A20	# lw          $a0, 0xA20($a0)
	jal	cdp_set_time_mode
	.word	0x00000000	# nop
	.word	0x3C038009	# lui         $v1, 0x8009
	.word	0x8C630A04	# lw          $v1, 0xA04($v1)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x8F180A0C	# lw          $t8, 0xA0C($t8)
	.word	0xAC23A218	# sw          $v1, -0x5DE8($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC38A214	# sw          $t8, -0x5DEC($at)
	.word	0x3C048009	# lui         $a0, 0x8009
	.word	0x8C840A34	# lw          $a0, 0xA34($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410215	# bne         $v0, $at, . + 4 + (0x215 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_repeat_mode
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410019	# bne         $v0, $at, . + 4 + (0x19 << 2)
	.word	0x00000000	# nop
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x8F390A00	# lw          $t9, 0xA00($t9)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x1721000A	# bne         $t9, $at, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC200A14	# sw          $zero, 0xA14($at)
	.word	0x3C018009	# lui         $at, 0x8009
	jal	cdp_update_time_display
	.word	0xAC200A18	# sw          $zero, 0xA18($at)
	.word	0x10000200	# b           . + 4 + (0x200 << 2)
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0x3C088009	# lui         $t0, 0x8009
	.word	0x8D080A10	# lw          $t0, 0xA10($t0)
	.word	0x3C048013	# lui         $a0, 0x8013
	.word	0x00084880	# sll         $t1, $t0, 2
	.word	0x00892021	# addu        $a0, $a0, $t1
	.word	0x8C84A920	# lw          $a0, -0x56E0($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x100001F6	# b           . + 4 + (0x1F6 << 2)
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	jal	cdp_get_program_flag
	.word	0xAFB00024	# sw          $s0, 0x24($sp)
	.word	0x10400083	# beqz        $v0, . + 4 + (0x83 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_program_count
	.word	0x00000000	# nop
	.word	0x3C0A8009	# lui         $t2, 0x8009
	.word	0x8D4A0A10	# lw          $t2, 0xA10($t2)
	.word	0x00000000	# nop
	.word	0x0142082A	# slt         $at, $t2, $v0
	.word	0x1420007B	# bnez        $at, . + 4 + (0x7B << 2)
	.word	0x00000000	# nop
	.word	0x3C028009	# lui         $v0, 0x8009
	.word	0x8C4209F8	# lw          $v0, 0x9F8($v0)
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x10500006	# beq         $v0, $s0, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BA1C0	# lw          $t3, -0x5E40($t3)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x15610014	# bne         $t3, $at, . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CA1C8	# lw          $t4, -0x5E38($t4)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15810005	# bne         $t4, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000046	# b           . + 4 + (0x46 << 2)
	.word	0x00000000	# nop
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DAD0A10	# lw          $t5, 0xA10($t5)
	.word	0x3C048013	# lui         $a0, 0x8013
	.word	0x000D7080	# sll         $t6, $t5, 2
	.word	0x008E2021	# addu        $a0, $a0, $t6
	.word	0x8C84A920	# lw          $a0, -0x56E0($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x1000003C	# b           . + 4 + (0x3C << 2)
	.word	0x00000000	# nop
	jal	cdp_get_repeat_mode
	.word	0x00000000	# nop
	.word	0x1450002F	# bne         $v0, $s0, . + 4 + (0x2F << 2)
	.word	0x00000000	# nop
	jal	cdp_get_digit_entry_state
	.word	0x00000000	# nop
	.word	0x1440001A	# bnez        $v0, . + 4 + (0x1A << 2)
	.word	0x24080001	# addiu       $t0, $zero, 0x1
	.word	0xAFB1002C	# sw          $s1, 0x2C($sp)
	jal	cdp_get_program_count
	.word	0x24110001	# addiu       $s1, $zero, 0x1
	.word	0x18400012	# blez        $v0, . + 4 + (0x12 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x3C188013	# lui         $t8, 0x8013
	.word	0x2718A920	# addiu       $t8, $t8, -0x56E0
	.word	0x00117880	# sll         $t7, $s1, 2
	.word	0x0003C880	# sll         $t9, $v1, 2
	.word	0x03381021	# addu        $v0, $t9, $t8
	.word	0x01F88021	# addu        $s0, $t7, $t8
	.word	0x8E040000	# lw          $a0, 0x0($s0)
	.word	0xAFA3005C	# sw          $v1, 0x5C($sp)
	.word	0xAFA20030	# sw          $v0, 0x30($sp)
	jal	cdp_set_track_button_scale
	.word	0x2405002C	# addiu       $a1, $zero, 0x2C
	.word	0x8FA20030	# lw          $v0, 0x30($sp)
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x8FA3005C	# lw          $v1, 0x5C($sp)
	.word	0x0050082B	# sltu        $at, $v0, $s0
	.word	0x1020FFF6	# beqz        $at, . + 4 + (-0xA << 2)
	.word	0x00000000	# nop
	.word	0x8FB1002C	# lw          $s1, 0x2C($sp)
	.word	0x00000000	# nop
	.word	0x24080001	# addiu       $t0, $zero, 0x1
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29A1C8	# lw          $t1, -0x5E38($t1)
	.word	0xAC280A10	# sw          $t0, 0xA10($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15210005	# bne         $t1, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000010	# b           . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0x3C048013	# lui         $a0, 0x8013
	.word	0x8C84A924	# lw          $a0, -0x56DC($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	jal	cdp_get_program_count
	.word	0x00000000	# nop
	.word	0x3C0A8009	# lui         $t2, 0x8009
	.word	0x8D4A0A10	# lw          $t2, 0xA10($t2)
	.word	0x00000000	# nop
	.word	0x15420003	# bne         $t2, $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	jal	cdp_stop
	.word	0x00000000	# nop
	jal	cdp_get_digit_entry_state
	.word	0x00000000	# nop
	.word	0x1440018C	# bnez        $v0, . + 4 + (0x18C << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C028009	# lui         $v0, 0x8009
	.word	0x8C4209F8	# lw          $v0, 0x9F8($v0)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410187	# bne         $v0, $at, . + 4 + (0x187 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0xAFB1002C	# sw          $s1, 0x2C($sp)
	jal	cdp_get_program_count
	.word	0x24110001	# addiu       $s1, $zero, 0x1
	.word	0x18400012	# blez        $v0, . + 4 + (0x12 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x3C0C8013	# lui         $t4, 0x8013
	.word	0x258CA920	# addiu       $t4, $t4, -0x56E0
	.word	0x00115880	# sll         $t3, $s1, 2
	.word	0x00036880	# sll         $t5, $v1, 2
	.word	0x01AC1021	# addu        $v0, $t5, $t4
	.word	0x016C8021	# addu        $s0, $t3, $t4
	.word	0x8E040000	# lw          $a0, 0x0($s0)
	.word	0xAFA3005C	# sw          $v1, 0x5C($sp)
	.word	0xAFA20030	# sw          $v0, 0x30($sp)
	jal	cdp_set_track_button_scale
	.word	0x2405002C	# addiu       $a1, $zero, 0x2C
	.word	0x8FA20030	# lw          $v0, 0x30($sp)
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x8FA3005C	# lw          $v1, 0x5C($sp)
	.word	0x0050082B	# sltu        $at, $v0, $s0
	.word	0x1020FFF6	# beqz        $at, . + 4 + (-0xA << 2)
	.word	0x00000000	# nop
	.word	0x8FB1002C	# lw          $s1, 0x2C($sp)
	.word	0x1000016E	# b           . + 4 + (0x16E << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x3C0F8009	# lui         $t7, 0x8009
	.word	0x91EF0A25	# lbu         $t7, 0xA25($t7)
	.word	0x8DCE0A10	# lw          $t6, 0xA10($t6)
	.word	0x00000000	# nop
	.word	0x01CF082B	# sltu        $at, $t6, $t7
	.word	0x142000A1	# bnez        $at, . + 4 + (0xA1 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_program_flag
	.word	0x00000000	# nop
	.word	0x1440009D	# bnez        $v0, . + 4 + (0x9D << 2)
	.word	0x00000000	# nop
	jal	cdp_get_repeat_mode
	.word	0x00000000	# nop
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x14500063	# bne         $v0, $s0, . + 4 + (0x63 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_shuffle_flag
	.word	0x00000000	# nop
	.word	0x1040002E	# beqz        $v0, . + 4 + (0x2E << 2)
	.word	0x00000000	# nop
	.word	0x3C028009	# lui         $v0, 0x8009
	.word	0x8C4209F8	# lw          $v0, 0x9F8($v0)
	.word	0x00000000	# nop
	.word	0x1050001F	# beq         $v0, $s0, . + 4 + (0x1F << 2)
	.word	0x00000000	# nop
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39A1C0	# lw          $t9, -0x5E40($t9)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x1321001A	# beq         $t9, $at, . + 4 + (0x1A << 2)
	.word	0x00000000	# nop
	.word	0x3C108008	# lui         $s0, 0x8008
	.word	0x8E10A1C8	# lw          $s0, -0x5E38($s0)
	jal	cdp_shuffle_tracks
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x93180A24	# lbu         $t8, 0xA24($t8)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC380A10	# sw          $t8, 0xA10($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x16010005	# bne         $s0, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x1000005A	# b           . + 4 + (0x5A << 2)
	.word	0x00000000	# nop
	.word	0x3C088009	# lui         $t0, 0x8009
	.word	0x8D080A10	# lw          $t0, 0xA10($t0)
	.word	0x3C048013	# lui         $a0, 0x8013
	.word	0x00084880	# sll         $t1, $t0, 2
	.word	0x00892021	# addu        $a0, $a0, $t1
	.word	0x8C84A920	# lw          $a0, -0x56E0($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x10000050	# b           . + 4 + (0x50 << 2)
	.word	0x00000000	# nop
	.word	0x3C0A8009	# lui         $t2, 0x8009
	.word	0x8D4A0A10	# lw          $t2, 0xA10($t2)
	.word	0x3C048013	# lui         $a0, 0x8013
	.word	0x000A5880	# sll         $t3, $t2, 2
	.word	0x008B2021	# addu        $a0, $a0, $t3
	.word	0x8C84A920	# lw          $a0, -0x56E0($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x10000046	# b           . + 4 + (0x46 << 2)
	.word	0x00000000	# nop
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x91AD0A24	# lbu         $t5, 0xA24($t5)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CA1C8	# lw          $t4, -0x5E38($t4)
	.word	0xAC2D0A10	# sw          $t5, 0xA10($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15810005	# bne         $t4, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000039	# b           . + 4 + (0x39 << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x8DCE0A10	# lw          $t6, 0xA10($t6)
	.word	0x3C048013	# lui         $a0, 0x8013
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x008F2021	# addu        $a0, $a0, $t7
	.word	0x8C84A920	# lw          $a0, -0x56E0($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	jal	cdp_get_digit_entry_state
	.word	0x00000000	# nop
	.word	0x1440002D	# bnez        $v0, . + 4 + (0x2D << 2)
	.word	0x00000000	# nop
	.word	0x3C028009	# lui         $v0, 0x8009
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x93390A25	# lbu         $t9, 0xA25($t9)
	.word	0x90420A24	# lbu         $v0, 0xA24($v0)
	.word	0xAFB1002C	# sw          $s1, 0x2C($sp)
	.word	0x0322082B	# sltu        $at, $t9, $v0
	.word	0x1420000E	# bnez        $at, . + 4 + (0xE << 2)
	.word	0x00408821	# addu        $s1, $v0, $zero
	.word	0x3C088013	# lui         $t0, 0x8013
	.word	0x2508A920	# addiu       $t0, $t0, -0x56E0
	.word	0x0011C080	# sll         $t8, $s1, 2
	.word	0x03088021	# addu        $s0, $t8, $t0
	.word	0x8E040000	# lw          $a0, 0x0($s0)
	jal	cdp_set_track_button_scale
	.word	0x2405002C	# addiu       $a1, $zero, 0x2C
	.word	0x3C098009	# lui         $t1, 0x8009
	.word	0x91290A25	# lbu         $t1, 0xA25($t1)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x0131082B	# sltu        $at, $t1, $s1
	.word	0x1020FFF8	# beqz        $at, . + 4 + (-0x8 << 2)
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x8FB1002C	# lw          $s1, 0x2C($sp)
	.word	0x10000015	# b           . + 4 + (0x15 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_shuffle_flag
	.word	0x00000000	# nop
	.word	0x1040000F	# beqz        $v0, . + 4 + (0xF << 2)
	.word	0x00000000	# nop
	.word	0x3C028009	# lui         $v0, 0x8009
	.word	0x8C4209F8	# lw          $v0, 0x9F8($v0)
	.word	0x00000000	# nop
	.word	0x1450000A	# bne         $v0, $s0, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4AA1C0	# lw          $t2, -0x5E40($t2)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x15410005	# bne         $t2, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	jal	cdp_stop
	.word	0x00000000	# nop
	jal	cdp_get_digit_entry_state
	.word	0x00000000	# nop
	.word	0x144000E3	# bnez        $v0, . + 4 + (0xE3 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C028009	# lui         $v0, 0x8009
	.word	0x8C4209F8	# lw          $v0, 0x9F8($v0)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x144100DE	# bne         $v0, $at, . + 4 + (0xDE << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C028009	# lui         $v0, 0x8009
	.word	0x3C0B8009	# lui         $t3, 0x8009
	.word	0x916B0A25	# lbu         $t3, 0xA25($t3)
	.word	0x90420A24	# lbu         $v0, 0xA24($v0)
	.word	0xAFB1002C	# sw          $s1, 0x2C($sp)
	.word	0x0162082B	# sltu        $at, $t3, $v0
	.word	0x1420000E	# bnez        $at, . + 4 + (0xE << 2)
	.word	0x00408821	# addu        $s1, $v0, $zero
	.word	0x3C0C8013	# lui         $t4, 0x8013
	.word	0x258CA920	# addiu       $t4, $t4, -0x56E0
	.word	0x00116880	# sll         $t5, $s1, 2
	.word	0x01AC8021	# addu        $s0, $t5, $t4
	.word	0x8E040000	# lw          $a0, 0x0($s0)
	jal	cdp_set_track_button_scale
	.word	0x2405002C	# addiu       $a1, $zero, 0x2C
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x91CE0A25	# lbu         $t6, 0xA25($t6)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x01D1082B	# sltu        $at, $t6, $s1
	.word	0x1020FFF8	# beqz        $at, . + 4 + (-0x8 << 2)
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x8FB1002C	# lw          $s1, 0x2C($sp)
	.word	0x100000C6	# b           . + 4 + (0xC6 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	jal	cdp_get_shuffle_flag
	.word	0x00000000	# nop
	.word	0x14400005	# bnez        $v0, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_program_flag
	.word	0x00000000	# nop
	.word	0x1040007D	# beqz        $v0, . + 4 + (0x7D << 2)
	.word	0x00000000	# nop
	.word	0x3C028009	# lui         $v0, 0x8009
	.word	0x8C4209F8	# lw          $v0, 0x9F8($v0)
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x10500006	# beq         $v0, $s0, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFA1C0	# lw          $t7, -0x5E40($t7)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x15E10014	# bne         $t7, $at, . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x8F390A00	# lw          $t9, 0xA00($t9)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x17210005	# bne         $t9, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x100000AB	# b           . + 4 + (0xAB << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x8F180A10	# lw          $t8, 0xA10($t8)
	.word	0x3C048013	# lui         $a0, 0x8013
	.word	0x00184080	# sll         $t0, $t8, 2
	.word	0x00882021	# addu        $a0, $a0, $t0
	.word	0x8C84A920	# lw          $a0, -0x56E0($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x100000A1	# b           . + 4 + (0xA1 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	jal	cdp_get_digit_entry_state
	.word	0x00000000	# nop
	.word	0x14400038	# bnez        $v0, . + 4 + (0x38 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_program_count
	.word	0x00000000	# nop
	.word	0x3C098009	# lui         $t1, 0x8009
	.word	0x8D290A10	# lw          $t1, 0xA10($t1)
	.word	0x00000000	# nop
	.word	0x11220031	# beq         $t1, $v0, . + 4 + (0x31 << 2)
	.word	0x00000000	# nop
	.word	0xAFB1002C	# sw          $s1, 0x2C($sp)
	jal	cdp_get_program_count
	.word	0x25310001	# addiu       $s1, $t1, 0x1
	.word	0x0051082A	# slt         $at, $v0, $s1
	.word	0x1420001A	# bnez        $at, . + 4 + (0x1A << 2)
	.word	0x8FB80054	# lw          $t8, 0x54($sp)
	.word	0x3C0B8013	# lui         $t3, 0x8013
	.word	0x256BA920	# addiu       $t3, $t3, -0x56E0
	.word	0x00115080	# sll         $t2, $s1, 2
	.word	0x014B8021	# addu        $s0, $t2, $t3
	.word	0xAFA00054	# sw          $zero, 0x54($sp)
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DAD0A10	# lw          $t5, 0xA10($t5)
	.word	0x3C0E8013	# lui         $t6, 0x8013
	.word	0x000D6080	# sll         $t4, $t5, 2
	.word	0x01CC7021	# addu        $t6, $t6, $t4
	.word	0x8DCEA920	# lw          $t6, -0x56E0($t6)
	.word	0x8E0F0000	# lw          $t7, 0x0($s0)
	.word	0x00000000	# nop
	.word	0x15CF0005	# bne         $t6, $t7, . + 4 + (0x5 << 2)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0xAFB90054	# sw          $t9, 0x54($sp)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	jal	cdp_get_program_count
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x0051082A	# slt         $at, $v0, $s1
	.word	0x1020FFEE	# beqz        $at, . + 4 + (-0x12 << 2)
	.word	0x00000000	# nop
	.word	0x8FB80054	# lw          $t8, 0x54($sp)
	.word	0x00000000	# nop
	.word	0x1700000E	# bnez        $t8, . + 4 + (0xE << 2)
	.word	0x8FB1002C	# lw          $s1, 0x2C($sp)
	.word	0x3C088009	# lui         $t0, 0x8009
	.word	0x8D080A10	# lw          $t0, 0xA10($t0)
	.word	0x3C048013	# lui         $a0, 0x8013
	.word	0x00084880	# sll         $t1, $t0, 2
	.word	0x00892021	# addu        $a0, $a0, $t1
	.word	0x8C84A920	# lw          $a0, -0x56E0($a0)
	.word	0x00000000	# nop
	.word	0x28810015	# slti        $at, $a0, 0x15
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x8FB1002C	# lw          $s1, 0x2C($sp)
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	.word	0x8FB1002C	# lw          $s1, 0x2C($sp)
	.word	0x00000000	# nop
	jal	cdp_get_shuffle_flag
	.word	0x00000000	# nop
	.word	0x10400009	# beqz        $v0, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x3C0A8009	# lui         $t2, 0x8009
	.word	0x8D4A0A10	# lw          $t2, 0xA10($t2)
	.word	0x3C048013	# lui         $a0, 0x8013
	.word	0x000A5880	# sll         $t3, $t2, 2
	.word	0x008B2021	# addu        $a0, $a0, $t3
	.word	0x8C84A920	# lw          $a0, -0x56E0($a0)
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x8DAD0A10	# lw          $t5, 0xA10($t5)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x25AC0001	# addiu       $t4, $t5, 0x1
	.word	0x8DCE0A00	# lw          $t6, 0xA00($t6)
	.word	0xAC2C0A10	# sw          $t4, 0xA10($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15C10005	# bne         $t6, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x1000004C	# b           . + 4 + (0x4C << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C0F8009	# lui         $t7, 0x8009
	.word	0x8DEF0A10	# lw          $t7, 0xA10($t7)
	.word	0x3C048013	# lui         $a0, 0x8013
	.word	0x000FC880	# sll         $t9, $t7, 2
	.word	0x00992021	# addu        $a0, $a0, $t9
	.word	0x8C84A920	# lw          $a0, -0x56E0($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x10000042	# b           . + 4 + (0x42 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C028009	# lui         $v0, 0x8009
	.word	0x8C4209F8	# lw          $v0, 0x9F8($v0)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x1441000A	# bne         $v0, $at, . + 4 + (0xA << 2)
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x8F180A10	# lw          $t8, 0xA10($t8)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x27080001	# addiu       $t0, $t8, 0x1
	jal	cdp_start_fast_forward
	.word	0xAC280A10	# sw          $t0, 0xA10($at)
	.word	0x10000035	# b           . + 4 + (0x35 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x10500006	# beq         $v0, $s0, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29A1C0	# lw          $t1, -0x5E40($t1)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x1521001D	# bne         $t1, $at, . + 4 + (0x1D << 2)
	.word	0x00000000	# nop
	.word	0x3C0A8009	# lui         $t2, 0x8009
	.word	0x8D4A0A10	# lw          $t2, 0xA10($t2)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x15410010	# bne         $t2, $at, . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0x3C0B8009	# lui         $t3, 0x8009
	.word	0x8D6B0A00	# lw          $t3, 0xA00($t3)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15610007	# bne         $t3, $at, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x240D0001	# addiu       $t5, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000001C	# b           . + 4 + (0x1C << 2)
	.word	0xAC2DA1D8	# sw          $t5, -0x5E28($at)
	jal	cdp_play_track
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x10000019	# b           . + 4 + (0x19 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C0C8009	# lui         $t4, 0x8009
	.word	0x8D8C0A10	# lw          $t4, 0xA10($t4)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x258EFFFF	# addiu       $t6, $t4, -0x1
	jal	cdp_start_rewind
	.word	0xAC2E0A10	# sw          $t6, 0xA10($at)
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C0F8009	# lui         $t7, 0x8009
	.word	0x8DEF0A10	# lw          $t7, 0xA10($t7)
	.word	0x3C048013	# lui         $a0, 0x8013
	.word	0x000FC880	# sll         $t9, $t7, 2
	.word	0x00992021	# addu        $a0, $a0, $t9
	.word	0x8C84A920	# lw          $a0, -0x56E0($a0)
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x8F180A10	# lw          $t8, 0xA10($t8)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x27080001	# addiu       $t0, $t8, 0x1
	.word	0xAC280A10	# sw          $t0, 0xA10($at)
	jal	cdc_play_bcd_track
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x00000000	# nop
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC29A1DC	# sw          $t1, -0x5E24($at)
	.word	0x3C048009	# lui         $a0, 0x8009
	.word	0x8C840A38	# lw          $a0, 0xA38($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x144100E7	# bne         $v0, $at, . + 4 + (0xE7 << 2)
	.word	0x00000000	# nop
	.word	0xAFB00024	# sw          $s0, 0x24($sp)
	.word	0x27A40048	# addiu       $a0, $sp, 0x48
	jal	cd_get_error
	.word	0x27A50044	# addiu       $a1, $sp, 0x44
	.word	0x93A30048	# lbu         $v1, 0x48($sp)
	.word	0x240A0001	# addiu       $t2, $zero, 0x1
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x306B0010	# andi        $t3, $v1, 0x10
	.word	0x11600036	# beqz        $t3, . + 4 + (0x36 << 2)
	.word	0xAC2A0A50	# sw          $t2, 0xA50($at)
	jal	cdp_set_no_disc_state
	.word	0x00000000	# nop
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADA1C0	# lw          $t5, -0x5E40($t5)
	.word	0xAC20A1D0	# sw          $zero, -0x5E30($at)
	.word	0x24100016	# addiu       $s0, $zero, 0x16
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x15B00004	# bne         $t5, $s0, . + 4 + (0x4 << 2)
	.word	0xAC25A1CC	# sw          $a1, -0x5E34($at)
	.word	0x240C0038	# addiu       $t4, $zero, 0x38
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2CA1C0	# sw          $t4, -0x5E40($at)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCEA1C0	# lw          $t6, -0x5E40($t6)
	.word	0x2401000F	# addiu       $at, $zero, 0xF
	.word	0x15C10004	# bne         $t6, $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x240F0037	# addiu       $t7, $zero, 0x37
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2FA1C0	# sw          $t7, -0x5E40($at)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39A1C0	# lw          $t9, -0x5E40($t9)
	.word	0x2401000B	# addiu       $at, $zero, 0xB
	.word	0x17210004	# bne         $t9, $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x24180032	# addiu       $t8, $zero, 0x32
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC38A1C8	# sw          $t8, -0x5E38($at)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08A1C0	# lw          $t0, -0x5E40($t0)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x15010004	# bne         $t0, $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x24090032	# addiu       $t1, $zero, 0x32
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC29A1C8	# sw          $t1, -0x5E38($at)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4AA1C0	# lw          $t2, -0x5E40($t2)
	.word	0x2402003A	# addiu       $v0, $zero, 0x3A
	.word	0x11420003	# beq         $t2, $v0, . + 4 + (0x3 << 2)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x15410004	# bne         $t2, $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x240B0032	# addiu       $t3, $zero, 0x32
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2BA1C8	# sw          $t3, -0x5E38($at)
	jal	cdp_reset_ui_for_no_disc
	.word	0x00000000	# nop
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x10000133	# b           . + 4 + (0x133 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x306D0008	# andi        $t5, $v1, 0x8
	.word	0x15A00004	# bnez        $t5, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x93A20044	# lbu         $v0, 0x44($sp)
	.word	0x10000020	# b           . + 4 + (0x20 << 2)
	.word	0x24100016	# addiu       $s0, $zero, 0x16
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CA1C0	# lw          $t4, -0x5E40($t4)
	.word	0x24100016	# addiu       $s0, $zero, 0x16
	.word	0x15900007	# bne         $t4, $s0, . + 4 + (0x7 << 2)
	.word	0x93A20044	# lbu         $v0, 0x44($sp)
	.word	0x240E0038	# addiu       $t6, $zero, 0x38
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2EA1C0	# sw          $t6, -0x5E40($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20A1D0	# sw          $zero, -0x5E30($at)
	.word	0x93A20044	# lbu         $v0, 0x44($sp)
	.word	0x00000000	# nop
	.word	0x304F0080	# andi        $t7, $v0, 0x80
	.word	0x11E00004	# beqz        $t7, . + 4 + (0x4 << 2)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC2009A8	# sw          $zero, 0x9A8($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC2009B0	# sw          $zero, 0x9B0($at)
	.word	0x30590040	# andi        $t9, $v0, 0x40
	.word	0x13200005	# beqz        $t9, . + 4 + (0x5 << 2)
	.word	0x30480010	# andi        $t0, $v0, 0x10
	.word	0x24180001	# addiu       $t8, $zero, 0x1
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC3809A8	# sw          $t8, 0x9A8($at)
	.word	0x30480010	# andi        $t0, $v0, 0x10
	.word	0x11000005	# beqz        $t0, . + 4 + (0x5 << 2)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC2009A8	# sw          $zero, 0x9A8($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0xAC2909B4	# sw          $t1, 0x9B4($at)
	.word	0x306A0004	# andi        $t2, $v1, 0x4
	.word	0x11400038	# beqz        $t2, . + 4 + (0x38 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x304B0008	# andi        $t3, $v0, 0x8
	.word	0x11600027	# beqz        $t3, . + 4 + (0x27 << 2)
	.word	0xAC20A1D0	# sw          $zero, -0x5E30($at)
	jal	cdp_set_no_disc_state
	.word	0x00000000	# nop
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADA1C0	# lw          $t5, -0x5E40($t5)
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x15B00005	# bne         $t5, $s0, . + 4 + (0x5 << 2)
	.word	0xAC25A1CC	# sw          $a1, -0x5E34($at)
	.word	0x240C0038	# addiu       $t4, $zero, 0x38
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000017	# b           . + 4 + (0x17 << 2)
	.word	0xAC2CA1C0	# sw          $t4, -0x5E40($at)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCEA1C0	# lw          $t6, -0x5E40($t6)
	.word	0x2401000F	# addiu       $at, $zero, 0xF
	.word	0x15C10005	# bne         $t6, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x240F0037	# addiu       $t7, $zero, 0x37
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000000E	# b           . + 4 + (0xE << 2)
	.word	0xAC2FA1C0	# sw          $t7, -0x5E40($at)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39A1C8	# lw          $t9, -0x5E38($t9)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x1321000A	# beq         $t9, $at, . + 4 + (0xA << 2)
	.word	0x93A20044	# lbu         $v0, 0x44($sp)
	jal	cdp_reset_ui_for_no_disc
	.word	0x00000000	# nop
	.word	0x24180032	# addiu       $t8, $zero, 0x32
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC38A1C0	# sw          $t8, -0x5E40($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24080032	# addiu       $t0, $zero, 0x32
	.word	0xAC28A1C8	# sw          $t0, -0x5E38($at)
	.word	0x93A20044	# lbu         $v0, 0x44($sp)
	.word	0x93A30048	# lbu         $v1, 0x48($sp)
	.word	0x10000010	# b           . + 4 + (0x10 << 2)
	.word	0x306D0001	# andi        $t5, $v1, 0x1
	.word	0x30490040	# andi        $t1, $v0, 0x40
	.word	0x15200007	# bnez        $t1, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x304A0020	# andi        $t2, $v0, 0x20
	.word	0x15400004	# bnez        $t2, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x304B0010	# andi        $t3, $v0, 0x10
	.word	0x11600007	# beqz        $t3, . + 4 + (0x7 << 2)
	.word	0x306D0001	# andi        $t5, $v1, 0x1
	jal	cdp_stop
	.word	0x00000000	# nop
	.word	0x93A20044	# lbu         $v0, 0x44($sp)
	.word	0x93A30048	# lbu         $v1, 0x48($sp)
	.word	0x00000000	# nop
	.word	0x306D0001	# andi        $t5, $v1, 0x1
	.word	0x11A00044	# beqz        $t5, . + 4 + (0x44 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x304C0080	# andi        $t4, $v0, 0x80
	.word	0x11800039	# beqz        $t4, . + 4 + (0x39 << 2)
	.word	0xAC20A1D0	# sw          $zero, -0x5E30($at)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCEA1C0	# lw          $t6, -0x5E40($t6)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x15C10005	# bne         $t6, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x2404000A	# addiu       $a0, $zero, 0xA
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000038	# b           . + 4 + (0x38 << 2)
	.word	0xAC24A1C4	# sw          $a0, -0x5E3C($at)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFA1C0	# lw          $t7, -0x5E40($t7)
	.word	0x2401000B	# addiu       $at, $zero, 0xB
	.word	0x15E10005	# bne         $t7, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x2404000B	# addiu       $a0, $zero, 0xB
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000002F	# b           . + 4 + (0x2F << 2)
	.word	0xAC24A1C4	# sw          $a0, -0x5E3C($at)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39A1C0	# lw          $t9, -0x5E40($t9)
	.word	0x2402003A	# addiu       $v0, $zero, 0x3A
	.word	0x1722000A	# bne         $t9, $v0, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18A1C8	# lw          $t8, -0x5E38($t8)
	.word	0x00000000	# nop
	.word	0x17020005	# bne         $t8, $v0, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x24040012	# addiu       $a0, $zero, 0x12
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000021	# b           . + 4 + (0x21 << 2)
	.word	0xAC24A1C4	# sw          $a0, -0x5E3C($at)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08A1C0	# lw          $t0, -0x5E40($t0)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x1501000A	# bne         $t0, $at, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29A1C8	# lw          $t1, -0x5E38($t1)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x15210005	# bne         $t1, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x24040013	# addiu       $a0, $zero, 0x13
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000013	# b           . + 4 + (0x13 << 2)
	.word	0xAC24A1C4	# sw          $a0, -0x5E3C($at)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4AA1C0	# lw          $t2, -0x5E40($t2)
	.word	0x00000000	# nop
	.word	0x1550000E	# bne         $t2, $s0, . + 4 + (0xE << 2)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC200A50	# sw          $zero, 0xA50($at)
	.word	0x24040016	# addiu       $a0, $zero, 0x16
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xAC24A1C4	# sw          $a0, -0x5E3C($at)
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BA1C0	# lw          $t3, -0x5E40($t3)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x15610005	# bne         $t3, $at, . + 4 + (0x5 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x24040014	# addiu       $a0, $zero, 0x14
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC24A1C4	# sw          $a0, -0x5E3C($at)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x00000000	# nop
	.word	0x3C048009	# lui         $a0, 0x8009
	.word	0x8C840B48	# lw          $a0, 0xB48($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410002	# bne         $v0, $at, . + 4 + (0x2 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20A1D0	# sw          $zero, -0x5E30($at)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADA1D0	# lw          $t5, -0x5E30($t5)
	.word	0x00000000	# nop
	.word	0x15A0002F	# bnez        $t5, . + 4 + (0x2F << 2)
	.word	0x00000000	# nop
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x8CA5A1CC	# lw          $a1, -0x5E34($a1)
	.word	0x00000000	# nop
	.word	0x10A0002A	# beqz        $a1, . + 4 + (0x2A << 2)
	.word	0x00000000	# nop
	.word	0x3C048009	# lui         $a0, 0x8009
	.word	0x240C0001	# addiu       $t4, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x90840CA8	# lbu         $a0, 0xCA8($a0)
	jal	cdp_start_command
	.word	0xAC2CA1D0	# sw          $t4, -0x5E30($at)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x8CA5A1CC	# lw          $a1, -0x5E34($a1)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x18A0001C	# blez        $a1, . + 4 + (0x1C << 2)
	.word	0x00000000	# nop
	.word	0x30A30003	# andi        $v1, $a1, 0x3
	.word	0x1060000B	# beqz        $v1, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x25CE0CA8	# addiu       $t6, $t6, 0xCA8
	.word	0x008E1021	# addu        $v0, $a0, $t6
	.word	0x904F0001	# lbu         $t7, 0x1($v0)
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x1464FFFC	# bne         $v1, $a0, . + 4 + (-0x4 << 2)
	.word	0xA04FFFFF	# sb          $t7, -0x1($v0)
	.word	0x1085000F	# beq         $a0, $a1, . + 4 + (0xF << 2)
	.word	0x00000000	# nop
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x27390CA8	# addiu       $t9, $t9, 0xCA8
	.word	0x00991021	# addu        $v0, $a0, $t9
	.word	0x00B91821	# addu        $v1, $a1, $t9
	.word	0x90580001	# lbu         $t8, 0x1($v0)
	.word	0x90480002	# lbu         $t0, 0x2($v0)
	.word	0x90490003	# lbu         $t1, 0x3($v0)
	.word	0x904A0004	# lbu         $t2, 0x4($v0)
	.word	0xA0580000	# sb          $t8, 0x0($v0)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0xA048FFFD	# sb          $t0, -0x3($v0)
	.word	0xA049FFFE	# sb          $t1, -0x2($v0)
	.word	0x1443FFF7	# bne         $v0, $v1, . + 4 + (-0x9 << 2)
	.word	0xA04AFFFF	# sb          $t2, -0x1($v0)
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC25A1CC	# sw          $a1, -0x5E34($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84A1C4	# lw          $a0, -0x5E3C($a0)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x8CA5A1CC	# lw          $a1, -0x5E34($a1)
	.word	0x10800018	# beqz        $a0, . + 4 + (0x18 << 2)
	.word	0x00000000	# nop
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BA1D0	# lw          $t3, -0x5E30($t3)
	.word	0x00000000	# nop
	.word	0x11600008	# beqz        $t3, . + 4 + (0x8 << 2)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x00250821	# addu        $at, $at, $a1
	.word	0x308D00FF	# andi        $t5, $a0, 0xFF
	.word	0xA02D0CA8	# sb          $t5, 0xCA8($at)
	.word	0x24A50001	# addiu       $a1, $a1, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xAC25A1CC	# sw          $a1, -0x5E34($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC25A1CC	# sw          $a1, -0x5E34($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x240C0001	# addiu       $t4, $zero, 0x1
	.word	0xAC2CA1D0	# sw          $t4, -0x5E30($at)
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_start_command
	.word	0xAC24A1C4	# sw          $a0, -0x5E3C($at)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC24A1C4	# sw          $a0, -0x5E3C($at)
	jal	cdp_update_transport_highlight
	.word	0x00000000	# nop
	jal	func_80033B74
	.word	0x00000000	# nop
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCEA1C8	# lw          $t6, -0x5E38($t6)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x11C10003	# beq         $t6, $at, . + 4 + (0x3 << 2)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15C10008	# bne         $t6, $at, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8009	# lui         $t7, 0x8009
	.word	0x8DEF09AC	# lw          $t7, 0x9AC($t7)
	.word	0x00000000	# nop
	.word	0x11E00003	# beqz        $t7, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	jal	cdp_stop
	.word	0x00000000	# nop
	jal	cdp_get_time_mode
	.word	0x00000000	# nop
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0x1441000C	# bne         $v0, $at, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39A1C8	# lw          $t9, -0x5E38($t9)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x13210003	# beq         $t9, $at, . + 4 + (0x3 << 2)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x1721000C	# bne         $t9, $at, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	jal	cdp_update_time_display
	.word	0x00000000	# nop
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18A1C8	# lw          $t8, -0x5E38($t8)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x13010003	# beq         $t8, $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	jal	cdp_update_time_display
	.word	0x00000000	# nop
	.word	0x3C088009	# lui         $t0, 0x8009
	.word	0x8D0809F0	# lw          $t0, 0x9F0($t0)
	.word	0x00000000	# nop
	.word	0x11000006	# beqz        $t0, . + 4 + (0x6 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	jal	func_800352B8
	.word	0x00000000	# nop
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC2209F0	# sw          $v0, 0x9F0($at)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0078	# addiu       $sp, $sp, 0x78
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	cdp_poll_events
	.set	reorder
	.rdata
	.align	2
	.word	L80036A40
	.word	L80036A6C
	.word	L80036A50
	.word	L80036ADC
	.word	L80036ADC
	.word	L80036ADC
	.word	L80036ADC
	.word	L80036ADC
	.word	L80036A7C
	.word	L80036A8C
	.word	L800369F0
	.word	L80036ADC
	.word	L80036ACC
	.word	L80036A9C
	.word	L80036ADC
	.word	L80036ADC
	.word	L80036ADC
	.word	L800369B4
	.word	L800369B4
	.word	L80036990
	.word	L80036ADC
	.word	L80036ACC
	.word	L80036ADC
	.word	L800369E0
	.word	L80036ADC
	.word	L80036ACC
	.word	L80036ADC
	.word	L80036ADC
	.word	L80036ADC
	.word	L80036ADC
	.word	L80036AAC
	.word	L80036ACC
	.word	L800369F0
	.word	L80036ABC
	.text
