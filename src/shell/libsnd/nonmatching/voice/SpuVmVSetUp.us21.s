/*
 * SpuVmVSetUp: NON_MATCHING in src/shell/libsnd/voice.c; its words as the ROM has them (us21).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SpuVmVSetUp 2
SpuVmVSetUp:
	.frame	$sp, 0, $31
	.word	0x00042400	# sll         $a0, $a0, 16
	.word	0x00042403	# sra         $a0, $a0, 16
	.word	0x00052C00	# sll         $a1, $a1, 16
	.word	0x1C80000F	# bgtz        $a0, . + 4 + (0xF << 2)
	.word	0x00052C03	# sra         $a1, $a1, 16
	.word	0x0480000D	# bltz        $a0, . + 4 + (0xD << 2)
	.word	0x00000000	# nop
	.word	0x3C0E800E	# lui         $t6, 0x800E
	.word	0x01C47021	# addu        $t6, $t6, $a0
	.word	0x91CEEDB2	# lbu         $t6, -0x124E($t6)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x15C10007	# bne         $t6, $at, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x85EF95F0	# lh          $t7, -0x6A10($t7)
	.word	0x00000000	# nop
	.word	0x00AF082A	# slt         $at, $a1, $t7
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x0004C080	# sll         $t8, $a0, 2
	.word	0x03E00008	# jr          $ra
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x0004C080	# sll         $t8, $a0, 2
	.word	0x3C19800E	# lui         $t9, 0x800E
	.word	0x0338C821	# addu        $t9, $t9, $t8
	.word	0x8F39EDF8	# lw          $t9, -0x1208($t9)
	.word	0x00044080	# sll         $t0, $a0, 2
	.word	0x3C09800E	# lui         $t1, 0x800E
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x01284821	# addu        $t1, $t1, $t0
	.word	0x8D29EDFC	# lw          $t1, -0x1204($t1)
	.word	0x00045080	# sll         $t2, $a0, 2
	.word	0x3C0B800E	# lui         $t3, 0x800E
	.word	0xAC399EF8	# sw          $t9, -0x6108($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x016A5821	# addu        $t3, $t3, $t2
	.word	0x8D6BEE00	# lw          $t3, -0x1200($t3)
	.word	0xAC299EFC	# sw          $t1, -0x6104($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0xAC2B9F00	# sw          $t3, -0x6100($at)
	.word	0x8D8C9EFC	# lw          $t4, -0x6104($t4)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x00056900	# sll         $t5, $a1, 4
	.word	0xA024EDD9	# sb          $a0, -0x1227($at)
	.word	0xA025EDDE	# sb          $a1, -0x1222($at)
	.word	0x018D7021	# addu        $t6, $t4, $t5
	.word	0x8DCF0008	# lw          $t7, 0x8($t6)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0xA02FEDDF	# sb          $t7, -0x1221($at)
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	SpuVmVSetUp
	.set	reorder
