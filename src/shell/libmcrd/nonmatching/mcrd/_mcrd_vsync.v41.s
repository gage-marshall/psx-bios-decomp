/*
 * _mcrd_vsync: NON_MATCHING in src/shell/libmcrd/mcrd.c; its words as the ROM has them (v41).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	_mcrd_vsync 2
_mcrd_vsync:
	.frame	$sp, 0, $31
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	jal	gfx_set_capture_buf
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	_mcrd_steps_done
	.word	0x00000000	# nop
	.word	0x1440001F	# bnez        $v0, . + 4 + (0x1F << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	jal	_mcrd_run_step
	.word	0x00000000	# nop
	jal	_mcrd_steps_done
	.word	0x00000000	# nop
	.word	0x10400019	# beqz        $v0, . + 4 + (0x19 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C02800B	# lui         $v0, 0x800B
	.word	0x8C424E08	# lw          $v0, 0x4E08($v0)
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x3C01800B	# lui         $at, 0x800B
	.word	0xAC2E4DD0	# sw          $t6, 0x4DD0($at)
	.word	0x3C0F800B	# lui         $t7, 0x800B
	.word	0x8DEF4DC8	# lw          $t7, 0x4DC8($t7)
	.word	0x3C01800B	# lui         $at, 0x800B
	.word	0x3C18800B	# lui         $t8, 0x800B
	.word	0xAC2F4E10	# sw          $t7, 0x4E10($at)
	.word	0x8F184DCC	# lw          $t8, 0x4DCC($t8)
	.word	0x00000000	# nop
	.word	0xAC384E14	# sw          $t8, 0x4E14($at)
	.word	0x3C01800B	# lui         $at, 0x800B
	.word	0xAC204DC8	# sw          $zero, 0x4DC8($at)
	.word	0x10400007	# beqz        $v0, . + 4 + (0x7 << 2)
	.word	0xAC204DCC	# sw          $zero, 0x4DCC($at)
	.word	0x3C04800B	# lui         $a0, 0x800B
	.word	0x8C844E10	# lw          $a0, 0x4E10($a0)
	.word	0x3C05800B	# lui         $a1, 0x800B
	.word	0x8CA54E14	# lw          $a1, 0x4E14($a1)
	.word	0x0040F809	# jalr        $v0
	.word	0x00000000	# nop
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	_mcrd_vsync
	.set	reorder
