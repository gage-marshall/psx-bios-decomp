/*
 * _addque: NON_MATCHING in src/shell/libgpu/sys.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	_addque 2
_addque:
	.frame	$sp, 0, $31
	.word	0x27BDFFE0	# addiu       $sp, $sp, -0x20
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0x3C108008	# lui         $s0, 0x8008
	.word	0x8E1092D8	# lw          $s0, -0x6D28($s0)
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0xAFA40020	# sw          $a0, 0x20($sp)
	.word	0xAFA50024	# sw          $a1, 0x24($sp)
	.word	0xAFA60028	# sw          $a2, 0x28($sp)
	jal	gpu_timeout_arm
	.word	0x3210003F	# andi        $s0, $s0, 0x3F
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE92DC	# lw          $t6, -0x6D24($t6)
	.word	0x00000000	# nop
	.word	0x160E000D	# bne         $s0, $t6, . + 4 + (0xD << 2)
	.word	0x8FB80020	# lw          $t8, 0x20($sp)
	jal	gpu_timeout_check
	.word	0x00000000	# nop
	.word	0x10400003	# beqz        $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000038	# b           . + 4 + (0x38 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF92DC	# lw          $t7, -0x6D24($t7)
	.word	0x00000000	# nop
	.word	0x120FFFF6	# beq         $s0, $t7, . + 4 + (-0xA << 2)
	.word	0x00000000	# nop
	.word	0x8FB80020	# lw          $t8, 0x20($sp)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F3992D8	# lw          $t9, -0x6D28($t9)
	.word	0x3C02800E	# lui         $v0, 0x800E
	.word	0x00194080	# sll         $t0, $t9, 2
	.word	0x01194023	# subu        $t0, $t0, $t9
	.word	0x00084080	# sll         $t0, $t0, 2
	.word	0x01194023	# subu        $t0, $t0, $t9
	.word	0x00084080	# sll         $t0, $t0, 2
	.word	0x2442DED8	# addiu       $v0, $v0, -0x2128
	.word	0x00484821	# addu        $t1, $v0, $t0
	.word	0xAD380000	# sw          $t8, 0x0($t1)
	.word	0x8FAA0024	# lw          $t2, 0x24($sp)
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6B92D8	# lw          $t3, -0x6D28($t3)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x000B6080	# sll         $t4, $t3, 2
	.word	0x018B6023	# subu        $t4, $t4, $t3
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x018B6023	# subu        $t4, $t4, $t3
	.word	0x000C6080	# sll         $t4, $t4, 2
	.word	0x004C6821	# addu        $t5, $v0, $t4
	.word	0xADAA0004	# sw          $t2, 0x4($t5)
	.word	0x8FAE0028	# lw          $t6, 0x28($sp)
	.word	0x8DEF92D8	# lw          $t7, -0x6D28($t7)
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x000FC880	# sll         $t9, $t7, 2
	.word	0x032FC823	# subu        $t9, $t9, $t7
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x032FC823	# subu        $t9, $t9, $t7
	.word	0x0019C880	# sll         $t9, $t9, 2
	.word	0x00594021	# addu        $t0, $v0, $t9
	.word	0xAD0E0008	# sw          $t6, 0x8($t0)
	.word	0x8F1892F0	# lw          $t8, -0x6D10($t8)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC3092D8	# sw          $s0, -0x6D28($at)
	.word	0x8F090000	# lw          $t1, 0x0($t8)
	.word	0x3C010100	# lui         $at, 0x100
	.word	0x01215824	# and         $t3, $t1, $at
	.word	0x15600003	# bnez        $t3, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	jal	_exeque
	.word	0x00000000	# nop
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8C92D8	# lw          $t4, -0x6D28($t4)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4A92DC	# lw          $t2, -0x6D24($t2)
	.word	0x00000000	# nop
	.word	0x018A1023	# subu        $v0, $t4, $t2
	.word	0x3042003F	# andi        $v0, $v0, 0x3F
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0020	# addiu       $sp, $sp, 0x20
	.end	_addque
	.set	reorder
