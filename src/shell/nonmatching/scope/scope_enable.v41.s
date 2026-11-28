/*
 * scope_enable: NON_MATCHING in src/shell/scope.c; its words as the ROM has them (v41).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	scope_enable 2
scope_enable:
	.frame	$sp, 0, $31
	.word	0x27BDFFD0	# addiu       $sp, $sp, -0x30
	.word	0x14800007	# bnez        $a0, . + 4 + (0x7 << 2)
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x3C018012	# lui         $at, 0x8012
	jal	sgfx_get_pattern
	.word	0xAC20EA04	# sw          $zero, -0x15FC($at)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x1000006F	# b           . + 4 + (0x6F << 2)
	.word	0xAC22EA20	# sw          $v0, -0x15E0($at)
	.word	0x3C048009	# lui         $a0, 0x8009
	.word	0x8C84AD40	# lw          $a0, -0x52C0($a0)
	jal	sgfx_start
	.word	0x00000000	# nop
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x3C018012	# lui         $at, 0x8012
	jal	scope_stop
	.word	0xAC2EEA04	# sw          $t6, -0x15FC($at)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC20EA0C	# sw          $zero, -0x15F4($at)
	.word	0x3C188012	# lui         $t8, 0x8012
	.word	0x8F18EA18	# lw          $t8, -0x15E8($t8)
	.word	0x3C01800B	# lui         $at, 0x800B
	.word	0x240F0001	# addiu       $t7, $zero, 0x1
	.word	0x1700004F	# bnez        $t8, . + 4 + (0x4F << 2)
	.word	0xAC2F7D30	# sw          $t7, 0x7D30($at)
	.word	0x3C198012	# lui         $t9, 0x8012
	.word	0x8F39EA14	# lw          $t9, -0x15EC($t9)
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0x0019402A	# slt         $t0, $zero, $t9
	.word	0x310900FF	# andi        $t1, $t0, 0xFF
	.word	0x1120000A	# beqz        $t1, . + 4 + (0xA << 2)
	.word	0x00008021	# addu        $s0, $zero, $zero
	jal	A_2F
	.word	0x00000000	# nop
	.word	0x3C0A8012	# lui         $t2, 0x8012
	.word	0x8D4AEA14	# lw          $t2, -0x15EC($t2)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x020A582A	# slt         $t3, $s0, $t2
	.word	0x316C00FF	# andi        $t4, $t3, 0xFF
	.word	0x1580FFF8	# bnez        $t4, . + 4 + (-0x8 << 2)
	.word	0x00000000	# nop
	jal	A_2F
	.word	0x00000000	# nop
	.word	0x3C0D8012	# lui         $t5, 0x8012
	.word	0x8DADEA1C	# lw          $t5, -0x15E4($t5)
	.word	0x00000000	# nop
	.word	0x004D001A	# div         $zero, $v0, $t5
	.word	0x00007010	# mfhi        $t6
	.word	0x15A00002	# bnez        $t5, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x15A10004	# bne         $t5, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x14410002	# bne         $v0, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x05C10014	# bgez        $t6, . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	jal	A_2F
	.word	0x00000000	# nop
	.word	0x3C0F8012	# lui         $t7, 0x8012
	.word	0x8DEFEA1C	# lw          $t7, -0x15E4($t7)
	.word	0x00000000	# nop
	.word	0x004F001A	# div         $zero, $v0, $t7
	.word	0x00002010	# mfhi        $a0
	.word	0x00042023	# negu        $a0, $a0
	.word	0x15E00002	# bnez        $t7, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x15E10004	# bne         $t7, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x14410002	# bne         $v0, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0x00000000	# nop
	jal	A_2F
	.word	0x00000000	# nop
	.word	0x3C188012	# lui         $t8, 0x8012
	.word	0x8F18EA1C	# lw          $t8, -0x15E4($t8)
	.word	0x00000000	# nop
	.word	0x0058001A	# div         $zero, $v0, $t8
	.word	0x00002010	# mfhi        $a0
	.word	0x17000002	# bnez        $t8, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x17010004	# bne         $t8, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x14410002	# bne         $v0, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	jal	sgfx_set_pattern
	.word	0x00000000	# nop
	.word	0x3C198012	# lui         $t9, 0x8012
	.word	0x8F39EA18	# lw          $t9, -0x15E8($t9)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x27280001	# addiu       $t0, $t9, 0x1
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0xAC28EA18	# sw          $t0, -0x15E8($at)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x8C84EA20	# lw          $a0, -0x15E0($a0)
	jal	sgfx_set_pattern
	.word	0x00000000	# nop
	.word	0x00002021	# addu        $a0, $zero, $zero
	jal	scope_marker
	.word	0x24050003	# addiu       $a1, $zero, 0x3
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	jal	scope_marker
	.word	0x24050003	# addiu       $a1, $zero, 0x3
	.word	0x24040002	# addiu       $a0, $zero, 0x2
	jal	scope_marker
	.word	0x24050003	# addiu       $a1, $zero, 0x3
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	jal	scope_marker
	.word	0x24050003	# addiu       $a1, $zero, 0x3
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0030	# addiu       $sp, $sp, 0x30
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	scope_enable
	.set	reorder
