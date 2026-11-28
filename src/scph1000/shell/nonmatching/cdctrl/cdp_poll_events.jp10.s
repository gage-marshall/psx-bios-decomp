/*
 * cdp_poll_events: NON_MATCHING in src/scph1000/shell/cdctrl.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdp_poll_events 2
cdp_poll_events:
	.frame	$sp, 0, $31
	.word	0x27BDFF98	# addiu       $sp, $sp, -0x68
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x8C84CC9C	# lw          $a0, -0x3364($a0)
	jal	B_TestEvent
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410086	# bne         $v0, $at, . + 4 + (0x86 << 2)
	.word	0x00000000	# nop
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x8C637214	# lw          $v1, 0x7214($v1)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0xAC207224	# sw          $zero, 0x7224($at)
	.word	0x244EFFFE	# addiu       $t6, $v0, -0x2
	.word	0x2DC10017	# sltiu       $at, $t6, 0x17
	.word	0x1020004F	# beqz        $at, . + 4 + (0x4F << 2)
	.word	0x00000000	# nop
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x002E0821	# addu        $at, $at, $t6
	.word	0x8C2E9608	# lw          $t6, -0x69F8($at)
	.word	0x00000000	# nop
	.word	0x01C00008	# jr          $t6
	.word	0x00000000	# nop
L80037C8C:
	.word	0x240F0032	# addiu       $t7, $zero, 0x32
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2F721C	# sw          $t7, 0x721C($at)
	.word	0x24030032	# addiu       $v1, $zero, 0x32
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000041	# b           . + 4 + (0x41 << 2)
	.word	0xAC237214	# sw          $v1, 0x7214($at)
L80037CA8:
	.word	0x24180034	# addiu       $t8, $zero, 0x34
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC38721C	# sw          $t8, 0x721C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC50	# sw          $zero, -0x33B0($at)
	.word	0x24030034	# addiu       $v1, $zero, 0x34
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000038	# b           . + 4 + (0x38 << 2)
	.word	0xAC237214	# sw          $v1, 0x7214($at)
L80037CCC:
	.word	0x24030036	# addiu       $v1, $zero, 0x36
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000034	# b           . + 4 + (0x34 << 2)
	.word	0xAC237214	# sw          $v1, 0x7214($at)
L80037CDC:
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC58	# sw          $zero, -0x33A8($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC5C	# lw          $v0, -0x33A4($v0)
	.word	0xAC20CC50	# sw          $zero, -0x33B0($at)
	.word	0x24030035	# addiu       $v1, $zero, 0x35
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC237214	# sw          $v1, 0x7214($at)
	.word	0x2459FFCE	# addiu       $t9, $v0, -0x32
	.word	0x2F21000A	# sltiu       $at, $t9, 0xA
	.word	0x10200027	# beqz        $at, . + 4 + (0x27 << 2)
	.word	0x00000000	# nop
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x00390821	# addu        $at, $at, $t9
	.word	0x8C3995E0	# lw          $t9, -0x6A20($at)
	.word	0x00000000	# nop
	.word	0x03200008	# jr          $t9
	.word	0x00000000	# nop
L80037D2C:
	.word	0x2404000B	# addiu       $a0, $zero, 0xB
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x1000001C	# b           . + 4 + (0x1C << 2)
	.word	0xAC247218	# sw          $a0, 0x7218($at)
L80037D3C:
	.word	0x24080034	# addiu       $t0, $zero, 0x34
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC28721C	# sw          $t0, 0x721C($at)
	.word	0x24030034	# addiu       $v1, $zero, 0x34
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000015	# b           . + 4 + (0x15 << 2)
	.word	0xAC237214	# sw          $v1, 0x7214($at)
L80037D58:
	.word	0x24040014	# addiu       $a0, $zero, 0x14
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0xAC247218	# sw          $a0, 0x7218($at)
L80037D68:
	.word	0x24040012	# addiu       $a0, $zero, 0x12
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0xAC247218	# sw          $a0, 0x7218($at)
L80037D78:
	.word	0x24040013	# addiu       $a0, $zero, 0x13
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xAC247218	# sw          $a0, 0x7218($at)
L80037D88:
	.word	0x24030037	# addiu       $v1, $zero, 0x37
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0xAC237214	# sw          $v1, 0x7214($at)
L80037D98:
	.word	0x24030038	# addiu       $v1, $zero, 0x38
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000001	# b           . + 4 + (0x1 << 2)
	.word	0xAC237214	# sw          $v1, 0x7214($at)
L80037DA8:
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x8CA57220	# lw          $a1, 0x7220($a1)
	.word	0x00000000	# nop
	.word	0x10A0002A	# beqz        $a1, . + 4 + (0x2A << 2)
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x9084CF00	# lbu         $a0, -0x3100($a0)
	jal	cdp_start_command
	.word	0xAC297224	# sw          $t1, 0x7224($at)
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x8CA57220	# lw          $a1, 0x7220($a1)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x18A0001C	# blez        $a1, . + 4 + (0x1C << 2)
	.word	0x00000000	# nop
	.word	0x30A30003	# andi        $v1, $a1, 0x3
	.word	0x1060000B	# beqz        $v1, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x254ACF00	# addiu       $t2, $t2, -0x3100
	.word	0x008A1021	# addu        $v0, $a0, $t2
	.word	0x904B0001	# lbu         $t3, 0x1($v0)
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x1464FFFC	# bne         $v1, $a0, . + 4 + (-0x4 << 2)
	.word	0xA04BFFFF	# sb          $t3, -0x1($v0)
	.word	0x1085000F	# beq         $a0, $a1, . + 4 + (0xF << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x258CCF00	# addiu       $t4, $t4, -0x3100
	.word	0x008C1021	# addu        $v0, $a0, $t4
	.word	0x00AC1821	# addu        $v1, $a1, $t4
	.word	0x904D0001	# lbu         $t5, 0x1($v0)
	.word	0x904E0002	# lbu         $t6, 0x2($v0)
	.word	0x904F0003	# lbu         $t7, 0x3($v0)
	.word	0x90580004	# lbu         $t8, 0x4($v0)
	.word	0xA04D0000	# sb          $t5, 0x0($v0)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0xA04EFFFD	# sb          $t6, -0x3($v0)
	.word	0xA04FFFFE	# sb          $t7, -0x2($v0)
	.word	0x1443FFF7	# bne         $v0, $v1, . + 4 + (-0x9 << 2)
	.word	0xA058FFFF	# sb          $t8, -0x1($v0)
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC257220	# sw          $a1, 0x7220($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84CCA0	# lw          $a0, -0x3360($a0)
	jal	B_TestEvent
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x144100A6	# bne         $v0, $at, . + 4 + (0xA6 << 2)
	.word	0x00000000	# nop
	jal	SYS_ExitCriticalSection
	.word	0x00000000	# nop
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39CC88	# lw          $t9, -0x3378($t9)
	.word	0x00000000	# nop
	.word	0x13200002	# beqz        $t9, . + 4 + (0x2 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC88	# sw          $zero, -0x3378($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	jal	cdc_get_position
	.word	0x2484CCB0	# addiu       $a0, $a0, -0x3350
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084CCB1	# lbu         $a0, -0x334F($a0)
	jal	cdp_bcd_to_int
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x9084CCB2	# lbu         $a0, -0x334E($a0)
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_bcd_to_int
	.word	0xAC23CC60	# sw          $v1, -0x33A0($at)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x9108CCB4	# lbu         $t0, -0x334C($t0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x31090080	# andi        $t1, $t0, 0x80
	.word	0x1120000E	# beqz        $t1, . + 4 + (0xE << 2)
	.word	0xAC22CC64	# sw          $v0, -0x339C($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084CCB3	# lbu         $a0, -0x334D($a0)
	jal	cdp_bcd_to_int
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084CCB4	# lbu         $a0, -0x334C($a0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22CC74	# sw          $v0, -0x338C($at)
	jal	cdp_bcd_to_int
	.word	0x3084007F	# andi        $a0, $a0, 0x7F
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0xAC22CC78	# sw          $v0, -0x3388($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084CCB3	# lbu         $a0, -0x334D($a0)
	jal	cdp_bcd_to_int
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x9084CCB4	# lbu         $a0, -0x334C($a0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22CC68	# sw          $v0, -0x3398($at)
	jal	cdp_bcd_to_int
	.word	0x3084007F	# andi        $a0, $a0, 0x7F
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22CC6C	# sw          $v0, -0x3394($at)
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63CC60	# lw          $v1, -0x33A0($v1)
	.word	0x00000000	# nop
	.word	0x1460000D	# bnez        $v1, . + 4 + (0xD << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC64	# sw          $zero, -0x339C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC68	# sw          $zero, -0x3398($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x240A0001	# addiu       $t2, $zero, 0x1
	.word	0xAC2ACC6C	# sw          $t2, -0x3394($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC74	# sw          $zero, -0x338C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0xAC2BCC78	# sw          $t3, -0x3388($at)
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C84723C	# lw          $a0, 0x723C($a0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10640032	# beq         $v1, $a0, . + 4 + (0x32 << 2)
	.word	0xAC23CC60	# sw          $v1, -0x33A0($at)
	jal	cdp_get_program_flag
	.word	0x00000000	# nop
	.word	0x10400007	# beqz        $v0, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84CC70	# lw          $a0, -0x3390($a0)
	jal	cdp_show_program_step
	.word	0x00000000	# nop
	.word	0x10000028	# b           . + 4 + (0x28 << 2)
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
	.word	0x8C63CC60	# lw          $v1, -0x33A0($v1)
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_get_digit_entry_state
	.word	0xAC23CC70	# sw          $v1, -0x3390($at)
	.word	0x14400018	# bnez        $v0, . + 4 + (0x18 << 2)
	.word	0x00000000	# nop
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C84723C	# lw          $a0, 0x723C($a0)
	.word	0x8C63CC60	# lw          $v1, -0x33A0($v1)
	.word	0x00000000	# nop
	.word	0x0083082A	# slt         $at, $a0, $v1
	.word	0x10200006	# beqz        $at, . + 4 + (0x6 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC24723C	# sw          $a0, 0x723C($at)
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x0064082A	# slt         $at, $v1, $a0
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000006	# b           . + 4 + (0x6 << 2)
	.word	0xAC23CC60	# sw          $v1, -0x33A0($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC23CC60	# sw          $v1, -0x33A0($at)
	.word	0x00602021	# addu        $a0, $v1, $zero
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	jal	cdp_get_time_mode
	.word	0x00000000	# nop
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0x1441000C	# bne         $v0, $at, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CCC7C	# lw          $t4, -0x3384($t4)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x0181001A	# div         $zero, $t4, $at
	.word	0x00006810	# mfhi        $t5
	.word	0x11A00005	# beqz        $t5, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84CC80	# lw          $a0, -0x3380($a0)
	jal	cdp_set_time_mode
	.word	0x00000000	# nop
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCECC6C	# lw          $t6, -0x3394($t6)
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63CC60	# lw          $v1, -0x33A0($v1)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x3C0F8006	# lui         $t7, 0x8006
	.word	0x8DEF7234	# lw          $t7, 0x7234($t7)
	.word	0xAC2E7238	# sw          $t6, 0x7238($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x11E0000F	# beqz        $t7, . + 4 + (0xF << 2)
	.word	0xAC24723C	# sw          $a0, 0x723C($at)
	.word	0x3C188006	# lui         $t8, 0x8006
	.word	0x8F18721C	# lw          $t8, 0x721C($t8)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x1701000A	# bne         $t8, $at, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39CC78	# lw          $t9, -0x3388($t9)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x17210005	# bne         $t9, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_play_track
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC207234	# sw          $zero, 0x7234($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84CCA4	# lw          $a0, -0x335C($a0)
	jal	B_TestEvent
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410200	# bne         $v0, $at, . + 4 + (0x200 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_repeat_mode
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410019	# bne         $v0, $at, . + 4 + (0x19 << 2)
	.word	0x00000000	# nop
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08CC5C	# lw          $t0, -0x33A4($t0)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x1501000A	# bne         $t0, $at, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC74	# sw          $zero, -0x338C($at)
	.word	0x3C018008	# lui         $at, 0x8008
	jal	cdp_update_time_display
	.word	0xAC20CC78	# sw          $zero, -0x3388($at)
	.word	0x100001EB	# b           . + 4 + (0x1EB << 2)
	.word	0x240F0001	# addiu       $t7, $zero, 0x1
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29CC70	# lw          $t1, -0x3390($t1)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x00095080	# sll         $t2, $t1, 2
	.word	0x008A2021	# addu        $a0, $a0, $t2
	.word	0x8C84B188	# lw          $a0, -0x4E78($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x100001E1	# b           . + 4 + (0x1E1 << 2)
	.word	0x240F0001	# addiu       $t7, $zero, 0x1
	jal	cdp_get_program_flag
	.word	0xAFB00024	# sw          $s0, 0x24($sp)
	.word	0x1040007D	# beqz        $v0, . + 4 + (0x7D << 2)
	.word	0x00000000	# nop
	jal	cdp_get_program_count
	.word	0x00000000	# nop
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BCC70	# lw          $t3, -0x3390($t3)
	.word	0x00000000	# nop
	.word	0x0162082A	# slt         $at, $t3, $v0
	.word	0x14200075	# bnez        $at, . + 4 + (0x75 << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC54	# lw          $v0, -0x33AC($v0)
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x14500014	# bne         $v0, $s0, . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8006	# lui         $t4, 0x8006
	.word	0x8D8C721C	# lw          $t4, 0x721C($t4)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15810005	# bne         $t4, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000045	# b           . + 4 + (0x45 << 2)
	.word	0x00000000	# nop
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADCC70	# lw          $t5, -0x3390($t5)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x000D7080	# sll         $t6, $t5, 2
	.word	0x008E2021	# addu        $a0, $a0, $t6
	.word	0x8C84B188	# lw          $a0, -0x4E78($a0)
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
	.word	0x24080001	# addiu       $t0, $zero, 0x1
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	jal	cdp_get_program_count
	.word	0xAFA30064	# sw          $v1, 0x64($sp)
	.word	0x8FA30064	# lw          $v1, 0x64($sp)
	.word	0x18400012	# blez        $v0, . + 4 + (0x12 << 2)
	.word	0x00403021	# addu        $a2, $v0, $zero
	.word	0x3C188012	# lui         $t8, 0x8012
	.word	0x2718B188	# addiu       $t8, $t8, -0x4E78
	.word	0x00037880	# sll         $t7, $v1, 2
	.word	0x0006C880	# sll         $t9, $a2, 2
	.word	0x03381021	# addu        $v0, $t9, $t8
	.word	0x01F88021	# addu        $s0, $t7, $t8
	.word	0x8E040000	# lw          $a0, 0x0($s0)
	.word	0xAFA6004C	# sw          $a2, 0x4C($sp)
	.word	0xAFA20028	# sw          $v0, 0x28($sp)
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	.word	0x8FA20028	# lw          $v0, 0x28($sp)
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x8FA6004C	# lw          $a2, 0x4C($sp)
	.word	0x0050082B	# sltu        $at, $v0, $s0
	.word	0x1020FFF6	# beqz        $at, . + 4 + (-0xA << 2)
	.word	0x00000000	# nop
	.word	0x24080001	# addiu       $t0, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C098006	# lui         $t1, 0x8006
	.word	0x8D29721C	# lw          $t1, 0x721C($t1)
	.word	0xAC28CC70	# sw          $t0, -0x3390($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15210005	# bne         $t1, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000010	# b           . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x8C84B18C	# lw          $a0, -0x4E74($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	jal	cdp_get_program_count
	.word	0x00000000	# nop
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4ACC70	# lw          $t2, -0x3390($t2)
	.word	0x00000000	# nop
	.word	0x15420003	# bne         $t2, $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	jal	cdp_stop
	.word	0x00000000	# nop
	jal	cdp_get_digit_entry_state
	.word	0x00000000	# nop
	.word	0x1440017D	# bnez        $v0, . + 4 + (0x17D << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC54	# lw          $v0, -0x33AC($v0)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410178	# bne         $v0, $at, . + 4 + (0x178 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	jal	cdp_get_program_count
	.word	0xAFA30064	# sw          $v1, 0x64($sp)
	.word	0x8FA30064	# lw          $v1, 0x64($sp)
	.word	0x18400171	# blez        $v0, . + 4 + (0x171 << 2)
	.word	0x00403021	# addu        $a2, $v0, $zero
	.word	0x3C0C8012	# lui         $t4, 0x8012
	.word	0x258CB188	# addiu       $t4, $t4, -0x4E78
	.word	0x00035880	# sll         $t3, $v1, 2
	.word	0x00066880	# sll         $t5, $a2, 2
	.word	0x01AC1021	# addu        $v0, $t5, $t4
	.word	0x016C8021	# addu        $s0, $t3, $t4
	.word	0x8E040000	# lw          $a0, 0x0($s0)
	.word	0xAFA6004C	# sw          $a2, 0x4C($sp)
	.word	0xAFA20028	# sw          $v0, 0x28($sp)
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	.word	0x8FA20028	# lw          $v0, 0x28($sp)
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x8FA6004C	# lw          $a2, 0x4C($sp)
	.word	0x0050082B	# sltu        $at, $v0, $s0
	.word	0x1020FFF6	# beqz        $at, . + 4 + (-0xA << 2)
	.word	0x00000000	# nop
	.word	0x1000015F	# b           . + 4 + (0x15F << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x91EFCC85	# lbu         $t7, -0x337B($t7)
	.word	0x8DCECC70	# lw          $t6, -0x3390($t6)
	.word	0x00000000	# nop
	.word	0x01CF082B	# sltu        $at, $t6, $t7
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
	.word	0x8C42CC54	# lw          $v0, -0x33AC($v0)
	.word	0x00000000	# nop
	.word	0x1050001A	# beq         $v0, $s0, . + 4 + (0x1A << 2)
	.word	0x00000000	# nop
	.word	0x3C108006	# lui         $s0, 0x8006
	.word	0x8E10721C	# lw          $s0, 0x721C($s0)
	jal	cdp_shuffle_tracks
	.word	0x00000000	# nop
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x9339CC84	# lbu         $t9, -0x337C($t9)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC39CC70	# sw          $t9, -0x3390($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x16010005	# bne         $s0, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000056	# b           . + 4 + (0x56 << 2)
	.word	0x00000000	# nop
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CC70	# lw          $t8, -0x3390($t8)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x00184080	# sll         $t0, $t8, 2
	.word	0x00882021	# addu        $a0, $a0, $t0
	.word	0x8C84B188	# lw          $a0, -0x4E78($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x1000004C	# b           . + 4 + (0x4C << 2)
	.word	0x00000000	# nop
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29CC70	# lw          $t1, -0x3390($t1)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x00095080	# sll         $t2, $t1, 2
	.word	0x008A2021	# addu        $a0, $a0, $t2
	.word	0x8C84B188	# lw          $a0, -0x4E78($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x10000042	# b           . + 4 + (0x42 << 2)
	.word	0x00000000	# nop
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x916BCC84	# lbu         $t3, -0x337C($t3)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C0D8006	# lui         $t5, 0x8006
	.word	0x8DAD721C	# lw          $t5, 0x721C($t5)
	.word	0xAC2BCC70	# sw          $t3, -0x3390($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15A10005	# bne         $t5, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000035	# b           . + 4 + (0x35 << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CCC70	# lw          $t4, -0x3390($t4)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x000C7080	# sll         $t6, $t4, 2
	.word	0x008E2021	# addu        $a0, $a0, $t6
	.word	0x8C84B188	# lw          $a0, -0x4E78($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	jal	cdp_get_digit_entry_state
	.word	0x00000000	# nop
	.word	0x14400029	# bnez        $v0, . + 4 + (0x29 << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x91EFCC85	# lbu         $t7, -0x337B($t7)
	.word	0x9042CC84	# lbu         $v0, -0x337C($v0)
	.word	0x00000000	# nop
	.word	0x01E2082B	# sltu        $at, $t7, $v0
	.word	0x14200021	# bnez        $at, . + 4 + (0x21 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x3C188012	# lui         $t8, 0x8012
	.word	0x2718B188	# addiu       $t8, $t8, -0x4E78
	.word	0x0003C880	# sll         $t9, $v1, 2
	.word	0x03388021	# addu        $s0, $t9, $t8
	.word	0x8E040000	# lw          $a0, 0x0($s0)
	.word	0xAFA30064	# sw          $v1, 0x64($sp)
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	.word	0x8FA30064	# lw          $v1, 0x64($sp)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x9108CC85	# lbu         $t0, -0x337B($t0)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x0103082B	# sltu        $at, $t0, $v1
	.word	0x1020FFF6	# beqz        $at, . + 4 + (-0xA << 2)
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x10000010	# b           . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	jal	cdp_get_shuffle_flag
	.word	0x00000000	# nop
	.word	0x1040000A	# beqz        $v0, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC54	# lw          $v0, -0x33AC($v0)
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
	.word	0x8C42CC54	# lw          $v0, -0x33AC($v0)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x144100D8	# bne         $v0, $at, . + 4 + (0xD8 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x9129CC85	# lbu         $t1, -0x337B($t1)
	.word	0x9042CC84	# lbu         $v0, -0x337C($v0)
	.word	0x00000000	# nop
	.word	0x0122082B	# sltu        $at, $t1, $v0
	.word	0x142000CF	# bnez        $at, . + 4 + (0xCF << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x3C0B8012	# lui         $t3, 0x8012
	.word	0x256BB188	# addiu       $t3, $t3, -0x4E78
	.word	0x00035080	# sll         $t2, $v1, 2
	.word	0x014B8021	# addu        $s0, $t2, $t3
	.word	0x8E040000	# lw          $a0, 0x0($s0)
	.word	0xAFA30064	# sw          $v1, 0x64($sp)
	jal	cdp_set_track_button_scale
	.word	0x24050028	# addiu       $a1, $zero, 0x28
	.word	0x8FA30064	# lw          $v1, 0x64($sp)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x91ADCC85	# lbu         $t5, -0x337B($t5)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x01A3082B	# sltu        $at, $t5, $v1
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
	.word	0x8C42CC54	# lw          $v0, -0x33AC($v0)
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x14500014	# bne         $v0, $s0, . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CCC5C	# lw          $t4, -0x33A4($t4)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15810005	# bne         $t4, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x100000A9	# b           . + 4 + (0xA9 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCECC70	# lw          $t6, -0x3390($t6)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x008F2021	# addu        $a0, $a0, $t7
	.word	0x8C84B188	# lw          $a0, -0x4E78($a0)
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
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39CC70	# lw          $t9, -0x3390($t9)
	.word	0x00000000	# nop
	.word	0x13220034	# beq         $t9, $v0, . + 4 + (0x34 << 2)
	.word	0x00000000	# nop
	.word	0x27230001	# addiu       $v1, $t9, 0x1
	jal	cdp_get_program_count
	.word	0xAFA30064	# sw          $v1, 0x64($sp)
	.word	0x8FA30064	# lw          $v1, 0x64($sp)
	.word	0x00000000	# nop
	.word	0x0043082A	# slt         $at, $v0, $v1
	.word	0x1420001D	# bnez        $at, . + 4 + (0x1D << 2)
	.word	0x8FAE0044	# lw          $t6, 0x44($sp)
	.word	0x3C088012	# lui         $t0, 0x8012
	.word	0x2508B188	# addiu       $t0, $t0, -0x4E78
	.word	0x0003C080	# sll         $t8, $v1, 2
	.word	0x03088021	# addu        $s0, $t8, $t0
	.word	0xAFA00044	# sw          $zero, 0x44($sp)
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29CC70	# lw          $t1, -0x3390($t1)
	.word	0x3C0B8012	# lui         $t3, 0x8012
	.word	0x00095080	# sll         $t2, $t1, 2
	.word	0x016A5821	# addu        $t3, $t3, $t2
	.word	0x8D6BB188	# lw          $t3, -0x4E78($t3)
	.word	0x8E0D0000	# lw          $t5, 0x0($s0)
	.word	0x00000000	# nop
	.word	0x156D0005	# bne         $t3, $t5, . + 4 + (0x5 << 2)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x240C0001	# addiu       $t4, $zero, 0x1
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0xAFAC0044	# sw          $t4, 0x44($sp)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0xAFA30064	# sw          $v1, 0x64($sp)
	jal	cdp_get_program_count
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x8FA30064	# lw          $v1, 0x64($sp)
	.word	0x00000000	# nop
	.word	0x0043082A	# slt         $at, $v0, $v1
	.word	0x1020FFEB	# beqz        $at, . + 4 + (-0x15 << 2)
	.word	0x00000000	# nop
	.word	0x8FAE0044	# lw          $t6, 0x44($sp)
	.word	0x00000000	# nop
	.word	0x15C0000D	# bnez        $t6, . + 4 + (0xD << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFCC70	# lw          $t7, -0x3390($t7)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x000FC880	# sll         $t9, $t7, 2
	.word	0x00992021	# addu        $a0, $a0, $t9
	.word	0x8C84B188	# lw          $a0, -0x4E78($a0)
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
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CC70	# lw          $t8, -0x3390($t8)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x00184080	# sll         $t0, $t8, 2
	.word	0x00882021	# addu        $a0, $a0, $t0
	.word	0x8C84B188	# lw          $a0, -0x4E78($a0)
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29CC70	# lw          $t1, -0x3390($t1)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x252A0001	# addiu       $t2, $t1, 0x1
	.word	0x8D6BCC5C	# lw          $t3, -0x33A4($t3)
	.word	0xAC2ACC70	# sw          $t2, -0x3390($at)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15610005	# bne         $t3, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x10000047	# b           . + 4 + (0x47 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADCC70	# lw          $t5, -0x3390($t5)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x000D6080	# sll         $t4, $t5, 2
	.word	0x008C2021	# addu        $a0, $a0, $t4
	.word	0x8C84B188	# lw          $a0, -0x4E78($a0)
	jal	cdp_play_track
	.word	0x00000000	# nop
	.word	0x1000003D	# b           . + 4 + (0x3D << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CC54	# lw          $v0, -0x33AC($v0)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x1441000A	# bne         $v0, $at, . + 4 + (0xA << 2)
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCECC70	# lw          $t6, -0x3390($t6)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x25CF0001	# addiu       $t7, $t6, 0x1
	jal	cdp_start_fast_forward
	.word	0xAC2FCC70	# sw          $t7, -0x3390($at)
	.word	0x10000030	# b           . + 4 + (0x30 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x24100002	# addiu       $s0, $zero, 0x2
	.word	0x1450001D	# bne         $v0, $s0, . + 4 + (0x1D << 2)
	.word	0x00000000	# nop
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39CC70	# lw          $t9, -0x3390($t9)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x17210010	# bne         $t9, $at, . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CC5C	# lw          $t8, -0x33A4($t8)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x17010007	# bne         $t8, $at, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	jal	cdp_queue_play_current
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x24080001	# addiu       $t0, $zero, 0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x1000001C	# b           . + 4 + (0x1C << 2)
	.word	0xAC287230	# sw          $t0, 0x7230($at)
	jal	cdp_play_track
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x10000019	# b           . + 4 + (0x19 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29CC70	# lw          $t1, -0x3390($t1)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x252AFFFF	# addiu       $t2, $t1, -0x1
	jal	cdp_start_rewind
	.word	0xAC2ACC70	# sw          $t2, -0x3390($at)
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BCC70	# lw          $t3, -0x3390($t3)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x000B6880	# sll         $t5, $t3, 2
	.word	0x008D2021	# addu        $a0, $a0, $t5
	.word	0x8C84B188	# lw          $a0, -0x4E78($a0)
	jal	cdp_set_track_button_scale
	.word	0x24050008	# addiu       $a1, $zero, 0x8
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CCC70	# lw          $t4, -0x3390($t4)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x258E0001	# addiu       $t6, $t4, 0x1
	.word	0xAC2ECC70	# sw          $t6, -0x3390($at)
	jal	cdc_play_bcd_track
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x00000000	# nop
	.word	0x240F0001	# addiu       $t7, $zero, 0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2F7234	# sw          $t7, 0x7234($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84CCA8	# lw          $a0, -0x3358($a0)
	jal	B_TestEvent
	.word	0x00000000	# nop
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x144100BA	# bne         $v0, $at, . + 4 + (0xBA << 2)
	.word	0x00000000	# nop
	.word	0xAFB00024	# sw          $s0, 0x24($sp)
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	jal	cd_get_error
	.word	0x27A50034	# addiu       $a1, $sp, 0x34
	.word	0x93A40038	# lbu         $a0, 0x38($sp)
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x30980010	# andi        $t8, $a0, 0x10
	.word	0x13000031	# beqz        $t8, . + 4 + (0x31 << 2)
	.word	0xAC39CCBC	# sw          $t9, -0x3344($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC48	# sw          $zero, -0x33B8($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24080001	# addiu       $t0, $zero, 0x1
	.word	0xAC28CC04	# sw          $t0, -0x33FC($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0xAC29CC00	# sw          $t1, -0x3400($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC08	# sw          $zero, -0x33F8($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC0C	# sw          $zero, -0x33F4($at)
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x8C637214	# lw          $v1, 0x7214($v1)
	.word	0xAC207224	# sw          $zero, 0x7224($at)
	.word	0x24100016	# addiu       $s0, $zero, 0x16
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x14700002	# bne         $v1, $s0, . + 4 + (0x2 << 2)
	.word	0xAC257220	# sw          $a1, 0x7220($at)
	.word	0x24030038	# addiu       $v1, $zero, 0x38
	.word	0x2401000F	# addiu       $at, $zero, 0xF
	.word	0x14610003	# bne         $v1, $at, . + 4 + (0x3 << 2)
	.word	0x2401000B	# addiu       $at, $zero, 0xB
	.word	0x24030037	# addiu       $v1, $zero, 0x37
	.word	0x2401000B	# addiu       $at, $zero, 0xB
	.word	0x14610005	# bne         $v1, $at, . + 4 + (0x5 << 2)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x240A0032	# addiu       $t2, $zero, 0x32
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2A721C	# sw          $t2, 0x721C($at)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x14610005	# bne         $v1, $at, . + 4 + (0x5 << 2)
	.word	0x2401003A	# addiu       $at, $zero, 0x3A
	.word	0x240B0032	# addiu       $t3, $zero, 0x32
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2B721C	# sw          $t3, 0x721C($at)
	.word	0x2401003A	# addiu       $at, $zero, 0x3A
	.word	0x14610003	# bne         $v1, $at, . + 4 + (0x3 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0xAC237214	# sw          $v1, 0x7214($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC237214	# sw          $v1, 0x7214($at)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x100000D5	# b           . + 4 + (0xD5 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x308D0008	# andi        $t5, $a0, 0x8
	.word	0x15A00006	# bnez        $t5, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x8C637214	# lw          $v1, 0x7214($v1)
	.word	0x93A20034	# lbu         $v0, 0x34($sp)
	.word	0x1000001D	# b           . + 4 + (0x1D << 2)
	.word	0x24100016	# addiu       $s0, $zero, 0x16
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x8C637214	# lw          $v1, 0x7214($v1)
	.word	0x24100016	# addiu       $s0, $zero, 0x16
	.word	0x14700003	# bne         $v1, $s0, . + 4 + (0x3 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x24030038	# addiu       $v1, $zero, 0x38
	.word	0xAC207224	# sw          $zero, 0x7224($at)
	.word	0x93A20034	# lbu         $v0, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x304C0080	# andi        $t4, $v0, 0x80
	.word	0x11800004	# beqz        $t4, . + 4 + (0x4 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC00	# sw          $zero, -0x3400($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC08	# sw          $zero, -0x33F8($at)
	.word	0x304E0040	# andi        $t6, $v0, 0x40
	.word	0x11C00005	# beqz        $t6, . + 4 + (0x5 << 2)
	.word	0x30590010	# andi        $t9, $v0, 0x10
	.word	0x240F0001	# addiu       $t7, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2FCC00	# sw          $t7, -0x3400($at)
	.word	0x30590010	# andi        $t9, $v0, 0x10
	.word	0x13200005	# beqz        $t9, . + 4 + (0x5 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC00	# sw          $zero, -0x3400($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24180001	# addiu       $t8, $zero, 0x1
	.word	0xAC38CC0C	# sw          $t8, -0x33F4($at)
	.word	0x30880004	# andi        $t0, $a0, 0x4
	.word	0x15000005	# bnez        $t0, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x8CA57220	# lw          $a1, 0x7220($a1)
	.word	0x1000002E	# b           . + 4 + (0x2E << 2)
	.word	0x308E0001	# andi        $t6, $a0, 0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x30490008	# andi        $t1, $v0, 0x8
	.word	0x11200026	# beqz        $t1, . + 4 + (0x26 << 2)
	.word	0xAC207224	# sw          $zero, 0x7224($at)
	.word	0x240A0001	# addiu       $t2, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2ACC04	# sw          $t2, -0x33FC($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0xAC2BCC00	# sw          $t3, -0x3400($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC08	# sw          $zero, -0x33F8($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20CC0C	# sw          $zero, -0x33F4($at)
	.word	0x14700002	# bne         $v1, $s0, . + 4 + (0x2 << 2)
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x24030038	# addiu       $v1, $zero, 0x38
	.word	0x2401000F	# addiu       $at, $zero, 0xF
	.word	0x14610003	# bne         $v1, $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000012	# b           . + 4 + (0x12 << 2)
	.word	0x24030037	# addiu       $v1, $zero, 0x37
	.word	0x3C0D8006	# lui         $t5, 0x8006
	.word	0x8DAD721C	# lw          $t5, 0x721C($t5)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x11A1000D	# beq         $t5, $at, . + 4 + (0xD << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC257220	# sw          $a1, 0x7220($at)
	.word	0x3C018006	# lui         $at, 0x8006
	jal	cdp_reset_ui_for_no_disc
	.word	0xAC237214	# sw          $v1, 0x7214($at)
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x240C0032	# addiu       $t4, $zero, 0x32
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x8CA57220	# lw          $a1, 0x7220($a1)
	.word	0x93A20034	# lbu         $v0, 0x34($sp)
	.word	0x93A40038	# lbu         $a0, 0x38($sp)
	.word	0x24030032	# addiu       $v1, $zero, 0x32
	.word	0xAC2C721C	# sw          $t4, 0x721C($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC257220	# sw          $a1, 0x7220($at)
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x8CA57220	# lw          $a1, 0x7220($a1)
	.word	0x00000000	# nop
	.word	0x308E0001	# andi        $t6, $a0, 0x1
	.word	0x15C00003	# bnez        $t6, . + 4 + (0x3 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000021	# b           . + 4 + (0x21 << 2)
	.word	0xAC237214	# sw          $v1, 0x7214($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x304F0080	# andi        $t7, $v0, 0x80
	.word	0x11E0001B	# beqz        $t7, . + 4 + (0x1B << 2)
	.word	0xAC207224	# sw          $zero, 0x7224($at)
	.word	0x14700003	# bne         $v1, $s0, . + 4 + (0x3 << 2)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000019	# b           . + 4 + (0x19 << 2)
	.word	0xAC237214	# sw          $v1, 0x7214($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC237214	# sw          $v1, 0x7214($at)
	.word	0x2401000F	# addiu       $at, $zero, 0xF
	.word	0x10610014	# beq         $v1, $at, . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	.word	0x3C198006	# lui         $t9, 0x8006
	.word	0x8F39721C	# lw          $t9, 0x721C($t9)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x1321000F	# beq         $t9, $at, . + 4 + (0xF << 2)
	.word	0x00000000	# nop
	.word	0x3C188006	# lui         $t8, 0x8006
	.word	0x8F18721C	# lw          $t8, 0x721C($t8)
	.word	0x2401003A	# addiu       $at, $zero, 0x3A
	.word	0x1301000A	# beq         $t8, $at, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3C088006	# lui         $t0, 0x8006
	.word	0x8D08721C	# lw          $t0, 0x721C($t0)
	.word	0x2401003B	# addiu       $at, $zero, 0x3B
	.word	0x15010005	# bne         $t0, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC237214	# sw          $v1, 0x7214($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0xAC257220	# sw          $a1, 0x7220($at)
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C847218	# lw          $a0, 0x7218($a0)
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x8CA57220	# lw          $a1, 0x7220($a1)
	.word	0x10800018	# beqz        $a0, . + 4 + (0x18 << 2)
	.word	0x00000000	# nop
	.word	0x3C098006	# lui         $t1, 0x8006
	.word	0x8D297224	# lw          $t1, 0x7224($t1)
	.word	0x00000000	# nop
	.word	0x11200008	# beqz        $t1, . + 4 + (0x8 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x00250821	# addu        $at, $at, $a1
	.word	0x308A00FF	# andi        $t2, $a0, 0xFF
	.word	0xA02ACF00	# sb          $t2, -0x3100($at)
	.word	0x24A50001	# addiu       $a1, $a1, 0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xAC257220	# sw          $a1, 0x7220($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC257220	# sw          $a1, 0x7220($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0xAC2B7224	# sw          $t3, 0x7224($at)
	.word	0x3C018006	# lui         $at, 0x8006
	jal	cdp_start_command
	.word	0xAC247218	# sw          $a0, 0x7218($at)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC247218	# sw          $a0, 0x7218($at)
	jal	cdp_update_transport_highlight
	.word	0x00000000	# nop
	jal	cdp_update_ui
	.word	0x00000000	# nop
	.word	0x3C0D8006	# lui         $t5, 0x8006
	.word	0x8DAD721C	# lw          $t5, 0x721C($t5)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x11A10003	# beq         $t5, $at, . + 4 + (0x3 << 2)
	.word	0x24010034	# addiu       $at, $zero, 0x34
	.word	0x15A10008	# bne         $t5, $at, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CCC04	# lw          $t4, -0x33FC($t4)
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
	.word	0x3C0E8006	# lui         $t6, 0x8006
	.word	0x8DCE721C	# lw          $t6, 0x721C($t6)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x11C10003	# beq         $t6, $at, . + 4 + (0x3 << 2)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x15C1001B	# bne         $t6, $at, . + 4 + (0x1B << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	jal	cdp_update_time_display
	.word	0x00000000	# nop
	.word	0x10000017	# b           . + 4 + (0x17 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C0F8006	# lui         $t7, 0x8006
	.word	0x8DEF721C	# lw          $t7, 0x721C($t7)
	.word	0x24010032	# addiu       $at, $zero, 0x32
	.word	0x11E10012	# beq         $t7, $at, . + 4 + (0x12 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C198006	# lui         $t9, 0x8006
	.word	0x8F397230	# lw          $t9, 0x7230($t9)
	.word	0x00000000	# nop
	.word	0x1320000A	# beqz        $t9, . + 4 + (0xA << 2)
	.word	0x24010033	# addiu       $at, $zero, 0x33
	.word	0x15E10008	# bne         $t7, $at, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	jal	printf
	.word	0x24847240	# addiu       $a0, $a0, 0x7240
	jal	cdp_play_track
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC207230	# sw          $zero, 0x7230($at)
	jal	cdp_update_time_display
	.word	0x00000000	# nop
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0068	# addiu       $sp, $sp, 0x68
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	cdp_poll_events
	.set	reorder
	.rdata
	.align	2
	.word	L80037D2C
	.word	L80037D58
	.word	L80037D3C
	.word	L80037DA8
	.word	L80037DA8
	.word	L80037DA8
	.word	L80037DA8
	.word	L80037DA8
	.word	L80037D68
	.word	L80037D78
	.word	L80037CDC
	.word	L80037DA8
	.word	L80037DA8
	.word	L80037D88
	.word	L80037DA8
	.word	L80037DA8
	.word	L80037DA8
	.word	L80037CA8
	.word	L80037CA8
	.word	L80037C8C
	.word	L80037DA8
	.word	L80037DA8
	.word	L80037DA8
	.word	L80037CCC
	.word	L80037DA8
	.word	L80037DA8
	.word	L80037DA8
	.word	L80037DA8
	.word	L80037DA8
	.word	L80037DA8
	.word	L80037D98
	.word	L80037DA8
	.word	L80037CDC
	.text
