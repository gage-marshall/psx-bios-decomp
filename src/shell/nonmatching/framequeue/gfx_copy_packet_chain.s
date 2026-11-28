/*
 * gfx_copy_packet_chain: NON_MATCHING in src/shell/framequeue.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	gfx_copy_packet_chain 2
gfx_copy_packet_chain:
	.frame	$sp, 0, $31
	.word	0x27BDFFD0	# addiu       $sp, $sp, -0x30
	.word	0xAFB40028	# sw          $s4, 0x28($sp)
	.word	0xAFB30024	# sw          $s3, 0x24($sp)
	.word	0xAFB20020	# sw          $s2, 0x20($sp)
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0x00A09821	# addu        $s3, $a1, $zero
	.word	0xAFB1001C	# sw          $s1, 0x1C($sp)
	.word	0x3C1400FF	# lui         $s4, 0xFF
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x00808821	# addu        $s1, $a0, $zero
	.word	0x3694FFFF	# ori         $s4, $s4, 0xFFFF
	.word	0x02609021	# addu        $s2, $s3, $zero
	.word	0x8E230000	# lw          $v1, 0x0($s1)
	.word	0x00000000	# nop
	.word	0x00031E02	# srl         $v1, $v1, 24
	.word	0x02037021	# addu        $t6, $s0, $v1
	.word	0x2DC14000	# sltiu       $at, $t6, 0x4000
	.word	0x10200028	# beqz        $at, . + 4 + (0x28 << 2)
	.word	0x00000000	# nop
	.word	0x00107880	# sll         $t7, $s0, 2
	.word	0x026F2021	# addu        $a0, $s3, $t7
	.word	0x00809021	# addu        $s2, $a0, $zero
	.word	0x8E420000	# lw          $v0, 0x0($s2)
	.word	0x24840004	# addiu       $a0, $a0, 0x4
	.word	0x0002C602	# srl         $t8, $v0, 24
	.word	0x0078C826	# xor         $t9, $v1, $t8
	.word	0x00194600	# sll         $t0, $t9, 24
	.word	0x01024826	# xor         $t1, $t0, $v0
	.word	0xAE490000	# sw          $t1, 0x0($s2)
	.word	0x8E250000	# lw          $a1, 0x0($s1)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x00051E02	# srl         $v1, $a1, 24
	.word	0x10600009	# beqz        $v1, . + 4 + (0x9 << 2)
	.word	0x00055A00	# sll         $t3, $a1, 8
	.word	0x26250004	# addiu       $a1, $s1, 0x4
	jal	gfx_copy_words
	.word	0x00603021	# addu        $a2, $v1, $zero
	.word	0x8E250000	# lw          $a1, 0x0($s1)
	.word	0x00000000	# nop
	.word	0x00055602	# srl         $t2, $a1, 24
	.word	0x020A8021	# addu        $s0, $s0, $t2
	.word	0x00055A00	# sll         $t3, $a1, 8
	.word	0x000B6202	# srl         $t4, $t3, 8
	.word	0x128C000E	# beq         $s4, $t4, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x8E420000	# lw          $v0, 0x0($s2)
	.word	0x00106880	# sll         $t5, $s0, 2
	.word	0x026D7021	# addu        $t6, $s3, $t5
	.word	0x01C27826	# xor         $t7, $t6, $v0
	.word	0x000FC200	# sll         $t8, $t7, 8
	.word	0x0018CA02	# srl         $t9, $t8, 8
	.word	0x03224026	# xor         $t0, $t9, $v0
	.word	0xAE480000	# sw          $t0, 0x0($s2)
	.word	0x8E310000	# lw          $s1, 0x0($s1)
	.word	0x00000000	# nop
	.word	0x00118A00	# sll         $s1, $s1, 8
	.word	0x1000FFD3	# b           . + 4 + (-0x2D << 2)
	.word	0x00118A02	# srl         $s1, $s1, 8
	.word	0x8E490000	# lw          $t1, 0x0($s2)
	.word	0x3C01FF00	# lui         $at, 0xFF00
	.word	0x01345024	# and         $t2, $t1, $s4
	.word	0xAE4A0000	# sw          $t2, 0x0($s2)
	.word	0x8E4B0000	# lw          $t3, 0x0($s2)
	.word	0x00000000	# nop
	.word	0x01616024	# and         $t4, $t3, $at
	.word	0x028C6825	# or          $t5, $s4, $t4
	.word	0xAE4D0000	# sw          $t5, 0x0($s2)
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8FB40028	# lw          $s4, 0x28($sp)
	.word	0x8FB30024	# lw          $s3, 0x24($sp)
	.word	0x8FB20020	# lw          $s2, 0x20($sp)
	.word	0x8FB1001C	# lw          $s1, 0x1C($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0030	# addiu       $sp, $sp, 0x30
	.end	gfx_copy_packet_chain
	.set	reorder
