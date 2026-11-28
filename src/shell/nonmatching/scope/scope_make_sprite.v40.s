/*
 * scope_make_sprite: NON_MATCHING in src/shell/scope.c; its words as the ROM has them (v40).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	scope_make_sprite 2
scope_make_sprite:
	.frame	$sp, 0, $31
	.word	0x27BDFF98	# addiu       $sp, $sp, -0x68
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0xAFA5006C	# sw          $a1, 0x6C($sp)
	.word	0x84890012	# lh          $t1, 0x12($a0)
	.word	0x84870010	# lh          $a3, 0x10($a0)
	.word	0x24860014	# addiu       $a2, $a0, 0x14
	.word	0x19200010	# blez        $t1, . + 4 + (0x10 << 2)
	.word	0x00004021	# addu        $t0, $zero, $zero
	.word	0x18E0000A	# blez        $a3, . + 4 + (0xA << 2)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x94C20000	# lhu         $v0, 0x0($a2)
	.word	0x00000000	# nop
	.word	0x10400003	# beqz        $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x344E8000	# ori         $t6, $v0, 0x8000
	.word	0xA4CE0000	# sh          $t6, 0x0($a2)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x1467FFF8	# bne         $v1, $a3, . + 4 + (-0x8 << 2)
	.word	0x24C60002	# addiu       $a2, $a2, 0x2
	.word	0x25080001	# addiu       $t0, $t0, 0x1
	.word	0x0109082A	# slt         $at, $t0, $t1
	.word	0x1420FFF2	# bnez        $at, . + 4 + (-0xE << 2)
	.word	0x00000000	# nop
	.word	0x27A50038	# addiu       $a1, $sp, 0x38
	jal	tim_upload_to_vram
	.word	0x27A60054	# addiu       $a2, $sp, 0x54
	.word	0x10400007	# beqz        $v0, . + 4 + (0x7 << 2)
	.word	0x8FA40038	# lw          $a0, 0x38($sp)
	.word	0x3C048008	# lui         $a0, 0x8008
	jal	printf
	.word	0x24849844	# addiu       $a0, $a0, -0x67BC
	.word	0x10000016	# b           . + 4 + (0x16 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x8FA40038	# lw          $a0, 0x38($sp)
	.word	0x87A6003C	# lh          $a2, 0x3C($sp)
	.word	0x87A7003E	# lh          $a3, 0x3E($sp)
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	jal	GetTPage
	.word	0x30840007	# andi        $a0, $a0, 0x7
	.word	0x8FA4006C	# lw          $a0, 0x6C($sp)
	.word	0xA7A20054	# sh          $v0, 0x54($sp)
	.word	0x27A50038	# addiu       $a1, $sp, 0x38
	.word	0x27A60054	# addiu       $a2, $sp, 0x54
	jal	spr_init_from_image
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x8FA4006C	# lw          $a0, 0x6C($sp)
	jal	spr_set_shade_tex
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x8FA4006C	# lw          $a0, 0x6C($sp)
	.word	0x97A50040	# lhu         $a1, 0x40($sp)
	.word	0x97A60042	# lhu         $a2, 0x42($sp)
	jal	spr_set_size
	.word	0x00000000	# nop
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0068	# addiu       $sp, $sp, 0x68
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	scope_make_sprite
	.set	reorder
