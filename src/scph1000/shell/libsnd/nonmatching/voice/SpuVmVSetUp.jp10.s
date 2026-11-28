/*
 * SpuVmVSetUp: NON_MATCHING in src/scph1000/shell/libsnd/voice.c; its words as the ROM has them (jp10).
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
	.word	0x3C0E8010	# lui         $t6, 0x8010
	.word	0x01C47021	# addu        $t6, $t6, $a0
	.word	0x91CEBAA2	# lbu         $t6, -0x455E($t6)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x15C10007	# bne         $t6, $at, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x85EFC4A0	# lh          $t7, -0x3B60($t7)
	.word	0x00000000	# nop
	.word	0x00AF082A	# slt         $at, $a1, $t7
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x03E00008	# jr          $ra
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x00041880	# sll         $v1, $a0, 2
	.word	0x3C188010	# lui         $t8, 0x8010
	.word	0x0303C021	# addu        $t8, $t8, $v1
	.word	0x8F18BAE8	# lw          $t8, -0x4518($t8)
	.word	0x3C198010	# lui         $t9, 0x8010
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x0323C821	# addu        $t9, $t9, $v1
	.word	0x8F39BAEC	# lw          $t9, -0x4514($t9)
	.word	0x3C088010	# lui         $t0, 0x8010
	.word	0xAC38CD08	# sw          $t8, -0x32F8($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x01034021	# addu        $t0, $t0, $v1
	.word	0x8D08BAF0	# lw          $t0, -0x4510($t0)
	.word	0xAC39CD0C	# sw          $t9, -0x32F4($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0xAC28CD10	# sw          $t0, -0x32F0($at)
	.word	0x8D29CD0C	# lw          $t1, -0x32F4($t1)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x00055100	# sll         $t2, $a1, 4
	.word	0xA024BAC9	# sb          $a0, -0x4537($at)
	.word	0xA025BACE	# sb          $a1, -0x4532($at)
	.word	0x012A5821	# addu        $t3, $t1, $t2
	.word	0x8D6C0008	# lw          $t4, 0x8($t3)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0xA02CBACF	# sb          $t4, -0x4531($at)
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	SpuVmVSetUp
	.set	reorder
