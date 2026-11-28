/*
 * SpuVmKeyOn: NON_MATCHING in src/scph1000/shell/libsnd/voice.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SpuVmKeyOn 2
SpuVmKeyOn:
	.frame	$sp, 0, $31
	.word	0x27BDFFE0	# addiu       $sp, $sp, -0x20
	.word	0xAFA40020	# sw          $a0, 0x20($sp)
	.word	0xAFA50024	# sw          $a1, 0x24($sp)
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x87A50024	# lh          $a1, 0x24($sp)
	.word	0x87A40020	# lh          $a0, 0x20($sp)
	.word	0xAFA60028	# sw          $a2, 0x28($sp)
	jal	SpuVmVSetUp
	.word	0xAFA7002C	# sw          $a3, 0x2C($sp)
	.word	0x87A50028	# lh          $a1, 0x28($sp)
	.word	0x10400003	# beqz        $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000083	# b           . + 4 + (0x83 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x87AF002C	# lh          $t7, 0x2C($sp)
	.word	0x87B80030	# lh          $t8, 0x30($sp)
	.word	0x240E0020	# addiu       $t6, $zero, 0x20
	.word	0x87A20034	# lh          $v0, 0x34($sp)
	.word	0x87A30038	# lh          $v1, 0x38($sp)
	.word	0xA02EBAC8	# sb          $t6, -0x4538($at)
	.word	0xA02FBACA	# sb          $t7, -0x4536($at)
	.word	0xA038BACB	# sb          $t8, -0x4535($at)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x14430006	# bne         $v0, $v1, . + 4 + (0x6 << 2)
	.word	0xA025BAD5	# sb          $a1, -0x452B($at)
	.word	0x24190040	# addiu       $t9, $zero, 0x40
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA039BACD	# sb          $t9, -0x4533($at)
	.word	0x10000028	# b           . + 4 + (0x28 << 2)
	.word	0xA022BACC	# sb          $v0, -0x4534($at)
	.word	0x0062082A	# slt         $at, $v1, $v0
	.word	0x10200013	# beqz        $at, . + 4 + (0x13 << 2)
	.word	0x00025180	# sll         $t2, $v0, 6
	.word	0x00034180	# sll         $t0, $v1, 6
	.word	0x0102001A	# div         $zero, $t0, $v0
	.word	0x14400002	# bnez        $v0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x15010002	# bne         $t0, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA022BACC	# sb          $v0, -0x4534($at)
	.word	0x00004812	# mflo        $t1
	.word	0xA029BACD	# sb          $t1, -0x4533($at)
	.word	0x10000014	# b           . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	.word	0x00025180	# sll         $t2, $v0, 6
	.word	0x0143001A	# div         $zero, $t2, $v1
	.word	0x240E007F	# addiu       $t6, $zero, 0x7F
	.word	0x14600002	# bnez        $v1, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14610004	# bne         $v1, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x15410002	# bne         $t2, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA023BACC	# sb          $v1, -0x4534($at)
	.word	0x00005812	# mflo        $t3
	.word	0x000B6600	# sll         $t4, $t3, 24
	.word	0x000C6E03	# sra         $t5, $t4, 24
	.word	0x01CD7823	# subu        $t7, $t6, $t5
	.word	0xA02FBACD	# sb          $t7, -0x4533($at)
	.word	0x3C188010	# lui         $t8, 0x8010
	.word	0x8318BACF	# lb          $t8, -0x4531($t8)
	.word	0x00054600	# sll         $t0, $a1, 24
	.word	0x00084E03	# sra         $t1, $t0, 24
	.word	0x0018C900	# sll         $t9, $t8, 4
	.word	0x03295021	# addu        $t2, $t9, $t1
	.word	0x000A5C00	# sll         $t3, $t2, 16
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADCD10	# lw          $t5, -0x32F0($t5)
	.word	0x000B6403	# sra         $t4, $t3, 16
	.word	0x000C7140	# sll         $t6, $t4, 5
	.word	0x01AE1021	# addu        $v0, $t5, $t6
	.word	0x904F0000	# lbu         $t7, 0x0($v0)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA02FBAD8	# sb          $t7, -0x4528($at)
	.word	0x84440016	# lh          $a0, 0x16($v0)
	.word	0x00000000	# nop
	.word	0x14800004	# bnez        $a0, . + 4 + (0x4 << 2)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA424BADE	# sh          $a0, -0x4522($at)
	.word	0x10000035	# b           . + 4 + (0x35 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C018010	# lui         $at, 0x8010
	jal	SpuVmAlloc
	.word	0xA424BADE	# sh          $a0, -0x4522($at)
	.word	0x3C188010	# lui         $t8, 0x8010
	.word	0x8318B750	# lb          $t8, -0x48B0($t8)
	.word	0x00024400	# sll         $t0, $v0, 16
	.word	0x0008CC03	# sra         $t9, $t0, 16
	.word	0x87A50028	# lh          $a1, 0x28($sp)
	.word	0x00021C00	# sll         $v1, $v0, 16
	.word	0x17190003	# bne         $t8, $t9, . + 4 + (0x3 << 2)
	.word	0x00031C03	# sra         $v1, $v1, 16
	.word	0x10000028	# b           . + 4 + (0x28 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x00034880	# sll         $t1, $v1, 2
	.word	0x01234823	# subu        $t1, $t1, $v1
	.word	0x3C0A8010	# lui         $t2, 0x8010
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x254AB758	# addiu       $t2, $t2, -0x48A8
	.word	0x000948C0	# sll         $t1, $t1, 3
	.word	0xA423BAE0	# sh          $v1, -0x4520($at)
	.word	0x012A1021	# addu        $v0, $t1, $t2
	.word	0x240B0020	# addiu       $t3, $zero, 0x20
	.word	0xA44B000A	# sh          $t3, 0xA($v0)
	.word	0x87AC0020	# lh          $t4, 0x20($sp)
	.word	0x3C0D8010	# lui         $t5, 0x8010
	.word	0xA44C0012	# sh          $t4, 0x12($v0)
	.word	0x81ADBACF	# lb          $t5, -0x4531($t5)
	.word	0x3C0F8010	# lui         $t7, 0x8010
	.word	0xA44D000C	# sh          $t5, 0xC($v0)
	.word	0x87AE0024	# lh          $t6, 0x24($sp)
	.word	0x00054600	# sll         $t0, $a1, 24
	.word	0xA44E000E	# sh          $t6, 0xE($v0)
	.word	0x85EFBADE	# lh          $t7, -0x4522($t7)
	.word	0x0008C603	# sra         $t8, $t0, 24
	.word	0xA4580010	# sh          $t8, 0x10($v0)
	.word	0xA44F0000	# sh          $t7, 0x0($v0)
	.word	0x87B9002C	# lh          $t9, 0x2C($sp)
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0xA0490017	# sb          $t1, 0x17($v0)
	.word	0xA4400002	# sh          $zero, 0x2($v0)
	.word	0xA4590008	# sh          $t9, 0x8($v0)
	jal	snd_vm_set_voice_regs
	.word	0xA7A3001C	# sh          $v1, 0x1C($sp)
	.word	0x97A4002C	# lhu         $a0, 0x2C($sp)
	.word	0x97A50030	# lhu         $a1, 0x30($sp)
	jal	snd_vm_note2pitch
	.word	0x00000000	# nop
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	jal	SpuVmKeyOnNow
	.word	0x00402821	# addu        $a1, $v0, $zero
	.word	0x87A2001C	# lh          $v0, 0x1C($sp)
	.word	0x00000000	# nop
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0020	# addiu       $sp, $sp, 0x20
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	SpuVmKeyOn
	.set	reorder
