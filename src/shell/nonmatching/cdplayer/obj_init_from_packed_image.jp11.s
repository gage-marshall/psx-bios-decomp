/*
 * obj_init_from_packed_image: NON_MATCHING in src/shell/cdplayer.c; its words as the ROM has them (jp11).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	obj_init_from_packed_image 2
obj_init_from_packed_image:
	.frame	$sp, 0, $31
	.word	0x27BDFFC0	# addiu       $sp, $sp, -0x40
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFA40040	# sw          $a0, 0x40($sp)
	.word	0xAFA60048	# sw          $a2, 0x48($sp)
	.word	0x00A05821	# addu        $t3, $a1, $zero
	.word	0x8D6E0034	# lw          $t6, 0x34($t3)
	.word	0xAFAB0044	# sw          $t3, 0x44($sp)
	.word	0x31CFFFF3	# andi        $t7, $t6, 0xFFF3
	.word	0xAFAF0034	# sw          $t7, 0x34($sp)
	jal	func_8005A970
	.word	0x24040044	# addiu       $a0, $zero, 0x44
	.word	0x8FAB0044	# lw          $t3, 0x44($sp)
	.word	0x14400008	# bnez        $v0, . + 4 + (0x8 << 2)
	.word	0xAFA20030	# sw          $v0, 0x30($sp)
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x24845EFC	# addiu       $a0, $a0, 0x5EFC
	.word	0x24050044	# addiu       $a1, $zero, 0x44
	jal	func_8005A950
	.word	0xAFAB0044	# sw          $t3, 0x44($sp)
	.word	0x8FAB0044	# lw          $t3, 0x44($sp)
	.word	0x00000000	# nop
	.word	0x8FA40034	# lw          $a0, 0x34($sp)
	jal	func_8005A970
	.word	0xAFAB0044	# sw          $t3, 0x44($sp)
	.word	0x8FAB0044	# lw          $t3, 0x44($sp)
	.word	0x1440000A	# bnez        $v0, . + 4 + (0xA << 2)
	.word	0x00405021	# addu        $t2, $v0, $zero
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8FA50034	# lw          $a1, 0x34($sp)
	.word	0xAFAA0028	# sw          $t2, 0x28($sp)
	.word	0x24845F14	# addiu       $a0, $a0, 0x5F14
	jal	func_8005A950
	.word	0xAFAB0044	# sw          $t3, 0x44($sp)
	.word	0x8FAA0028	# lw          $t2, 0x28($sp)
	.word	0x8FAB0044	# lw          $t3, 0x44($sp)
	.word	0x00000000	# nop
	.word	0x8FA90034	# lw          $t1, 0x34($sp)
	.word	0x00004021	# addu        $t0, $zero, $zero
	.word	0x00000000	# nop
	.word	0x05210002	# bgez        $t1, . + 4 + (0x2 << 2)
	.word	0x01200821	# addu        $at, $t1, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00014843	# sra         $t1, $at, 1
	.word	0x1920005D	# blez        $t1, . + 4 + (0x5D << 2)
	.word	0x8FA50030	# lw          $a1, 0x30($sp)
	.word	0x31230003	# andi        $v1, $t1, 0x3
	.word	0x10600019	# beqz        $v1, . + 4 + (0x19 << 2)
	.word	0x00087040	# sll         $t6, $t0, 1
	.word	0x0008C040	# sll         $t8, $t0, 1
	.word	0x01683821	# addu        $a3, $t3, $t0
	.word	0x24E70040	# addiu       $a3, $a3, 0x40
	.word	0x01583021	# addu        $a2, $t2, $t8
	.word	0x80E20000	# lb          $v0, 0x0($a3)
	.word	0x25080001	# addiu       $t0, $t0, 0x1
	.word	0x305900C0	# andi        $t9, $v0, 0xC0
	.word	0x304D0030	# andi        $t5, $v0, 0x30
	.word	0x000D7103	# sra         $t6, $t5, 4
	.word	0x00196083	# sra         $t4, $t9, 2
	.word	0x018E7825	# or          $t7, $t4, $t6
	.word	0xA0CF0000	# sb          $t7, 0x0($a2)
	.word	0x80E20000	# lb          $v0, 0x0($a3)
	.word	0x24C60002	# addiu       $a2, $a2, 0x2
	.word	0x3058000C	# andi        $t8, $v0, 0xC
	.word	0x0018C880	# sll         $t9, $t8, 2
	.word	0x304D0003	# andi        $t5, $v0, 0x3
	.word	0x032D6025	# or          $t4, $t9, $t5
	.word	0xA0CCFFFF	# sb          $t4, -0x1($a2)
	.word	0x1468FFF0	# bne         $v1, $t0, . + 4 + (-0x10 << 2)
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0x11090043	# beq         $t0, $t1, . + 4 + (0x43 << 2)
	.word	0x8FA50030	# lw          $a1, 0x30($sp)
	.word	0x00087040	# sll         $t6, $t0, 1
	.word	0x01683821	# addu        $a3, $t3, $t0
	.word	0x24E70040	# addiu       $a3, $a3, 0x40
	.word	0x014E3021	# addu        $a2, $t2, $t6
	.word	0x80E20000	# lb          $v0, 0x0($a3)
	.word	0x25080004	# addiu       $t0, $t0, 0x4
	.word	0x304F00C0	# andi        $t7, $v0, 0xC0
	.word	0x30590030	# andi        $t9, $v0, 0x30
	.word	0x00196903	# sra         $t5, $t9, 4
	.word	0x000FC083	# sra         $t8, $t7, 2
	.word	0x030D6025	# or          $t4, $t8, $t5
	.word	0xA0CC0000	# sb          $t4, 0x0($a2)
	.word	0x80E20000	# lb          $v0, 0x0($a3)
	.word	0x24C60008	# addiu       $a2, $a2, 0x8
	.word	0x304E000C	# andi        $t6, $v0, 0xC
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x30590003	# andi        $t9, $v0, 0x3
	.word	0x01F9C025	# or          $t8, $t7, $t9
	.word	0xA0D8FFF9	# sb          $t8, -0x7($a2)
	.word	0x80E30001	# lb          $v1, 0x1($a3)
	.word	0x24E70004	# addiu       $a3, $a3, 0x4
	.word	0x306D00C0	# andi        $t5, $v1, 0xC0
	.word	0x306E0030	# andi        $t6, $v1, 0x30
	.word	0x000E7903	# sra         $t7, $t6, 4
	.word	0x000D6083	# sra         $t4, $t5, 2
	.word	0x018FC825	# or          $t9, $t4, $t7
	.word	0xA0D9FFFA	# sb          $t9, -0x6($a2)
	.word	0x80E3FFFD	# lb          $v1, -0x3($a3)
	.word	0x00000000	# nop
	.word	0x3078000C	# andi        $t8, $v1, 0xC
	.word	0x00186880	# sll         $t5, $t8, 2
	.word	0x306E0003	# andi        $t6, $v1, 0x3
	.word	0x01AE6025	# or          $t4, $t5, $t6
	.word	0xA0CCFFFB	# sb          $t4, -0x5($a2)
	.word	0x80E4FFFE	# lb          $a0, -0x2($a3)
	.word	0x00000000	# nop
	.word	0x308F00C0	# andi        $t7, $a0, 0xC0
	.word	0x30980030	# andi        $t8, $a0, 0x30
	.word	0x00186903	# sra         $t5, $t8, 4
	.word	0x000FC883	# sra         $t9, $t7, 2
	.word	0x032D7025	# or          $t6, $t9, $t5
	.word	0xA0CEFFFC	# sb          $t6, -0x4($a2)
	.word	0x80E4FFFE	# lb          $a0, -0x2($a3)
	.word	0x00000000	# nop
	.word	0x308C000C	# andi        $t4, $a0, 0xC
	.word	0x000C7880	# sll         $t7, $t4, 2
	.word	0x30980003	# andi        $t8, $a0, 0x3
	.word	0x01F8C825	# or          $t9, $t7, $t8
	.word	0xA0D9FFFD	# sb          $t9, -0x3($a2)
	.word	0x80E5FFFF	# lb          $a1, -0x1($a3)
	.word	0x00000000	# nop
	.word	0x30AD00C0	# andi        $t5, $a1, 0xC0
	.word	0x30AC0030	# andi        $t4, $a1, 0x30
	.word	0x000C7903	# sra         $t7, $t4, 4
	.word	0x000D7083	# sra         $t6, $t5, 2
	.word	0x01CFC025	# or          $t8, $t6, $t7
	.word	0xA0D8FFFE	# sb          $t8, -0x2($a2)
	.word	0x80E5FFFF	# lb          $a1, -0x1($a3)
	.word	0x00000000	# nop
	.word	0x30B9000C	# andi        $t9, $a1, 0xC
	.word	0x00196880	# sll         $t5, $t9, 2
	.word	0x30AC0003	# andi        $t4, $a1, 0x3
	.word	0x01AC7025	# or          $t6, $t5, $t4
	.word	0x1509FFC4	# bne         $t0, $t1, . + 4 + (-0x3C << 2)
	.word	0xA0CEFFFF	# sb          $t6, -0x1($a2)
	.word	0x8FA50030	# lw          $a1, 0x30($sp)
	.word	0x01602021	# addu        $a0, $t3, $zero
	.word	0x24060044	# addiu       $a2, $zero, 0x44
	jal	util_copy_bytes
	.word	0xAFAA0028	# sw          $t2, 0x28($sp)
	.word	0x8FAA0028	# lw          $t2, 0x28($sp)
	.word	0x8FA50030	# lw          $a1, 0x30($sp)
	.word	0x8FA60034	# lw          $a2, 0x34($sp)
	.word	0x01402021	# addu        $a0, $t2, $zero
	jal	util_copy_bytes
	.word	0x24A50040	# addiu       $a1, $a1, 0x40
	.word	0x8FAA0028	# lw          $t2, 0x28($sp)
	.word	0x8FA40040	# lw          $a0, 0x40($sp)
	.word	0x8FA50030	# lw          $a1, 0x30($sp)
	.word	0x8FA60048	# lw          $a2, 0x48($sp)
	jal	spr_init_from_tim
	.word	0x00000000	# nop
	.word	0x8FAA0028	# lw          $t2, 0x28($sp)
	jal	func_8005A980
	.word	0x01402021	# addu        $a0, $t2, $zero
	.word	0x8FA40030	# lw          $a0, 0x30($sp)
	jal	func_8005A980
	.word	0x00000000	# nop
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x27BD0040	# addiu       $sp, $sp, 0x40
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	obj_init_from_packed_image
	.set	reorder
