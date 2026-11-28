/*
 * _mcrd_vsync: NON_MATCHING in src/shell/libmcrd/mcrd.c; its words as the ROM has them (v45).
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
	.word	0x3C02800C	# lui         $v0, 0x800C
	.word	0x8C42AB48	# lw          $v0, -0x54B8($v0)
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC2EAB10	# sw          $t6, -0x54F0($at)
	.word	0x3C0F800C	# lui         $t7, 0x800C
	.word	0x8DEFAB08	# lw          $t7, -0x54F8($t7)
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0x3C18800C	# lui         $t8, 0x800C
	.word	0xAC2FAB50	# sw          $t7, -0x54B0($at)
	.word	0x8F18AB0C	# lw          $t8, -0x54F4($t8)
	.word	0x00000000	# nop
	.word	0xAC38AB54	# sw          $t8, -0x54AC($at)
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC20AB08	# sw          $zero, -0x54F8($at)
	.word	0x10400007	# beqz        $v0, . + 4 + (0x7 << 2)
	.word	0xAC20AB0C	# sw          $zero, -0x54F4($at)
	.word	0x3C04800C	# lui         $a0, 0x800C
	.word	0x8C84AB50	# lw          $a0, -0x54B0($a0)
	.word	0x3C05800C	# lui         $a1, 0x800C
	.word	0x8CA5AB54	# lw          $a1, -0x54AC($a1)
	.word	0x0040F809	# jalr        $v0
	.word	0x00000000	# nop
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	_mcrd_vsync
	.set	reorder
