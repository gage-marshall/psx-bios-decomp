/*
 * snd_vm_collect_tones: NON_MATCHING in src/scph1000/shell/libsnd/voice.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	snd_vm_collect_tones 2
snd_vm_collect_tones:
	.frame	$sp, 0, $31
	.word	0x3C068010	# lui         $a2, 0x8010
	.word	0x80C6BAD4	# lb          $a2, -0x452C($a2)
	.word	0x00804821	# addu        $t1, $a0, $zero
	.word	0x00A04021	# addu        $t0, $a1, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x18C00022	# blez        $a2, . + 4 + (0x22 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C048010	# lui         $a0, 0x8010
	.word	0x8084BACF	# lb          $a0, -0x4531($a0)
	.word	0x3C078010	# lui         $a3, 0x8010
	.word	0x80E7BACA	# lb          $a3, -0x4536($a3)
	.word	0x00042100	# sll         $a0, $a0, 4
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCECD10	# lw          $t6, -0x32F0($t6)
	.word	0x00827821	# addu        $t7, $a0, $v0
	.word	0x000FC140	# sll         $t8, $t7, 5
	.word	0x01D82821	# addu        $a1, $t6, $t8
	.word	0x90B90006	# lbu         $t9, 0x6($a1)
	.word	0x00000000	# nop
	.word	0x00F9082B	# sltu        $at, $a3, $t9
	.word	0x1420000D	# bnez        $at, . + 4 + (0xD << 2)
	.word	0x00000000	# nop
	.word	0x90AA0007	# lbu         $t2, 0x7($a1)
	.word	0x00000000	# nop
	.word	0x0147082B	# sltu        $at, $t2, $a3
	.word	0x14200008	# bnez        $at, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x84AB0016	# lh          $t3, 0x16($a1)
	.word	0x01036021	# addu        $t4, $t0, $v1
	.word	0x01236821	# addu        $t5, $t1, $v1
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0xA18B0000	# sb          $t3, 0x0($t4)
	.word	0xA1A20000	# sb          $v0, 0x0($t5)
	.word	0x306300FF	# andi        $v1, $v1, 0xFF
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x00021600	# sll         $v0, $v0, 24
	.word	0x00021603	# sra         $v0, $v0, 24
	.word	0x0046082A	# slt         $at, $v0, $a2
	.word	0x1420FFE5	# bnez        $at, . + 4 + (-0x1B << 2)
	.word	0x00000000	# nop
	.word	0x03E00008	# jr          $ra
	.word	0x00601021	# addu        $v0, $v1, $zero
	.end	snd_vm_collect_tones
	.set	reorder
