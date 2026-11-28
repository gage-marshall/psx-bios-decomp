/*
 * cdp_poll_events: NON_MATCHING in src/shell/cdctrl.c; its words as the ROM has them (jp11).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_poll_events 2
cdp_poll_events:
	.frame	$sp, 0, $31
	.word	0x27BDFF90	# addiu       $sp, $sp, -0x70
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x8C84C4A0	# lw          $a0, -0x3B60($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x1441008F	# bne         $v0, $at, . + 4 + (0x8F << 2)
	.word	0x00000000	# nop
	.word	0x3C028006	# lui         $v0, 0x8006
	.word	0x8C425F70	# lw          $v0, 0x5F70($v0)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC205F80	# sw          $zero, 0x5F80($at)
	.word	0x244EFFFE	# addiu       $t6, $v0, -0x2
	.word	0x2DC10018	# sltiu       $at, $t6, 0x18
	.word	0x10200059	# beqz        $at, . + 4 + (0x59 << 2)
	.word	0x00000000	# nop
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x002E0821	# addu        $at, $at, $t6
	.word	0x8C2E925C	# lw          $t6, -0x6DA4($at)
	.word	0x00000000	# nop
	.word	0x01C00008	# jr          $t6
	.word	0x00000000	# nop
L800363B4:
	.word	0x240F0032	# addiu       $t7, $zero, 0x32
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2F5F78	# sw          $t7, 0x5F78($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x24180032	# addiu       $t8, $zero, 0x32
	.word	0x1000004B	# b           . + 4 + (0x4B << 2)
	.word	0xAC385F70	# sw          $t8, 0x5F70($at)
L800363D0:
	.word	0x24190034	# addiu       $t9, $zero, 0x34
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC395F78	# sw          $t9, 0x5F78($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x24080034	# addiu       $t0, $zero, 0x34
	.word	0xAC285F70	# sw          $t0, 0x5F70($at)
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_update_time_display
	.word	0xAC20C460	# sw          $zero, -0x3BA0($at)
	.word	0x10000040	# b           . + 4 + (0x40 << 2)
	.word	0x00000000	# nop
L800363FC:
	.word	0x24090036	# addiu       $t1, $zero, 0x36
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x1000003C	# b           . + 4 + (0x3C << 2)
	.word	0xAC295F70	# sw          $t1, 0x5F70($at)
L8003640C:
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20C468	# sw          $zero, -0x3B98($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x240A0035	# addiu       $t2, $zero, 0x35
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42C46C	# lw          $v0, -0x3B94($v0)
	.word	0xAC2A5F70	# sw          $t2, 0x5F70($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20C460	# sw          $zero, -0x3BA0($at)
	.word	0x244BFFCE	# addiu       $t3, $v0, -0x32
	.word	0x2D61000A	# sltiu       $at, $t3, 0xA
	.word	0x1020002F	# beqz        $at, . + 4 + (0x2F << 2)
	.word	0x00000000	# nop
	.word	0x000B5880	# sll         $t3, $t3, 2
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x002B0821	# addu        $at, $at, $t3
	.word	0x8C2B9234	# lw          $t3, -0x6DCC($at)
	.word	0x00000000	# nop
	.word	0x01600008	# jr          $t3
	.word	0x00000000	# nop
L8003645C:
	.word	0x2404000B	# addiu       $a0, $zero, 0xB
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000024	# b           . + 4 + (0x24 << 2)
	.word	0xAC245F74	# sw          $a0, 0x5F74($at)
L8003646C:
	.word	0x240C0034	# addiu       $t4, $zero, 0x34
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2C5F70	# sw          $t4, 0x5F70($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x240D0034	# addiu       $t5, $zero, 0x34
	.word	0x1000001D	# b           . + 4 + (0x1D << 2)
	.word	0xAC2D5F78	# sw          $t5, 0x5F78($at)
L80036488:
	.word	0x24040014	# addiu       $a0, $zero, 0x14
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000019	# b           . + 4 + (0x19 << 2)
	.word	0xAC245F74	# sw          $a0, 0x5F74($at)
L80036498:
	.word	0x24040012	# addiu       $a0, $zero, 0x12
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000015	# b           . + 4 + (0x15 << 2)
	.word	0xAC245F74	# sw          $a0, 0x5F74($at)
L800364A8:
	.word	0x24040013	# addiu       $a0, $zero, 0x13
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0xAC245F74	# sw          $a0, 0x5F74($at)
L800364B8:
	.word	0x240E0037	# addiu       $t6, $zero, 0x37
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0xAC2E5F70	# sw          $t6, 0x5F70($at)
L800364C8:
	.word	0x240F0038	# addiu       $t7, $zero, 0x38
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xAC2F5F70	# sw          $t7, 0x5F70($at)
L800364D8:
	.word	0x2418003D	# addiu       $t8, $zero, 0x3D
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0xAC385F70	# sw          $t8, 0x5F70($at)
L800364E8:
	.word	0x2419003E	# addiu       $t9, $zero, 0x3E
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000001	# b           . + 4 + (0x1 << 2)
	.word	0xAC395F70	# sw          $t9, 0x5F70($at)
L800364F8:
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x8CA55F7C	# lw          $a1, 0x5F7C($a1)
	.word	0x00000000	# nop
	.word	0x10A0002A	# beqz        $a1, . + 4 + (0x2A << 2)
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x24080001	# addiu       $t0, $zero, 0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x9084C700	# lbu         $a0, -0x3900($a0)
	jal	cdp_start_command
	.word	0xAC285F80	# sw          $t0, 0x5F80($at)
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x8CA55F7C	# lw          $a1, 0x5F7C($a1)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x18A0001C	# blez        $a1, . + 4 + (0x1C << 2)
	.word	0x00000000	# nop
	.word	0x30A30003	# andi        $v1, $a1, 0x3
	.word	0x1060000B	# beqz        $v1, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x2529C700	# addiu       $t1, $t1, -0x3900
	.word	0x00891021	# addu        $v0, $a0, $t1
	.word	0x904A0001	# lbu         $t2, 0x1($v0)
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x1464FFFC	# bne         $v1, $a0, . + 4 + (-0x4 << 2)
	.word	0xA04AFFFF	# sb          $t2, -0x1($v0)
	.word	0x1085000F	# beq         $a0, $a1, . + 4 + (0xF << 2)
	.word	0x00000000	# nop
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x256BC700	# addiu       $t3, $t3, -0x3900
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
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC255F7C	# sw          $a1, 0x5F7C($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84C4A4	# lw          $a0, -0x3B5C($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x144100A7	# bne         $v0, $at, . + 4 + (0xA7 << 2)
	.word	0x00000000	# nop
	jal	SYS_ExitCriticalSection
	.word	0x00000000	# nop
	.word	0x3C188006	# lui         $t8, 0x8006
	.word	0x8F185F78	# lw          $t8, 0x5F78($t8)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x130100A0	# beq         $t8, $at, . + 4 + (0xA0 << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42C494	# lw          $v0, -0x3B6C($v0)
	.word	0x00000000	# nop
	.word	0x10400004	# beqz        $v0, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x2442FFFF	# addiu       $v0, $v0, -0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22C494	# sw          $v0, -0x3B6C($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	jal	cdc_get_position
	.word	0x2484C4C0	# addiu       $a0, $a0, -0x3B40
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084C4C1	# lbu         $a0, -0x3B3F($a0)
	jal	cdp_bcd_to_int
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x9084C4C2	# lbu         $a0, -0x3B3E($a0)
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_bcd_to_int
	.word	0xAC23C470	# sw          $v1, -0x3B90($at)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x9339C4C4	# lbu         $t9, -0x3B3C($t9)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x33280080	# andi        $t0, $t9, 0x80
	.word	0x1100000E	# beqz        $t0, . + 4 + (0xE << 2)
	.word	0xAC22C4CC	# sw          $v0, -0x3B34($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084C4C3	# lbu         $a0, -0x3B3D($a0)
	jal	cdp_bcd_to_int
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084C4C4	# lbu         $a0, -0x3B3C($a0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22C480	# sw          $v0, -0x3B80($at)
	jal	cdp_bcd_to_int
	.word	0x3084007F	# andi        $a0, $a0, 0x7F
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0xAC22C484	# sw          $v0, -0x3B7C($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084C4C3	# lbu         $a0, -0x3B3D($a0)
	jal	cdp_bcd_to_int
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084C4C4	# lbu         $a0, -0x3B3C($a0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22C474	# sw          $v0, -0x3B8C($at)
	jal	cdp_bcd_to_int
	.word	0x3084007F	# andi        $a0, $a0, 0x7F
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22C478	# sw          $v0, -0x3B88($at)
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63C470	# lw          $v1, -0x3B90($v1)
	.word	0x00000000	# nop
	.word	0x1460000D	# bnez        $v1, . + 4 + (0xD << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20C4CC	# sw          $zero, -0x3B34($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20C474	# sw          $zero, -0x3B8C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0xAC29C478	# sw          $t1, -0x3B88($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20C480	# sw          $zero, -0x3B80($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x240A0001	# addiu       $t2, $zero, 0x1
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0xAC2AC484	# sw          $t2, -0x3B7C($at)
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C845FC8	# lw          $a0, 0x5FC8($a0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1064002C	# beq         $v1, $a0, . + 4 + (0x2C << 2)
	.word	0xAC23C470	# sw          $v1, -0x3B90($at)
	jal	cdp_get_program_flag
	.word	0x00000000	# nop
	.word	0x14400028	# bnez        $v0, . + 4 + (0x28 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_shuffle_flag
	.word	0x00000000	# nop
	.word	0x14400024	# bnez        $v0, . + 4 + (0x24 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_repeat_mode
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x1041001F	# beq         $v0, $at, . + 4 + (0x1F << 2)
	.word	0x00000000	# nop
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63C470	# lw          $v1, -0x3B90($v1)
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_get_digit_entry_state
	.word	0xAC23C47C	# sw          $v1, -0x3B84($at)
	.word	0x14400018	# bnez        $v0, . + 4 + (0x18 << 2)
	.word	0x00000000	# nop
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C845FC8	# lw          $a0, 0x5FC8($a0)
	.word	0x8C63C470	# lw          $v1, -0x3B90($v1)
	.word	0x00000000	# nop
	.word	0x0083082A	# slt         $at, $a0, $v1
	.word	0x10200006	# beqz        $at, . + 4 + (0x6 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC245FC8	# sw          $a0, 0x5FC8($at)
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x0064082A	# slt         $at, $v1, $a0
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000006	# b           . + 4 + (0x6 << 2)
	.word	0xAC23C470	# sw          $v1, -0x3B90($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC23C470	# sw          $v1, -0x3B90($at)
	.word	0x00602021	# addu        $a0, $v1, $zero
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	jal	cdp_get_time_mode
	.word	0x00000000	# nop
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0x1441000C	# bne         $v0, $at, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BC488	# lw          $t3, -0x3B78($t3)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x0161001A	# div         $zero, $t3, $at
	.word	0x00006010	# mfhi        $t4
	.word	0x11800005	# beqz        $t4, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84C48C	# lw          $a0, -0x3B74($a0)
	jal	cdp_set_time_mode
	.word	0x00000000	# nop
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADC478	# lw          $t5, -0x3B88($t5)
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63C470	# lw          $v1, -0x3B90($v1)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x3C0E8006	# lui         $t6, 0x8006
	.word	0x8DCE5F8C	# lw          $t6, 0x5F8C($t6)
	.word	0xAC2D5FC4	# sw          $t5, 0x5FC4($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x11C0000F	# beqz        $t6, . + 4 + (0xF << 2)
	.word	0xAC245FC8	# sw          $a0, 0x5FC8($at)
	.word	0x3C0F8006	# lui         $t7, 0x8006
	.word	0x8DEF5F78	# lw          $t7, 0x5F78($t7)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x15E1000A	# bne         $t7, $at, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18C484	# lw          $t8, -0x3B7C($t8)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x17010005	# bne         $t8, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_play_track
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC205F8C	# sw          $zero, 0x5F8C($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84C4A8	# lw          $a0, -0x3B58($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410200	# bne         $v0, $at, . + 4 + (0x200 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_repeat_mode
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410019	# bne         $v0, $at, . + 4 + (0x19 << 2)
	.word	0x00000000	# nop
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39C46C	# lw          $t9, -0x3B94($t9)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x1721000A	# bne         $t9, $at, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20C480	# sw          $zero, -0x3B80($at)
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_update_time_display
	.word	0xAC20C484	# sw          $zero, -0x3B7C($at)
	.word	0x100001EB	# b           . + 4 + (0x1EB << 2)
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08C47C	# lw          $t0, -0x3B84($t0)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x00084880	# sll         $t1, $t0, 2
	.word	0x00892021	# addu        $a0, $a0, $t1
	.word	0x8C84DFF0	# lw          $a0, -0x2010($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x100001E1	# b           . + 4 + (0x1E1 << 2)
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	jal	cdp_get_program_flag
	.word	0xAFB00024	# sw          $s0, 0x24($sp)
	.word	0x1040007D	# beqz        $v0, . + 4 + (0x7D << 2)
	.word	0x00000000	# nop
	jal	cdp_get_program_count
	.word	0x00000000	# nop
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4AC47C	# lw          $t2, -0x3B84($t2)
	.word	0x00000000	# nop
	.word	0x0142082A	# slt         $at, $t2, $v0
	.word	0x14200075	# bnez        $at, . + 4 + (0x75 << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42C464	# lw          $v0, -0x3B9C($v0)
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x14500014	# bne         $v0, $s0, . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	.word	0x3C0B8006	# lui         $t3, 0x8006
	.word	0x8D6B5F78	# lw          $t3, 0x5F78($t3)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15610005	# bne         $t3, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000045	# b           . + 4 + (0x45 << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CC47C	# lw          $t4, -0x3B84($t4)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x000C6880	# sll         $t5, $t4, 2
	.word	0x008D2021	# addu        $a0, $a0, $t5
	.word	0x8C84DFF0	# lw          $a0, -0x2010($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x1000003B	# b           . + 4 + (0x3B << 2)
	.word	0x00000000	# nop
	jal	cdp_get_repeat_mode
	.word	0x00000000	# nop
	.word	0x1450002E	# bne         $v0, $s0, . + 4 + (0x2E << 2)
	.word	0x00000000	# nop
	jal	cdp_get_digit_entry_state
	.word	0x00000000	# nop
	.word	0x14400019	# bnez        $v0, . + 4 + (0x19 << 2)
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	jal	cdp_get_program_count
	.word	0xAFA3006C	# sw          $v1, 0x6C($sp)
	.word	0x8FA3006C	# lw          $v1, 0x6C($sp)
	.word	0x18400012	# blez        $v0, . + 4 + (0x12 << 2)
	.word	0x00403021	# addu        $a2, $v0, $zero
	.word	0x3C0F8012	# lui         $t7, 0x8012
	.word	0x25EFDFF0	# addiu       $t7, $t7, -0x2010
	.word	0x00037080	# sll         $t6, $v1, 2
	.word	0x0006C080	# sll         $t8, $a2, 2
	.word	0x030F1021	# addu        $v0, $t8, $t7
	.word	0x01CF8021	# addu        $s0, $t6, $t7
	.word	0x8E040000	# lw          $a0, 0x0($s0)
	.word	0xAFA60054	# sw          $a2, 0x54($sp)
	.word	0xAFA20028	# sw          $v0, 0x28($sp)
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	.word	0x8FA20028	# lw          $v0, 0x28($sp)
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x8FA60054	# lw          $a2, 0x54($sp)
	.word	0x0050082B	# sltu        $at, $v0, $s0
	.word	0x1020FFF6	# beqz        $at, . + 4 + (-0xA << 2)
	.word	0x00000000	# nop
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C088006	# lui         $t0, 0x8006
	.word	0x8D085F78	# lw          $t0, 0x5F78($t0)
	.word	0xAC39C47C	# sw          $t9, -0x3B84($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15010005	# bne         $t0, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000010	# b           . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x8C84DFF4	# lw          $a0, -0x200C($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	jal	cdp_get_program_count
	.word	0x00000000	# nop
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29C47C	# lw          $t1, -0x3B84($t1)
	.word	0x00000000	# nop
	.word	0x15220003	# bne         $t1, $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	jal	cdp_stop
	.word	0x00000000	# nop
	jal	cdp_get_digit_entry_state
	.word	0x00000000	# nop
	.word	0x1440017D	# bnez        $v0, . + 4 + (0x17D << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42C464	# lw          $v0, -0x3B9C($v0)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410178	# bne         $v0, $at, . + 4 + (0x178 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	jal	cdp_get_program_count
	.word	0xAFA3006C	# sw          $v1, 0x6C($sp)
	.word	0x8FA3006C	# lw          $v1, 0x6C($sp)
	.word	0x18400171	# blez        $v0, . + 4 + (0x171 << 2)
	.word	0x00403021	# addu        $a2, $v0, $zero
	.word	0x3C0B8012	# lui         $t3, 0x8012
	.word	0x256BDFF0	# addiu       $t3, $t3, -0x2010
	.word	0x00035080	# sll         $t2, $v1, 2
	.word	0x00066080	# sll         $t4, $a2, 2
	.word	0x018B1021	# addu        $v0, $t4, $t3
	.word	0x014B8021	# addu        $s0, $t2, $t3
	.word	0x8E040000	# lw          $a0, 0x0($s0)
	.word	0xAFA60054	# sw          $a2, 0x54($sp)
	.word	0xAFA20028	# sw          $v0, 0x28($sp)
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	.word	0x8FA20028	# lw          $v0, 0x28($sp)
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x8FA60054	# lw          $a2, 0x54($sp)
	.word	0x0050082B	# sltu        $at, $v0, $s0
	.word	0x1020FFF6	# beqz        $at, . + 4 + (-0xA << 2)
	.word	0x00000000	# nop
	.word	0x1000015F	# b           . + 4 + (0x15F << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x91CEC491	# lbu         $t6, -0x3B6F($t6)
	.word	0x8DADC47C	# lw          $t5, -0x3B84($t5)
	.word	0x00000000	# nop
	.word	0x01AE082B	# sltu        $at, $t5, $t6
	.word	0x14200099	# bnez        $at, . + 4 + (0x99 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_program_flag
	.word	0x00000000	# nop
	.word	0x14400095	# bnez        $v0, . + 4 + (0x95 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_repeat_mode
	.word	0x00000000	# nop
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x1450005F	# bne         $v0, $s0, . + 4 + (0x5F << 2)
	.word	0x00000000	# nop
	jal	cdp_get_shuffle_flag
	.word	0x00000000	# nop
	.word	0x10400029	# beqz        $v0, . + 4 + (0x29 << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42C464	# lw          $v0, -0x3B9C($v0)
	.word	0x00000000	# nop
	.word	0x1050001A	# beq         $v0, $s0, . + 4 + (0x1A << 2)
	.word	0x00000000	# nop
	.word	0x3C108006	# lui         $s0, 0x8006
	.word	0x8E105F78	# lw          $s0, 0x5F78($s0)
	jal	cdp_shuffle_tracks
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x9318C490	# lbu         $t8, -0x3B70($t8)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC38C47C	# sw          $t8, -0x3B84($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x16010005	# bne         $s0, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000056	# b           . + 4 + (0x56 << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFC47C	# lw          $t7, -0x3B84($t7)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x000FC880	# sll         $t9, $t7, 2
	.word	0x00992021	# addu        $a0, $a0, $t9
	.word	0x8C84DFF0	# lw          $a0, -0x2010($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x1000004C	# b           . + 4 + (0x4C << 2)
	.word	0x00000000	# nop
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08C47C	# lw          $t0, -0x3B84($t0)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x00084880	# sll         $t1, $t0, 2
	.word	0x00892021	# addu        $a0, $a0, $t1
	.word	0x8C84DFF0	# lw          $a0, -0x2010($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x10000042	# b           . + 4 + (0x42 << 2)
	.word	0x00000000	# nop
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x914AC490	# lbu         $t2, -0x3B70($t2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C0C8006	# lui         $t4, 0x8006
	.word	0x8D8C5F78	# lw          $t4, 0x5F78($t4)
	.word	0xAC2AC47C	# sw          $t2, -0x3B84($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15810005	# bne         $t4, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000035	# b           . + 4 + (0x35 << 2)
	.word	0x00000000	# nop
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BC47C	# lw          $t3, -0x3B84($t3)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x000B6880	# sll         $t5, $t3, 2
	.word	0x008D2021	# addu        $a0, $a0, $t5
	.word	0x8C84DFF0	# lw          $a0, -0x2010($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	jal	cdp_get_digit_entry_state
	.word	0x00000000	# nop
	.word	0x14400029	# bnez        $v0, . + 4 + (0x29 << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x91CEC491	# lbu         $t6, -0x3B6F($t6)
	.word	0x9042C490	# lbu         $v0, -0x3B70($v0)
	.word	0x00000000	# nop
	.word	0x01C2082B	# sltu        $at, $t6, $v0
	.word	0x14200021	# bnez        $at, . + 4 + (0x21 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x3C0F8012	# lui         $t7, 0x8012
	.word	0x25EFDFF0	# addiu       $t7, $t7, -0x2010
	.word	0x0003C080	# sll         $t8, $v1, 2
	.word	0x030F8021	# addu        $s0, $t8, $t7
	.word	0x8E040000	# lw          $a0, 0x0($s0)
	.word	0xAFA3006C	# sw          $v1, 0x6C($sp)
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	.word	0x8FA3006C	# lw          $v1, 0x6C($sp)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x9339C491	# lbu         $t9, -0x3B6F($t9)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x0323082B	# sltu        $at, $t9, $v1
	.word	0x1020FFF6	# beqz        $at, . + 4 + (-0xA << 2)
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x10000010	# b           . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_shuffle_flag
	.word	0x00000000	# nop
	.word	0x1040000A	# beqz        $v0, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42C464	# lw          $v0, -0x3B9C($v0)
	.word	0x00000000	# nop
	.word	0x14500005	# bne         $v0, $s0, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	jal	cdp_stop
	.word	0x00000000	# nop
	jal	cdp_get_digit_entry_state
	.word	0x00000000	# nop
	.word	0x144000DD	# bnez        $v0, . + 4 + (0xDD << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42C464	# lw          $v0, -0x3B9C($v0)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x144100D8	# bne         $v0, $at, . + 4 + (0xD8 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x9108C491	# lbu         $t0, -0x3B6F($t0)
	.word	0x9042C490	# lbu         $v0, -0x3B70($v0)
	.word	0x00000000	# nop
	.word	0x0102082B	# sltu        $at, $t0, $v0
	.word	0x142000CF	# bnez        $at, . + 4 + (0xCF << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x3C0A8012	# lui         $t2, 0x8012
	.word	0x254ADFF0	# addiu       $t2, $t2, -0x2010
	.word	0x00034880	# sll         $t1, $v1, 2
	.word	0x012A8021	# addu        $s0, $t1, $t2
	.word	0x8E040000	# lw          $a0, 0x0($s0)
	.word	0xAFA3006C	# sw          $v1, 0x6C($sp)
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	.word	0x8FA3006C	# lw          $v1, 0x6C($sp)
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x918CC491	# lbu         $t4, -0x3B6F($t4)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x0183082B	# sltu        $at, $t4, $v1
	.word	0x1020FFF6	# beqz        $at, . + 4 + (-0xA << 2)
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x100000BF	# b           . + 4 + (0xBF << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	jal	cdp_get_shuffle_flag
	.word	0x00000000	# nop
	.word	0x14400005	# bnez        $v0, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_program_flag
	.word	0x00000000	# nop
	.word	0x1040007B	# beqz        $v0, . + 4 + (0x7B << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42C464	# lw          $v0, -0x3B9C($v0)
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x14500014	# bne         $v0, $s0, . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BC46C	# lw          $t3, -0x3B94($t3)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15610005	# bne         $t3, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x100000A9	# b           . + 4 + (0xA9 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADC47C	# lw          $t5, -0x3B84($t5)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x000D7080	# sll         $t6, $t5, 2
	.word	0x008E2021	# addu        $a0, $a0, $t6
	.word	0x8C84DFF0	# lw          $a0, -0x2010($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x1000009F	# b           . + 4 + (0x9F << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	jal	cdp_get_digit_entry_state
	.word	0x00000000	# nop
	.word	0x1440003B	# bnez        $v0, . + 4 + (0x3B << 2)
	.word	0x00000000	# nop
	jal	cdp_get_program_count
	.word	0x00000000	# nop
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18C47C	# lw          $t8, -0x3B84($t8)
	.word	0x00000000	# nop
	.word	0x13020034	# beq         $t8, $v0, . + 4 + (0x34 << 2)
	.word	0x00000000	# nop
	.word	0x27030001	# addiu       $v1, $t8, 0x1
	jal	cdp_get_program_count
	.word	0xAFA3006C	# sw          $v1, 0x6C($sp)
	.word	0x8FA3006C	# lw          $v1, 0x6C($sp)
	.word	0x00000000	# nop
	.word	0x0043082A	# slt         $at, $v0, $v1
	.word	0x1420001D	# bnez        $at, . + 4 + (0x1D << 2)
	.word	0x8FAD004C	# lw          $t5, 0x4C($sp)
	.word	0x3C198012	# lui         $t9, 0x8012
	.word	0x2739DFF0	# addiu       $t9, $t9, -0x2010
	.word	0x00037880	# sll         $t7, $v1, 2
	.word	0x01F98021	# addu        $s0, $t7, $t9
	.word	0xAFA0004C	# sw          $zero, 0x4C($sp)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08C47C	# lw          $t0, -0x3B84($t0)
	.word	0x3C0A8012	# lui         $t2, 0x8012
	.word	0x00084880	# sll         $t1, $t0, 2
	.word	0x01495021	# addu        $t2, $t2, $t1
	.word	0x8D4ADFF0	# lw          $t2, -0x2010($t2)
	.word	0x8E0C0000	# lw          $t4, 0x0($s0)
	.word	0x00000000	# nop
	.word	0x154C0005	# bne         $t2, $t4, . + 4 + (0x5 << 2)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0xAFAB004C	# sw          $t3, 0x4C($sp)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0xAFA3006C	# sw          $v1, 0x6C($sp)
	jal	cdp_get_program_count
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x8FA3006C	# lw          $v1, 0x6C($sp)
	.word	0x00000000	# nop
	.word	0x0043082A	# slt         $at, $v0, $v1
	.word	0x1020FFEB	# beqz        $at, . + 4 + (-0x15 << 2)
	.word	0x00000000	# nop
	.word	0x8FAD004C	# lw          $t5, 0x4C($sp)
	.word	0x00000000	# nop
	.word	0x15A0000D	# bnez        $t5, . + 4 + (0xD << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCEC47C	# lw          $t6, -0x3B84($t6)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x000EC080	# sll         $t8, $t6, 2
	.word	0x00982021	# addu        $a0, $a0, $t8
	.word	0x8C84DFF0	# lw          $a0, -0x2010($a0)
	.word	0x00000000	# nop
	.word	0x28810015	# slti        $at, $a0, 0x15
	.word	0x10200003	# beqz        $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	jal	cdp_get_shuffle_flag
	.word	0x00000000	# nop
	.word	0x10400009	# beqz        $v0, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFC47C	# lw          $t7, -0x3B84($t7)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x000FC880	# sll         $t9, $t7, 2
	.word	0x00992021	# addu        $a0, $a0, $t9
	.word	0x8C84DFF0	# lw          $a0, -0x2010($a0)
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08C47C	# lw          $t0, -0x3B84($t0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x25090001	# addiu       $t1, $t0, 0x1
	.word	0x8D4AC46C	# lw          $t2, -0x3B94($t2)
	.word	0xAC29C47C	# sw          $t1, -0x3B84($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15410005	# bne         $t2, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000047	# b           . + 4 + (0x47 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CC47C	# lw          $t4, -0x3B84($t4)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x000C5880	# sll         $t3, $t4, 2
	.word	0x008B2021	# addu        $a0, $a0, $t3
	.word	0x8C84DFF0	# lw          $a0, -0x2010($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x1000003D	# b           . + 4 + (0x3D << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42C464	# lw          $v0, -0x3B9C($v0)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x1441000A	# bne         $v0, $at, . + 4 + (0xA << 2)
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADC47C	# lw          $t5, -0x3B84($t5)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x25AE0001	# addiu       $t6, $t5, 0x1
	jal	cdp_start_fast_forward
	.word	0xAC2EC47C	# sw          $t6, -0x3B84($at)
	.word	0x10000030	# b           . + 4 + (0x30 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x1450001D	# bne         $v0, $s0, . + 4 + (0x1D << 2)
	.word	0x00000000	# nop
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18C47C	# lw          $t8, -0x3B84($t8)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x17010010	# bne         $t8, $at, . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFC46C	# lw          $t7, -0x3B94($t7)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15E10007	# bne         $t7, $at, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x1000001C	# b           . + 4 + (0x1C << 2)
	.word	0xAC395F88	# sw          $t9, 0x5F88($at)
	jal	cdp_play_track
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x10000019	# b           . + 4 + (0x19 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08C47C	# lw          $t0, -0x3B84($t0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x2509FFFF	# addiu       $t1, $t0, -0x1
	jal	cdp_start_rewind
	.word	0xAC29C47C	# sw          $t1, -0x3B84($at)
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4AC47C	# lw          $t2, -0x3B84($t2)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x000A6080	# sll         $t4, $t2, 2
	.word	0x008C2021	# addu        $a0, $a0, $t4
	.word	0x8C84DFF0	# lw          $a0, -0x2010($a0)
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BC47C	# lw          $t3, -0x3B84($t3)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x256D0001	# addiu       $t5, $t3, 0x1
	.word	0xAC2DC47C	# sw          $t5, -0x3B84($at)
	jal	cdc_play_bcd_track
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x00000000	# nop
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2E5F8C	# sw          $t6, 0x5F8C($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84C4AC	# lw          $a0, -0x3B54($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x144100BF	# bne         $v0, $at, . + 4 + (0xBF << 2)
	.word	0x00000000	# nop
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	jal	cd_get_error
	.word	0x27A5003C	# addiu       $a1, $sp, 0x3C
	.word	0x93A30040	# lbu         $v1, 0x40($sp)
	.word	0x24180001	# addiu       $t8, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x306F0010	# andi        $t7, $v1, 0x10
	.word	0x11E0002C	# beqz        $t7, . + 4 + (0x2C << 2)
	.word	0xAC38C4D0	# sw          $t8, -0x3B30($at)
	jal	cdp_set_no_disc_state
	.word	0x00000000	# nop
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC205F80	# sw          $zero, 0x5F80($at)
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x3C198006	# lui         $t9, 0x8006
	.word	0x8F395F70	# lw          $t9, 0x5F70($t9)
	.word	0xAC255F7C	# sw          $a1, 0x5F7C($at)
	.word	0x24010016	# addiu       $at, $zero, 0x16
	.word	0x17210004	# bne         $t9, $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x24080038	# addiu       $t0, $zero, 0x38
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC285F70	# sw          $t0, 0x5F70($at)
	.word	0x3C098006	# lui         $t1, 0x8006
	.word	0x8D295F70	# lw          $t1, 0x5F70($t1)
	.word	0x2401000F	# addiu       $at, $zero, 0xF
	.word	0x15210004	# bne         $t1, $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x240A0037	# addiu       $t2, $zero, 0x37
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2A5F70	# sw          $t2, 0x5F70($at)
	.word	0x3C0C8006	# lui         $t4, 0x8006
	.word	0x8D8C5F70	# lw          $t4, 0x5F70($t4)
	.word	0x2401000B	# addiu       $at, $zero, 0xB
	.word	0x15810004	# bne         $t4, $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x240B0032	# addiu       $t3, $zero, 0x32
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2B5F78	# sw          $t3, 0x5F78($at)
	.word	0x3C0D8006	# lui         $t5, 0x8006
	.word	0x8DAD5F70	# lw          $t5, 0x5F70($t5)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x15A10004	# bne         $t5, $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x240E0032	# addiu       $t6, $zero, 0x32
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2E5F78	# sw          $t6, 0x5F78($at)
	jal	cdp_reset_ui_for_no_disc
	.word	0x00000000	# nop
	.word	0x1000010D	# b           . + 4 + (0x10D << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x30780008	# andi        $t8, $v1, 0x8
	.word	0x17000004	# bnez        $t8, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x93A2003C	# lbu         $v0, 0x3C($sp)
	.word	0x10000021	# b           . + 4 + (0x21 << 2)
	.word	0x306D0004	# andi        $t5, $v1, 0x4
	.word	0x3C0F8006	# lui         $t7, 0x8006
	.word	0x8DEF5F70	# lw          $t7, 0x5F70($t7)
	.word	0x24010016	# addiu       $at, $zero, 0x16
	.word	0x15E10007	# bne         $t7, $at, . + 4 + (0x7 << 2)
	.word	0x93A2003C	# lbu         $v0, 0x3C($sp)
	.word	0x24190038	# addiu       $t9, $zero, 0x38
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC395F70	# sw          $t9, 0x5F70($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC205F80	# sw          $zero, 0x5F80($at)
	.word	0x93A2003C	# lbu         $v0, 0x3C($sp)
	.word	0x00000000	# nop
	.word	0x30480080	# andi        $t0, $v0, 0x80
	.word	0x11000004	# beqz        $t0, . + 4 + (0x4 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20C410	# sw          $zero, -0x3BF0($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20C418	# sw          $zero, -0x3BE8($at)
	.word	0x30490040	# andi        $t1, $v0, 0x40
	.word	0x11200005	# beqz        $t1, . + 4 + (0x5 << 2)
	.word	0x304C0010	# andi        $t4, $v0, 0x10
	.word	0x240A0001	# addiu       $t2, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2AC410	# sw          $t2, -0x3BF0($at)
	.word	0x304C0010	# andi        $t4, $v0, 0x10
	.word	0x11800005	# beqz        $t4, . + 4 + (0x5 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20C410	# sw          $zero, -0x3BF0($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0xAC2BC41C	# sw          $t3, -0x3BE4($at)
	.word	0x306D0004	# andi        $t5, $v1, 0x4
	.word	0x11A0003A	# beqz        $t5, . + 4 + (0x3A << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x304E0008	# andi        $t6, $v0, 0x8
	.word	0x11C00029	# beqz        $t6, . + 4 + (0x29 << 2)
	.word	0xAC205F80	# sw          $zero, 0x5F80($at)
	jal	cdp_set_no_disc_state
	.word	0x00000000	# nop
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x3C188006	# lui         $t8, 0x8006
	.word	0x8F185F70	# lw          $t8, 0x5F70($t8)
	.word	0xAC255F7C	# sw          $a1, 0x5F7C($at)
	.word	0x24010016	# addiu       $at, $zero, 0x16
	.word	0x17010005	# bne         $t8, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x240F0038	# addiu       $t7, $zero, 0x38
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000017	# b           . + 4 + (0x17 << 2)
	.word	0xAC2F5F70	# sw          $t7, 0x5F70($at)
	.word	0x3C198006	# lui         $t9, 0x8006
	.word	0x8F395F70	# lw          $t9, 0x5F70($t9)
	.word	0x2401000F	# addiu       $at, $zero, 0xF
	.word	0x17210005	# bne         $t9, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x24080037	# addiu       $t0, $zero, 0x37
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x1000000E	# b           . + 4 + (0xE << 2)
	.word	0xAC285F70	# sw          $t0, 0x5F70($at)
	.word	0x3C098006	# lui         $t1, 0x8006
	.word	0x8D295F78	# lw          $t1, 0x5F78($t1)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x1121000A	# beq         $t1, $at, . + 4 + (0xA << 2)
	.word	0x93A2003C	# lbu         $v0, 0x3C($sp)
	jal	cdp_reset_ui_for_no_disc
	.word	0x00000000	# nop
	.word	0x240A0032	# addiu       $t2, $zero, 0x32
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2A5F70	# sw          $t2, 0x5F70($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x240C0032	# addiu       $t4, $zero, 0x32
	.word	0xAC2C5F78	# sw          $t4, 0x5F78($at)
	.word	0x93A2003C	# lbu         $v0, 0x3C($sp)
	.word	0x93A30040	# lbu         $v1, 0x40($sp)
	.word	0x10000010	# b           . + 4 + (0x10 << 2)
	.word	0x30780001	# andi        $t8, $v1, 0x1
	.word	0x304B0040	# andi        $t3, $v0, 0x40
	.word	0x15600007	# bnez        $t3, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x304D0020	# andi        $t5, $v0, 0x20
	.word	0x15A00004	# bnez        $t5, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x304E0010	# andi        $t6, $v0, 0x10
	.word	0x11C00007	# beqz        $t6, . + 4 + (0x7 << 2)
	.word	0x30780001	# andi        $t8, $v1, 0x1
	jal	cdp_stop
	.word	0x00000000	# nop
	.word	0x93A2003C	# lbu         $v0, 0x3C($sp)
	.word	0x93A30040	# lbu         $v1, 0x40($sp)
	.word	0x00000000	# nop
	.word	0x30780001	# andi        $t8, $v1, 0x1
	.word	0x13000027	# beqz        $t8, . + 4 + (0x27 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x304F0080	# andi        $t7, $v0, 0x80
	.word	0x11E0001C	# beqz        $t7, . + 4 + (0x1C << 2)
	.word	0xAC205F80	# sw          $zero, 0x5F80($at)
	.word	0x3C198006	# lui         $t9, 0x8006
	.word	0x8F395F70	# lw          $t9, 0x5F70($t9)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x17210005	# bne         $t9, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x2404000A	# addiu       $a0, $zero, 0xA
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x1000001B	# b           . + 4 + (0x1B << 2)
	.word	0xAC245F74	# sw          $a0, 0x5F74($at)
	.word	0x3C088006	# lui         $t0, 0x8006
	.word	0x8D085F70	# lw          $t0, 0x5F70($t0)
	.word	0x2401000B	# addiu       $at, $zero, 0xB
	.word	0x15010005	# bne         $t0, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x2404000B	# addiu       $a0, $zero, 0xB
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000012	# b           . + 4 + (0x12 << 2)
	.word	0xAC245F74	# sw          $a0, 0x5F74($at)
	.word	0x3C098006	# lui         $t1, 0x8006
	.word	0x8D295F70	# lw          $t1, 0x5F70($t1)
	.word	0x2401003A	# addiu       $at, $zero, 0x3A
	.word	0x1121000D	# beq         $t1, $at, . + 4 + (0xD << 2)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x1521000B	# bne         $t1, $at, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x3C0A8006	# lui         $t2, 0x8006
	.word	0x8D4A5F70	# lw          $t2, 0x5F70($t2)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x15410004	# bne         $t2, $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x24040014	# addiu       $a0, $zero, 0x14
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC245F74	# sw          $a0, 0x5F74($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84C4B0	# lw          $a0, -0x3B50($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410002	# bne         $v0, $at, . + 4 + (0x2 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC205F80	# sw          $zero, 0x5F80($at)
	.word	0x3C0C8006	# lui         $t4, 0x8006
	.word	0x8D8C5F80	# lw          $t4, 0x5F80($t4)
	.word	0x00000000	# nop
	.word	0x1580002F	# bnez        $t4, . + 4 + (0x2F << 2)
	.word	0x00000000	# nop
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x8CA55F7C	# lw          $a1, 0x5F7C($a1)
	.word	0x00000000	# nop
	.word	0x10A0002A	# beqz        $a1, . + 4 + (0x2A << 2)
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x9084C700	# lbu         $a0, -0x3900($a0)
	jal	cdp_start_command
	.word	0xAC2B5F80	# sw          $t3, 0x5F80($at)
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x8CA55F7C	# lw          $a1, 0x5F7C($a1)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x18A0001C	# blez        $a1, . + 4 + (0x1C << 2)
	.word	0x00000000	# nop
	.word	0x30A30003	# andi        $v1, $a1, 0x3
	.word	0x1060000B	# beqz        $v1, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x25ADC700	# addiu       $t5, $t5, -0x3900
	.word	0x008D1021	# addu        $v0, $a0, $t5
	.word	0x904E0001	# lbu         $t6, 0x1($v0)
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x1464FFFC	# bne         $v1, $a0, . + 4 + (-0x4 << 2)
	.word	0xA04EFFFF	# sb          $t6, -0x1($v0)
	.word	0x1085000F	# beq         $a0, $a1, . + 4 + (0xF << 2)
	.word	0x00000000	# nop
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x2718C700	# addiu       $t8, $t8, -0x3900
	.word	0x00981021	# addu        $v0, $a0, $t8
	.word	0x00B81821	# addu        $v1, $a1, $t8
	.word	0x904F0001	# lbu         $t7, 0x1($v0)
	.word	0x90590002	# lbu         $t9, 0x2($v0)
	.word	0x90480003	# lbu         $t0, 0x3($v0)
	.word	0x90490004	# lbu         $t1, 0x4($v0)
	.word	0xA04F0000	# sb          $t7, 0x0($v0)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0xA059FFFD	# sb          $t9, -0x3($v0)
	.word	0xA048FFFE	# sb          $t0, -0x2($v0)
	.word	0x1443FFF7	# bne         $v0, $v1, . + 4 + (-0x9 << 2)
	.word	0xA049FFFF	# sb          $t1, -0x1($v0)
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC255F7C	# sw          $a1, 0x5F7C($at)
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C845F74	# lw          $a0, 0x5F74($a0)
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x8CA55F7C	# lw          $a1, 0x5F7C($a1)
	.word	0x10800018	# beqz        $a0, . + 4 + (0x18 << 2)
	.word	0x00000000	# nop
	.word	0x3C0A8006	# lui         $t2, 0x8006
	.word	0x8D4A5F80	# lw          $t2, 0x5F80($t2)
	.word	0x00000000	# nop
	.word	0x11400008	# beqz        $t2, . + 4 + (0x8 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x00250821	# addu        $at, $at, $a1
	.word	0x308C00FF	# andi        $t4, $a0, 0xFF
	.word	0xA02CC700	# sb          $t4, -0x3900($at)
	.word	0x24A50001	# addiu       $a1, $a1, 0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xAC255F7C	# sw          $a1, 0x5F7C($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC255F7C	# sw          $a1, 0x5F7C($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0xAC2B5F80	# sw          $t3, 0x5F80($at)
	.word	0x3C018006	# lui         $at, 0x8006
	jal	cdp_start_command
	.word	0xAC245F74	# sw          $a0, 0x5F74($at)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC245F74	# sw          $a0, 0x5F74($at)
	jal	cdp_update_transport_highlight
	.word	0x00000000	# nop
	jal	cdp_update_ui
	.word	0x00000000	# nop
	.word	0x3C0D8006	# lui         $t5, 0x8006
	.word	0x8DAD5F78	# lw          $t5, 0x5F78($t5)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x11A10003	# beq         $t5, $at, . + 4 + (0x3 << 2)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15A10008	# bne         $t5, $at, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCEC414	# lw          $t6, -0x3BEC($t6)
	.word	0x00000000	# nop
	.word	0x11C00003	# beqz        $t6, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	jal	cdp_stop
	.word	0x00000000	# nop
	jal	cdp_get_time_mode
	.word	0x00000000	# nop
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0x1441000C	# bne         $v0, $at, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x3C188006	# lui         $t8, 0x8006
	.word	0x8F185F78	# lw          $t8, 0x5F78($t8)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x13010003	# beq         $t8, $at, . + 4 + (0x3 << 2)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x1701000D	# bne         $t8, $at, . + 4 + (0xD << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	jal	cdp_update_time_display
	.word	0x00000000	# nop
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C0F8006	# lui         $t7, 0x8006
	.word	0x8DEF5F78	# lw          $t7, 0x5F78($t7)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x11E10004	# beq         $t7, $at, . + 4 + (0x4 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	jal	cdp_update_time_display
	.word	0x00000000	# nop
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0070	# addiu       $sp, $sp, 0x70
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	cdp_poll_events
	.set	reorder
	.rdata
	.align	2
	.word	L8003645C
	.word	L80036488
	.word	L8003646C
	.word	L800364F8
	.word	L800364F8
	.word	L800364F8
	.word	L800364F8
	.word	L800364F8
	.word	L80036498
	.word	L800364A8
	.word	L8003640C
	.word	L800364F8
	.word	L800364E8
	.word	L800364B8
	.word	L800364F8
	.word	L800364F8
	.word	L800364F8
	.word	L800363D0
	.word	L800363D0
	.word	L800363B4
	.word	L800364F8
	.word	L800364E8
	.word	L800364F8
	.word	L800363FC
	.word	L800364F8
	.word	L800364E8
	.word	L800364F8
	.word	L800364F8
	.word	L800364F8
	.word	L800364F8
	.word	L800364C8
	.word	L800364E8
	.word	L8003640C
	.word	L800364D8
	.text
