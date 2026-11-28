/*
 * kanji_render_string: NON_MATCHING in src/shell/kanji.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	kanji_render_string 2
kanji_render_string:
	.frame	$sp, 0, $31
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342121D0	# ori         $at, $at, 0x21D0
	.word	0x03A1E823	# subu        $sp, $sp, $at
	.word	0xAFBE0058	# sw          $fp, 0x58($sp)
	.word	0xAFBF005C	# sw          $ra, 0x5C($sp)
	.word	0xAFB60050	# sw          $s6, 0x50($sp)
	.word	0xAFB70054	# sw          $s7, 0x54($sp)
	.word	0xAFB40048	# sw          $s4, 0x48($sp)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0xAFB5004C	# sw          $s5, 0x4C($sp)
	.word	0x003D0821	# addu        $at, $at, $sp
	.word	0xAFB20040	# sw          $s2, 0x40($sp)
	.word	0xAFB30044	# sw          $s3, 0x44($sp)
	.word	0xAFB00038	# sw          $s0, 0x38($sp)
	.word	0xAFB1003C	# sw          $s1, 0x3C($sp)
	.word	0xAC2521D4	# sw          $a1, 0x21D4($at)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x003D0821	# addu        $at, $at, $sp
	.word	0xAC2621D8	# sw          $a2, 0x21D8($at)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x003D0821	# addu        $at, $at, $sp
	.word	0xAC2721DC	# sw          $a3, 0x21DC($at)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x0080B021	# addu        $s6, $a0, $zero
	.word	0x342101C4	# ori         $at, $at, 0x1C4
	.word	0xAFA001C0	# sw          $zero, 0x1C0($sp)
	.word	0x00009821	# addu        $s3, $zero, $zero
	.word	0x03A12021	# addu        $a0, $sp, $at
	jal	util_clear_bytes
	.word	0x24052000	# addiu       $a1, $zero, 0x2000
	.word	0x27A401C4	# addiu       $a0, $sp, 0x1C4
	jal	util_clear_bytes
	.word	0x3C050001	# lui         $a1, 0x1
	.word	0x92C40000	# lbu         $a0, 0x0($s6)
	.word	0x00000000	# nop
	.word	0x10800186	# beqz        $a0, . + 4 + (0x186 << 2)
	.word	0x00000000	# nop
	.word	0x3C17BFC6	# lui         $s7, 0xBFC6
	.word	0x36F76000	# ori         $s7, $s7, 0x6000
	.word	0x2412000F	# addiu       $s2, $zero, 0xF
	.word	0x241E000A	# addiu       $fp, $zero, 0xA
	.word	0x17C4000D	# bne         $fp, $a0, . + 4 + (0xD << 2)
	.word	0x2C810081	# sltiu       $at, $a0, 0x81
	.word	0x8FAE01C0	# lw          $t6, 0x1C0($sp)
	.word	0x26D60001	# addiu       $s6, $s6, 0x1
	.word	0x00000000	# nop
	.word	0x05C10002	# bgez        $t6, . + 4 + (0x2 << 2)
	.word	0x01C00821	# addu        $at, $t6, $zero
	.word	0x2421000F	# addiu       $at, $at, 0xF
	.word	0x00017903	# sra         $t7, $at, 4
	.word	0x000FC100	# sll         $t8, $t7, 4
	.word	0x27190010	# addiu       $t9, $t8, 0x10
	.word	0x1000016C	# b           . + 4 + (0x16C << 2)
	.word	0xAFB901C0	# sw          $t9, 0x1C0($sp)
	.word	0x2C810081	# sltiu       $at, $a0, 0x81
	.word	0x14200009	# bnez        $at, . + 4 + (0x9 << 2)
	.word	0x2C810099	# sltiu       $at, $a0, 0x99
	.word	0x10200007	# beqz        $at, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x92CF0001	# lbu         $t7, 0x1($s6)
	.word	0x00047200	# sll         $t6, $a0, 8
	.word	0x01CF2825	# or          $a1, $t6, $t7
	.word	0x30A5FFFF	# andi        $a1, $a1, 0xFFFF
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0x26D60002	# addiu       $s6, $s6, 0x2
	jal	font_ascii_to_sjis
	.word	0x00000000	# nop
	.word	0x3058FFFF	# andi        $t8, $v0, 0xFFFF
	.word	0x17000003	# bnez        $t8, . + 4 + (0x3 << 2)
	.word	0x3045FFFF	# andi        $a1, $v0, 0xFFFF
	.word	0x100002D3	# b           . + 4 + (0x2D3 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x26D60001	# addiu       $s6, $s6, 0x1
	.word	0x34018140	# ori         $at, $zero, 0x8140
	.word	0x00A1082B	# sltu        $at, $a1, $at
	.word	0x1420000F	# bnez        $at, . + 4 + (0xF << 2)
	.word	0x340184BF	# ori         $at, $zero, 0x84BF
	.word	0x00A1082B	# sltu        $at, $a1, $at
	.word	0x1020000C	# beqz        $at, . + 4 + (0xC << 2)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342121D0	# ori         $at, $at, 0x21D0
	.word	0x03A17021	# addu        $t6, $sp, $at
	.word	0x8FB901C0	# lw          $t9, 0x1C0($sp)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342101C4	# ori         $at, $at, 0x1C4
	.word	0x03A1C021	# addu        $t8, $sp, $at
	.word	0x00197940	# sll         $t7, $t9, 5
	.word	0x01F8A821	# addu        $s5, $t7, $t8
	.word	0x02E08021	# addu        $s0, $s7, $zero
	.word	0x10000019	# b           . + 4 + (0x19 << 2)
	.word	0x032EA021	# addu        $s4, $t9, $t6
	.word	0x3401889F	# ori         $at, $zero, 0x889F
	.word	0x00A1082B	# sltu        $at, $a1, $at
	.word	0x14200010	# bnez        $at, . + 4 + (0x10 << 2)
	.word	0x34019873	# ori         $at, $zero, 0x9873
	.word	0x00A1082B	# sltu        $at, $a1, $at
	.word	0x1020000D	# beqz        $at, . + 4 + (0xD << 2)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342121D0	# ori         $at, $at, 0x21D0
	.word	0x03A17021	# addu        $t6, $sp, $at
	.word	0x8FA201C0	# lw          $v0, 0x1C0($sp)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342101C4	# ori         $at, $at, 0x1C4
	.word	0x03A17821	# addu        $t7, $sp, $at
	.word	0x3C10BFC6	# lui         $s0, 0xBFC6
	.word	0x0002C940	# sll         $t9, $v0, 5
	.word	0x032FA821	# addu        $s5, $t9, $t7
	.word	0x36109D68	# ori         $s0, $s0, 0x9D68
	.word	0x10000006	# b           . + 4 + (0x6 << 2)
	.word	0x004EA021	# addu        $s4, $v0, $t6
	.word	0x3C048008	# lui         $a0, 0x8008
	jal	func_8005A950
	.word	0x2484833C	# addiu       $a0, $a0, -0x7CC4
	.word	0x100002A8	# b           . + 4 + (0x2A8 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	jal	font_sjis_to_glyph_index
	.word	0x00A02021	# addu        $a0, $a1, $zero
	.word	0x0002C100	# sll         $t8, $v0, 4
	.word	0x0302C023	# subu        $t8, $t8, $v0
	.word	0x0018C040	# sll         $t8, $t8, 1
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x16170090	# bne         $s0, $s7, . + 4 + (0x90 << 2)
	.word	0x02182021	# addu        $a0, $s0, $t8
	.word	0x28410093	# slti        $at, $v0, 0x93
	.word	0x1420008D	# bnez        $at, . + 4 + (0x8D << 2)
	.word	0x284100D1	# slti        $at, $v0, 0xD1
	.word	0x1020008B	# beqz        $at, . + 4 + (0x8B << 2)
	.word	0x00000000	# nop
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x27398240	# addiu       $t9, $t9, -0x7DC0
	.word	0x00037080	# sll         $t6, $v1, 2
	.word	0x01D98021	# addu        $s0, $t6, $t9
	.word	0x960FFDB6	# lhu         $t7, -0x24A($s0)
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x00340821	# addu        $at, $at, $s4
	.word	0xA02FDED0	# sb          $t7, -0x2130($at)
	.word	0x8FB801C0	# lw          $t8, 0x1C0($sp)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342121D0	# ori         $at, $at, 0x21D0
	.word	0x03A1C821	# addu        $t9, $sp, $at
	.word	0x00187140	# sll         $t6, $t8, 5
	.word	0x01D98821	# addu        $s1, $t6, $t9
	.word	0x02A02821	# addu        $a1, $s5, $zero
	jal	util_copy_bytes
	.word	0x2406001E	# addiu       $a2, $zero, 0x1E
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x9485DFF4	# lhu         $a1, -0x200C($a0)
	.word	0x9608FDB4	# lhu         $t0, -0x24C($s0)
	.word	0x30AF00FF	# andi        $t7, $a1, 0xFF
	.word	0x00057202	# srl         $t6, $a1, 8
	.word	0x31D900FF	# andi        $t9, $t6, 0xFF
	.word	0x000FC200	# sll         $t8, $t7, 8
	.word	0x03191025	# or          $v0, $t8, $t9
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x01021004	# sllv        $v0, $v0, $t0
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x304F00FF	# andi        $t7, $v0, 0xFF
	.word	0x0002C202	# srl         $t8, $v0, 8
	.word	0x331900FF	# andi        $t9, $t8, 0xFF
	.word	0x000F7200	# sll         $t6, $t7, 8
	.word	0x9486DFF6	# lhu         $a2, -0x200A($a0)
	.word	0x01D97825	# or          $t7, $t6, $t9
	.word	0xA48FDFF4	# sh          $t7, -0x200C($a0)
	.word	0x0006CA02	# srl         $t9, $a2, 8
	.word	0x30D800FF	# andi        $t8, $a2, 0xFF
	.word	0x00187200	# sll         $t6, $t8, 8
	.word	0x332F00FF	# andi        $t7, $t9, 0xFF
	.word	0x01CF1025	# or          $v0, $t6, $t7
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x01021004	# sllv        $v0, $v0, $t0
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x305800FF	# andi        $t8, $v0, 0xFF
	.word	0x00027202	# srl         $t6, $v0, 8
	.word	0x31CF00FF	# andi        $t7, $t6, 0xFF
	.word	0x0018CA00	# sll         $t9, $t8, 8
	.word	0x9487DFF8	# lhu         $a3, -0x2008($a0)
	.word	0x032FC025	# or          $t8, $t9, $t7
	.word	0xA498DFF6	# sh          $t8, -0x200A($a0)
	.word	0x00077A02	# srl         $t7, $a3, 8
	.word	0x30EE00FF	# andi        $t6, $a3, 0xFF
	.word	0x000ECA00	# sll         $t9, $t6, 8
	.word	0x31F800FF	# andi        $t8, $t7, 0xFF
	.word	0x03381025	# or          $v0, $t9, $t8
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x01021004	# sllv        $v0, $v0, $t0
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x304E00FF	# andi        $t6, $v0, 0xFF
	.word	0x0002CA02	# srl         $t9, $v0, 8
	.word	0x333800FF	# andi        $t8, $t9, 0xFF
	.word	0x000E7A00	# sll         $t7, $t6, 8
	.word	0x01F87025	# or          $t6, $t7, $t8
	.word	0xA48EDFF8	# sh          $t6, -0x2008($a0)
	.word	0x24140003	# addiu       $s4, $zero, 0x3
	.word	0x26230006	# addiu       $v1, $s1, 0x6
	.word	0x9464DFF4	# lhu         $a0, -0x200C($v1)
	.word	0x9465DFF6	# lhu         $a1, -0x200A($v1)
	.word	0x309900FF	# andi        $t9, $a0, 0xFF
	.word	0x0004C202	# srl         $t8, $a0, 8
	.word	0x330E00FF	# andi        $t6, $t8, 0xFF
	.word	0x00197A00	# sll         $t7, $t9, 8
	.word	0x01EE1025	# or          $v0, $t7, $t6
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x01021004	# sllv        $v0, $v0, $t0
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x305900FF	# andi        $t9, $v0, 0xFF
	.word	0x00027A02	# srl         $t7, $v0, 8
	.word	0x31EE00FF	# andi        $t6, $t7, 0xFF
	.word	0x0019C200	# sll         $t8, $t9, 8
	.word	0x030EC825	# or          $t9, $t8, $t6
	.word	0xA479DFF4	# sh          $t9, -0x200C($v1)
	.word	0x00057202	# srl         $t6, $a1, 8
	.word	0x30AF00FF	# andi        $t7, $a1, 0xFF
	.word	0x000FC200	# sll         $t8, $t7, 8
	.word	0x31D900FF	# andi        $t9, $t6, 0xFF
	.word	0x03191025	# or          $v0, $t8, $t9
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x01021004	# sllv        $v0, $v0, $t0
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x304F00FF	# andi        $t7, $v0, 0xFF
	.word	0x0002C202	# srl         $t8, $v0, 8
	.word	0x331900FF	# andi        $t9, $t8, 0xFF
	.word	0x000F7200	# sll         $t6, $t7, 8
	.word	0x9466DFF8	# lhu         $a2, -0x2008($v1)
	.word	0x01D97825	# or          $t7, $t6, $t9
	.word	0xA46FDFF6	# sh          $t7, -0x200A($v1)
	.word	0x0006CA02	# srl         $t9, $a2, 8
	.word	0x30D800FF	# andi        $t8, $a2, 0xFF
	.word	0x00187200	# sll         $t6, $t8, 8
	.word	0x332F00FF	# andi        $t7, $t9, 0xFF
	.word	0x01CF1025	# or          $v0, $t6, $t7
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x01021004	# sllv        $v0, $v0, $t0
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x305800FF	# andi        $t8, $v0, 0xFF
	.word	0x00027202	# srl         $t6, $v0, 8
	.word	0x31CF00FF	# andi        $t7, $t6, 0xFF
	.word	0x0018CA00	# sll         $t9, $t8, 8
	.word	0x9467DFFA	# lhu         $a3, -0x2006($v1)
	.word	0x032FC025	# or          $t8, $t9, $t7
	.word	0xA478DFF8	# sh          $t8, -0x2008($v1)
	.word	0x00077A02	# srl         $t7, $a3, 8
	.word	0x30EE00FF	# andi        $t6, $a3, 0xFF
	.word	0x000ECA00	# sll         $t9, $t6, 8
	.word	0x31F800FF	# andi        $t8, $t7, 0xFF
	.word	0x03381025	# or          $v0, $t9, $t8
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x01021004	# sllv        $v0, $v0, $t0
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x304E00FF	# andi        $t6, $v0, 0xFF
	.word	0x0002CA02	# srl         $t9, $v0, 8
	.word	0x333800FF	# andi        $t8, $t9, 0xFF
	.word	0x000E7A00	# sll         $t7, $t6, 8
	.word	0x01F87025	# or          $t6, $t7, $t8
	.word	0x26940004	# addiu       $s4, $s4, 0x4
	.word	0xA46EDFFA	# sh          $t6, -0x2006($v1)
	.word	0x1692FFBE	# bne         $s4, $s2, . + 4 + (-0x42 << 2)
	.word	0x24630008	# addiu       $v1, $v1, 0x8
	.word	0x10000095	# b           . + 4 + (0x95 << 2)
	.word	0x8FB901C0	# lw          $t9, 0x1C0($sp)
	.word	0x1617008C	# bne         $s0, $s7, . + 4 + (0x8C << 2)
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x1440008A	# bnez        $v0, . + 4 + (0x8A << 2)
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x9739833A	# lhu         $t9, -0x7CC6($t9)
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x00340821	# addu        $at, $at, $s4
	.word	0xA039DED0	# sb          $t9, -0x2130($at)
	.word	0x8FAF01C0	# lw          $t7, 0x1C0($sp)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342121D0	# ori         $at, $at, 0x21D0
	.word	0x03A17021	# addu        $t6, $sp, $at
	.word	0x000FC140	# sll         $t8, $t7, 5
	.word	0x030E8821	# addu        $s1, $t8, $t6
	.word	0x02A02821	# addu        $a1, $s5, $zero
	jal	util_copy_bytes
	.word	0x2406001E	# addiu       $a2, $zero, 0x1E
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x9485DFF4	# lhu         $a1, -0x200C($a0)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x30B900FF	# andi        $t9, $a1, 0xFF
	.word	0x0005C202	# srl         $t8, $a1, 8
	.word	0x330E00FF	# andi        $t6, $t8, 0xFF
	.word	0x00197A00	# sll         $t7, $t9, 8
	.word	0x95088338	# lhu         $t0, -0x7CC8($t0)
	.word	0x01EE1025	# or          $v0, $t7, $t6
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x01021004	# sllv        $v0, $v0, $t0
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x305900FF	# andi        $t9, $v0, 0xFF
	.word	0x00027A02	# srl         $t7, $v0, 8
	.word	0x31EE00FF	# andi        $t6, $t7, 0xFF
	.word	0x0019C200	# sll         $t8, $t9, 8
	.word	0x9486DFF6	# lhu         $a2, -0x200A($a0)
	.word	0x030EC825	# or          $t9, $t8, $t6
	.word	0xA499DFF4	# sh          $t9, -0x200C($a0)
	.word	0x00067202	# srl         $t6, $a2, 8
	.word	0x30CF00FF	# andi        $t7, $a2, 0xFF
	.word	0x000FC200	# sll         $t8, $t7, 8
	.word	0x31D900FF	# andi        $t9, $t6, 0xFF
	.word	0x03191025	# or          $v0, $t8, $t9
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x01021004	# sllv        $v0, $v0, $t0
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x304F00FF	# andi        $t7, $v0, 0xFF
	.word	0x0002C202	# srl         $t8, $v0, 8
	.word	0x331900FF	# andi        $t9, $t8, 0xFF
	.word	0x000F7200	# sll         $t6, $t7, 8
	.word	0x9487DFF8	# lhu         $a3, -0x2008($a0)
	.word	0x01D97825	# or          $t7, $t6, $t9
	.word	0xA48FDFF6	# sh          $t7, -0x200A($a0)
	.word	0x0007CA02	# srl         $t9, $a3, 8
	.word	0x30F800FF	# andi        $t8, $a3, 0xFF
	.word	0x00187200	# sll         $t6, $t8, 8
	.word	0x332F00FF	# andi        $t7, $t9, 0xFF
	.word	0x01CF1025	# or          $v0, $t6, $t7
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x01021004	# sllv        $v0, $v0, $t0
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x305800FF	# andi        $t8, $v0, 0xFF
	.word	0x00027202	# srl         $t6, $v0, 8
	.word	0x31CF00FF	# andi        $t7, $t6, 0xFF
	.word	0x0018CA00	# sll         $t9, $t8, 8
	.word	0x032FC025	# or          $t8, $t9, $t7
	.word	0xA498DFF8	# sh          $t8, -0x2008($a0)
	.word	0x24140003	# addiu       $s4, $zero, 0x3
	.word	0x26230006	# addiu       $v1, $s1, 0x6
	.word	0x9464DFF4	# lhu         $a0, -0x200C($v1)
	.word	0x9465DFF6	# lhu         $a1, -0x200A($v1)
	.word	0x308E00FF	# andi        $t6, $a0, 0xFF
	.word	0x00047A02	# srl         $t7, $a0, 8
	.word	0x31F800FF	# andi        $t8, $t7, 0xFF
	.word	0x000ECA00	# sll         $t9, $t6, 8
	.word	0x03381025	# or          $v0, $t9, $t8
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x01021004	# sllv        $v0, $v0, $t0
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x304E00FF	# andi        $t6, $v0, 0xFF
	.word	0x0002CA02	# srl         $t9, $v0, 8
	.word	0x333800FF	# andi        $t8, $t9, 0xFF
	.word	0x000E7A00	# sll         $t7, $t6, 8
	.word	0x01F87025	# or          $t6, $t7, $t8
	.word	0xA46EDFF4	# sh          $t6, -0x200C($v1)
	.word	0x0005C202	# srl         $t8, $a1, 8
	.word	0x30B900FF	# andi        $t9, $a1, 0xFF
	.word	0x00197A00	# sll         $t7, $t9, 8
	.word	0x330E00FF	# andi        $t6, $t8, 0xFF
	.word	0x01EE1025	# or          $v0, $t7, $t6
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x01021004	# sllv        $v0, $v0, $t0
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x305900FF	# andi        $t9, $v0, 0xFF
	.word	0x00027A02	# srl         $t7, $v0, 8
	.word	0x31EE00FF	# andi        $t6, $t7, 0xFF
	.word	0x0019C200	# sll         $t8, $t9, 8
	.word	0x9466DFF8	# lhu         $a2, -0x2008($v1)
	.word	0x030EC825	# or          $t9, $t8, $t6
	.word	0xA479DFF6	# sh          $t9, -0x200A($v1)
	.word	0x00067202	# srl         $t6, $a2, 8
	.word	0x30CF00FF	# andi        $t7, $a2, 0xFF
	.word	0x000FC200	# sll         $t8, $t7, 8
	.word	0x31D900FF	# andi        $t9, $t6, 0xFF
	.word	0x03191025	# or          $v0, $t8, $t9
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x01021004	# sllv        $v0, $v0, $t0
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x304F00FF	# andi        $t7, $v0, 0xFF
	.word	0x0002C202	# srl         $t8, $v0, 8
	.word	0x331900FF	# andi        $t9, $t8, 0xFF
	.word	0x000F7200	# sll         $t6, $t7, 8
	.word	0x9467DFFA	# lhu         $a3, -0x2006($v1)
	.word	0x01D97825	# or          $t7, $t6, $t9
	.word	0xA46FDFF8	# sh          $t7, -0x2008($v1)
	.word	0x0007CA02	# srl         $t9, $a3, 8
	.word	0x30F800FF	# andi        $t8, $a3, 0xFF
	.word	0x00187200	# sll         $t6, $t8, 8
	.word	0x332F00FF	# andi        $t7, $t9, 0xFF
	.word	0x01CF1025	# or          $v0, $t6, $t7
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x01021004	# sllv        $v0, $v0, $t0
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x305800FF	# andi        $t8, $v0, 0xFF
	.word	0x00027202	# srl         $t6, $v0, 8
	.word	0x31CF00FF	# andi        $t7, $t6, 0xFF
	.word	0x0018CA00	# sll         $t9, $t8, 8
	.word	0x032FC025	# or          $t8, $t9, $t7
	.word	0x26940004	# addiu       $s4, $s4, 0x4
	.word	0xA478DFFA	# sh          $t8, -0x2006($v1)
	.word	0x1692FFBE	# bne         $s4, $s2, . + 4 + (-0x42 << 2)
	.word	0x24630008	# addiu       $v1, $v1, 0x8
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0x8FB901C0	# lw          $t9, 0x1C0($sp)
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x00340821	# addu        $at, $at, $s4
	.word	0x240E0010	# addiu       $t6, $zero, 0x10
	.word	0xA02EDED0	# sb          $t6, -0x2130($at)
	.word	0x02A02821	# addu        $a1, $s5, $zero
	jal	util_copy_bytes
	.word	0x2406001E	# addiu       $a2, $zero, 0x1E
	.word	0x8FB901C0	# lw          $t9, 0x1C0($sp)
	.word	0x00000000	# nop
	.word	0x272F0001	# addiu       $t7, $t9, 0x1
	.word	0xAFAF01C0	# sw          $t7, 0x1C0($sp)
	.word	0x92C40000	# lbu         $a0, 0x0($s6)
	.word	0x00000000	# nop
	.word	0x10800006	# beqz        $a0, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x8FB801C0	# lw          $t8, 0x1C0($sp)
	.word	0x00000000	# nop
	.word	0x2B010100	# slti        $at, $t8, 0x100
	.word	0x1420FE80	# bnez        $at, . + 4 + (-0x180 << 2)
	.word	0x00000000	# nop
	.word	0x3C160001	# lui         $s6, 0x1
	.word	0x02DDB021	# addu        $s6, $s6, $sp
	.word	0xAFA0008C	# sw          $zero, 0x8C($sp)
	.word	0x8ED621F0	# lw          $s6, 0x21F0($s6)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x24170010	# addiu       $s7, $zero, 0x10
	.word	0x241E0004	# addiu       $fp, $zero, 0x4
	.word	0x8FA401C0	# lw          $a0, 0x1C0($sp)
	.word	0x0000A021	# addu        $s4, $zero, $zero
	.word	0x8FBF008C	# lw          $ra, 0x8C($sp)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x03E4082A	# slt         $at, $ra, $a0
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x03E0A821	# addu        $s5, $ra, $zero
	.word	0x100000C0	# b           . + 4 + (0xC0 << 2)
	.word	0x26730004	# addiu       $s3, $s3, 0x4
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342121D0	# ori         $at, $at, 0x21D0
	.word	0x001F7140	# sll         $t6, $ra, 5
	.word	0x0014C840	# sll         $t9, $s4, 1
	.word	0x01D97821	# addu        $t7, $t6, $t9
	.word	0x03A1C021	# addu        $t8, $sp, $at
	.word	0x01F86821	# addu        $t5, $t7, $t8
	.word	0x12C00066	# beqz        $s6, . + 4 + (0x66 << 2)
	.word	0x03F88021	# addu        $s0, $ra, $t8
	.word	0x95A2DFF4	# lhu         $v0, -0x200C($t5)
	.word	0x00137040	# sll         $t6, $s3, 1
	.word	0x000221C2	# srl         $a0, $v0, 7
	.word	0x00025A02	# srl         $t3, $v0, 8
	.word	0x00022982	# srl         $a1, $v0, 6
	.word	0x30A50001	# andi        $a1, $a1, 0x1
	.word	0x316B0001	# andi        $t3, $t3, 0x1
	.word	0x30840001	# andi        $a0, $a0, 0x1
	.word	0x01D81821	# addu        $v1, $t6, $t8
	.word	0x008BC825	# or          $t9, $a0, $t3
	.word	0x00057900	# sll         $t7, $a1, 4
	.word	0x032F7025	# or          $t6, $t9, $t7
	.word	0x0004C100	# sll         $t8, $a0, 4
	.word	0x00023142	# srl         $a2, $v0, 5
	.word	0x30C60001	# andi        $a2, $a2, 0x1
	.word	0x01D8C825	# or          $t9, $t6, $t8
	.word	0x00067A00	# sll         $t7, $a2, 8
	.word	0x032F7025	# or          $t6, $t9, $t7
	.word	0x0005C200	# sll         $t8, $a1, 8
	.word	0x00023902	# srl         $a3, $v0, 4
	.word	0x30E70001	# andi        $a3, $a3, 0x1
	.word	0x01D8C825	# or          $t9, $t6, $t8
	.word	0x00077B00	# sll         $t7, $a3, 12
	.word	0x032F7025	# or          $t6, $t9, $t7
	.word	0x0006C300	# sll         $t8, $a2, 12
	.word	0x01D8C825	# or          $t9, $t6, $t8
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x000240C2	# srl         $t0, $v0, 3
	.word	0x00024882	# srl         $t1, $v0, 2
	.word	0x00230821	# addu        $at, $at, $v1
	.word	0x31290001	# andi        $t1, $t1, 0x1
	.word	0x31080001	# andi        $t0, $t0, 0x1
	.word	0xA439DFF4	# sh          $t9, -0x200C($at)
	.word	0x01077825	# or          $t7, $t0, $a3
	.word	0x00097100	# sll         $t6, $t1, 4
	.word	0x01EEC025	# or          $t8, $t7, $t6
	.word	0x0008C900	# sll         $t9, $t0, 4
	.word	0x00025042	# srl         $t2, $v0, 1
	.word	0x314A0001	# andi        $t2, $t2, 0x1
	.word	0x03197825	# or          $t7, $t8, $t9
	.word	0x000A7200	# sll         $t6, $t2, 8
	.word	0x01EEC025	# or          $t8, $t7, $t6
	.word	0x0009CA00	# sll         $t9, $t1, 8
	.word	0x03197825	# or          $t7, $t8, $t9
	.word	0x304C0001	# andi        $t4, $v0, 0x1
	.word	0x000C7300	# sll         $t6, $t4, 12
	.word	0x01EEC025	# or          $t8, $t7, $t6
	.word	0x000ACB00	# sll         $t9, $t2, 12
	.word	0x03197825	# or          $t7, $t8, $t9
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x00022B82	# srl         $a1, $v0, 14
	.word	0x000223C2	# srl         $a0, $v0, 15
	.word	0x00230821	# addu        $at, $at, $v1
	.word	0x30840001	# andi        $a0, $a0, 0x1
	.word	0x30A50001	# andi        $a1, $a1, 0x1
	.word	0xA42FDFF6	# sh          $t7, -0x200A($at)
	.word	0x0005C100	# sll         $t8, $a1, 4
	.word	0x008C7025	# or          $t6, $a0, $t4
	.word	0x01D8C825	# or          $t9, $t6, $t8
	.word	0x00047900	# sll         $t7, $a0, 4
	.word	0x00023342	# srl         $a2, $v0, 13
	.word	0x30C60001	# andi        $a2, $a2, 0x1
	.word	0x032F7025	# or          $t6, $t9, $t7
	.word	0x0006C200	# sll         $t8, $a2, 8
	.word	0x01D8C825	# or          $t9, $t6, $t8
	.word	0x00057A00	# sll         $t7, $a1, 8
	.word	0x00023B02	# srl         $a3, $v0, 12
	.word	0x30E70001	# andi        $a3, $a3, 0x1
	.word	0x032F7025	# or          $t6, $t9, $t7
	.word	0x0007C300	# sll         $t8, $a3, 12
	.word	0x01D8C825	# or          $t9, $t6, $t8
	.word	0x00067B00	# sll         $t7, $a2, 12
	.word	0x032F7025	# or          $t6, $t9, $t7
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x00024A82	# srl         $t1, $v0, 10
	.word	0x000242C2	# srl         $t0, $v0, 11
	.word	0x00230821	# addu        $at, $at, $v1
	.word	0x31080001	# andi        $t0, $t0, 0x1
	.word	0x31290001	# andi        $t1, $t1, 0x1
	.word	0xA42EDFF8	# sh          $t6, -0x2008($at)
	.word	0x0009C900	# sll         $t9, $t1, 4
	.word	0x0107C025	# or          $t8, $t0, $a3
	.word	0x03197825	# or          $t7, $t8, $t9
	.word	0x00087100	# sll         $t6, $t0, 4
	.word	0x00025242	# srl         $t2, $v0, 9
	.word	0x314A0001	# andi        $t2, $t2, 0x1
	.word	0x01EEC025	# or          $t8, $t7, $t6
	.word	0x000ACA00	# sll         $t9, $t2, 8
	.word	0x03197825	# or          $t7, $t8, $t9
	.word	0x00097200	# sll         $t6, $t1, 8
	.word	0x01EEC025	# or          $t8, $t7, $t6
	.word	0x000BCB00	# sll         $t9, $t3, 12
	.word	0x03197825	# or          $t7, $t8, $t9
	.word	0x000A7300	# sll         $t6, $t2, 12
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x00230821	# addu        $at, $at, $v1
	.word	0x01EEC025	# or          $t8, $t7, $t6
	.word	0xA438DFFA	# sh          $t8, -0x2006($at)
	.word	0x8FA401C0	# lw          $a0, 0x1C0($sp)
	.word	0x1000004B	# b           . + 4 + (0x4B << 2)
	.word	0x3C02FFFF	# lui         $v0, 0xFFFF
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x95A2DFF4	# lhu         $v0, -0x200C($t5)
	.word	0x342121D0	# ori         $at, $at, 0x21D0
	.word	0x03A17821	# addu        $t7, $sp, $at
	.word	0x0013C840	# sll         $t9, $s3, 1
	.word	0x032F1821	# addu        $v1, $t9, $t7
	.word	0x0002C982	# srl         $t9, $v0, 6
	.word	0x000271C2	# srl         $t6, $v0, 7
	.word	0x31D80001	# andi        $t8, $t6, 0x1
	.word	0x332F0001	# andi        $t7, $t9, 0x1
	.word	0x000F7100	# sll         $t6, $t7, 4
	.word	0x030EC825	# or          $t9, $t8, $t6
	.word	0x00027942	# srl         $t7, $v0, 5
	.word	0x31F80001	# andi        $t8, $t7, 0x1
	.word	0x00187200	# sll         $t6, $t8, 8
	.word	0x032E7825	# or          $t7, $t9, $t6
	.word	0x0002C102	# srl         $t8, $v0, 4
	.word	0x33190001	# andi        $t9, $t8, 0x1
	.word	0x00197300	# sll         $t6, $t9, 12
	.word	0x01EEC025	# or          $t8, $t7, $t6
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x00230821	# addu        $at, $at, $v1
	.word	0xA438DFF4	# sh          $t8, -0x200C($at)
	.word	0x00027082	# srl         $t6, $v0, 2
	.word	0x0002C8C2	# srl         $t9, $v0, 3
	.word	0x332F0001	# andi        $t7, $t9, 0x1
	.word	0x31D80001	# andi        $t8, $t6, 0x1
	.word	0x0018C900	# sll         $t9, $t8, 4
	.word	0x01F97025	# or          $t6, $t7, $t9
	.word	0x0002C042	# srl         $t8, $v0, 1
	.word	0x330F0001	# andi        $t7, $t8, 0x1
	.word	0x000FCA00	# sll         $t9, $t7, 8
	.word	0x01D9C025	# or          $t8, $t6, $t9
	.word	0x304F0001	# andi        $t7, $v0, 0x1
	.word	0x000F7300	# sll         $t6, $t7, 12
	.word	0x030EC825	# or          $t9, $t8, $t6
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x00230821	# addu        $at, $at, $v1
	.word	0xA439DFF6	# sh          $t9, -0x200A($at)
	.word	0x00027382	# srl         $t6, $v0, 14
	.word	0x00027BC2	# srl         $t7, $v0, 15
	.word	0x31F80001	# andi        $t8, $t7, 0x1
	.word	0x31D90001	# andi        $t9, $t6, 0x1
	.word	0x00197900	# sll         $t7, $t9, 4
	.word	0x030F7025	# or          $t6, $t8, $t7
	.word	0x0002CB42	# srl         $t9, $v0, 13
	.word	0x33380001	# andi        $t8, $t9, 0x1
	.word	0x00187A00	# sll         $t7, $t8, 8
	.word	0x01CFC825	# or          $t9, $t6, $t7
	.word	0x0002C302	# srl         $t8, $v0, 12
	.word	0x330E0001	# andi        $t6, $t8, 0x1
	.word	0x000E7B00	# sll         $t7, $t6, 12
	.word	0x032FC025	# or          $t8, $t9, $t7
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x00230821	# addu        $at, $at, $v1
	.word	0xA438DFF8	# sh          $t8, -0x2008($at)
	.word	0x00027A82	# srl         $t7, $v0, 10
	.word	0x000272C2	# srl         $t6, $v0, 11
	.word	0x31D90001	# andi        $t9, $t6, 0x1
	.word	0x31F80001	# andi        $t8, $t7, 0x1
	.word	0x00187100	# sll         $t6, $t8, 4
	.word	0x032E7825	# or          $t7, $t9, $t6
	.word	0x0002C242	# srl         $t8, $v0, 9
	.word	0x33190001	# andi        $t9, $t8, 0x1
	.word	0x00197200	# sll         $t6, $t9, 8
	.word	0x01EEC025	# or          $t8, $t7, $t6
	.word	0x0002CA02	# srl         $t9, $v0, 8
	.word	0x332F0001	# andi        $t7, $t9, 0x1
	.word	0x000F7300	# sll         $t6, $t7, 12
	.word	0x3C01FFFF	# lui         $at, 0xFFFF
	.word	0x00230821	# addu        $at, $at, $v1
	.word	0x030EC825	# or          $t9, $t8, $t6
	.word	0xA439DFFA	# sh          $t9, -0x2006($at)
	.word	0x3C02FFFF	# lui         $v0, 0xFFFF
	.word	0x00501021	# addu        $v0, $v0, $s0
	.word	0x9042DED0	# lbu         $v0, -0x2130($v0)
	.word	0x00000000	# nop
	.word	0x00021082	# srl         $v0, $v0, 2
	.word	0x03C27823	# subu        $t7, $fp, $v0
	.word	0x024F9021	# addu        $s2, $s2, $t7
	.word	0x02629821	# addu        $s3, $s3, $v0
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x1637FF3A	# bne         $s1, $s7, . + 4 + (-0xC6 << 2)
	.word	0x27FF0001	# addiu       $ra, $ra, 0x1
	.word	0x26940001	# addiu       $s4, $s4, 0x1
	.word	0x2A810010	# slti        $at, $s4, 0x10
	.word	0x1420FF33	# bnez        $at, . + 4 + (-0xCD << 2)
	.word	0x02729821	# addu        $s3, $s3, $s2
	.word	0x02A4082A	# slt         $at, $s5, $a0
	.word	0x10200008	# beqz        $at, . + 4 + (0x8 << 2)
	.word	0x28810010	# slti        $at, $a0, 0x10
	.word	0x8FB8008C	# lw          $t8, 0x8C($sp)
	.word	0x00000000	# nop
	.word	0x270E0010	# addiu       $t6, $t8, 0x10
	.word	0x29C10100	# slti        $at, $t6, 0x100
	.word	0x1420FF28	# bnez        $at, . + 4 + (-0xD8 << 2)
	.word	0xAFAE008C	# sw          $t6, 0x8C($sp)
	.word	0x28810010	# slti        $at, $a0, 0x10
	.word	0x1020000A	# beqz        $at, . + 4 + (0xA << 2)
	.word	0x2491FFFF	# addiu       $s1, $a0, -0x1
	.word	0x2491FFFF	# addiu       $s1, $a0, -0x1
	.word	0x0004B140	# sll         $s6, $a0, 5
	.word	0x06210002	# bgez        $s1, . + 4 + (0x2 << 2)
	.word	0x02200821	# addu        $at, $s1, $zero
	.word	0x2421000F	# addiu       $at, $at, 0xF
	.word	0x00019903	# sra         $s3, $at, 4
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0x3C120001	# lui         $s2, 0x1
	.word	0x2491FFFF	# addiu       $s1, $a0, -0x1
	.word	0x06210002	# bgez        $s1, . + 4 + (0x2 << 2)
	.word	0x02200821	# addu        $at, $s1, $zero
	.word	0x2421000F	# addiu       $at, $at, 0xF
	.word	0x00019903	# sra         $s3, $at, 4
	.word	0x0013B240	# sll         $s6, $s3, 9
	.word	0x26D60200	# addiu       $s6, $s6, 0x200
	.word	0x3C120001	# lui         $s2, 0x1
	.word	0x025D9021	# addu        $s2, $s2, $sp
	.word	0x8E5221D4	# lw          $s2, 0x21D4($s2)
	.word	0x00168080	# sll         $s0, $s6, 2
	.word	0x26050040	# addiu       $a1, $s0, 0x40
	jal	util_clear_bytes
	.word	0x02402021	# addu        $a0, $s2, $zero
	.word	0x8FA301C0	# lw          $v1, 0x1C0($sp)
	.word	0x240F0008	# addiu       $t7, $zero, 0x8
	.word	0x24190010	# addiu       $t9, $zero, 0x10
	.word	0xAE4F0004	# sw          $t7, 0x4($s2)
	.word	0x2418002C	# addiu       $t8, $zero, 0x2C
	.word	0x3C0E0001	# lui         $t6, 0x1
	.word	0xAE590000	# sw          $t9, 0x0($s2)
	.word	0xAE580008	# sw          $t8, 0x8($s2)
	.word	0x01DD7021	# addu        $t6, $t6, $sp
	.word	0x3C0F0001	# lui         $t7, 0x1
	.word	0x8DCE21E4	# lw          $t6, 0x21E4($t6)
	.word	0x01FD7821	# addu        $t7, $t7, $sp
	.word	0x8DEF21E0	# lw          $t7, 0x21E0($t7)
	.word	0x000ECC00	# sll         $t9, $t6, 16
	.word	0x032FC025	# or          $t8, $t9, $t7
	.word	0x3C0E0001	# lui         $t6, 0x1
	.word	0xAE58000C	# sw          $t8, 0xC($s2)
	.word	0x35CE0010	# ori         $t6, $t6, 0x10
	.word	0x3C190001	# lui         $t9, 0x1
	.word	0xAE4E0010	# sw          $t6, 0x10($s2)
	.word	0x033DC821	# addu        $t9, $t9, $sp
	.word	0x3C180001	# lui         $t8, 0x1
	.word	0x8F3921E8	# lw          $t9, 0x21E8($t9)
	.word	0x031DC021	# addu        $t8, $t8, $sp
	.word	0x8F1821EC	# lw          $t8, 0x21EC($t8)
	.word	0x00197C00	# sll         $t7, $t9, 16
	.word	0x01F87025	# or          $t6, $t7, $t8
	.word	0xAE4E0014	# sw          $t6, 0x14($s2)
	.word	0x2619000C	# addiu       $t9, $s0, 0xC
	.word	0x3C0F0001	# lui         $t7, 0x1
	.word	0xAE590034	# sw          $t9, 0x34($s2)
	.word	0x01FD7821	# addu        $t7, $t7, $sp
	.word	0x3C0E0001	# lui         $t6, 0x1
	.word	0x8DEF21DC	# lw          $t7, 0x21DC($t7)
	.word	0x01DD7021	# addu        $t6, $t6, $sp
	.word	0x8DCE21D8	# lw          $t6, 0x21D8($t6)
	.word	0x000FC400	# sll         $t8, $t7, 16
	.word	0x28610011	# slti        $at, $v1, 0x11
	.word	0x030EC825	# or          $t9, $t8, $t6
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0xAE590038	# sw          $t9, 0x38($s2)
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x24020040	# addiu       $v0, $zero, 0x40
	.word	0x06210004	# bgez        $s1, . + 4 + (0x4 << 2)
	.word	0x3222000F	# andi        $v0, $s1, 0xF
	.word	0x10400002	# beqz        $v0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x2442FFF0	# addiu       $v0, $v0, -0x10
	.word	0x00021080	# sll         $v0, $v0, 2
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0x00137900	# sll         $t7, $s3, 4
	.word	0x25F80010	# addiu       $t8, $t7, 0x10
	.word	0x00187400	# sll         $t6, $t8, 16
	.word	0x01C2C825	# or          $t9, $t6, $v0
	.word	0x28610010	# slti        $at, $v1, 0x10
	.word	0x10200025	# beqz        $at, . + 4 + (0x25 << 2)
	.word	0xAE59003C	# sw          $t9, 0x3C($s2)
	.word	0x0000A021	# addu        $s4, $zero, $zero
	.word	0x0000A821	# addu        $s5, $zero, $zero
	.word	0x1AC0003A	# blez        $s6, . + 4 + (0x3A << 2)
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x00032080	# sll         $a0, $v1, 2
	.word	0x02401021	# addu        $v0, $s2, $zero
	.word	0x06A10004	# bgez        $s5, . + 4 + (0x4 << 2)
	.word	0x32AF003F	# andi        $t7, $s5, 0x3F
	.word	0x11E00002	# beqz        $t7, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x25EFFFC0	# addiu       $t7, $t7, -0x40
	.word	0x01E4082A	# slt         $at, $t7, $a0
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x24A50001	# addiu       $a1, $a1, 0x1
	.word	0x0005A980	# sll         $s5, $a1, 6
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342121D0	# ori         $at, $at, 0x21D0
	.word	0x03A17021	# addu        $t6, $sp, $at
	.word	0x0015C040	# sll         $t8, $s5, 1
	.word	0x030E1821	# addu        $v1, $t8, $t6
	.word	0x3C0FFFFF	# lui         $t7, 0xFFFF
	.word	0x01E37821	# addu        $t7, $t7, $v1
	.word	0x3C19FFFF	# lui         $t9, 0xFFFF
	.word	0x95EFDFF6	# lhu         $t7, -0x200A($t7)
	.word	0x0323C821	# addu        $t9, $t9, $v1
	.word	0x9739DFF4	# lhu         $t9, -0x200C($t9)
	.word	0x000FC400	# sll         $t8, $t7, 16
	.word	0x26940001	# addiu       $s4, $s4, 0x1
	.word	0x03387025	# or          $t6, $t9, $t8
	.word	0xAC4E0040	# sw          $t6, 0x40($v0)
	.word	0x26B50002	# addiu       $s5, $s5, 0x2
	.word	0x1696FFE5	# bne         $s4, $s6, . + 4 + (-0x1B << 2)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0x1000001B	# b           . + 4 + (0x1B << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x00161040	# sll         $v0, $s6, 1
	.word	0x18400017	# blez        $v0, . + 4 + (0x17 << 2)
	.word	0x0000A021	# addu        $s4, $zero, $zero
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342121D0	# ori         $at, $at, 0x21D0
	.word	0x03A11821	# addu        $v1, $sp, $at
	.word	0x3C19FFFF	# lui         $t9, 0xFFFF
	.word	0x0323C821	# addu        $t9, $t9, $v1
	.word	0x9739DFF6	# lhu         $t9, -0x200A($t9)
	.word	0x3C0FFFFF	# lui         $t7, 0xFFFF
	.word	0x0019C400	# sll         $t8, $t9, 16
	.word	0x01E37821	# addu        $t7, $t7, $v1
	.word	0x95EFDFF4	# lhu         $t7, -0x200C($t7)
	.word	0x24630004	# addiu       $v1, $v1, 0x4
	.word	0x01F87025	# or          $t6, $t7, $t8
	.word	0x06810002	# bgez        $s4, . + 4 + (0x2 << 2)
	.word	0x02800821	# addu        $at, $s4, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x0001C843	# sra         $t9, $at, 1
	.word	0x00197880	# sll         $t7, $t9, 2
	.word	0x26940002	# addiu       $s4, $s4, 0x2
	.word	0x024FC021	# addu        $t8, $s2, $t7
	.word	0x0282082A	# slt         $at, $s4, $v0
	.word	0x1420FFEE	# bnez        $at, . + 4 + (-0x12 << 2)
	.word	0xAF0E0040	# sw          $t6, 0x40($t8)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF005C	# lw          $ra, 0x5C($sp)
	.word	0x3C010001	# lui         $at, 0x1
	.word	0x342121D0	# ori         $at, $at, 0x21D0
	.word	0x8FB00038	# lw          $s0, 0x38($sp)
	.word	0x8FB1003C	# lw          $s1, 0x3C($sp)
	.word	0x8FB20040	# lw          $s2, 0x40($sp)
	.word	0x8FB30044	# lw          $s3, 0x44($sp)
	.word	0x8FB40048	# lw          $s4, 0x48($sp)
	.word	0x8FB5004C	# lw          $s5, 0x4C($sp)
	.word	0x8FB60050	# lw          $s6, 0x50($sp)
	.word	0x8FB70054	# lw          $s7, 0x54($sp)
	.word	0x8FBE0058	# lw          $fp, 0x58($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x03A1E821	# addu        $sp, $sp, $at
	.end	kanji_render_string
	.set	reorder
