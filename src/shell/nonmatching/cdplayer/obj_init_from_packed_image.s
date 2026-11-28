/*
 * obj_init_from_packed_image: NON_MATCHING in src/shell/cdplayer.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	obj_init_from_packed_image 2
obj_init_from_packed_image:
	.frame	$sp, 0, $31
	.word	0x27BDFFB8	# addiu       $sp, $sp, -0x48
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFA40048	# sw          $a0, 0x48($sp)
	.word	0xAFA60050	# sw          $a2, 0x50($sp)
	.word	0x84AE0010	# lh          $t6, 0x10($a1)
	.word	0x24020008	# addiu       $v0, $zero, 0x8
	.word	0x144E0007	# bne         $v0, $t6, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x84AF0012	# lh          $t7, 0x12($a1)
	.word	0x00000000	# nop
	.word	0x144F0003	# bne         $v0, $t7, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x100000D0	# b           . + 4 + (0xD0 << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x8CAC0034	# lw          $t4, 0x34($a1)
	.word	0x24AA0040	# addiu       $t2, $a1, 0x40
	.word	0x318CFFF3	# andi        $t4, $t4, 0xFFF3
	.word	0xAFAC0038	# sw          $t4, 0x38($sp)
	.word	0xAFAA0028	# sw          $t2, 0x28($sp)
	.word	0xAFA5004C	# sw          $a1, 0x4C($sp)
	jal	func_8005A970
	.word	0x24040044	# addiu       $a0, $zero, 0x44
	.word	0x8FAA0028	# lw          $t2, 0x28($sp)
	.word	0x8FAC0038	# lw          $t4, 0x38($sp)
	.word	0x1440000A	# bnez        $v0, . + 4 + (0xA << 2)
	.word	0xAFA20034	# sw          $v0, 0x34($sp)
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0xAFAA0028	# sw          $t2, 0x28($sp)
	.word	0x248466BC	# addiu       $a0, $a0, 0x66BC
	.word	0x24050044	# addiu       $a1, $zero, 0x44
	jal	func_8005A950
	.word	0xAFAC0038	# sw          $t4, 0x38($sp)
	.word	0x8FAA0028	# lw          $t2, 0x28($sp)
	.word	0x8FAC0038	# lw          $t4, 0x38($sp)
	.word	0x00000000	# nop
	.word	0xAFAA0028	# sw          $t2, 0x28($sp)
	.word	0x01802021	# addu        $a0, $t4, $zero
	jal	func_8005A970
	.word	0xAFAC0038	# sw          $t4, 0x38($sp)
	.word	0x8FAA0028	# lw          $t2, 0x28($sp)
	.word	0x8FAC0038	# lw          $t4, 0x38($sp)
	.word	0x1440000C	# bnez        $v0, . + 4 + (0xC << 2)
	.word	0x00405821	# addu        $t3, $v0, $zero
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0xAFAA0028	# sw          $t2, 0x28($sp)
	.word	0xAFAB002C	# sw          $t3, 0x2C($sp)
	.word	0x248466D4	# addiu       $a0, $a0, 0x66D4
	.word	0x01802821	# addu        $a1, $t4, $zero
	jal	func_8005A950
	.word	0xAFAC0038	# sw          $t4, 0x38($sp)
	.word	0x8FAA0028	# lw          $t2, 0x28($sp)
	.word	0x8FAB002C	# lw          $t3, 0x2C($sp)
	.word	0x8FAC0038	# lw          $t4, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x8FB80050	# lw          $t8, 0x50($sp)
	.word	0x00000000	# nop
	.word	0x13000063	# beqz        $t8, . + 4 + (0x63 << 2)
	.word	0x00000000	# nop
	.word	0x00004021	# addu        $t0, $zero, $zero
	.word	0x05810002	# bgez        $t4, . + 4 + (0x2 << 2)
	.word	0x01800821	# addu        $at, $t4, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00014843	# sra         $t1, $at, 1
	.word	0x19200085	# blez        $t1, . + 4 + (0x85 << 2)
	.word	0x8FA4004C	# lw          $a0, 0x4C($sp)
	.word	0x31230003	# andi        $v1, $t1, 0x3
	.word	0x10600018	# beqz        $v1, . + 4 + (0x18 << 2)
	.word	0x0008C840	# sll         $t9, $t0, 1
	.word	0x0008C840	# sll         $t9, $t0, 1
	.word	0x01793021	# addu        $a2, $t3, $t9
	.word	0x01483821	# addu        $a3, $t2, $t0
	.word	0x80E20000	# lb          $v0, 0x0($a3)
	.word	0x25080001	# addiu       $t0, $t0, 0x1
	.word	0x304D00C0	# andi        $t5, $v0, 0xC0
	.word	0x304F0030	# andi        $t7, $v0, 0x30
	.word	0x000FC103	# sra         $t8, $t7, 4
	.word	0x000D7083	# sra         $t6, $t5, 2
	.word	0x01D8C825	# or          $t9, $t6, $t8
	.word	0xA0D90000	# sb          $t9, 0x0($a2)
	.word	0x80E20000	# lb          $v0, 0x0($a3)
	.word	0x24C60002	# addiu       $a2, $a2, 0x2
	.word	0x304D000C	# andi        $t5, $v0, 0xC
	.word	0x000D7880	# sll         $t7, $t5, 2
	.word	0x304E0003	# andi        $t6, $v0, 0x3
	.word	0x01EEC025	# or          $t8, $t7, $t6
	.word	0xA0D8FFFF	# sb          $t8, -0x1($a2)
	.word	0x1468FFF0	# bne         $v1, $t0, . + 4 + (-0x10 << 2)
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0x1109006C	# beq         $t0, $t1, . + 4 + (0x6C << 2)
	.word	0x8FA4004C	# lw          $a0, 0x4C($sp)
	.word	0x0008C840	# sll         $t9, $t0, 1
	.word	0x01793021	# addu        $a2, $t3, $t9
	.word	0x01483821	# addu        $a3, $t2, $t0
	.word	0x80E20000	# lb          $v0, 0x0($a3)
	.word	0x25080004	# addiu       $t0, $t0, 0x4
	.word	0x304D00C0	# andi        $t5, $v0, 0xC0
	.word	0x304E0030	# andi        $t6, $v0, 0x30
	.word	0x000EC103	# sra         $t8, $t6, 4
	.word	0x000D7883	# sra         $t7, $t5, 2
	.word	0x01F8C825	# or          $t9, $t7, $t8
	.word	0xA0D90000	# sb          $t9, 0x0($a2)
	.word	0x80E20000	# lb          $v0, 0x0($a3)
	.word	0x24C60008	# addiu       $a2, $a2, 0x8
	.word	0x304D000C	# andi        $t5, $v0, 0xC
	.word	0x000D7080	# sll         $t6, $t5, 2
	.word	0x304F0003	# andi        $t7, $v0, 0x3
	.word	0x01CFC025	# or          $t8, $t6, $t7
	.word	0xA0D8FFF9	# sb          $t8, -0x7($a2)
	.word	0x80E30001	# lb          $v1, 0x1($a3)
	.word	0x24E70004	# addiu       $a3, $a3, 0x4
	.word	0x307900C0	# andi        $t9, $v1, 0xC0
	.word	0x306E0030	# andi        $t6, $v1, 0x30
	.word	0x000E7903	# sra         $t7, $t6, 4
	.word	0x00196883	# sra         $t5, $t9, 2
	.word	0x01AFC025	# or          $t8, $t5, $t7
	.word	0xA0D8FFFA	# sb          $t8, -0x6($a2)
	.word	0x80E3FFFD	# lb          $v1, -0x3($a3)
	.word	0x00000000	# nop
	.word	0x3079000C	# andi        $t9, $v1, 0xC
	.word	0x00197080	# sll         $t6, $t9, 2
	.word	0x306D0003	# andi        $t5, $v1, 0x3
	.word	0x01CD7825	# or          $t7, $t6, $t5
	.word	0xA0CFFFFB	# sb          $t7, -0x5($a2)
	.word	0x80E4FFFE	# lb          $a0, -0x2($a3)
	.word	0x00000000	# nop
	.word	0x309800C0	# andi        $t8, $a0, 0xC0
	.word	0x308E0030	# andi        $t6, $a0, 0x30
	.word	0x000E6903	# sra         $t5, $t6, 4
	.word	0x0018C883	# sra         $t9, $t8, 2
	.word	0x032D7825	# or          $t7, $t9, $t5
	.word	0xA0CFFFFC	# sb          $t7, -0x4($a2)
	.word	0x80E4FFFE	# lb          $a0, -0x2($a3)
	.word	0x00000000	# nop
	.word	0x3098000C	# andi        $t8, $a0, 0xC
	.word	0x00187080	# sll         $t6, $t8, 2
	.word	0x30990003	# andi        $t9, $a0, 0x3
	.word	0x01D96825	# or          $t5, $t6, $t9
	.word	0xA0CDFFFD	# sb          $t5, -0x3($a2)
	.word	0x80E5FFFF	# lb          $a1, -0x1($a3)
	.word	0x00000000	# nop
	.word	0x30AF00C0	# andi        $t7, $a1, 0xC0
	.word	0x30AE0030	# andi        $t6, $a1, 0x30
	.word	0x000EC903	# sra         $t9, $t6, 4
	.word	0x000FC083	# sra         $t8, $t7, 2
	.word	0x03196825	# or          $t5, $t8, $t9
	.word	0xA0CDFFFE	# sb          $t5, -0x2($a2)
	.word	0x80E5FFFF	# lb          $a1, -0x1($a3)
	.word	0x00000000	# nop
	.word	0x30AF000C	# andi        $t7, $a1, 0xC
	.word	0x000F7080	# sll         $t6, $t7, 2
	.word	0x30B80003	# andi        $t8, $a1, 0x3
	.word	0x01D8C825	# or          $t9, $t6, $t8
	.word	0x1509FFC4	# bne         $t0, $t1, . + 4 + (-0x3C << 2)
	.word	0xA0D9FFFF	# sb          $t9, -0x1($a2)
	.word	0x1000002A	# b           . + 4 + (0x2A << 2)
	.word	0x8FA4004C	# lw          $a0, 0x4C($sp)
	.word	0x81420000	# lb          $v0, 0x0($t2)
	.word	0x00000000	# nop
	.word	0x3042000F	# andi        $v0, $v0, 0xF
	.word	0x14400003	# bnez        $v0, . + 4 + (0x3 << 2)
	.word	0x00004021	# addu        $t0, $zero, $zero
	.word	0x24020010	# addiu       $v0, $zero, 0x10
	.word	0x00004021	# addu        $t0, $zero, $zero
	.word	0x19800020	# blez        $t4, . + 4 + (0x20 << 2)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x01403821	# addu        $a3, $t2, $zero
	.word	0x01601821	# addu        $v1, $t3, $zero
	.word	0x80ED0000	# lb          $t5, 0x0($a3)
	.word	0x2442FFFF	# addiu       $v0, $v0, -0x1
	.word	0x31AF00F0	# andi        $t7, $t5, 0xF0
	.word	0x1C400007	# bgtz        $v0, . + 4 + (0x7 << 2)
	.word	0xA06F0000	# sb          $t7, 0x0($v1)
	.word	0x80E20001	# lb          $v0, 0x1($a3)
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0x3042000F	# andi        $v0, $v0, 0xF
	.word	0x14400002	# bnez        $v0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x24020010	# addiu       $v0, $zero, 0x10
	.word	0x80F80000	# lb          $t8, 0x0($a3)
	.word	0x806E0000	# lb          $t6, 0x0($v1)
	.word	0x331900F0	# andi        $t9, $t8, 0xF0
	.word	0x00196903	# sra         $t5, $t9, 4
	.word	0x2442FFFF	# addiu       $v0, $v0, -0x1
	.word	0x01CD7825	# or          $t7, $t6, $t5
	.word	0xA06F0000	# sb          $t7, 0x0($v1)
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x1C400007	# bgtz        $v0, . + 4 + (0x7 << 2)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x80E20001	# lb          $v0, 0x1($a3)
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0x3042000F	# andi        $v0, $v0, 0xF
	.word	0x14400002	# bnez        $v0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x24020010	# addiu       $v0, $zero, 0x10
	.word	0x148CFFE4	# bne         $a0, $t4, . + 4 + (-0x1C << 2)
	.word	0x00000000	# nop
	.word	0x8FA4004C	# lw          $a0, 0x4C($sp)
	.word	0x8FA50034	# lw          $a1, 0x34($sp)
	.word	0xAFAB002C	# sw          $t3, 0x2C($sp)
	.word	0x24060044	# addiu       $a2, $zero, 0x44
	jal	util_copy_bytes
	.word	0xAFAC0038	# sw          $t4, 0x38($sp)
	.word	0x8FAB002C	# lw          $t3, 0x2C($sp)
	.word	0x8FAC0038	# lw          $t4, 0x38($sp)
	.word	0x8FA50034	# lw          $a1, 0x34($sp)
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x01803021	# addu        $a2, $t4, $zero
	jal	util_copy_bytes
	.word	0x24A50040	# addiu       $a1, $a1, 0x40
	.word	0x8FAB002C	# lw          $t3, 0x2C($sp)
	.word	0x8FA40048	# lw          $a0, 0x48($sp)
	.word	0x8FA50034	# lw          $a1, 0x34($sp)
	jal	spr_init_from_tim
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x8FAB002C	# lw          $t3, 0x2C($sp)
	jal	func_8005A980
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x8FA40034	# lw          $a0, 0x34($sp)
	jal	func_8005A980
	.word	0x00000000	# nop
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x27BD0048	# addiu       $sp, $sp, 0x48
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	obj_init_from_packed_image
	.set	reorder
