/*
 * mc_load_file_headers_step: NON_MATCHING in src/shell/memcard.c; its words as the ROM has them (v43).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	mc_load_file_headers_step 2
mc_load_file_headers_step:
	.frame	$sp, 0, $31
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCEA3D0	# lw          $t6, -0x5C30($t6)
	.word	0x27BDFF58	# addiu       $sp, $sp, -0xA8
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x11C0017B	# beqz        $t6, . + 4 + (0x17B << 2)
	.word	0x00805021	# addu        $t2, $a0, $zero
	.word	0x000A7880	# sll         $t7, $t2, 2
	.word	0x01EA7821	# addu        $t7, $t7, $t2
	.word	0x3C18800A	# lui         $t8, 0x800A
	.word	0x2718A678	# addiu       $t8, $t8, -0x5988
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01F84821	# addu        $t1, $t7, $t8
	.word	0x8D22000C	# lw          $v0, 0xC($t1)
	.word	0x00000000	# nop
	.word	0x1C400004	# bgtz        $v0, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x24590001	# addiu       $t9, $v0, 0x1
	.word	0x1000016E	# b           . + 4 + (0x16E << 2)
	.word	0xAD39000C	# sw          $t9, 0xC($t1)
	.word	0xAFA90050	# sw          $t1, 0x50($sp)
	.word	0x01402021	# addu        $a0, $t2, $zero
	jal	mc_poll_card_event
	.word	0xAFAA00A8	# sw          $t2, 0xA8($sp)
	.word	0x8FA90050	# lw          $t1, 0x50($sp)
	.word	0x8FAA00A8	# lw          $t2, 0xA8($sp)
	.word	0x2401FFFE	# addiu       $at, $zero, -0x2
	.word	0x14410003	# bne         $v0, $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000163	# b           . + 4 + (0x163 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0xAD20000C	# sw          $zero, 0xC($t1)
	.word	0x3C0B800A	# lui         $t3, 0x800A
	.word	0x8D6BA688	# lw          $t3, -0x5978($t3)
	.word	0x2403FFFF	# addiu       $v1, $zero, -0x1
	.word	0x1563000D	# bne         $t3, $v1, . + 4 + (0xD << 2)
	.word	0x00000000	# nop
	.word	0x3C0C800A	# lui         $t4, 0x800A
	.word	0x8D8CA69C	# lw          $t4, -0x5964($t4)
	.word	0x00000000	# nop
	.word	0x15830008	# bne         $t4, $v1, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	jal	mc_build_card_labels
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	mc_build_card_labels
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000151	# b           . + 4 + (0x151 << 2)
	.word	0xAC20A3D0	# sw          $zero, -0x5C30($at)
	.word	0x8D220010	# lw          $v0, 0x10($t1)
	.word	0x00000000	# nop
	.word	0x1062014E	# beq         $v1, $v0, . + 4 + (0x14E << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0xAFB30030	# sw          $s3, 0x30($sp)
	.word	0x25CE6A58	# addiu       $t6, $t6, 0x6A58
	.word	0x000A6880	# sll         $t5, $t2, 2
	.word	0x01AE9821	# addu        $s3, $t5, $t6
	.word	0x8E6F0000	# lw          $t7, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x01E2082A	# slt         $at, $t7, $v0
	.word	0x1420013B	# bnez        $at, . + 4 + (0x13B << 2)
	.word	0x00000000	# nop
	.word	0xAFB1002C	# sw          $s1, 0x2C($sp)
	.word	0x1540000C	# bnez        $t2, . + 4 + (0xC << 2)
	.word	0xAFB20028	# sw          $s2, 0x28($sp)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0xAFA90050	# sw          $t1, 0x50($sp)
	.word	0x24A5A260	# addiu       $a1, $a1, -0x5DA0
	.word	0x27A40068	# addiu       $a0, $sp, 0x68
	jal	A_strcpy
	.word	0xAFAA00A8	# sw          $t2, 0xA8($sp)
	.word	0x8FA90050	# lw          $t1, 0x50($sp)
	.word	0x8FAA00A8	# lw          $t2, 0xA8($sp)
	.word	0x2418001E	# addiu       $t8, $zero, 0x1E
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0xAFB80064	# sw          $t8, 0x64($sp)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0xAFA90050	# sw          $t1, 0x50($sp)
	.word	0x24A5A268	# addiu       $a1, $a1, -0x5D98
	.word	0x27A40068	# addiu       $a0, $sp, 0x68
	jal	A_strcpy
	.word	0xAFAA00A8	# sw          $t2, 0xA8($sp)
	.word	0x2419003C	# addiu       $t9, $zero, 0x3C
	.word	0x8FA90050	# lw          $t1, 0x50($sp)
	.word	0x8FAA00A8	# lw          $t2, 0xA8($sp)
	.word	0xAFB90064	# sw          $t9, 0x64($sp)
	.word	0x8D2D0010	# lw          $t5, 0x10($t1)
	.word	0x000A5880	# sll         $t3, $t2, 2
	.word	0x016A5823	# subu        $t3, $t3, $t2
	.word	0x000D7080	# sll         $t6, $t5, 2
	.word	0x8D320004	# lw          $s2, 0x4($t1)
	.word	0x000B58C0	# sll         $t3, $t3, 3
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x016A5823	# subu        $t3, $t3, $t2
	.word	0x3C0C8013	# lui         $t4, 0x8013
	.word	0x258CB39C	# addiu       $t4, $t4, -0x4C64
	.word	0x000B5980	# sll         $t3, $t3, 6
	.word	0x01CD7023	# subu        $t6, $t6, $t5
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x016C1021	# addu        $v0, $t3, $t4
	.word	0xAFA20044	# sw          $v0, 0x44($sp)
	.word	0xAFAA00A8	# sw          $t2, 0xA8($sp)
	.word	0x004E2821	# addu        $a1, $v0, $t6
	.word	0xAFA90050	# sw          $t1, 0x50($sp)
	.word	0x27A40068	# addiu       $a0, $sp, 0x68
	jal	func_8005AA90
	.word	0x2652FFFF	# addiu       $s2, $s2, -0x1
	.word	0x8FAA00A8	# lw          $t2, 0xA8($sp)
	.word	0x0012C240	# sll         $t8, $s2, 9
	.word	0x000A7900	# sll         $t7, $t2, 4
	.word	0x01EA7823	# subu        $t7, $t7, $t2
	.word	0x000F7A40	# sll         $t7, $t7, 9
	.word	0x3C0B8009	# lui         $t3, 0x8009
	.word	0x256B6A60	# addiu       $t3, $t3, 0x6A60
	.word	0x01F8C821	# addu        $t9, $t7, $t8
	.word	0x8FA90050	# lw          $t1, 0x50($sp)
	.word	0x032B8821	# addu        $s1, $t9, $t3
	.word	0x02202821	# addu        $a1, $s1, $zero
	jal	mc_read_file_header
	.word	0x27A40068	# addiu       $a0, $sp, 0x68
	.word	0x8FA90050	# lw          $t1, 0x50($sp)
	.word	0x8FAA00A8	# lw          $t2, 0xA8($sp)
	.word	0x10400042	# beqz        $v0, . + 4 + (0x42 << 2)
	.word	0x00000000	# nop
	.word	0x8D320010	# lw          $s2, 0x10($t1)
	.word	0x8E6C0000	# lw          $t4, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x024C082A	# slt         $at, $s2, $t4
	.word	0x1020002A	# beqz        $at, . + 4 + (0x2A << 2)
	.word	0x00125880	# sll         $t3, $s2, 2
	.word	0x000A6880	# sll         $t5, $t2, 2
	.word	0x00127080	# sll         $t6, $s2, 2
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x01AA6823	# subu        $t5, $t5, $t2
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x000A5880	# sll         $t3, $t2, 2
	.word	0x00126080	# sll         $t4, $s2, 2
	.word	0x01926023	# subu        $t4, $t4, $s2
	.word	0x016A5823	# subu        $t3, $t3, $t2
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x01AA6823	# subu        $t5, $t5, $t2
	.word	0x000D6980	# sll         $t5, $t5, 6
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x000B58C0	# sll         $t3, $t3, 3
	.word	0x000C60C0	# sll         $t4, $t4, 3
	.word	0x01926023	# subu        $t4, $t4, $s2
	.word	0x016A5823	# subu        $t3, $t3, $t2
	.word	0x01AE7821	# addu        $t7, $t5, $t6
	.word	0x000B5980	# sll         $t3, $t3, 6
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x3C198013	# lui         $t9, 0x8013
	.word	0x2739B380	# addiu       $t9, $t9, -0x4C80
	.word	0x016C6821	# addu        $t5, $t3, $t4
	.word	0x25AE0078	# addiu       $t6, $t5, 0x78
	.word	0x25F8001C	# addiu       $t8, $t7, 0x1C
	.word	0xAFB00024	# sw          $s0, 0x24($sp)
	.word	0x03198021	# addu        $s0, $t8, $t9
	.word	0x01D98821	# addu        $s1, $t6, $t9
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	A_strcpy
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x8E6F0000	# lw          $t7, 0x0($s3)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x024F082A	# slt         $at, $s2, $t7
	.word	0x2610005C	# addiu       $s0, $s0, 0x5C
	.word	0x1420FFF8	# bnez        $at, . + 4 + (-0x8 << 2)
	.word	0x2631005C	# addiu       $s1, $s1, 0x5C
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x00000000	# nop
	.word	0x00125880	# sll         $t3, $s2, 2
	.word	0x01725823	# subu        $t3, $t3, $s2
	.word	0x000B58C0	# sll         $t3, $t3, 3
	.word	0x8FB80044	# lw          $t8, 0x44($sp)
	.word	0x01725823	# subu        $t3, $t3, $s2
	.word	0x000B5880	# sll         $t3, $t3, 2
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A5A270	# addiu       $a1, $a1, -0x5D90
	jal	A_strcpy
	.word	0x030B2021	# addu        $a0, $t8, $t3
	.word	0x8E6C0000	# lw          $t4, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x258DFFFF	# addiu       $t5, $t4, -0x1
	.word	0xAE6D0000	# sw          $t5, 0x0($s3)
	.word	0x8FB30030	# lw          $s3, 0x30($sp)
	.word	0x8FB20028	# lw          $s2, 0x28($sp)
	.word	0x8FB1002C	# lw          $s1, 0x2C($sp)
	.word	0x100000C4	# b           . + 4 + (0xC4 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x82220002	# lb          $v0, 0x2($s1)
	.word	0x00000000	# nop
	.word	0x28410011	# slti        $at, $v0, 0x11
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x28410014	# slti        $at, $v0, 0x14
	.word	0x14200042	# bnez        $at, . + 4 + (0x42 << 2)
	.word	0x00000000	# nop
	.word	0x8D320010	# lw          $s2, 0x10($t1)
	.word	0x8E6E0000	# lw          $t6, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x024E082A	# slt         $at, $s2, $t6
	.word	0x1020002A	# beqz        $at, . + 4 + (0x2A << 2)
	.word	0x00126880	# sll         $t5, $s2, 2
	.word	0x000AC880	# sll         $t9, $t2, 2
	.word	0x00127880	# sll         $t7, $s2, 2
	.word	0x01F27823	# subu        $t7, $t7, $s2
	.word	0x032AC823	# subu        $t9, $t9, $t2
	.word	0x0019C8C0	# sll         $t9, $t9, 3
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x000A6880	# sll         $t5, $t2, 2
	.word	0x00127080	# sll         $t6, $s2, 2
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x01AA6823	# subu        $t5, $t5, $t2
	.word	0x01F27823	# subu        $t7, $t7, $s2
	.word	0x032AC823	# subu        $t9, $t9, $t2
	.word	0x0019C980	# sll         $t9, $t9, 6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x01AA6823	# subu        $t5, $t5, $t2
	.word	0x032FC021	# addu        $t8, $t9, $t7
	.word	0x000D6980	# sll         $t5, $t5, 6
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x3C0C8013	# lui         $t4, 0x8013
	.word	0x258CB380	# addiu       $t4, $t4, -0x4C80
	.word	0x01AEC821	# addu        $t9, $t5, $t6
	.word	0x272F0078	# addiu       $t7, $t9, 0x78
	.word	0x270B001C	# addiu       $t3, $t8, 0x1C
	.word	0xAFB00024	# sw          $s0, 0x24($sp)
	.word	0x016C8021	# addu        $s0, $t3, $t4
	.word	0x01EC8821	# addu        $s1, $t7, $t4
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	A_strcpy
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x8E780000	# lw          $t8, 0x0($s3)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x0258082A	# slt         $at, $s2, $t8
	.word	0x2610005C	# addiu       $s0, $s0, 0x5C
	.word	0x1420FFF8	# bnez        $at, . + 4 + (-0x8 << 2)
	.word	0x2631005C	# addiu       $s1, $s1, 0x5C
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x00000000	# nop
	.word	0x00126880	# sll         $t5, $s2, 2
	.word	0x01B26823	# subu        $t5, $t5, $s2
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x8FAB0044	# lw          $t3, 0x44($sp)
	.word	0x01B26823	# subu        $t5, $t5, $s2
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A5A274	# addiu       $a1, $a1, -0x5D8C
	jal	A_strcpy
	.word	0x016D2021	# addu        $a0, $t3, $t5
	.word	0x8E6E0000	# lw          $t6, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x25D9FFFF	# addiu       $t9, $t6, -0x1
	.word	0xAE790000	# sw          $t9, 0x0($s3)
	.word	0x8FB30030	# lw          $s3, 0x30($sp)
	.word	0x8FB20028	# lw          $s2, 0x28($sp)
	.word	0x8FB1002C	# lw          $s1, 0x2C($sp)
	.word	0x1000007C	# b           . + 4 + (0x7C << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x8D220010	# lw          $v0, 0x10($t1)
	.word	0x000A7880	# sll         $t7, $t2, 2
	.word	0x01EA7823	# subu        $t7, $t7, $t2
	.word	0x0002C080	# sll         $t8, $v0, 2
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x0302C023	# subu        $t8, $t8, $v0
	.word	0x0018C0C0	# sll         $t8, $t8, 3
	.word	0x01EA7823	# subu        $t7, $t7, $t2
	.word	0x3C0C8013	# lui         $t4, 0x8013
	.word	0x258CB380	# addiu       $t4, $t4, -0x4C80
	.word	0x000F7980	# sll         $t7, $t7, 6
	.word	0x0302C023	# subu        $t8, $t8, $v0
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x01EC2021	# addu        $a0, $t7, $t4
	.word	0x00984021	# addu        $t0, $a0, $t8
	.word	0x8D0B0014	# lw          $t3, 0x14($t0)
	.word	0x00000000	# nop
	.word	0xA22B0003	# sb          $t3, 0x3($s1)
	.word	0x82230003	# lb          $v1, 0x3($s1)
	.word	0x00000000	# nop
	.word	0x18600003	# blez        $v1, . + 4 + (0x3 << 2)
	.word	0x28610010	# slti        $at, $v1, 0x10
	.word	0x14200033	# bnez        $at, . + 4 + (0x33 << 2)
	.word	0x00000000	# nop
	.word	0x8E6D0000	# lw          $t5, 0x0($s3)
	.word	0x00409021	# addu        $s2, $v0, $zero
	.word	0x024D082A	# slt         $at, $s2, $t5
	.word	0x1020001C	# beqz        $at, . + 4 + (0x1C << 2)
	.word	0x0012C080	# sll         $t8, $s2, 2
	.word	0x00127080	# sll         $t6, $s2, 2
	.word	0x0012C880	# sll         $t9, $s2, 2
	.word	0x0332C823	# subu        $t9, $t9, $s2
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x0019C8C0	# sll         $t9, $t9, 3
	.word	0x0332C823	# subu        $t9, $t9, $s2
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0xAFB00024	# sw          $s0, 0x24($sp)
	.word	0x008E8021	# addu        $s0, $a0, $t6
	.word	0x00998821	# addu        $s1, $a0, $t9
	.word	0x26310078	# addiu       $s1, $s1, 0x78
	.word	0x2610001C	# addiu       $s0, $s0, 0x1C
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	A_strcpy
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x8E6F0000	# lw          $t7, 0x0($s3)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x024F082A	# slt         $at, $s2, $t7
	.word	0x2610005C	# addiu       $s0, $s0, 0x5C
	.word	0x1420FFF8	# bnez        $at, . + 4 + (-0x8 << 2)
	.word	0x2631005C	# addiu       $s1, $s1, 0x5C
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x00000000	# nop
	.word	0x0012C080	# sll         $t8, $s2, 2
	.word	0x0312C023	# subu        $t8, $t8, $s2
	.word	0x0018C0C0	# sll         $t8, $t8, 3
	.word	0x8FAC0044	# lw          $t4, 0x44($sp)
	.word	0x0312C023	# subu        $t8, $t8, $s2
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A5A278	# addiu       $a1, $a1, -0x5D88
	jal	A_strcpy
	.word	0x01982021	# addu        $a0, $t4, $t8
	.word	0x8E6B0000	# lw          $t3, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x256DFFFF	# addiu       $t5, $t3, -0x1
	.word	0xAE6D0000	# sw          $t5, 0x0($s3)
	.word	0x8FB30030	# lw          $s3, 0x30($sp)
	.word	0x8FB20028	# lw          $s2, 0x28($sp)
	.word	0x8FB1002C	# lw          $s1, 0x2C($sp)
	.word	0x10000032	# b           . + 4 + (0x32 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0xAFB00024	# sw          $s0, 0x24($sp)
	.word	0x27390D00	# addiu       $t9, $t9, 0xD00
	.word	0x000A7080	# sll         $t6, $t2, 2
	.word	0x01D91021	# addu        $v0, $t6, $t9
	.word	0x8C4F0000	# lw          $t7, 0x0($v0)
	.word	0x82300002	# lb          $s0, 0x2($s1)
	.word	0x8D270008	# lw          $a3, 0x8($t1)
	.word	0x01E36021	# addu        $t4, $t7, $v1
	.word	0xAD030014	# sw          $v1, 0x14($t0)
	.word	0xAC4C0000	# sw          $t4, 0x0($v0)
	.word	0x2610FFF0	# addiu       $s0, $s0, -0x10
	.word	0xAFAA00A8	# sw          $t2, 0xA8($sp)
	.word	0x02003021	# addu        $a2, $s0, $zero
	.word	0xAFA90050	# sw          $t1, 0x50($sp)
	.word	0x01402021	# addu        $a0, $t2, $zero
	jal	mc_upload_icons
	.word	0x02402821	# addu        $a1, $s2, $zero
	.word	0x8FAA00A8	# lw          $t2, 0xA8($sp)
	.word	0x8FA90050	# lw          $t1, 0x50($sp)
	.word	0x8FA50064	# lw          $a1, 0x64($sp)
	.word	0x02403021	# addu        $a2, $s2, $zero
	jal	mc_create_icon_sprites
	.word	0x01402021	# addu        $a0, $t2, $zero
	.word	0x8FA90050	# lw          $t1, 0x50($sp)
	.word	0x00000000	# nop
	.word	0x8D380008	# lw          $t8, 0x8($t1)
	.word	0x8D2D0004	# lw          $t5, 0x4($t1)
	.word	0x8D390010	# lw          $t9, 0x10($t1)
	.word	0x03105821	# addu        $t3, $t8, $s0
	.word	0x25AE0001	# addiu       $t6, $t5, 0x1
	.word	0x272F0001	# addiu       $t7, $t9, 0x1
	.word	0xAD2B0008	# sw          $t3, 0x8($t1)
	.word	0xAD2E0004	# sw          $t6, 0x4($t1)
	.word	0xAD2F0010	# sw          $t7, 0x10($t1)
	.word	0x8FB20028	# lw          $s2, 0x28($sp)
	.word	0x8FB1002C	# lw          $s1, 0x2C($sp)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x8FB30030	# lw          $s3, 0x30($sp)
	.word	0x8D2C0008	# lw          $t4, 0x8($t1)
	.word	0x000AC080	# sll         $t8, $t2, 2
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x00380821	# addu        $at, $at, $t8
	.word	0xAC2C0990	# sw          $t4, 0x990($at)
	.word	0xAD230010	# sw          $v1, 0x10($t1)
	.word	0x8FB30030	# lw          $s3, 0x30($sp)
	.word	0x00000000	# nop
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD00A8	# addiu       $sp, $sp, 0xA8
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	mc_load_file_headers_step
	.set	reorder
