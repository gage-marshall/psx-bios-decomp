/*
 * cmd_help: NON_MATCHING in src/dtlh2000/rom/monitor.c; its words as the ROM has them (dtlh2000).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cmd_help 2
cmd_help:
	.frame	$sp, 0, $31
	.word	0x27BDFFD0	# addiu       $sp, $sp, -0x30
	.word	0xAFB40028	# sw          $s4, 0x28($sp)
	.word	0xAFB20020	# sw          $s2, 0x20($sp)
	.word	0xAFB30024	# sw          $s3, 0x24($sp)
	.word	0xAFB1001C	# sw          $s1, 0x1C($sp)
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0x3C11BFC1	# lui         $s1, 0xBFC1
	.word	0x3C13BFC1	# lui         $s3, 0xBFC1
	.word	0x3C12BFC1	# lui         $s2, 0xBFC1
	.word	0x3C14BFC1	# lui         $s4, 0xBFC1
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	.word	0xAFA40030	# sw          $a0, 0x30($sp)
	.word	0x26942BE4	# addiu       $s4, $s4, 0x2BE4
	.word	0x26522BC0	# addiu       $s2, $s2, 0x2BC0
	.word	0x26732BE0	# addiu       $s3, $s3, 0x2BE0
	.word	0x263123E0	# addiu       $s1, $s1, 0x23E0
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x1200000B	# beqz        $s0, . + 4 + (0xB << 2)
	.word	0x24010014	# addiu       $at, $zero, 0x14
	.word	0x0201001A	# div         $zero, $s0, $at
	.word	0x00007010	# mfhi        $t6
	.word	0x15C00007	# bnez        $t6, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	jal	printf
	.word	0x02402021	# addu        $a0, $s2, $zero
	jal	B_getchar
	.word	0x00000000	# nop
	jal	printf
	.word	0x02602021	# addu        $a0, $s3, $zero
	.word	0x8E250000	# lw          $a1, 0x0($s1)
	jal	printf
	.word	0x02802021	# addu        $a0, $s4, $zero
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2A010027	# slti        $at, $s0, 0x27
	.word	0x1420FFEE	# bnez        $at, . + 4 + (-0x12 << 2)
	.word	0x26310004	# addiu       $s1, $s1, 0x4
	.word	0x24010014	# addiu       $at, $zero, 0x14
	.word	0x0201001A	# div         $zero, $s0, $at
	.word	0x00007810	# mfhi        $t7
	.word	0x29E10011	# slti        $at, $t7, 0x11
	.word	0x14200009	# bnez        $at, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	jal	printf
	.word	0x24842BE8	# addiu       $a0, $a0, 0x2BE8
	jal	B_getchar
	.word	0x00000000	# nop
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	jal	printf
	.word	0x24842C08	# addiu       $a0, $a0, 0x2C08
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	jal	printf
	.word	0x24842C0C	# addiu       $a0, $a0, 0x2C0C
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	jal	printf
	.word	0x24842C1C	# addiu       $a0, $a0, 0x2C1C
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	jal	printf
	.word	0x24842C4C	# addiu       $a0, $a0, 0x2C4C
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	jal	printf
	.word	0x24842C70	# addiu       $a0, $a0, 0x2C70
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x8FB1001C	# lw          $s1, 0x1C($sp)
	.word	0x8FB20020	# lw          $s2, 0x20($sp)
	.word	0x8FB30024	# lw          $s3, 0x24($sp)
	.word	0x8FB40028	# lw          $s4, 0x28($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0030	# addiu       $sp, $sp, 0x30
	.end	cmd_help
	.set	reorder
