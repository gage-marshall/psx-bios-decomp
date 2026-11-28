/*
 * gfx_dump_queued_packets: NON_MATCHING in src/shell/framequeue.c; its words as the ROM has them (jp11).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	gfx_dump_queued_packets 2
gfx_dump_queued_packets:
	.frame	$sp, 0, $31
	.word	0x27BDFFD0	# addiu       $sp, $sp, -0x30
	.word	0xAFB40028	# sw          $s4, 0x28($sp)
	.word	0xAFB20020	# sw          $s2, 0x20($sp)
	.word	0xAFB30024	# sw          $s3, 0x24($sp)
	.word	0xAFB1001C	# sw          $s1, 0x1C($sp)
	.word	0x3C138006	# lui         $s3, 0x8006
	.word	0x3C128012	# lui         $s2, 0x8012
	.word	0x3C1400FF	# lui         $s4, 0xFF
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0x3694FFFF	# ori         $s4, $s4, 0xFFFF
	.word	0x26521C48	# addiu       $s2, $s2, 0x1C48
	.word	0x26736280	# addiu       $s3, $s3, 0x6280
	.word	0x00008821	# addu        $s1, $zero, $zero
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x85CE6270	# lh          $t6, 0x6270($t6)
	.word	0x0011C880	# sll         $t9, $s1, 2
	.word	0x000E7C00	# sll         $t7, $t6, 16
	.word	0x024FC021	# addu        $t8, $s2, $t7
	.word	0x03191021	# addu        $v0, $t8, $t9
	.word	0x8C430000	# lw          $v1, 0x0($v0)
	.word	0x00408021	# addu        $s0, $v0, $zero
	.word	0x00033200	# sll         $a2, $v1, 8
	.word	0x00063202	# srl         $a2, $a2, 8
	.word	0x02602021	# addu        $a0, $s3, $zero
	jal	FntPrint
	.word	0x00032E02	# srl         $a1, $v1, 24
	.word	0x8E020000	# lw          $v0, 0x0($s0)
	.word	0x00000000	# nop
	.word	0x00024200	# sll         $t0, $v0, 8
	.word	0x00084A02	# srl         $t1, $t0, 8
	.word	0x12890006	# beq         $s4, $t1, . + 4 + (0x6 << 2)
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x00025602	# srl         $t2, $v0, 24
	.word	0x022A8821	# addu        $s1, $s1, $t2
	.word	0x1000FFEA	# b           . + 4 + (-0x16 << 2)
	.word	0x26310001	# addiu       $s1, $s1, 0x1
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x8FB1001C	# lw          $s1, 0x1C($sp)
	.word	0x8FB20020	# lw          $s2, 0x20($sp)
	.word	0x8FB30024	# lw          $s3, 0x24($sp)
	.word	0x8FB40028	# lw          $s4, 0x28($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0030	# addiu       $sp, $sp, 0x30
	.end	gfx_dump_queued_packets
	.set	reorder
