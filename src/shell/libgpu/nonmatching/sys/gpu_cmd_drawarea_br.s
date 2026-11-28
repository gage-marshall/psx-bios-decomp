/*
 * gpu_cmd_drawarea_br: NON_MATCHING in src/shell/libgpu/sys.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	gpu_cmd_drawarea_br 2
gpu_cmd_drawarea_br:
	.frame	$sp, 0, $31
	.word	0x00042400	# sll         $a0, $a0, 16
	.word	0x00042403	# sra         $a0, $a0, 16
	.word	0x00052C00	# sll         $a1, $a1, 16
	.word	0x04810003	# bgez        $a0, . + 4 + (0x3 << 2)
	.word	0x00052C03	# sra         $a1, $a1, 16
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x28810400	# slti        $at, $a0, 0x400
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x00801021	# addu        $v0, $a0, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x240203FF	# addiu       $v0, $zero, 0x3FF
	.word	0x00801021	# addu        $v0, $a0, $zero
	.word	0x00022400	# sll         $a0, $v0, 16
	.word	0x00042403	# sra         $a0, $a0, 16
	.word	0x04A10005	# bgez        $a1, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C429294	# lw          $v0, -0x6D6C($v0)
	.word	0x10000016	# b           . + 4 + (0x16 << 2)
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8C429294	# lw          $v0, -0x6D6C($v0)
	.word	0x00000000	# nop
	.word	0x10400004	# beqz        $v0, . + 4 + (0x4 << 2)
	.word	0x240301FF	# addiu       $v1, $zero, 0x1FF
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x240303FF	# addiu       $v1, $zero, 0x3FF
	.word	0x240301FF	# addiu       $v1, $zero, 0x1FF
	.word	0x0065082A	# slt         $at, $v1, $a1
	.word	0x10200009	# beqz        $at, . + 4 + (0x9 << 2)
	.word	0x00A03021	# addu        $a2, $a1, $zero
	.word	0x10400004	# beqz        $v0, . + 4 + (0x4 << 2)
	.word	0x240301FF	# addiu       $v1, $zero, 0x1FF
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x240303FF	# addiu       $v1, $zero, 0x3FF
	.word	0x240301FF	# addiu       $v1, $zero, 0x1FF
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00603021	# addu        $a2, $v1, $zero
	.word	0x00A03021	# addu        $a2, $a1, $zero
	.word	0x00062C00	# sll         $a1, $a2, 16
	.word	0x00052C03	# sra         $a1, $a1, 16
	.word	0x10400009	# beqz        $v0, . + 4 + (0x9 << 2)
	.word	0x30A801FF	# andi        $t0, $a1, 0x1FF
	.word	0x30AE0FFF	# andi        $t6, $a1, 0xFFF
	.word	0x000E7B00	# sll         $t7, $t6, 12
	.word	0x3C01E400	# lui         $at, 0xE400
	.word	0x01E1C025	# or          $t8, $t7, $at
	.word	0x30990FFF	# andi        $t9, $a0, 0xFFF
	.word	0x03E00008	# jr          $ra
	.word	0x03191025	# or          $v0, $t8, $t9
	.word	0x30A801FF	# andi        $t0, $a1, 0x1FF
	.word	0x00084A80	# sll         $t1, $t0, 10
	.word	0x3C01E400	# lui         $at, 0xE400
	.word	0x01215025	# or          $t2, $t1, $at
	.word	0x308B03FF	# andi        $t3, $a0, 0x3FF
	.word	0x014B1025	# or          $v0, $t2, $t3
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	gpu_cmd_drawarea_br
	.set	reorder
