/*
 * dev_card_open: NON_MATCHING in src/rom/card.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	dev_card_open 2
dev_card_open:
	.frame	$sp, 0, $31
	.word	0x27BDFF60	# addiu       $sp, $sp, -0xA0
	.word	0xAFB40020	# sw          $s4, 0x20($sp)
	.word	0x0080A021	# addu        $s4, $a0, $zero
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFB20018	# sw          $s2, 0x18($sp)
	.word	0xAFB3001C	# sw          $s3, 0x1C($sp)
	.word	0xAFA500A4	# sw          $a1, 0xA4($sp)
	.word	0x8E920004	# lw          $s2, 0x4($s4)
	.word	0x240E0010	# addiu       $t6, $zero, 0x10
	.word	0x3C18A001	# lui         $t8, 0xA001
	.word	0xAE8E0018	# sw          $t6, 0x18($s4)
	.word	0x00C09821	# addu        $s3, $a2, $zero
	.word	0x00000000	# nop
	.word	0x06410002	# bgez        $s2, . + 4 + (0x2 << 2)
	.word	0x02400821	# addu        $at, $s2, $zero
	.word	0x2421000F	# addiu       $at, $at, 0xF
	.word	0x00019103	# sra         $s2, $at, 4
	.word	0x00127880	# sll         $t7, $s2, 2
	.word	0x030FC021	# addu        $t8, $t8, $t7
	.word	0x8F189F20	# lw          $t8, -0x60E0($t8)
	.word	0x00000000	# nop
	.word	0x13000003	# beqz        $t8, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x100000BE	# b           . + 4 + (0xBE << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	jal	card_reset_events
	.word	0x00000000	# nop
	.word	0x32798000	# andi        $t9, $s3, 0x8000
	.word	0x34018000	# ori         $at, $zero, 0x8000
	.word	0x13210009	# beq         $t9, $at, . + 4 + (0x9 << 2)
	.word	0x326B0200	# andi        $t3, $s3, 0x200
	.word	0x8E840004	# lw          $a0, 0x4($s4)
	jal	card_check_header
	.word	0x00000000	# nop
	.word	0x14400004	# bnez        $v0, . + 4 + (0x4 << 2)
	.word	0x326B0200	# andi        $t3, $s3, 0x200
	.word	0x100000B1	# b           . + 4 + (0xB1 << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x326B0200	# andi        $t3, $s3, 0x200
	.word	0x24010200	# addiu       $at, $zero, 0x200
	.word	0x15610092	# bne         $t3, $at, . + 4 + (0x92 << 2)
	.word	0x00000000	# nop
	jal	C_set_card_find_mode
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x8E840004	# lw          $a0, 0x4($s4)
	.word	0x8FA600A4	# lw          $a2, 0xA4($sp)
	jal	card_find_file
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x10410005	# beq         $v0, $at, . + 4 + (0x5 << 2)
	.word	0x00403021	# addu        $a2, $v0, $zero
	.word	0x240C0011	# addiu       $t4, $zero, 0x11
	.word	0xAE8C0018	# sw          $t4, 0x18($s4)
	.word	0x100000A0	# b           . + 4 + (0xA0 << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x00126900	# sll         $t5, $s2, 4
	.word	0x01B26823	# subu        $t5, $t5, $s2
	.word	0x3C0EA001	# lui         $t6, 0xA001
	.word	0x25CEBA88	# addiu       $t6, $t6, -0x4578
	.word	0x000D6940	# sll         $t5, $t5, 5
	.word	0xAFB0002C	# sw          $s0, 0x2C($sp)
	.word	0xAFB10028	# sw          $s1, 0x28($sp)
	.word	0x01AE5021	# addu        $t2, $t5, $t6
	.word	0x01408821	# addu        $s1, $t2, $zero
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x00004021	# addu        $t0, $zero, $zero
	.word	0x27A200A0	# addiu       $v0, $sp, 0xA0
	.word	0x27A300DC	# addiu       $v1, $sp, 0xDC
	.word	0x240900A0	# addiu       $t1, $zero, 0xA0
	.word	0x8E2F0000	# lw          $t7, 0x0($s1)
	.word	0xAC40FFAC	# sw          $zero, -0x54($v0)
	.word	0x31F800F0	# andi        $t8, $t7, 0xF0
	.word	0x15380002	# bne         $t1, $t8, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x25080001	# addiu       $t0, $t0, 0x1
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0x1443FFF8	# bne         $v0, $v1, . + 4 + (-0x8 << 2)
	.word	0x26310020	# addiu       $s1, $s1, 0x20
	.word	0x00131403	# sra         $v0, $s3, 16
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x00021340	# sll         $v0, $v0, 13
	.word	0x0008CB40	# sll         $t9, $t0, 13
	.word	0x0322082B	# sltu        $at, $t9, $v0
	.word	0x14200061	# bnez        $at, . + 4 + (0x61 << 2)
	.word	0xAE820020	# sw          $v0, 0x20($s4)
	.word	0x8E820020	# lw          $v0, 0x20($s4)
	.word	0x00000000	# nop
	.word	0x304B1FFF	# andi        $t3, $v0, 0x1FFF
	.word	0x11600002	# beqz        $t3, . + 4 + (0x2 << 2)
	.word	0x00024342	# srl         $t0, $v0, 13
	.word	0x25080001	# addiu       $t0, $t0, 0x1
	.word	0x8FB20090	# lw          $s2, 0x90($sp)
	.word	0x8FB30088	# lw          $s3, 0x88($sp)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x01408821	# addu        $s1, $t2, $zero
	.word	0x24070051	# addiu       $a3, $zero, 0x51
	.word	0x8E2C0000	# lw          $t4, 0x0($s1)
	.word	0x00000000	# nop
	.word	0x318D00F0	# andi        $t5, $t4, 0xF0
	.word	0x152D0046	# bne         $t1, $t5, . + 4 + (0x46 << 2)
	.word	0x00000000	# nop
	.word	0x00107080	# sll         $t6, $s0, 2
	.word	0x27AF00A0	# addiu       $t7, $sp, 0xA0
	.word	0x14600018	# bnez        $v1, . + 4 + (0x18 << 2)
	.word	0x01CF1021	# addu        $v0, $t6, $t7
	.word	0x24180051	# addiu       $t8, $zero, 0x51
	.word	0xAE380000	# sw          $t8, 0x0($s1)
	.word	0x8E990020	# lw          $t9, 0x20($s4)
	.word	0x02009021	# addu        $s2, $s0, $zero
	.word	0xAE390004	# sw          $t9, 0x4($s1)
	.word	0xAFAA0034	# sw          $t2, 0x34($sp)
	.word	0x8FA500A4	# lw          $a1, 0xA4($sp)
	.word	0xAFA80098	# sw          $t0, 0x98($sp)
	.word	0xAFA30094	# sw          $v1, 0x94($sp)
	.word	0x02009821	# addu        $s3, $s0, $zero
	.word	0xAFA20038	# sw          $v0, 0x38($sp)
	.word	0x2624000A	# addiu       $a0, $s1, 0xA
	jal	strncpy
	.word	0x24060014	# addiu       $a2, $zero, 0x14
	.word	0x8FA20038	# lw          $v0, 0x38($sp)
	.word	0x8FA30094	# lw          $v1, 0x94($sp)
	.word	0x24070051	# addiu       $a3, $zero, 0x51
	.word	0x8FA80098	# lw          $t0, 0x98($sp)
	.word	0x8FAA0034	# lw          $t2, 0x34($sp)
	.word	0x240900A0	# addiu       $t1, $zero, 0xA0
	.word	0x02003021	# addu        $a2, $s0, $zero
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0xAC47FFAC	# sw          $a3, -0x54($v0)
	.word	0x00125940	# sll         $t3, $s2, 5
	.word	0x014B6021	# addu        $t4, $t2, $t3
	.word	0xA5900008	# sh          $s0, 0x8($t4)
	.word	0x8C4EFFAC	# lw          $t6, -0x54($v0)
	.word	0x240D0052	# addiu       $t5, $zero, 0x52
	.word	0x02009021	# addu        $s2, $s0, $zero
	.word	0x10EE0003	# beq         $a3, $t6, . + 4 + (0x3 << 2)
	.word	0xAE2D0000	# sw          $t5, 0x0($s1)
	.word	0x240F0052	# addiu       $t7, $zero, 0x52
	.word	0xAC4FFFAC	# sw          $t7, -0x54($v0)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x0068082A	# slt         $at, $v1, $t0
	.word	0x1420001E	# bnez        $at, . + 4 + (0x1E << 2)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x3410FFFF	# ori         $s0, $zero, 0xFFFF
	.word	0x28610002	# slti        $at, $v1, 0x2
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0xA6300008	# sh          $s0, 0x8($s1)
	.word	0x24180053	# addiu       $t8, $zero, 0x53
	.word	0xAE380000	# sw          $t8, 0x0($s1)
	.word	0x8E840004	# lw          $a0, 0x4($s4)
	.word	0xAFAA0034	# sw          $t2, 0x34($sp)
	.word	0xAFA6008C	# sw          $a2, 0x8C($sp)
	jal	card_flush_dir
	.word	0x27A5004C	# addiu       $a1, $sp, 0x4C
	.word	0x8FA6008C	# lw          $a2, 0x8C($sp)
	.word	0x8FAA0034	# lw          $t2, 0x34($sp)
	.word	0x10400014	# beqz        $v0, . + 4 + (0x14 << 2)
	.word	0x240900A0	# addiu       $t1, $zero, 0xA0
	.word	0x0013C940	# sll         $t9, $s3, 5
	.word	0x01591021	# addu        $v0, $t2, $t9
	.word	0xA4500008	# sh          $s0, 0x8($v0)
	.word	0x94530008	# lhu         $s3, 0x8($v0)
	.word	0xAC490000	# sw          $t1, 0x0($v0)
	.word	0x1660FFFA	# bnez        $s3, . + 4 + (-0x6 << 2)
	.word	0xAC400004	# sw          $zero, 0x4($v0)
	.word	0x240B0010	# addiu       $t3, $zero, 0x10
	.word	0xAE8B0018	# sw          $t3, 0x18($s4)
	.word	0x8FB10028	# lw          $s1, 0x28($sp)
	.word	0x8FB0002C	# lw          $s0, 0x2C($sp)
	.word	0x1000002C	# b           . + 4 + (0x2C << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2401000F	# addiu       $at, $zero, 0xF
	.word	0x1601FFB3	# bne         $s0, $at, . + 4 + (-0x4D << 2)
	.word	0x26310020	# addiu       $s1, $s1, 0x20
	.word	0xAFB30088	# sw          $s3, 0x88($sp)
	.word	0xAFB20090	# sw          $s2, 0x90($sp)
	.word	0x8FB0002C	# lw          $s0, 0x2C($sp)
	.word	0x8FB10028	# lw          $s1, 0x28($sp)
	.word	0x1000001B	# b           . + 4 + (0x1B << 2)
	.word	0x0006C140	# sll         $t8, $a2, 5
	.word	0x240C001C	# addiu       $t4, $zero, 0x1C
	.word	0xAE8C0018	# sw          $t4, 0x18($s4)
	.word	0x8FB10028	# lw          $s1, 0x28($sp)
	.word	0x8FB0002C	# lw          $s0, 0x2C($sp)
	.word	0x1000001C	# b           . + 4 + (0x1C << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	jal	C_set_card_find_mode
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x8E840004	# lw          $a0, 0x4($s4)
	.word	0x8FA600A4	# lw          $a2, 0xA4($sp)
	jal	card_find_file
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410005	# bne         $v0, $at, . + 4 + (0x5 << 2)
	.word	0x00403021	# addu        $a2, $v0, $zero
	.word	0x240D0002	# addiu       $t5, $zero, 0x2
	.word	0xAE8D0018	# sw          $t5, 0x18($s4)
	.word	0x1000000F	# b           . + 4 + (0xF << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x00127100	# sll         $t6, $s2, 4
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x3C0FA001	# lui         $t7, 0xA001
	.word	0x25EFBA88	# addiu       $t7, $t7, -0x4578
	.word	0x000E7140	# sll         $t6, $t6, 5
	.word	0x01CF5021	# addu        $t2, $t6, $t7
	.word	0x0006C140	# sll         $t8, $a2, 5
	.word	0xAE860024	# sw          $a2, 0x24($s4)
	.word	0x0158C821	# addu        $t9, $t2, $t8
	.word	0x8F2B0004	# lw          $t3, 0x4($t9)
	.word	0xAE800010	# sw          $zero, 0x10($s4)
	.word	0xAE800018	# sw          $zero, 0x18($s4)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0xAE8B0020	# sw          $t3, 0x20($s4)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB20018	# lw          $s2, 0x18($sp)
	.word	0x8FB3001C	# lw          $s3, 0x1C($sp)
	.word	0x8FB40020	# lw          $s4, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD00A0	# addiu       $sp, $sp, 0xA0
	.end	dev_card_open
	.set	reorder
