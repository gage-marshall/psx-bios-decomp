/*
 * cd_toc_gettn_result: NON_MATCHING in src/scph1000/shell/libcd/cdrom.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cd_toc_gettn_result 2
cd_toc_gettn_result:
	.frame	$sp, 0, $31
	.word	0x3C078008	# lui         $a3, 0x8008
	.word	0x8CE7CACC	# lw          $a3, -0x3534($a3)
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x90E20000	# lbu         $v0, 0x0($a3)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x00021902	# srl         $v1, $v0, 4
	.word	0x00600821	# addu        $at, $v1, $zero
	.word	0x00011880	# sll         $v1, $at, 2
	.word	0x00611821	# addu        $v1, $v1, $at
	.word	0x00031840	# sll         $v1, $v1, 1
	.word	0x306300FF	# andi        $v1, $v1, 0xFF
	.word	0x304E000F	# andi        $t6, $v0, 0xF
	.word	0x006E1821	# addu        $v1, $v1, $t6
	.word	0x306300FF	# andi        $v1, $v1, 0xFF
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA023BB96	# sb          $v1, -0x446A($at)
	.word	0x90E40000	# lbu         $a0, 0x0($a3)
	.word	0x8D08CAC8	# lw          $t0, -0x3538($t0)
	.word	0x00042902	# srl         $a1, $a0, 4
	.word	0x00A00821	# addu        $at, $a1, $zero
	.word	0x00012880	# sll         $a1, $at, 2
	.word	0x00A12821	# addu        $a1, $a1, $at
	.word	0x00052840	# sll         $a1, $a1, 1
	.word	0x30A500FF	# andi        $a1, $a1, 0xFF
	.word	0x308F000F	# andi        $t7, $a0, 0xF
	.word	0x91060000	# lbu         $a2, 0x0($t0)
	.word	0x00AF2821	# addu        $a1, $a1, $t7
	.word	0x30A500FF	# andi        $a1, $a1, 0xFF
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA025BB97	# sb          $a1, -0x4469($at)
	.word	0x24010008	# addiu       $at, $zero, 0x8
	.word	0x30D80008	# andi        $t8, $a2, 0x8
	.word	0x13010005	# beq         $t8, $at, . + 4 + (0x5 << 2)
	.word	0x3C018010	# lui         $at, 0x8010
	jal	cdlib_nop
	.word	0xA023BB98	# sb          $v1, -0x4468($at)
	.word	0x10000017	# b           . + 4 + (0x17 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x0061001B	# divu        $zero, $v1, $at
	.word	0xA1000000	# sb          $zero, 0x0($t0)
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CCAD0	# lw          $t4, -0x3530($t4)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x240D0014	# addiu       $t5, $zero, 0x14
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x240E0014	# addiu       $t6, $zero, 0x14
	.word	0x306300FF	# andi        $v1, $v1, 0xFF
	.word	0x0000C812	# mflo        $t9
	.word	0x00194900	# sll         $t1, $t9, 4
	.word	0x312A00FF	# andi        $t2, $t1, 0xFF
	.word	0x00005810	# mfhi        $t3
	.word	0x014B1021	# addu        $v0, $t2, $t3
	.word	0x304200FF	# andi        $v0, $v0, 0xFF
	.word	0xA1820000	# sb          $v0, 0x0($t4)
	.word	0xAC2DBB44	# sw          $t5, -0x44BC($at)
	.word	0xA0EE0000	# sb          $t6, 0x0($a3)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA023BB98	# sb          $v1, -0x4468($at)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	cd_toc_gettn_result
	.set	reorder
