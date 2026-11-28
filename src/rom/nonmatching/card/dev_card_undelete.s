/*
 * dev_card_undelete: NON_MATCHING in src/rom/card.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	dev_card_undelete 2
dev_card_undelete:
	.frame	$sp, 0, $31
	.word	0x27BDFF70	# addiu       $sp, $sp, -0x90
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFA50094	# sw          $a1, 0x94($sp)
	.word	0x8C830004	# lw          $v1, 0x4($a0)
	.word	0x240E0010	# addiu       $t6, $zero, 0x10
	.word	0x3C18A001	# lui         $t8, 0xA001
	.word	0xAC8E0018	# sw          $t6, 0x18($a0)
	.word	0x04610002	# bgez        $v1, . + 4 + (0x2 << 2)
	.word	0x00600821	# addu        $at, $v1, $zero
	.word	0x2421000F	# addiu       $at, $at, 0xF
	.word	0x00011103	# sra         $v0, $at, 4
	.word	0x00027880	# sll         $t7, $v0, 2
	.word	0x030FC021	# addu        $t8, $t8, $t7
	.word	0x8F189F20	# lw          $t8, -0x60E0($t8)
	.word	0x00000000	# nop
	.word	0x13000003	# beqz        $t8, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x100000D9	# b           . + 4 + (0xD9 << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0xAFA20038	# sw          $v0, 0x38($sp)
	.word	0xAFA30044	# sw          $v1, 0x44($sp)
	jal	card_reset_events
	.word	0xAFA40090	# sw          $a0, 0x90($sp)
	.word	0x8FA40044	# lw          $a0, 0x44($sp)
	jal	card_check_header
	.word	0x00000000	# nop
	.word	0x14400003	# bnez        $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x100000CE	# b           . + 4 + (0xCE << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	jal	C_set_card_find_mode
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x8FA40044	# lw          $a0, 0x44($sp)
	.word	0x8FA60094	# lw          $a2, 0x94($sp)
	jal	card_find_file
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x10410006	# beq         $v0, $at, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x8FAD0090	# lw          $t5, 0x90($sp)
	.word	0x24190011	# addiu       $t9, $zero, 0x11
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x100000C0	# b           . + 4 + (0xC0 << 2)
	.word	0xADB90018	# sw          $t9, 0x18($t5)
	jal	C_set_card_find_mode
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x8FA40044	# lw          $a0, 0x44($sp)
	.word	0x8FA60094	# lw          $a2, 0x94($sp)
	jal	card_find_file
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x00403821	# addu        $a3, $v0, $zero
	.word	0xAFA70088	# sw          $a3, 0x88($sp)
	jal	C_set_card_find_mode
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x8FA70088	# lw          $a3, 0x88($sp)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x10E100AF	# beq         $a3, $at, . + 4 + (0xAF << 2)
	.word	0x8FB80090	# lw          $t8, 0x90($sp)
	.word	0x8FAE0038	# lw          $t6, 0x38($sp)
	.word	0x3C18A001	# lui         $t8, 0xA001
	.word	0x000E7900	# sll         $t7, $t6, 4
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F7940	# sll         $t7, $t7, 5
	.word	0x2718BA88	# addiu       $t8, $t8, -0x4578
	.word	0x01F84021	# addu        $t0, $t7, $t8
	.word	0x0007C940	# sll         $t9, $a3, 5
	.word	0x01193021	# addu        $a2, $t0, $t9
	.word	0x8CCD0000	# lw          $t5, 0x0($a2)
	.word	0x240B00A1	# addiu       $t3, $zero, 0xA1
	.word	0x156D00A2	# bne         $t3, $t5, . + 4 + (0xA2 << 2)
	.word	0x8FB80090	# lw          $t8, 0x90($sp)
	.word	0x94CC0008	# lhu         $t4, 0x8($a2)
	.word	0x340AFFFF	# ori         $t2, $zero, 0xFFFF
	.word	0x154C0003	# bne         $t2, $t4, . + 4 + (0x3 << 2)
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x10000026	# b           . + 4 + (0x26 << 2)
	.word	0x240900A2	# addiu       $t1, $zero, 0xA2
	.word	0x8CC50004	# lw          $a1, 0x4($a2)
	.word	0x01802021	# addu        $a0, $t4, $zero
	.word	0x00000000	# nop
	.word	0x04A10002	# bgez        $a1, . + 4 + (0x2 << 2)
	.word	0x00A00821	# addu        $at, $a1, $zero
	.word	0x24211FFF	# addiu       $at, $at, 0x1FFF
	.word	0x00012B43	# sra         $a1, $at, 13
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0x1CA00004	# bgtz        $a1, . + 4 + (0x4 << 2)
	.word	0x00047140	# sll         $t6, $a0, 5
	.word	0x1000001A	# b           . + 4 + (0x1A << 2)
	.word	0x240900A2	# addiu       $t1, $zero, 0xA2
	.word	0x00047140	# sll         $t6, $a0, 5
	.word	0x010E1821	# addu        $v1, $t0, $t6
	.word	0x94620008	# lhu         $v0, 0x8($v1)
	.word	0x00000000	# nop
	.word	0x15420003	# bne         $t2, $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000012	# b           . + 4 + (0x12 << 2)
	.word	0x240900A2	# addiu       $t1, $zero, 0xA2
	.word	0x8C6F0000	# lw          $t7, 0x0($v1)
	.word	0x240900A2	# addiu       $t1, $zero, 0xA2
	.word	0x152F000F	# bne         $t1, $t7, . + 4 + (0xF << 2)
	.word	0x00046940	# sll         $t5, $a0, 5
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0x18A0000B	# blez        $a1, . + 4 + (0xB << 2)
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x0004C140	# sll         $t8, $a0, 5
	.word	0x01181821	# addu        $v1, $t0, $t8
	.word	0x94620008	# lhu         $v0, 0x8($v1)
	.word	0x00000000	# nop
	.word	0x11420006	# beq         $t2, $v0, . + 4 + (0x6 << 2)
	.word	0x00046940	# sll         $t5, $a0, 5
	.word	0x8C790000	# lw          $t9, 0x0($v1)
	.word	0x00000000	# nop
	.word	0x1139FFF5	# beq         $t1, $t9, . + 4 + (-0xB << 2)
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0x00046940	# sll         $t5, $a0, 5
	.word	0x010D7021	# addu        $t6, $t0, $t5
	.word	0x8DC20000	# lw          $v0, 0x0($t6)
	.word	0x00000000	# nop
	.word	0x11620003	# beq         $t3, $v0, . + 4 + (0x3 << 2)
	.word	0x240100A3	# addiu       $at, $zero, 0xA3
	.word	0x1441006F	# bne         $v0, $at, . + 4 + (0x6F << 2)
	.word	0x8FB80090	# lw          $t8, 0x90($sp)
	.word	0x8CC50004	# lw          $a1, 0x4($a2)
	.word	0xAFA00054	# sw          $zero, 0x54($sp)
	.word	0x00000000	# nop
	.word	0x04A10002	# bgez        $a1, . + 4 + (0x2 << 2)
	.word	0x00A00821	# addu        $at, $a1, $zero
	.word	0x24211FFF	# addiu       $at, $at, 0x1FFF
	.word	0x00012B43	# sra         $a1, $at, 13
	.word	0xAFA00050	# sw          $zero, 0x50($sp)
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0xAFA0004C	# sw          $zero, 0x4C($sp)
	.word	0x01805821	# addu        $t3, $t4, $zero
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	.word	0x27A2009C	# addiu       $v0, $sp, 0x9C
	.word	0x27A300CC	# addiu       $v1, $sp, 0xCC
	.word	0xAC40FFBC	# sw          $zero, -0x44($v0)
	.word	0x24420010	# addiu       $v0, $v0, 0x10
	.word	0xAC40FFB0	# sw          $zero, -0x50($v0)
	.word	0xAC40FFB4	# sw          $zero, -0x4C($v0)
	.word	0x1443FFFB	# bne         $v0, $v1, . + 4 + (-0x5 << 2)
	.word	0xAC40FFB8	# sw          $zero, -0x48($v0)
	.word	0x240F0051	# addiu       $t7, $zero, 0x51
	.word	0x0007C880	# sll         $t9, $a3, 2
	.word	0xACCF0000	# sw          $t7, 0x0($a2)
	.word	0x03B96821	# addu        $t5, $sp, $t9
	.word	0x24180051	# addiu       $t8, $zero, 0x51
	.word	0xADB8004C	# sw          $t8, 0x4C($t5)
	.word	0x1CA00004	# bgtz        $a1, . + 4 + (0x4 << 2)
	.word	0x01603821	# addu        $a3, $t3, $zero
	.word	0x3404FFFF	# ori         $a0, $zero, 0xFFFF
	.word	0x10000020	# b           . + 4 + (0x20 << 2)
	.word	0x24030052	# addiu       $v1, $zero, 0x52
	.word	0x3404FFFF	# ori         $a0, $zero, 0xFFFF
	.word	0x14E40004	# bne         $a3, $a0, . + 4 + (0x4 << 2)
	.word	0x00077140	# sll         $t6, $a3, 5
	.word	0x1000001B	# b           . + 4 + (0x1B << 2)
	.word	0x24030052	# addiu       $v1, $zero, 0x52
	.word	0x00077140	# sll         $t6, $a3, 5
	.word	0x010E3021	# addu        $a2, $t0, $t6
	.word	0x8CCF0000	# lw          $t7, 0x0($a2)
	.word	0x00000000	# nop
	.word	0x112F0004	# beq         $t1, $t7, . + 4 + (0x4 << 2)
	.word	0x24020052	# addiu       $v0, $zero, 0x52
	.word	0x10000013	# b           . + 4 + (0x13 << 2)
	.word	0x24030052	# addiu       $v1, $zero, 0x52
	.word	0x24020052	# addiu       $v0, $zero, 0x52
	.word	0x24030052	# addiu       $v1, $zero, 0x52
	.word	0x0007C080	# sll         $t8, $a3, 2
	.word	0xACC20000	# sw          $v0, 0x0($a2)
	.word	0x03B8C821	# addu        $t9, $sp, $t8
	.word	0xAF23004C	# sw          $v1, 0x4C($t9)
	.word	0x94C70008	# lhu         $a3, 0x8($a2)
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0x18A00009	# blez        $a1, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x10E40007	# beq         $a3, $a0, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x00076940	# sll         $t5, $a3, 5
	.word	0x010D3021	# addu        $a2, $t0, $t5
	.word	0x8CCE0000	# lw          $t6, 0x0($a2)
	.word	0x00000000	# nop
	.word	0x112EFFF2	# beq         $t1, $t6, . + 4 + (-0xE << 2)
	.word	0x0007C080	# sll         $t8, $a3, 2
	.word	0x18A0000E	# blez        $a1, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x10E4000D	# beq         $a3, $a0, . + 4 + (0xD << 2)
	.word	0x8FA40044	# lw          $a0, 0x44($sp)
	.word	0x00077940	# sll         $t7, $a3, 5
	.word	0x010F3021	# addu        $a2, $t0, $t7
	.word	0x8CD80000	# lw          $t8, 0x0($a2)
	.word	0x240100A3	# addiu       $at, $zero, 0xA3
	.word	0x17010007	# bne         $t8, $at, . + 4 + (0x7 << 2)
	.word	0x8FA40044	# lw          $a0, 0x44($sp)
	.word	0x24190053	# addiu       $t9, $zero, 0x53
	.word	0x00076880	# sll         $t5, $a3, 2
	.word	0xACD90000	# sw          $t9, 0x0($a2)
	.word	0x03AD7021	# addu        $t6, $sp, $t5
	.word	0xADC3004C	# sw          $v1, 0x4C($t6)
	.word	0x8FA40044	# lw          $a0, 0x44($sp)
	.word	0x27A5004C	# addiu       $a1, $sp, 0x4C
	jal	card_flush_dir
	.word	0xAFA80034	# sw          $t0, 0x34($sp)
	.word	0x8FA80034	# lw          $t0, 0x34($sp)
	.word	0x10400016	# beqz        $v0, . + 4 + (0x16 << 2)
	.word	0x340AFFFF	# ori         $t2, $zero, 0xFFFF
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x27A20090	# addiu       $v0, $sp, 0x90
	.word	0x240500A0	# addiu       $a1, $zero, 0xA0
	.word	0x2406000F	# addiu       $a2, $zero, 0xF
	.word	0x8C4FFFBC	# lw          $t7, -0x44($v0)
	.word	0x00000000	# nop
	.word	0x11E00006	# beqz        $t7, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x0004C140	# sll         $t8, $a0, 5
	.word	0x01181821	# addu        $v1, $t0, $t8
	.word	0xAC600004	# sw          $zero, 0x4($v1)
	.word	0xA46A0008	# sh          $t2, 0x8($v1)
	.word	0xAC650000	# sw          $a1, 0x0($v1)
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x1486FFF5	# bne         $a0, $a2, . + 4 + (-0xB << 2)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0x8FAD0090	# lw          $t5, 0x90($sp)
	.word	0x24190010	# addiu       $t9, $zero, 0x10
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xADB90018	# sw          $t9, 0x18($t5)
	.word	0x8FAE0090	# lw          $t6, 0x90($sp)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0xADC00018	# sw          $zero, 0x18($t6)
	.word	0x8FB80090	# lw          $t8, 0x90($sp)
	.word	0x240F0002	# addiu       $t7, $zero, 0x2
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0xAF0F0018	# sw          $t7, 0x18($t8)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x27BD0090	# addiu       $sp, $sp, 0x90
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	dev_card_undelete
	.set	reorder
