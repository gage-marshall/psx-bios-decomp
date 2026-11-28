/*
 * SsVabOpenHead: NON_MATCHING in src/shell/libsnd/voice.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SsVabOpenHead 2
SsVabOpenHead:
	.frame	$sp, 0, $31
	.word	0x27BDFBB8	# addiu       $sp, $sp, -0x448
	.word	0x00054C00	# sll         $t1, $a1, 16
	.word	0x00094C03	# sra         $t1, $t1, 16
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x00803821	# addu        $a3, $a0, $zero
	.word	0xAFA70448	# sw          $a3, 0x448($sp)
	jal	spu_transfer_pending
	.word	0xA7A9044C	# sh          $t1, 0x44C($sp)
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x8FA70448	# lw          $a3, 0x448($sp)
	.word	0x87A9044C	# lh          $t1, 0x44C($sp)
	.word	0x14450003	# bne         $v0, $a1, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x1000012B	# b           . + 4 + (0x12B << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0xAFA70448	# sw          $a3, 0x448($sp)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	jal	spu_set_transfer_pending
	.word	0xA7A9044C	# sh          $t1, 0x44C($sp)
	.word	0x87A9044C	# lh          $t1, 0x44C($sp)
	.word	0x8FA70448	# lw          $a3, 0x448($sp)
	.word	0x19200005	# blez        $t1, . + 4 + (0x5 << 2)
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	jal	spu_set_transfer_pending
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x1000011F	# b           . + 4 + (0x11F << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x1521001A	# bne         $t1, $at, . + 4 + (0x1A << 2)
	.word	0x00000000	# nop
	.word	0x3C02800E	# lui         $v0, 0x800E
	.word	0x2442EDF2	# addiu       $v0, $v0, -0x120E
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x904E0000	# lbu         $t6, 0x0($v0)
	.word	0x00000000	# nop
	.word	0x15C0000B	# bnez        $t6, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x240F0001	# addiu       $t7, $zero, 0x1
	.word	0xA04F0000	# sb          $t7, 0x0($v0)
	.word	0x3C18800E	# lui         $t8, 0x800E
	.word	0x8718EDF0	# lh          $t8, -0x1210($t8)
	.word	0x00035400	# sll         $t2, $v1, 16
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x27190001	# addiu       $t9, $t8, 0x1
	.word	0x000A5403	# sra         $t2, $t2, 16
	.word	0x10000006	# b           . + 4 + (0x6 << 2)
	.word	0xA439EDF0	# sh          $t9, -0x1210($at)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x1465FFF0	# bne         $v1, $a1, . + 4 + (-0x10 << 2)
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x87AA0440	# lh          $t2, 0x440($sp)
	.word	0x00000000	# nop
	.word	0x3C0B800E	# lui         $t3, 0x800E
	.word	0x10000014	# b           . + 4 + (0x14 << 2)
	.word	0x256BEDF2	# addiu       $t3, $t3, -0x120E
	.word	0x3C0B800E	# lui         $t3, 0x800E
	.word	0x256BEDF2	# addiu       $t3, $t3, -0x120E
	.word	0x01691021	# addu        $v0, $t3, $t1
	.word	0x904C0000	# lbu         $t4, 0x0($v0)
	.word	0x00000000	# nop
	.word	0x11800005	# beqz        $t4, . + 4 + (0x5 << 2)
	.word	0x240D0001	# addiu       $t5, $zero, 0x1
	.word	0x87AA0440	# lh          $t2, 0x440($sp)
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x240D0001	# addiu       $t5, $zero, 0x1
	.word	0xA04D0000	# sb          $t5, 0x0($v0)
	.word	0x3C0E800E	# lui         $t6, 0x800E
	.word	0x85CEEDF0	# lh          $t6, -0x1210($t6)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x00095400	# sll         $t2, $t1, 16
	.word	0x25CF0001	# addiu       $t7, $t6, 0x1
	.word	0xA42FEDF0	# sh          $t7, -0x1210($at)
	.word	0x000A5403	# sra         $t2, $t2, 16
	.word	0x1940000D	# blez        $t2, . + 4 + (0xD << 2)
	.word	0x000A6880	# sll         $t5, $t2, 2
	.word	0x0169C021	# addu        $t8, $t3, $t1
	.word	0xA3000000	# sb          $zero, 0x0($t8)
	jal	spu_set_transfer_pending
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C19800E	# lui         $t9, 0x800E
	.word	0x8739EDF0	# lh          $t9, -0x1210($t9)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x272CFFFF	# addiu       $t4, $t9, -0x1
	.word	0xA42CEDF0	# sh          $t4, -0x1210($at)
	.word	0x100000E3	# b           . + 4 + (0xE3 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x000A6880	# sll         $t5, $t2, 2
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x002D0821	# addu        $at, $at, $t5
	.word	0xAC27EE38	# sw          $a3, -0x11C8($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC279F38	# sw          $a3, -0x60C8($at)
	.word	0x8CE20000	# lw          $v0, 0x0($a3)
	.word	0x3C035641	# lui         $v1, 0x5641
	.word	0x34634220	# ori         $v1, $v1, 0x4220
	.word	0x1043000F	# beq         $v0, $v1, . + 4 + (0xF << 2)
	.word	0x3C015641	# lui         $at, 0x5641
	.word	0x34214270	# ori         $at, $at, 0x4270
	.word	0x1041000C	# beq         $v0, $at, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x01697021	# addu        $t6, $t3, $t1
	.word	0xA1C00000	# sb          $zero, 0x0($t6)
	jal	spu_set_transfer_pending
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C0F800E	# lui         $t7, 0x800E
	.word	0x85EFEDF0	# lh          $t7, -0x1210($t7)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x25F8FFFF	# addiu       $t8, $t7, -0x1
	.word	0xA438EDF0	# sh          $t8, -0x1210($at)
	.word	0x100000CA	# b           . + 4 + (0xCA << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x10430007	# beq         $v0, $v1, . + 4 + (0x7 << 2)
	.word	0x240C0040	# addiu       $t4, $zero, 0x40
	.word	0x8CF90004	# lw          $t9, 0x4($a3)
	.word	0x00000000	# nop
	.word	0x2B210005	# slti        $at, $t9, 0x5
	.word	0x10200006	# beqz        $at, . + 4 + (0x6 << 2)
	.word	0x240D0080	# addiu       $t5, $zero, 0x80
	.word	0x240C0040	# addiu       $t4, $zero, 0x40
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0xA42C9630	# sh          $t4, -0x69D0($at)
	.word	0x240D0080	# addiu       $t5, $zero, 0x80
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xA42D9630	# sh          $t5, -0x69D0($at)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x84849630	# lh          $a0, -0x69D0($a0)
	.word	0x94E20012	# lhu         $v0, 0x12($a3)
	.word	0x00000000	# nop
	.word	0x0082082B	# sltu        $at, $a0, $v0
	.word	0x1020000D	# beqz        $at, . + 4 + (0xD << 2)
	.word	0x000AC880	# sll         $t9, $t2, 2
	.word	0x01697021	# addu        $t6, $t3, $t1
	.word	0xA1C00000	# sb          $zero, 0x0($t6)
	jal	spu_set_transfer_pending
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C0F800E	# lui         $t7, 0x800E
	.word	0x85EFEDF0	# lh          $t7, -0x1210($t7)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x25F8FFFF	# addiu       $t8, $t7, -0x1
	.word	0xA438EDF0	# sh          $t8, -0x1210($at)
	.word	0x100000AA	# b           . + 4 + (0xAA << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x000AC880	# sll         $t9, $t2, 2
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x00390821	# addu        $at, $at, $t9
	.word	0x24E20020	# addiu       $v0, $a3, 0x20
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x85AD9630	# lh          $t5, -0x69D0($t5)
	.word	0xAC22EE3C	# sw          $v0, -0x11C4($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x00046100	# sll         $t4, $a0, 4
	.word	0xAC229F3C	# sw          $v0, -0x60C4($at)
	.word	0x004C3021	# addu        $a2, $v0, $t4
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x19A00016	# blez        $t5, . + 4 + (0x16 << 2)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C429F3C	# lw          $v0, -0x60C4($v0)
	.word	0x00000000	# nop
	.word	0xAC450008	# sw          $a1, 0x8($v0)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE9F3C	# lw          $t6, -0x60C4($t6)
	.word	0x00037900	# sll         $t7, $v1, 4
	.word	0x01CF1021	# addu        $v0, $t6, $t7
	.word	0x90580000	# lbu         $t8, 0x0($v0)
	.word	0x00000000	# nop
	.word	0x13000002	# beqz        $t8, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x24A50001	# addiu       $a1, $a1, 0x1
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x87399630	# lh          $t9, -0x69D0($t9)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x0079082A	# slt         $at, $v1, $t9
	.word	0x1420FFF1	# bnez        $at, . + 4 + (-0xF << 2)
	.word	0x24420010	# addiu       $v0, $v0, 0x10
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x000A6080	# sll         $t4, $t2, 2
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x002C0821	# addu        $at, $at, $t4
	.word	0xAC26EE40	# sw          $a2, -0x11C0($at)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DAD9F38	# lw          $t5, -0x60C8($t5)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC269F40	# sw          $a2, -0x60C0($at)
	.word	0x95AE0012	# lhu         $t6, 0x12($t5)
	.word	0x91A80016	# lbu         $t0, 0x16($t5)
	.word	0x000E7A40	# sll         $t7, $t6, 9
	.word	0x00CF3021	# addu        $a2, $a2, $t7
	.word	0x24070100	# addiu       $a3, $zero, 0x100
	.word	0x0103082B	# sltu        $at, $t0, $v1
	.word	0x14200012	# bnez        $at, . + 4 + (0x12 << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8C9F38	# lw          $t4, -0x60C8($t4)
	.word	0x94C20000	# lhu         $v0, 0x0($a2)
	.word	0x8D8E0004	# lw          $t6, 0x4($t4)
	.word	0x0003C080	# sll         $t8, $v1, 2
	.word	0x27B90448	# addiu       $t9, $sp, 0x448
	.word	0x29C10005	# slti        $at, $t6, 0x5
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x03192021	# addu        $a0, $t8, $t9
	.word	0x00027880	# sll         $t7, $v0, 2
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0xAC8FFBE8	# sw          $t7, -0x418($a0)
	.word	0x000268C0	# sll         $t5, $v0, 3
	.word	0xAC8DFBE8	# sw          $t5, -0x418($a0)
	.word	0x8C98FBE8	# lw          $t8, -0x418($a0)
	.word	0x00000000	# nop
	.word	0x00B82821	# addu        $a1, $a1, $t8
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x1467FFEA	# bne         $v1, $a3, . + 4 + (-0x16 << 2)
	.word	0x24C60002	# addiu       $a2, $a2, 0x2
	.word	0xAFA50028	# sw          $a1, 0x28($sp)
	.word	0x000AC880	# sll         $t9, $t2, 2
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xA3A80438	# sb          $t0, 0x438($sp)
	.word	0x00390821	# addu        $at, $at, $t9
	.word	0xAC26EDF4	# sw          $a2, -0x120C($at)
	.word	0xA7A9044C	# sh          $t1, 0x44C($sp)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	jal	SpuMalloc
	.word	0xA7AA0440	# sh          $t2, 0x440($sp)
	.word	0x8FA50028	# lw          $a1, 0x28($sp)
	.word	0x93A80438	# lbu         $t0, 0x438($sp)
	.word	0x87A9044C	# lh          $t1, 0x44C($sp)
	.word	0x87AA0440	# lh          $t2, 0x440($sp)
	.word	0x3C0B800E	# lui         $t3, 0x800E
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x1441000C	# bne         $v0, $at, . + 4 + (0xC << 2)
	.word	0x256BEDF2	# addiu       $t3, $t3, -0x120E
	.word	0x01696021	# addu        $t4, $t3, $t1
	.word	0xA1800000	# sb          $zero, 0x0($t4)
	jal	spu_set_transfer_pending
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C0E800E	# lui         $t6, 0x800E
	.word	0x85CEEDF0	# lh          $t6, -0x1210($t6)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x25CFFFFF	# addiu       $t7, $t6, -0x1
	.word	0xA42FEDF0	# sh          $t7, -0x1210($at)
	.word	0x10000046	# b           . + 4 + (0x46 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C010008	# lui         $at, 0x8
	.word	0x34210001	# ori         $at, $at, 0x1
	.word	0x00456821	# addu        $t5, $v0, $a1
	.word	0x01A1082B	# sltu        $at, $t5, $at
	.word	0x1420000D	# bnez        $at, . + 4 + (0xD << 2)
	.word	0x000A7080	# sll         $t6, $t2, 2
	.word	0x0169C021	# addu        $t8, $t3, $t1
	.word	0xA3000000	# sb          $zero, 0x0($t8)
	jal	spu_set_transfer_pending
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C19800E	# lui         $t9, 0x800E
	.word	0x8739EDF0	# lh          $t9, -0x1210($t9)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x272CFFFF	# addiu       $t4, $t9, -0x1
	.word	0xA42CEDF0	# sh          $t4, -0x1210($at)
	.word	0x10000035	# b           . + 4 + (0x35 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x000A7080	# sll         $t6, $t2, 2
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x002E0821	# addu        $at, $at, $t6
	.word	0xAC22EE44	# sw          $v0, -0x11BC($at)
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x27A40448	# addiu       $a0, $sp, 0x448
	.word	0x8C8FFBE8	# lw          $t7, -0x418($a0)
	.word	0x00000000	# nop
	.word	0x00AF2821	# addu        $a1, $a1, $t7
	.word	0x04610004	# bgez        $v1, . + 4 + (0x4 << 2)
	.word	0x306D0001	# andi        $t5, $v1, 0x1
	.word	0x11A00002	# beqz        $t5, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x25ADFFFE	# addiu       $t5, $t5, -0x2
	.word	0x15A0000D	# bnez        $t5, . + 4 + (0xD << 2)
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8C9F3C	# lw          $t4, -0x60C4($t4)
	.word	0x0045C021	# addu        $t8, $v0, $a1
	.word	0x0018C8C2	# srl         $t9, $t8, 3
	.word	0x04610002	# bgez        $v1, . + 4 + (0x2 << 2)
	.word	0x00600821	# addu        $at, $v1, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00017043	# sra         $t6, $at, 1
	.word	0x000E7900	# sll         $t7, $t6, 4
	.word	0x018F6821	# addu        $t5, $t4, $t7
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0xA5B9000C	# sh          $t9, 0xC($t5)
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8C9F3C	# lw          $t4, -0x60C4($t4)
	.word	0x0045C021	# addu        $t8, $v0, $a1
	.word	0x001870C2	# srl         $t6, $t8, 3
	.word	0x04610002	# bgez        $v1, . + 4 + (0x2 << 2)
	.word	0x00600821	# addu        $at, $v1, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00017843	# sra         $t7, $at, 1
	.word	0x000FC900	# sll         $t9, $t7, 4
	.word	0x01996821	# addu        $t5, $t4, $t9
	.word	0xA5AE000E	# sh          $t6, 0xE($t5)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x0103082B	# sltu        $at, $t0, $v1
	.word	0x1020FFDC	# beqz        $at, . + 4 + (-0x24 << 2)
	.word	0x24840004	# addiu       $a0, $a0, 0x4
	.word	0x000AC080	# sll         $t8, $t2, 2
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x00380821	# addu        $at, $at, $t8
	.word	0xAC25EE48	# sw          $a1, -0x11B8($at)
	.word	0x240F0002	# addiu       $t7, $zero, 0x2
	.word	0x016A6021	# addu        $t4, $t3, $t2
	.word	0xA18F0000	# sb          $t7, 0x0($t4)
	.word	0x01401021	# addu        $v0, $t2, $zero
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0448	# addiu       $sp, $sp, 0x448
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	SsVabOpenHead
	.set	reorder
