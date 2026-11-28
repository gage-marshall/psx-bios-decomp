/*
 * tim_parse_header: NON_MATCHING in src/shell/kanji.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	tim_parse_header 2
tim_parse_header:
	.frame	$sp, 0, $31
	.word	0x8C8E0000	# lw          $t6, 0x0($a0)
	.word	0x00000000	# nop
	.word	0xACAE0000	# sw          $t6, 0x0($a1)
	.word	0x8CAF0000	# lw          $t7, 0x0($a1)
	.word	0x00000000	# nop
	.word	0x000FC0C2	# srl         $t8, $t7, 3
	.word	0x33190001	# andi        $t9, $t8, 0x1
	.word	0x1320002B	# beqz        $t9, . + 4 + (0x2B << 2)
	.word	0x00000000	# nop
	.word	0x8C8B0008	# lw          $t3, 0x8($a0)
	.word	0x8C880004	# lw          $t0, 0x4($a0)
	.word	0x316CFFFF	# andi        $t4, $t3, 0xFFFF
	.word	0xA4AC0010	# sh          $t4, 0x10($a1)
	.word	0x8C8D0008	# lw          $t5, 0x8($a0)
	.word	0x00084882	# srl         $t1, $t0, 2
	.word	0x000D7402	# srl         $t6, $t5, 16
	.word	0x31CFFFFF	# andi        $t7, $t6, 0xFFFF
	.word	0xA4AF0012	# sh          $t7, 0x12($a1)
	.word	0x8C98000C	# lw          $t8, 0xC($a0)
	.word	0x24840004	# addiu       $a0, $a0, 0x4
	.word	0x3319FFFF	# andi        $t9, $t8, 0xFFFF
	.word	0x00095080	# sll         $t2, $t1, 2
	.word	0xA4B90014	# sh          $t9, 0x14($a1)
	.word	0x8C880008	# lw          $t0, 0x8($a0)
	.word	0x008A1021	# addu        $v0, $a0, $t2
	.word	0x24840004	# addiu       $a0, $a0, 0x4
	.word	0x24840004	# addiu       $a0, $a0, 0x4
	.word	0x00084C02	# srl         $t1, $t0, 16
	.word	0x312AFFFF	# andi        $t2, $t1, 0xFFFF
	.word	0x24840004	# addiu       $a0, $a0, 0x4
	.word	0xA4AA0016	# sh          $t2, 0x16($a1)
	.word	0xACA40018	# sw          $a0, 0x18($a1)
	.word	0x8C4B0004	# lw          $t3, 0x4($v0)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0x316CFFFF	# andi        $t4, $t3, 0xFFFF
	.word	0xA4AC0004	# sh          $t4, 0x4($a1)
	.word	0x8C4D0000	# lw          $t5, 0x0($v0)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0x000D7402	# srl         $t6, $t5, 16
	.word	0x31CFFFFF	# andi        $t7, $t6, 0xFFFF
	.word	0xA4AF0006	# sh          $t7, 0x6($a1)
	.word	0x8C580000	# lw          $t8, 0x0($v0)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0x3319FFFF	# andi        $t9, $t8, 0xFFFF
	.word	0xA4B90008	# sh          $t9, 0x8($a1)
	.word	0x8C48FFFC	# lw          $t0, -0x4($v0)
	.word	0xACA2000C	# sw          $v0, 0xC($a1)
	.word	0x00084C02	# srl         $t1, $t0, 16
	.word	0x312AFFFF	# andi        $t2, $t1, 0xFFFF
	.word	0x03E00008	# jr          $ra
	.word	0xA4AA000A	# sh          $t2, 0xA($a1)
	.word	0x8C8B0008	# lw          $t3, 0x8($a0)
	.word	0x24840004	# addiu       $a0, $a0, 0x4
	.word	0x316CFFFF	# andi        $t4, $t3, 0xFFFF
	.word	0xA4AC0004	# sh          $t4, 0x4($a1)
	.word	0x8C8D0004	# lw          $t5, 0x4($a0)
	.word	0x24840004	# addiu       $a0, $a0, 0x4
	.word	0x000D7402	# srl         $t6, $t5, 16
	.word	0x31CFFFFF	# andi        $t7, $t6, 0xFFFF
	.word	0xA4AF0006	# sh          $t7, 0x6($a1)
	.word	0x8C980004	# lw          $t8, 0x4($a0)
	.word	0x24840004	# addiu       $a0, $a0, 0x4
	.word	0x3319FFFF	# andi        $t9, $t8, 0xFFFF
	.word	0xA4B90008	# sh          $t9, 0x8($a1)
	.word	0x8C880000	# lw          $t0, 0x0($a0)
	.word	0x24840004	# addiu       $a0, $a0, 0x4
	.word	0x00084C02	# srl         $t1, $t0, 16
	.word	0x312AFFFF	# andi        $t2, $t1, 0xFFFF
	.word	0xA4AA000A	# sh          $t2, 0xA($a1)
	.word	0xACA4000C	# sw          $a0, 0xC($a1)
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.end	tim_parse_header
	.set	reorder
