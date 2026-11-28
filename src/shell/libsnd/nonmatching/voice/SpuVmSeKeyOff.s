/*
 * SpuVmSeKeyOff: NON_MATCHING in src/shell/libsnd/voice.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SpuVmSeKeyOff 2
SpuVmSeKeyOff:
	.frame	$sp, 0, $31
	.word	0x27BDFFB0	# addiu       $sp, $sp, -0x50
	.word	0xAFB20020	# sw          $s2, 0x20($sp)
	.word	0xAFB70030	# sw          $s7, 0x30($sp)
	.word	0xAFB6002C	# sw          $s6, 0x2C($sp)
	.word	0x3C12800E	# lui         $s2, 0x800E
	.word	0xAFB50028	# sw          $s5, 0x28($sp)
	.word	0x8252EAA0	# lb          $s2, -0x1560($s2)
	.word	0xAFB40024	# sw          $s4, 0x24($sp)
	.word	0x0006AC00	# sll         $s5, $a2, 16
	.word	0x0004B400	# sll         $s6, $a0, 16
	.word	0x0005BC00	# sll         $s7, $a1, 16
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0xAFB1001C	# sw          $s1, 0x1C($sp)
	.word	0x0017BC03	# sra         $s7, $s7, 16
	.word	0x0016B403	# sra         $s6, $s6, 16
	.word	0x0015AC03	# sra         $s5, $s5, 16
	.word	0x30F4FFFF	# andi        $s4, $a3, 0xFFFF
	.word	0xAFBF0034	# sw          $ra, 0x34($sp)
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x12400024	# beqz        $s2, . + 4 + (0x24 << 2)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0xAFB3003C	# sw          $s3, 0x3C($sp)
	.word	0x3C13800E	# lui         $s3, 0x800E
	.word	0x2673EAA8	# addiu       $s3, $s3, -0x1558
	.word	0x00107080	# sll         $t6, $s0, 2
	.word	0x01D07023	# subu        $t6, $t6, $s0
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0x026E1021	# addu        $v0, $s3, $t6
	.word	0x844F0008	# lh          $t7, 0x8($v0)
	.word	0x00000000	# nop
	.word	0x168F0012	# bne         $s4, $t7, . + 4 + (0x12 << 2)
	.word	0x00000000	# nop
	.word	0x8458000E	# lh          $t8, 0xE($v0)
	.word	0x00000000	# nop
	.word	0x16B8000E	# bne         $s5, $t8, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x8459000A	# lh          $t9, 0xA($v0)
	.word	0x00000000	# nop
	.word	0x16D9000A	# bne         $s6, $t9, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x84480012	# lh          $t0, 0x12($v0)
	.word	0x00000000	# nop
	.word	0x16E80006	# bne         $s7, $t0, . + 4 + (0x6 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xA430EE30	# sh          $s0, -0x11D0($at)
	jal	SpuVmKeyOffNow
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x323100FF	# andi        $s1, $s1, 0xFF
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x321000FF	# andi        $s0, $s0, 0xFF
	.word	0x0212082B	# sltu        $at, $s0, $s2
	.word	0x1420FFE4	# bnez        $at, . + 4 + (-0x1C << 2)
	.word	0x00107080	# sll         $t6, $s0, 2
	.word	0x8FB3003C	# lw          $s3, 0x3C($sp)
	.word	0x00000000	# nop
	.word	0x8FBF0034	# lw          $ra, 0x34($sp)
	.word	0x02201021	# addu        $v0, $s1, $zero
	.word	0x8FB1001C	# lw          $s1, 0x1C($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x8FB20020	# lw          $s2, 0x20($sp)
	.word	0x8FB40024	# lw          $s4, 0x24($sp)
	.word	0x8FB50028	# lw          $s5, 0x28($sp)
	.word	0x8FB6002C	# lw          $s6, 0x2C($sp)
	.word	0x8FB70030	# lw          $s7, 0x30($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0050	# addiu       $sp, $sp, 0x50
	.end	SpuVmSeKeyOff
	.set	reorder
