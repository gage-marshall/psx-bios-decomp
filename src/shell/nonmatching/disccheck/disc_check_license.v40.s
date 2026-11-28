/*
 * disc_check_license: NON_MATCHING in src/shell/disccheck.c; its words as the ROM has them (v40).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	disc_check_license 2
disc_check_license:
	.frame	$sp, 0, $31
	.word	0x27BDFF90	# addiu       $sp, $sp, -0x70
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0xAFA40070	# sw          $a0, 0x70($sp)
	jal	shell_set_post_code
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C058009	# lui         $a1, 0x8009
	.word	0x3C06A001	# lui         $a2, 0xA001
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x8CA5BDA4	# lw          $a1, -0x425C($a1)
	.word	0xAC26BE98	# sw          $a2, -0x4168($at)
	jal	disc_read_sector
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x1C400003	# bgtz        $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000082	# b           . + 4 + (0x82 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C038009	# lui         $v1, 0x8009
	.word	0xAFB2002C	# sw          $s2, 0x2C($sp)
	.word	0x3C078012	# lui         $a3, 0x8012
	.word	0x3C058012	# lui         $a1, 0x8012
	.word	0x8C63BE98	# lw          $v1, -0x4168($v1)
	.word	0x24A54070	# addiu       $a1, $a1, 0x4070
	.word	0x24E74028	# addiu       $a3, $a3, 0x4028
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x2404000A	# addiu       $a0, $zero, 0xA
	.word	0x80620000	# lb          $v0, 0x0($v1)
	.word	0x00000000	# nop
	.word	0x10820007	# beq         $a0, $v0, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x10400005	# beqz        $v0, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0xA0E2FFFF	# sb          $v0, -0x1($a3)
	.word	0x14E5FFF7	# bne         $a3, $a1, . + 4 + (-0x9 << 2)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0xA0E00000	# sb          $zero, 0x0($a3)
	.word	0x3C068009	# lui         $a2, 0x8009
	.word	0x8CC6BE98	# lw          $a2, -0x4168($a2)
	.word	0x24040007	# addiu       $a0, $zero, 0x7
	jal	disc_read_sector
	.word	0x24050005	# addiu       $a1, $zero, 0x5
	.word	0x1C400004	# bgtz        $v0, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x8FB2002C	# lw          $s2, 0x2C($sp)
	.word	0x10000064	# b           . + 4 + (0x64 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x8DCEBDAC	# lw          $t6, -0x4254($t6)
	.word	0xAFB00024	# sw          $s0, 0x24($sp)
	.word	0x11C00016	# beqz        $t6, . + 4 + (0x16 << 2)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0xAFB1001C	# sw          $s1, 0x1C($sp)
	.word	0x3C108009	# lui         $s0, 0x8009
	.word	0x3C118007	# lui         $s1, 0x8007
	.word	0x8E10BE98	# lw          $s0, -0x4168($s0)
	.word	0x26318780	# addiu       $s1, $s1, -0x7880
	.word	0x82220000	# lb          $v0, 0x0($s1)
	.word	0x82030000	# lb          $v1, 0x0($s0)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x10620006	# beq         $v1, $v0, . + 4 + (0x6 << 2)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	jal	shell_set_post_code
	.word	0x24040007	# addiu       $a0, $zero, 0x7
	.word	0x24040042	# addiu       $a0, $zero, 0x42
	jal	func_8005ABA0
	.word	0x2405038D	# addiu       $a1, $zero, 0x38D
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x24013278	# addiu       $at, $zero, 0x3278
	.word	0x1641FFF3	# bne         $s2, $at, . + 4 + (-0xD << 2)
	.word	0x00000000	# nop
	.word	0x8FB1001C	# lw          $s1, 0x1C($sp)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x27A20070	# addiu       $v0, $sp, 0x70
	.word	0x27A30078	# addiu       $v1, $sp, 0x78
	.word	0xA040FFD8	# sb          $zero, -0x28($v0)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0xA040FFD5	# sb          $zero, -0x2B($v0)
	.word	0xA040FFD6	# sb          $zero, -0x2A($v0)
	.word	0x1443FFFB	# bne         $v0, $v1, . + 4 + (-0x5 << 2)
	.word	0xA040FFD7	# sb          $zero, -0x29($v0)
	.word	0x27A40048	# addiu       $a0, $sp, 0x48
	jal	disc_poll_status
	.word	0x27A50044	# addiu       $a1, $sp, 0x44
	.word	0x04410027	# bgez        $v0, . + 4 + (0x27 << 2)
	.word	0x00408021	# addu        $s0, $v0, $zero
	.word	0x93A20048	# lbu         $v0, 0x48($sp)
	.word	0x00000000	# nop
	.word	0x30420080	# andi        $v0, $v0, 0x80
	.word	0x1040000B	# beqz        $v0, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x93AF0044	# lbu         $t7, 0x44($sp)
	.word	0x00000000	# nop
	.word	0x31F80080	# andi        $t8, $t7, 0x80
	.word	0x13000006	# beqz        $t8, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C048008	# lui         $a0, 0x8008
	jal	func_8005A950
	.word	0x248499B0	# addiu       $a0, $a0, -0x6650
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0x93A90048	# lbu         $t1, 0x48($sp)
	.word	0x1040000A	# beqz        $v0, . + 4 + (0xA << 2)
	.word	0x93A90048	# lbu         $t1, 0x48($sp)
	.word	0x93B90044	# lbu         $t9, 0x44($sp)
	.word	0x00000000	# nop
	.word	0x33280010	# andi        $t0, $t9, 0x10
	.word	0x11000005	# beqz        $t0, . + 4 + (0x5 << 2)
	.word	0x93A90048	# lbu         $t1, 0x48($sp)
	.word	0x3C048008	# lui         $a0, 0x8008
	jal	func_8005A950
	.word	0x248499D0	# addiu       $a0, $a0, -0x6630
	.word	0x93A90048	# lbu         $t1, 0x48($sp)
	.word	0x00000000	# nop
	.word	0x312A0010	# andi        $t2, $t1, 0x10
	.word	0x11400005	# beqz        $t2, . + 4 + (0x5 << 2)
	.word	0x02001021	# addu        $v0, $s0, $zero
	.word	0x3C048008	# lui         $a0, 0x8008
	jal	func_8005A950
	.word	0x248499E0	# addiu       $a0, $a0, -0x6620
	.word	0x02001021	# addu        $v0, $s0, $zero
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x8FB2002C	# lw          $s2, 0x2C($sp)
	.word	0x10000018	# b           . + 4 + (0x18 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x93AB004D	# lbu         $t3, 0x4D($sp)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x93AC004E	# lbu         $t4, 0x4E($sp)
	.word	0xA02BBE9D	# sb          $t3, -0x4163($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x93AD004F	# lbu         $t5, 0x4F($sp)
	.word	0xA02CBE9E	# sb          $t4, -0x4162($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x83A2004C	# lb          $v0, 0x4C($sp)
	.word	0xA02DBE9F	# sb          $t5, -0x4161($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x10400004	# beqz        $v0, . + 4 + (0x4 << 2)
	.word	0xA020BEA0	# sb          $zero, -0x4160($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0xA022BE9C	# sb          $v0, -0x4164($at)
	.word	0x24020020	# addiu       $v0, $zero, 0x20
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xA022BE9C	# sb          $v0, -0x4164($at)
	.word	0x8FB00024	# lw          $s0, 0x24($sp)
	.word	0x8FB2002C	# lw          $s2, 0x2C($sp)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0070	# addiu       $sp, $sp, 0x70
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	disc_check_license
	.set	reorder
