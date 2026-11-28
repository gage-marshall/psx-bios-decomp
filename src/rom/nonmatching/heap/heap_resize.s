/*
 * heap_resize: NON_MATCHING in src/rom/heap.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	heap_resize 2
heap_resize:
	.frame	$sp, 0, $31
	.word	0x24A50001	# addiu       $a1, $a1, 0x1
	.word	0x8C8EFFFC	# lw          $t6, -0x4($a0)
	.word	0x24A50001	# addiu       $a1, $a1, 0x1
	.word	0x240AFFFE	# addiu       $t2, $zero, -0x2
	.word	0x24A50001	# addiu       $a1, $a1, 0x1
	.word	0x2401FFFC	# addiu       $at, $zero, -0x4
	.word	0x154E0003	# bne         $t2, $t6, . + 4 + (0x3 << 2)
	.word	0x00A12824	# and         $a1, $a1, $at
	.word	0x03E00008	# jr          $ra
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x2482FFFC	# addiu       $v0, $a0, -0x4
	.word	0x8C460000	# lw          $a2, 0x0($v0)
	.word	0x00801821	# addu        $v1, $a0, $zero
	.word	0x00CA4024	# and         $t0, $a2, $t2
	.word	0x0105082B	# sltu        $at, $t0, $a1
	.word	0x10200038	# beqz        $at, . + 4 + (0x38 << 2)
	.word	0x2401FFFC	# addiu       $at, $zero, -0x4
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x3C09A001	# lui         $t1, 0xA001
	.word	0x8D299008	# lw          $t1, -0x6FF8($t1)
	.word	0x8C870000	# lw          $a3, 0x0($a0)
	.word	0x01003021	# addu        $a2, $t0, $zero
	.word	0x00077882	# srl         $t7, $a3, 2
	.word	0x000FC080	# sll         $t8, $t7, 2
	.word	0x00982021	# addu        $a0, $a0, $t8
	.word	0x8C870004	# lw          $a3, 0x4($a0)
	.word	0x24840004	# addiu       $a0, $a0, 0x4
	.word	0x11470008	# beq         $t2, $a3, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x30F90001	# andi        $t9, $a3, 0x1
	.word	0x17200005	# bnez        $t9, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x8C460000	# lw          $a2, 0x0($v0)
	.word	0x2401FFFE	# addiu       $at, $zero, -0x2
	.word	0x10000024	# b           . + 4 + (0x24 << 2)
	.word	0x00C14024	# and         $t0, $a2, $at
	.word	0x15470014	# bne         $t2, $a3, . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	.word	0x01245823	# subu        $t3, $t1, $a0
	.word	0x000B6083	# sra         $t4, $t3, 2
	.word	0x258DFFFC	# addiu       $t5, $t4, -0x4
	.word	0x00A64023	# subu        $t0, $a1, $a2
	.word	0x01A8082B	# sltu        $at, $t5, $t0
	.word	0x10200006	# beqz        $at, . + 4 + (0x6 << 2)
	.word	0x00087082	# srl         $t6, $t0, 2
	.word	0x8C460000	# lw          $a2, 0x0($v0)
	.word	0x2401FFFE	# addiu       $at, $zero, -0x2
	.word	0x10000017	# b           . + 4 + (0x17 << 2)
	.word	0x00C14024	# and         $t0, $a2, $at
	.word	0x00087082	# srl         $t6, $t0, 2
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x008FC021	# addu        $t8, $a0, $t7
	.word	0xAF0A0000	# sw          $t2, 0x0($t8)
	.word	0x35190001	# ori         $t9, $t0, 0x1
	.word	0xAC990000	# sw          $t9, 0x0($a0)
	.word	0x8C870000	# lw          $a3, 0x0($a0)
	.word	0x00000000	# nop
	.word	0x8C4B0000	# lw          $t3, 0x0($v0)
	.word	0x00EA6024	# and         $t4, $a3, $t2
	.word	0x016C6821	# addu        $t5, $t3, $t4
	.word	0xAC4D0000	# sw          $t5, 0x0($v0)
	.word	0x8C870000	# lw          $a3, 0x0($a0)
	.word	0x00000000	# nop
	.word	0x00EA7024	# and         $t6, $a3, $t2
	.word	0x00CE3021	# addu        $a2, $a2, $t6
	.word	0x00C5082B	# sltu        $at, $a2, $a1
	.word	0x1420FFD4	# bnez        $at, . + 4 + (-0x2C << 2)
	.word	0x00077882	# srl         $t7, $a3, 2
	.word	0x8C460000	# lw          $a2, 0x0($v0)
	.word	0x2401FFFE	# addiu       $at, $zero, -0x2
	.word	0x00C14024	# and         $t0, $a2, $at
	.word	0x2401FFFC	# addiu       $at, $zero, -0x4
	.word	0x00C17824	# and         $t7, $a2, $at
	.word	0x00AF082B	# sltu        $at, $a1, $t7
	.word	0x10200015	# beqz        $at, . + 4 + (0x15 << 2)
	.word	0x0105082B	# sltu        $at, $t0, $a1
	.word	0x04A10002	# bgez        $a1, . + 4 + (0x2 << 2)
	.word	0x00A00821	# addu        $at, $a1, $zero
	.word	0x24210003	# addiu       $at, $at, 0x3
	.word	0x0001C083	# sra         $t8, $at, 2
	.word	0x0018C880	# sll         $t9, $t8, 2
	.word	0x01055823	# subu        $t3, $t0, $a1
	.word	0x256CFFFC	# addiu       $t4, $t3, -0x4
	.word	0x00592021	# addu        $a0, $v0, $t9
	.word	0xAC8C0004	# sw          $t4, 0x4($a0)
	.word	0x8C8D0004	# lw          $t5, 0x4($a0)
	.word	0x00000000	# nop
	.word	0x35AE0001	# ori         $t6, $t5, 0x1
	.word	0xAC8E0004	# sw          $t6, 0x4($a0)
	.word	0x8C4F0000	# lw          $t7, 0x0($v0)
	.word	0x00000000	# nop
	.word	0x31F80001	# andi        $t8, $t7, 0x1
	.word	0x00B8C825	# or          $t9, $a1, $t8
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0xAC590000	# sw          $t9, 0x0($v0)
	.word	0x0105082B	# sltu        $at, $t0, $a1
	.word	0x10200003	# beqz        $at, . + 4 + (0x3 << 2)
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	heap_resize
	.set	reorder
