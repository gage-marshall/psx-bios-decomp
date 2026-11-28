/*
 * SpuVmKeyOn: NON_MATCHING in src/shell/libsnd/voice.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SpuVmKeyOn 2
SpuVmKeyOn:
	.frame	$sp, 0, $31
	.word	0x27BDFFC8	# addiu       $sp, $sp, -0x38
	.word	0xAFA40038	# sw          $a0, 0x38($sp)
	.word	0xAFA5003C	# sw          $a1, 0x3C($sp)
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	.word	0x87A5003C	# lh          $a1, 0x3C($sp)
	.word	0x87A40038	# lh          $a0, 0x38($sp)
	.word	0xAFA60040	# sw          $a2, 0x40($sp)
	jal	SpuVmVSetUp
	.word	0xAFA70044	# sw          $a3, 0x44($sp)
	.word	0x87A50040	# lh          $a1, 0x40($sp)
	.word	0x10400003	# beqz        $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000082	# b           . + 4 + (0x82 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x87AF0044	# lh          $t7, 0x44($sp)
	.word	0x87B80048	# lh          $t8, 0x48($sp)
	.word	0x240E0020	# addiu       $t6, $zero, 0x20
	.word	0x87A2004C	# lh          $v0, 0x4C($sp)
	.word	0x87A30050	# lh          $v1, 0x50($sp)
	.word	0xA02EEE18	# sb          $t6, -0x11E8($at)
	.word	0xA02FEE1A	# sb          $t7, -0x11E6($at)
	.word	0xA038EE1B	# sb          $t8, -0x11E5($at)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x14430006	# bne         $v0, $v1, . + 4 + (0x6 << 2)
	.word	0xA025EE25	# sb          $a1, -0x11DB($at)
	.word	0x24190040	# addiu       $t9, $zero, 0x40
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xA039EE1D	# sb          $t9, -0x11E3($at)
	.word	0x10000027	# b           . + 4 + (0x27 << 2)
	.word	0xA022EE1C	# sb          $v0, -0x11E4($at)
	.word	0x0062082A	# slt         $at, $v1, $v0
	.word	0x10200012	# beqz        $at, . + 4 + (0x12 << 2)
	.word	0x00025180	# sll         $t2, $v0, 6
	.word	0x00034180	# sll         $t0, $v1, 6
	.word	0x0102001A	# div         $zero, $t0, $v0
	.word	0x00004812	# mflo        $t1
	.word	0x14400002	# bnez        $v0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x15010002	# bne         $t0, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xA029EE1D	# sb          $t1, -0x11E3($at)
	.word	0x10000014	# b           . + 4 + (0x14 << 2)
	.word	0xA022EE1C	# sb          $v0, -0x11E4($at)
	.word	0x00025180	# sll         $t2, $v0, 6
	.word	0x0143001A	# div         $zero, $t2, $v1
	.word	0x240E007F	# addiu       $t6, $zero, 0x7F
	.word	0x00005812	# mflo        $t3
	.word	0x000B6600	# sll         $t4, $t3, 24
	.word	0x000C6E03	# sra         $t5, $t4, 24
	.word	0x01CD7823	# subu        $t7, $t6, $t5
	.word	0x14600002	# bnez        $v1, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14610004	# bne         $v1, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x15410002	# bne         $t2, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xA02FEE1D	# sb          $t7, -0x11E3($at)
	.word	0xA023EE1C	# sb          $v1, -0x11E4($at)
	.word	0x3C18800E	# lui         $t8, 0x800E
	.word	0x8318EE1F	# lb          $t8, -0x11E1($t8)
	.word	0x00054600	# sll         $t0, $a1, 24
	.word	0x00084E03	# sra         $t1, $t0, 24
	.word	0x0018C900	# sll         $t9, $t8, 4
	.word	0x03295021	# addu        $t2, $t9, $t1
	.word	0x000A5C00	# sll         $t3, $t2, 16
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DAD9F40	# lw          $t5, -0x60C0($t5)
	.word	0x000B6403	# sra         $t4, $t3, 16
	.word	0x000C7140	# sll         $t6, $t4, 5
	.word	0x01AE1021	# addu        $v0, $t5, $t6
	.word	0x904F0000	# lbu         $t7, 0x0($v0)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xA02FEE28	# sb          $t7, -0x11D8($at)
	.word	0x84440016	# lh          $a0, 0x16($v0)
	.word	0x00000000	# nop
	.word	0x14800004	# bnez        $a0, . + 4 + (0x4 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xA424EE2E	# sh          $a0, -0x11D2($at)
	.word	0x10000035	# b           . + 4 + (0x35 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C01800E	# lui         $at, 0x800E
	jal	SpuVmAlloc
	.word	0xA424EE2E	# sh          $a0, -0x11D2($at)
	.word	0x3C18800E	# lui         $t8, 0x800E
	.word	0x8318EAA0	# lb          $t8, -0x1560($t8)
	.word	0x00024400	# sll         $t0, $v0, 16
	.word	0x0008CC03	# sra         $t9, $t0, 16
	.word	0x87A50040	# lh          $a1, 0x40($sp)
	.word	0x00021C00	# sll         $v1, $v0, 16
	.word	0x17190003	# bne         $t8, $t9, . + 4 + (0x3 << 2)
	.word	0x00031C03	# sra         $v1, $v1, 16
	.word	0x10000028	# b           . + 4 + (0x28 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x00034880	# sll         $t1, $v1, 2
	.word	0x01234823	# subu        $t1, $t1, $v1
	.word	0x3C0A800E	# lui         $t2, 0x800E
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x254AEAA8	# addiu       $t2, $t2, -0x1558
	.word	0x000948C0	# sll         $t1, $t1, 3
	.word	0xA423EE30	# sh          $v1, -0x11D0($at)
	.word	0x012A1021	# addu        $v0, $t1, $t2
	.word	0x240B0020	# addiu       $t3, $zero, 0x20
	.word	0xA44B000A	# sh          $t3, 0xA($v0)
	.word	0x87AC0038	# lh          $t4, 0x38($sp)
	.word	0x3C0D800E	# lui         $t5, 0x800E
	.word	0xA44C0012	# sh          $t4, 0x12($v0)
	.word	0x81ADEE1F	# lb          $t5, -0x11E1($t5)
	.word	0x3C0F800E	# lui         $t7, 0x800E
	.word	0xA44D000C	# sh          $t5, 0xC($v0)
	.word	0x87AE003C	# lh          $t6, 0x3C($sp)
	.word	0x00054600	# sll         $t0, $a1, 24
	.word	0xA44E000E	# sh          $t6, 0xE($v0)
	.word	0x85EFEE2E	# lh          $t7, -0x11D2($t7)
	.word	0x0008C603	# sra         $t8, $t0, 24
	.word	0xA4580010	# sh          $t8, 0x10($v0)
	.word	0xA44F0000	# sh          $t7, 0x0($v0)
	.word	0x87B90044	# lh          $t9, 0x44($sp)
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0xA0490017	# sb          $t1, 0x17($v0)
	.word	0xA4400002	# sh          $zero, 0x2($v0)
	.word	0xA4590008	# sh          $t9, 0x8($v0)
	jal	snd_vm_set_voice_regs
	.word	0xA7A30034	# sh          $v1, 0x34($sp)
	.word	0x97A40044	# lhu         $a0, 0x44($sp)
	.word	0x97A50048	# lhu         $a1, 0x48($sp)
	jal	snd_vm_note2pitch
	.word	0x00000000	# nop
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	jal	SpuVmKeyOnNow
	.word	0x00402821	# addu        $a1, $v0, $zero
	.word	0x87A20034	# lh          $v0, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x27BD0038	# addiu       $sp, $sp, 0x38
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	SpuVmKeyOn
	.set	reorder
