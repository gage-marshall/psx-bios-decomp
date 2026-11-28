/*
 * card_mount: NON_MATCHING in src/rom/card.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	card_mount 2
card_mount:
	.frame	$sp, 0, $31
	.word	0x27BDFF58	# addiu       $sp, $sp, -0xA8
	.word	0xAFBF0034	# sw          $ra, 0x34($sp)
	.word	0xAFB50030	# sw          $s5, 0x30($sp)
	.word	0xAFB4002C	# sw          $s4, 0x2C($sp)
	.word	0xAFB30028	# sw          $s3, 0x28($sp)
	.word	0xAFB20024	# sw          $s2, 0x24($sp)
	.word	0xAFB10020	# sw          $s1, 0x20($sp)
	.word	0xAFB0001C	# sw          $s0, 0x1C($sp)
	jal	B__new_card
	.word	0xAFA400A8	# sw          $a0, 0xA8($sp)
	.word	0x8FA400A8	# lw          $a0, 0xA8($sp)
	.word	0x3C0FA001	# lui         $t7, 0xA001
	.word	0x25EFBE48	# addiu       $t7, $t7, -0x41B8
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x04810002	# bgez        $a0, . + 4 + (0x2 << 2)
	.word	0x00800821	# addu        $at, $a0, $zero
	.word	0x2421000F	# addiu       $at, $at, 0xF
	.word	0x00011103	# sra         $v0, $at, 4
	.word	0x000271C0	# sll         $t6, $v0, 7
	.word	0x01CF9821	# addu        $s3, $t6, $t7
	.word	0x02603021	# addu        $a2, $s3, $zero
	jal	B__card_read
	.word	0xAFA2004C	# sw          $v0, 0x4C($sp)
	.word	0x24150001	# addiu       $s5, $zero, 0x1
	.word	0x14550006	# bne         $v0, $s5, . + 4 + (0x6 << 2)
	.word	0x8FA2004C	# lw          $v0, 0x4C($sp)
	jal	card_wait_done
	.word	0x00000000	# nop
	.word	0x14400011	# bnez        $v0, . + 4 + (0x11 << 2)
	.word	0x00000000	# nop
	.word	0x8FA2004C	# lw          $v0, 0x4C($sp)
	.word	0x3C19A001	# lui         $t9, 0xA001
	.word	0x0002C100	# sll         $t8, $v0, 4
	.word	0x00024880	# sll         $t1, $v0, 2
	.word	0x3C0AA001	# lui         $t2, 0xA001
	.word	0x01224821	# addu        $t1, $t1, $v0
	.word	0x0302C023	# subu        $t8, $t8, $v0
	.word	0x0018C140	# sll         $t8, $t8, 5
	.word	0x00094900	# sll         $t1, $t1, 4
	.word	0x254AB9E8	# addiu       $t2, $t2, -0x4618
	.word	0x2739BA88	# addiu       $t9, $t9, -0x4578
	.word	0x03199021	# addu        $s2, $t8, $t9
	.word	0x012A8821	# addu        $s1, $t1, $t2
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x100000E7	# b           . + 4 + (0xE7 << 2)
	.word	0x2414000F	# addiu       $s4, $zero, 0xF
	.word	0x926B0000	# lbu         $t3, 0x0($s3)
	.word	0x2401004D	# addiu       $at, $zero, 0x4D
	.word	0x15610005	# bne         $t3, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x926C0001	# lbu         $t4, 0x1($s3)
	.word	0x24010043	# addiu       $at, $zero, 0x43
	.word	0x1181001B	# beq         $t4, $at, . + 4 + (0x1B << 2)
	.word	0x00000000	# nop
	.word	0x3C0DA001	# lui         $t5, 0xA001
	.word	0x8DAD9F90	# lw          $t5, -0x6070($t5)
	.word	0x00000000	# nop
	.word	0x15B50007	# bne         $t5, $s5, . + 4 + (0x7 << 2)
	.word	0x8FA2004C	# lw          $v0, 0x4C($sp)
	.word	0x8FA400A8	# lw          $a0, 0xA8($sp)
	jal	card_format
	.word	0x00000000	# nop
	.word	0x100000E9	# b           . + 4 + (0xE9 << 2)
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x8FA2004C	# lw          $v0, 0x4C($sp)
	.word	0x3C0FA001	# lui         $t7, 0xA001
	.word	0x00027100	# sll         $t6, $v0, 4
	.word	0x0002C080	# sll         $t8, $v0, 2
	.word	0x3C19A001	# lui         $t9, 0xA001
	.word	0x0302C021	# addu        $t8, $t8, $v0
	.word	0x01C27023	# subu        $t6, $t6, $v0
	.word	0x000E7140	# sll         $t6, $t6, 5
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x2739B9E8	# addiu       $t9, $t9, -0x4618
	.word	0x25EFBA88	# addiu       $t7, $t7, -0x4578
	.word	0x01CF9021	# addu        $s2, $t6, $t7
	.word	0x03198821	# addu        $s1, $t8, $t9
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x100000C5	# b           . + 4 + (0xC5 << 2)
	.word	0x2414000F	# addiu       $s4, $zero, 0xF
	jal	B__new_card
	.word	0x00000000	# nop
	.word	0x8FA400A8	# lw          $a0, 0xA8($sp)
	.word	0x2405003F	# addiu       $a1, $zero, 0x3F
	jal	B__card_write
	.word	0x02603021	# addu        $a2, $s3, $zero
	jal	card_wait_done
	.word	0x00000000	# nop
	.word	0x8FA9004C	# lw          $t1, 0x4C($sp)
	.word	0x3C0BA001	# lui         $t3, 0xA001
	.word	0x00095100	# sll         $t2, $t1, 4
	.word	0x01495023	# subu        $t2, $t2, $t1
	.word	0x000A5140	# sll         $t2, $t2, 5
	.word	0x256BBA88	# addiu       $t3, $t3, -0x4578
	.word	0x014B9021	# addu        $s2, $t2, $t3
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x2414000F	# addiu       $s4, $zero, 0xF
	.word	0x00106140	# sll         $t4, $s0, 5
	.word	0x024C3021	# addu        $a2, $s2, $t4
	.word	0x00C02021	# addu        $a0, $a2, $zero
	.word	0xAFA60048	# sw          $a2, 0x48($sp)
	jal	bzero
	.word	0x24050020	# addiu       $a1, $zero, 0x20
	.word	0x8FA60048	# lw          $a2, 0x48($sp)
	.word	0x240D00A0	# addiu       $t5, $zero, 0xA0
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0xACCD0000	# sw          $t5, 0x0($a2)
	.word	0x1614FFF5	# bne         $s0, $s4, . + 4 + (-0xB << 2)
	.word	0xACC00004	# sw          $zero, 0x4($a2)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x8FA400A8	# lw          $a0, 0xA8($sp)
	.word	0x26110001	# addiu       $s1, $s0, 0x1
	.word	0x02202821	# addu        $a1, $s1, $zero
	jal	B__card_read
	.word	0x02603021	# addu        $a2, $s3, $zero
	.word	0x14550006	# bne         $v0, $s5, . + 4 + (0x6 << 2)
	.word	0x8FAE004C	# lw          $t6, 0x4C($sp)
	jal	card_wait_done
	.word	0x00000000	# nop
	.word	0x1440000A	# bnez        $v0, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x8FAE004C	# lw          $t6, 0x4C($sp)
	.word	0x3C18A001	# lui         $t8, 0xA001
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x01EE7821	# addu        $t7, $t7, $t6
	.word	0x000F7900	# sll         $t7, $t7, 4
	.word	0x2718B9E8	# addiu       $t8, $t8, -0x4618
	.word	0x01F88821	# addu        $s1, $t7, $t8
	.word	0x10000093	# b           . + 4 + (0x93 << 2)
	.word	0x00008021	# addu        $s0, $zero, $zero
	jal	card_check_frame
	.word	0x02602021	# addu        $a0, $s3, $zero
	.word	0x1440000B	# bnez        $v0, . + 4 + (0xB << 2)
	.word	0x00105940	# sll         $t3, $s0, 5
	.word	0x8FB9004C	# lw          $t9, 0x4C($sp)
	.word	0x3C0AA001	# lui         $t2, 0xA001
	.word	0x00194880	# sll         $t1, $t9, 2
	.word	0x01394821	# addu        $t1, $t1, $t9
	.word	0x00094900	# sll         $t1, $t1, 4
	.word	0x254AB9E8	# addiu       $t2, $t2, -0x4618
	.word	0x012A8821	# addu        $s1, $t1, $t2
	.word	0x10000086	# b           . + 4 + (0x86 << 2)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x00105940	# sll         $t3, $s0, 5
	.word	0x024B2021	# addu        $a0, $s2, $t3
	.word	0x02602821	# addu        $a1, $s3, $zero
	jal	memcpy
	.word	0x24060020	# addiu       $a2, $zero, 0x20
	.word	0x02208021	# addu        $s0, $s1, $zero
	.word	0x1614FFD9	# bne         $s0, $s4, . + 4 + (-0x27 << 2)
	.word	0x8FA400A8	# lw          $a0, 0xA8($sp)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x27A300A8	# addiu       $v1, $sp, 0xA8
	.word	0x24110052	# addiu       $s1, $zero, 0x52
	.word	0xAC60FFB0	# sw          $zero, -0x50($v1)
	.word	0x8FA4004C	# lw          $a0, 0x4C($sp)
	.word	0xAFA30048	# sw          $v1, 0x48($sp)
	jal	card_check_chain
	.word	0x02002821	# addu        $a1, $s0, $zero
	.word	0x8FA30048	# lw          $v1, 0x48($sp)
	.word	0x14550002	# bne         $v0, $s5, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0xAC71FFB0	# sw          $s1, -0x50($v1)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x1614FFF5	# bne         $s0, $s4, . + 4 + (-0xB << 2)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0xAFA00058	# sw          $zero, 0x58($sp)
	.word	0xAFA0005C	# sw          $zero, 0x5C($sp)
	.word	0xAFA00060	# sw          $zero, 0x60($sp)
	.word	0x24100003	# addiu       $s0, $zero, 0x3
	.word	0x27A300B4	# addiu       $v1, $sp, 0xB4
	.word	0x27A200E4	# addiu       $v0, $sp, 0xE4
	.word	0xAC60FFB0	# sw          $zero, -0x50($v1)
	.word	0x24630010	# addiu       $v1, $v1, 0x10
	.word	0xAC60FFA4	# sw          $zero, -0x5C($v1)
	.word	0xAC60FFA8	# sw          $zero, -0x58($v1)
	.word	0x1462FFFB	# bne         $v1, $v0, . + 4 + (-0x5 << 2)
	.word	0xAC60FFAC	# sw          $zero, -0x54($v1)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x3405FFFF	# ori         $a1, $zero, 0xFFFF
	.word	0x24070051	# addiu       $a3, $zero, 0x51
	.word	0x240800A1	# addiu       $t0, $zero, 0xA1
	.word	0x00106140	# sll         $t4, $s0, 5
	.word	0x024C3021	# addu        $a2, $s2, $t4
	.word	0x8CC20000	# lw          $v0, 0x0($a2)
	.word	0x00000000	# nop
	.word	0x10E20004	# beq         $a3, $v0, . + 4 + (0x4 << 2)
	.word	0x00106880	# sll         $t5, $s0, 2
	.word	0x1502001E	# bne         $t0, $v0, . + 4 + (0x1E << 2)
	.word	0x00000000	# nop
	.word	0x00106880	# sll         $t5, $s0, 2
	.word	0x03AD7021	# addu        $t6, $sp, $t5
	.word	0xADD50058	# sw          $s5, 0x58($t6)
	.word	0x8CC40004	# lw          $a0, 0x4($a2)
	.word	0x94C30008	# lhu         $v1, 0x8($a2)
	.word	0x00000000	# nop
	.word	0x04810002	# bgez        $a0, . + 4 + (0x2 << 2)
	.word	0x00800821	# addu        $at, $a0, $zero
	.word	0x24211FFF	# addiu       $at, $at, 0x1FFF
	.word	0x00012343	# sra         $a0, $at, 13
	.word	0x2484FFFF	# addiu       $a0, $a0, -0x1
	.word	0x18800011	# blez        $a0, . + 4 + (0x11 << 2)
	.word	0x00000000	# nop
	.word	0x1065000F	# beq         $v1, $a1, . + 4 + (0xF << 2)
	.word	0x00000000	# nop
	.word	0x00037880	# sll         $t7, $v1, 2
	.word	0x27B800A8	# addiu       $t8, $sp, 0xA8
	.word	0x01F81021	# addu        $v0, $t7, $t8
	.word	0x8C59FFB0	# lw          $t9, -0x50($v0)
	.word	0x00035140	# sll         $t2, $v1, 5
	.word	0x27290001	# addiu       $t1, $t9, 0x1
	.word	0xAC49FFB0	# sw          $t1, -0x50($v0)
	.word	0x024A5821	# addu        $t3, $s2, $t2
	.word	0x95630008	# lhu         $v1, 0x8($t3)
	.word	0x2484FFFF	# addiu       $a0, $a0, -0x1
	.word	0x18800003	# blez        $a0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x1465FFF4	# bne         $v1, $a1, . + 4 + (-0xC << 2)
	.word	0x00037880	# sll         $t7, $v1, 2
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2A01000F	# slti        $at, $s0, 0xF
	.word	0x1420FFD9	# bnez        $at, . + 4 + (-0x27 << 2)
	.word	0x00106140	# sll         $t4, $s0, 5
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x27A300A8	# addiu       $v1, $sp, 0xA8
	.word	0x3402FFFF	# ori         $v0, $zero, 0xFFFF
	.word	0x8C6CFFB0	# lw          $t4, -0x50($v1)
	.word	0x00000000	# nop
	.word	0x15800007	# bnez        $t4, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x00106940	# sll         $t5, $s0, 5
	.word	0x024D3021	# addu        $a2, $s2, $t5
	.word	0xACC00004	# sw          $zero, 0x4($a2)
	.word	0x240E00A0	# addiu       $t6, $zero, 0xA0
	.word	0xACCE0000	# sw          $t6, 0x0($a2)
	.word	0xA4C20008	# sh          $v0, 0x8($a2)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x1614FFF4	# bne         $s0, $s4, . + 4 + (-0xC << 2)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x8FAF004C	# lw          $t7, 0x4C($sp)
	.word	0x3C19A001	# lui         $t9, 0xA001
	.word	0x000FC080	# sll         $t8, $t7, 2
	.word	0x030FC021	# addu        $t8, $t8, $t7
	.word	0x0018C100	# sll         $t8, $t8, 4
	.word	0x2739B9E8	# addiu       $t9, $t9, -0x4618
	.word	0x03198821	# addu        $s1, $t8, $t9
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x8FA400A8	# lw          $a0, 0xA8($sp)
	.word	0x26050010	# addiu       $a1, $s0, 0x10
	jal	B__card_read
	.word	0x02603021	# addu        $a2, $s3, $zero
	.word	0x14550005	# bne         $v0, $s5, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	jal	card_wait_done
	.word	0x00000000	# nop
	.word	0x14400003	# bnez        $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000012	# b           . + 4 + (0x12 << 2)
	.word	0x00008021	# addu        $s0, $zero, $zero
	jal	card_check_frame
	.word	0x02602021	# addu        $a0, $s3, $zero
	.word	0x14400004	# bnez        $v0, . + 4 + (0x4 << 2)
	.word	0x00104880	# sll         $t1, $s0, 2
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x00104880	# sll         $t1, $s0, 2
	.word	0x02292021	# addu        $a0, $s1, $t1
	.word	0x02602821	# addu        $a1, $s3, $zero
	jal	memcpy
	.word	0x24060004	# addiu       $a2, $zero, 0x4
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x24010014	# addiu       $at, $zero, 0x14
	.word	0x1601FFE7	# bne         $s0, $at, . + 4 + (-0x19 << 2)
	.word	0x8FA400A8	# lw          $a0, 0xA8($sp)
	.word	0x10000014	# b           . + 4 + (0x14 << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x00105140	# sll         $t2, $s0, 5
	.word	0x024A2021	# addu        $a0, $s2, $t2
	jal	bzero
	.word	0x24050020	# addiu       $a1, $zero, 0x20
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x1614FFFB	# bne         $s0, $s4, . + 4 + (-0x5 << 2)
	.word	0x00105140	# sll         $t2, $s0, 5
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x2403FFFF	# addiu       $v1, $zero, -0x1
	.word	0x24040014	# addiu       $a0, $zero, 0x14
	.word	0x00105880	# sll         $t3, $s0, 2
	.word	0x022B1021	# addu        $v0, $s1, $t3
	.word	0xAC430000	# sw          $v1, 0x0($v0)
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0xAC430004	# sw          $v1, 0x4($v0)
	.word	0xAC430008	# sw          $v1, 0x8($v0)
	.word	0x1604FFF9	# bne         $s0, $a0, . + 4 + (-0x7 << 2)
	.word	0xAC43000C	# sw          $v1, 0xC($v0)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x8FB0001C	# lw          $s0, 0x1C($sp)
	.word	0x8FB10020	# lw          $s1, 0x20($sp)
	.word	0x8FB20024	# lw          $s2, 0x24($sp)
	.word	0x8FB30028	# lw          $s3, 0x28($sp)
	.word	0x8FB4002C	# lw          $s4, 0x2C($sp)
	.word	0x8FB50030	# lw          $s5, 0x30($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD00A8	# addiu       $sp, $sp, 0xA8
	.end	card_mount
	.set	reorder
