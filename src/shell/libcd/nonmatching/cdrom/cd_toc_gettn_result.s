/*
 * cd_toc_gettn_result: NON_MATCHING in src/shell/libcd/cdrom.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cd_toc_gettn_result 2
cd_toc_gettn_result:
	.frame	$sp, 0, $31
	.word	0x3C078008	# lui         $a3, 0x8008
	.word	0x8CE79C6C	# lw          $a3, -0x6394($a3)
	.word	0x27BDFFD0	# addiu       $sp, $sp, -0x30
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x90E20000	# lbu         $v0, 0x0($a3)
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x00021902	# srl         $v1, $v0, 4
	.word	0x00600821	# addu        $at, $v1, $zero
	.word	0x00011880	# sll         $v1, $at, 2
	.word	0x00611821	# addu        $v1, $v1, $at
	.word	0x00031840	# sll         $v1, $v1, 1
	.word	0x306300FF	# andi        $v1, $v1, 0xFF
	.word	0x304E000F	# andi        $t6, $v0, 0xF
	.word	0x006E1821	# addu        $v1, $v1, $t6
	.word	0x306300FF	# andi        $v1, $v1, 0xFF
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xA023EEE2	# sb          $v1, -0x111E($at)
	.word	0x90E40000	# lbu         $a0, 0x0($a3)
	.word	0x8F189C68	# lw          $t8, -0x6398($t8)
	.word	0x00042902	# srl         $a1, $a0, 4
	.word	0x00A00821	# addu        $at, $a1, $zero
	.word	0x00012880	# sll         $a1, $at, 2
	.word	0x00A12821	# addu        $a1, $a1, $at
	.word	0x00052840	# sll         $a1, $a1, 1
	.word	0x30A500FF	# andi        $a1, $a1, 0xFF
	.word	0x308F000F	# andi        $t7, $a0, 0xF
	.word	0x93060000	# lbu         $a2, 0x0($t8)
	.word	0x00AF2821	# addu        $a1, $a1, $t7
	.word	0x30A500FF	# andi        $a1, $a1, 0xFF
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xA025EEE3	# sb          $a1, -0x111D($at)
	.word	0x24010008	# addiu       $at, $zero, 0x8
	.word	0x30D90008	# andi        $t9, $a2, 0x8
	.word	0x13210005	# beq         $t9, $at, . + 4 + (0x5 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	jal	cdlib_nop
	.word	0xA023EEE4	# sb          $v1, -0x111C($at)
	.word	0x1000001D	# b           . + 4 + (0x1D << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x0061001B	# divu        $zero, $v1, $at
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x306300FF	# andi        $v1, $v1, 0xFF
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xA023EEE4	# sb          $v1, -0x111C($at)
	.word	0x00004012	# mflo        $t0
	.word	0x00084900	# sll         $t1, $t0, 4
	.word	0x312A00FF	# andi        $t2, $t1, 0xFF
	.word	0x00005810	# mfhi        $t3
	.word	0x014B6021	# addu        $t4, $t2, $t3
	jal	cd_clear_param_fifo
	.word	0xA3AC0020	# sb          $t4, 0x20($sp)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DAD9C68	# lw          $t5, -0x6398($t5)
	.word	0x3C078008	# lui         $a3, 0x8008
	.word	0x8CE79C6C	# lw          $a3, -0x6394($a3)
	.word	0xA1A00000	# sb          $zero, 0x0($t5)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF9C70	# lw          $t7, -0x6390($t7)
	.word	0x93AE0020	# lbu         $t6, 0x20($sp)
	.word	0x24180014	# addiu       $t8, $zero, 0x14
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xA1EE0000	# sb          $t6, 0x0($t7)
	.word	0xAC38EE94	# sw          $t8, -0x116C($at)
	.word	0x24190014	# addiu       $t9, $zero, 0x14
	.word	0xA0F90000	# sb          $t9, 0x0($a3)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0030	# addiu       $sp, $sp, 0x30
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	cd_toc_gettn_result
	.set	reorder
