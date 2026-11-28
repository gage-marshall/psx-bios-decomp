/*
 * spu_ioctl: NON_MATCHING in src/shell/libspu/spu.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	spu_ioctl 2
spu_ioctl:
	.frame	$sp, 0, $31
	.word	0x27BDFFD8	# addiu       $sp, $sp, -0x28
	.word	0xAFA40028	# sw          $a0, 0x28($sp)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C8497E0	# lw          $a0, -0x6820($a0)
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x948701AE	# lhu         $a3, 0x1AE($a0)
	.word	0x948801AC	# lhu         $t0, 0x1AC($a0)
	.word	0x30E707FF	# andi        $a3, $a3, 0x7FF
	.word	0x3108000E	# andi        $t0, $t0, 0xE
	.word	0x30E7FFFF	# andi        $a3, $a3, 0xFFFF
	.word	0x10000155	# b           . + 4 + (0x155 << 2)
	.word	0x00084042	# srl         $t0, $t0, 1
	jal	_spu_init
	.word	0x00000000	# nop
	.word	0x100001DC	# b           . + 4 + (0x1DC << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x14C00006	# bnez        $a2, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x948E01AA	# lhu         $t6, 0x1AA($a0)
	.word	0x00000000	# nop
	.word	0x35CF4000	# ori         $t7, $t6, 0x4000
	.word	0x100001D4	# b           . + 4 + (0x1D4 << 2)
	.word	0xA48F01AA	# sh          $t7, 0x1AA($a0)
	.word	0x949801AA	# lhu         $t8, 0x1AA($a0)
	.word	0x00000000	# nop
	.word	0x3319BFFF	# andi        $t9, $t8, 0xBFFF
	.word	0x100001CF	# b           . + 4 + (0x1CF << 2)
	.word	0xA49901AA	# sh          $t9, 0x1AA($a0)
	.word	0x948901AA	# lhu         $t1, 0x1AA($a0)
	.word	0x00000000	# nop
	.word	0x312A4000	# andi        $t2, $t1, 0x4000
	.word	0x11400004	# beqz        $t2, . + 4 + (0x4 << 2)
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0x100001C8	# b           . + 4 + (0x1C8 << 2)
	.word	0xACC00000	# sw          $zero, 0x0($a2)
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0x100001C5	# b           . + 4 + (0x1C5 << 2)
	.word	0xACCB0000	# sw          $t3, 0x0($a2)
	.word	0x14C00007	# bnez        $a2, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x948201AA	# lhu         $v0, 0x1AA($a0)
	.word	0x00000000	# nop
	.word	0x3042FFBF	# andi        $v0, $v0, 0xFFBF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x100001BD	# b           . + 4 + (0x1BD << 2)
	.word	0xA48201AA	# sh          $v0, 0x1AA($a0)
	.word	0x948201AA	# lhu         $v0, 0x1AA($a0)
	.word	0x00000000	# nop
	.word	0x34420040	# ori         $v0, $v0, 0x40
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x100001B7	# b           . + 4 + (0x1B7 << 2)
	.word	0xA48201AA	# sh          $v0, 0x1AA($a0)
	.word	0x948C01AA	# lhu         $t4, 0x1AA($a0)
	.word	0x00000000	# nop
	.word	0x318D0040	# andi        $t5, $t4, 0x40
	.word	0x11A00004	# beqz        $t5, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x100001AF	# b           . + 4 + (0x1AF << 2)
	.word	0xACCE0000	# sw          $t6, 0x0($a2)
	.word	0x100001AD	# b           . + 4 + (0x1AD << 2)
	.word	0xACC00000	# sw          $zero, 0x0($a2)
	.word	0x94C50000	# lhu         $a1, 0x0($a2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x30A5FFFF	# andi        $a1, $a1, 0xFFFF
	.word	0x30A5FFFF	# andi        $a1, $a1, 0xFFFF
	.word	0xA48501A6	# sh          $a1, 0x1A6($a0)
	.word	0xA7A70018	# sh          $a3, 0x18($sp)
	jal	spu_delay
	.word	0xA425EE64	# sh          $a1, -0x119C($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C8497E0	# lw          $a0, -0x6820($a0)
	.word	0x97A70018	# lhu         $a3, 0x18($sp)
	jal	spu_delay
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C8497E0	# lw          $a0, -0x6820($a0)
	.word	0x97A70018	# lhu         $a3, 0x18($sp)
	.word	0x948F01AE	# lhu         $t7, 0x1AE($a0)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x31F807FF	# andi        $t8, $t7, 0x7FF
	.word	0x14F80003	# bne         $a3, $t8, . + 4 + (0x3 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x10000196	# b           . + 4 + (0x196 << 2)
	.word	0xAC22EE60	# sw          $v0, -0x11A0($at)
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x28411389	# slti        $at, $v0, 0x1389
	.word	0x14200009	# bnez        $at, . + 4 + (0x9 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0xAC22EE60	# sw          $v0, -0x11A0($at)
	.word	0x24A598EC	# addiu       $a1, $a1, -0x6714
	jal	func_8005A950
	.word	0x248498D8	# addiu       $a0, $a0, -0x6728
	.word	0x1000018B	# b           . + 4 + (0x18B << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x949901AE	# lhu         $t9, 0x1AE($a0)
	.word	0x00000000	# nop
	.word	0x332907FF	# andi        $t1, $t9, 0x7FF
	.word	0x14E9FFF0	# bne         $a3, $t1, . + 4 + (-0x10 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x10000183	# b           . + 4 + (0x183 << 2)
	.word	0xAC22EE60	# sw          $v0, -0x11A0($at)
	.word	0x8CC30000	# lw          $v1, 0x0($a2)
	.word	0x11000010	# beqz        $t0, . + 4 + (0x10 << 2)
	.word	0x250B0001	# addiu       $t3, $t0, 0x1
	.word	0x0068001A	# div         $zero, $v1, $t0
	.word	0x00005010	# mfhi        $t2
	.word	0x15000002	# bnez        $t0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x15010004	# bne         $t0, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x14610002	# bne         $v1, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x11400003	# beqz        $t2, . + 4 + (0x3 << 2)
	.word	0x250B0001	# addiu       $t3, $t0, 0x1
	.word	0x00681821	# addu        $v1, $v1, $t0
	.word	0x250B0001	# addiu       $t3, $t0, 0x1
	.word	0x01631007	# srav        $v0, $v1, $t3
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x3045FFFF	# andi        $a1, $v0, 0xFFFF
	.word	0xA48201A6	# sh          $v0, 0x1A6($a0)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xA425EE64	# sh          $a1, -0x119C($at)
	jal	spu_delay
	.word	0xA7A70018	# sh          $a3, 0x18($sp)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C8497E0	# lw          $a0, -0x6820($a0)
	.word	0x97A70018	# lhu         $a3, 0x18($sp)
	jal	spu_delay
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C8497E0	# lw          $a0, -0x6820($a0)
	.word	0x97A70018	# lhu         $a3, 0x18($sp)
	jal	spu_delay
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C8497E0	# lw          $a0, -0x6820($a0)
	.word	0x97A70018	# lhu         $a3, 0x18($sp)
	.word	0x948C01AE	# lhu         $t4, 0x1AE($a0)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x318D07FF	# andi        $t5, $t4, 0x7FF
	.word	0x14ED0003	# bne         $a3, $t5, . + 4 + (0x3 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x10000155	# b           . + 4 + (0x155 << 2)
	.word	0xAC22EE60	# sw          $v0, -0x11A0($at)
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x28411389	# slti        $at, $v0, 0x1389
	.word	0x14200009	# bnez        $at, . + 4 + (0x9 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0xAC22EE60	# sw          $v0, -0x11A0($at)
	.word	0x24A59914	# addiu       $a1, $a1, -0x66EC
	jal	func_8005A950
	.word	0x24849900	# addiu       $a0, $a0, -0x6700
	.word	0x1000014A	# b           . + 4 + (0x14A << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x948E01AE	# lhu         $t6, 0x1AE($a0)
	.word	0x00000000	# nop
	.word	0x31CF07FF	# andi        $t7, $t6, 0x7FF
	.word	0x14EFFFF0	# bne         $a3, $t7, . + 4 + (-0x10 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x10000142	# b           . + 4 + (0x142 << 2)
	.word	0xAC22EE60	# sw          $v0, -0x11A0($at)
	.word	0x8CC30000	# lw          $v1, 0x0($a2)
	.word	0x11000010	# beqz        $t0, . + 4 + (0x10 << 2)
	.word	0x25190001	# addiu       $t9, $t0, 0x1
	.word	0x0068001A	# div         $zero, $v1, $t0
	.word	0x0000C010	# mfhi        $t8
	.word	0x15000002	# bnez        $t0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x15010004	# bne         $t0, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x14610002	# bne         $v1, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x13000003	# beqz        $t8, . + 4 + (0x3 << 2)
	.word	0x25190001	# addiu       $t9, $t0, 0x1
	.word	0x00681821	# addu        $v1, $v1, $t0
	.word	0x25190001	# addiu       $t9, $t0, 0x1
	.word	0x03232807	# srav        $a1, $v1, $t9
	.word	0x30A5FFFF	# andi        $a1, $a1, 0xFFFF
	.word	0x30A5FFFF	# andi        $a1, $a1, 0xFFFF
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x1000012A	# b           . + 4 + (0x12A << 2)
	.word	0xA425EE64	# sh          $a1, -0x119C($at)
	.word	0x3C05800E	# lui         $a1, 0x800E
	.word	0x94A5EE64	# lhu         $a1, -0x119C($a1)
	.word	0x10000126	# b           . + 4 + (0x126 << 2)
	.word	0xA4C50000	# sh          $a1, 0x0($a2)
	.word	0x3C05800E	# lui         $a1, 0x800E
	.word	0x94A5EE64	# lhu         $a1, -0x119C($a1)
	.word	0x25090001	# addiu       $t1, $t0, 0x1
	.word	0x01255004	# sllv        $t2, $a1, $t1
	.word	0x10000120	# b           . + 4 + (0x120 << 2)
	.word	0xACCA0000	# sw          $t2, 0x0($a2)
	.word	0x8CCB0000	# lw          $t3, 0x0($a2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x1000011C	# b           . + 4 + (0x11C << 2)
	.word	0xAC2BEE68	# sw          $t3, -0x1198($at)
	.word	0x3C0C800E	# lui         $t4, 0x800E
	.word	0x8D8CEE68	# lw          $t4, -0x1198($t4)
	.word	0x10000118	# b           . + 4 + (0x118 << 2)
	.word	0xACCC0000	# sw          $t4, 0x0($a2)
	.word	0x948201AA	# lhu         $v0, 0x1AA($a0)
	.word	0x00000000	# nop
	.word	0x3042FFCF	# andi        $v0, $v0, 0xFFCF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	jal	spu_delay
	.word	0xA48201AA	# sh          $v0, 0x1AA($a0)
	.word	0x10000111	# b           . + 4 + (0x111 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x948201AC	# lhu         $v0, 0x1AC($a0)
	.word	0x94C30000	# lhu         $v1, 0x0($a2)
	.word	0x3042000E	# andi        $v0, $v0, 0xE
	.word	0x00021042	# srl         $v0, $v0, 1
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x1043010A	# beq         $v0, $v1, . + 4 + (0x10A << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x948201AC	# lhu         $v0, 0x1AC($a0)
	.word	0x00036840	# sll         $t5, $v1, 1
	.word	0x30420001	# andi        $v0, $v0, 0x1
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x01A27025	# or          $t6, $t5, $v0
	.word	0x10000102	# b           . + 4 + (0x102 << 2)
	.word	0xA48E01AC	# sh          $t6, 0x1AC($a0)
	.word	0x948F01AC	# lhu         $t7, 0x1AC($a0)
	.word	0x00000000	# nop
	.word	0x31F8000E	# andi        $t8, $t7, 0xE
	.word	0x0018C842	# srl         $t9, $t8, 1
	.word	0x100000FC	# b           . + 4 + (0xFC << 2)
	.word	0xA4D90000	# sh          $t9, 0x0($a2)
	.word	0x948201AA	# lhu         $v0, 0x1AA($a0)
	.word	0x94C90000	# lhu         $t1, 0x0($a2)
	.word	0x3042FF7F	# andi        $v0, $v0, 0xFF7F
	.word	0x312A0001	# andi        $t2, $t1, 0x1
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x000A59C0	# sll         $t3, $t2, 7
	.word	0x004B1025	# or          $v0, $v0, $t3
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x100000F2	# b           . + 4 + (0xF2 << 2)
	.word	0xA48201AA	# sh          $v0, 0x1AA($a0)
	.word	0x948201AA	# lhu         $v0, 0x1AA($a0)
	.word	0x00000000	# nop
	.word	0x304C0080	# andi        $t4, $v0, 0x80
	.word	0x11800004	# beqz        $t4, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x240D0001	# addiu       $t5, $zero, 0x1
	.word	0x100000EA	# b           . + 4 + (0xEA << 2)
	.word	0xACCD0000	# sw          $t5, 0x0($a2)
	.word	0x100000E8	# b           . + 4 + (0xE8 << 2)
	.word	0xACC00000	# sw          $zero, 0x0($a2)
	.word	0x94CE0000	# lhu         $t6, 0x0($a2)
	.word	0x00000000	# nop
	.word	0x31CFFFFF	# andi        $t7, $t6, 0xFFFF
	.word	0x100000E3	# b           . + 4 + (0xE3 << 2)
	.word	0xA48F01A2	# sh          $t7, 0x1A2($a0)
	.word	0x8CC30000	# lw          $v1, 0x0($a2)
	.word	0x11000010	# beqz        $t0, . + 4 + (0x10 << 2)
	.word	0x25190001	# addiu       $t9, $t0, 0x1
	.word	0x0068001A	# div         $zero, $v1, $t0
	.word	0x0000C010	# mfhi        $t8
	.word	0x15000002	# bnez        $t0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x15010004	# bne         $t0, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x14610002	# bne         $v1, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x13000003	# beqz        $t8, . + 4 + (0x3 << 2)
	.word	0x25190001	# addiu       $t9, $t0, 0x1
	.word	0x00681821	# addu        $v1, $v1, $t0
	.word	0x25190001	# addiu       $t9, $t0, 0x1
	.word	0x03234807	# srav        $t1, $v1, $t9
	.word	0x312AFFFF	# andi        $t2, $t1, 0xFFFF
	.word	0x100000CD	# b           . + 4 + (0xCD << 2)
	.word	0xA48A01A2	# sh          $t2, 0x1A2($a0)
	.word	0x948B01A2	# lhu         $t3, 0x1A2($a0)
	.word	0x00000000	# nop
	.word	0x316CFFFF	# andi        $t4, $t3, 0xFFFF
	.word	0x100000C8	# b           . + 4 + (0xC8 << 2)
	.word	0xA4CC0000	# sh          $t4, 0x0($a2)
	.word	0x948201A2	# lhu         $v0, 0x1A2($a0)
	.word	0x250D0001	# addiu       $t5, $t0, 0x1
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x01A27004	# sllv        $t6, $v0, $t5
	.word	0x100000C1	# b           . + 4 + (0xC1 << 2)
	.word	0xACCE0000	# sw          $t6, 0x0($a2)
	jal	spu_set_reverb_regs
	.word	0x00C02021	# addu        $a0, $a2, $zero
	.word	0x100000BE	# b           . + 4 + (0xBE << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x8CCF0000	# lw          $t7, 0x0($a2)
	.word	0x94820198	# lhu         $v0, 0x198($a0)
	.word	0x31F8FFFF	# andi        $t8, $t7, 0xFFFF
	.word	0x3319FFFF	# andi        $t9, $t8, 0xFFFF
	.word	0x00591025	# or          $v0, $v0, $t9
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0xA4820198	# sh          $v0, 0x198($a0)
	.word	0x8CC90000	# lw          $t1, 0x0($a2)
	.word	0x9482019A	# lhu         $v0, 0x19A($a0)
	.word	0x00095402	# srl         $t2, $t1, 16
	.word	0x314B00FF	# andi        $t3, $t2, 0xFF
	.word	0x316CFFFF	# andi        $t4, $t3, 0xFFFF
	.word	0x004C1025	# or          $v0, $v0, $t4
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x100000AD	# b           . + 4 + (0xAD << 2)
	.word	0xA482019A	# sh          $v0, 0x19A($a0)
	.word	0x948D019A	# lhu         $t5, 0x19A($a0)
	.word	0x94980198	# lhu         $t8, 0x198($a0)
	.word	0x31AE00FF	# andi        $t6, $t5, 0xFF
	.word	0x000E7C00	# sll         $t7, $t6, 16
	.word	0x3319FFFF	# andi        $t9, $t8, 0xFFFF
	.word	0x01F94825	# or          $t1, $t7, $t9
	.word	0x100000A5	# b           . + 4 + (0xA5 << 2)
	.word	0xACC90000	# sw          $t1, 0x0($a2)
	.word	0x8CCA0000	# lw          $t2, 0x0($a2)
	.word	0x94820198	# lhu         $v0, 0x198($a0)
	.word	0x314BFFFF	# andi        $t3, $t2, 0xFFFF
	.word	0x01606027	# not         $t4, $t3
	.word	0x318DFFFF	# andi        $t5, $t4, 0xFFFF
	.word	0x004D1024	# and         $v0, $v0, $t5
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0xA4820198	# sh          $v0, 0x198($a0)
	.word	0x8CCE0000	# lw          $t6, 0x0($a2)
	.word	0x9482019A	# lhu         $v0, 0x19A($a0)
	.word	0x000EC402	# srl         $t8, $t6, 16
	.word	0x330F00FF	# andi        $t7, $t8, 0xFF
	.word	0x01E0C827	# not         $t9, $t7
	.word	0x3329FFFF	# andi        $t1, $t9, 0xFFFF
	.word	0x00491024	# and         $v0, $v0, $t1
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x10000093	# b           . + 4 + (0x93 << 2)
	.word	0xA482019A	# sh          $v0, 0x19A($a0)
	jal	spu_set_common_attr
	.word	0x00C02021	# addu        $a0, $a2, $zero
	.word	0x10000090	# b           . + 4 + (0x90 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	jal	spu_get_common_attr
	.word	0x00C02021	# addu        $a0, $a2, $zero
	.word	0x1000008C	# b           . + 4 + (0x8C << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x2401002D	# addiu       $at, $zero, 0x2D
	.word	0x10A1FF63	# beq         $a1, $at, . + 4 + (-0x9D << 2)
	.word	0x2CA1002E	# sltiu       $at, $a1, 0x2E
	.word	0x10200047	# beqz        $at, . + 4 + (0x47 << 2)
	.word	0x24010022	# addiu       $at, $zero, 0x22
	.word	0x10A1FF6D	# beq         $a1, $at, . + 4 + (-0x93 << 2)
	.word	0x2CA10023	# sltiu       $at, $a1, 0x23
	.word	0x10200023	# beqz        $at, . + 4 + (0x23 << 2)
	.word	0x24010010	# addiu       $at, $zero, 0x10
	.word	0x10A1FEBC	# beq         $a1, $at, . + 4 + (-0x144 << 2)
	.word	0x2CA10011	# sltiu       $at, $a1, 0x11
	.word	0x10200011	# beqz        $at, . + 4 + (0x11 << 2)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x10A1FEA2	# beq         $a1, $at, . + 4 + (-0x15E << 2)
	.word	0x2CA10002	# sltiu       $at, $a1, 0x2
	.word	0x10200006	# beqz        $at, . + 4 + (0x6 << 2)
	.word	0x24010002	# addiu       $at, $zero, 0x2
	.word	0x10A0FE9A	# beqz        $a1, . + 4 + (-0x166 << 2)
	.word	0x00000000	# nop
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x24010002	# addiu       $at, $zero, 0x2
	.word	0x10A1FEA5	# beq         $a1, $at, . + 4 + (-0x15B << 2)
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	jal	func_8005A950
	.word	0x24849928	# addiu       $a0, $a0, -0x66D8
	.word	0x1000006F	# b           . + 4 + (0x6F << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x24010020	# addiu       $at, $zero, 0x20
	.word	0x10A1FEBF	# beq         $a1, $at, . + 4 + (-0x141 << 2)
	.word	0x2CA10021	# sltiu       $at, $a1, 0x21
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x24010016	# addiu       $at, $zero, 0x16
	.word	0x10A1FEB1	# beq         $a1, $at, . + 4 + (-0x14F << 2)
	.word	0x00000000	# nop
	.word	0x1000FFF3	# b           . + 4 + (-0xD << 2)
	.word	0x00000000	# nop
	.word	0x24010021	# addiu       $at, $zero, 0x21
	.word	0x10A1FF43	# beq         $a1, $at, . + 4 + (-0xBD << 2)
	.word	0x00000000	# nop
	.word	0x1000FFEE	# b           . + 4 + (-0x12 << 2)
	.word	0x00000000	# nop
	.word	0x24010029	# addiu       $at, $zero, 0x29
	.word	0x10A1FEB1	# beq         $a1, $at, . + 4 + (-0x14F << 2)
	.word	0x2CA1002A	# sltiu       $at, $a1, 0x2A
	.word	0x1020000E	# beqz        $at, . + 4 + (0xE << 2)
	.word	0x24010025	# addiu       $at, $zero, 0x25
	.word	0x10A1FF58	# beq         $a1, $at, . + 4 + (-0xA8 << 2)
	.word	0x2CA10026	# sltiu       $at, $a1, 0x26
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x24010024	# addiu       $at, $zero, 0x24
	.word	0x10A1FF46	# beq         $a1, $at, . + 4 + (-0xBA << 2)
	.word	0x00000000	# nop
	.word	0x1000FFE1	# b           . + 4 + (-0x1F << 2)
	.word	0x00000000	# nop
	.word	0x24010028	# addiu       $at, $zero, 0x28
	.word	0x10A1FECE	# beq         $a1, $at, . + 4 + (-0x132 << 2)
	.word	0x00000000	# nop
	.word	0x1000FFDC	# b           . + 4 + (-0x24 << 2)
	.word	0x00000000	# nop
	.word	0x2401002B	# addiu       $at, $zero, 0x2B
	.word	0x10A1FF0A	# beq         $a1, $at, . + 4 + (-0xF6 << 2)
	.word	0x2CA1002C	# sltiu       $at, $a1, 0x2C
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x2401002A	# addiu       $at, $zero, 0x2A
	.word	0x10A1FEC5	# beq         $a1, $at, . + 4 + (-0x13B << 2)
	.word	0x00000000	# nop
	.word	0x1000FFD3	# b           . + 4 + (-0x2D << 2)
	.word	0x00000000	# nop
	.word	0x2401002C	# addiu       $at, $zero, 0x2C
	.word	0x10A1FF19	# beq         $a1, $at, . + 4 + (-0xE7 << 2)
	.word	0x00000000	# nop
	.word	0x1000FFCE	# b           . + 4 + (-0x32 << 2)
	.word	0x00000000	# nop
	.word	0x24010066	# addiu       $at, $zero, 0x66
	.word	0x10A1FF91	# beq         $a1, $at, . + 4 + (-0x6F << 2)
	.word	0x2CA10067	# sltiu       $at, $a1, 0x67
	.word	0x10200020	# beqz        $at, . + 4 + (0x20 << 2)
	.word	0x24010061	# addiu       $at, $zero, 0x61
	.word	0x10A1FF52	# beq         $a1, $at, . + 4 + (-0xAE << 2)
	.word	0x2CA10062	# sltiu       $at, $a1, 0x62
	.word	0x1020000E	# beqz        $at, . + 4 + (0xE << 2)
	.word	0x2401002F	# addiu       $at, $zero, 0x2F
	.word	0x10A1FF1A	# beq         $a1, $at, . + 4 + (-0xE6 << 2)
	.word	0x2CA10030	# sltiu       $at, $a1, 0x30
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x2401002E	# addiu       $at, $zero, 0x2E
	.word	0x10A1FF12	# beq         $a1, $at, . + 4 + (-0xEE << 2)
	.word	0x00000000	# nop
	.word	0x1000FFBD	# b           . + 4 + (-0x43 << 2)
	.word	0x00000000	# nop
	.word	0x24010060	# addiu       $at, $zero, 0x60
	.word	0x10A1FF31	# beq         $a1, $at, . + 4 + (-0xCF << 2)
	.word	0x00000000	# nop
	.word	0x1000FFB8	# b           . + 4 + (-0x48 << 2)
	.word	0x00000000	# nop
	.word	0x24010063	# addiu       $at, $zero, 0x63
	.word	0x10A1FF67	# beq         $a1, $at, . + 4 + (-0x99 << 2)
	.word	0x2CA10064	# sltiu       $at, $a1, 0x64
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x24010062	# addiu       $at, $zero, 0x62
	.word	0x10A1FF57	# beq         $a1, $at, . + 4 + (-0xA9 << 2)
	.word	0x00000000	# nop
	.word	0x1000FFAF	# b           . + 4 + (-0x51 << 2)
	.word	0x00000000	# nop
	.word	0x24010065	# addiu       $at, $zero, 0x65
	.word	0x10A1FF62	# beq         $a1, $at, . + 4 + (-0x9E << 2)
	.word	0x00000000	# nop
	.word	0x1000FFAA	# b           . + 4 + (-0x56 << 2)
	.word	0x00000000	# nop
	.word	0x2401006A	# addiu       $at, $zero, 0x6A
	.word	0x10A1FF28	# beq         $a1, $at, . + 4 + (-0xD8 << 2)
	.word	0x2CA1006B	# sltiu       $at, $a1, 0x6B
	.word	0x1020000E	# beqz        $at, . + 4 + (0xE << 2)
	.word	0x24010068	# addiu       $at, $zero, 0x68
	.word	0x10A1FF33	# beq         $a1, $at, . + 4 + (-0xCD << 2)
	.word	0x2CA10069	# sltiu       $at, $a1, 0x69
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x24010067	# addiu       $at, $zero, 0x67
	.word	0x10A1FF6D	# beq         $a1, $at, . + 4 + (-0x93 << 2)
	.word	0x00000000	# nop
	.word	0x1000FF9D	# b           . + 4 + (-0x63 << 2)
	.word	0x00000000	# nop
	.word	0x24010069	# addiu       $at, $zero, 0x69
	.word	0x10A1FF45	# beq         $a1, $at, . + 4 + (-0xBB << 2)
	.word	0x00000000	# nop
	.word	0x1000FF98	# b           . + 4 + (-0x68 << 2)
	.word	0x00000000	# nop
	.word	0x24010101	# addiu       $at, $zero, 0x101
	.word	0x10A1FF79	# beq         $a1, $at, . + 4 + (-0x87 << 2)
	.word	0x2CA10102	# sltiu       $at, $a1, 0x102
	.word	0x1020FF93	# beqz        $at, . + 4 + (-0x6D << 2)
	.word	0x24010100	# addiu       $at, $zero, 0x100
	.word	0x10A1FF71	# beq         $a1, $at, . + 4 + (-0x8F << 2)
	.word	0x00000000	# nop
	.word	0x1000FF8F	# b           . + 4 + (-0x71 << 2)
	.word	0x00000000	# nop
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0028	# addiu       $sp, $sp, 0x28
	.word	0x03E00008	# jr          $ra
	.word	0x00001021	# addu        $v0, $zero, $zero
	.end	spu_ioctl
	.set	reorder
