/*
 * SsVabOpenHead: NON_MATCHING in src/scph1000/shell/libsnd/voice.c; its words as the ROM has them (jp10).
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
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x8FA70448	# lw          $a3, 0x448($sp)
	.word	0x87A9044C	# lh          $t1, 0x44C($sp)
	.word	0x14430003	# bne         $v0, $v1, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000127	# b           . + 4 + (0x127 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0xAFA70448	# sw          $a3, 0x448($sp)
	.word	0x00602021	# addu        $a0, $v1, $zero
	jal	spu_set_transfer_pending
	.word	0xA7A9044C	# sh          $t1, 0x44C($sp)
	.word	0x87A9044C	# lh          $t1, 0x44C($sp)
	.word	0x8FA70448	# lw          $a3, 0x448($sp)
	.word	0x19200005	# blez        $t1, . + 4 + (0x5 << 2)
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	jal	spu_set_transfer_pending
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x1000011B	# b           . + 4 + (0x11B << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x1521001A	# bne         $t1, $at, . + 4 + (0x1A << 2)
	.word	0x00000000	# nop
	.word	0x3C028010	# lui         $v0, 0x8010
	.word	0x2442BAA2	# addiu       $v0, $v0, -0x455E
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x904E0000	# lbu         $t6, 0x0($v0)
	.word	0x00000000	# nop
	.word	0x15C0000B	# bnez        $t6, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x240F0001	# addiu       $t7, $zero, 0x1
	.word	0xA04F0000	# sb          $t7, 0x0($v0)
	.word	0x3C188010	# lui         $t8, 0x8010
	.word	0x8718BAA0	# lh          $t8, -0x4560($t8)
	.word	0x00046400	# sll         $t4, $a0, 16
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x27190001	# addiu       $t9, $t8, 0x1
	.word	0x000C6403	# sra         $t4, $t4, 16
	.word	0x10000006	# b           . + 4 + (0x6 << 2)
	.word	0xA439BAA0	# sh          $t9, -0x4560($at)
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x1483FFF0	# bne         $a0, $v1, . + 4 + (-0x10 << 2)
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x87AC0440	# lh          $t4, 0x440($sp)
	.word	0x00000000	# nop
	.word	0x3C0B8010	# lui         $t3, 0x8010
	.word	0x10000014	# b           . + 4 + (0x14 << 2)
	.word	0x256BBAA2	# addiu       $t3, $t3, -0x455E
	.word	0x3C0B8010	# lui         $t3, 0x8010
	.word	0x256BBAA2	# addiu       $t3, $t3, -0x455E
	.word	0x01691021	# addu        $v0, $t3, $t1
	.word	0x904D0000	# lbu         $t5, 0x0($v0)
	.word	0x00000000	# nop
	.word	0x11A00005	# beqz        $t5, . + 4 + (0x5 << 2)
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x87AC0440	# lh          $t4, 0x440($sp)
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0xA04E0000	# sb          $t6, 0x0($v0)
	.word	0x3C0F8010	# lui         $t7, 0x8010
	.word	0x85EFBAA0	# lh          $t7, -0x4560($t7)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x00096400	# sll         $t4, $t1, 16
	.word	0x25F80001	# addiu       $t8, $t7, 0x1
	.word	0xA438BAA0	# sh          $t8, -0x4560($at)
	.word	0x000C6403	# sra         $t4, $t4, 16
	.word	0x1980000D	# blez        $t4, . + 4 + (0xD << 2)
	.word	0x000C5080	# sll         $t2, $t4, 2
	.word	0x0169C821	# addu        $t9, $t3, $t1
	.word	0xA3200000	# sb          $zero, 0x0($t9)
	jal	spu_set_transfer_pending
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C0D8010	# lui         $t5, 0x8010
	.word	0x85ADBAA0	# lh          $t5, -0x4560($t5)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x25AEFFFF	# addiu       $t6, $t5, -0x1
	.word	0xA42EBAA0	# sh          $t6, -0x4560($at)
	.word	0x100000DF	# b           . + 4 + (0xDF << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x000C5080	# sll         $t2, $t4, 2
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x002A0821	# addu        $at, $at, $t2
	.word	0xAC27BAE8	# sw          $a3, -0x4518($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC27CD08	# sw          $a3, -0x32F8($at)
	.word	0x8CE20000	# lw          $v0, 0x0($a3)
	.word	0x3C035641	# lui         $v1, 0x5641
	.word	0x34634220	# ori         $v1, $v1, 0x4220
	.word	0x1043000F	# beq         $v0, $v1, . + 4 + (0xF << 2)
	.word	0x3C015641	# lui         $at, 0x5641
	.word	0x34214270	# ori         $at, $at, 0x4270
	.word	0x1041000C	# beq         $v0, $at, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x01697821	# addu        $t7, $t3, $t1
	.word	0xA1E00000	# sb          $zero, 0x0($t7)
	jal	spu_set_transfer_pending
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C188010	# lui         $t8, 0x8010
	.word	0x8718BAA0	# lh          $t8, -0x4560($t8)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x2719FFFF	# addiu       $t9, $t8, -0x1
	.word	0xA439BAA0	# sh          $t9, -0x4560($at)
	.word	0x100000C6	# b           . + 4 + (0xC6 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x10430007	# beq         $v0, $v1, . + 4 + (0x7 << 2)
	.word	0x240E0040	# addiu       $t6, $zero, 0x40
	.word	0x8CED0004	# lw          $t5, 0x4($a3)
	.word	0x00000000	# nop
	.word	0x29A10005	# slti        $at, $t5, 0x5
	.word	0x10200006	# beqz        $at, . + 4 + (0x6 << 2)
	.word	0x240F0080	# addiu       $t7, $zero, 0x80
	.word	0x240E0040	# addiu       $t6, $zero, 0x40
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0xA42EC4A0	# sh          $t6, -0x3B60($at)
	.word	0x240F0080	# addiu       $t7, $zero, 0x80
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xA42FC4A0	# sh          $t7, -0x3B60($at)
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8463C4A0	# lh          $v1, -0x3B60($v1)
	.word	0x94E20012	# lhu         $v0, 0x12($a3)
	.word	0x00000000	# nop
	.word	0x0062082B	# sltu        $at, $v1, $v0
	.word	0x1020000C	# beqz        $at, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x0169C021	# addu        $t8, $t3, $t1
	.word	0xA3000000	# sb          $zero, 0x0($t8)
	jal	spu_set_transfer_pending
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C198010	# lui         $t9, 0x8010
	.word	0x8739BAA0	# lh          $t9, -0x4560($t9)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x272DFFFF	# addiu       $t5, $t9, -0x1
	.word	0xA42DBAA0	# sh          $t5, -0x4560($at)
	.word	0x100000A6	# b           . + 4 + (0xA6 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x002A0821	# addu        $at, $at, $t2
	.word	0x24E20020	# addiu       $v0, $a3, 0x20
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x85EFC4A0	# lh          $t7, -0x3B60($t7)
	.word	0xAC22BAEC	# sw          $v0, -0x4514($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x00037100	# sll         $t6, $v1, 4
	.word	0xAC22CD0C	# sw          $v0, -0x32F4($at)
	.word	0x004E3021	# addu        $a2, $v0, $t6
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x19E00017	# blez        $t7, . + 4 + (0x17 << 2)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C42CD0C	# lw          $v0, -0x32F4($v0)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0xAC450008	# sw          $a1, 0x8($v0)
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CD0C	# lw          $t8, -0x32F4($t8)
	.word	0x00000000	# nop
	.word	0x03031021	# addu        $v0, $t8, $v1
	.word	0x90590000	# lbu         $t9, 0x0($v0)
	.word	0x00000000	# nop
	.word	0x13200002	# beqz        $t9, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x24A50001	# addiu       $a1, $a1, 0x1
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x85ADC4A0	# lh          $t5, -0x3B60($t5)
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x008D082A	# slt         $at, $a0, $t5
	.word	0x24630010	# addiu       $v1, $v1, 0x10
	.word	0x1420FFF0	# bnez        $at, . + 4 + (-0x10 << 2)
	.word	0x24420010	# addiu       $v0, $v0, 0x10
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x002A0821	# addu        $at, $at, $t2
	.word	0xAC26BAF0	# sw          $a2, -0x4510($at)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCECD08	# lw          $t6, -0x32F8($t6)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC26CD10	# sw          $a2, -0x32F0($at)
	.word	0x95CF0012	# lhu         $t7, 0x12($t6)
	.word	0x91C80016	# lbu         $t0, 0x16($t6)
	.word	0x000FC240	# sll         $t8, $t7, 9
	.word	0x00D83021	# addu        $a2, $a2, $t8
	.word	0x24070100	# addiu       $a3, $zero, 0x100
	.word	0x0104082B	# sltu        $at, $t0, $a0
	.word	0x14200012	# bnez        $at, . + 4 + (0x12 << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFCD08	# lw          $t7, -0x32F8($t7)
	.word	0x94C20000	# lhu         $v0, 0x0($a2)
	.word	0x8DF80004	# lw          $t8, 0x4($t7)
	.word	0x0004C880	# sll         $t9, $a0, 2
	.word	0x27AD0448	# addiu       $t5, $sp, 0x448
	.word	0x2B010005	# slti        $at, $t8, 0x5
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x032D1821	# addu        $v1, $t9, $t5
	.word	0x00027080	# sll         $t6, $v0, 2
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0xAC6EFBE8	# sw          $t6, -0x418($v1)
	.word	0x0002C8C0	# sll         $t9, $v0, 3
	.word	0xAC79FBE8	# sw          $t9, -0x418($v1)
	.word	0x8C6DFBE8	# lw          $t5, -0x418($v1)
	.word	0x00000000	# nop
	.word	0x00AD2821	# addu        $a1, $a1, $t5
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x1487FFEA	# bne         $a0, $a3, . + 4 + (-0x16 << 2)
	.word	0x24C60002	# addiu       $a2, $a2, 0x2
	.word	0xAFA50028	# sw          $a1, 0x28($sp)
	.word	0xA3A80438	# sb          $t0, 0x438($sp)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA7A9044C	# sh          $t1, 0x44C($sp)
	.word	0x002A0821	# addu        $at, $at, $t2
	.word	0xAC26BAA4	# sw          $a2, -0x455C($at)
	.word	0xAFAA0020	# sw          $t2, 0x20($sp)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	jal	SpuMalloc
	.word	0xA7AC0440	# sh          $t4, 0x440($sp)
	.word	0x8FA50028	# lw          $a1, 0x28($sp)
	.word	0x93A80438	# lbu         $t0, 0x438($sp)
	.word	0x87A9044C	# lh          $t1, 0x44C($sp)
	.word	0x8FAA0020	# lw          $t2, 0x20($sp)
	.word	0x3C0B8010	# lui         $t3, 0x8010
	.word	0x87AC0440	# lh          $t4, 0x440($sp)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x1441000C	# bne         $v0, $at, . + 4 + (0xC << 2)
	.word	0x256BBAA2	# addiu       $t3, $t3, -0x455E
	.word	0x01697821	# addu        $t7, $t3, $t1
	.word	0xA1E00000	# sb          $zero, 0x0($t7)
	jal	spu_set_transfer_pending
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C188010	# lui         $t8, 0x8010
	.word	0x8718BAA0	# lh          $t8, -0x4560($t8)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x270EFFFF	# addiu       $t6, $t8, -0x1
	.word	0xA42EBAA0	# sh          $t6, -0x4560($at)
	.word	0x10000042	# b           . + 4 + (0x42 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C010008	# lui         $at, 0x8
	.word	0x34210001	# ori         $at, $at, 0x1
	.word	0x0045C821	# addu        $t9, $v0, $a1
	.word	0x0321082B	# sltu        $at, $t9, $at
	.word	0x1420000C	# bnez        $at, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x01696821	# addu        $t5, $t3, $t1
	.word	0xA1A00000	# sb          $zero, 0x0($t5)
	jal	spu_set_transfer_pending
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C0F8010	# lui         $t7, 0x8010
	.word	0x85EFBAA0	# lh          $t7, -0x4560($t7)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x25F8FFFF	# addiu       $t8, $t7, -0x1
	.word	0xA438BAA0	# sh          $t8, -0x4560($at)
	.word	0x10000031	# b           . + 4 + (0x31 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x002A0821	# addu        $at, $at, $t2
	.word	0xAC22BAF4	# sw          $v0, -0x450C($at)
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x27A30448	# addiu       $v1, $sp, 0x448
	.word	0x8C6EFBE8	# lw          $t6, -0x418($v1)
	.word	0x04810004	# bgez        $a0, . + 4 + (0x4 << 2)
	.word	0x30990001	# andi        $t9, $a0, 0x1
	.word	0x13200002	# beqz        $t9, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x2739FFFE	# addiu       $t9, $t9, -0x2
	.word	0x1720000D	# bnez        $t9, . + 4 + (0xD << 2)
	.word	0x00AE2821	# addu        $a1, $a1, $t6
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18CD0C	# lw          $t8, -0x32F4($t8)
	.word	0x00456821	# addu        $t5, $v0, $a1
	.word	0x04810002	# bgez        $a0, . + 4 + (0x2 << 2)
	.word	0x00800821	# addu        $at, $a0, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00017043	# sra         $t6, $at, 1
	.word	0x000EC900	# sll         $t9, $t6, 4
	.word	0x000D78C2	# srl         $t7, $t5, 3
	.word	0x03196821	# addu        $t5, $t8, $t9
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0xA5AF000C	# sh          $t7, 0xC($t5)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39CD0C	# lw          $t9, -0x32F4($t9)
	.word	0x00457021	# addu        $t6, $v0, $a1
	.word	0x04810002	# bgez        $a0, . + 4 + (0x2 << 2)
	.word	0x00800821	# addu        $at, $a0, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00017843	# sra         $t7, $at, 1
	.word	0x000F6900	# sll         $t5, $t7, 4
	.word	0x000EC0C2	# srl         $t8, $t6, 3
	.word	0x032D7021	# addu        $t6, $t9, $t5
	.word	0xA5D8000E	# sh          $t8, 0xE($t6)
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x0104082B	# sltu        $at, $t0, $a0
	.word	0x1020FFDE	# beqz        $at, . + 4 + (-0x22 << 2)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x002A0821	# addu        $at, $at, $t2
	.word	0xAC25BAF8	# sw          $a1, -0x4508($at)
	.word	0x240F0002	# addiu       $t7, $zero, 0x2
	.word	0x016CC821	# addu        $t9, $t3, $t4
	.word	0xA32F0000	# sb          $t7, 0x0($t9)
	.word	0x01801021	# addu        $v0, $t4, $zero
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0448	# addiu       $sp, $sp, 0x448
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	SsVabOpenHead
	.set	reorder
