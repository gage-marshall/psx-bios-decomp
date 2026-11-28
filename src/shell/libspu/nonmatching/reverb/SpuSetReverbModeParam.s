/*
 * SpuSetReverbModeParam: NON_MATCHING in src/shell/libspu/reverb.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SpuSetReverbModeParam 2
SpuSetReverbModeParam:
	.frame	$sp, 0, $31
	.word	0x27BDFF50	# addiu       $sp, $sp, -0xB0
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	.word	0x00803821	# addu        $a3, $a0, $zero
	.word	0x8CE80000	# lw          $t0, 0x0($a3)
	.word	0x00000000	# nop
	.word	0x15000004	# bnez        $t0, . + 4 + (0x4 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0xAFA20064	# sw          $v0, 0x64($sp)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0xAFA00040	# sw          $zero, 0x40($sp)
	.word	0x8DCE9C20	# lw          $t6, -0x63E0($t6)
	.word	0xAFA0003C	# sw          $zero, 0x3C($sp)
	.word	0xAFA00038	# sw          $zero, 0x38($sp)
	.word	0x95C301AC	# lhu         $v1, 0x1AC($t6)
	.word	0xAFA0006C	# sw          $zero, 0x6C($sp)
	.word	0x3063000E	# andi        $v1, $v1, 0xE
	.word	0x00031842	# srl         $v1, $v1, 1
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0xAFA80068	# sw          $t0, 0x68($sp)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x8C849F58	# lw          $a0, -0x60A8($a0)
	.word	0xAFA30034	# sw          $v1, 0x34($sp)
	.word	0xAFA700B0	# sw          $a3, 0xB0($sp)
	.word	0xAFA20060	# sw          $v0, 0x60($sp)
	.word	0x2405006A	# addiu       $a1, $zero, 0x6A
	jal	spu_ioctl
	.word	0x27A60050	# addiu       $a2, $sp, 0x50
	.word	0x8FAF0050	# lw          $t7, 0x50($sp)
	.word	0x8FA20060	# lw          $v0, 0x60($sp)
	.word	0x8FA30034	# lw          $v1, 0x34($sp)
	.word	0x8FA700B0	# lw          $a3, 0xB0($sp)
	.word	0x11E0000E	# beqz        $t7, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0xAFA0004C	# sw          $zero, 0x4C($sp)
	.word	0x8C849F58	# lw          $a0, -0x60A8($a0)
	.word	0xAFA20060	# sw          $v0, 0x60($sp)
	.word	0xAFA30034	# sw          $v1, 0x34($sp)
	.word	0x24050060	# addiu       $a1, $zero, 0x60
	.word	0x27A6004C	# addiu       $a2, $sp, 0x4C
	jal	spu_ioctl
	.word	0xAFA700B0	# sw          $a3, 0xB0($sp)
	.word	0x8FA20060	# lw          $v0, 0x60($sp)
	.word	0x8FA30034	# lw          $v1, 0x34($sp)
	.word	0x8FA700B0	# lw          $a3, 0xB0($sp)
	.word	0x00000000	# nop
	.word	0x14400007	# bnez        $v0, . + 4 + (0x7 << 2)
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0x8FB80068	# lw          $t8, 0x68($sp)
	.word	0x00000000	# nop
	.word	0x33190001	# andi        $t9, $t8, 0x1
	.word	0x1320005E	# beqz        $t9, . + 4 + (0x5E << 2)
	.word	0x8FA90064	# lw          $t1, 0x64($sp)
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0xAFA90040	# sw          $t1, 0x40($sp)
	.word	0x8CE20004	# lw          $v0, 0x4($a3)
	.word	0x00000000	# nop
	.word	0x2841000A	# slti        $at, $v0, 0xA
	.word	0x1020000D	# beqz        $at, . + 4 + (0xD << 2)
	.word	0x00000000	# nop
	.word	0x0440000B	# bltz        $v0, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x00025080	# sll         $t2, $v0, 2
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x016A5821	# addu        $t3, $t3, $t2
	.word	0x8D6B9950	# lw          $t3, -0x66B0($t3)
	.word	0xAFA700B0	# sw          $a3, 0xB0($sp)
	jal	spu_mem_range_used
	.word	0x006B2004	# sllv        $a0, $t3, $v1
	.word	0x8FA700B0	# lw          $a3, 0xB0($sp)
	.word	0x10400009	# beqz        $v0, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0xAFA00050	# sw          $zero, 0x50($sp)
	.word	0x3C018014	# lui         $at, 0x8014
	.word	0x240CFFFF	# addiu       $t4, $zero, -0x1
	.word	0x240D0001	# addiu       $t5, $zero, 0x1
	.word	0xAC20E44C	# sw          $zero, -0x1BB4($at)
	.word	0xAFAC0054	# sw          $t4, 0x54($sp)
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0xAFAD0064	# sw          $t5, 0x64($sp)
	.word	0x8CEE0004	# lw          $t6, 0x4($a3)
	.word	0x3C018014	# lui         $at, 0x8014
	.word	0xAFA00054	# sw          $zero, 0x54($sp)
	.word	0xAC2EE44C	# sw          $t6, -0x1BB4($at)
	.word	0x3C018014	# lui         $at, 0x8014
	.word	0xAC20E454	# sw          $zero, -0x1BAC($at)
	.word	0x3C018014	# lui         $at, 0x8014
	.word	0xAC20E458	# sw          $zero, -0x1BA8($at)
	.word	0x3C0F8014	# lui         $t7, 0x8014
	.word	0x8DEFE44C	# lw          $t7, -0x1BB4($t7)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x27399950	# addiu       $t9, $t9, -0x66B0
	.word	0x8C849F58	# lw          $a0, -0x60A8($a0)
	.word	0x000FC080	# sll         $t8, $t7, 2
	.word	0x03193021	# addu        $a2, $t8, $t9
	.word	0x24050061	# addiu       $a1, $zero, 0x61
	jal	spu_ioctl
	.word	0xAFA700B0	# sw          $a3, 0xB0($sp)
	.word	0x3C098014	# lui         $t1, 0x8014
	.word	0x8D29E44C	# lw          $t1, -0x1BB4($t1)
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x00095100	# sll         $t2, $t1, 4
	.word	0x01495021	# addu        $t2, $t2, $t1
	.word	0x8FA700B0	# lw          $a3, 0xB0($sp)
	.word	0x000A5080	# sll         $t2, $t2, 2
	.word	0x256B9978	# addiu       $t3, $t3, -0x6688
	.word	0x014B2821	# addu        $a1, $t2, $t3
	.word	0x27A4006C	# addiu       $a0, $sp, 0x6C
	jal	func_8005A990
	.word	0x24060044	# addiu       $a2, $zero, 0x44
	.word	0x8FA700B0	# lw          $a3, 0xB0($sp)
	.word	0x10000010	# b           . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0x10000017	# b           . + 4 + (0x17 << 2)
	.word	0xAFA00050	# sw          $zero, 0x50($sp)
	.word	0x240C00FF	# addiu       $t4, $zero, 0xFF
	.word	0x3C018014	# lui         $at, 0x8014
	.word	0xAC2CE458	# sw          $t4, -0x1BA8($at)
	.word	0x3C018014	# lui         $at, 0x8014
	.word	0x240D00FF	# addiu       $t5, $zero, 0xFF
	.word	0x10000010	# b           . + 4 + (0x10 << 2)
	.word	0xAC2DE454	# sw          $t5, -0x1BAC($at)
	.word	0x3C018014	# lui         $at, 0x8014
	.word	0xAC20E458	# sw          $zero, -0x1BA8($at)
	.word	0x3C018014	# lui         $at, 0x8014
	.word	0x240E00FF	# addiu       $t6, $zero, 0xFF
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0xAC2EE454	# sw          $t6, -0x1BAC($at)
	.word	0x3C0F8014	# lui         $t7, 0x8014
	.word	0x8DEFE44C	# lw          $t7, -0x1BB4($t7)
	.word	0x00000000	# nop
	.word	0x11E0FFED	# beqz        $t7, . + 4 + (-0x13 << 2)
	.word	0x24010007	# addiu       $at, $zero, 0x7
	.word	0x11E1FFED	# beq         $t7, $at, . + 4 + (-0x13 << 2)
	.word	0x24010008	# addiu       $at, $zero, 0x8
	.word	0x11E1FFF2	# beq         $t7, $at, . + 4 + (-0xE << 2)
	.word	0x00000000	# nop
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F189C20	# lw          $t8, -0x63E0($t8)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0xA7000184	# sh          $zero, 0x184($t8)
	.word	0x8F399C20	# lw          $t9, -0x63E0($t9)
	.word	0x00000000	# nop
	.word	0xA7200186	# sh          $zero, 0x186($t9)
	.word	0x8FA90064	# lw          $t1, 0x64($sp)
	.word	0x00000000	# nop
	.word	0x1520003B	# bnez        $t1, . + 4 + (0x3B << 2)
	.word	0x00000000	# nop
	.word	0x8FAA0068	# lw          $t2, 0x68($sp)
	.word	0x00000000	# nop
	.word	0x314B0008	# andi        $t3, $t2, 0x8
	.word	0x1160003F	# beqz        $t3, . + 4 + (0x3F << 2)
	.word	0x8FB90064	# lw          $t9, 0x64($sp)
	.word	0x10000034	# b           . + 4 + (0x34 << 2)
	.word	0x00000000	# nop
	.word	0x8FAD0040	# lw          $t5, 0x40($sp)
	.word	0x240C0001	# addiu       $t4, $zero, 0x1
	.word	0x15A00011	# bnez        $t5, . + 4 + (0x11 << 2)
	.word	0xAFAC003C	# sw          $t4, 0x3C($sp)
	.word	0x3C0E8014	# lui         $t6, 0x8014
	.word	0x8DCEE44C	# lw          $t6, -0x1BB4($t6)
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x000E7900	# sll         $t7, $t6, 4
	.word	0x01EE7821	# addu        $t7, $t7, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x27189978	# addiu       $t8, $t8, -0x6688
	.word	0x01F82821	# addu        $a1, $t7, $t8
	.word	0x27A4006C	# addiu       $a0, $sp, 0x6C
	.word	0x24060044	# addiu       $a2, $zero, 0x44
	jal	func_8005A990
	.word	0xAFA700B0	# sw          $a3, 0xB0($sp)
	.word	0x3C190C01	# lui         $t9, 0xC01
	.word	0x37391C00	# ori         $t9, $t9, 0x1C00
	.word	0x8FA700B0	# lw          $a3, 0xB0($sp)
	.word	0xAFB9006C	# sw          $t9, 0x6C($sp)
	.word	0x8CE9000C	# lw          $t1, 0xC($a3)
	.word	0x3C018014	# lui         $at, 0x8014
	.word	0x3C0A8014	# lui         $t2, 0x8014
	.word	0xAC29E454	# sw          $t1, -0x1BAC($at)
	.word	0x8D4AE454	# lw          $t2, -0x1BAC($t2)
	.word	0x2401007F	# addiu       $at, $zero, 0x7F
	.word	0x000A5B40	# sll         $t3, $t2, 13
	.word	0x0161001A	# div         $zero, $t3, $at
	.word	0x000A1300	# sll         $v0, $t2, 12
	.word	0x97AD0070	# lhu         $t5, 0x70($sp)
	.word	0x97AF0072	# lhu         $t7, 0x72($sp)
	.word	0x97B9008A	# lhu         $t9, 0x8A($sp)
	.word	0x97AB0092	# lhu         $t3, 0x92($sp)
	.word	0x97AA00AA	# lhu         $t2, 0xAA($sp)
	.word	0x00006012	# mflo        $t4
	.word	0x018D7023	# subu        $t6, $t4, $t5
	.word	0xA7AE0084	# sh          $t6, 0x84($sp)
	.word	0x0041001A	# div         $zero, $v0, $at
	.word	0x97AD00A8	# lhu         $t5, 0xA8($sp)
	.word	0x00001012	# mflo        $v0
	.word	0x004FC023	# subu        $t8, $v0, $t7
	.word	0xA7B80086	# sh          $t8, 0x86($sp)
	.word	0x00594821	# addu        $t1, $v0, $t9
	.word	0xA7A90088	# sh          $t1, 0x88($sp)
	.word	0x004B6021	# addu        $t4, $v0, $t3
	.word	0x004A7821	# addu        $t7, $v0, $t2
	.word	0x004D7021	# addu        $t6, $v0, $t5
	.word	0xA7AC0090	# sh          $t4, 0x90($sp)
	.word	0xA7AE00A4	# sh          $t6, 0xA4($sp)
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xA7AF00A6	# sh          $t7, 0xA6($sp)
	.word	0x3C188014	# lui         $t8, 0x8014
	.word	0x8F18E44C	# lw          $t8, -0x1BB4($t8)
	.word	0x24010007	# addiu       $at, $zero, 0x7
	.word	0x1301FFC9	# beq         $t8, $at, . + 4 + (-0x37 << 2)
	.word	0x24010008	# addiu       $at, $zero, 0x8
	.word	0x1301FFC7	# beq         $t8, $at, . + 4 + (-0x39 << 2)
	.word	0x3C018014	# lui         $at, 0x8014
	.word	0xAC20E454	# sw          $zero, -0x1BAC($at)
	.word	0x8FB90064	# lw          $t9, 0x64($sp)
	.word	0x00000000	# nop
	.word	0x17200032	# bnez        $t9, . + 4 + (0x32 << 2)
	.word	0x00000000	# nop
	.word	0x8FA90068	# lw          $t1, 0x68($sp)
	.word	0x00000000	# nop
	.word	0x312B0010	# andi        $t3, $t1, 0x10
	.word	0x11600036	# beqz        $t3, . + 4 + (0x36 << 2)
	.word	0x8FB80040	# lw          $t8, 0x40($sp)
	.word	0x1000002B	# b           . + 4 + (0x2B << 2)
	.word	0x00000000	# nop
	.word	0x8FAD0040	# lw          $t5, 0x40($sp)
	.word	0x240C0001	# addiu       $t4, $zero, 0x1
	.word	0x15A00019	# bnez        $t5, . + 4 + (0x19 << 2)
	.word	0xAFAC0038	# sw          $t4, 0x38($sp)
	.word	0x8FAE003C	# lw          $t6, 0x3C($sp)
	.word	0x00000000	# nop
	.word	0x15C00012	# bnez        $t6, . + 4 + (0x12 << 2)
	.word	0x8FA9006C	# lw          $t1, 0x6C($sp)
	.word	0x3C0A8014	# lui         $t2, 0x8014
	.word	0x8D4AE44C	# lw          $t2, -0x1BB4($t2)
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x000A7900	# sll         $t7, $t2, 4
	.word	0x01EA7821	# addu        $t7, $t7, $t2
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x27189978	# addiu       $t8, $t8, -0x6688
	.word	0x01F82821	# addu        $a1, $t7, $t8
	.word	0x27A4006C	# addiu       $a0, $sp, 0x6C
	.word	0x24060044	# addiu       $a2, $zero, 0x44
	jal	func_8005A990
	.word	0xAFA700B0	# sw          $a3, 0xB0($sp)
	.word	0x8FA700B0	# lw          $a3, 0xB0($sp)
	.word	0x24190080	# addiu       $t9, $zero, 0x80
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0xAFB9006C	# sw          $t9, 0x6C($sp)
	.word	0x8FA9006C	# lw          $t1, 0x6C($sp)
	.word	0x00000000	# nop
	.word	0x352B0080	# ori         $t3, $t1, 0x80
	.word	0xAFAB006C	# sw          $t3, 0x6C($sp)
	.word	0x8CEC0010	# lw          $t4, 0x10($a3)
	.word	0x3C018014	# lui         $at, 0x8014
	.word	0x3C0D8014	# lui         $t5, 0x8014
	.word	0xAC2CE458	# sw          $t4, -0x1BA8($at)
	.word	0x8DADE458	# lw          $t5, -0x1BA8($t5)
	.word	0x2401007F	# addiu       $at, $zero, 0x7F
	.word	0x000D71C0	# sll         $t6, $t5, 7
	.word	0x01CD7021	# addu        $t6, $t6, $t5
	.word	0x000E7200	# sll         $t6, $t6, 8
	.word	0x01C1001A	# div         $zero, $t6, $at
	.word	0x00005012	# mflo        $t2
	.word	0xA7AA007E	# sh          $t2, 0x7E($sp)
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0x8FB80040	# lw          $t8, 0x40($sp)
	.word	0x3C0F8014	# lui         $t7, 0x8014
	.word	0x8DEFE44C	# lw          $t7, -0x1BB4($t7)
	.word	0x24010007	# addiu       $at, $zero, 0x7
	.word	0x11E1FFD2	# beq         $t7, $at, . + 4 + (-0x2E << 2)
	.word	0x24010008	# addiu       $at, $zero, 0x8
	.word	0x11E1FFD0	# beq         $t7, $at, . + 4 + (-0x30 << 2)
	.word	0x3C018014	# lui         $at, 0x8014
	.word	0xAC20E458	# sw          $zero, -0x1BA8($at)
	.word	0x8FB80040	# lw          $t8, 0x40($sp)
	.word	0x00000000	# nop
	.word	0x17000009	# bnez        $t8, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x8FB9003C	# lw          $t9, 0x3C($sp)
	.word	0x00000000	# nop
	.word	0x17200005	# bnez        $t9, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x8FA90038	# lw          $t1, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x1120000A	# beqz        $t1, . + 4 + (0xA << 2)
	.word	0x8FAB0040	# lw          $t3, 0x40($sp)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C849F58	# lw          $a0, -0x60A8($a0)
	.word	0x24050063	# addiu       $a1, $zero, 0x63
	.word	0x27A6006C	# addiu       $a2, $sp, 0x6C
	jal	spu_ioctl
	.word	0xAFA700B0	# sw          $a3, 0xB0($sp)
	.word	0x8FA700B0	# lw          $a3, 0xB0($sp)
	.word	0x00000000	# nop
	.word	0x8FAB0040	# lw          $t3, 0x40($sp)
	.word	0x00000000	# nop
	.word	0x15600024	# bnez        $t3, . + 4 + (0x24 << 2)
	.word	0x8FAA0050	# lw          $t2, 0x50($sp)
	.word	0x8FAC0064	# lw          $t4, 0x64($sp)
	.word	0x00000000	# nop
	.word	0x15800006	# bnez        $t4, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x8FAD0068	# lw          $t5, 0x68($sp)
	.word	0x00000000	# nop
	.word	0x31AE0002	# andi        $t6, $t5, 0x2
	.word	0x11C0000A	# beqz        $t6, . + 4 + (0xA << 2)
	.word	0x8FB90064	# lw          $t9, 0x64($sp)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF9C20	# lw          $t7, -0x63E0($t7)
	.word	0x84EA0008	# lh          $t2, 0x8($a3)
	.word	0x3C018014	# lui         $at, 0x8014
	.word	0xA5EA0184	# sh          $t2, 0x184($t7)
	.word	0x84F80008	# lh          $t8, 0x8($a3)
	.word	0x00000000	# nop
	.word	0xA438E450	# sh          $t8, -0x1BB0($at)
	.word	0x8FB90064	# lw          $t9, 0x64($sp)
	.word	0x00000000	# nop
	.word	0x17200006	# bnez        $t9, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x8FA90068	# lw          $t1, 0x68($sp)
	.word	0x00000000	# nop
	.word	0x312B0004	# andi        $t3, $t1, 0x4
	.word	0x1160000A	# beqz        $t3, . + 4 + (0xA << 2)
	.word	0x8FAA0050	# lw          $t2, 0x50($sp)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DAD9C20	# lw          $t5, -0x63E0($t5)
	.word	0x84EC000A	# lh          $t4, 0xA($a3)
	.word	0x3C018014	# lui         $at, 0x8014
	.word	0xA5AC0186	# sh          $t4, 0x186($t5)
	.word	0x84EE000A	# lh          $t6, 0xA($a3)
	.word	0x00000000	# nop
	.word	0xA42EE452	# sh          $t6, -0x1BAE($at)
	.word	0x8FAA0050	# lw          $t2, 0x50($sp)
	.word	0x00000000	# nop
	.word	0x11400007	# beqz        $t2, . + 4 + (0x7 << 2)
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C849F58	# lw          $a0, -0x60A8($a0)
	.word	0x24050060	# addiu       $a1, $zero, 0x60
	jal	spu_ioctl
	.word	0x27A60050	# addiu       $a2, $sp, 0x50
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8FA20054	# lw          $v0, 0x54($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD00B0	# addiu       $sp, $sp, 0xB0
	.end	SpuSetReverbModeParam
	.set	reorder
