/*
 * intro_unpack_model: NON_MATCHING in src/shell/intro.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	intro_unpack_model 2
intro_unpack_model:
	.frame	$sp, 0, $31
	.word	0x27BDFF98	# addiu       $sp, $sp, -0x68
	.word	0xAFB10004	# sw          $s1, 0x4($sp)
	.word	0x8C8E000C	# lw          $t6, 0xC($a0)
	.word	0x8C990014	# lw          $t9, 0x14($a0)
	.word	0x000E7882	# srl         $t7, $t6, 2
	.word	0x2484000C	# addiu       $a0, $a0, 0xC
	.word	0x000FC080	# sll         $t8, $t7, 2
	.word	0x00197082	# srl         $t6, $t9, 2
	.word	0x8C910014	# lw          $s1, 0x14($a0)
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x00984021	# addu        $t0, $a0, $t8
	.word	0x008F5021	# addu        $t2, $a0, $t7
	.word	0x2484001C	# addiu       $a0, $a0, 0x1C
	.word	0x1A2000BB	# blez        $s1, . + 4 + (0xBB << 2)
	.word	0x00004821	# addu        $t1, $zero, $zero
	.word	0xAFB0002C	# sw          $s0, 0x2C($sp)
	.word	0xAFB20028	# sw          $s2, 0x28($sp)
	.word	0xAFB30024	# sw          $s3, 0x24($sp)
	.word	0xAFB40020	# sw          $s4, 0x20($sp)
	.word	0xAFB5001C	# sw          $s5, 0x1C($sp)
	.word	0xAFB60018	# sw          $s6, 0x18($sp)
	.word	0xAFB70014	# sw          $s7, 0x14($sp)
	.word	0x3C0B8014	# lui         $t3, 0x8014
	.word	0xAFBE0010	# sw          $fp, 0x10($sp)
	.word	0x256B8F28	# addiu       $t3, $t3, -0x70D8
	.word	0x24100020	# addiu       $s0, $zero, 0x20
	.word	0xAFBF000C	# sw          $ra, 0xC($sp)
	.word	0x240C0020	# addiu       $t4, $zero, 0x20
	.word	0x240D0030	# addiu       $t5, $zero, 0x30
	.word	0x8C820000	# lw          $v0, 0x0($a0)
	.word	0x10000099	# b           . + 4 + (0x99 << 2)
	.word	0x00021602	# srl         $v0, $v0, 24
	.word	0x8C920008	# lw          $s2, 0x8($a0)
	.word	0x0009C0C0	# sll         $t8, $t1, 3
	.word	0x00129C02	# srl         $s3, $s2, 16
	.word	0x00139840	# sll         $s3, $s3, 1
	.word	0x0013C880	# sll         $t9, $s3, 2
	.word	0x0119B821	# addu        $s7, $t0, $t9
	.word	0x8EEE0000	# lw          $t6, 0x0($s7)
	.word	0x0309C021	# addu        $t8, $t8, $t1
	.word	0x0018C080	# sll         $t8, $t8, 2
	.word	0x8C95000C	# lw          $s5, 0xC($a0)
	.word	0x01781021	# addu        $v0, $t3, $t8
	.word	0x31CFFFFF	# andi        $t7, $t6, 0xFFFF
	.word	0xA44F0000	# sh          $t7, 0x0($v0)
	.word	0x8EF80000	# lw          $t8, 0x0($s7)
	.word	0x32B4FFFF	# andi        $s4, $s5, 0xFFFF
	.word	0x0018CC02	# srl         $t9, $t8, 16
	.word	0xA4590002	# sh          $t9, 0x2($v0)
	.word	0x8EEE0004	# lw          $t6, 0x4($s7)
	.word	0x0014A040	# sll         $s4, $s4, 1
	.word	0x00147880	# sll         $t7, $s4, 2
	.word	0x010FF021	# addu        $fp, $t0, $t7
	.word	0xA44E0004	# sh          $t6, 0x4($v0)
	.word	0x8FD80000	# lw          $t8, 0x0($fp)
	.word	0x0015B402	# srl         $s6, $s5, 16
	.word	0x3319FFFF	# andi        $t9, $t8, 0xFFFF
	.word	0xA4590008	# sh          $t9, 0x8($v0)
	.word	0x8FCE0000	# lw          $t6, 0x0($fp)
	.word	0x0016B040	# sll         $s6, $s6, 1
	.word	0x000E7C02	# srl         $t7, $t6, 16
	.word	0xA44F000A	# sh          $t7, 0xA($v0)
	.word	0x8FD80004	# lw          $t8, 0x4($fp)
	.word	0x0016C880	# sll         $t9, $s6, 2
	.word	0x01191821	# addu        $v1, $t0, $t9
	.word	0xA458000C	# sh          $t8, 0xC($v0)
	.word	0x8C6E0000	# lw          $t6, 0x0($v1)
	.word	0x3245FFFF	# andi        $a1, $s2, 0xFFFF
	.word	0x31CFFFFF	# andi        $t7, $t6, 0xFFFF
	.word	0xA44F0010	# sh          $t7, 0x10($v0)
	.word	0x8C780000	# lw          $t8, 0x0($v1)
	.word	0x00052840	# sll         $a1, $a1, 1
	.word	0x0018CC02	# srl         $t9, $t8, 16
	.word	0xA4590012	# sh          $t9, 0x12($v0)
	.word	0x8C6E0004	# lw          $t6, 0x4($v1)
	.word	0x00057880	# sll         $t7, $a1, 2
	.word	0x014F9021	# addu        $s2, $t2, $t7
	.word	0xA44E0014	# sh          $t6, 0x14($v0)
	.word	0x8E580000	# lw          $t8, 0x0($s2)
	.word	0x24840010	# addiu       $a0, $a0, 0x10
	.word	0x3319FFFF	# andi        $t9, $t8, 0xFFFF
	.word	0xA4590018	# sh          $t9, 0x18($v0)
	.word	0x8E4E0000	# lw          $t6, 0x0($s2)
	.word	0x00000000	# nop
	.word	0x000E7C02	# srl         $t7, $t6, 16
	.word	0xA44F001A	# sh          $t7, 0x1A($v0)
	.word	0x8E580004	# lw          $t8, 0x4($s2)
	.word	0x00000000	# nop
	.word	0xA458001C	# sh          $t8, 0x1C($v0)
	.word	0x8C99FFF4	# lw          $t9, -0xC($a0)
	.word	0x10000061	# b           . + 4 + (0x61 << 2)
	.word	0xAC590020	# sw          $t9, 0x20($v0)
	.word	0x8C920008	# lw          $s2, 0x8($a0)
	.word	0x000970C0	# sll         $t6, $t1, 3
	.word	0x00129C02	# srl         $s3, $s2, 16
	.word	0x00139840	# sll         $s3, $s3, 1
	.word	0x00137880	# sll         $t7, $s3, 2
	.word	0x010FB821	# addu        $s7, $t0, $t7
	.word	0x8EF80000	# lw          $t8, 0x0($s7)
	.word	0x01C97021	# addu        $t6, $t6, $t1
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x8C95000C	# lw          $s5, 0xC($a0)
	.word	0x8C9F0010	# lw          $ra, 0x10($a0)
	.word	0x016E1021	# addu        $v0, $t3, $t6
	.word	0x3319FFFF	# andi        $t9, $t8, 0xFFFF
	.word	0xA4590000	# sh          $t9, 0x0($v0)
	.word	0x8EEE0000	# lw          $t6, 0x0($s7)
	.word	0x0015A402	# srl         $s4, $s5, 16
	.word	0x000E7C02	# srl         $t7, $t6, 16
	.word	0xA44F0002	# sh          $t7, 0x2($v0)
	.word	0x8EF80004	# lw          $t8, 0x4($s7)
	.word	0x0014A040	# sll         $s4, $s4, 1
	.word	0x0014C880	# sll         $t9, $s4, 2
	.word	0x0119F021	# addu        $fp, $t0, $t9
	.word	0xA4580004	# sh          $t8, 0x4($v0)
	.word	0x8FCE0000	# lw          $t6, 0x0($fp)
	.word	0x001FB402	# srl         $s6, $ra, 16
	.word	0x31CFFFFF	# andi        $t7, $t6, 0xFFFF
	.word	0xA44F0008	# sh          $t7, 0x8($v0)
	.word	0x8FD80000	# lw          $t8, 0x0($fp)
	.word	0x0016B040	# sll         $s6, $s6, 1
	.word	0x0018CC02	# srl         $t9, $t8, 16
	.word	0xA459000A	# sh          $t9, 0xA($v0)
	.word	0x8FCE0004	# lw          $t6, 0x4($fp)
	.word	0x00167880	# sll         $t7, $s6, 2
	.word	0x010F1821	# addu        $v1, $t0, $t7
	.word	0xA44E000C	# sh          $t6, 0xC($v0)
	.word	0x8C780000	# lw          $t8, 0x0($v1)
	.word	0x32A6FFFF	# andi        $a2, $s5, 0xFFFF
	.word	0x3319FFFF	# andi        $t9, $t8, 0xFFFF
	.word	0xA4590010	# sh          $t9, 0x10($v0)
	.word	0x8C6E0000	# lw          $t6, 0x0($v1)
	.word	0x00063040	# sll         $a2, $a2, 1
	.word	0x000E7C02	# srl         $t7, $t6, 16
	.word	0xA44F0012	# sh          $t7, 0x12($v0)
	.word	0x8C780004	# lw          $t8, 0x4($v1)
	.word	0x3245FFFF	# andi        $a1, $s2, 0xFFFF
	.word	0x00052840	# sll         $a1, $a1, 1
	.word	0x00067080	# sll         $t6, $a2, 2
	.word	0x33E7FFFF	# andi        $a3, $ra, 0xFFFF
	.word	0x00073840	# sll         $a3, $a3, 1
	.word	0x014E9821	# addu        $s3, $t2, $t6
	.word	0x0005C880	# sll         $t9, $a1, 2
	.word	0xA4580014	# sh          $t8, 0x14($v0)
	.word	0x8E6E0000	# lw          $t6, 0x0($s3)
	.word	0x01599021	# addu        $s2, $t2, $t9
	.word	0x00077880	# sll         $t7, $a3, 2
	.word	0x8E580000	# lw          $t8, 0x0($s2)
	.word	0x014FA021	# addu        $s4, $t2, $t7
	.word	0x31CFFFFF	# andi        $t7, $t6, 0xFFFF
	.word	0x8E8E0000	# lw          $t6, 0x0($s4)
	.word	0x3319FFFF	# andi        $t9, $t8, 0xFFFF
	.word	0x032FC021	# addu        $t8, $t9, $t7
	.word	0x31D9FFFF	# andi        $t9, $t6, 0xFFFF
	.word	0x03197821	# addu        $t7, $t8, $t9
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x01E1001B	# divu        $zero, $t7, $at
	.word	0x24840014	# addiu       $a0, $a0, 0x14
	.word	0x00007012	# mflo        $t6
	.word	0xA44E0018	# sh          $t6, 0x18($v0)
	.word	0x8E6F0000	# lw          $t7, 0x0($s3)
	.word	0x8E580000	# lw          $t8, 0x0($s2)
	.word	0x000F7402	# srl         $t6, $t7, 16
	.word	0x8E8F0000	# lw          $t7, 0x0($s4)
	.word	0x0018CC02	# srl         $t9, $t8, 16
	.word	0x032EC021	# addu        $t8, $t9, $t6
	.word	0x000FCC02	# srl         $t9, $t7, 16
	.word	0x03197021	# addu        $t6, $t8, $t9
	.word	0x01C1001B	# divu        $zero, $t6, $at
	.word	0x00007812	# mflo        $t7
	.word	0xA44F001A	# sh          $t7, 0x1A($v0)
	.word	0x8E790004	# lw          $t9, 0x4($s3)
	.word	0x8E580004	# lw          $t8, 0x4($s2)
	.word	0x8E8F0004	# lw          $t7, 0x4($s4)
	.word	0x03197021	# addu        $t6, $t8, $t9
	.word	0x01CFC021	# addu        $t8, $t6, $t7
	.word	0x0301001B	# divu        $zero, $t8, $at
	.word	0x0000C812	# mflo        $t9
	.word	0xA459001C	# sh          $t9, 0x1C($v0)
	.word	0x8C8EFFF0	# lw          $t6, -0x10($a0)
	.word	0x00000000	# nop
	.word	0xAC4E0020	# sw          $t6, 0x20($v0)
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0xA0500023	# sb          $s0, 0x23($v0)
	.word	0x104CFF67	# beq         $v0, $t4, . + 4 + (-0x99 << 2)
	.word	0x00000000	# nop
	.word	0x104DFFA1	# beq         $v0, $t5, . + 4 + (-0x5F << 2)
	.word	0x00000000	# nop
	.word	0x25290001	# addiu       $t1, $t1, 0x1
	.word	0x1531FF5F	# bne         $t1, $s1, . + 4 + (-0xA1 << 2)
	.word	0x00000000	# nop
	.word	0x8FB0002C	# lw          $s0, 0x2C($sp)
	.word	0x8FB20028	# lw          $s2, 0x28($sp)
	.word	0x8FB30024	# lw          $s3, 0x24($sp)
	.word	0x8FB40020	# lw          $s4, 0x20($sp)
	.word	0x8FB5001C	# lw          $s5, 0x1C($sp)
	.word	0x8FB60018	# lw          $s6, 0x18($sp)
	.word	0x8FB70014	# lw          $s7, 0x14($sp)
	.word	0x8FBE0010	# lw          $fp, 0x10($sp)
	.word	0x8FBF000C	# lw          $ra, 0xC($sp)
	.word	0x00000000	# nop
	.word	0x02201021	# addu        $v0, $s1, $zero
	.word	0x8FB10004	# lw          $s1, 0x4($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0068	# addiu       $sp, $sp, 0x68
	.end	intro_unpack_model
	.set	reorder
