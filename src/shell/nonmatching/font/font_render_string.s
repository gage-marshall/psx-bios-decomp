/*
 * font_render_string: NON_MATCHING in src/shell/font.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	font_render_string 2
font_render_string:
	.frame	$sp, 0, $31
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342120B8	# ori         $at, $at, 0x20B8
	.word	0x03A1E823	# subu        $sp, $sp, $at
	.word	0xAFBE0050	# sw          $fp, 0x50($sp)
	.word	0xAFBF0054	# sw          $ra, 0x54($sp)
	.word	0xAFB60048	# sw          $s6, 0x48($sp)
	.word	0xAFB7004C	# sw          $s7, 0x4C($sp)
	.word	0xAFB40040	# sw          $s4, 0x40($sp)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x003D0821	# addu        $at, $at, $sp
	.word	0xAFB50044	# sw          $s5, 0x44($sp)
	.word	0xAFB20038	# sw          $s2, 0x38($sp)
	.word	0xAFB3003C	# sw          $s3, 0x3C($sp)
	.word	0xAFB00030	# sw          $s0, 0x30($sp)
	.word	0xAFB10034	# sw          $s1, 0x34($sp)
	.word	0xAC2620C0	# sw          $a2, 0x20C0($at)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x003D0821	# addu        $at, $at, $sp
	.word	0xAC2720C4	# sw          $a3, 0x20C4($at)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x00809821	# addu        $s3, $a0, $zero
	.word	0x00A0F021	# addu        $fp, $a1, $zero
	.word	0x342100AC	# ori         $at, $at, 0xAC
	.word	0x0000B021	# addu        $s6, $zero, $zero
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x03A12021	# addu        $a0, $sp, $at
	jal	util_clear_bytes
	.word	0x24052000	# addiu       $a1, $zero, 0x2000
	.word	0x27A400AC	# addiu       $a0, $sp, 0xAC
	jal	util_clear_bytes
	.word	0x3C050001	# lui         $a1, 0x1
	.word	0x92640000	# lbu         $a0, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x10800051	# beqz        $a0, . + 4 + (0x51 << 2)
	.word	0x3C140001	# lui         $s4, 0x1
	.word	0x2414000A	# addiu       $s4, $zero, 0xA
	.word	0x34158140	# ori         $s5, $zero, 0x8140
	.word	0x341784BF	# ori         $s7, $zero, 0x84BF
	.word	0x1684000A	# bne         $s4, $a0, . + 4 + (0xA << 2)
	.word	0x2C810081	# sltiu       $at, $a0, 0x81
	.word	0x06C10002	# bgez        $s6, . + 4 + (0x2 << 2)
	.word	0x02C00821	# addu        $at, $s6, $zero
	.word	0x2421000F	# addiu       $at, $at, 0xF
	.word	0x0001B103	# sra         $s6, $at, 4
	.word	0x0016B100	# sll         $s6, $s6, 4
	.word	0x26D60010	# addiu       $s6, $s6, 0x10
	.word	0x1000003D	# b           . + 4 + (0x3D << 2)
	.word	0x26730001	# addiu       $s3, $s3, 0x1
	.word	0x2C810081	# sltiu       $at, $a0, 0x81
	.word	0x14200009	# bnez        $at, . + 4 + (0x9 << 2)
	.word	0x2C810099	# sltiu       $at, $a0, 0x99
	.word	0x10200007	# beqz        $at, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x926F0001	# lbu         $t7, 0x1($s3)
	.word	0x00047200	# sll         $t6, $a0, 8
	.word	0x01CF2825	# or          $a1, $t6, $t7
	.word	0x30A5FFFF	# andi        $a1, $a1, 0xFFFF
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0x26730002	# addiu       $s3, $s3, 0x2
	jal	font_ascii_to_sjis
	.word	0x00000000	# nop
	.word	0x3058FFFF	# andi        $t8, $v0, 0xFFFF
	.word	0x17000003	# bnez        $t8, . + 4 + (0x3 << 2)
	.word	0x3045FFFF	# andi        $a1, $v0, 0xFFFF
	.word	0x10000185	# b           . + 4 + (0x185 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x26730001	# addiu       $s3, $s3, 0x1
	.word	0x00B5082B	# sltu        $at, $a1, $s5
	.word	0x1420000A	# bnez        $at, . + 4 + (0xA << 2)
	.word	0x00B7082B	# sltu        $at, $a1, $s7
	.word	0x10200008	# beqz        $at, . + 4 + (0x8 << 2)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342100AC	# ori         $at, $at, 0xAC
	.word	0x03A17021	# addu        $t6, $sp, $at
	.word	0x3C10BFC6	# lui         $s0, 0xBFC6
	.word	0x0016C940	# sll         $t9, $s6, 5
	.word	0x032E8821	# addu        $s1, $t9, $t6
	.word	0x10000014	# b           . + 4 + (0x14 << 2)
	.word	0x36106000	# ori         $s0, $s0, 0x6000
	.word	0x3401889F	# ori         $at, $zero, 0x889F
	.word	0x00A1082B	# sltu        $at, $a1, $at
	.word	0x1420000B	# bnez        $at, . + 4 + (0xB << 2)
	.word	0x34019873	# ori         $at, $zero, 0x9873
	.word	0x00A1082B	# sltu        $at, $a1, $at
	.word	0x10200008	# beqz        $at, . + 4 + (0x8 << 2)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342100AC	# ori         $at, $at, 0xAC
	.word	0x03A1C021	# addu        $t8, $sp, $at
	.word	0x3C10BFC6	# lui         $s0, 0xBFC6
	.word	0x00167940	# sll         $t7, $s6, 5
	.word	0x01F88821	# addu        $s1, $t7, $t8
	.word	0x10000006	# b           . + 4 + (0x6 << 2)
	.word	0x36109D68	# ori         $s0, $s0, 0x9D68
	.word	0x3C048008	# lui         $a0, 0x8008
	jal	func_8005A950
	.word	0x248480E0	# addiu       $a0, $a0, -0x7F20
	.word	0x10000165	# b           . + 4 + (0x165 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	jal	font_sjis_to_glyph_index
	.word	0x00A02021	# addu        $a0, $a1, $zero
	.word	0x0002C900	# sll         $t9, $v0, 4
	.word	0x0322C823	# subu        $t9, $t9, $v0
	.word	0x0019C840	# sll         $t9, $t9, 1
	.word	0x02192021	# addu        $a0, $s0, $t9
	.word	0x02202821	# addu        $a1, $s1, $zero
	jal	util_copy_bytes
	.word	0x2406001E	# addiu       $a2, $zero, 0x1E
	.word	0x26D60001	# addiu       $s6, $s6, 0x1
	.word	0x92640000	# lbu         $a0, 0x0($s3)
	.word	0x00000000	# nop
	.word	0x10800003	# beqz        $a0, . + 4 + (0x3 << 2)
	.word	0x2AC10100	# slti        $at, $s6, 0x100
	.word	0x1420FFB5	# bnez        $at, . + 4 + (-0x4B << 2)
	.word	0x00000000	# nop
	.word	0x3C140001	# lui         $s4, 0x1
	.word	0x029DA021	# addu        $s4, $s4, $sp
	.word	0x8E9420D8	# lw          $s4, 0x20D8($s4)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x0000B821	# addu        $s7, $zero, $zero
	.word	0x24150010	# addiu       $s5, $zero, 0x10
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x02E0F821	# addu        $ra, $s7, $zero
	.word	0x03F6082A	# slt         $at, $ra, $s6
	.word	0x102000B0	# beqz        $at, . + 4 + (0xB0 << 2)
	.word	0x03E09821	# addu        $s3, $ra, $zero
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342120B8	# ori         $at, $at, 0x20B8
	.word	0x03A17821	# addu        $t7, $sp, $at
	.word	0x00127040	# sll         $t6, $s2, 1
	.word	0x01CF5021	# addu        $t2, $t6, $t7
	.word	0x001FC140	# sll         $t8, $ra, 5
	.word	0x0011C840	# sll         $t9, $s1, 1
	.word	0x03197021	# addu        $t6, $t8, $t9
	.word	0x12800062	# beqz        $s4, . + 4 + (0x62 << 2)
	.word	0x01CF6821	# addu        $t5, $t6, $t7
	.word	0x95A2DFF4	# lhu         $v0, -0x200C($t5)
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x000219C2	# srl         $v1, $v0, 7
	.word	0x00025A02	# srl         $t3, $v0, 8
	.word	0x00022182	# srl         $a0, $v0, 6
	.word	0x30840001	# andi        $a0, $a0, 0x1
	.word	0x316B0001	# andi        $t3, $t3, 0x1
	.word	0x30630001	# andi        $v1, $v1, 0x1
	.word	0x006BC025	# or          $t8, $v1, $t3
	.word	0x0004C900	# sll         $t9, $a0, 4
	.word	0x03197025	# or          $t6, $t8, $t9
	.word	0x00037900	# sll         $t7, $v1, 4
	.word	0x00022942	# srl         $a1, $v0, 5
	.word	0x30A50001	# andi        $a1, $a1, 0x1
	.word	0x01CFC025	# or          $t8, $t6, $t7
	.word	0x0005CA00	# sll         $t9, $a1, 8
	.word	0x03197025	# or          $t6, $t8, $t9
	.word	0x00047A00	# sll         $t7, $a0, 8
	.word	0x00023102	# srl         $a2, $v0, 4
	.word	0x30C60001	# andi        $a2, $a2, 0x1
	.word	0x01CFC025	# or          $t8, $t6, $t7
	.word	0x0006CB00	# sll         $t9, $a2, 12
	.word	0x03197025	# or          $t6, $t8, $t9
	.word	0x00057B00	# sll         $t7, $a1, 12
	.word	0x01CFC025	# or          $t8, $t6, $t7
	.word	0x000238C2	# srl         $a3, $v0, 3
	.word	0x00024082	# srl         $t0, $v0, 2
	.word	0x002A0821	# addu        $at, $at, $t2
	.word	0x31080001	# andi        $t0, $t0, 0x1
	.word	0x30E70001	# andi        $a3, $a3, 0x1
	.word	0xA438DFF4	# sh          $t8, -0x200C($at)
	.word	0x00E6C825	# or          $t9, $a3, $a2
	.word	0x00087100	# sll         $t6, $t0, 4
	.word	0x032E7825	# or          $t7, $t9, $t6
	.word	0x0007C100	# sll         $t8, $a3, 4
	.word	0x00024842	# srl         $t1, $v0, 1
	.word	0x31290001	# andi        $t1, $t1, 0x1
	.word	0x01F8C825	# or          $t9, $t7, $t8
	.word	0x00097200	# sll         $t6, $t1, 8
	.word	0x032E7825	# or          $t7, $t9, $t6
	.word	0x0008C200	# sll         $t8, $t0, 8
	.word	0x01F8C825	# or          $t9, $t7, $t8
	.word	0x304C0001	# andi        $t4, $v0, 0x1
	.word	0x000C7300	# sll         $t6, $t4, 12
	.word	0x032E7825	# or          $t7, $t9, $t6
	.word	0x0009C300	# sll         $t8, $t1, 12
	.word	0x01F8C825	# or          $t9, $t7, $t8
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x00022382	# srl         $a0, $v0, 14
	.word	0x00021BC2	# srl         $v1, $v0, 15
	.word	0x002A0821	# addu        $at, $at, $t2
	.word	0x30630001	# andi        $v1, $v1, 0x1
	.word	0x30840001	# andi        $a0, $a0, 0x1
	.word	0xA439DFF6	# sh          $t9, -0x200A($at)
	.word	0x00047900	# sll         $t7, $a0, 4
	.word	0x006C7025	# or          $t6, $v1, $t4
	.word	0x01CFC025	# or          $t8, $t6, $t7
	.word	0x0003C900	# sll         $t9, $v1, 4
	.word	0x00022B42	# srl         $a1, $v0, 13
	.word	0x30A50001	# andi        $a1, $a1, 0x1
	.word	0x03197025	# or          $t6, $t8, $t9
	.word	0x00057A00	# sll         $t7, $a1, 8
	.word	0x01CFC025	# or          $t8, $t6, $t7
	.word	0x0004CA00	# sll         $t9, $a0, 8
	.word	0x00023302	# srl         $a2, $v0, 12
	.word	0x30C60001	# andi        $a2, $a2, 0x1
	.word	0x03197025	# or          $t6, $t8, $t9
	.word	0x00067B00	# sll         $t7, $a2, 12
	.word	0x01CFC025	# or          $t8, $t6, $t7
	.word	0x0005CB00	# sll         $t9, $a1, 12
	.word	0x03197025	# or          $t6, $t8, $t9
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x00024282	# srl         $t0, $v0, 10
	.word	0x00023AC2	# srl         $a3, $v0, 11
	.word	0x002A0821	# addu        $at, $at, $t2
	.word	0x30E70001	# andi        $a3, $a3, 0x1
	.word	0x31080001	# andi        $t0, $t0, 0x1
	.word	0xA42EDFF8	# sh          $t6, -0x2008($at)
	.word	0x0008C100	# sll         $t8, $t0, 4
	.word	0x00E67825	# or          $t7, $a3, $a2
	.word	0x01F8C825	# or          $t9, $t7, $t8
	.word	0x00077100	# sll         $t6, $a3, 4
	.word	0x00024A42	# srl         $t1, $v0, 9
	.word	0x31290001	# andi        $t1, $t1, 0x1
	.word	0x032E7825	# or          $t7, $t9, $t6
	.word	0x0009C200	# sll         $t8, $t1, 8
	.word	0x01F8C825	# or          $t9, $t7, $t8
	.word	0x00087200	# sll         $t6, $t0, 8
	.word	0x032E7825	# or          $t7, $t9, $t6
	.word	0x000BC300	# sll         $t8, $t3, 12
	.word	0x01F8C825	# or          $t9, $t7, $t8
	.word	0x00097300	# sll         $t6, $t1, 12
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x002A0821	# addu        $at, $at, $t2
	.word	0x032E7825	# or          $t7, $t9, $t6
	.word	0x10000045	# b           . + 4 + (0x45 << 2)
	.word	0xA42FDFFA	# sh          $t7, -0x2006($at)
	.word	0x95A2DFF4	# lhu         $v0, -0x200C($t5)
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x0002C1C2	# srl         $t8, $v0, 7
	.word	0x00027182	# srl         $t6, $v0, 6
	.word	0x31CF0001	# andi        $t7, $t6, 0x1
	.word	0x33190001	# andi        $t9, $t8, 0x1
	.word	0x000FC100	# sll         $t8, $t7, 4
	.word	0x03387025	# or          $t6, $t9, $t8
	.word	0x00027942	# srl         $t7, $v0, 5
	.word	0x31F90001	# andi        $t9, $t7, 0x1
	.word	0x0019C200	# sll         $t8, $t9, 8
	.word	0x01D87825	# or          $t7, $t6, $t8
	.word	0x0002C902	# srl         $t9, $v0, 4
	.word	0x332E0001	# andi        $t6, $t9, 0x1
	.word	0x000EC300	# sll         $t8, $t6, 12
	.word	0x01F8C825	# or          $t9, $t7, $t8
	.word	0x002A0821	# addu        $at, $at, $t2
	.word	0xA439DFF4	# sh          $t9, -0x200C($at)
	.word	0x0002C082	# srl         $t8, $v0, 2
	.word	0x000270C2	# srl         $t6, $v0, 3
	.word	0x31CF0001	# andi        $t7, $t6, 0x1
	.word	0x33190001	# andi        $t9, $t8, 0x1
	.word	0x00197100	# sll         $t6, $t9, 4
	.word	0x01EEC025	# or          $t8, $t7, $t6
	.word	0x0002C842	# srl         $t9, $v0, 1
	.word	0x332F0001	# andi        $t7, $t9, 0x1
	.word	0x000F7200	# sll         $t6, $t7, 8
	.word	0x030EC825	# or          $t9, $t8, $t6
	.word	0x304F0001	# andi        $t7, $v0, 0x1
	.word	0x000FC300	# sll         $t8, $t7, 12
	.word	0x03387025	# or          $t6, $t9, $t8
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x002A0821	# addu        $at, $at, $t2
	.word	0xA42EDFF6	# sh          $t6, -0x200A($at)
	.word	0x0002C382	# srl         $t8, $v0, 14
	.word	0x00027BC2	# srl         $t7, $v0, 15
	.word	0x31F90001	# andi        $t9, $t7, 0x1
	.word	0x330E0001	# andi        $t6, $t8, 0x1
	.word	0x000E7900	# sll         $t7, $t6, 4
	.word	0x032FC025	# or          $t8, $t9, $t7
	.word	0x00027342	# srl         $t6, $v0, 13
	.word	0x31D90001	# andi        $t9, $t6, 0x1
	.word	0x00197A00	# sll         $t7, $t9, 8
	.word	0x030F7025	# or          $t6, $t8, $t7
	.word	0x0002CB02	# srl         $t9, $v0, 12
	.word	0x33380001	# andi        $t8, $t9, 0x1
	.word	0x00187B00	# sll         $t7, $t8, 12
	.word	0x01CFC825	# or          $t9, $t6, $t7
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x002A0821	# addu        $at, $at, $t2
	.word	0xA439DFF8	# sh          $t9, -0x2008($at)
	.word	0x00027A82	# srl         $t7, $v0, 10
	.word	0x0002C2C2	# srl         $t8, $v0, 11
	.word	0x330E0001	# andi        $t6, $t8, 0x1
	.word	0x31F90001	# andi        $t9, $t7, 0x1
	.word	0x0019C100	# sll         $t8, $t9, 4
	.word	0x01D87825	# or          $t7, $t6, $t8
	.word	0x0002CA42	# srl         $t9, $v0, 9
	.word	0x332E0001	# andi        $t6, $t9, 0x1
	.word	0x000EC200	# sll         $t8, $t6, 8
	.word	0x01F8C825	# or          $t9, $t7, $t8
	.word	0x00027202	# srl         $t6, $v0, 8
	.word	0x31CF0001	# andi        $t7, $t6, 0x1
	.word	0x000FC300	# sll         $t8, $t7, 12
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x002A0821	# addu        $at, $at, $t2
	.word	0x03387025	# or          $t6, $t9, $t8
	.word	0xA42EDFFA	# sh          $t6, -0x2006($at)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x27FF0001	# addiu       $ra, $ra, 0x1
	.word	0x1615FF4B	# bne         $s0, $s5, . + 4 + (-0xB5 << 2)
	.word	0x26520004	# addiu       $s2, $s2, 0x4
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x2A210010	# slti        $at, $s1, 0x10
	.word	0x1420FF45	# bnez        $at, . + 4 + (-0xBB << 2)
	.word	0x0276082A	# slt         $at, $s3, $s6
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x2AC10010	# slti        $at, $s6, 0x10
	.word	0x26F70010	# addiu       $s7, $s7, 0x10
	.word	0x2AE10100	# slti        $at, $s7, 0x100
	.word	0x1420FF3E	# bnez        $at, . + 4 + (-0xC2 << 2)
	.word	0x2AC10010	# slti        $at, $s6, 0x10
	.word	0x1020000A	# beqz        $at, . + 4 + (0xA << 2)
	.word	0x26D1FFFF	# addiu       $s1, $s6, -0x1
	.word	0x26D1FFFF	# addiu       $s1, $s6, -0x1
	.word	0x0016A140	# sll         $s4, $s6, 5
	.word	0x06210002	# bgez        $s1, . + 4 + (0x2 << 2)
	.word	0x02200821	# addu        $at, $s1, $zero
	.word	0x2421000F	# addiu       $at, $at, 0xF
	.word	0x00019103	# sra         $s2, $at, 4
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0x00148080	# sll         $s0, $s4, 2
	.word	0x26D1FFFF	# addiu       $s1, $s6, -0x1
	.word	0x06210002	# bgez        $s1, . + 4 + (0x2 << 2)
	.word	0x02200821	# addu        $at, $s1, $zero
	.word	0x2421000F	# addiu       $at, $at, 0xF
	.word	0x00019103	# sra         $s2, $at, 4
	.word	0x0012A240	# sll         $s4, $s2, 9
	.word	0x26940200	# addiu       $s4, $s4, 0x200
	.word	0x00148080	# sll         $s0, $s4, 2
	.word	0x26050040	# addiu       $a1, $s0, 0x40
	jal	util_clear_bytes
	.word	0x03C02021	# addu        $a0, $fp, $zero
	.word	0x24190008	# addiu       $t9, $zero, 0x8
	.word	0x240F0010	# addiu       $t7, $zero, 0x10
	.word	0xAFD90004	# sw          $t9, 0x4($fp)
	.word	0x2418002C	# addiu       $t8, $zero, 0x2C
	.word	0x3C0E0001	# lui         $t6, 0x1
	.word	0xAFCF0000	# sw          $t7, 0x0($fp)
	.word	0xAFD80008	# sw          $t8, 0x8($fp)
	.word	0x01DD7021	# addu        $t6, $t6, $sp
	.word	0x3C190001	# lui         $t9, 0x1
	.word	0x8DCE20CC	# lw          $t6, 0x20CC($t6)
	.word	0x033DC821	# addu        $t9, $t9, $sp
	.word	0x8F3920C8	# lw          $t9, 0x20C8($t9)
	.word	0x000E7C00	# sll         $t7, $t6, 16
	.word	0x01F9C025	# or          $t8, $t7, $t9
	.word	0x3C0E0001	# lui         $t6, 0x1
	.word	0xAFD8000C	# sw          $t8, 0xC($fp)
	.word	0x35CE0010	# ori         $t6, $t6, 0x10
	.word	0x3C0F0001	# lui         $t7, 0x1
	.word	0xAFCE0010	# sw          $t6, 0x10($fp)
	.word	0x01FD7821	# addu        $t7, $t7, $sp
	.word	0x3C180001	# lui         $t8, 0x1
	.word	0x8DEF20D0	# lw          $t7, 0x20D0($t7)
	.word	0x031DC021	# addu        $t8, $t8, $sp
	.word	0x8F1820D4	# lw          $t8, 0x20D4($t8)
	.word	0x000FCC00	# sll         $t9, $t7, 16
	.word	0x03387025	# or          $t6, $t9, $t8
	.word	0xAFCE0014	# sw          $t6, 0x14($fp)
	.word	0x260F000C	# addiu       $t7, $s0, 0xC
	.word	0x3C190001	# lui         $t9, 0x1
	.word	0xAFCF0034	# sw          $t7, 0x34($fp)
	.word	0x033DC821	# addu        $t9, $t9, $sp
	.word	0x3C0E0001	# lui         $t6, 0x1
	.word	0x8F3920C4	# lw          $t9, 0x20C4($t9)
	.word	0x01DD7021	# addu        $t6, $t6, $sp
	.word	0x8DCE20C0	# lw          $t6, 0x20C0($t6)
	.word	0x0019C400	# sll         $t8, $t9, 16
	.word	0x2AC10011	# slti        $at, $s6, 0x11
	.word	0x030E7825	# or          $t7, $t8, $t6
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0xAFCF0038	# sw          $t7, 0x38($fp)
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x24020040	# addiu       $v0, $zero, 0x40
	.word	0x06210004	# bgez        $s1, . + 4 + (0x4 << 2)
	.word	0x3222000F	# andi        $v0, $s1, 0xF
	.word	0x10400002	# beqz        $v0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x2442FFF0	# addiu       $v0, $v0, -0x10
	.word	0x00021080	# sll         $v0, $v0, 2
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0x0012C900	# sll         $t9, $s2, 4
	.word	0x27380010	# addiu       $t8, $t9, 0x10
	.word	0x00187400	# sll         $t6, $t8, 16
	.word	0x01C27825	# or          $t7, $t6, $v0
	.word	0x2AC10010	# slti        $at, $s6, 0x10
	.word	0x10200025	# beqz        $at, . + 4 + (0x25 << 2)
	.word	0xAFCF003C	# sw          $t7, 0x3C($fp)
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x00009821	# addu        $s3, $zero, $zero
	.word	0x1A80003A	# blez        $s4, . + 4 + (0x3A << 2)
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x00162080	# sll         $a0, $s6, 2
	.word	0x03C01021	# addu        $v0, $fp, $zero
	.word	0x06610004	# bgez        $s3, . + 4 + (0x4 << 2)
	.word	0x3279003F	# andi        $t9, $s3, 0x3F
	.word	0x13200002	# beqz        $t9, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x2739FFC0	# addiu       $t9, $t9, -0x40
	.word	0x0324082A	# slt         $at, $t9, $a0
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x24A50001	# addiu       $a1, $a1, 0x1
	.word	0x00059980	# sll         $s3, $a1, 6
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342120B8	# ori         $at, $at, 0x20B8
	.word	0x03A17021	# addu        $t6, $sp, $at
	.word	0x0013C040	# sll         $t8, $s3, 1
	.word	0x030E1821	# addu        $v1, $t8, $t6
	.word	0x3C19FFFF	# lui         $t9, 0xFFFF
	.word	0x0323C821	# addu        $t9, $t9, $v1
	.word	0x3C0FFFFF	# lui         $t7, 0xFFFF
	.word	0x9739DFF6	# lhu         $t9, -0x200A($t9)
	.word	0x01E37821	# addu        $t7, $t7, $v1
	.word	0x95EFDFF4	# lhu         $t7, -0x200C($t7)
	.word	0x0019C400	# sll         $t8, $t9, 16
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x01F87025	# or          $t6, $t7, $t8
	.word	0xAC4E0040	# sw          $t6, 0x40($v0)
	.word	0x26730002	# addiu       $s3, $s3, 0x2
	.word	0x1634FFE5	# bne         $s1, $s4, . + 4 + (-0x1B << 2)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0x1000001B	# b           . + 4 + (0x1B << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x00141040	# sll         $v0, $s4, 1
	.word	0x18400017	# blez        $v0, . + 4 + (0x17 << 2)
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342120B8	# ori         $at, $at, 0x20B8
	.word	0x03A11821	# addu        $v1, $sp, $at
	.word	0x3C0FFFFF	# lui         $t7, 0xFFFF
	.word	0x01E37821	# addu        $t7, $t7, $v1
	.word	0x95EFDFF6	# lhu         $t7, -0x200A($t7)
	.word	0x3C19FFFF	# lui         $t9, 0xFFFF
	.word	0x000FC400	# sll         $t8, $t7, 16
	.word	0x0323C821	# addu        $t9, $t9, $v1
	.word	0x9739DFF4	# lhu         $t9, -0x200C($t9)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x03387025	# or          $t6, $t9, $t8
	.word	0x06210002	# bgez        $s1, . + 4 + (0x2 << 2)
	.word	0x02200821	# addu        $at, $s1, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00017843	# sra         $t7, $at, 1
	.word	0x000FC880	# sll         $t9, $t7, 2
	.word	0x26310002	# addiu       $s1, $s1, 0x2
	.word	0x03D9C021	# addu        $t8, $fp, $t9
	.word	0x0222082A	# slt         $at, $s1, $v0
	.word	0x1420FFEE	# bnez        $at, . + 4 + (-0x12 << 2)
	.word	0xAF0E0040	# sw          $t6, 0x40($t8)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF0054	# lw          $ra, 0x54($sp)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342120B8	# ori         $at, $at, 0x20B8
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
	.word	0x03A1E821	# addu        $sp, $sp, $at
	.end	font_render_string
	.set	reorder
