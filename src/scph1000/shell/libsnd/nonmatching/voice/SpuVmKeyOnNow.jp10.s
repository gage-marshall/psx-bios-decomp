/*
 * SpuVmKeyOnNow: NON_MATCHING in src/scph1000/shell/libsnd/voice.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SpuVmKeyOnNow 2
SpuVmKeyOnNow:
	.frame	$sp, 0, $31
	.word	0x3C0E8010	# lui         $t6, 0x8010
	.word	0x81CEBAC8	# lb          $t6, -0x4538($t6)
	.word	0x3C188010	# lui         $t8, 0x8010
	.word	0x2718B998	# addiu       $t8, $t8, -0x4668
	.word	0x000E78C0	# sll         $t7, $t6, 3
	.word	0xAFA40000	# sw          $a0, 0x0($sp)
	.word	0x01F81821	# addu        $v1, $t7, $t8
	.word	0x94790002	# lhu         $t9, 0x2($v1)
	.word	0x3C048010	# lui         $a0, 0x8010
	.word	0x8084BACC	# lb          $a0, -0x4534($a0)
	.word	0x00194B80	# sll         $t1, $t9, 14
	.word	0x01394823	# subu        $t1, $t1, $t9
	.word	0x01240019	# multu       $t1, $a0
	.word	0x24013F01	# addiu       $at, $zero, 0x3F01
	.word	0x946A0004	# lhu         $t2, 0x4($v1)
	.word	0x3C078010	# lui         $a3, 0x8010
	.word	0x000A5B80	# sll         $t3, $t2, 14
	.word	0x016A5823	# subu        $t3, $t3, $t2
	.word	0x80E7BAD2	# lb          $a3, -0x452E($a3)
	.word	0x3C088010	# lui         $t0, 0x8010
	.word	0x9108BAD7	# lbu         $t0, -0x4529($t0)
	.word	0x30A5FFFF	# andi        $a1, $a1, 0xFFFF
	.word	0x00001012	# mflo        $v0
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x0041001B	# divu        $zero, $v0, $at
	.word	0x00001012	# mflo        $v0
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x01640019	# multu       $t3, $a0
	.word	0x00003012	# mflo        $a2
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00C1001B	# divu        $zero, $a2, $at
	.word	0x2401007F	# addiu       $at, $zero, 0x7F
	.word	0x00003012	# mflo        $a2
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00470019	# multu       $v0, $a3
	.word	0x00001012	# mflo        $v0
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x0041001B	# divu        $zero, $v0, $at
	.word	0x00001012	# mflo        $v0
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00C70019	# multu       $a2, $a3
	.word	0x00003012	# mflo        $a2
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00C1001B	# divu        $zero, $a2, $at
	.word	0x2D010040	# sltiu       $at, $t0, 0x40
	.word	0x00003012	# mflo        $a2
	.word	0x10200008	# beqz        $at, . + 4 + (0x8 << 2)
	.word	0x240C007F	# addiu       $t4, $zero, 0x7F
	.word	0x00C80019	# multu       $a2, $t0
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x00002012	# mflo        $a0
	.word	0x00042182	# srl         $a0, $a0, 6
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x240C007F	# addiu       $t4, $zero, 0x7F
	.word	0x01886823	# subu        $t5, $t4, $t0
	.word	0x004D0019	# multu       $v0, $t5
	.word	0x00C02021	# addu        $a0, $a2, $zero
	.word	0x00001812	# mflo        $v1
	.word	0x00031982	# srl         $v1, $v1, 6
	.word	0x00000000	# nop
	.word	0x3C028010	# lui         $v0, 0x8010
	.word	0x9042BAD3	# lbu         $v0, -0x452D($v0)
	.word	0x00000000	# nop
	.word	0x2C410040	# sltiu       $at, $v0, 0x40
	.word	0x10200007	# beqz        $at, . + 4 + (0x7 << 2)
	.word	0x240E007F	# addiu       $t6, $zero, 0x7F
	.word	0x00820019	# multu       $a0, $v0
	.word	0x00002012	# mflo        $a0
	.word	0x00042182	# srl         $a0, $a0, 6
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x240E007F	# addiu       $t6, $zero, 0x7F
	.word	0x01C27823	# subu        $t7, $t6, $v0
	.word	0x006F0019	# multu       $v1, $t7
	.word	0x00001812	# mflo        $v1
	.word	0x00031982	# srl         $v1, $v1, 6
	.word	0x00000000	# nop
	.word	0x3C028010	# lui         $v0, 0x8010
	.word	0x9042BACD	# lbu         $v0, -0x4533($v0)
	.word	0x00000000	# nop
	.word	0x2C410040	# sltiu       $at, $v0, 0x40
	.word	0x10200007	# beqz        $at, . + 4 + (0x7 << 2)
	.word	0x2418007F	# addiu       $t8, $zero, 0x7F
	.word	0x00820019	# multu       $a0, $v0
	.word	0x00002012	# mflo        $a0
	.word	0x00042182	# srl         $a0, $a0, 6
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x2418007F	# addiu       $t8, $zero, 0x7F
	.word	0x0302C823	# subu        $t9, $t8, $v0
	.word	0x00790019	# multu       $v1, $t9
	.word	0x00001812	# mflo        $v1
	.word	0x00031982	# srl         $v1, $v1, 6
	.word	0x00000000	# nop
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8529C4A8	# lh          $t1, -0x3B58($t1)
	.word	0x24080001	# addiu       $t0, $zero, 0x1
	.word	0x15280006	# bne         $t1, $t0, . + 4 + (0x6 << 2)
	.word	0x0064082B	# sltu        $at, $v1, $a0
	.word	0x10200003	# beqz        $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00801821	# addu        $v1, $a0, $zero
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x00630019	# multu       $v1, $v1
	.word	0x24013FFF	# addiu       $at, $zero, 0x3FFF
	.word	0x3C028010	# lui         $v0, 0x8010
	.word	0x8442BAE0	# lh          $v0, -0x4520($v0)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x000238C0	# sll         $a3, $v0, 3
	.word	0x8D4AC4A4	# lw          $t2, -0x3B5C($t2)
	.word	0x30E7FFFF	# andi        $a3, $a3, 0xFFFF
	.word	0x00073840	# sll         $a3, $a3, 1
	.word	0x01475821	# addu        $t3, $t2, $a3
	.word	0xA5650004	# sh          $a1, 0x4($t3)
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x00001812	# mflo        $v1
	.word	0x8D8CC4A4	# lw          $t4, -0x3B5C($t4)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x0061001B	# divu        $zero, $v1, $at
	.word	0x01876821	# addu        $t5, $t4, $a3
	.word	0x0002C080	# sll         $t8, $v0, 2
	.word	0x3C198010	# lui         $t9, 0x8010
	.word	0x0302C023	# subu        $t8, $t8, $v0
	.word	0x0018C0C0	# sll         $t8, $t8, 3
	.word	0x2739B758	# addiu       $t9, $t9, -0x48A8
	.word	0x03193021	# addu        $a2, $t8, $t9
	.word	0x00001812	# mflo        $v1
	.word	0xA5A30000	# sh          $v1, 0x0($t5)
	.word	0x8DCEC4A4	# lw          $t6, -0x3B5C($t6)
	.word	0x00840019	# multu       $a0, $a0
	.word	0x01C77821	# addu        $t7, $t6, $a3
	.word	0x00002012	# mflo        $a0
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x0081001B	# divu        $zero, $a0, $at
	.word	0x28410010	# slti        $at, $v0, 0x10
	.word	0x00002012	# mflo        $a0
	.word	0xA5E40002	# sh          $a0, 0x2($t7)
	.word	0xA4C50004	# sh          $a1, 0x4($a2)
	.word	0x10200006	# beqz        $at, . + 4 + (0x6 << 2)
	.word	0xA0C80017	# sb          $t0, 0x17($a2)
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0x00491804	# sllv        $v1, $t1, $v0
	.word	0x3063FFFF	# andi        $v1, $v1, 0xFFFF
	.word	0x10000006	# b           . + 4 + (0x6 << 2)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x244A0010	# addiu       $t2, $v0, 0x10
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0x014B2004	# sllv        $a0, $t3, $t2
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3084FFFF	# andi        $a0, $a0, 0xFFFF
	.word	0x3C0C8010	# lui         $t4, 0x8010
	.word	0x818CBADD	# lb          $t4, -0x4523($t4)
	.word	0x00000000	# nop
	.word	0x318D0004	# andi        $t5, $t4, 0x4
	.word	0x11A0000C	# beqz        $t5, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x95CECD24	# lhu         $t6, -0x32DC($t6)
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x9718CD26	# lhu         $t8, -0x32DA($t8)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x01C37825	# or          $t7, $t6, $v1
	.word	0xA42FCD24	# sh          $t7, -0x32DC($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x0304C825	# or          $t9, $t8, $a0
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0xA439CD26	# sh          $t9, -0x32DA($at)
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x9529CD24	# lhu         $t1, -0x32DC($t1)
	.word	0x00605827	# not         $t3, $v1
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x958CCD26	# lhu         $t4, -0x32DA($t4)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x012B5024	# and         $t2, $t1, $t3
	.word	0xA42ACD24	# sh          $t2, -0x32DC($at)
	.word	0x00806827	# not         $t5, $a0
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x018D7024	# and         $t6, $t4, $t5
	.word	0xA42ECD26	# sh          $t6, -0x32DA($at)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x95EFCD1C	# lhu         $t7, -0x32E4($t7)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x9739CD1E	# lhu         $t9, -0x32E2($t9)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x01E3C025	# or          $t8, $t7, $v1
	.word	0xA438CD1C	# sh          $t8, -0x32E4($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x03244825	# or          $t1, $t9, $a0
	.word	0x03E00008	# jr          $ra
	.word	0xA429CD1E	# sh          $t1, -0x32E2($at)
	.end	SpuVmKeyOnNow
	.set	reorder
