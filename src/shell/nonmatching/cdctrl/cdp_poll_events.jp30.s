/*
 * cdp_poll_events: NON_MATCHING in src/shell/cdctrl.c; its words as the ROM has them (jp30).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_poll_events 2
cdp_poll_events:
	.frame	$sp, 0, $31
	.word	0x27BDFF88	# addiu       $sp, $sp, -0x78
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x8C84CC58	# lw          $a0, -0x33A8($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410091	# bne         $v0, $at, . + 4 + (0x91 << 2)
	.word	0x00000000	# nop
	.word	0x3C028007	# lui         $v0, 0x8007
	.word	0x8C4299E0	# lw          $v0, -0x6620($v0)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2099F0	# sw          $zero, -0x6610($at)
	.word	0x244EFFFE	# addiu       $t6, $v0, -0x2
	.word	0x2DC10018	# sltiu       $at, $t6, 0x18
	.word	0x1020005B	# beqz        $at, . + 4 + (0x5B << 2)
	.word	0x00000000	# nop
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x002E0821	# addu        $at, $at, $t6
	.word	0x8C2E97CC	# lw          $t6, -0x6834($at)
	.word	0x00000000	# nop
	.word	0x01C00008	# jr          $t6
	.word	0x00000000	# nop
L800363EC:
	.word	0x240F0032	# addiu       $t7, $zero, 0x32
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2F99E8	# sw          $t7, -0x6618($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x24180032	# addiu       $t8, $zero, 0x32
	jal	cdp_update_time_display
	.word	0xAC3899E0	# sw          $t8, -0x6620($at)
	.word	0x1000004B	# b           . + 4 + (0x4B << 2)
	.word	0x00000000	# nop
L80036410:
	.word	0x24190034	# addiu       $t9, $zero, 0x34
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC3999E8	# sw          $t9, -0x6618($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x24080034	# addiu       $t0, $zero, 0x34
	.word	0xAC2899E0	# sw          $t0, -0x6620($at)
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_update_time_display
	.word	0xAC20CC18	# sw          $zero, -0x33E8($at)
	.word	0x10000040	# b           . + 4 + (0x40 << 2)
	.word	0x00000000	# nop
L8003643C:
	.word	0x24090036	# addiu       $t1, $zero, 0x36
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x1000003C	# b           . + 4 + (0x3C << 2)
	.word	0xAC2999E0	# sw          $t1, -0x6620($at)
L8003644C:
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC20	# sw          $zero, -0x33E0($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x240A0035	# addiu       $t2, $zero, 0x35
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC24	# lw          $v0, -0x33DC($v0)
	.word	0xAC2A99E0	# sw          $t2, -0x6620($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC18	# sw          $zero, -0x33E8($at)
	.word	0x244BFFCE	# addiu       $t3, $v0, -0x32
	.word	0x2D61000A	# sltiu       $at, $t3, 0xA
	.word	0x1020002F	# beqz        $at, . + 4 + (0x2F << 2)
	.word	0x00000000	# nop
	.word	0x000B5880	# sll         $t3, $t3, 2
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x002B0821	# addu        $at, $at, $t3
	.word	0x8C2B97A4	# lw          $t3, -0x685C($at)
	.word	0x00000000	# nop
	.word	0x01600008	# jr          $t3
	.word	0x00000000	# nop
L8003649C:
	.word	0x2404000B	# addiu       $a0, $zero, 0xB
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000024	# b           . + 4 + (0x24 << 2)
	.word	0xAC2499E4	# sw          $a0, -0x661C($at)
L800364AC:
	.word	0x240C0034	# addiu       $t4, $zero, 0x34
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2C99E0	# sw          $t4, -0x6620($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x240D0034	# addiu       $t5, $zero, 0x34
	.word	0x1000001D	# b           . + 4 + (0x1D << 2)
	.word	0xAC2D99E8	# sw          $t5, -0x6618($at)
L800364C8:
	.word	0x24040014	# addiu       $a0, $zero, 0x14
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000019	# b           . + 4 + (0x19 << 2)
	.word	0xAC2499E4	# sw          $a0, -0x661C($at)
L800364D8:
	.word	0x24040012	# addiu       $a0, $zero, 0x12
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000015	# b           . + 4 + (0x15 << 2)
	.word	0xAC2499E4	# sw          $a0, -0x661C($at)
L800364E8:
	.word	0x24040013	# addiu       $a0, $zero, 0x13
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0xAC2499E4	# sw          $a0, -0x661C($at)
L800364F8:
	.word	0x240E0037	# addiu       $t6, $zero, 0x37
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0xAC2E99E0	# sw          $t6, -0x6620($at)
L80036508:
	.word	0x240F0038	# addiu       $t7, $zero, 0x38
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xAC2F99E0	# sw          $t7, -0x6620($at)
L80036518:
	.word	0x2418003D	# addiu       $t8, $zero, 0x3D
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0xAC3899E0	# sw          $t8, -0x6620($at)
L80036528:
	.word	0x2419003E	# addiu       $t9, $zero, 0x3E
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000001	# b           . + 4 + (0x1 << 2)
	.word	0xAC3999E0	# sw          $t9, -0x6620($at)
L80036538:
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x8CA599EC	# lw          $a1, -0x6614($a1)
	.word	0x00000000	# nop
	.word	0x10A0002A	# beqz        $a1, . + 4 + (0x2A << 2)
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x24080001	# addiu       $t0, $zero, 0x1
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x9084CEB0	# lbu         $a0, -0x3150($a0)
	jal	cdp_start_command
	.word	0xAC2899F0	# sw          $t0, -0x6610($at)
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x8CA599EC	# lw          $a1, -0x6614($a1)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x18A0001C	# blez        $a1, . + 4 + (0x1C << 2)
	.word	0x00000000	# nop
	.word	0x30A30003	# andi        $v1, $a1, 0x3
	.word	0x1060000B	# beqz        $v1, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x2529CEB0	# addiu       $t1, $t1, -0x3150
	.word	0x00891021	# addu        $v0, $a0, $t1
	.word	0x904A0001	# lbu         $t2, 0x1($v0)
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x1464FFFC	# bne         $v1, $a0, . + 4 + (-0x4 << 2)
	.word	0xA04AFFFF	# sb          $t2, -0x1($v0)
	.word	0x1085000F	# beq         $a0, $a1, . + 4 + (0xF << 2)
	.word	0x00000000	# nop
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x256BCEB0	# addiu       $t3, $t3, -0x3150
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
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2599EC	# sw          $a1, -0x6614($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84CC5C	# lw          $a0, -0x33A4($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x144100A1	# bne         $v0, $at, . + 4 + (0xA1 << 2)
	.word	0x00000000	# nop
	jal	SYS_ExitCriticalSection
	.word	0x00000000	# nop
	.word	0x3C188007	# lui         $t8, 0x8007
	.word	0x8F1899E8	# lw          $t8, -0x6618($t8)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x1301009A	# beq         $t8, $at, . + 4 + (0x9A << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC4C	# lw          $v0, -0x33B4($v0)
	.word	0x00000000	# nop
	.word	0x10400004	# beqz        $v0, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x2442FFFF	# addiu       $v0, $v0, -0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22CC4C	# sw          $v0, -0x33B4($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	jal	cdc_get_position
	.word	0x2484CC78	# addiu       $a0, $a0, -0x3388
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084CC79	# lbu         $a0, -0x3387($a0)
	jal	cdp_bcd_to_int
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x9084CC7A	# lbu         $a0, -0x3386($a0)
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_bcd_to_int
	.word	0xAC23CC28	# sw          $v1, -0x33D8($at)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x9339CC7C	# lbu         $t9, -0x3384($t9)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x33280080	# andi        $t0, $t9, 0x80
	.word	0x1100000E	# beqz        $t0, . + 4 + (0xE << 2)
	.word	0xAC22CC84	# sw          $v0, -0x337C($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084CC7B	# lbu         $a0, -0x3385($a0)
	jal	cdp_bcd_to_int
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084CC7C	# lbu         $a0, -0x3384($a0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22CC38	# sw          $v0, -0x33C8($at)
	jal	cdp_bcd_to_int
	.word	0x3084007F	# andi        $a0, $a0, 0x7F
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0xAC22CC3C	# sw          $v0, -0x33C4($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084CC7B	# lbu         $a0, -0x3385($a0)
	jal	cdp_bcd_to_int
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084CC7C	# lbu         $a0, -0x3384($a0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22CC2C	# sw          $v0, -0x33D4($at)
	jal	cdp_bcd_to_int
	.word	0x3084007F	# andi        $a0, $a0, 0x7F
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22CC30	# sw          $v0, -0x33D0($at)
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63CC28	# lw          $v1, -0x33D8($v1)
	.word	0x00000000	# nop
	.word	0x1460000D	# bnez        $v1, . + 4 + (0xD << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC84	# sw          $zero, -0x337C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC2C	# sw          $zero, -0x33D4($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0xAC29CC30	# sw          $t1, -0x33D0($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC38	# sw          $zero, -0x33C8($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x240A0001	# addiu       $t2, $zero, 0x1
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0xAC2ACC3C	# sw          $t2, -0x33C4($at)
	.word	0x3C0B8007	# lui         $t3, 0x8007
	.word	0x8D6B9A38	# lw          $t3, -0x65C8($t3)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x106B0038	# beq         $v1, $t3, . + 4 + (0x38 << 2)
	.word	0xAC23CC28	# sw          $v1, -0x33D8($at)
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
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63CC28	# lw          $v1, -0x33D8($v1)
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_get_digit_entry_state
	.word	0xAC23CC34	# sw          $v1, -0x33CC($at)
	.word	0x14400024	# bnez        $v0, . + 4 + (0x24 << 2)
	.word	0x00000000	# nop
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C63CC28	# lw          $v1, -0x33D8($v1)
	.word	0x9042CC48	# lbu         $v0, -0x33B8($v0)
	.word	0xAFB1002C	# sw          $s1, 0x2C($sp)
	.word	0x0043082A	# slt         $at, $v0, $v1
	.word	0x1020000A	# beqz        $at, . + 4 + (0xA << 2)
	.word	0x00408821	# addu        $s1, $v0, $zero
	.word	0x02202021	# addu        $a0, $s1, $zero
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63CC28	# lw          $v1, -0x33D8($v1)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x0223082A	# slt         $at, $s1, $v1
	.word	0x1420FFF8	# bnez        $at, . + 4 + (-0x8 << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x918CCC49	# lbu         $t4, -0x33B7($t4)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC23CC28	# sw          $v1, -0x33D8($at)
	.word	0x006C082B	# sltu        $at, $v1, $t4
	.word	0x1020000A	# beqz        $at, . + 4 + (0xA << 2)
	.word	0x00608821	# addu        $s1, $v1, $zero
	.word	0x02202021	# addu        $a0, $s1, $zero
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x91ADCC49	# lbu         $t5, -0x33B7($t5)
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
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCECC40	# lw          $t6, -0x33C0($t6)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x01C1001A	# div         $zero, $t6, $at
	.word	0x00007810	# mfhi        $t7
	.word	0x11E00005	# beqz        $t7, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84CC44	# lw          $a0, -0x33BC($a0)
	jal	cdp_set_time_mode
	.word	0x00000000	# nop
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63CC28	# lw          $v1, -0x33D8($v1)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CC30	# lw          $t8, -0x33D0($t8)
	.word	0xAC239A38	# sw          $v1, -0x65C8($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC389A34	# sw          $t8, -0x65CC($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84CC60	# lw          $a0, -0x33A0($a0)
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
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39CC24	# lw          $t9, -0x33DC($t9)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x1721000A	# bne         $t9, $at, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC38	# sw          $zero, -0x33C8($at)
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_update_time_display
	.word	0xAC20CC3C	# sw          $zero, -0x33C4($at)
	.word	0x10000200	# b           . + 4 + (0x200 << 2)
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08CC34	# lw          $t0, -0x33CC($t0)
	.word	0x3C04800F	# lui         $a0, 0x800F
	.word	0x00084880	# sll         $t1, $t0, 2
	.word	0x00892021	# addu        $a0, $a0, $t1
	.word	0x8C84FCB0	# lw          $a0, -0x350($a0)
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
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4ACC34	# lw          $t2, -0x33CC($t2)
	.word	0x00000000	# nop
	.word	0x0142082A	# slt         $at, $t2, $v0
	.word	0x1420007B	# bnez        $at, . + 4 + (0x7B << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC1C	# lw          $v0, -0x33E4($v0)
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x10500006	# beq         $v0, $s0, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C0B8007	# lui         $t3, 0x8007
	.word	0x8D6B99E0	# lw          $t3, -0x6620($t3)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x15610014	# bne         $t3, $at, . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8007	# lui         $t4, 0x8007
	.word	0x8D8C99E8	# lw          $t4, -0x6618($t4)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15810005	# bne         $t4, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000046	# b           . + 4 + (0x46 << 2)
	.word	0x00000000	# nop
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADCC34	# lw          $t5, -0x33CC($t5)
	.word	0x3C04800F	# lui         $a0, 0x800F
	.word	0x000D7080	# sll         $t6, $t5, 2
	.word	0x008E2021	# addu        $a0, $a0, $t6
	.word	0x8C84FCB0	# lw          $a0, -0x350($a0)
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
	.word	0x3C18800F	# lui         $t8, 0x800F
	.word	0x2718FCB0	# addiu       $t8, $t8, -0x350
	.word	0x00117880	# sll         $t7, $s1, 2
	.word	0x0003C880	# sll         $t9, $v1, 2
	.word	0x03381021	# addu        $v0, $t9, $t8
	.word	0x01F88021	# addu        $s0, $t7, $t8
	.word	0x8E040000	# lw          $a0, 0x0($s0)
	.word	0xAFA3005C	# sw          $v1, 0x5C($sp)
	.word	0xAFA20030	# sw          $v0, 0x30($sp)
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	.word	0x8FA20030	# lw          $v0, 0x30($sp)
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x8FA3005C	# lw          $v1, 0x5C($sp)
	.word	0x0050082B	# sltu        $at, $v0, $s0
	.word	0x1020FFF6	# beqz        $at, . + 4 + (-0xA << 2)
	.word	0x00000000	# nop
	.word	0x8FB1002C	# lw          $s1, 0x2C($sp)
	.word	0x00000000	# nop
	.word	0x24080001	# addiu       $t0, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C098007	# lui         $t1, 0x8007
	.word	0x8D2999E8	# lw          $t1, -0x6618($t1)
	.word	0xAC28CC34	# sw          $t0, -0x33CC($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15210005	# bne         $t1, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000010	# b           . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0x3C04800F	# lui         $a0, 0x800F
	.word	0x8C84FCB4	# lw          $a0, -0x34C($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	jal	cdp_get_program_count
	.word	0x00000000	# nop
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4ACC34	# lw          $t2, -0x33CC($t2)
	.word	0x00000000	# nop
	.word	0x15420003	# bne         $t2, $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	jal	cdp_stop
	.word	0x00000000	# nop
	jal	cdp_get_digit_entry_state
	.word	0x00000000	# nop
	.word	0x1440018C	# bnez        $v0, . + 4 + (0x18C << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC1C	# lw          $v0, -0x33E4($v0)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410187	# bne         $v0, $at, . + 4 + (0x187 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0xAFB1002C	# sw          $s1, 0x2C($sp)
	jal	cdp_get_program_count
	.word	0x24110001	# addiu       $s1, $zero, 0x1
	.word	0x18400012	# blez        $v0, . + 4 + (0x12 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x3C0C800F	# lui         $t4, 0x800F
	.word	0x258CFCB0	# addiu       $t4, $t4, -0x350
	.word	0x00115880	# sll         $t3, $s1, 2
	.word	0x00036880	# sll         $t5, $v1, 2
	.word	0x01AC1021	# addu        $v0, $t5, $t4
	.word	0x016C8021	# addu        $s0, $t3, $t4
	.word	0x8E040000	# lw          $a0, 0x0($s0)
	.word	0xAFA3005C	# sw          $v1, 0x5C($sp)
	.word	0xAFA20030	# sw          $v0, 0x30($sp)
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	.word	0x8FA20030	# lw          $v0, 0x30($sp)
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x8FA3005C	# lw          $v1, 0x5C($sp)
	.word	0x0050082B	# sltu        $at, $v0, $s0
	.word	0x1020FFF6	# beqz        $at, . + 4 + (-0xA << 2)
	.word	0x00000000	# nop
	.word	0x8FB1002C	# lw          $s1, 0x2C($sp)
	.word	0x1000016E	# b           . + 4 + (0x16E << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x91EFCC49	# lbu         $t7, -0x33B7($t7)
	.word	0x8DCECC34	# lw          $t6, -0x33CC($t6)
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
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC1C	# lw          $v0, -0x33E4($v0)
	.word	0x00000000	# nop
	.word	0x1050001F	# beq         $v0, $s0, . + 4 + (0x1F << 2)
	.word	0x00000000	# nop
	.word	0x3C198007	# lui         $t9, 0x8007
	.word	0x8F3999E0	# lw          $t9, -0x6620($t9)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x1321001A	# beq         $t9, $at, . + 4 + (0x1A << 2)
	.word	0x00000000	# nop
	.word	0x3C108007	# lui         $s0, 0x8007
	.word	0x8E1099E8	# lw          $s0, -0x6618($s0)
	jal	cdp_shuffle_tracks
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x9318CC48	# lbu         $t8, -0x33B8($t8)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC38CC34	# sw          $t8, -0x33CC($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x16010005	# bne         $s0, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x1000005A	# b           . + 4 + (0x5A << 2)
	.word	0x00000000	# nop
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08CC34	# lw          $t0, -0x33CC($t0)
	.word	0x3C04800F	# lui         $a0, 0x800F
	.word	0x00084880	# sll         $t1, $t0, 2
	.word	0x00892021	# addu        $a0, $a0, $t1
	.word	0x8C84FCB0	# lw          $a0, -0x350($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x10000050	# b           . + 4 + (0x50 << 2)
	.word	0x00000000	# nop
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4ACC34	# lw          $t2, -0x33CC($t2)
	.word	0x3C04800F	# lui         $a0, 0x800F
	.word	0x000A5880	# sll         $t3, $t2, 2
	.word	0x008B2021	# addu        $a0, $a0, $t3
	.word	0x8C84FCB0	# lw          $a0, -0x350($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x10000046	# b           . + 4 + (0x46 << 2)
	.word	0x00000000	# nop
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x91ADCC48	# lbu         $t5, -0x33B8($t5)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C0C8007	# lui         $t4, 0x8007
	.word	0x8D8C99E8	# lw          $t4, -0x6618($t4)
	.word	0xAC2DCC34	# sw          $t5, -0x33CC($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15810005	# bne         $t4, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000039	# b           . + 4 + (0x39 << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCECC34	# lw          $t6, -0x33CC($t6)
	.word	0x3C04800F	# lui         $a0, 0x800F
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x008F2021	# addu        $a0, $a0, $t7
	.word	0x8C84FCB0	# lw          $a0, -0x350($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	jal	cdp_get_digit_entry_state
	.word	0x00000000	# nop
	.word	0x1440002D	# bnez        $v0, . + 4 + (0x2D << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x9339CC49	# lbu         $t9, -0x33B7($t9)
	.word	0x9042CC48	# lbu         $v0, -0x33B8($v0)
	.word	0xAFB1002C	# sw          $s1, 0x2C($sp)
	.word	0x0322082B	# sltu        $at, $t9, $v0
	.word	0x1420000E	# bnez        $at, . + 4 + (0xE << 2)
	.word	0x00408821	# addu        $s1, $v0, $zero
	.word	0x3C08800F	# lui         $t0, 0x800F
	.word	0x2508FCB0	# addiu       $t0, $t0, -0x350
	.word	0x0011C080	# sll         $t8, $s1, 2
	.word	0x03088021	# addu        $s0, $t8, $t0
	.word	0x8E040000	# lw          $a0, 0x0($s0)
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x9129CC49	# lbu         $t1, -0x33B7($t1)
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
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC1C	# lw          $v0, -0x33E4($v0)
	.word	0x00000000	# nop
	.word	0x1450000A	# bne         $v0, $s0, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3C0A8007	# lui         $t2, 0x8007
	.word	0x8D4A99E0	# lw          $t2, -0x6620($t2)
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
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC1C	# lw          $v0, -0x33E4($v0)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x144100DE	# bne         $v0, $at, . + 4 + (0xDE << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x916BCC49	# lbu         $t3, -0x33B7($t3)
	.word	0x9042CC48	# lbu         $v0, -0x33B8($v0)
	.word	0xAFB1002C	# sw          $s1, 0x2C($sp)
	.word	0x0162082B	# sltu        $at, $t3, $v0
	.word	0x1420000E	# bnez        $at, . + 4 + (0xE << 2)
	.word	0x00408821	# addu        $s1, $v0, $zero
	.word	0x3C0C800F	# lui         $t4, 0x800F
	.word	0x258CFCB0	# addiu       $t4, $t4, -0x350
	.word	0x00116880	# sll         $t5, $s1, 2
	.word	0x01AC8021	# addu        $s0, $t5, $t4
	.word	0x8E040000	# lw          $a0, 0x0($s0)
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x91CECC49	# lbu         $t6, -0x33B7($t6)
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
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC1C	# lw          $v0, -0x33E4($v0)
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x10500006	# beq         $v0, $s0, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8007	# lui         $t7, 0x8007
	.word	0x8DEF99E0	# lw          $t7, -0x6620($t7)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x15E10014	# bne         $t7, $at, . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39CC24	# lw          $t9, -0x33DC($t9)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x17210005	# bne         $t9, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x100000AB	# b           . + 4 + (0xAB << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CC34	# lw          $t8, -0x33CC($t8)
	.word	0x3C04800F	# lui         $a0, 0x800F
	.word	0x00184080	# sll         $t0, $t8, 2
	.word	0x00882021	# addu        $a0, $a0, $t0
	.word	0x8C84FCB0	# lw          $a0, -0x350($a0)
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
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29CC34	# lw          $t1, -0x33CC($t1)
	.word	0x00000000	# nop
	.word	0x11220031	# beq         $t1, $v0, . + 4 + (0x31 << 2)
	.word	0x00000000	# nop
	.word	0xAFB1002C	# sw          $s1, 0x2C($sp)
	jal	cdp_get_program_count
	.word	0x25310001	# addiu       $s1, $t1, 0x1
	.word	0x0051082A	# slt         $at, $v0, $s1
	.word	0x1420001A	# bnez        $at, . + 4 + (0x1A << 2)
	.word	0x8FB80054	# lw          $t8, 0x54($sp)
	.word	0x3C0B800F	# lui         $t3, 0x800F
	.word	0x256BFCB0	# addiu       $t3, $t3, -0x350
	.word	0x00115080	# sll         $t2, $s1, 2
	.word	0x014B8021	# addu        $s0, $t2, $t3
	.word	0xAFA00054	# sw          $zero, 0x54($sp)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADCC34	# lw          $t5, -0x33CC($t5)
	.word	0x3C0E800F	# lui         $t6, 0x800F
	.word	0x000D6080	# sll         $t4, $t5, 2
	.word	0x01CC7021	# addu        $t6, $t6, $t4
	.word	0x8DCEFCB0	# lw          $t6, -0x350($t6)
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
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08CC34	# lw          $t0, -0x33CC($t0)
	.word	0x3C04800F	# lui         $a0, 0x800F
	.word	0x00084880	# sll         $t1, $t0, 2
	.word	0x00892021	# addu        $a0, $a0, $t1
	.word	0x8C84FCB0	# lw          $a0, -0x350($a0)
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
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4ACC34	# lw          $t2, -0x33CC($t2)
	.word	0x3C04800F	# lui         $a0, 0x800F
	.word	0x000A5880	# sll         $t3, $t2, 2
	.word	0x008B2021	# addu        $a0, $a0, $t3
	.word	0x8C84FCB0	# lw          $a0, -0x350($a0)
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADCC34	# lw          $t5, -0x33CC($t5)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x25AC0001	# addiu       $t4, $t5, 0x1
	.word	0x8DCECC24	# lw          $t6, -0x33DC($t6)
	.word	0xAC2CCC34	# sw          $t4, -0x33CC($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15C10005	# bne         $t6, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x1000004C	# b           . + 4 + (0x4C << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFCC34	# lw          $t7, -0x33CC($t7)
	.word	0x3C04800F	# lui         $a0, 0x800F
	.word	0x000FC880	# sll         $t9, $t7, 2
	.word	0x00992021	# addu        $a0, $a0, $t9
	.word	0x8C84FCB0	# lw          $a0, -0x350($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x10000042	# b           . + 4 + (0x42 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC1C	# lw          $v0, -0x33E4($v0)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x1441000A	# bne         $v0, $at, . + 4 + (0xA << 2)
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CC34	# lw          $t8, -0x33CC($t8)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x27080001	# addiu       $t0, $t8, 0x1
	jal	cdp_start_fast_forward
	.word	0xAC28CC34	# sw          $t0, -0x33CC($at)
	.word	0x10000035	# b           . + 4 + (0x35 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x10500006	# beq         $v0, $s0, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C098007	# lui         $t1, 0x8007
	.word	0x8D2999E0	# lw          $t1, -0x6620($t1)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x1521001D	# bne         $t1, $at, . + 4 + (0x1D << 2)
	.word	0x00000000	# nop
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4ACC34	# lw          $t2, -0x33CC($t2)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x15410010	# bne         $t2, $at, . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BCC24	# lw          $t3, -0x33DC($t3)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15610007	# bne         $t3, $at, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x240D0001	# addiu       $t5, $zero, 0x1
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x1000001C	# b           . + 4 + (0x1C << 2)
	.word	0xAC2D99F8	# sw          $t5, -0x6608($at)
	jal	cdp_play_track
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x10000019	# b           . + 4 + (0x19 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CCC34	# lw          $t4, -0x33CC($t4)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x258EFFFF	# addiu       $t6, $t4, -0x1
	jal	cdp_start_rewind
	.word	0xAC2ECC34	# sw          $t6, -0x33CC($at)
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFCC34	# lw          $t7, -0x33CC($t7)
	.word	0x3C04800F	# lui         $a0, 0x800F
	.word	0x000FC880	# sll         $t9, $t7, 2
	.word	0x00992021	# addu        $a0, $a0, $t9
	.word	0x8C84FCB0	# lw          $a0, -0x350($a0)
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CC34	# lw          $t8, -0x33CC($t8)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x27080001	# addiu       $t0, $t8, 0x1
	.word	0xAC28CC34	# sw          $t0, -0x33CC($at)
	jal	cdc_play_bcd_track
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x00000000	# nop
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2999FC	# sw          $t1, -0x6604($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84CC64	# lw          $a0, -0x339C($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x144100DD	# bne         $v0, $at, . + 4 + (0xDD << 2)
	.word	0x00000000	# nop
	.word	0xAFB00024	# sw          $s0, 0x24($sp)
	.word	0x27A40048	# addiu       $a0, $sp, 0x48
	jal	cd_get_error
	.word	0x27A50044	# addiu       $a1, $sp, 0x44
	.word	0x93A30048	# lbu         $v1, 0x48($sp)
	.word	0x240A0001	# addiu       $t2, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x306B0010	# andi        $t3, $v1, 0x10
	.word	0x1160002C	# beqz        $t3, . + 4 + (0x2C << 2)
	.word	0xAC2ACC88	# sw          $t2, -0x3378($at)
	jal	cdp_set_no_disc_state
	.word	0x00000000	# nop
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x3C0D8007	# lui         $t5, 0x8007
	.word	0x8DAD99E0	# lw          $t5, -0x6620($t5)
	.word	0xAC2099F0	# sw          $zero, -0x6610($at)
	.word	0x24100016	# addiu       $s0, $zero, 0x16
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x15B00004	# bne         $t5, $s0, . + 4 + (0x4 << 2)
	.word	0xAC2599EC	# sw          $a1, -0x6614($at)
	.word	0x240C0038	# addiu       $t4, $zero, 0x38
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2C99E0	# sw          $t4, -0x6620($at)
	.word	0x3C0E8007	# lui         $t6, 0x8007
	.word	0x8DCE99E0	# lw          $t6, -0x6620($t6)
	.word	0x2401000F	# addiu       $at, $zero, 0xF
	.word	0x15C10004	# bne         $t6, $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x240F0037	# addiu       $t7, $zero, 0x37
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2F99E0	# sw          $t7, -0x6620($at)
	.word	0x3C198007	# lui         $t9, 0x8007
	.word	0x8F3999E0	# lw          $t9, -0x6620($t9)
	.word	0x2401000B	# addiu       $at, $zero, 0xB
	.word	0x17210004	# bne         $t9, $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x24180032	# addiu       $t8, $zero, 0x32
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC3899E8	# sw          $t8, -0x6618($at)
	.word	0x3C088007	# lui         $t0, 0x8007
	.word	0x8D0899E0	# lw          $t0, -0x6620($t0)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x15010004	# bne         $t0, $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x24090032	# addiu       $t1, $zero, 0x32
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2999E8	# sw          $t1, -0x6618($at)
	jal	cdp_reset_ui_for_no_disc
	.word	0x2402003A	# addiu       $v0, $zero, 0x3A
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x1000012A	# b           . + 4 + (0x12A << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x306A0008	# andi        $t2, $v1, 0x8
	.word	0x15400004	# bnez        $t2, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x93A20044	# lbu         $v0, 0x44($sp)
	.word	0x10000020	# b           . + 4 + (0x20 << 2)
	.word	0x24100016	# addiu       $s0, $zero, 0x16
	.word	0x3C0B8007	# lui         $t3, 0x8007
	.word	0x8D6B99E0	# lw          $t3, -0x6620($t3)
	.word	0x24100016	# addiu       $s0, $zero, 0x16
	.word	0x15700007	# bne         $t3, $s0, . + 4 + (0x7 << 2)
	.word	0x93A20044	# lbu         $v0, 0x44($sp)
	.word	0x240D0038	# addiu       $t5, $zero, 0x38
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2D99E0	# sw          $t5, -0x6620($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2099F0	# sw          $zero, -0x6610($at)
	.word	0x93A20044	# lbu         $v0, 0x44($sp)
	.word	0x00000000	# nop
	.word	0x304C0080	# andi        $t4, $v0, 0x80
	.word	0x11800004	# beqz        $t4, . + 4 + (0x4 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CBD4	# sw          $zero, -0x342C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CBDC	# sw          $zero, -0x3424($at)
	.word	0x304E0040	# andi        $t6, $v0, 0x40
	.word	0x11C00005	# beqz        $t6, . + 4 + (0x5 << 2)
	.word	0x30590010	# andi        $t9, $v0, 0x10
	.word	0x240F0001	# addiu       $t7, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2FCBD4	# sw          $t7, -0x342C($at)
	.word	0x30590010	# andi        $t9, $v0, 0x10
	.word	0x13200005	# beqz        $t9, . + 4 + (0x5 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CBD4	# sw          $zero, -0x342C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24180001	# addiu       $t8, $zero, 0x1
	.word	0xAC38CBE0	# sw          $t8, -0x3420($at)
	.word	0x30680004	# andi        $t0, $v1, 0x4
	.word	0x11000038	# beqz        $t0, . + 4 + (0x38 << 2)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x30490008	# andi        $t1, $v0, 0x8
	.word	0x11200027	# beqz        $t1, . + 4 + (0x27 << 2)
	.word	0xAC2099F0	# sw          $zero, -0x6610($at)
	jal	cdp_set_no_disc_state
	.word	0x00000000	# nop
	.word	0x3C0A8007	# lui         $t2, 0x8007
	.word	0x8D4A99E0	# lw          $t2, -0x6620($t2)
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x15500005	# bne         $t2, $s0, . + 4 + (0x5 << 2)
	.word	0xAC2599EC	# sw          $a1, -0x6614($at)
	.word	0x240B0038	# addiu       $t3, $zero, 0x38
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000017	# b           . + 4 + (0x17 << 2)
	.word	0xAC2B99E0	# sw          $t3, -0x6620($at)
	.word	0x3C0D8007	# lui         $t5, 0x8007
	.word	0x8DAD99E0	# lw          $t5, -0x6620($t5)
	.word	0x2401000F	# addiu       $at, $zero, 0xF
	.word	0x15A10005	# bne         $t5, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x240C0037	# addiu       $t4, $zero, 0x37
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x1000000E	# b           . + 4 + (0xE << 2)
	.word	0xAC2C99E0	# sw          $t4, -0x6620($at)
	.word	0x3C0E8007	# lui         $t6, 0x8007
	.word	0x8DCE99E8	# lw          $t6, -0x6618($t6)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x11C1000A	# beq         $t6, $at, . + 4 + (0xA << 2)
	.word	0x93A20044	# lbu         $v0, 0x44($sp)
	jal	cdp_reset_ui_for_no_disc
	.word	0x00000000	# nop
	.word	0x240F0032	# addiu       $t7, $zero, 0x32
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2F99E0	# sw          $t7, -0x6620($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x24190032	# addiu       $t9, $zero, 0x32
	.word	0xAC3999E8	# sw          $t9, -0x6618($at)
	.word	0x93A20044	# lbu         $v0, 0x44($sp)
	.word	0x93A30048	# lbu         $v1, 0x48($sp)
	.word	0x10000010	# b           . + 4 + (0x10 << 2)
	.word	0x306A0001	# andi        $t2, $v1, 0x1
	.word	0x30580040	# andi        $t8, $v0, 0x40
	.word	0x17000007	# bnez        $t8, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x30480020	# andi        $t0, $v0, 0x20
	.word	0x15000004	# bnez        $t0, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x30490010	# andi        $t1, $v0, 0x10
	.word	0x11200007	# beqz        $t1, . + 4 + (0x7 << 2)
	.word	0x306A0001	# andi        $t2, $v1, 0x1
	jal	cdp_stop
	.word	0x00000000	# nop
	.word	0x93A20044	# lbu         $v0, 0x44($sp)
	.word	0x93A30048	# lbu         $v1, 0x48($sp)
	.word	0x00000000	# nop
	.word	0x306A0001	# andi        $t2, $v1, 0x1
	.word	0x11400044	# beqz        $t2, . + 4 + (0x44 << 2)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x304B0080	# andi        $t3, $v0, 0x80
	.word	0x11600039	# beqz        $t3, . + 4 + (0x39 << 2)
	.word	0xAC2099F0	# sw          $zero, -0x6610($at)
	.word	0x3C0D8007	# lui         $t5, 0x8007
	.word	0x8DAD99E0	# lw          $t5, -0x6620($t5)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x15A10005	# bne         $t5, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x2404000A	# addiu       $a0, $zero, 0xA
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000038	# b           . + 4 + (0x38 << 2)
	.word	0xAC2499E4	# sw          $a0, -0x661C($at)
	.word	0x3C0C8007	# lui         $t4, 0x8007
	.word	0x8D8C99E0	# lw          $t4, -0x6620($t4)
	.word	0x2401000B	# addiu       $at, $zero, 0xB
	.word	0x15810005	# bne         $t4, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x2404000B	# addiu       $a0, $zero, 0xB
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x1000002F	# b           . + 4 + (0x2F << 2)
	.word	0xAC2499E4	# sw          $a0, -0x661C($at)
	.word	0x3C0E8007	# lui         $t6, 0x8007
	.word	0x8DCE99E0	# lw          $t6, -0x6620($t6)
	.word	0x2402003A	# addiu       $v0, $zero, 0x3A
	.word	0x15C2000A	# bne         $t6, $v0, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8007	# lui         $t7, 0x8007
	.word	0x8DEF99E8	# lw          $t7, -0x6618($t7)
	.word	0x00000000	# nop
	.word	0x15E20005	# bne         $t7, $v0, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x24040012	# addiu       $a0, $zero, 0x12
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000021	# b           . + 4 + (0x21 << 2)
	.word	0xAC2499E4	# sw          $a0, -0x661C($at)
	.word	0x3C198007	# lui         $t9, 0x8007
	.word	0x8F3999E0	# lw          $t9, -0x6620($t9)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x1721000A	# bne         $t9, $at, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3C188007	# lui         $t8, 0x8007
	.word	0x8F1899E8	# lw          $t8, -0x6618($t8)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x17010005	# bne         $t8, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x24040013	# addiu       $a0, $zero, 0x13
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000013	# b           . + 4 + (0x13 << 2)
	.word	0xAC2499E4	# sw          $a0, -0x661C($at)
	.word	0x3C088007	# lui         $t0, 0x8007
	.word	0x8D0899E0	# lw          $t0, -0x6620($t0)
	.word	0x00000000	# nop
	.word	0x1510000E	# bne         $t0, $s0, . + 4 + (0xE << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC88	# sw          $zero, -0x3378($at)
	.word	0x24040016	# addiu       $a0, $zero, 0x16
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xAC2499E4	# sw          $a0, -0x661C($at)
	.word	0x3C098007	# lui         $t1, 0x8007
	.word	0x8D2999E0	# lw          $t1, -0x6620($t1)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x15210005	# bne         $t1, $at, . + 4 + (0x5 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x24040014	# addiu       $a0, $zero, 0x14
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2499E4	# sw          $a0, -0x661C($at)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84CC68	# lw          $a0, -0x3398($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410002	# bne         $v0, $at, . + 4 + (0x2 << 2)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2099F0	# sw          $zero, -0x6610($at)
	.word	0x3C0A8007	# lui         $t2, 0x8007
	.word	0x8D4A99F0	# lw          $t2, -0x6610($t2)
	.word	0x00000000	# nop
	.word	0x1540002F	# bnez        $t2, . + 4 + (0x2F << 2)
	.word	0x00000000	# nop
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x8CA599EC	# lw          $a1, -0x6614($a1)
	.word	0x00000000	# nop
	.word	0x10A0002A	# beqz        $a1, . + 4 + (0x2A << 2)
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x9084CEB0	# lbu         $a0, -0x3150($a0)
	jal	cdp_start_command
	.word	0xAC2B99F0	# sw          $t3, -0x6610($at)
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x8CA599EC	# lw          $a1, -0x6614($a1)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x18A0001C	# blez        $a1, . + 4 + (0x1C << 2)
	.word	0x00000000	# nop
	.word	0x30A30003	# andi        $v1, $a1, 0x3
	.word	0x1060000B	# beqz        $v1, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x25ADCEB0	# addiu       $t5, $t5, -0x3150
	.word	0x008D1021	# addu        $v0, $a0, $t5
	.word	0x904C0001	# lbu         $t4, 0x1($v0)
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x1464FFFC	# bne         $v1, $a0, . + 4 + (-0x4 << 2)
	.word	0xA04CFFFF	# sb          $t4, -0x1($v0)
	.word	0x1085000F	# beq         $a0, $a1, . + 4 + (0xF << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x25CECEB0	# addiu       $t6, $t6, -0x3150
	.word	0x008E1021	# addu        $v0, $a0, $t6
	.word	0x00AE1821	# addu        $v1, $a1, $t6
	.word	0x904F0001	# lbu         $t7, 0x1($v0)
	.word	0x90590002	# lbu         $t9, 0x2($v0)
	.word	0x90580003	# lbu         $t8, 0x3($v0)
	.word	0x90480004	# lbu         $t0, 0x4($v0)
	.word	0xA04F0000	# sb          $t7, 0x0($v0)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0xA059FFFD	# sb          $t9, -0x3($v0)
	.word	0xA058FFFE	# sb          $t8, -0x2($v0)
	.word	0x1443FFF7	# bne         $v0, $v1, . + 4 + (-0x9 << 2)
	.word	0xA048FFFF	# sb          $t0, -0x1($v0)
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2599EC	# sw          $a1, -0x6614($at)
	.word	0x3C048007	# lui         $a0, 0x8007
	.word	0x8C8499E4	# lw          $a0, -0x661C($a0)
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x8CA599EC	# lw          $a1, -0x6614($a1)
	.word	0x10800018	# beqz        $a0, . + 4 + (0x18 << 2)
	.word	0x00000000	# nop
	.word	0x3C098007	# lui         $t1, 0x8007
	.word	0x8D2999F0	# lw          $t1, -0x6610($t1)
	.word	0x00000000	# nop
	.word	0x11200008	# beqz        $t1, . + 4 + (0x8 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x00250821	# addu        $at, $at, $a1
	.word	0x308A00FF	# andi        $t2, $a0, 0xFF
	.word	0xA02ACEB0	# sb          $t2, -0x3150($at)
	.word	0x24A50001	# addiu       $a1, $a1, 0x1
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xAC2599EC	# sw          $a1, -0x6614($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2599EC	# sw          $a1, -0x6614($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0xAC2B99F0	# sw          $t3, -0x6610($at)
	.word	0x3C018007	# lui         $at, 0x8007
	jal	cdp_start_command
	.word	0xAC2499E4	# sw          $a0, -0x661C($at)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2499E4	# sw          $a0, -0x661C($at)
	jal	cdp_update_transport_highlight
	.word	0x00000000	# nop
	jal	cdp_update_ui
	.word	0x00000000	# nop
	.word	0x3C0D8007	# lui         $t5, 0x8007
	.word	0x8DAD99E8	# lw          $t5, -0x6618($t5)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x11A10003	# beq         $t5, $at, . + 4 + (0x3 << 2)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15A10008	# bne         $t5, $at, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CCBD8	# lw          $t4, -0x3428($t4)
	.word	0x00000000	# nop
	.word	0x11800003	# beqz        $t4, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	jal	cdp_stop
	.word	0x00000000	# nop
	jal	cdp_get_time_mode
	.word	0x00000000	# nop
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0x1441000C	# bne         $v0, $at, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8007	# lui         $t6, 0x8007
	.word	0x8DCE99E8	# lw          $t6, -0x6618($t6)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x11C10003	# beq         $t6, $at, . + 4 + (0x3 << 2)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x15C1000D	# bne         $t6, $at, . + 4 + (0xD << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	jal	cdp_update_time_display
	.word	0x00000000	# nop
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C0F8007	# lui         $t7, 0x8007
	.word	0x8DEF99E8	# lw          $t7, -0x6618($t7)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x11E10004	# beq         $t7, $at, . + 4 + (0x4 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	jal	cdp_update_time_display
	.word	0x00000000	# nop
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0078	# addiu       $sp, $sp, 0x78
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	cdp_poll_events
	.set	reorder
	.rdata
	.align	2
	.word	L8003649C
	.word	L800364C8
	.word	L800364AC
	.word	L80036538
	.word	L80036538
	.word	L80036538
	.word	L80036538
	.word	L80036538
	.word	L800364D8
	.word	L800364E8
	.word	L8003644C
	.word	L80036538
	.word	L80036528
	.word	L800364F8
	.word	L80036538
	.word	L80036538
	.word	L80036538
	.word	L80036410
	.word	L80036410
	.word	L800363EC
	.word	L80036538
	.word	L80036528
	.word	L80036538
	.word	L8003643C
	.word	L80036538
	.word	L80036528
	.word	L80036538
	.word	L80036538
	.word	L80036538
	.word	L80036538
	.word	L80036508
	.word	L80036528
	.word	L8003644C
	.word	L80036518
	.text
