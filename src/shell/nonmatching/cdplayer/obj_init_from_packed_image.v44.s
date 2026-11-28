/*
 * obj_init_from_packed_image: NON_MATCHING in src/shell/cdplayer.c; its words as the ROM has them (v44).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	obj_init_from_packed_image 2
obj_init_from_packed_image:
	.frame	$sp, 0, $31
	.word	0x27BDFFC0	# addiu       $sp, $sp, -0x40
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0xAFA40040	# sw          $a0, 0x40($sp)
	.word	0xAFA60048	# sw          $a2, 0x48($sp)
	.word	0x00A01821	# addu        $v1, $a1, $zero
	.word	0x846E0010	# lh          $t6, 0x10($v1)
	.word	0x24020008	# addiu       $v0, $zero, 0x8
	.word	0x144E0007	# bne         $v0, $t6, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x846F0012	# lh          $t7, 0x12($v1)
	.word	0x00000000	# nop
	.word	0x144F0003	# bne         $v0, $t7, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x100000A1	# b           . + 4 + (0xA1 << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x8C6B0034	# lw          $t3, 0x34($v1)
	.word	0x246A0040	# addiu       $t2, $v1, 0x40
	.word	0x3C05801C	# lui         $a1, 0x801C
	.word	0x316BFFF3	# andi        $t3, $t3, 0xFFF3
	.word	0xAFAB0030	# sw          $t3, 0x30($sp)
	.word	0x34A54A00	# ori         $a1, $a1, 0x4A00
	.word	0xAFAA0020	# sw          $t2, 0x20($sp)
	.word	0x00602021	# addu        $a0, $v1, $zero
	jal	util_copy_bytes
	.word	0x24060044	# addiu       $a2, $zero, 0x44
	.word	0x8FB80048	# lw          $t8, 0x48($sp)
	.word	0x8FAA0020	# lw          $t2, 0x20($sp)
	.word	0x8FAB0030	# lw          $t3, 0x30($sp)
	.word	0x3C05801C	# lui         $a1, 0x801C
	.word	0x13000063	# beqz        $t8, . + 4 + (0x63 << 2)
	.word	0x34A54A40	# ori         $a1, $a1, 0x4A40
	.word	0x00004021	# addu        $t0, $zero, $zero
	.word	0x05610002	# bgez        $t3, . + 4 + (0x2 << 2)
	.word	0x01600821	# addu        $at, $t3, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00014843	# sra         $t1, $at, 1
	.word	0x19200085	# blez        $t1, . + 4 + (0x85 << 2)
	.word	0x8FA40040	# lw          $a0, 0x40($sp)
	.word	0x31230003	# andi        $v1, $t1, 0x3
	.word	0x10600018	# beqz        $v1, . + 4 + (0x18 << 2)
	.word	0x00087840	# sll         $t7, $t0, 1
	.word	0x0008C840	# sll         $t9, $t0, 1
	.word	0x00B93021	# addu        $a2, $a1, $t9
	.word	0x01483821	# addu        $a3, $t2, $t0
	.word	0x80E20000	# lb          $v0, 0x0($a3)
	.word	0x25080001	# addiu       $t0, $t0, 0x1
	.word	0x304C00C0	# andi        $t4, $v0, 0xC0
	.word	0x304E0030	# andi        $t6, $v0, 0x30
	.word	0x000E7903	# sra         $t7, $t6, 4
	.word	0x000C6883	# sra         $t5, $t4, 2
	.word	0x01AFC025	# or          $t8, $t5, $t7
	.word	0xA0D80000	# sb          $t8, 0x0($a2)
	.word	0x80E20000	# lb          $v0, 0x0($a3)
	.word	0x24C60002	# addiu       $a2, $a2, 0x2
	.word	0x3059000C	# andi        $t9, $v0, 0xC
	.word	0x00196080	# sll         $t4, $t9, 2
	.word	0x304E0003	# andi        $t6, $v0, 0x3
	.word	0x018E6825	# or          $t5, $t4, $t6
	.word	0xA0CDFFFF	# sb          $t5, -0x1($a2)
	.word	0x1468FFF0	# bne         $v1, $t0, . + 4 + (-0x10 << 2)
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0x1109006C	# beq         $t0, $t1, . + 4 + (0x6C << 2)
	.word	0x8FA40040	# lw          $a0, 0x40($sp)
	.word	0x00087840	# sll         $t7, $t0, 1
	.word	0x00AF3021	# addu        $a2, $a1, $t7
	.word	0x01483821	# addu        $a3, $t2, $t0
	.word	0x80E20000	# lb          $v0, 0x0($a3)
	.word	0x25080004	# addiu       $t0, $t0, 0x4
	.word	0x305800C0	# andi        $t8, $v0, 0xC0
	.word	0x304C0030	# andi        $t4, $v0, 0x30
	.word	0x000C7103	# sra         $t6, $t4, 4
	.word	0x0018C883	# sra         $t9, $t8, 2
	.word	0x032E6825	# or          $t5, $t9, $t6
	.word	0xA0CD0000	# sb          $t5, 0x0($a2)
	.word	0x80E20000	# lb          $v0, 0x0($a3)
	.word	0x24C60008	# addiu       $a2, $a2, 0x8
	.word	0x304F000C	# andi        $t7, $v0, 0xC
	.word	0x000FC080	# sll         $t8, $t7, 2
	.word	0x304C0003	# andi        $t4, $v0, 0x3
	.word	0x030CC825	# or          $t9, $t8, $t4
	.word	0xA0D9FFF9	# sb          $t9, -0x7($a2)
	.word	0x80E30001	# lb          $v1, 0x1($a3)
	.word	0x24E70004	# addiu       $a3, $a3, 0x4
	.word	0x306E00C0	# andi        $t6, $v1, 0xC0
	.word	0x306F0030	# andi        $t7, $v1, 0x30
	.word	0x000FC103	# sra         $t8, $t7, 4
	.word	0x000E6883	# sra         $t5, $t6, 2
	.word	0x01B86025	# or          $t4, $t5, $t8
	.word	0xA0CCFFFA	# sb          $t4, -0x6($a2)
	.word	0x80E3FFFD	# lb          $v1, -0x3($a3)
	.word	0x00000000	# nop
	.word	0x3079000C	# andi        $t9, $v1, 0xC
	.word	0x00197080	# sll         $t6, $t9, 2
	.word	0x306F0003	# andi        $t7, $v1, 0x3
	.word	0x01CF6825	# or          $t5, $t6, $t7
	.word	0xA0CDFFFB	# sb          $t5, -0x5($a2)
	.word	0x80E4FFFE	# lb          $a0, -0x2($a3)
	.word	0x00000000	# nop
	.word	0x309800C0	# andi        $t8, $a0, 0xC0
	.word	0x30990030	# andi        $t9, $a0, 0x30
	.word	0x00197103	# sra         $t6, $t9, 4
	.word	0x00186083	# sra         $t4, $t8, 2
	.word	0x018E7825	# or          $t7, $t4, $t6
	.word	0xA0CFFFFC	# sb          $t7, -0x4($a2)
	.word	0x80E4FFFE	# lb          $a0, -0x2($a3)
	.word	0x00000000	# nop
	.word	0x308D000C	# andi        $t5, $a0, 0xC
	.word	0x000DC080	# sll         $t8, $t5, 2
	.word	0x30990003	# andi        $t9, $a0, 0x3
	.word	0x03196025	# or          $t4, $t8, $t9
	.word	0xA0CCFFFD	# sb          $t4, -0x3($a2)
	.word	0x80E5FFFF	# lb          $a1, -0x1($a3)
	.word	0x00000000	# nop
	.word	0x30AE00C0	# andi        $t6, $a1, 0xC0
	.word	0x30AD0030	# andi        $t5, $a1, 0x30
	.word	0x000DC103	# sra         $t8, $t5, 4
	.word	0x000E7883	# sra         $t7, $t6, 2
	.word	0x01F8C825	# or          $t9, $t7, $t8
	.word	0xA0D9FFFE	# sb          $t9, -0x2($a2)
	.word	0x80E5FFFF	# lb          $a1, -0x1($a3)
	.word	0x00000000	# nop
	.word	0x30AC000C	# andi        $t4, $a1, 0xC
	.word	0x000C7080	# sll         $t6, $t4, 2
	.word	0x30AD0003	# andi        $t5, $a1, 0x3
	.word	0x01CD7825	# or          $t7, $t6, $t5
	.word	0x1509FFC4	# bne         $t0, $t1, . + 4 + (-0x3C << 2)
	.word	0xA0CFFFFF	# sb          $t7, -0x1($a2)
	.word	0x1000002A	# b           . + 4 + (0x2A << 2)
	.word	0x8FA40040	# lw          $a0, 0x40($sp)
	.word	0x81420000	# lb          $v0, 0x0($t2)
	.word	0x00000000	# nop
	.word	0x3042000F	# andi        $v0, $v0, 0xF
	.word	0x14400003	# bnez        $v0, . + 4 + (0x3 << 2)
	.word	0x00004021	# addu        $t0, $zero, $zero
	.word	0x24020010	# addiu       $v0, $zero, 0x10
	.word	0x00004021	# addu        $t0, $zero, $zero
	.word	0x19600020	# blez        $t3, . + 4 + (0x20 << 2)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x01403821	# addu        $a3, $t2, $zero
	.word	0x00A01821	# addu        $v1, $a1, $zero
	.word	0x80F80000	# lb          $t8, 0x0($a3)
	.word	0x2442FFFF	# addiu       $v0, $v0, -0x1
	.word	0x331900F0	# andi        $t9, $t8, 0xF0
	.word	0x1C400007	# bgtz        $v0, . + 4 + (0x7 << 2)
	.word	0xA0790000	# sb          $t9, 0x0($v1)
	.word	0x80E20001	# lb          $v0, 0x1($a3)
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0x3042000F	# andi        $v0, $v0, 0xF
	.word	0x14400002	# bnez        $v0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x24020010	# addiu       $v0, $zero, 0x10
	.word	0x80EE0000	# lb          $t6, 0x0($a3)
	.word	0x806C0000	# lb          $t4, 0x0($v1)
	.word	0x31CD00F0	# andi        $t5, $t6, 0xF0
	.word	0x000D7903	# sra         $t7, $t5, 4
	.word	0x2442FFFF	# addiu       $v0, $v0, -0x1
	.word	0x018FC025	# or          $t8, $t4, $t7
	.word	0xA0780000	# sb          $t8, 0x0($v1)
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x1C400007	# bgtz        $v0, . + 4 + (0x7 << 2)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x80E20001	# lb          $v0, 0x1($a3)
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0x3042000F	# andi        $v0, $v0, 0xF
	.word	0x14400002	# bnez        $v0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x24020010	# addiu       $v0, $zero, 0x10
	.word	0x148BFFE4	# bne         $a0, $t3, . + 4 + (-0x1C << 2)
	.word	0x00000000	# nop
	.word	0x8FA40040	# lw          $a0, 0x40($sp)
	.word	0x3C05801C	# lui         $a1, 0x801C
	.word	0x34A54A00	# ori         $a1, $a1, 0x4A00
	jal	spr_init_from_tim
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0040	# addiu       $sp, $sp, 0x40
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	obj_init_from_packed_image
	.set	reorder
