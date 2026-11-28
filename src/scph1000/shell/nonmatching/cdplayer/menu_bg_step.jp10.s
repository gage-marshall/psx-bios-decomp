/*
 * menu_bg_step: NON_MATCHING in src/scph1000/shell/cdplayer.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	menu_bg_step 2
menu_bg_step:
	.frame	$sp, 0, $31
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0x3C048011	# lui         $a0, 0x8011
	.word	0x8C84813C	# lw          $a0, -0x7EC4($a0)
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	jal	rsin
	.word	0x00000000	# nop
	.word	0x00027140	# sll         $t6, $v0, 5
	.word	0x01C27023	# subu        $t6, $t6, $v0
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x01C27021	# addu        $t6, $t6, $v0
	.word	0x000E7080	# sll         $t6, $t6, 2
	.word	0x000E7023	# negu        $t6, $t6
	.word	0x3C048011	# lui         $a0, 0x8011
	.word	0x8C84813C	# lw          $a0, -0x7EC4($a0)
	.word	0x000E7B03	# sra         $t7, $t6, 12
	.word	0x25F800F0	# addiu       $t8, $t7, 0xF0
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xAC38D540	# sw          $t8, -0x2AC0($at)
	.word	0x28810401	# slti        $at, $a0, 0x401
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x07000003	# bltz        $t8, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000020	# b           . + 4 + (0x20 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x04800013	# bltz        $a0, . + 4 + (0x13 << 2)
	.word	0x00000000	# nop
	.word	0x3C198010	# lui         $t9, 0x8010
	.word	0x8739D534	# lh          $t9, -0x2ACC($t9)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x27280020	# addiu       $t0, $t9, 0x20
	.word	0xA428D534	# sh          $t0, -0x2ACC($at)
	.word	0x3C098010	# lui         $t1, 0x8010
	.word	0x8529D536	# lh          $t1, -0x2ACA($t1)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x252A0020	# addiu       $t2, $t1, 0x20
	.word	0xA42AD536	# sh          $t2, -0x2ACA($at)
	.word	0x3C0B8010	# lui         $t3, 0x8010
	.word	0x856BD538	# lh          $t3, -0x2AC8($t3)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x256C0020	# addiu       $t4, $t3, 0x20
	.word	0xA42CD538	# sh          $t4, -0x2AC8($at)
	.word	0x2484FFE8	# addiu       $a0, $a0, -0x18
	.word	0x3C018011	# lui         $at, 0x8011
	.word	0xAC24813C	# sw          $a0, -0x7EC4($at)
	.word	0x3C048010	# lui         $a0, 0x8010
	.word	0x3C058010	# lui         $a1, 0x8010
	.word	0x24A5CC70	# addiu       $a1, $a1, -0x3390
	jal	RotMatrix
	.word	0x2484D534	# addiu       $a0, $a0, -0x2ACC
	.word	0x3C048010	# lui         $a0, 0x8010
	.word	0x3C058010	# lui         $a1, 0x8010
	.word	0x24A5D53C	# addiu       $a1, $a1, -0x2AC4
	jal	TransMatrix
	.word	0x2484CC70	# addiu       $a0, $a0, -0x3390
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	menu_bg_step
	.set	reorder
