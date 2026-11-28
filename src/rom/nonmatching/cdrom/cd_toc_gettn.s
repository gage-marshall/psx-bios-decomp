/*
 * cd_toc_gettn: NON_MATCHING in src/rom/cdrom.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cd_toc_gettn 2
cd_toc_gettn:
	.frame	$sp, 0, $31
	.word	0x3C08BFC1	# lui         $t0, 0xBFC1
	.word	0x8D08DF5C	# lw          $t0, -0x20A4($t0)
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x91020000	# lbu         $v0, 0x0($t0)
	.word	0x3C09BFC1	# lui         $t1, 0xBFC1
	.word	0x00022102	# srl         $a0, $v0, 4
	.word	0x00800821	# addu        $at, $a0, $zero
	.word	0x00012080	# sll         $a0, $at, 2
	.word	0x00812021	# addu        $a0, $a0, $at
	.word	0x00042040	# sll         $a0, $a0, 1
	.word	0x308400FF	# andi        $a0, $a0, 0xFF
	.word	0x304E000F	# andi        $t6, $v0, 0xF
	.word	0x008E2021	# addu        $a0, $a0, $t6
	.word	0x308400FF	# andi        $a0, $a0, 0xFF
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0xA02491B6	# sb          $a0, -0x6E4A($at)
	.word	0x91030000	# lbu         $v1, 0x0($t0)
	.word	0x8D29DF58	# lw          $t1, -0x20A8($t1)
	.word	0x00032902	# srl         $a1, $v1, 4
	.word	0x00A00821	# addu        $at, $a1, $zero
	.word	0x00012880	# sll         $a1, $at, 2
	.word	0x00A12821	# addu        $a1, $a1, $at
	.word	0x00052840	# sll         $a1, $a1, 1
	.word	0x30A500FF	# andi        $a1, $a1, 0xFF
	.word	0x306F000F	# andi        $t7, $v1, 0xF
	.word	0x91260000	# lbu         $a2, 0x0($t1)
	.word	0x00AF2821	# addu        $a1, $a1, $t7
	.word	0x30A500FF	# andi        $a1, $a1, 0xFF
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0xA02591B7	# sb          $a1, -0x6E49($at)
	.word	0x24010010	# addiu       $at, $zero, 0x10
	.word	0x30D80010	# andi        $t8, $a2, 0x10
	.word	0x13010006	# beq         $t8, $at, . + 4 + (0x6 << 2)
	.word	0x308700FF	# andi        $a3, $a0, 0xFF
	.word	0x3C01A001	# lui         $at, 0xA001
	jal	cd_send_init
	.word	0xA02491B8	# sb          $a0, -0x6E48($at)
	.word	0x10000016	# b           . + 4 + (0x16 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x00E1001B	# divu        $zero, $a3, $at
	.word	0xA1200000	# sb          $zero, 0x0($t1)
	.word	0x3C0EBFC1	# lui         $t6, 0xBFC1
	.word	0x8DCEDF60	# lw          $t6, -0x20A0($t6)
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0x240F0014	# addiu       $t7, $zero, 0x14
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x24180014	# addiu       $t8, $zero, 0x14
	.word	0x308400FF	# andi        $a0, $a0, 0xFF
	.word	0x0000C812	# mflo        $t9
	.word	0x00195100	# sll         $t2, $t9, 4
	.word	0x314B00FF	# andi        $t3, $t2, 0xFF
	.word	0x00006010	# mfhi        $t4
	.word	0x016C6821	# addu        $t5, $t3, $t4
	.word	0xA1CD0000	# sb          $t5, 0x0($t6)
	.word	0xAC2F9154	# sw          $t7, -0x6EAC($at)
	.word	0xA1180000	# sb          $t8, 0x0($t0)
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0xA02491B8	# sb          $a0, -0x6E48($at)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	cd_toc_gettn
	.set	reorder
