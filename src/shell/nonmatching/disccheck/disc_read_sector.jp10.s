/*
 * disc_read_sector: NON_MATCHING in src/shell/disccheck.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	disc_read_sector 2
disc_read_sector:
	.frame	$sp, 0, $31
	.word	0x27BDFF98	# addiu       $sp, $sp, -0x68
	.word	0xAFB6002C	# sw          $s6, 0x2C($sp)
	.word	0xAFB70030	# sw          $s7, 0x30($sp)
	.word	0xAFB50028	# sw          $s5, 0x28($sp)
	.word	0xAFB40024	# sw          $s4, 0x24($sp)
	.word	0xAFB30020	# sw          $s3, 0x20($sp)
	.word	0xAFBF0034	# sw          $ra, 0x34($sp)
	.word	0xAFB2001C	# sw          $s2, 0x1C($sp)
	.word	0x00A0B021	# addu        $s6, $a1, $zero
	.word	0xAFB10018	# sw          $s1, 0x18($sp)
	.word	0x0080A021	# addu        $s4, $a0, $zero
	.word	0x00C0A821	# addu        $s5, $a2, $zero
	.word	0xAFB00014	# sw          $s0, 0x14($sp)
	.word	0x0000B821	# addu        $s7, $zero, $zero
	.word	0x26D60096	# addiu       $s6, $s6, 0x96
	.word	0x24130001	# addiu       $s3, $zero, 0x1
	.word	0x2AE2000A	# slti        $v0, $s7, 0xA
	.word	0x14400003	# bnez        $v0, . + 4 + (0x3 << 2)
	.word	0x26F70001	# addiu       $s7, $s7, 0x1
	.word	0x100000DB	# b           . + 4 + (0xDB << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x24011194	# addiu       $at, $zero, 0x1194
	.word	0x02C1001A	# div         $zero, $s6, $at
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x27A40060	# addiu       $a0, $sp, 0x60
	.word	0x00007012	# mflo        $t6
	.word	0xAFAE0040	# sw          $t6, 0x40($sp)
	.word	0x8FAF0040	# lw          $t7, 0x40($sp)
	.word	0x8FB90040	# lw          $t9, 0x40($sp)
	.word	0x01E1001A	# div         $zero, $t7, $at
	.word	0x8FAB0040	# lw          $t3, 0x40($sp)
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
	.word	0x02CCB023	# subu        $s6, $s6, $t4
	.word	0x0000C010	# mfhi        $t8
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x0321001A	# div         $zero, $t9, $at
	.word	0x2401004B	# addiu       $at, $zero, 0x4B
	.word	0x00004012	# mflo        $t0
	.word	0x00084900	# sll         $t1, $t0, 4
	.word	0x03095021	# addu        $t2, $t8, $t1
	.word	0x02C1001A	# div         $zero, $s6, $at
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0xA3AA0060	# sb          $t2, 0x60($sp)
	.word	0x00006812	# mflo        $t5
	.word	0xAFAD0040	# sw          $t5, 0x40($sp)
	.word	0x8FAE0040	# lw          $t6, 0x40($sp)
	.word	0x8FB90040	# lw          $t9, 0x40($sp)
	.word	0x01C1001A	# div         $zero, $t6, $at
	.word	0x8FAA0040	# lw          $t2, 0x40($sp)
	.word	0x00000000	# nop
	.word	0x000A5880	# sll         $t3, $t2, 2
	.word	0x016A5821	# addu        $t3, $t3, $t2
	.word	0x000B5880	# sll         $t3, $t3, 2
	.word	0x016A5823	# subu        $t3, $t3, $t2
	.word	0x000B5880	# sll         $t3, $t3, 2
	.word	0x016A5823	# subu        $t3, $t3, $t2
	.word	0x02CB6023	# subu        $t4, $s6, $t3
	.word	0xAFAC0040	# sw          $t4, 0x40($sp)
	.word	0x8FAD0040	# lw          $t5, 0x40($sp)
	.word	0x00007810	# mfhi        $t7
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x0321001A	# div         $zero, $t9, $at
	.word	0x8FB90040	# lw          $t9, 0x40($sp)
	.word	0x00004012	# mflo        $t0
	.word	0x0008C100	# sll         $t8, $t0, 4
	.word	0x01F84821	# addu        $t1, $t7, $t8
	.word	0x01A1001A	# div         $zero, $t5, $at
	.word	0xA3A90061	# sb          $t1, 0x61($sp)
	.word	0x00007010	# mfhi        $t6
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x0321001A	# div         $zero, $t9, $at
	.word	0x00004012	# mflo        $t0
	.word	0x00087900	# sll         $t7, $t0, 4
	.word	0x01CFC021	# addu        $t8, $t6, $t7
	jal	cd_cmd_seekl
	.word	0xA3B80062	# sb          $t8, 0x62($sp)
	.word	0x14400005	# bnez        $v0, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	cd_cmd_seekl
	.word	0x27A40060	# addiu       $a0, $sp, 0x60
	.word	0x1040FFFD	# beqz        $v0, . + 4 + (-0x3 << 2)
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84CC9C	# lw          $a0, -0x3364($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x14530005	# bne         $v0, $s3, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x3C120001	# lui         $s2, 0x1
	.word	0x3652869F	# ori         $s2, $s2, 0x869F
	.word	0x1000002B	# b           . + 4 + (0x2B << 2)
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84CCA8	# lw          $a0, -0x3358($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x1453FFF1	# bne         $v0, $s3, . + 4 + (-0xF << 2)
	.word	0x00000000	# nop
	.word	0x27A40048	# addiu       $a0, $sp, 0x48
	jal	cd_get_error
	.word	0x27A50044	# addiu       $a1, $sp, 0x44
	.word	0x14400007	# bnez        $v0, . + 4 + (0x7 << 2)
	.word	0x93A20048	# lbu         $v0, 0x48($sp)
	.word	0x27A40048	# addiu       $a0, $sp, 0x48
	jal	cd_get_error
	.word	0x27A50044	# addiu       $a1, $sp, 0x44
	.word	0x1040FFFD	# beqz        $v0, . + 4 + (-0x3 << 2)
	.word	0x27A40048	# addiu       $a0, $sp, 0x48
	.word	0x93A20048	# lbu         $v0, 0x48($sp)
	.word	0x00000000	# nop
	.word	0x30490001	# andi        $t1, $v0, 0x1
	.word	0x11200007	# beqz        $t1, . + 4 + (0x7 << 2)
	.word	0x304C0004	# andi        $t4, $v0, 0x4
	.word	0x93AA0044	# lbu         $t2, 0x44($sp)
	.word	0x00000000	# nop
	.word	0x314B0080	# andi        $t3, $t2, 0x80
	.word	0x1560FF8F	# bnez        $t3, . + 4 + (-0x71 << 2)
	.word	0x00000000	# nop
	.word	0x304C0004	# andi        $t4, $v0, 0x4
	.word	0x1180000C	# beqz        $t4, . + 4 + (0xC << 2)
	.word	0x3C120001	# lui         $s2, 0x1
	.word	0x93AD0044	# lbu         $t5, 0x44($sp)
	.word	0x00000000	# nop
	.word	0x31B90008	# andi        $t9, $t5, 0x8
	.word	0x13200007	# beqz        $t9, . + 4 + (0x7 << 2)
	.word	0x3C120001	# lui         $s2, 0x1
	.word	0x24040042	# addiu       $a0, $zero, 0x42
	jal	func_8005ABA0
	.word	0x2405038D	# addiu       $a1, $zero, 0x38D
	.word	0x1000FFD0	# b           . + 4 + (-0x30 << 2)
	.word	0x00000000	# nop
	.word	0x3C120001	# lui         $s2, 0x1
	.word	0x3652869F	# ori         $s2, $s2, 0x869F
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x02802021	# addu        $a0, $s4, $zero
	.word	0x02A02821	# addu        $a1, $s5, $zero
	jal	CdRead
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x1440000A	# bnez        $v0, . + 4 + (0xA << 2)
	.word	0x00408021	# addu        $s0, $v0, $zero
	.word	0x2652FFFF	# addiu       $s2, $s2, -0x1
	.word	0x1A400007	# blez        $s2, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x02802021	# addu        $a0, $s4, $zero
	.word	0x02A02821	# addu        $a1, $s5, $zero
	jal	CdRead
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x1040FFF8	# beqz        $v0, . + 4 + (-0x8 << 2)
	.word	0x00408021	# addu        $s0, $v0, $zero
	.word	0x1A40004D	# blez        $s2, . + 4 + (0x4D << 2)
	.word	0x02001021	# addu        $v0, $s0, $zero
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84CC9C	# lw          $a0, -0x3364($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x14530007	# bne         $v0, $s3, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x2A210002	# slti        $at, $s1, 0x2
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000040	# b           . + 4 + (0x40 << 2)
	.word	0x02808021	# addu        $s0, $s4, $zero
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84CC98	# lw          $a0, -0x3368($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x14530007	# bne         $v0, $s3, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x2A210002	# slti        $at, $s1, 0x2
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000034	# b           . + 4 + (0x34 << 2)
	.word	0x02808021	# addu        $s0, $s4, $zero
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84CCA8	# lw          $a0, -0x3358($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x14530024	# bne         $v0, $s3, . + 4 + (0x24 << 2)
	.word	0x00000000	# nop
	.word	0x27A40048	# addiu       $a0, $sp, 0x48
	jal	cd_get_error
	.word	0x27A50044	# addiu       $a1, $sp, 0x44
	.word	0x14400006	# bnez        $v0, . + 4 + (0x6 << 2)
	.word	0x00408021	# addu        $s0, $v0, $zero
	.word	0x27A40048	# addiu       $a0, $sp, 0x48
	jal	cd_get_error
	.word	0x27A50044	# addiu       $a1, $sp, 0x44
	.word	0x1040FFFC	# beqz        $v0, . + 4 + (-0x4 << 2)
	.word	0x00408021	# addu        $s0, $v0, $zero
	.word	0x93A20048	# lbu         $v0, 0x48($sp)
	.word	0x00000000	# nop
	.word	0x30480001	# andi        $t0, $v0, 0x1
	.word	0x11000007	# beqz        $t0, . + 4 + (0x7 << 2)
	.word	0x30580004	# andi        $t8, $v0, 0x4
	.word	0x93AE0044	# lbu         $t6, 0x44($sp)
	.word	0x00000000	# nop
	.word	0x31CF0080	# andi        $t7, $t6, 0x80
	.word	0x15E0FF3C	# bnez        $t7, . + 4 + (-0xC4 << 2)
	.word	0x00000000	# nop
	.word	0x30580004	# andi        $t8, $v0, 0x4
	.word	0x1300000B	# beqz        $t8, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x93A90044	# lbu         $t1, 0x44($sp)
	.word	0x00000000	# nop
	.word	0x312A0008	# andi        $t2, $t1, 0x8
	.word	0x11400006	# beqz        $t2, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x24040042	# addiu       $a0, $zero, 0x42
	jal	func_8005ABA0
	.word	0x2405038D	# addiu       $a1, $zero, 0x38D
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0x2410FFFF	# addiu       $s0, $zero, -0x1
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C84CCA4	# lw          $a0, -0x335C($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x14530003	# bne         $v0, $s3, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x1E40FFB6	# bgtz        $s2, . + 4 + (-0x4A << 2)
	.word	0x00000000	# nop
	.word	0x02001021	# addu        $v0, $s0, $zero
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x8FB00014	# lw          $s0, 0x14($sp)
	.word	0x8FB10018	# lw          $s1, 0x18($sp)
	.word	0x8FB2001C	# lw          $s2, 0x1C($sp)
	.word	0x8FB30020	# lw          $s3, 0x20($sp)
	.word	0x8FB40024	# lw          $s4, 0x24($sp)
	.word	0x8FB50028	# lw          $s5, 0x28($sp)
	.word	0x8FB6002C	# lw          $s6, 0x2C($sp)
	.word	0x8FB70030	# lw          $s7, 0x30($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0068	# addiu       $sp, $sp, 0x68
	.word	0x00000000	# nop
	.end	disc_read_sector
	.set	reorder
