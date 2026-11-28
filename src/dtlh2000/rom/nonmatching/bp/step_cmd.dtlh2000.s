/*
 * step_cmd: NON_MATCHING in src/dtlh2000/rom/bp.c; its words as the ROM has them (dtlh2000).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	step_cmd 2
step_cmd:
	.frame	$sp, 0, $31
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x8C820000	# lw          $v0, 0x0($a0)
	.word	0x00000000	# nop
	.word	0x28410003	# slti        $at, $v0, 0x3
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x24010002	# addiu       $at, $zero, 0x2
	.word	0x10000014	# b           . + 4 + (0x14 << 2)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x24010002	# addiu       $at, $zero, 0x2
	.word	0x10410004	# beq         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0xAC259260	# sw          $a1, -0x6DA0($at)
	.word	0x8C850014	# lw          $a1, 0x14($a0)
	.word	0x00000000	# nop
	.word	0x18A00003	# blez        $a1, . + 4 + (0x3 << 2)
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0x10000006	# b           . + 4 + (0x6 << 2)
	.word	0xAC259260	# sw          $a1, -0x6DA0($at)
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0xAC259260	# sw          $a1, -0x6DA0($at)
	jal	bp_error
	.word	0x24844C4C	# addiu       $a0, $a0, 0x4C4C
	jal	do_step
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	step_cmd
	.set	reorder
