/*
 * cmd_help2: NON_MATCHING in src/dtlh2000/rom/monitor.c; its words as the ROM has them (dtlh2000).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cmd_help2 2
cmd_help2:
	.frame	$sp, 0, $31
	.word	0x27BDFFD8	# addiu       $sp, $sp, -0x28
	.word	0xAFB20020	# sw          $s2, 0x20($sp)
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0xAFB1001C	# sw          $s1, 0x1C($sp)
	.word	0x3C11BFC1	# lui         $s1, 0xBFC1
	.word	0x3C10BFC1	# lui         $s0, 0xBFC1
	.word	0x3C12BFC1	# lui         $s2, 0xBFC1
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFA40028	# sw          $a0, 0x28($sp)
	.word	0x26522A94	# addiu       $s2, $s2, 0x2A94
	.word	0x26102A70	# addiu       $s0, $s0, 0x2A70
	.word	0x26312C88	# addiu       $s1, $s1, 0x2C88
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8E050000	# lw          $a1, 0x0($s0)
	jal	printf
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x26100004	# addiu       $s0, $s0, 0x4
	.word	0x0212082B	# sltu        $at, $s0, $s2
	.word	0x1420FFFA	# bnez        $at, . + 4 + (-0x6 << 2)
	.word	0x00000000	# nop
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x8FB1001C	# lw          $s1, 0x1C($sp)
	.word	0x8FB20020	# lw          $s2, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0028	# addiu       $sp, $sp, 0x28
	.end	cmd_help2
	.set	reorder
