/*
 * mc_load_file_headers_step: NON_MATCHING in src/shell/memcard.c; its words as the ROM has them (v40).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	mc_load_file_headers_step 2
mc_load_file_headers_step:
	.frame	$sp, 0, $31
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE8518	# lw          $t6, -0x7AE8($t6)
	.word	0x27BDFF30	# addiu       $sp, $sp, -0xD0
	.word	0x11C001AB	# beqz        $t6, . + 4 + (0x1AB << 2)
	.word	0xAFBF0034	# sw          $ra, 0x34($sp)
	.word	0x00047880	# sll         $t7, $a0, 2
	.word	0x01E47821	# addu        $t7, $t7, $a0
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0xAFB40054	# sw          $s4, 0x54($sp)
	.word	0x2718FD38	# addiu       $t8, $t8, -0x2C8
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x01F8A021	# addu        $s4, $t7, $t8
	.word	0x8E82000C	# lw          $v0, 0xC($s4)
	.word	0x00000000	# nop
	.word	0x1C400006	# bgtz        $v0, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x24590001	# addiu       $t9, $v0, 0x1
	.word	0xAE99000C	# sw          $t9, 0xC($s4)
	.word	0x8FB40054	# lw          $s4, 0x54($sp)
	.word	0x1000019C	# b           . + 4 + (0x19C << 2)
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	jal	mc_poll_card_event
	.word	0xAFA400D0	# sw          $a0, 0xD0($sp)
	.word	0x2401FFFE	# addiu       $at, $zero, -0x2
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x8FB40054	# lw          $s4, 0x54($sp)
	.word	0x10000193	# b           . + 4 + (0x193 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0xAE80000C	# sw          $zero, 0xC($s4)
	.word	0x3C088009	# lui         $t0, 0x8009
	.word	0x8D08FD48	# lw          $t0, -0x2B8($t0)
	.word	0x2403FFFF	# addiu       $v1, $zero, -0x1
	.word	0x1503000E	# bne         $t0, $v1, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x3C098009	# lui         $t1, 0x8009
	.word	0x8D29FD5C	# lw          $t1, -0x2A4($t1)
	.word	0x00000000	# nop
	.word	0x15230009	# bne         $t1, $v1, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	jal	mc_build_card_labels
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	mc_build_card_labels
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x8FB40054	# lw          $s4, 0x54($sp)
	.word	0x10000180	# b           . + 4 + (0x180 << 2)
	.word	0xAC208518	# sw          $zero, -0x7AE8($at)
	.word	0x8E820010	# lw          $v0, 0x10($s4)
	.word	0x00000000	# nop
	.word	0x14620005	# bne         $v1, $v0, . + 4 + (0x5 << 2)
	.word	0x8FA600D0	# lw          $a2, 0xD0($sp)
	.word	0x8FB40054	# lw          $s4, 0x54($sp)
	.word	0x1000017A	# b           . + 4 + (0x17A << 2)
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x8FA600D0	# lw          $a2, 0xD0($sp)
	.word	0x3C0B8009	# lui         $t3, 0x8009
	.word	0xAFB3004C	# sw          $s3, 0x4C($sp)
	.word	0x256BC118	# addiu       $t3, $t3, -0x3EE8
	.word	0x00065080	# sll         $t2, $a2, 2
	.word	0x014B9821	# addu        $s3, $t2, $t3
	.word	0x8E6C0000	# lw          $t4, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x0182082A	# slt         $at, $t4, $v0
	.word	0x14200165	# bnez        $at, . + 4 + (0x165 << 2)
	.word	0x00000000	# nop
	.word	0x14C00008	# bnez        $a2, . + 4 + (0x8 << 2)
	.word	0xAFB20044	# sw          $s2, 0x44($sp)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A585B0	# addiu       $a1, $a1, -0x7A50
	jal	A_strcpy
	.word	0x27A40090	# addiu       $a0, $sp, 0x90
	.word	0x240D001E	# addiu       $t5, $zero, 0x1E
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0xAFAD008C	# sw          $t5, 0x8C($sp)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A585B8	# addiu       $a1, $a1, -0x7A48
	jal	A_strcpy
	.word	0x27A40090	# addiu       $a0, $sp, 0x90
	.word	0x240E003C	# addiu       $t6, $zero, 0x3C
	.word	0xAFAE008C	# sw          $t6, 0x8C($sp)
	.word	0x8E8F0004	# lw          $t7, 0x4($s4)
	.word	0x8FB900D0	# lw          $t9, 0xD0($sp)
	.word	0x25F8FFFF	# addiu       $t8, $t7, -0x1
	.word	0xAFB80088	# sw          $t8, 0x88($sp)
	.word	0x8E8A0010	# lw          $t2, 0x10($s4)
	.word	0x00194080	# sll         $t0, $t9, 2
	.word	0x01194023	# subu        $t0, $t0, $t9
	.word	0x000A5880	# sll         $t3, $t2, 2
	.word	0x000840C0	# sll         $t0, $t0, 3
	.word	0x016A5823	# subu        $t3, $t3, $t2
	.word	0x000B58C0	# sll         $t3, $t3, 3
	.word	0x3C098012	# lui         $t1, 0x8012
	.word	0x01194023	# subu        $t0, $t0, $t9
	.word	0x00084180	# sll         $t0, $t0, 6
	.word	0x25294B1C	# addiu       $t1, $t1, 0x4B1C
	.word	0x016A5823	# subu        $t3, $t3, $t2
	.word	0x000B5880	# sll         $t3, $t3, 2
	.word	0x01091021	# addu        $v0, $t0, $t1
	.word	0x004B2821	# addu        $a1, $v0, $t3
	.word	0xAFA20068	# sw          $v0, 0x68($sp)
	jal	func_8005AA90
	.word	0x27A40090	# addiu       $a0, $sp, 0x90
	.word	0x8FAC00D0	# lw          $t4, 0xD0($sp)
	.word	0x8FAE0088	# lw          $t6, 0x88($sp)
	.word	0x000C6900	# sll         $t5, $t4, 4
	.word	0x01AC6823	# subu        $t5, $t5, $t4
	.word	0x000D6A40	# sll         $t5, $t5, 9
	.word	0x3C198009	# lui         $t9, 0x8009
	.word	0x000E7A40	# sll         $t7, $t6, 9
	.word	0x01AFC021	# addu        $t8, $t5, $t7
	.word	0x2739C120	# addiu       $t9, $t9, -0x3EE0
	.word	0x03192821	# addu        $a1, $t8, $t9
	.word	0xAFA50064	# sw          $a1, 0x64($sp)
	jal	mc_read_file_header
	.word	0x27A40090	# addiu       $a0, $sp, 0x90
	.word	0x8FA50064	# lw          $a1, 0x64($sp)
	.word	0x10400045	# beqz        $v0, . + 4 + (0x45 << 2)
	.word	0x00000000	# nop
	.word	0x8E920010	# lw          $s2, 0x10($s4)
	.word	0x8E680000	# lw          $t0, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x0248082A	# slt         $at, $s2, $t0
	.word	0x1020002D	# beqz        $at, . + 4 + (0x2D << 2)
	.word	0x00125080	# sll         $t2, $s2, 2
	.word	0x8FA200D0	# lw          $v0, 0xD0($sp)
	.word	0x00125080	# sll         $t2, $s2, 2
	.word	0x00127880	# sll         $t7, $s2, 2
	.word	0x00024880	# sll         $t1, $v0, 2
	.word	0x00026880	# sll         $t5, $v0, 2
	.word	0x01F27823	# subu        $t7, $t7, $s2
	.word	0x01525023	# subu        $t2, $t2, $s2
	.word	0x01A26823	# subu        $t5, $t5, $v0
	.word	0x01224823	# subu        $t1, $t1, $v0
	.word	0x000948C0	# sll         $t1, $t1, 3
	.word	0x000D68C0	# sll         $t5, $t5, 3
	.word	0x000A50C0	# sll         $t2, $t2, 3
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x01F27823	# subu        $t7, $t7, $s2
	.word	0x01525023	# subu        $t2, $t2, $s2
	.word	0x01A26823	# subu        $t5, $t5, $v0
	.word	0x01224823	# subu        $t1, $t1, $v0
	.word	0x00094980	# sll         $t1, $t1, 6
	.word	0x000D6980	# sll         $t5, $t5, 6
	.word	0x000A5080	# sll         $t2, $t2, 2
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x3C0E8012	# lui         $t6, 0x8012
	.word	0x25CE4B00	# addiu       $t6, $t6, 0x4B00
	.word	0x01AFC021	# addu        $t8, $t5, $t7
	.word	0x012A5821	# addu        $t3, $t1, $t2
	.word	0x256C001C	# addiu       $t4, $t3, 0x1C
	.word	0x27190078	# addiu       $t9, $t8, 0x78
	.word	0xAFB0003C	# sw          $s0, 0x3C($sp)
	.word	0xAFB10038	# sw          $s1, 0x38($sp)
	.word	0x032E8821	# addu        $s1, $t9, $t6
	.word	0x018E8021	# addu        $s0, $t4, $t6
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	A_strcpy
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x8E680000	# lw          $t0, 0x0($s3)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x0248082A	# slt         $at, $s2, $t0
	.word	0x2610005C	# addiu       $s0, $s0, 0x5C
	.word	0x1420FFF8	# bnez        $at, . + 4 + (-0x8 << 2)
	.word	0x2631005C	# addiu       $s1, $s1, 0x5C
	.word	0x8FB0003C	# lw          $s0, 0x3C($sp)
	.word	0x8FB10038	# lw          $s1, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x00125080	# sll         $t2, $s2, 2
	.word	0x01525023	# subu        $t2, $t2, $s2
	.word	0x000A50C0	# sll         $t2, $t2, 3
	.word	0x8FA90068	# lw          $t1, 0x68($sp)
	.word	0x01525023	# subu        $t2, $t2, $s2
	.word	0x000A5080	# sll         $t2, $t2, 2
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A585C0	# addiu       $a1, $a1, -0x7A40
	jal	A_strcpy
	.word	0x012A2021	# addu        $a0, $t1, $t2
	.word	0x8E6B0000	# lw          $t3, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x256CFFFF	# addiu       $t4, $t3, -0x1
	.word	0xAE6C0000	# sw          $t4, 0x0($s3)
	.word	0x8FB40054	# lw          $s4, 0x54($sp)
	.word	0x8FB3004C	# lw          $s3, 0x4C($sp)
	.word	0x8FB20044	# lw          $s2, 0x44($sp)
	.word	0x100000F6	# b           . + 4 + (0xF6 << 2)
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x80A20002	# lb          $v0, 0x2($a1)
	.word	0x00000000	# nop
	.word	0x28410011	# slti        $at, $v0, 0x11
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x28410014	# slti        $at, $v0, 0x14
	.word	0x14200046	# bnez        $at, . + 4 + (0x46 << 2)
	.word	0x8FA900D0	# lw          $t1, 0xD0($sp)
	.word	0x8E920010	# lw          $s2, 0x10($s4)
	.word	0x8E6D0000	# lw          $t5, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x024D082A	# slt         $at, $s2, $t5
	.word	0x1020002D	# beqz        $at, . + 4 + (0x2D << 2)
	.word	0x0012C080	# sll         $t8, $s2, 2
	.word	0x8FA200D0	# lw          $v0, 0xD0($sp)
	.word	0x0012C080	# sll         $t8, $s2, 2
	.word	0x00125080	# sll         $t2, $s2, 2
	.word	0x00027880	# sll         $t7, $v0, 2
	.word	0x00024880	# sll         $t1, $v0, 2
	.word	0x01525023	# subu        $t2, $t2, $s2
	.word	0x0312C023	# subu        $t8, $t8, $s2
	.word	0x01224823	# subu        $t1, $t1, $v0
	.word	0x01E27823	# subu        $t7, $t7, $v0
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x000948C0	# sll         $t1, $t1, 3
	.word	0x0018C0C0	# sll         $t8, $t8, 3
	.word	0x000A50C0	# sll         $t2, $t2, 3
	.word	0x01525023	# subu        $t2, $t2, $s2
	.word	0x0312C023	# subu        $t8, $t8, $s2
	.word	0x01224823	# subu        $t1, $t1, $v0
	.word	0x01E27823	# subu        $t7, $t7, $v0
	.word	0x000F7980	# sll         $t7, $t7, 6
	.word	0x00094980	# sll         $t1, $t1, 6
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x000A5080	# sll         $t2, $t2, 2
	.word	0x3C088012	# lui         $t0, 0x8012
	.word	0x25084B00	# addiu       $t0, $t0, 0x4B00
	.word	0x012A5821	# addu        $t3, $t1, $t2
	.word	0x01F8C821	# addu        $t9, $t7, $t8
	.word	0x272E001C	# addiu       $t6, $t9, 0x1C
	.word	0x256C0078	# addiu       $t4, $t3, 0x78
	.word	0xAFB0003C	# sw          $s0, 0x3C($sp)
	.word	0xAFB10038	# sw          $s1, 0x38($sp)
	.word	0x01888821	# addu        $s1, $t4, $t0
	.word	0x01C88021	# addu        $s0, $t6, $t0
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	A_strcpy
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x8E6D0000	# lw          $t5, 0x0($s3)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x024D082A	# slt         $at, $s2, $t5
	.word	0x2610005C	# addiu       $s0, $s0, 0x5C
	.word	0x1420FFF8	# bnez        $at, . + 4 + (-0x8 << 2)
	.word	0x2631005C	# addiu       $s1, $s1, 0x5C
	.word	0x8FB0003C	# lw          $s0, 0x3C($sp)
	.word	0x8FB10038	# lw          $s1, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x0012C080	# sll         $t8, $s2, 2
	.word	0x0312C023	# subu        $t8, $t8, $s2
	.word	0x0018C0C0	# sll         $t8, $t8, 3
	.word	0x8FAF0068	# lw          $t7, 0x68($sp)
	.word	0x0312C023	# subu        $t8, $t8, $s2
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A585C4	# addiu       $a1, $a1, -0x7A3C
	jal	A_strcpy
	.word	0x01F82021	# addu        $a0, $t7, $t8
	.word	0x8E790000	# lw          $t9, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x272EFFFF	# addiu       $t6, $t9, -0x1
	.word	0xAE6E0000	# sw          $t6, 0x0($s3)
	.word	0x8FB40054	# lw          $s4, 0x54($sp)
	.word	0x8FB3004C	# lw          $s3, 0x4C($sp)
	.word	0x8FB20044	# lw          $s2, 0x44($sp)
	.word	0x100000AB	# b           . + 4 + (0xAB << 2)
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x8FA900D0	# lw          $t1, 0xD0($sp)
	.word	0x8E820010	# lw          $v0, 0x10($s4)
	.word	0x00095080	# sll         $t2, $t1, 2
	.word	0x01495023	# subu        $t2, $t2, $t1
	.word	0x00026080	# sll         $t4, $v0, 2
	.word	0x000A50C0	# sll         $t2, $t2, 3
	.word	0x01826023	# subu        $t4, $t4, $v0
	.word	0x000C60C0	# sll         $t4, $t4, 3
	.word	0x3C0B8012	# lui         $t3, 0x8012
	.word	0x01495023	# subu        $t2, $t2, $t1
	.word	0x000A5180	# sll         $t2, $t2, 6
	.word	0x256B4B00	# addiu       $t3, $t3, 0x4B00
	.word	0x01826023	# subu        $t4, $t4, $v0
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x014B3021	# addu        $a2, $t2, $t3
	.word	0x00CC2021	# addu        $a0, $a2, $t4
	.word	0x8C880014	# lw          $t0, 0x14($a0)
	.word	0x00000000	# nop
	.word	0xA0A80003	# sb          $t0, 0x3($a1)
	.word	0x80A30003	# lb          $v1, 0x3($a1)
	.word	0x00000000	# nop
	.word	0x18600003	# blez        $v1, . + 4 + (0x3 << 2)
	.word	0x28610010	# slti        $at, $v1, 0x10
	.word	0x14200035	# bnez        $at, . + 4 + (0x35 << 2)
	.word	0x00000000	# nop
	.word	0x8E6D0000	# lw          $t5, 0x0($s3)
	.word	0x00409021	# addu        $s2, $v0, $zero
	.word	0x024D082A	# slt         $at, $s2, $t5
	.word	0x1020001E	# beqz        $at, . + 4 + (0x1E << 2)
	.word	0x00124880	# sll         $t1, $s2, 2
	.word	0x00127880	# sll         $t7, $s2, 2
	.word	0x0012C080	# sll         $t8, $s2, 2
	.word	0x0312C023	# subu        $t8, $t8, $s2
	.word	0x01F27823	# subu        $t7, $t7, $s2
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x0018C0C0	# sll         $t8, $t8, 3
	.word	0x0312C023	# subu        $t8, $t8, $s2
	.word	0x01F27823	# subu        $t7, $t7, $s2
	.word	0x000F7880	# sll         $t7, $t7, 2
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0xAFB0003C	# sw          $s0, 0x3C($sp)
	.word	0xAFB10038	# sw          $s1, 0x38($sp)
	.word	0x00D88821	# addu        $s1, $a2, $t8
	.word	0x00CF8021	# addu        $s0, $a2, $t7
	.word	0x2610001C	# addiu       $s0, $s0, 0x1C
	.word	0x26310078	# addiu       $s1, $s1, 0x78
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
	.word	0x8FAE0068	# lw          $t6, 0x68($sp)
	.word	0x01324823	# subu        $t1, $t1, $s2
	.word	0x00094880	# sll         $t1, $t1, 2
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A585C8	# addiu       $a1, $a1, -0x7A38
	jal	A_strcpy
	.word	0x01C92021	# addu        $a0, $t6, $t1
	.word	0x8E6A0000	# lw          $t2, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x254BFFFF	# addiu       $t3, $t2, -0x1
	.word	0xAE6B0000	# sw          $t3, 0x0($s3)
	.word	0x8FB40054	# lw          $s4, 0x54($sp)
	.word	0x8FB3004C	# lw          $s3, 0x4C($sp)
	.word	0x8FB20044	# lw          $s2, 0x44($sp)
	.word	0x1000005E	# b           . + 4 + (0x5E << 2)
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0xAC830014	# sw          $v1, 0x14($a0)
	.word	0x8FAC00D0	# lw          $t4, 0xD0($sp)
	.word	0x3C0D8009	# lui         $t5, 0x8009
	.word	0x25ADFDB0	# addiu       $t5, $t5, -0x250
	.word	0x000C4080	# sll         $t0, $t4, 2
	.word	0x010D1021	# addu        $v0, $t0, $t5
	.word	0x8C4F0000	# lw          $t7, 0x0($v0)
	.word	0x80B90002	# lb          $t9, 0x2($a1)
	.word	0x01E3C021	# addu        $t8, $t7, $v1
	.word	0xAC580000	# sw          $t8, 0x0($v0)
	.word	0x272EFFF0	# addiu       $t6, $t9, -0x10
	.word	0xAFAE0084	# sw          $t6, 0x84($sp)
	.word	0x8FA90084	# lw          $t1, 0x84($sp)
	.word	0x8E860008	# lw          $a2, 0x8($s4)
	.word	0x19200032	# blez        $t1, . + 4 + (0x32 << 2)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x8FAA00D0	# lw          $t2, 0xD0($sp)
	.word	0x000660C0	# sll         $t4, $a2, 3
	.word	0x000A5880	# sll         $t3, $t2, 2
	.word	0x016A5821	# addu        $t3, $t3, $t2
	.word	0x000B5900	# sll         $t3, $t3, 4
	.word	0x016A5823	# subu        $t3, $t3, $t2
	.word	0x000B5880	# sll         $t3, $t3, 2
	.word	0x01866023	# subu        $t4, $t4, $a2
	.word	0x016A5823	# subu        $t3, $t3, $t2
	.word	0x000B5900	# sll         $t3, $t3, 4
	.word	0x000C6100	# sll         $t4, $t4, 4
	.word	0x3C0D8012	# lui         $t5, 0x8012
	.word	0xAFB0003C	# sw          $s0, 0x3C($sp)
	.word	0x25AD5680	# addiu       $t5, $t5, 0x5680
	.word	0x016C4021	# addu        $t0, $t3, $t4
	.word	0xAFB10038	# sw          $s1, 0x38($sp)
	.word	0x24A20060	# addiu       $v0, $a1, 0x60
	.word	0x3C138009	# lui         $s3, 0x8009
	.word	0x2673FE08	# addiu       $s3, $s3, -0x1F8
	.word	0xAFA2006C	# sw          $v0, 0x6C($sp)
	.word	0x24B10080	# addiu       $s1, $a1, 0x80
	.word	0x010D8021	# addu        $s0, $t0, $t5
	.word	0x8FA2006C	# lw          $v0, 0x6C($sp)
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
	.word	0x8FAF0084	# lw          $t7, 0x84($sp)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x26100070	# addiu       $s0, $s0, 0x70
	.word	0x164FFFE9	# bne         $s2, $t7, . + 4 + (-0x17 << 2)
	.word	0x26310080	# addiu       $s1, $s1, 0x80
	.word	0x8FB0003C	# lw          $s0, 0x3C($sp)
	.word	0x8FB10038	# lw          $s1, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x8FA400D0	# lw          $a0, 0xD0($sp)
	.word	0x8FA5008C	# lw          $a1, 0x8C($sp)
	.word	0x8FA60088	# lw          $a2, 0x88($sp)
	jal	mc_create_icon_sprites
	.word	0x00000000	# nop
	.word	0x8FB90084	# lw          $t9, 0x84($sp)
	.word	0x8E980008	# lw          $t8, 0x8($s4)
	.word	0x8E890004	# lw          $t1, 0x4($s4)
	.word	0x8E8B0010	# lw          $t3, 0x10($s4)
	.word	0x03197021	# addu        $t6, $t8, $t9
	.word	0x252A0001	# addiu       $t2, $t1, 0x1
	.word	0x256C0001	# addiu       $t4, $t3, 0x1
	.word	0xAE8E0008	# sw          $t6, 0x8($s4)
	.word	0xAE8A0004	# sw          $t2, 0x4($s4)
	.word	0xAE8C0010	# sw          $t4, 0x10($s4)
	.word	0x8FB20044	# lw          $s2, 0x44($sp)
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x8FB3004C	# lw          $s3, 0x4C($sp)
	.word	0x8E880008	# lw          $t0, 0x8($s4)
	.word	0x00066880	# sll         $t5, $a2, 2
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x002D0821	# addu        $at, $at, $t5
	.word	0xAC28BDC8	# sw          $t0, -0x4238($at)
	.word	0xAE830010	# sw          $v1, 0x10($s4)
	.word	0x8FB3004C	# lw          $s3, 0x4C($sp)
	.word	0x8FB40054	# lw          $s4, 0x54($sp)
	.word	0x00000000	# nop
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x27BD00D0	# addiu       $sp, $sp, 0xD0
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	mc_load_file_headers_step
	.set	reorder
