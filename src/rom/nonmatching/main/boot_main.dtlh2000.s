/*
 * boot_main: NON_MATCHING in src/rom/main.c; its words as the ROM has them (dtlh2000).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	boot_main 2
boot_main:
	.frame	$sp, 0, $31
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	jal	color_bars
	.word	0x00000000	# nop
	.word	0x3C0E1F80	# lui         $t6, 0x1F80
	.word	0x91C42040	# lbu         $a0, 0x2040($t6)
	.word	0x00000000	# nop
	.word	0x00801021	# addu        $v0, $a0, $zero
	.word	0x2C410004	# sltiu       $at, $v0, 0x4
	.word	0x1020001B	# beqz        $at, . + 4 + (0x1B << 2)
	.word	0x00000000	# nop
	.word	0x00027880	# sll         $t7, $v0, 2
	.word	0x3C01BFC1	# lui         $at, 0xBFC1
	.word	0x002F0821	# addu        $at, $at, $t7
	.word	0x8C2F2360	# lw          $t7, 0x2360($at)
	.word	0x00000000	# nop
	.word	0x01E00008	# jr          $t7
	.word	0x00000000	# nop
LBFC0E594:
	.word	0x3C01A001	# lui         $at, 0xA001
	jal	boot_cdrom
	.word	0xAC20B640	# sw          $zero, -0x49C0($at)
	.word	0x3C181F80	# lui         $t8, 0x1F80
	.word	0x93022040	# lbu         $v0, 0x2040($t8)
	.word	0x10000013	# b           . + 4 + (0x13 << 2)
	.word	0x00000000	# nop
LBFC0E5B0:
	jal	mon_boot
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C191F80	# lui         $t9, 0x1F80
	.word	0x93222040	# lbu         $v0, 0x2040($t9)
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0x00000000	# nop
LBFC0E5C8:
	jal	mon_boot
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C081F80	# lui         $t0, 0x1F80
	.word	0x91022040	# lbu         $v0, 0x2040($t0)
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	jal	post_code
	.word	0x00000000	# nop
	.word	0x3C091F80	# lui         $t1, 0x1F80
	.word	0x91222040	# lbu         $v0, 0x2040($t1)
	.word	0x10000001	# b           . + 4 + (0x1 << 2)
	.word	0x00000000	# nop
LBFC0E5F8:
	.word	0x1000FFFF	# b           . + 4 + (-0x1 << 2)
	.word	0x00000000	# nop
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	boot_main
	.set	reorder
	.rdata
	.align	2
	.word	LBFC0E594
	.word	LBFC0E5B0
	.word	LBFC0E5C8
	.word	LBFC0E5F8
	.text
