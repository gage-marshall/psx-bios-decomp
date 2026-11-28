/*
 * card_check_chain: NON_MATCHING in src/rom/card.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	card_check_chain 2
card_check_chain:
	.frame	$sp, 0, $31
	.word	0x00047100	# sll         $t6, $a0, 4
	.word	0x01C47023	# subu        $t6, $t6, $a0
	.word	0x3C0FA001	# lui         $t7, 0xA001
	.word	0x25EFBA88	# addiu       $t7, $t7, -0x4578
	.word	0x000E7140	# sll         $t6, $t6, 5
	.word	0x01CF1821	# addu        $v1, $t6, $t7
	.word	0x0005C140	# sll         $t8, $a1, 5
	.word	0x00783021	# addu        $a2, $v1, $t8
	.word	0x90C20000	# lbu         $v0, 0x0($a2)
	.word	0x24010051	# addiu       $at, $zero, 0x51
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x240100A1	# addiu       $at, $zero, 0xA1
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x240200A0	# addiu       $v0, $zero, 0xA0
	.word	0x240100A1	# addiu       $at, $zero, 0xA1
	.word	0x14410003	# bne         $v0, $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x24020050	# addiu       $v0, $zero, 0x50
	.word	0x03E00008	# jr          $ra
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8CC70004	# lw          $a3, 0x4($a2)
	.word	0x94C90008	# lhu         $t1, 0x8($a2)
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x00000000	# nop
	.word	0x04E10002	# bgez        $a3, . + 4 + (0x2 << 2)
	.word	0x00E00821	# addu        $at, $a3, $zero
	.word	0x24211FFF	# addiu       $at, $at, 0x1FFF
	.word	0x00013B43	# sra         $a3, $at, 13
	.word	0x24E7FFFF	# addiu       $a3, $a3, -0x1
	.word	0x00E02821	# addu        $a1, $a3, $zero
	.word	0x1CA00003	# bgtz        $a1, . + 4 + (0x3 << 2)
	.word	0x01204021	# addu        $t0, $t1, $zero
	.word	0x10000013	# b           . + 4 + (0x13 << 2)
	.word	0x340BFFFF	# ori         $t3, $zero, 0xFFFF
	.word	0x340BFFFF	# ori         $t3, $zero, 0xFFFF
	.word	0x110B0010	# beq         $t0, $t3, . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0x0008C940	# sll         $t9, $t0, 5
	.word	0x00795021	# addu        $t2, $v1, $t9
	.word	0x8D4D0000	# lw          $t5, 0x0($t2)
	.word	0x00000000	# nop
	.word	0x31AE00F0	# andi        $t6, $t5, 0xF0
	.word	0x144E0003	# bne         $v0, $t6, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x95480008	# lhu         $t0, 0x8($t2)
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0x18A00003	# blez        $a1, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x150BFFF3	# bne         $t0, $t3, . + 4 + (-0xD << 2)
	.word	0x0008C940	# sll         $t9, $t0, 5
	.word	0x1480001A	# bnez        $a0, . + 4 + (0x1A << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0xA0C0000A	# sb          $zero, 0xA($a2)
	.word	0x240200A0	# addiu       $v0, $zero, 0xA0
	.word	0x340CFFFF	# ori         $t4, $zero, 0xFFFF
	.word	0x00E02821	# addu        $a1, $a3, $zero
	.word	0xACC20000	# sw          $v0, 0x0($a2)
	.word	0xACC00004	# sw          $zero, 0x4($a2)
	.word	0x01204021	# addu        $t0, $t1, $zero
	.word	0x18A0000E	# blez        $a1, . + 4 + (0xE << 2)
	.word	0xA4CC0008	# sh          $t4, 0x8($a2)
	.word	0x110B000C	# beq         $t0, $t3, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x00087940	# sll         $t7, $t0, 5
	.word	0x006F5021	# addu        $t2, $v1, $t7
	.word	0x95440008	# lhu         $a0, 0x8($t2)
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0xAD420000	# sw          $v0, 0x0($t2)
	.word	0xAD400004	# sw          $zero, 0x4($t2)
	.word	0xA54C0008	# sh          $t4, 0x8($t2)
	.word	0x18A00003	# blez        $a1, . + 4 + (0x3 << 2)
	.word	0x00804021	# addu        $t0, $a0, $zero
	.word	0x148BFFF7	# bne         $a0, $t3, . + 4 + (-0x9 << 2)
	.word	0x00087940	# sll         $t7, $t0, 5
	.word	0x03E00008	# jr          $ra
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	card_check_chain
	.set	reorder
