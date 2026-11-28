/*
 * disc_read_sector: NON_MATCHING in src/shell/disccheck.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	disc_read_sector 2
disc_read_sector:
	.frame	$sp, 0, $31
	.word	0x24A50096	# addiu       $a1, $a1, 0x96
	.word	0x24011194	# addiu       $at, $zero, 0x1194
	.word	0x00A1001A	# div         $zero, $a1, $at
	.word	0x27BDFFA0	# addiu       $sp, $sp, -0x60
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0xAFB40020	# sw          $s4, 0x20($sp)
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0xAFB2001C	# sw          $s2, 0x1C($sp)
	.word	0x0080A021	# addu        $s4, $a0, $zero
	.word	0x00C08021	# addu        $s0, $a2, $zero
	.word	0x27A40058	# addiu       $a0, $sp, 0x58
	.word	0x00007012	# mflo        $t6
	.word	0xAFAE0038	# sw          $t6, 0x38($sp)
	.word	0x8FAF0038	# lw          $t7, 0x38($sp)
	.word	0x8FB90038	# lw          $t9, 0x38($sp)
	.word	0x01E1001A	# div         $zero, $t7, $at
	.word	0x8FAB0038	# lw          $t3, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x000B60C0	# sll         $t4, $t3, 3
	.word	0x018B6021	# addu        $t4, $t4, $t3
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x018B6023	# subu        $t4, $t4, $t3
	.word	0x000C60C0	# sll         $t4, $t4, 3
	.word	0x018B6021	# addu        $t4, $t4, $t3
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x018B6021	# addu        $t4, $t4, $t3
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x00AC2823	# subu        $a1, $a1, $t4
	.word	0x0000C010	# mfhi        $t8
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x0321001A	# div         $zero, $t9, $at
	.word	0x2401004B	# addiu       $at, $zero, 0x4B
	.word	0x00004012	# mflo        $t0
	.word	0x00084900	# sll         $t1, $t0, 4
	.word	0x03095021	# addu        $t2, $t8, $t1
	.word	0x00A1001A	# div         $zero, $a1, $at
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0xA3AA0058	# sb          $t2, 0x58($sp)
	.word	0x00006812	# mflo        $t5
	.word	0xAFAD0038	# sw          $t5, 0x38($sp)
	.word	0x8FAE0038	# lw          $t6, 0x38($sp)
	.word	0x8FB90038	# lw          $t9, 0x38($sp)
	.word	0x01C1001A	# div         $zero, $t6, $at
	.word	0x8FAA0038	# lw          $t2, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x000A5880	# sll         $t3, $t2, 2
	.word	0x016A5821	# addu        $t3, $t3, $t2
	.word	0x000B5880	# sll         $t3, $t3, 2
	.word	0x016A5823	# subu        $t3, $t3, $t2
	.word	0x000B5880	# sll         $t3, $t3, 2
	.word	0x016A5823	# subu        $t3, $t3, $t2
	.word	0x00AB6023	# subu        $t4, $a1, $t3
	.word	0xAFAC0038	# sw          $t4, 0x38($sp)
	.word	0x8FAD0038	# lw          $t5, 0x38($sp)
	.word	0x00007810	# mfhi        $t7
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x0321001A	# div         $zero, $t9, $at
	.word	0x8FB90038	# lw          $t9, 0x38($sp)
	.word	0x00004012	# mflo        $t0
	.word	0x0008C100	# sll         $t8, $t0, 4
	.word	0x01F84821	# addu        $t1, $t7, $t8
	.word	0x01A1001A	# div         $zero, $t5, $at
	.word	0xA3A90059	# sb          $t1, 0x59($sp)
	.word	0x00007010	# mfhi        $t6
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x0321001A	# div         $zero, $t9, $at
	.word	0x00004012	# mflo        $t0
	.word	0x00087900	# sll         $t7, $t0, 4
	.word	0x01CFC021	# addu        $t8, $t6, $t7
	jal	cd_cmd_seekl
	.word	0xA3B8005A	# sb          $t8, 0x5A($sp)
	.word	0x10400003	# beqz        $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000006	# b           . + 4 + (0x6 << 2)
	.word	0x24120001	# addiu       $s2, $zero, 0x1
	jal	cd_cmd_seekl
	.word	0x27A40058	# addiu       $a0, $sp, 0x58
	.word	0x1040FFFD	# beqz        $v0, . + 4 + (-0x3 << 2)
	.word	0x00000000	# nop
	.word	0x24120001	# addiu       $s2, $zero, 0x1
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C849EC0	# lw          $a0, -0x6140($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x14520004	# bne         $v0, $s2, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0xAFB10030	# sw          $s1, 0x30($sp)
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xAFB3002C	# sw          $s3, 0x2C($sp)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C849ECC	# lw          $a0, -0x6134($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x1452FFF2	# bne         $v0, $s2, . + 4 + (-0xE << 2)
	.word	0x00000000	# nop
	.word	0x10000039	# b           . + 4 + (0x39 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C110001	# lui         $s1, 0x1
	.word	0x3631869F	# ori         $s1, $s1, 0x869F
	.word	0x02802021	# addu        $a0, $s4, $zero
	.word	0x02002821	# addu        $a1, $s0, $zero
	jal	CdRead
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x1440000A	# bnez        $v0, . + 4 + (0xA << 2)
	.word	0x00409821	# addu        $s3, $v0, $zero
	.word	0x2631FFFF	# addiu       $s1, $s1, -0x1
	.word	0x1A200007	# blez        $s1, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x02802021	# addu        $a0, $s4, $zero
	.word	0x02002821	# addu        $a1, $s0, $zero
	jal	CdRead
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x1040FFF8	# beqz        $v0, . + 4 + (-0x8 << 2)
	.word	0x00409821	# addu        $s3, $v0, $zero
	.word	0x1A200022	# blez        $s1, . + 4 + (0x22 << 2)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C849EC0	# lw          $a0, -0x6140($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x14520006	# bne         $v0, $s2, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x1A000003	# blez        $s0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000017	# b           . + 4 + (0x17 << 2)
	.word	0x02809821	# addu        $s3, $s4, $zero
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C849ECC	# lw          $a0, -0x6134($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x14520005	# bne         $v0, $s2, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x8FB10030	# lw          $s1, 0x30($sp)
	.word	0x8FB3002C	# lw          $s3, 0x2C($sp)
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C849EC8	# lw          $a0, -0x6138($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x14520005	# bne         $v0, $s2, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x8FB10030	# lw          $s1, 0x30($sp)
	.word	0x8FB3002C	# lw          $s3, 0x2C($sp)
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x1E20FFE0	# bgtz        $s1, . + 4 + (-0x20 << 2)
	.word	0x00000000	# nop
	.word	0x02601021	# addu        $v0, $s3, $zero
	.word	0x8FB3002C	# lw          $s3, 0x2C($sp)
	.word	0x8FB10030	# lw          $s1, 0x30($sp)
	.word	0x00000000	# nop
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x8FB2001C	# lw          $s2, 0x1C($sp)
	.word	0x8FB40020	# lw          $s4, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0060	# addiu       $sp, $sp, 0x60
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.end	disc_read_sector
	.set	reorder
