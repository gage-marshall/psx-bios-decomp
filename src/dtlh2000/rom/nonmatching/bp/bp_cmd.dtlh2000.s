/*
 * bp_cmd: NON_MATCHING in src/dtlh2000/rom/bp.c; its words as the ROM has them (dtlh2000).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	bp_cmd 2
bp_cmd:
	.frame	$sp, 0, $31
	.word	0x27BDFFC8	# addiu       $sp, $sp, -0x38
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0xAFB20018	# sw          $s2, 0x18($sp)
	.word	0xAFB10014	# sw          $s1, 0x14($sp)
	.word	0x8C910000	# lw          $s1, 0x0($a0)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x16210019	# bne         $s1, $at, . + 4 + (0x19 << 2)
	.word	0x2631FFFF	# addiu       $s1, $s1, -0x1
	.word	0xAFB00028	# sw          $s0, 0x28($sp)
	.word	0xAFB30024	# sw          $s3, 0x24($sp)
	.word	0x3C10A001	# lui         $s0, 0xA001
	.word	0x3C11BFC1	# lui         $s1, 0xBFC1
	.word	0x26314C20	# addiu       $s1, $s1, 0x4C20
	.word	0x2610B650	# addiu       $s0, $s0, -0x49B0
	.word	0x2413000A	# addiu       $s3, $zero, 0xA
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x8E0E0000	# lw          $t6, 0x0($s0)
	.word	0x00000000	# nop
	.word	0x11C00005	# beqz        $t6, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x8E06000C	# lw          $a2, 0xC($s0)
	.word	0x02202021	# addu        $a0, $s1, $zero
	jal	printf
	.word	0x02402821	# addu        $a1, $s2, $zero
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x1653FFF6	# bne         $s2, $s3, . + 4 + (-0xA << 2)
	.word	0x26100010	# addiu       $s0, $s0, 0x10
	.word	0x8FB00028	# lw          $s0, 0x28($sp)
	.word	0x8FB30024	# lw          $s3, 0x24($sp)
	.word	0x1000000F	# b           . + 4 + (0xF << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x2631FFFF	# addiu       $s1, $s1, -0x1
	.word	0x1A20000B	# blez        $s1, . + 4 + (0xB << 2)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0xAFB00028	# sw          $s0, 0x28($sp)
	.word	0x00808021	# addu        $s0, $a0, $zero
	.word	0x8E040014	# lw          $a0, 0x14($s0)
	jal	new_bp
	.word	0x24050004	# addiu       $a1, $zero, 0x4
	.word	0x2631FFFF	# addiu       $s1, $s1, -0x1
	.word	0x1E20FFFB	# bgtz        $s1, . + 4 + (-0x5 << 2)
	.word	0x26100008	# addiu       $s0, $s0, 0x8
	.word	0x8FB00028	# lw          $s0, 0x28($sp)
	.word	0x00000000	# nop
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x8FB10014	# lw          $s1, 0x14($sp)
	.word	0x8FB20018	# lw          $s2, 0x18($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0038	# addiu       $sp, $sp, 0x38
	.end	bp_cmd
	.set	reorder
