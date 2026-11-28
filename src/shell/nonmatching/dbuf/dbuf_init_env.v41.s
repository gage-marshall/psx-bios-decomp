/*
 * dbuf_init_env: NON_MATCHING in src/shell/dbuf.c; its words as the ROM has them (v41).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	dbuf_init_env 2
dbuf_init_env:
	.frame	$sp, 0, $31
	.word	0x27BDFFC0	# addiu       $sp, $sp, -0x40
	.word	0xAFB00028	# sw          $s0, 0x28($sp)
	.word	0x00808021	# addu        $s0, $a0, $zero
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	jal	gfx_set_hires_flag
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x8DCEAD50	# lw          $t6, -0x52B0($t6)
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x00003021	# addu        $a2, $zero, $zero
	.word	0x24070280	# addiu       $a3, $zero, 0x280
	jal	SetDefDispEnv
	.word	0xAFAE0010	# sw          $t6, 0x10($sp)
	.word	0x3C0F8009	# lui         $t7, 0x8009
	.word	0x8DEFAD50	# lw          $t7, -0x52B0($t7)
	.word	0x26041420	# addiu       $a0, $s0, 0x1420
	.word	0xAFA40038	# sw          $a0, 0x38($sp)
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x00003021	# addu        $a2, $zero, $zero
	.word	0x24070280	# addiu       $a3, $zero, 0x280
	jal	SetDefDispEnv
	.word	0xAFAF0010	# sw          $t7, 0x10($sp)
	.word	0x3C188009	# lui         $t8, 0x8009
	.word	0x8F18AD50	# lw          $t8, -0x52B0($t8)
	.word	0x2604005C	# addiu       $a0, $s0, 0x5C
	.word	0x2719FFFE	# addiu       $t9, $t8, -0x2
	.word	0xAFB90010	# sw          $t9, 0x10($sp)
	.word	0xAFA40034	# sw          $a0, 0x34($sp)
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x24060002	# addiu       $a2, $zero, 0x2
	jal	SetDefDrawEnv
	.word	0x24070280	# addiu       $a3, $zero, 0x280
	.word	0x3C088009	# lui         $t0, 0x8009
	.word	0x8D08AD50	# lw          $t0, -0x52B0($t0)
	.word	0x2604147C	# addiu       $a0, $s0, 0x147C
	.word	0x2509FFFE	# addiu       $t1, $t0, -0x2
	.word	0xAFA90010	# sw          $t1, 0x10($sp)
	.word	0xAFA40030	# sw          $a0, 0x30($sp)
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x24060002	# addiu       $a2, $zero, 0x2
	jal	SetDefDrawEnv
	.word	0x24070280	# addiu       $a3, $zero, 0x280
	.word	0x3C0A8009	# lui         $t2, 0x8009
	.word	0x8D4AAD40	# lw          $t2, -0x52C0($t2)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x15410010	# bne         $t2, $at, . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0xA6001488	# sh          $zero, 0x1488($s0)
	.word	0xA6000068	# sh          $zero, 0x68($s0)
	.word	0x24020003	# addiu       $v0, $zero, 0x3
	.word	0xA6021484	# sh          $v0, 0x1484($s0)
	.word	0xA6020064	# sh          $v0, 0x64($s0)
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0xA203148E	# sb          $v1, 0x148E($s0)
	.word	0xA203006E	# sb          $v1, 0x6E($s0)
	.word	0x240400FE	# addiu       $a0, $zero, 0xFE
	.word	0xA604148A	# sh          $a0, 0x148A($s0)
	.word	0x24050016	# addiu       $a1, $zero, 0x16
	.word	0xA604006A	# sh          $a0, 0x6A($s0)
	.word	0xA6051486	# sh          $a1, 0x1486($s0)
	.word	0x1000000E	# b           . + 4 + (0xE << 2)
	.word	0xA6050066	# sh          $a1, 0x66($s0)
	.word	0x3C028009	# lui         $v0, 0x8009
	.word	0x8C42AD50	# lw          $v0, -0x52B0($v0)
	.word	0x00000000	# nop
	.word	0x2442FFFE	# addiu       $v0, $v0, -0x2
	.word	0x04410002	# bgez        $v0, . + 4 + (0x2 << 2)
	.word	0x00400821	# addu        $at, $v0, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00011043	# sra         $v0, $at, 1
	.word	0x00021C00	# sll         $v1, $v0, 16
	.word	0x00031C03	# sra         $v1, $v1, 16
	.word	0xA603006A	# sh          $v1, 0x6A($s0)
	.word	0xA602148A	# sh          $v0, 0x148A($s0)
	.word	0x24030001	# addiu       $v1, $zero, 0x1
	.word	0xA2031437	# sb          $v1, 0x1437($s0)
	.word	0xA2030017	# sb          $v1, 0x17($s0)
	jal	PutDrawEnv
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x8FA40038	# lw          $a0, 0x38($sp)
	jal	PutDrawEnv
	.word	0x00000000	# nop
	.word	0x8FA40034	# lw          $a0, 0x34($sp)
	jal	PutDispEnv
	.word	0x00000000	# nop
	.word	0x8FA40030	# lw          $a0, 0x30($sp)
	jal	PutDispEnv
	.word	0x00000000	# nop
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8FB00028	# lw          $s0, 0x28($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0040	# addiu       $sp, $sp, 0x40
	.end	dbuf_init_env
	.set	reorder
