/*
 * scope_enable: NON_MATCHING in src/shell/scope.c; its words as the ROM has them (v43).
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
	.word	0xAC204714	# sw          $zero, 0x4714($at)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x1000006E	# b           . + 4 + (0x6E << 2)
	.word	0xAC224730	# sw          $v0, 0x4730($at)
	.word	0x3C048009	# lui         $a0, 0x8009
	.word	0x8C840960	# lw          $a0, 0x960($a0)
	jal	sgfx_start
	.word	0x00000000	# nop
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x3C018012	# lui         $at, 0x8012
	jal	scope_stop
	.word	0xAC2E4714	# sw          $t6, 0x4714($at)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC20471C	# sw          $zero, 0x471C($at)
	.word	0x3C188012	# lui         $t8, 0x8012
	.word	0x8F184728	# lw          $t8, 0x4728($t8)
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0x240F0001	# addiu       $t7, $zero, 0x1
	.word	0x1700004E	# bnez        $t8, . + 4 + (0x4E << 2)
	.word	0xAC2FAF30	# sw          $t7, -0x50D0($at)
	.word	0x3C198012	# lui         $t9, 0x8012
	.word	0x8F394724	# lw          $t9, 0x4724($t9)
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0x332800FF	# andi        $t0, $t9, 0xFF
	.word	0x1900000A	# blez        $t0, . + 4 + (0xA << 2)
	.word	0x00008021	# addu        $s0, $zero, $zero
	jal	A_2F
	.word	0x00000000	# nop
	.word	0x3C098012	# lui         $t1, 0x8012
	.word	0x8D294724	# lw          $t1, 0x4724($t1)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x312A00FF	# andi        $t2, $t1, 0xFF
	.word	0x020A082A	# slt         $at, $s0, $t2
	.word	0x1420FFF8	# bnez        $at, . + 4 + (-0x8 << 2)
	.word	0x00000000	# nop
	jal	A_2F
	.word	0x00000000	# nop
	.word	0x3C0B8012	# lui         $t3, 0x8012
	.word	0x8D6B472C	# lw          $t3, 0x472C($t3)
	.word	0x00000000	# nop
	.word	0x004B001A	# div         $zero, $v0, $t3
	.word	0x00006010	# mfhi        $t4
	.word	0x15600002	# bnez        $t3, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x15610004	# bne         $t3, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x14410002	# bne         $v0, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x05810014	# bgez        $t4, . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	jal	A_2F
	.word	0x00000000	# nop
	.word	0x3C0D8012	# lui         $t5, 0x8012
	.word	0x8DAD472C	# lw          $t5, 0x472C($t5)
	.word	0x00000000	# nop
	.word	0x004D001A	# div         $zero, $v0, $t5
	.word	0x00002010	# mfhi        $a0
	.word	0x00042023	# negu        $a0, $a0
	.word	0x15A00002	# bnez        $t5, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x15A10004	# bne         $t5, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x14410002	# bne         $v0, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0x00000000	# nop
	jal	A_2F
	.word	0x00000000	# nop
	.word	0x3C0E8012	# lui         $t6, 0x8012
	.word	0x8DCE472C	# lw          $t6, 0x472C($t6)
	.word	0x00000000	# nop
	.word	0x004E001A	# div         $zero, $v0, $t6
	.word	0x00002010	# mfhi        $a0
	.word	0x15C00002	# bnez        $t6, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0007000D	# break       7
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x15C10004	# bne         $t6, $at, . + 4 + (0x4 << 2)
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0x14410002	# bne         $v0, $at, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x0006000D	# break       6
	jal	sgfx_set_pattern
	.word	0x00000000	# nop
	.word	0x3C0F8012	# lui         $t7, 0x8012
	.word	0x8DEF4728	# lw          $t7, 0x4728($t7)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x25F80001	# addiu       $t8, $t7, 0x1
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0xAC384728	# sw          $t8, 0x4728($at)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x8C844730	# lw          $a0, 0x4730($a0)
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
