/*
 * spr_init_from_image: NON_MATCHING in src/shell/sprite.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	spr_init_from_image 2
spr_init_from_image:
	.frame	$sp, 0, $31
	.word	0x27BDFF90	# addiu       $sp, $sp, -0x70
	.word	0xAFB00020	# sw          $s0, 0x20($sp)
	.word	0x00A0C021	# addu        $t8, $a1, $zero
	.word	0x00808021	# addu        $s0, $a0, $zero
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0x270F0018	# addiu       $t7, $t8, 0x18
	.word	0x27AE0044	# addiu       $t6, $sp, 0x44
	.word	0x8F010000	# lw          $at, 0x0($t8)
	.word	0x2718000C	# addiu       $t8, $t8, 0xC
	.word	0xADC10000	# sw          $at, 0x0($t6)
	.word	0x8F01FFF8	# lw          $at, -0x8($t8)
	.word	0x25CE000C	# addiu       $t6, $t6, 0xC
	.word	0xADC1FFF8	# sw          $at, -0x8($t6)
	.word	0x8F01FFFC	# lw          $at, -0x4($t8)
	.word	0x170FFFF8	# bne         $t8, $t7, . + 4 + (-0x8 << 2)
	.word	0xADC1FFFC	# sw          $at, -0x4($t6)
	.word	0x8F010000	# lw          $at, 0x0($t8)
	.word	0x27B90060	# addiu       $t9, $sp, 0x60
	.word	0xADC10000	# sw          $at, 0x0($t6)
	.word	0x88C10003	# lwl         $at, 0x3($a2)
	.word	0x98C10000	# lwr         $at, 0x0($a2)
	.word	0x00000000	# nop
	.word	0xAB210003	# swl         $at, 0x3($t9)
	.word	0xBB210000	# swr         $at, 0x0($t9)
	.word	0x94C10004	# lhu         $at, 0x4($a2)
	.word	0x00000000	# nop
	.word	0xA7210004	# sh          $at, 0x4($t9)
	.word	0x8FA90044	# lw          $t1, 0x44($sp)
	.word	0x00000000	# nop
	.word	0x11200005	# beqz        $t1, . + 4 + (0x5 << 2)
	.word	0x24030004	# addiu       $v1, $zero, 0x4
	.word	0x8FA3006C	# lw          $v1, 0x6C($sp)
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x8FA20044	# lw          $v0, 0x44($sp)
	.word	0x24030004	# addiu       $v1, $zero, 0x4
	.word	0x8FA20044	# lw          $v0, 0x44($sp)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410003	# bne         $v0, $at, . + 4 + (0x3 << 2)
	.word	0x24010002	# addiu       $at, $zero, 0x2
	.word	0x24030002	# addiu       $v1, $zero, 0x2
	.word	0x24010002	# addiu       $at, $zero, 0x2
	.word	0x14410003	# bne         $v0, $at, . + 4 + (0x3 << 2)
	.word	0x97AA004C	# lhu         $t2, 0x4C($sp)
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x97AA004C	# lhu         $t2, 0x4C($sp)
	.word	0x306BFFFF	# andi        $t3, $v1, 0xFFFF
	.word	0x014B0019	# multu       $t2, $t3
	.word	0xAFA7007C	# sw          $a3, 0x7C($sp)
	.word	0x00006012	# mflo        $t4
	.word	0xA7AC004C	# sh          $t4, 0x4C($sp)
	jal	gfx_get_hires_flag
	.word	0x00000000	# nop
	.word	0x8FA7007C	# lw          $a3, 0x7C($sp)
	.word	0x10400004	# beqz        $v0, . + 4 + (0x4 << 2)
	.word	0x24030002	# addiu       $v1, $zero, 0x2
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0x24030002	# addiu       $v1, $zero, 0x2
	.word	0x240D0004	# addiu       $t5, $zero, 0x4
	.word	0xA6070000	# sh          $a3, 0x0($s0)
	.word	0x10E00081	# beqz        $a3, . + 4 + (0x81 << 2)
	.word	0xAE0D006C	# sw          $t5, 0x6C($s0)
	.word	0x26040018	# addiu       $a0, $s0, 0x18
	jal	SetPolyFT4
	.word	0xAFA30068	# sw          $v1, 0x68($sp)
	.word	0x8FA30068	# lw          $v1, 0x68($sp)
	.word	0xA6000042	# sh          $zero, 0x42($s0)
	.word	0xA6000044	# sh          $zero, 0x44($s0)
	.word	0x97AF004C	# lhu         $t7, 0x4C($sp)
	.word	0x00000000	# nop
	.word	0xA60F0046	# sh          $t7, 0x46($s0)
	.word	0x97B8004E	# lhu         $t8, 0x4E($sp)
	.word	0x00000000	# nop
	.word	0x0303001B	# divu        $zero, $t8, $v1
	.word	0x00007012	# mflo        $t6
	.word	0xA60E0048	# sh          $t6, 0x48($s0)
	.word	0x87A80060	# lh          $t0, 0x60($sp)
	.word	0x00000000	# nop
	.word	0xA6080040	# sh          $t0, 0x40($s0)
	.word	0x87B90060	# lh          $t9, 0x60($sp)
	.word	0xA6000022	# sh          $zero, 0x22($s0)
	.word	0xA6000020	# sh          $zero, 0x20($s0)
	.word	0xA619002E	# sh          $t9, 0x2E($s0)
	.word	0x97A9004C	# lhu         $t1, 0x4C($sp)
	.word	0xA6000030	# sh          $zero, 0x30($s0)
	.word	0xA600002A	# sh          $zero, 0x2A($s0)
	.word	0xA6090028	# sh          $t1, 0x28($s0)
	.word	0x97AA004E	# lhu         $t2, 0x4E($sp)
	.word	0x00000000	# nop
	.word	0x0143001B	# divu        $zero, $t2, $v1
	.word	0x00005812	# mflo        $t3
	.word	0xA60B0032	# sh          $t3, 0x32($s0)
	.word	0x97AC004C	# lhu         $t4, 0x4C($sp)
	.word	0x00000000	# nop
	.word	0xA60C0038	# sh          $t4, 0x38($s0)
	.word	0x97AD004E	# lhu         $t5, 0x4E($sp)
	.word	0x00000000	# nop
	.word	0x01A3001B	# divu        $zero, $t5, $v1
	.word	0x00007812	# mflo        $t7
	.word	0xA60F003A	# sh          $t7, 0x3A($s0)
	.word	0x87B80062	# lh          $t8, 0x62($sp)
	.word	0x00000000	# nop
	.word	0xA2180024	# sb          $t8, 0x24($s0)
	.word	0x87AE0064	# lh          $t6, 0x64($sp)
	.word	0x00000000	# nop
	.word	0xA20E0025	# sb          $t6, 0x25($s0)
	.word	0x97B9004C	# lhu         $t9, 0x4C($sp)
	.word	0x87A80062	# lh          $t0, 0x62($sp)
	.word	0x00000000	# nop
	.word	0x01191021	# addu        $v0, $t0, $t9
	.word	0x2442FFFF	# addiu       $v0, $v0, -0x1
	.word	0x304200FF	# andi        $v0, $v0, 0xFF
	.word	0xA202002C	# sb          $v0, 0x2C($s0)
	.word	0x87A90064	# lh          $t1, 0x64($sp)
	.word	0x00000000	# nop
	.word	0xA209002D	# sb          $t1, 0x2D($s0)
	.word	0x87AA0062	# lh          $t2, 0x62($sp)
	.word	0x00000000	# nop
	.word	0xA20A0034	# sb          $t2, 0x34($s0)
	.word	0x97AC004E	# lhu         $t4, 0x4E($sp)
	.word	0x87AB0064	# lh          $t3, 0x64($sp)
	.word	0x00000000	# nop
	.word	0x016C6821	# addu        $t5, $t3, $t4
	.word	0x25AFFFFF	# addiu       $t7, $t5, -0x1
	.word	0xA20F0035	# sb          $t7, 0x35($s0)
	.word	0x97AE004C	# lhu         $t6, 0x4C($sp)
	.word	0x87B80062	# lh          $t8, 0x62($sp)
	.word	0x00000000	# nop
	.word	0x030E4021	# addu        $t0, $t8, $t6
	.word	0x2519FFFF	# addiu       $t9, $t0, -0x1
	.word	0xA219003C	# sb          $t9, 0x3C($s0)
	.word	0x97AA004E	# lhu         $t2, 0x4E($sp)
	.word	0x87A90064	# lh          $t1, 0x64($sp)
	.word	0x00000000	# nop
	.word	0x012A5821	# addu        $t3, $t1, $t2
	.word	0x256CFFFF	# addiu       $t4, $t3, -0x1
	.word	0xA20C003D	# sb          $t4, 0x3D($s0)
	.word	0x87A50056	# lh          $a1, 0x56($sp)
	.word	0x87A40054	# lh          $a0, 0x54($sp)
	.word	0x14600002	# bnez        $v1, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x14600002	# bnez        $v1, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x14600002	# bnez        $v1, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	jal	GetClut
	.word	0x00000000	# nop
	.word	0xA6020026	# sh          $v0, 0x26($s0)
	.word	0x87AD0048	# lh          $t5, 0x48($sp)
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0xA60D0052	# sh          $t5, 0x52($s0)
	.word	0x87AF004A	# lh          $t7, 0x4A($sp)
	.word	0x24050080	# addiu       $a1, $zero, 0x80
	.word	0xA60F0054	# sh          $t7, 0x54($s0)
	.word	0x97B8004C	# lhu         $t8, 0x4C($sp)
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0xA6180056	# sh          $t8, 0x56($s0)
	.word	0x97AE004E	# lhu         $t6, 0x4E($sp)
	.word	0x24070080	# addiu       $a3, $zero, 0x80
	.word	0xA60E0058	# sh          $t6, 0x58($s0)
	.word	0x87A80054	# lh          $t0, 0x54($sp)
	.word	0x00000000	# nop
	.word	0xA608004A	# sh          $t0, 0x4A($s0)
	.word	0x87B90056	# lh          $t9, 0x56($sp)
	.word	0x00000000	# nop
	.word	0xA619004C	# sh          $t9, 0x4C($s0)
	.word	0x97A90058	# lhu         $t1, 0x58($sp)
	.word	0x00000000	# nop
	.word	0xA609004E	# sh          $t1, 0x4E($s0)
	.word	0x97AA005A	# lhu         $t2, 0x5A($sp)
	jal	spr_set_color
	.word	0xA60A0050	# sh          $t2, 0x50($s0)
	.word	0x860B0046	# lh          $t3, 0x46($s0)
	.word	0x860D0048	# lh          $t5, 0x48($s0)
	.word	0x00000000	# nop
	.word	0x05610002	# bgez        $t3, . + 4 + (0x2 << 2)
	.word	0x01600821	# addu        $at, $t3, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00016043	# sra         $t4, $at, 1
	.word	0xA60C005A	# sh          $t4, 0x5A($s0)
	.word	0x00000000	# nop
	.word	0x05A10002	# bgez        $t5, . + 4 + (0x2 << 2)
	.word	0x01A00821	# addu        $at, $t5, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00017843	# sra         $t7, $at, 1
	.word	0x10000044	# b           . + 4 + (0x44 << 2)
	.word	0xA60F005C	# sh          $t7, 0x5C($s0)
	.word	0x26040004	# addiu       $a0, $s0, 0x4
	jal	SetSprt
	.word	0xAFA30068	# sw          $v1, 0x68($sp)
	.word	0x8FA30068	# lw          $v1, 0x68($sp)
	.word	0xA600000E	# sh          $zero, 0xE($s0)
	.word	0xA600000C	# sh          $zero, 0xC($s0)
	.word	0x97B8004C	# lhu         $t8, 0x4C($sp)
	.word	0x00000000	# nop
	.word	0xA6180014	# sh          $t8, 0x14($s0)
	.word	0x97AE004E	# lhu         $t6, 0x4E($sp)
	.word	0xA6000042	# sh          $zero, 0x42($s0)
	.word	0xA6000044	# sh          $zero, 0x44($s0)
	.word	0xA60E0016	# sh          $t6, 0x16($s0)
	.word	0x97A8004C	# lhu         $t0, 0x4C($sp)
	.word	0x00000000	# nop
	.word	0xA6080046	# sh          $t0, 0x46($s0)
	.word	0x97B9004E	# lhu         $t9, 0x4E($sp)
	.word	0x00000000	# nop
	.word	0x0323001B	# divu        $zero, $t9, $v1
	.word	0x00004812	# mflo        $t1
	.word	0xA6090048	# sh          $t1, 0x48($s0)
	.word	0x87AA0060	# lh          $t2, 0x60($sp)
	.word	0x00000000	# nop
	.word	0xA60A0040	# sh          $t2, 0x40($s0)
	.word	0x87AB0062	# lh          $t3, 0x62($sp)
	.word	0x00000000	# nop
	.word	0xA20B0010	# sb          $t3, 0x10($s0)
	.word	0x87AC0064	# lh          $t4, 0x64($sp)
	.word	0x00000000	# nop
	.word	0xA20C0011	# sb          $t4, 0x11($s0)
	.word	0x87A50056	# lh          $a1, 0x56($sp)
	.word	0x87A40054	# lh          $a0, 0x54($sp)
	.word	0x14600002	# bnez        $v1, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	jal	GetClut
	.word	0x00000000	# nop
	.word	0xA6020012	# sh          $v0, 0x12($s0)
	.word	0x87AD0054	# lh          $t5, 0x54($sp)
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0xA60D004A	# sh          $t5, 0x4A($s0)
	.word	0x87AF0056	# lh          $t7, 0x56($sp)
	.word	0x24050080	# addiu       $a1, $zero, 0x80
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x24070080	# addiu       $a3, $zero, 0x80
	jal	spr_set_color
	.word	0xA60F004C	# sh          $t7, 0x4C($s0)
	.word	0x86180046	# lh          $t8, 0x46($s0)
	.word	0x86080048	# lh          $t0, 0x48($s0)
	.word	0x00000000	# nop
	.word	0x07010002	# bgez        $t8, . + 4 + (0x2 << 2)
	.word	0x03000821	# addu        $at, $t8, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00017043	# sra         $t6, $at, 1
	.word	0xA60E005A	# sh          $t6, 0x5A($s0)
	.word	0x00000000	# nop
	.word	0x05010002	# bgez        $t0, . + 4 + (0x2 << 2)
	.word	0x01000821	# addu        $at, $t0, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x0001C843	# sra         $t9, $at, 1
	.word	0xA619005C	# sh          $t9, 0x5C($s0)
	.word	0x86070040	# lh          $a3, 0x40($s0)
	.word	0xAFA00010	# sw          $zero, 0x10($sp)
	.word	0x26040060	# addiu       $a0, $s0, 0x60
	.word	0x00002821	# addu        $a1, $zero, $zero
	jal	SetDrawMode
	.word	0x00003021	# addu        $a2, $zero, $zero
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB00020	# lw          $s0, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0070	# addiu       $sp, $sp, 0x70
	.end	spr_init_from_image
	.set	reorder
