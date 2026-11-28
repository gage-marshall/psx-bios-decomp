/*
 * bg_draw_random_gradient_quads: NON_MATCHING in src/shell/bgfx.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	bg_draw_random_gradient_quads 2
bg_draw_random_gradient_quads:
	.frame	$sp, 0, $31
	.word	0x27BDFE98	# addiu       $sp, $sp, -0x168
	.word	0xAFB50044	# sw          $s5, 0x44($sp)
	.word	0xAFBE0050	# sw          $fp, 0x50($sp)
	.word	0xAFBF0054	# sw          $ra, 0x54($sp)
	.word	0xAFB60048	# sw          $s6, 0x48($sp)
	.word	0xAFB7004C	# sw          $s7, 0x4C($sp)
	.word	0xAFB40040	# sw          $s4, 0x40($sp)
	.word	0x0080A821	# addu        $s5, $a0, $zero
	.word	0xAFB20038	# sw          $s2, 0x38($sp)
	.word	0xAFB3003C	# sw          $s3, 0x3C($sp)
	.word	0xAFB00030	# sw          $s0, 0x30($sp)
	.word	0xAFB10034	# sw          $s1, 0x34($sp)
	.word	0x86AE0004	# lh          $t6, 0x4($s5)
	.word	0x24110003	# addiu       $s1, $zero, 0x3
	.word	0xAFAE00B0	# sw          $t6, 0xB0($sp)
	.word	0x86AF0006	# lh          $t7, 0x6($s5)
	.word	0x27B300B4	# addiu       $s3, $sp, 0xB4
	.word	0x27B400D8	# addiu       $s4, $sp, 0xD8
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0xAFAF00AC	# sw          $t7, 0xAC($sp)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x02608021	# addu        $s0, $s3, $zero
	jal	bg_random_color
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x1651FFFC	# bne         $s2, $s1, . + 4 + (-0x4 << 2)
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x2673000C	# addiu       $s3, $s3, 0xC
	.word	0x0274082B	# sltu        $at, $s3, $s4
	.word	0x1420FFF7	# bnez        $at, . + 4 + (-0x9 << 2)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x8FA400B0	# lw          $a0, 0xB0($sp)
	.word	0x8FBE00AC	# lw          $fp, 0xAC($sp)
	.word	0x27B80168	# addiu       $t8, $sp, 0x168
	.word	0x03002821	# addu        $a1, $t8, $zero
	.word	0xAFA5007C	# sw          $a1, 0x7C($sp)
	.word	0x03001021	# addu        $v0, $t8, $zero
	.word	0xAFA2005C	# sw          $v0, 0x5C($sp)
	.word	0x27A300D8	# addiu       $v1, $sp, 0xD8
	.word	0x00003021	# addu        $a2, $zero, $zero
	.word	0xAFA6006C	# sw          $a2, 0x6C($sp)
	.word	0xAFA30084	# sw          $v1, 0x84($sp)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x04810002	# bgez        $a0, . + 4 + (0x2 << 2)
	.word	0x00800821	# addu        $at, $a0, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x0001B843	# sra         $s7, $at, 1
	.word	0x00000000	# nop
	.word	0x07C10002	# bgez        $fp, . + 4 + (0x2 << 2)
	.word	0x03C00821	# addu        $at, $fp, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x0001F043	# sra         $fp, $at, 1
	.word	0x8FA6006C	# lw          $a2, 0x6C($sp)
	.word	0x8FA2005C	# lw          $v0, 0x5C($sp)
	.word	0x8FA30084	# lw          $v1, 0x84($sp)
	.word	0x8FA5007C	# lw          $a1, 0x7C($sp)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x0000B021	# addu        $s6, $zero, $zero
	.word	0x00408821	# addu        $s1, $v0, $zero
	.word	0x00609821	# addu        $s3, $v1, $zero
	.word	0x00A08021	# addu        $s0, $a1, $zero
	.word	0x04C10002	# bgez        $a2, . + 4 + (0x2 << 2)
	.word	0x00C00821	# addu        $at, $a2, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x0001A043	# sra         $s4, $at, 1
	.word	0x8FA2005C	# lw          $v0, 0x5C($sp)
	.word	0x8FA30084	# lw          $v1, 0x84($sp)
	.word	0x8FA5007C	# lw          $a1, 0x7C($sp)
	.word	0x8FA6006C	# lw          $a2, 0x6C($sp)
	jal	SetPolyG4
	.word	0x02602021	# addu        $a0, $s3, $zero
	.word	0x86B90000	# lh          $t9, 0x0($s5)
	.word	0x06C10002	# bgez        $s6, . + 4 + (0x2 << 2)
	.word	0x02C00821	# addu        $at, $s6, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00011843	# sra         $v1, $at, 1
	.word	0x00794021	# addu        $t0, $v1, $t9
	.word	0xA608FF78	# sh          $t0, -0x88($s0)
	.word	0x86A90002	# lh          $t1, 0x2($s5)
	.word	0x00000000	# nop
	.word	0x02892821	# addu        $a1, $s4, $t1
	.word	0x00052C00	# sll         $a1, $a1, 16
	.word	0x00052C03	# sra         $a1, $a1, 16
	.word	0xA605FF7A	# sh          $a1, -0x86($s0)
	.word	0x86AA0000	# lh          $t2, 0x0($s5)
	.word	0x9225FF4D	# lbu         $a1, -0xB3($s1)
	.word	0x006A5821	# addu        $t3, $v1, $t2
	.word	0x01771021	# addu        $v0, $t3, $s7
	.word	0x00021400	# sll         $v0, $v0, 16
	.word	0x00021403	# sra         $v0, $v0, 16
	.word	0xA602FF80	# sh          $v0, -0x80($s0)
	.word	0x86AC0002	# lh          $t4, 0x2($s5)
	.word	0x922AFF4C	# lbu         $t2, -0xB4($s1)
	.word	0x028C2021	# addu        $a0, $s4, $t4
	.word	0x00042400	# sll         $a0, $a0, 16
	.word	0x00042403	# sra         $a0, $a0, 16
	.word	0xA604FF82	# sh          $a0, -0x7E($s0)
	.word	0x86AD0000	# lh          $t5, 0x0($s5)
	.word	0x922BFF50	# lbu         $t3, -0xB0($s1)
	.word	0x006D3021	# addu        $a2, $v1, $t5
	.word	0x00063400	# sll         $a2, $a2, 16
	.word	0x00063403	# sra         $a2, $a2, 16
	.word	0xA606FF88	# sh          $a2, -0x78($s0)
	.word	0x86AE0002	# lh          $t6, 0x2($s5)
	.word	0x922CFF58	# lbu         $t4, -0xA8($s1)
	.word	0x028E7821	# addu        $t7, $s4, $t6
	.word	0x01FE1021	# addu        $v0, $t7, $fp
	.word	0x00021400	# sll         $v0, $v0, 16
	.word	0x00021403	# sra         $v0, $v0, 16
	.word	0xA602FF8A	# sh          $v0, -0x76($s0)
	.word	0x86B80000	# lh          $t8, 0x0($s5)
	.word	0x9222FF4E	# lbu         $v0, -0xB2($s1)
	.word	0x0078C821	# addu        $t9, $v1, $t8
	.word	0x03372021	# addu        $a0, $t9, $s7
	.word	0x00042400	# sll         $a0, $a0, 16
	.word	0x00042403	# sra         $a0, $a0, 16
	.word	0xA604FF90	# sh          $a0, -0x70($s0)
	.word	0x86A80002	# lh          $t0, 0x2($s5)
	.word	0xA205FF75	# sb          $a1, -0x8B($s0)
	.word	0xA202FF76	# sb          $v0, -0x8A($s0)
	.word	0xA20AFF74	# sb          $t2, -0x8C($s0)
	.word	0xA20BFF7C	# sb          $t3, -0x84($s0)
	.word	0xA20CFF84	# sb          $t4, -0x7C($s0)
	.word	0x9222FF52	# lbu         $v0, -0xAE($s1)
	.word	0x9225FF51	# lbu         $a1, -0xAF($s1)
	.word	0xA202FF7E	# sb          $v0, -0x82($s0)
	.word	0xA205FF7D	# sb          $a1, -0x83($s0)
	.word	0x9225FF59	# lbu         $a1, -0xA7($s1)
	.word	0x9222FF5A	# lbu         $v0, -0xA6($s1)
	.word	0xA205FF85	# sb          $a1, -0x7B($s0)
	.word	0x02884821	# addu        $t1, $s4, $t0
	.word	0x013E3021	# addu        $a2, $t1, $fp
	.word	0xA202FF86	# sb          $v0, -0x7A($s0)
	.word	0x9222FF5E	# lbu         $v0, -0xA2($s1)
	.word	0x9225FF5D	# lbu         $a1, -0xA3($s1)
	.word	0x922DFF5C	# lbu         $t5, -0xA4($s1)
	.word	0x00063400	# sll         $a2, $a2, 16
	.word	0xA202FF8E	# sb          $v0, -0x72($s0)
	.word	0x00063403	# sra         $a2, $a2, 16
	.word	0xA606FF92	# sh          $a2, -0x6E($s0)
	.word	0xA205FF8D	# sb          $a1, -0x73($s0)
	.word	0x02602021	# addu        $a0, $s3, $zero
	jal	DrawPrim
	.word	0xA20DFF8C	# sb          $t5, -0x74($s0)
	.word	0x8FAE00B0	# lw          $t6, 0xB0($sp)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x24010002	# addiu       $at, $zero, 0x2
	.word	0x26730024	# addiu       $s3, $s3, 0x24
	.word	0x26100024	# addiu       $s0, $s0, 0x24
	.word	0x26310004	# addiu       $s1, $s1, 0x4
	.word	0x1641FFAA	# bne         $s2, $at, . + 4 + (-0x56 << 2)
	.word	0x02CEB021	# addu        $s6, $s6, $t6
	.word	0x8FAC005C	# lw          $t4, 0x5C($sp)
	.word	0x8FAF0084	# lw          $t7, 0x84($sp)
	.word	0x8FB9007C	# lw          $t9, 0x7C($sp)
	.word	0x8FA9006C	# lw          $t1, 0x6C($sp)
	.word	0x8FAA00AC	# lw          $t2, 0xAC($sp)
	.word	0x27AE0180	# addiu       $t6, $sp, 0x180
	.word	0x258D000C	# addiu       $t5, $t4, 0xC
	.word	0xAFAD005C	# sw          $t5, 0x5C($sp)
	.word	0x01AE082B	# sltu        $at, $t5, $t6
	.word	0x25F80048	# addiu       $t8, $t7, 0x48
	.word	0x27280048	# addiu       $t0, $t9, 0x48
	.word	0x012A5821	# addu        $t3, $t1, $t2
	.word	0xAFAB006C	# sw          $t3, 0x6C($sp)
	.word	0xAFA8007C	# sw          $t0, 0x7C($sp)
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0xAFB80084	# sw          $t8, 0x84($sp)
	.word	0x8FA400B0	# lw          $a0, 0xB0($sp)
	.word	0x1000FF8B	# b           . + 4 + (-0x75 << 2)
	.word	0x8FA6006C	# lw          $a2, 0x6C($sp)
	.word	0x8FBF0054	# lw          $ra, 0x54($sp)
	.word	0x8FB00030	# lw          $s0, 0x30($sp)
	.word	0x8FB10034	# lw          $s1, 0x34($sp)
	.word	0x8FB20038	# lw          $s2, 0x38($sp)
	.word	0x8FB3003C	# lw          $s3, 0x3C($sp)
	.word	0x8FB40040	# lw          $s4, 0x40($sp)
	.word	0x8FB50044	# lw          $s5, 0x44($sp)
	.word	0x8FB60048	# lw          $s6, 0x48($sp)
	.word	0x8FB7004C	# lw          $s7, 0x4C($sp)
	.word	0x8FBE0050	# lw          $fp, 0x50($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0168	# addiu       $sp, $sp, 0x168
	.end	bg_draw_random_gradient_quads
	.set	reorder
