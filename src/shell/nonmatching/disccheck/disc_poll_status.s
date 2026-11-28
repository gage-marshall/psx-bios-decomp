/*
 * disc_poll_status: NON_MATCHING in src/shell/disccheck.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	disc_poll_status 2
disc_poll_status:
	.frame	$sp, 0, $31
	.word	0x27BDFFE0	# addiu       $sp, $sp, -0x20
	.word	0xAFB10018	# sw          $s1, 0x18($sp)
	.word	0xAFB00014	# sw          $s0, 0x14($sp)
	.word	0x00808021	# addu        $s0, $a0, $zero
	.word	0x00A08821	# addu        $s1, $a1, $zero
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x02202821	# addu        $a1, $s1, $zero
	jal	cd_cmd_getid
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x10400004	# beqz        $v0, . + 4 + (0x4 << 2)
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x24100001	# addiu       $s0, $zero, 0x1
	.word	0x02002021	# addu        $a0, $s0, $zero
	jal	cd_cmd_getid
	.word	0x02202821	# addu        $a1, $s1, $zero
	.word	0x1040FFFD	# beqz        $v0, . + 4 + (-0x3 << 2)
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x24100001	# addiu       $s0, $zero, 0x1
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C849EC0	# lw          $a0, -0x6140($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x10500009	# beq         $v0, $s0, . + 4 + (0x9 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8C849ECC	# lw          $a0, -0x6134($a0)
	jal	func_8005AA40
	.word	0x00000000	# nop
	.word	0x1450FFF5	# bne         $v0, $s0, . + 4 + (-0xB << 2)
	.word	0x00000000	# nop
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x8FB00014	# lw          $s0, 0x14($sp)
	.word	0x8FB10018	# lw          $s1, 0x18($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0020	# addiu       $sp, $sp, 0x20
	.end	disc_poll_status
	.set	reorder
