/*
 * spu_write_block: NON_MATCHING in src/shell/libspu/spu.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	spu_write_block 2
spu_write_block:
	.frame	$sp, 0, $31
	.word	0x27BDFFE0	# addiu       $sp, $sp, -0x20
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C6397E0	# lw          $v1, -0x6820($v1)
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0xAFA40020	# sw          $a0, 0x20($sp)
	.word	0xAFA50024	# sw          $a1, 0x24($sp)
	.word	0x946601AE	# lhu         $a2, 0x1AE($v1)
	.word	0x946201AA	# lhu         $v0, 0x1AA($v1)
	.word	0x30C607FF	# andi        $a2, $a2, 0x7FF
	.word	0x3042FFCF	# andi        $v0, $v0, 0xFFCF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0xA46201AA	# sh          $v0, 0x1AA($v1)
	.word	0x946E01AE	# lhu         $t6, 0x1AE($v1)
	.word	0x30C6FFFF	# andi        $a2, $a2, 0xFFFF
	.word	0x31CF07FF	# andi        $t7, $t6, 0x7FF
	.word	0x14CF0004	# bne         $a2, $t7, . + 4 + (0x4 << 2)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x10000013	# b           . + 4 + (0x13 << 2)
	.word	0xAC27EE60	# sw          $a3, -0x11A0($at)
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0x28E11389	# slti        $at, $a3, 0x1389
	.word	0x14200009	# bnez        $at, . + 4 + (0x9 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0xAC27EE60	# sw          $a3, -0x11A0($at)
	.word	0x24A59844	# addiu       $a1, $a1, -0x67BC
	jal	func_8005A950
	.word	0x24849830	# addiu       $a0, $a0, -0x67D0
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x8FA40020	# lw          $a0, 0x20($sp)
	.word	0x947801AE	# lhu         $t8, 0x1AE($v1)
	.word	0x00000000	# nop
	.word	0x331907FF	# andi        $t9, $t8, 0x7FF
	.word	0x14D9FFF0	# bne         $a2, $t9, . + 4 + (-0x10 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xAC27EE60	# sw          $a3, -0x11A0($at)
	.word	0x8FA40020	# lw          $a0, 0x20($sp)
	.word	0x8FA50024	# lw          $a1, 0x24($sp)
	jal	_spu_write
	.word	0x00000000	# nop
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x8FA20024	# lw          $v0, 0x24($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0020	# addiu       $sp, $sp, 0x20
	.end	spu_write_block
	.set	reorder
