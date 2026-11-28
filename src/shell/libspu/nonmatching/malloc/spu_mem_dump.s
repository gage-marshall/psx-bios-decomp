/*
 * spu_mem_dump: NON_MATCHING in src/shell/libspu/malloc.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	spu_mem_dump 2
spu_mem_dump:
	.frame	$sp, 0, $31
	.word	0x27BDFFC8	# addiu       $sp, $sp, -0x38
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	jal	spu_mem_compact
	.word	0xAFB10018	# sw          $s1, 0x18($sp)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE9C34	# lw          $t6, -0x63CC($t6)
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x05C00027	# bltz        $t6, . + 4 + (0x27 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0xAFB0002C	# sw          $s0, 0x2C($sp)
	.word	0x3C10800E	# lui         $s0, 0x800E
	.word	0xAFB20028	# sw          $s2, 0x28($sp)
	.word	0x3C128008	# lui         $s2, 0x8008
	.word	0xAFB30024	# sw          $s3, 0x24($sp)
	.word	0x8E10EE84	# lw          $s0, -0x117C($s0)
	.word	0x3C134000	# lui         $s3, 0x4000
	.word	0x26529C3C	# addiu       $s2, $s2, -0x63C4
	.word	0x8E060000	# lw          $a2, 0x0($s0)
	.word	0x8E070004	# lw          $a3, 0x4($s0)
	.word	0x02402021	# addu        $a0, $s2, $zero
	jal	func_8005A950
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x3C0F800E	# lui         $t7, 0x800E
	.word	0x8DEFEE84	# lw          $t7, -0x117C($t7)
	.word	0x0011C0C0	# sll         $t8, $s1, 3
	.word	0x01F88021	# addu        $s0, $t7, $t8
	.word	0x8E190000	# lw          $t9, 0x0($s0)
	.word	0x00000000	# nop
	.word	0x03334024	# and         $t0, $t9, $s3
	.word	0x11000006	# beqz        $t0, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x8FB0002C	# lw          $s0, 0x2C($sp)
	.word	0x8FB20028	# lw          $s2, 0x28($sp)
	.word	0x8FB30024	# lw          $s3, 0x24($sp)
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D299C34	# lw          $t1, -0x63CC($t1)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x0131082A	# slt         $at, $t1, $s1
	.word	0x1020FFE8	# beqz        $at, . + 4 + (-0x18 << 2)
	.word	0x26100008	# addiu       $s0, $s0, 0x8
	.word	0x8FB0002C	# lw          $s0, 0x2C($sp)
	.word	0x8FB20028	# lw          $s2, 0x28($sp)
	.word	0x8FB30024	# lw          $s3, 0x24($sp)
	.word	0x00000000	# nop
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x8FB10018	# lw          $s1, 0x18($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0038	# addiu       $sp, $sp, 0x38
	.word	0x00000000	# nop
	.end	spu_mem_dump
	.set	reorder
