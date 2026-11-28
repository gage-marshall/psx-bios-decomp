/*
 * MemCardGetDirentry: NON_MATCHING in src/shell/libmcrd/mcrd.c; its words as the ROM has them (v43).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	MemCardGetDirentry 2
MemCardGetDirentry:
	.frame	$sp, 0, $31
	.word	0x27BDFF60	# addiu       $sp, $sp, -0xA0
	.word	0x3C0E800C	# lui         $t6, 0x800C
	.word	0xAFB50020	# sw          $s5, 0x20($sp)
	.word	0x8DCEAAD8	# lw          $t6, -0x5528($t6)
	.word	0xAFB2001C	# sw          $s2, 0x1C($sp)
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0x00A08021	# addu        $s0, $a1, $zero
	.word	0x00809021	# addu        $s2, $a0, $zero
	.word	0x00C0A821	# addu        $s5, $a2, $zero
	.word	0x11C00006	# beqz        $t6, . + 4 + (0x6 << 2)
	.word	0xAFA700AC	# sw          $a3, 0xAC($sp)
	.word	0x3C048008	# lui         $a0, 0x8008
	jal	func_8005A950
	.word	0x2484A9B4	# addiu       $a0, $a0, -0x564C
	.word	0x10000061	# b           . + 4 + (0x61 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0xAFB10038	# sw          $s1, 0x38($sp)
	.word	0xAFB30034	# sw          $s3, 0x34($sp)
	.word	0xAFB40030	# sw          $s4, 0x30($sp)
	.word	0xAFB6002C	# sw          $s6, 0x2C($sp)
	.word	0xAFB70028	# sw          $s7, 0x28($sp)
	.word	0x02402021	# addu        $a0, $s2, $zero
	jal	_mcrd_path
	.word	0x27A50070	# addiu       $a1, $sp, 0x70
	.word	0x27A40070	# addiu       $a0, $sp, 0x70
	jal	func_8005AA90
	.word	0x02002821	# addu        $a1, $s0, $zero
	.word	0x3C18800C	# lui         $t8, 0x800C
	.word	0x8F18AAE4	# lw          $t8, -0x551C($t8)
	.word	0x3C0F800C	# lui         $t7, 0x800C
	.word	0x8FB700B0	# lw          $s7, 0xB0($sp)
	.word	0x8DEFAAD0	# lw          $t7, -0x5530($t7)
	.word	0x8FAA00B4	# lw          $t2, 0xB4($sp)
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x03194004	# sllv        $t0, $t9, $t8
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0x01E84825	# or          $t1, $t7, $t0
	.word	0x02EAB021	# addu        $s6, $s7, $t2
	.word	0xAC29AAD0	# sw          $t1, -0x5530($at)
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0xAFA00090	# sw          $zero, 0x90($sp)
	.word	0x0000A021	# addu        $s4, $zero, $zero
	.word	0x1AC0003A	# blez        $s6, . + 4 + (0x3A << 2)
	.word	0x00009821	# addu        $s3, $zero, $zero
	.word	0x16600024	# bnez        $s3, . + 4 + (0x24 << 2)
	.word	0x00000000	# nop
	.word	0x27A40070	# addiu       $a0, $sp, 0x70
	jal	func_8005AA70
	.word	0x27A50048	# addiu       $a1, $sp, 0x48
	.word	0x1440001B	# bnez        $v0, . + 4 + (0x1B << 2)
	.word	0x00408021	# addu        $s0, $v0, $zero
	jal	_mcrd_hold_callback
	.word	0x00000000	# nop
	jal	MemCardAccept
	.word	0x02402021	# addu        $a0, $s2, $zero
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x00002821	# addu        $a1, $zero, $zero
	jal	MemCardSync
	.word	0x27A60090	# addiu       $a2, $sp, 0x90
	jal	_mcrd_restore_callback
	.word	0x00000000	# nop
	.word	0x8FAB0090	# lw          $t3, 0x90($sp)
	.word	0x00000000	# nop
	.word	0x1160000D	# beqz        $t3, . + 4 + (0xD << 2)
	.word	0x00000000	# nop
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x2A210010	# slti        $at, $s1, 0x10
	.word	0x1420FFEB	# bnez        $at, . + 4 + (-0x15 << 2)
	.word	0x27A40070	# addiu       $a0, $sp, 0x70
	.word	0x8FA20090	# lw          $v0, 0x90($sp)
	.word	0x8FB10038	# lw          $s1, 0x38($sp)
	.word	0x8FB30034	# lw          $s3, 0x34($sp)
	.word	0x8FB40030	# lw          $s4, 0x30($sp)
	.word	0x8FB6002C	# lw          $s6, 0x2C($sp)
	.word	0x8FB70028	# lw          $s7, 0x28($sp)
	.word	0x10000025	# b           . + 4 + (0x25 << 2)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x16000007	# bnez        $s0, . + 4 + (0x7 << 2)
	.word	0x0277082A	# slt         $at, $s3, $s7
	.word	0x10000016	# b           . + 4 + (0x16 << 2)
	.word	0x8FA200AC	# lw          $v0, 0xAC($sp)
	jal	func_8005AA80
	.word	0x27A40048	# addiu       $a0, $sp, 0x48
	.word	0x10400011	# beqz        $v0, . + 4 + (0x11 << 2)
	.word	0x0277082A	# slt         $at, $s3, $s7
	.word	0x1420000B	# bnez        $at, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x12A00009	# beqz        $s5, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x00146080	# sll         $t4, $s4, 2
	.word	0x01946021	# addu        $t4, $t4, $s4
	.word	0x000C60C0	# sll         $t4, $t4, 3
	.word	0x02AC2021	# addu        $a0, $s5, $t4
	.word	0x26940001	# addiu       $s4, $s4, 0x1
	.word	0x27A50048	# addiu       $a1, $sp, 0x48
	jal	func_8005A990
	.word	0x24060028	# addiu       $a2, $zero, 0x28
	.word	0x26730001	# addiu       $s3, $s3, 0x1
	.word	0x0276082A	# slt         $at, $s3, $s6
	.word	0x1420FFC8	# bnez        $at, . + 4 + (-0x38 << 2)
	.word	0x00000000	# nop
	.word	0x8FA200AC	# lw          $v0, 0xAC($sp)
	.word	0x00000000	# nop
	.word	0x10400003	# beqz        $v0, . + 4 + (0x3 << 2)
	.word	0x8FB10038	# lw          $s1, 0x38($sp)
	.word	0xAC540000	# sw          $s4, 0x0($v0)
	.word	0x8FB10038	# lw          $s1, 0x38($sp)
	.word	0x8FB30034	# lw          $s3, 0x34($sp)
	.word	0x8FB40030	# lw          $s4, 0x30($sp)
	.word	0x8FB6002C	# lw          $s6, 0x2C($sp)
	.word	0x8FB70028	# lw          $s7, 0x28($sp)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x8FB2001C	# lw          $s2, 0x1C($sp)
	.word	0x8FB50020	# lw          $s5, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD00A0	# addiu       $sp, $sp, 0xA0
	.end	MemCardGetDirentry
	.set	reorder
