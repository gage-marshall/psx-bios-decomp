/*
 * gfx_copy_packet_chain: NON_MATCHING in src/shell/framequeue.c; its words as the ROM has them (v45).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	gfx_copy_packet_chain 2
gfx_copy_packet_chain:
	.frame	$sp, 0, $31
	.word	0x27BDFFF8	# addiu       $sp, $sp, -0x8
	.word	0xAFB00004	# sw          $s0, 0x4($sp)
	.word	0x3C1000FF	# lui         $s0, 0xFF
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x00801821	# addu        $v1, $a0, $zero
	.word	0x3610FFFF	# ori         $s0, $s0, 0xFFFF
	.word	0x00A03021	# addu        $a2, $a1, $zero
	.word	0x8C670000	# lw          $a3, 0x0($v1)
	.word	0x00000000	# nop
	.word	0x00073E02	# srl         $a3, $a3, 24
	.word	0x00477021	# addu        $t6, $v0, $a3
	.word	0x2DC14000	# sltiu       $at, $t6, 0x4000
	.word	0x10200033	# beqz        $at, . + 4 + (0x33 << 2)
	.word	0x00000000	# nop
	.word	0x00027880	# sll         $t7, $v0, 2
	.word	0x00AF4021	# addu        $t0, $a1, $t7
	.word	0x01003021	# addu        $a2, $t0, $zero
	.word	0x8CC90000	# lw          $t1, 0x0($a2)
	.word	0x25080004	# addiu       $t0, $t0, 0x4
	.word	0x0009C602	# srl         $t8, $t1, 24
	.word	0x00F8C826	# xor         $t9, $a3, $t8
	.word	0x00197600	# sll         $t6, $t9, 24
	.word	0x01C97826	# xor         $t7, $t6, $t1
	.word	0xACCF0000	# sw          $t7, 0x0($a2)
	.word	0x8C640000	# lw          $a0, 0x0($v1)
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x00043E02	# srl         $a3, $a0, 24
	.word	0x10E00014	# beqz        $a3, . + 4 + (0x14 << 2)
	.word	0x0004CA00	# sll         $t9, $a0, 8
	.word	0x00E05021	# addu        $t2, $a3, $zero
	.word	0x01404821	# addu        $t1, $t2, $zero
	.word	0x01206821	# addu        $t5, $t1, $zero
	.word	0x246B0004	# addiu       $t3, $v1, 0x4
	.word	0x01006021	# addu        $t4, $t0, $zero
	.word	0x11A0000B	# beqz        $t5, . + 4 + (0xB << 2)
	.word	0x2529FFFF	# addiu       $t1, $t1, -0x1
	.word	0x8D780000	# lw          $t8, 0x0($t3)
	.word	0x01206821	# addu        $t5, $t1, $zero
	.word	0x2529FFFF	# addiu       $t1, $t1, -0x1
	.word	0x256B0004	# addiu       $t3, $t3, 0x4
	.word	0x258C0004	# addiu       $t4, $t4, 0x4
	.word	0x15A0FFFA	# bnez        $t5, . + 4 + (-0x6 << 2)
	.word	0xAD98FFFC	# sw          $t8, -0x4($t4)
	.word	0x8C640000	# lw          $a0, 0x0($v1)
	.word	0x00000000	# nop
	.word	0x00045602	# srl         $t2, $a0, 24
	.word	0x004A1021	# addu        $v0, $v0, $t2
	.word	0x0004CA00	# sll         $t9, $a0, 8
	.word	0x00197202	# srl         $t6, $t9, 8
	.word	0x120E000E	# beq         $s0, $t6, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x8CC90000	# lw          $t1, 0x0($a2)
	.word	0x00027880	# sll         $t7, $v0, 2
	.word	0x00AFC021	# addu        $t8, $a1, $t7
	.word	0x0309C826	# xor         $t9, $t8, $t1
	.word	0x00197200	# sll         $t6, $t9, 8
	.word	0x000E7A02	# srl         $t7, $t6, 8
	.word	0x01E9C026	# xor         $t8, $t7, $t1
	.word	0xACD80000	# sw          $t8, 0x0($a2)
	.word	0x8C630000	# lw          $v1, 0x0($v1)
	.word	0x00000000	# nop
	.word	0x00031A00	# sll         $v1, $v1, 8
	.word	0x1000FFC8	# b           . + 4 + (-0x38 << 2)
	.word	0x00031A02	# srl         $v1, $v1, 8
	.word	0x8CD90000	# lw          $t9, 0x0($a2)
	.word	0x3C01FF00	# lui         $at, 0xFF00
	.word	0x03217024	# and         $t6, $t9, $at
	.word	0x020E7825	# or          $t7, $s0, $t6
	.word	0xACCF0000	# sw          $t7, 0x0($a2)
	.word	0x8FB00004	# lw          $s0, 0x4($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0008	# addiu       $sp, $sp, 0x8
	.end	gfx_copy_packet_chain
	.set	reorder
