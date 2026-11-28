/*
 * mc_load_file_headers_step: NON_MATCHING in src/shell/memcard.c; its words as the ROM has them (eu30).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	mc_load_file_headers_step 2
mc_load_file_headers_step:
	.frame	$sp, 0, $31
	.word	0x3C0E8006	# lui         $t6, 0x8006
	.word	0x8DCE4740	# lw          $t6, 0x4740($t6)
	.word	0x27BDFF10	# addiu       $sp, $sp, -0xF0
	.word	0x11C001F2	# beqz        $t6, . + 4 + (0x1F2 << 2)
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	.word	0x00047880	# sll         $t7, $a0, 2
	.word	0x01E47821	# addu        $t7, $t7, $a0
	.word	0x3C18800B	# lui         $t8, 0x800B
	.word	0xAFB40048	# sw          $s4, 0x48($sp)
	.word	0x2718C480	# addiu       $t8, $t8, -0x3B80
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01F8A021	# addu        $s4, $t7, $t8
	.word	0x8E82000C	# lw          $v0, 0xC($s4)
	.word	0x00000000	# nop
	.word	0x1C400006	# bgtz        $v0, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x24590001	# addiu       $t9, $v0, 0x1
	.word	0xAE99000C	# sw          $t9, 0xC($s4)
	.word	0x8FB40048	# lw          $s4, 0x48($sp)
	.word	0x100001E3	# b           . + 4 + (0x1E3 << 2)
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	jal	mc_poll_card_event
	.word	0xAFA400F0	# sw          $a0, 0xF0($sp)
	.word	0x2401FFFE	# addiu       $at, $zero, -0x2
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x8FB40048	# lw          $s4, 0x48($sp)
	.word	0x100001DA	# b           . + 4 + (0x1DA << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0xAE80000C	# sw          $zero, 0xC($s4)
	.word	0x3C0A800B	# lui         $t2, 0x800B
	.word	0x8D4AC490	# lw          $t2, -0x3B70($t2)
	.word	0x2403FFFF	# addiu       $v1, $zero, -0x1
	.word	0x1543000E	# bne         $t2, $v1, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x3C0B800B	# lui         $t3, 0x800B
	.word	0x8D6BC4A4	# lw          $t3, -0x3B5C($t3)
	.word	0x00000000	# nop
	.word	0x15630009	# bne         $t3, $v1, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	jal	mc_build_card_labels
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	mc_build_card_labels
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x8FB40048	# lw          $s4, 0x48($sp)
	.word	0x100001C7	# b           . + 4 + (0x1C7 << 2)
	.word	0xAC204740	# sw          $zero, 0x4740($at)
	.word	0x8E820010	# lw          $v0, 0x10($s4)
	.word	0x00000000	# nop
	.word	0x14620005	# bne         $v1, $v0, . + 4 + (0x5 << 2)
	.word	0x8FA600F0	# lw          $a2, 0xF0($sp)
	.word	0x8FB40048	# lw          $s4, 0x48($sp)
	.word	0x100001C1	# b           . + 4 + (0x1C1 << 2)
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8FA600F0	# lw          $a2, 0xF0($sp)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0xAFB30044	# sw          $s3, 0x44($sp)
	.word	0x25ADDA80	# addiu       $t5, $t5, -0x2580
	.word	0x00066080	# sll         $t4, $a2, 2
	.word	0x018D9821	# addu        $s3, $t4, $t5
	.word	0x8E6E0000	# lw          $t6, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x01C2082A	# slt         $at, $t6, $v0
	.word	0x142001AC	# bnez        $at, . + 4 + (0x1AC << 2)
	.word	0x00000000	# nop
	.word	0xAFB0003C	# sw          $s0, 0x3C($sp)
	.word	0x14C00008	# bnez        $a2, . + 4 + (0x8 << 2)
	.word	0xAFB20038	# sw          $s2, 0x38($sp)
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A54590	# addiu       $a1, $a1, 0x4590
	jal	A_strcpy
	.word	0x27A400B0	# addiu       $a0, $sp, 0xB0
	.word	0x240F001E	# addiu       $t7, $zero, 0x1E
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0xAFAF00AC	# sw          $t7, 0xAC($sp)
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A54598	# addiu       $a1, $a1, 0x4598
	jal	A_strcpy
	.word	0x27A400B0	# addiu       $a0, $sp, 0xB0
	.word	0x2418003C	# addiu       $t8, $zero, 0x3C
	.word	0xAFB800AC	# sw          $t8, 0xAC($sp)
	.word	0x8E990004	# lw          $t9, 0x4($s4)
	.word	0x8FAB00F0	# lw          $t3, 0xF0($sp)
	.word	0x272AFFFF	# addiu       $t2, $t9, -0x1
	.word	0xAFAA00A8	# sw          $t2, 0xA8($sp)
	.word	0x8E8E0010	# lw          $t6, 0x10($s4)
	.word	0x000B6080	# sll         $t4, $t3, 2
	.word	0x018B6023	# subu        $t4, $t4, $t3
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x000C60C0	# sll         $t4, $t4, 3
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x3C0D800B	# lui         $t5, 0x800B
	.word	0x018B6023	# subu        $t4, $t4, $t3
	.word	0x000C6180	# sll         $t4, $t4, 6
	.word	0x25AD91BC	# addiu       $t5, $t5, -0x6E44
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x018D1021	# addu        $v0, $t4, $t5
	.word	0x004F2821	# addu        $a1, $v0, $t7
	.word	0xAFA2005C	# sw          $v0, 0x5C($sp)
	jal	func_8005AA90
	.word	0x27A400B0	# addiu       $a0, $sp, 0xB0
	.word	0x8FB800F0	# lw          $t8, 0xF0($sp)
	.word	0x8FAA00A8	# lw          $t2, 0xA8($sp)
	.word	0x0018C900	# sll         $t9, $t8, 4
	.word	0x0338C823	# subu        $t9, $t9, $t8
	.word	0x0019CA40	# sll         $t9, $t9, 9
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x000A5A40	# sll         $t3, $t2, 9
	.word	0x032B6021	# addu        $t4, $t9, $t3
	.word	0x25ADDA88	# addiu       $t5, $t5, -0x2578
	.word	0x018D8021	# addu        $s0, $t4, $t5
	.word	0x02002821	# addu        $a1, $s0, $zero
	jal	mc_read_file_header
	.word	0x27A400B0	# addiu       $a0, $sp, 0xB0
	.word	0x10400044	# beqz        $v0, . + 4 + (0x44 << 2)
	.word	0x00000000	# nop
	.word	0x8E920010	# lw          $s2, 0x10($s4)
	.word	0x8E6E0000	# lw          $t6, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x024E082A	# slt         $at, $s2, $t6
	.word	0x1020002B	# beqz        $at, . + 4 + (0x2B << 2)
	.word	0x0012C880	# sll         $t9, $s2, 2
	.word	0x8FA200F0	# lw          $v0, 0xF0($sp)
	.word	0x0012C080	# sll         $t8, $s2, 2
	.word	0x00027880	# sll         $t7, $v0, 2
	.word	0x0312C023	# subu        $t8, $t8, $s2
	.word	0x00126880	# sll         $t5, $s2, 2
	.word	0x01E27823	# subu        $t7, $t7, $v0
	.word	0x00026080	# sll         $t4, $v0, 2
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x01B26823	# subu        $t5, $t5, $s2
	.word	0x0018C0C0	# sll         $t8, $t8, 3
	.word	0x01826023	# subu        $t4, $t4, $v0
	.word	0x000C60C0	# sll         $t4, $t4, 3
	.word	0x0312C023	# subu        $t8, $t8, $s2
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x01E27823	# subu        $t7, $t7, $v0
	.word	0x000F7980	# sll         $t7, $t7, 6
	.word	0x01B26823	# subu        $t5, $t5, $s2
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x01826023	# subu        $t4, $t4, $v0
	.word	0x000C6180	# sll         $t4, $t4, 6
	.word	0x01F85021	# addu        $t2, $t7, $t8
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x3C0B800B	# lui         $t3, 0x800B
	.word	0x256B91A0	# addiu       $t3, $t3, -0x6E60
	.word	0x018D7021	# addu        $t6, $t4, $t5
	.word	0x25CF0078	# addiu       $t7, $t6, 0x78
	.word	0x2559001C	# addiu       $t9, $t2, 0x1C
	.word	0xAFB10034	# sw          $s1, 0x34($sp)
	.word	0x01EB8821	# addu        $s1, $t7, $t3
	.word	0x032B8021	# addu        $s0, $t9, $t3
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	A_strcpy
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x8E780000	# lw          $t8, 0x0($s3)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x0258082A	# slt         $at, $s2, $t8
	.word	0x2610005C	# addiu       $s0, $s0, 0x5C
	.word	0x1420FFF8	# bnez        $at, . + 4 + (-0x8 << 2)
	.word	0x2631005C	# addiu       $s1, $s1, 0x5C
	.word	0x8FB10034	# lw          $s1, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x0012C880	# sll         $t9, $s2, 2
	.word	0x0332C823	# subu        $t9, $t9, $s2
	.word	0x0019C8C0	# sll         $t9, $t9, 3
	.word	0x8FAA005C	# lw          $t2, 0x5C($sp)
	.word	0x0332C823	# subu        $t9, $t9, $s2
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A545A0	# addiu       $a1, $a1, 0x45A0
	jal	A_strcpy
	.word	0x01592021	# addu        $a0, $t2, $t9
	.word	0x8E6C0000	# lw          $t4, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x258DFFFF	# addiu       $t5, $t4, -0x1
	.word	0xAE6D0000	# sw          $t5, 0x0($s3)
	.word	0x8FB40048	# lw          $s4, 0x48($sp)
	.word	0x8FB30044	# lw          $s3, 0x44($sp)
	.word	0x8FB20038	# lw          $s2, 0x38($sp)
	.word	0x8FB0003C	# lw          $s0, 0x3C($sp)
	.word	0x1000013E	# b           . + 4 + (0x13E << 2)
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x82020002	# lb          $v0, 0x2($s0)
	.word	0x00000000	# nop
	.word	0x28410011	# slti        $at, $v0, 0x11
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x28410014	# slti        $at, $v0, 0x14
	.word	0x14200045	# bnez        $at, . + 4 + (0x45 << 2)
	.word	0x8FA900F0	# lw          $t1, 0xF0($sp)
	.word	0x8E920010	# lw          $s2, 0x10($s4)
	.word	0x8E6E0000	# lw          $t6, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x024E082A	# slt         $at, $s2, $t6
	.word	0x1020002B	# beqz        $at, . + 4 + (0x2B << 2)
	.word	0x00125080	# sll         $t2, $s2, 2
	.word	0x8FA200F0	# lw          $v0, 0xF0($sp)
	.word	0x00125880	# sll         $t3, $s2, 2
	.word	0x00027880	# sll         $t7, $v0, 2
	.word	0x01725823	# subu        $t3, $t3, $s2
	.word	0x00126880	# sll         $t5, $s2, 2
	.word	0x01E27823	# subu        $t7, $t7, $v0
	.word	0x00026080	# sll         $t4, $v0, 2
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x01B26823	# subu        $t5, $t5, $s2
	.word	0x000B58C0	# sll         $t3, $t3, 3
	.word	0x01826023	# subu        $t4, $t4, $v0
	.word	0x000C60C0	# sll         $t4, $t4, 3
	.word	0x01725823	# subu        $t3, $t3, $s2
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x01E27823	# subu        $t7, $t7, $v0
	.word	0x000F7980	# sll         $t7, $t7, 6
	.word	0x01B26823	# subu        $t5, $t5, $s2
	.word	0x000B5880	# sll         $t3, $t3, 2
	.word	0x01826023	# subu        $t4, $t4, $v0
	.word	0x000C6180	# sll         $t4, $t4, 6
	.word	0x01EBC021	# addu        $t8, $t7, $t3
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x3C19800B	# lui         $t9, 0x800B
	.word	0x273991A0	# addiu       $t9, $t9, -0x6E60
	.word	0x018D7021	# addu        $t6, $t4, $t5
	.word	0x25CF0078	# addiu       $t7, $t6, 0x78
	.word	0x270A001C	# addiu       $t2, $t8, 0x1C
	.word	0xAFB10034	# sw          $s1, 0x34($sp)
	.word	0x01F98821	# addu        $s1, $t7, $t9
	.word	0x01598021	# addu        $s0, $t2, $t9
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	A_strcpy
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x8E6B0000	# lw          $t3, 0x0($s3)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x024B082A	# slt         $at, $s2, $t3
	.word	0x2610005C	# addiu       $s0, $s0, 0x5C
	.word	0x1420FFF8	# bnez        $at, . + 4 + (-0x8 << 2)
	.word	0x2631005C	# addiu       $s1, $s1, 0x5C
	.word	0x8FB10034	# lw          $s1, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x00125080	# sll         $t2, $s2, 2
	.word	0x01525023	# subu        $t2, $t2, $s2
	.word	0x000A50C0	# sll         $t2, $t2, 3
	.word	0x8FB8005C	# lw          $t8, 0x5C($sp)
	.word	0x01525023	# subu        $t2, $t2, $s2
	.word	0x000A5080	# sll         $t2, $t2, 2
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A545A4	# addiu       $a1, $a1, 0x45A4
	jal	A_strcpy
	.word	0x030A2021	# addu        $a0, $t8, $t2
	.word	0x8E6C0000	# lw          $t4, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x258DFFFF	# addiu       $t5, $t4, -0x1
	.word	0xAE6D0000	# sw          $t5, 0x0($s3)
	.word	0x8FB40048	# lw          $s4, 0x48($sp)
	.word	0x8FB30044	# lw          $s3, 0x44($sp)
	.word	0x8FB20038	# lw          $s2, 0x38($sp)
	.word	0x8FB0003C	# lw          $s0, 0x3C($sp)
	.word	0x100000F4	# b           . + 4 + (0xF4 << 2)
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8FA900F0	# lw          $t1, 0xF0($sp)
	.word	0x8E820010	# lw          $v0, 0x10($s4)
	.word	0x00097080	# sll         $t6, $t1, 2
	.word	0x01C97023	# subu        $t6, $t6, $t1
	.word	0x0002C880	# sll         $t9, $v0, 2
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x0322C823	# subu        $t9, $t9, $v0
	.word	0x0019C8C0	# sll         $t9, $t9, 3
	.word	0x3C0F800B	# lui         $t7, 0x800B
	.word	0x01C97023	# subu        $t6, $t6, $t1
	.word	0x000E7180	# sll         $t6, $t6, 6
	.word	0x25EF91A0	# addiu       $t7, $t7, -0x6E60
	.word	0x0322C823	# subu        $t9, $t9, $v0
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x01CF2021	# addu        $a0, $t6, $t7
	.word	0x00994021	# addu        $t0, $a0, $t9
	.word	0x8D0B0014	# lw          $t3, 0x14($t0)
	.word	0x00000000	# nop
	.word	0xA20B0003	# sb          $t3, 0x3($s0)
	.word	0x82030003	# lb          $v1, 0x3($s0)
	.word	0x00000000	# nop
	.word	0x18600003	# blez        $v1, . + 4 + (0x3 << 2)
	.word	0x28610010	# slti        $at, $v1, 0x10
	.word	0x14200034	# bnez        $at, . + 4 + (0x34 << 2)
	.word	0x00000000	# nop
	.word	0x8E780000	# lw          $t8, 0x0($s3)
	.word	0x00409021	# addu        $s2, $v0, $zero
	.word	0x0258082A	# slt         $at, $s2, $t8
	.word	0x1020001C	# beqz        $at, . + 4 + (0x1C << 2)
	.word	0x00127880	# sll         $t7, $s2, 2
	.word	0x00125080	# sll         $t2, $s2, 2
	.word	0x00126080	# sll         $t4, $s2, 2
	.word	0x01926023	# subu        $t4, $t4, $s2
	.word	0x01525023	# subu        $t2, $t2, $s2
	.word	0x000A50C0	# sll         $t2, $t2, 3
	.word	0x000C60C0	# sll         $t4, $t4, 3
	.word	0x01926023	# subu        $t4, $t4, $s2
	.word	0x01525023	# subu        $t2, $t2, $s2
	.word	0x000A5080	# sll         $t2, $t2, 2
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0xAFB10034	# sw          $s1, 0x34($sp)
	.word	0x008C8821	# addu        $s1, $a0, $t4
	.word	0x008A8021	# addu        $s0, $a0, $t2
	.word	0x2610001C	# addiu       $s0, $s0, 0x1C
	.word	0x26310078	# addiu       $s1, $s1, 0x78
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	A_strcpy
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x8E6D0000	# lw          $t5, 0x0($s3)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x024D082A	# slt         $at, $s2, $t5
	.word	0x2610005C	# addiu       $s0, $s0, 0x5C
	.word	0x1420FFF8	# bnez        $at, . + 4 + (-0x8 << 2)
	.word	0x2631005C	# addiu       $s1, $s1, 0x5C
	.word	0x8FB10034	# lw          $s1, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x00127880	# sll         $t7, $s2, 2
	.word	0x01F27823	# subu        $t7, $t7, $s2
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x8FAE005C	# lw          $t6, 0x5C($sp)
	.word	0x01F27823	# subu        $t7, $t7, $s2
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A545A8	# addiu       $a1, $a1, 0x45A8
	jal	A_strcpy
	.word	0x01CF2021	# addu        $a0, $t6, $t7
	.word	0x8E790000	# lw          $t9, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x272BFFFF	# addiu       $t3, $t9, -0x1
	.word	0xAE6B0000	# sw          $t3, 0x0($s3)
	.word	0x8FB40048	# lw          $s4, 0x48($sp)
	.word	0x8FB30044	# lw          $s3, 0x44($sp)
	.word	0x8FB20038	# lw          $s2, 0x38($sp)
	.word	0x8FB0003C	# lw          $s0, 0x3C($sp)
	.word	0x100000A8	# b           . + 4 + (0xA8 << 2)
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0xAFB10034	# sw          $s1, 0x34($sp)
	.word	0x254A16E8	# addiu       $t2, $t2, 0x16E8
	.word	0x0009C080	# sll         $t8, $t1, 2
	.word	0x030A1021	# addu        $v0, $t8, $t2
	.word	0x8C4C0000	# lw          $t4, 0x0($v0)
	.word	0x82130002	# lb          $s3, 0x2($s0)
	.word	0x8E910008	# lw          $s1, 0x8($s4)
	.word	0x01836821	# addu        $t5, $t4, $v1
	.word	0xAD030014	# sw          $v1, 0x14($t0)
	.word	0x3C128002	# lui         $s2, 0x8002
	.word	0xAC4D0000	# sw          $t5, 0x0($v0)
	.word	0x260E0080	# addiu       $t6, $s0, 0x80
	.word	0x260F0060	# addiu       $t7, $s0, 0x60
	.word	0xAFAF0014	# sw          $t7, 0x14($sp)
	.word	0xAFAE0010	# sw          $t6, 0x10($sp)
	.word	0x02402021	# addu        $a0, $s2, $zero
	.word	0x24050004	# addiu       $a1, $zero, 0x4
	.word	0x24060010	# addiu       $a2, $zero, 0x10
	.word	0x00003821	# addu        $a3, $zero, $zero
	jal	tim_build_image_packet
	.word	0x2673FFF0	# addiu       $s3, $s3, -0x10
	.word	0x8FB900F0	# lw          $t9, 0xF0($sp)
	.word	0x0011C0C0	# sll         $t8, $s1, 3
	.word	0x00195880	# sll         $t3, $t9, 2
	.word	0x01795821	# addu        $t3, $t3, $t9
	.word	0x000B5900	# sll         $t3, $t3, 4
	.word	0x01795823	# subu        $t3, $t3, $t9
	.word	0x000B5880	# sll         $t3, $t3, 2
	.word	0x0311C023	# subu        $t8, $t8, $s1
	.word	0x01795823	# subu        $t3, $t3, $t9
	.word	0x000B5900	# sll         $t3, $t3, 4
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x3C0C800B	# lui         $t4, 0x800B
	.word	0x258C9D20	# addiu       $t4, $t4, -0x62E0
	.word	0x01785021	# addu        $t2, $t3, $t8
	.word	0x014C8021	# addu        $s0, $t2, $t4
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x02402821	# addu        $a1, $s2, $zero
	jal	spr_init_from_tim
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x24050020	# addiu       $a1, $zero, 0x20
	jal	spr_set_size
	.word	0x24060020	# addiu       $a2, $zero, 0x20
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	spr_set_depth
	.word	0x24050203	# addiu       $a1, $zero, 0x203
	.word	0xAFA00074	# sw          $zero, 0x74($sp)
	.word	0x86060056	# lh          $a2, 0x56($s0)
	.word	0x86020052	# lh          $v0, 0x52($s0)
	.word	0x86030054	# lh          $v1, 0x54($s0)
	.word	0x96070058	# lhu         $a3, 0x58($s0)
	.word	0xAFA00080	# sw          $zero, 0x80($sp)
	.word	0x860D004A	# lh          $t5, 0x4A($s0)
	.word	0x26100070	# addiu       $s0, $s0, 0x70
	.word	0xA7AD0084	# sh          $t5, 0x84($sp)
	.word	0x860EFFDC	# lh          $t6, -0x24($s0)
	.word	0x24120001	# addiu       $s2, $zero, 0x1
	.word	0xA7AE0086	# sh          $t6, 0x86($sp)
	.word	0x860FFFDE	# lh          $t7, -0x22($s0)
	.word	0x00000000	# nop
	.word	0xA7AF0088	# sh          $t7, 0x88($sp)
	.word	0x8619FFE0	# lh          $t9, -0x20($s0)
	.word	0xAFA0008C	# sw          $zero, 0x8C($sp)
	.word	0xA7B9008A	# sh          $t9, 0x8A($sp)
	.word	0x860BFFD0	# lh          $t3, -0x30($s0)
	.word	0x00000000	# nop
	.word	0xA7AB0090	# sh          $t3, 0x90($sp)
	.word	0x9218FFB5	# lbu         $t8, -0x4B($s0)
	.word	0x9208FFB4	# lbu         $t0, -0x4C($s0)
	.word	0xA7B80094	# sh          $t8, 0x94($sp)
	.word	0x00000000	# nop
	.word	0x04C10002	# bgez        $a2, . + 4 + (0x2 << 2)
	.word	0x00C00821	# addu        $at, $a2, $zero
	.word	0x24210003	# addiu       $at, $at, 0x3
	.word	0x00013083	# sra         $a2, $at, 2
	.word	0x2A610002	# slti        $at, $s3, 0x2
	.word	0x10200007	# beqz        $at, . + 4 + (0x7 << 2)
	.word	0x30C6FFFF	# andi        $a2, $a2, 0xFFFF
	.word	0xA7A80092	# sh          $t0, 0x92($sp)
	.word	0xA7A7007E	# sh          $a3, 0x7E($sp)
	.word	0xA7A6007C	# sh          $a2, 0x7C($sp)
	.word	0xA7A3007A	# sh          $v1, 0x7A($sp)
	.word	0x10000035	# b           . + 4 + (0x35 << 2)
	.word	0xA7A20078	# sh          $v0, 0x78($sp)
	.word	0x8FAA00F0	# lw          $t2, 0xF0($sp)
	.word	0x8FAD00A8	# lw          $t5, 0xA8($sp)
	.word	0x000A6100	# sll         $t4, $t2, 4
	.word	0x018A6023	# subu        $t4, $t4, $t2
	.word	0x000C6240	# sll         $t4, $t4, 9
	.word	0x000D7240	# sll         $t6, $t5, 9
	.word	0x018E7821	# addu        $t7, $t4, $t6
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0xA7A3007A	# sh          $v1, 0x7A($sp)
	.word	0x256BDB08	# addiu       $t3, $t3, -0x24F8
	.word	0x25F90080	# addiu       $t9, $t7, 0x80
	.word	0xA7A6007C	# sh          $a2, 0x7C($sp)
	.word	0x032B8821	# addu        $s1, $t9, $t3
	.word	0xA7A7007E	# sh          $a3, 0x7E($sp)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0x25080010	# addiu       $t0, $t0, 0x10
	.word	0x87A3007A	# lh          $v1, 0x7A($sp)
	.word	0x97A6007C	# lhu         $a2, 0x7C($sp)
	.word	0xA7A3006E	# sh          $v1, 0x6E($sp)
	.word	0xA7A60070	# sh          $a2, 0x70($sp)
	.word	0x97A7007E	# lhu         $a3, 0x7E($sp)
	.word	0x00021400	# sll         $v0, $v0, 16
	.word	0x00084400	# sll         $t0, $t0, 16
	.word	0xA7A70072	# sh          $a3, 0x72($sp)
	.word	0x00021403	# sra         $v0, $v0, 16
	.word	0x00084403	# sra         $t0, $t0, 16
	.word	0xA7A2006C	# sh          $v0, 0x6C($sp)
	.word	0xA7A80092	# sh          $t0, 0x92($sp)
	.word	0xA7A20078	# sh          $v0, 0x78($sp)
	.word	0x27A4006C	# addiu       $a0, $sp, 0x6C
	jal	LoadImage
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x27A50074	# addiu       $a1, $sp, 0x74
	.word	0x27A60090	# addiu       $a2, $sp, 0x90
	jal	spr_init_from_image
	.word	0x24070001	# addiu       $a3, $zero, 0x1
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x24050020	# addiu       $a1, $zero, 0x20
	jal	spr_set_size
	.word	0x24060020	# addiu       $a2, $zero, 0x20
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	spr_set_depth
	.word	0x24050203	# addiu       $a1, $zero, 0x203
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x26100070	# addiu       $s0, $s0, 0x70
	.word	0x12530005	# beq         $s2, $s3, . + 4 + (0x5 << 2)
	.word	0x26310080	# addiu       $s1, $s1, 0x80
	.word	0x87A80092	# lh          $t0, 0x92($sp)
	.word	0x87A20078	# lh          $v0, 0x78($sp)
	.word	0x1000FFDC	# b           . + 4 + (-0x24 << 2)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0x8FA400F0	# lw          $a0, 0xF0($sp)
	.word	0x8FA500AC	# lw          $a1, 0xAC($sp)
	.word	0x8FA600A8	# lw          $a2, 0xA8($sp)
	jal	mc_create_icon_sprites
	.word	0x00000000	# nop
	.word	0x8E980008	# lw          $t8, 0x8($s4)
	.word	0x8E8D0004	# lw          $t5, 0x4($s4)
	.word	0x8E8E0010	# lw          $t6, 0x10($s4)
	.word	0x03135021	# addu        $t2, $t8, $s3
	.word	0x25AC0001	# addiu       $t4, $t5, 0x1
	.word	0x25CF0001	# addiu       $t7, $t6, 0x1
	.word	0xAE8A0008	# sw          $t2, 0x8($s4)
	.word	0xAE8C0004	# sw          $t4, 0x4($s4)
	.word	0xAE8F0010	# sw          $t7, 0x10($s4)
	.word	0x8FB20038	# lw          $s2, 0x38($sp)
	.word	0x8FB10034	# lw          $s1, 0x34($sp)
	.word	0x8FB0003C	# lw          $s0, 0x3C($sp)
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x8FB30044	# lw          $s3, 0x44($sp)
	.word	0x8E990008	# lw          $t9, 0x8($s4)
	.word	0x00065880	# sll         $t3, $a2, 2
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x002B0821	# addu        $at, $at, $t3
	.word	0xAC3979A0	# sw          $t9, 0x79A0($at)
	.word	0xAE830010	# sw          $v1, 0x10($s4)
	.word	0x8FB30044	# lw          $s3, 0x44($sp)
	.word	0x8FB40048	# lw          $s4, 0x48($sp)
	.word	0x00000000	# nop
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x27BD00F0	# addiu       $sp, $sp, 0xF0
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	mc_load_file_headers_step
	.set	reorder
