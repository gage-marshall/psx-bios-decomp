/*
 * mc_load_file_headers_step: NON_MATCHING in src/shell/memcard.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	mc_load_file_headers_step 2
mc_load_file_headers_step:
	.frame	$sp, 0, $31
	.word	0x3C0E8006	# lui         $t6, 0x8006
	.word	0x8DCE72D8	# lw          $t6, 0x72D8($t6)
	.word	0x27BDFF38	# addiu       $sp, $sp, -0xC8
	.word	0xAFB50030	# sw          $s5, 0x30($sp)
	.word	0x0080A821	# addu        $s5, $a0, $zero
	.word	0x11C001AC	# beqz        $t6, . + 4 + (0x1AC << 2)
	.word	0xAFBF0034	# sw          $ra, 0x34($sp)
	.word	0x00157880	# sll         $t7, $s5, 2
	.word	0x01F57821	# addu        $t7, $t7, $s5
	.word	0x3C188012	# lui         $t8, 0x8012
	.word	0xAFB40054	# sw          $s4, 0x54($sp)
	.word	0x2718ED78	# addiu       $t8, $t8, -0x1288
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01F8A021	# addu        $s4, $t7, $t8
	.word	0x8E82000C	# lw          $v0, 0xC($s4)
	.word	0x00000000	# nop
	.word	0x1C400006	# bgtz        $v0, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x24590001	# addiu       $t9, $v0, 0x1
	.word	0xAE99000C	# sw          $t9, 0xC($s4)
	.word	0x8FB40054	# lw          $s4, 0x54($sp)
	.word	0x1000019D	# b           . + 4 + (0x19D << 2)
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x0C00F821	# jal         mc_poll_card_event
	.word	0x02A02021	# addu        $a0, $s5, $zero
	.word	0x2401FFFE	# addiu       $at, $zero, -0x2
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x8FB40054	# lw          $s4, 0x54($sp)
	.word	0x10000194	# b           . + 4 + (0x194 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0xAE80000C	# sw          $zero, 0xC($s4)
	.word	0x3C088012	# lui         $t0, 0x8012
	.word	0x8D08ED88	# lw          $t0, -0x1278($t0)
	.word	0x2403FFFF	# addiu       $v1, $zero, -0x1
	.word	0x1503000E	# bne         $t0, $v1, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x3C098012	# lui         $t1, 0x8012
	.word	0x8D29ED9C	# lw          $t1, -0x1264($t1)
	.word	0x00000000	# nop
	.word	0x15230009	# bne         $t1, $v1, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	jal	mc_build_card_labels
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	mc_build_card_labels
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x8FB40054	# lw          $s4, 0x54($sp)
	.word	0x10000181	# b           . + 4 + (0x181 << 2)
	.word	0xAC2072D8	# sw          $zero, 0x72D8($at)
	.word	0x8E820010	# lw          $v0, 0x10($s4)
	.word	0x00000000	# nop
	.word	0x14620004	# bne         $v1, $v0, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x8FB40054	# lw          $s4, 0x54($sp)
	.word	0x1000017B	# b           . + 4 + (0x17B << 2)
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0xAFB3004C	# sw          $s3, 0x4C($sp)
	.word	0x256B25E0	# addiu       $t3, $t3, 0x25E0
	.word	0x00155080	# sll         $t2, $s5, 2
	.word	0x014B9821	# addu        $s3, $t2, $t3
	.word	0x8E6C0000	# lw          $t4, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x0182082A	# slt         $at, $t4, $v0
	.word	0x14200167	# bnez        $at, . + 4 + (0x167 << 2)
	.word	0x00000000	# nop
	.word	0x16A00008	# bnez        $s5, . + 4 + (0x8 << 2)
	.word	0xAFB20044	# sw          $s2, 0x44($sp)
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A57370	# addiu       $a1, $a1, 0x7370
	jal	A_strcpy
	.word	0x27A40088	# addiu       $a0, $sp, 0x88
	.word	0x240D001E	# addiu       $t5, $zero, 0x1E
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0xAFAD0084	# sw          $t5, 0x84($sp)
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A57378	# addiu       $a1, $a1, 0x7378
	jal	A_strcpy
	.word	0x27A40088	# addiu       $a0, $sp, 0x88
	.word	0x240E003C	# addiu       $t6, $zero, 0x3C
	.word	0xAFAE0084	# sw          $t6, 0x84($sp)
	.word	0x8E8F0004	# lw          $t7, 0x4($s4)
	.word	0x0015C880	# sll         $t9, $s5, 2
	.word	0x25F8FFFF	# addiu       $t8, $t7, -0x1
	.word	0xAFB80080	# sw          $t8, 0x80($sp)
	.word	0x8E890010	# lw          $t1, 0x10($s4)
	.word	0x0335C823	# subu        $t9, $t9, $s5
	.word	0x00095080	# sll         $t2, $t1, 2
	.word	0x0019C8C0	# sll         $t9, $t9, 3
	.word	0x01495023	# subu        $t2, $t2, $t1
	.word	0x000A50C0	# sll         $t2, $t2, 3
	.word	0x0335C823	# subu        $t9, $t9, $s5
	.word	0x3C088012	# lui         $t0, 0x8012
	.word	0x2508BAB4	# addiu       $t0, $t0, -0x454C
	.word	0x0019C980	# sll         $t9, $t9, 6
	.word	0x01495023	# subu        $t2, $t2, $t1
	.word	0x000A5080	# sll         $t2, $t2, 2
	.word	0x03281021	# addu        $v0, $t9, $t0
	.word	0x004A2821	# addu        $a1, $v0, $t2
	.word	0xAFA20068	# sw          $v0, 0x68($sp)
	jal	strcat
	.word	0x27A40088	# addiu       $a0, $sp, 0x88
	.word	0x8FAC0080	# lw          $t4, 0x80($sp)
	.word	0x00155900	# sll         $t3, $s5, 4
	.word	0x01755823	# subu        $t3, $t3, $s5
	.word	0x000B5A40	# sll         $t3, $t3, 9
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x000C6A40	# sll         $t5, $t4, 9
	.word	0x016D7021	# addu        $t6, $t3, $t5
	.word	0x25EF25E8	# addiu       $t7, $t7, 0x25E8
	.word	0x01CF3021	# addu        $a2, $t6, $t7
	.word	0x00C02821	# addu        $a1, $a2, $zero
	.word	0xAFA60060	# sw          $a2, 0x60($sp)
	jal	mc_read_file_header
	.word	0x27A40088	# addiu       $a0, $sp, 0x88
	.word	0x8FA60060	# lw          $a2, 0x60($sp)
	.word	0x10400044	# beqz        $v0, . + 4 + (0x44 << 2)
	.word	0x00000000	# nop
	.word	0x8E920010	# lw          $s2, 0x10($s4)
	.word	0x8E780000	# lw          $t8, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x0258082A	# slt         $at, $s2, $t8
	.word	0x1020002C	# beqz        $at, . + 4 + (0x2C << 2)
	.word	0x00124080	# sll         $t0, $s2, 2
	.word	0x0015C880	# sll         $t9, $s5, 2
	.word	0x00124080	# sll         $t0, $s2, 2
	.word	0x00155880	# sll         $t3, $s5, 2
	.word	0x00126880	# sll         $t5, $s2, 2
	.word	0x01B26823	# subu        $t5, $t5, $s2
	.word	0x01755823	# subu        $t3, $t3, $s5
	.word	0x01124023	# subu        $t0, $t0, $s2
	.word	0x0335C823	# subu        $t9, $t9, $s5
	.word	0x0019C8C0	# sll         $t9, $t9, 3
	.word	0x000840C0	# sll         $t0, $t0, 3
	.word	0x000B58C0	# sll         $t3, $t3, 3
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x01B26823	# subu        $t5, $t5, $s2
	.word	0x01755823	# subu        $t3, $t3, $s5
	.word	0x01124023	# subu        $t0, $t0, $s2
	.word	0x0335C823	# subu        $t9, $t9, $s5
	.word	0x0019C980	# sll         $t9, $t9, 6
	.word	0x00084080	# sll         $t0, $t0, 2
	.word	0x000B5980	# sll         $t3, $t3, 6
	.word	0x000D6880	# sll         $t5, $t5, 2
	.word	0x3C0C8012	# lui         $t4, 0x8012
	.word	0x258CBA98	# addiu       $t4, $t4, -0x4568
	.word	0x016D7021	# addu        $t6, $t3, $t5
	.word	0x03284821	# addu        $t1, $t9, $t0
	.word	0x252A001C	# addiu       $t2, $t1, 0x1C
	.word	0x25CF0078	# addiu       $t7, $t6, 0x78
	.word	0xAFB0003C	# sw          $s0, 0x3C($sp)
	.word	0xAFB10038	# sw          $s1, 0x38($sp)
	.word	0x01EC8821	# addu        $s1, $t7, $t4
	.word	0x014C8021	# addu        $s0, $t2, $t4
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	A_strcpy
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x8E780000	# lw          $t8, 0x0($s3)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x0258082A	# slt         $at, $s2, $t8
	.word	0x2610005C	# addiu       $s0, $s0, 0x5C
	.word	0x1420FFF8	# bnez        $at, . + 4 + (-0x8 << 2)
	.word	0x2631005C	# addiu       $s1, $s1, 0x5C
	.word	0x8FB0003C	# lw          $s0, 0x3C($sp)
	.word	0x8FB10038	# lw          $s1, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x00124080	# sll         $t0, $s2, 2
	.word	0x01124023	# subu        $t0, $t0, $s2
	.word	0x000840C0	# sll         $t0, $t0, 3
	.word	0x8FB90068	# lw          $t9, 0x68($sp)
	.word	0x01124023	# subu        $t0, $t0, $s2
	.word	0x00084080	# sll         $t0, $t0, 2
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A57380	# addiu       $a1, $a1, 0x7380
	jal	A_strcpy
	.word	0x03282021	# addu        $a0, $t9, $t0
	.word	0x8E690000	# lw          $t1, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x252AFFFF	# addiu       $t2, $t1, -0x1
	.word	0xAE6A0000	# sw          $t2, 0x0($s3)
	.word	0x8FB40054	# lw          $s4, 0x54($sp)
	.word	0x8FB3004C	# lw          $s3, 0x4C($sp)
	.word	0x8FB20044	# lw          $s2, 0x44($sp)
	.word	0x100000FA	# b           . + 4 + (0xFA << 2)
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x80C50002	# lb          $a1, 0x2($a2)
	.word	0x00000000	# nop
	.word	0x28A10011	# slti        $at, $a1, 0x11
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x28A10014	# slti        $at, $a1, 0x14
	.word	0x14200044	# bnez        $at, . + 4 + (0x44 << 2)
	.word	0x00000000	# nop
	.word	0x8E920010	# lw          $s2, 0x10($s4)
	.word	0x8E6B0000	# lw          $t3, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x024B082A	# slt         $at, $s2, $t3
	.word	0x1020002C	# beqz        $at, . + 4 + (0x2C << 2)
	.word	0x00127080	# sll         $t6, $s2, 2
	.word	0x00156880	# sll         $t5, $s5, 2
	.word	0x00127080	# sll         $t6, $s2, 2
	.word	0x0015C880	# sll         $t9, $s5, 2
	.word	0x00124080	# sll         $t0, $s2, 2
	.word	0x01124023	# subu        $t0, $t0, $s2
	.word	0x0335C823	# subu        $t9, $t9, $s5
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x01B56823	# subu        $t5, $t5, $s5
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x0019C8C0	# sll         $t9, $t9, 3
	.word	0x000840C0	# sll         $t0, $t0, 3
	.word	0x01124023	# subu        $t0, $t0, $s2
	.word	0x0335C823	# subu        $t9, $t9, $s5
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x01B56823	# subu        $t5, $t5, $s5
	.word	0x000D6980	# sll         $t5, $t5, 6
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x0019C980	# sll         $t9, $t9, 6
	.word	0x00084080	# sll         $t0, $t0, 2
	.word	0x3C188012	# lui         $t8, 0x8012
	.word	0x2718BA98	# addiu       $t8, $t8, -0x4568
	.word	0x03284821	# addu        $t1, $t9, $t0
	.word	0x01AE7821	# addu        $t7, $t5, $t6
	.word	0x25EC001C	# addiu       $t4, $t7, 0x1C
	.word	0x252A0078	# addiu       $t2, $t1, 0x78
	.word	0xAFB0003C	# sw          $s0, 0x3C($sp)
	.word	0xAFB10038	# sw          $s1, 0x38($sp)
	.word	0x01588821	# addu        $s1, $t2, $t8
	.word	0x01988021	# addu        $s0, $t4, $t8
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	A_strcpy
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x8E6B0000	# lw          $t3, 0x0($s3)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x024B082A	# slt         $at, $s2, $t3
	.word	0x2610005C	# addiu       $s0, $s0, 0x5C
	.word	0x1420FFF8	# bnez        $at, . + 4 + (-0x8 << 2)
	.word	0x2631005C	# addiu       $s1, $s1, 0x5C
	.word	0x8FB0003C	# lw          $s0, 0x3C($sp)
	.word	0x8FB10038	# lw          $s1, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x00127080	# sll         $t6, $s2, 2
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x8FAD0068	# lw          $t5, 0x68($sp)
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A57384	# addiu       $a1, $a1, 0x7384
	jal	A_strcpy
	.word	0x01AE2021	# addu        $a0, $t5, $t6
	.word	0x8E6F0000	# lw          $t7, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x25ECFFFF	# addiu       $t4, $t7, -0x1
	.word	0xAE6C0000	# sw          $t4, 0x0($s3)
	.word	0x8FB40054	# lw          $s4, 0x54($sp)
	.word	0x8FB3004C	# lw          $s3, 0x4C($sp)
	.word	0x8FB20044	# lw          $s2, 0x44($sp)
	.word	0x100000B0	# b           . + 4 + (0xB0 << 2)
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x80C30003	# lb          $v1, 0x3($a2)
	.word	0x00000000	# nop
	.word	0x18600003	# blez        $v1, . + 4 + (0x3 << 2)
	.word	0x28610010	# slti        $at, $v1, 0x10
	.word	0x14200044	# bnez        $at, . + 4 + (0x44 << 2)
	.word	0x00000000	# nop
	.word	0x8E920010	# lw          $s2, 0x10($s4)
	.word	0x8E790000	# lw          $t9, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x0259082A	# slt         $at, $s2, $t9
	.word	0x1020002C	# beqz        $at, . + 4 + (0x2C << 2)
	.word	0x00124880	# sll         $t1, $s2, 2
	.word	0x00154080	# sll         $t0, $s5, 2
	.word	0x00124880	# sll         $t1, $s2, 2
	.word	0x00156880	# sll         $t5, $s5, 2
	.word	0x00127080	# sll         $t6, $s2, 2
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x01B56823	# subu        $t5, $t5, $s5
	.word	0x01324823	# subu        $t1, $t1, $s2
	.word	0x01154023	# subu        $t0, $t0, $s5
	.word	0x000840C0	# sll         $t0, $t0, 3
	.word	0x000948C0	# sll         $t1, $t1, 3
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x01D27023	# subu        $t6, $t6, $s2
	.word	0x01B56823	# subu        $t5, $t5, $s5
	.word	0x01324823	# subu        $t1, $t1, $s2
	.word	0x01154023	# subu        $t0, $t0, $s5
	.word	0x00084180	# sll         $t0, $t0, 6
	.word	0x00094880	# sll         $t1, $t1, 2
	.word	0x000D6980	# sll         $t5, $t5, 6
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x3C0B8012	# lui         $t3, 0x8012
	.word	0x256BBA98	# addiu       $t3, $t3, -0x4568
	.word	0x01AE7821	# addu        $t7, $t5, $t6
	.word	0x01095021	# addu        $t2, $t0, $t1
	.word	0x2558001C	# addiu       $t8, $t2, 0x1C
	.word	0x25EC0078	# addiu       $t4, $t7, 0x78
	.word	0xAFB0003C	# sw          $s0, 0x3C($sp)
	.word	0xAFB10038	# sw          $s1, 0x38($sp)
	.word	0x018B8821	# addu        $s1, $t4, $t3
	.word	0x030B8021	# addu        $s0, $t8, $t3
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	A_strcpy
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x8E790000	# lw          $t9, 0x0($s3)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x0259082A	# slt         $at, $s2, $t9
	.word	0x2610005C	# addiu       $s0, $s0, 0x5C
	.word	0x1420FFF8	# bnez        $at, . + 4 + (-0x8 << 2)
	.word	0x2631005C	# addiu       $s1, $s1, 0x5C
	.word	0x8FB0003C	# lw          $s0, 0x3C($sp)
	.word	0x8FB10038	# lw          $s1, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x00124880	# sll         $t1, $s2, 2
	.word	0x01324823	# subu        $t1, $t1, $s2
	.word	0x000948C0	# sll         $t1, $t1, 3
	.word	0x8FA80068	# lw          $t0, 0x68($sp)
	.word	0x01324823	# subu        $t1, $t1, $s2
	.word	0x00094880	# sll         $t1, $t1, 2
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A57388	# addiu       $a1, $a1, 0x7388
	jal	A_strcpy
	.word	0x01092021	# addu        $a0, $t0, $t1
	.word	0x8E6A0000	# lw          $t2, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x2558FFFF	# addiu       $t8, $t2, -0x1
	.word	0xAE780000	# sw          $t8, 0x0($s3)
	.word	0x8FB40054	# lw          $s4, 0x54($sp)
	.word	0x8FB3004C	# lw          $s3, 0x4C($sp)
	.word	0x8FB20044	# lw          $s2, 0x44($sp)
	.word	0x10000067	# b           . + 4 + (0x67 << 2)
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x8E8E0010	# lw          $t6, 0x10($s4)
	.word	0x00156880	# sll         $t5, $s5, 2
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x01B56823	# subu        $t5, $t5, $s5
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x01B56823	# subu        $t5, $t5, $s5
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x000D6980	# sll         $t5, $t5, 6
	.word	0x01AF6021	# addu        $t4, $t5, $t7
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x002C0821	# addu        $at, $at, $t4
	.word	0x27396248	# addiu       $t9, $t9, 0x6248
	.word	0x00155880	# sll         $t3, $s5, 2
	.word	0xAC23BAAC	# sw          $v1, -0x4554($at)
	.word	0x01791021	# addu        $v0, $t3, $t9
	.word	0x8C480000	# lw          $t0, 0x0($v0)
	.word	0x24AAFFF0	# addiu       $t2, $a1, -0x10
	.word	0x01034821	# addu        $t1, $t0, $v1
	.word	0xAC490000	# sw          $t1, 0x0($v0)
	.word	0xAFAA007C	# sw          $t2, 0x7C($sp)
	.word	0x8FB8007C	# lw          $t8, 0x7C($sp)
	.word	0x8E840008	# lw          $a0, 0x8($s4)
	.word	0x1B000030	# blez        $t8, . + 4 + (0x30 << 2)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x00157080	# sll         $t6, $s5, 2
	.word	0x01D57021	# addu        $t6, $t6, $s5
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x01D57023	# subu        $t6, $t6, $s5
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x000468C0	# sll         $t5, $a0, 3
	.word	0x01A46823	# subu        $t5, $t5, $a0
	.word	0x01D57023	# subu        $t6, $t6, $s5
	.word	0x000E7100	# sll         $t6, $t6, 4
	.word	0x000D6900	# sll         $t5, $t5, 4
	.word	0x3C0C8012	# lui         $t4, 0x8012
	.word	0xAFB0003C	# sw          $s0, 0x3C($sp)
	.word	0x258CC618	# addiu       $t4, $t4, -0x39E8
	.word	0x01CD7821	# addu        $t7, $t6, $t5
	.word	0xAFB10038	# sw          $s1, 0x38($sp)
	.word	0x24C20060	# addiu       $v0, $a2, 0x60
	.word	0xAFA20064	# sw          $v0, 0x64($sp)
	.word	0x24D10080	# addiu       $s1, $a2, 0x80
	.word	0x01EC8021	# addu        $s0, $t7, $t4
	.word	0x3C138002	# lui         $s3, 0x8002
	.word	0x8FA20064	# lw          $v0, 0x64($sp)
	.word	0xAFB10010	# sw          $s1, 0x10($sp)
	.word	0x02602021	# addu        $a0, $s3, $zero
	.word	0x24050004	# addiu       $a1, $zero, 0x4
	.word	0x24060010	# addiu       $a2, $zero, 0x10
	.word	0x00003821	# addu        $a3, $zero, $zero
	jal	tim_build_image_packet
	.word	0xAFA20014	# sw          $v0, 0x14($sp)
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x02602821	# addu        $a1, $s3, $zero
	jal	spr_init_from_tim
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x24050020	# addiu       $a1, $zero, 0x20
	jal	spr_set_size
	.word	0x24060020	# addiu       $a2, $zero, 0x20
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	spr_set_depth
	.word	0x24050203	# addiu       $a1, $zero, 0x203
	.word	0x8FAB007C	# lw          $t3, 0x7C($sp)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x26100070	# addiu       $s0, $s0, 0x70
	.word	0x164BFFE9	# bne         $s2, $t3, . + 4 + (-0x17 << 2)
	.word	0x26310080	# addiu       $s1, $s1, 0x80
	.word	0x8FB0003C	# lw          $s0, 0x3C($sp)
	.word	0x8FB10038	# lw          $s1, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x8FA50084	# lw          $a1, 0x84($sp)
	.word	0x8FA60080	# lw          $a2, 0x80($sp)
	.word	0x0C00F028	# jal         mc_create_icon_sprites
	.word	0x02A02021	# addu        $a0, $s5, $zero
	.word	0x8FA8007C	# lw          $t0, 0x7C($sp)
	.word	0x8E990008	# lw          $t9, 0x8($s4)
	.word	0x8E8A0004	# lw          $t2, 0x4($s4)
	.word	0x8E8E0010	# lw          $t6, 0x10($s4)
	.word	0x03284821	# addu        $t1, $t9, $t0
	.word	0x25580001	# addiu       $t8, $t2, 0x1
	.word	0x25CD0001	# addiu       $t5, $t6, 0x1
	.word	0xAE890008	# sw          $t1, 0x8($s4)
	.word	0xAE980004	# sw          $t8, 0x4($s4)
	.word	0xAE8D0010	# sw          $t5, 0x10($s4)
	.word	0x8FB20044	# lw          $s2, 0x44($sp)
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x8FB3004C	# lw          $s3, 0x4C($sp)
	.word	0x8E8F0008	# lw          $t7, 0x8($s4)
	.word	0x00156080	# sll         $t4, $s5, 2
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x002C0821	# addu        $at, $at, $t4
	.word	0xAC2FCC18	# sw          $t7, -0x33E8($at)
	.word	0xAE830010	# sw          $v1, 0x10($s4)
	.word	0x8FB3004C	# lw          $s3, 0x4C($sp)
	.word	0x8FB40054	# lw          $s4, 0x54($sp)
	.word	0x00000000	# nop
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x8FB50030	# lw          $s5, 0x30($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD00C8	# addiu       $sp, $sp, 0xC8
	.end	mc_load_file_headers_step
	.set	reorder
