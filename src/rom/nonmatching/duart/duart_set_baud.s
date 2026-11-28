/*
 * duart_set_baud: NON_MATCHING in src/rom/duart.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	duart_set_baud 2
duart_set_baud:
	.frame	$sp, 0, $31
	.word	0x27BDFFA8	# addiu       $sp, $sp, -0x58
	.word	0xAFA40058	# sw          $a0, 0x58($sp)
	.word	0x8FAE0058	# lw          $t6, 0x58($sp)
	.word	0x3C18A001	# lui         $t8, 0xA001
	.word	0x2718A020	# addiu       $t8, $t8, -0x5FE0
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0x01F81821	# addu        $v1, $t7, $t8
	.word	0x8C640000	# lw          $a0, 0x0($v1)
	jal	duart_baud_code
	.word	0xAFA30030	# sw          $v1, 0x30($sp)
	.word	0x8FA30030	# lw          $v1, 0x30($sp)
	.word	0x04400071	# bltz        $v0, . + 4 + (0x71 << 2)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FA80058	# lw          $t0, 0x58($sp)
	.word	0xAFB0002C	# sw          $s0, 0x2C($sp)
	.word	0x3C10A001	# lui         $s0, 0xA001
	.word	0x00084880	# sll         $t1, $t0, 2
	.word	0x8C6A0000	# lw          $t2, 0x0($v1)
	.word	0x02098021	# addu        $s0, $s0, $t1
	.word	0x0002C900	# sll         $t9, $v0, 4
	.word	0x8E10A028	# lw          $s0, -0x5FD8($s0)
	.word	0x2401006E	# addiu       $at, $zero, 0x6E
	.word	0x15410004	# bne         $t2, $at, . + 4 + (0x4 << 2)
	.word	0x00592025	# or          $a0, $v0, $t9
	.word	0x240B000F	# addiu       $t3, $zero, 0xF
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0xA3AB0040	# sb          $t3, 0x40($sp)
	.word	0x240C0007	# addiu       $t4, $zero, 0x7
	.word	0xA3AC0040	# sb          $t4, 0x40($sp)
	.word	0x240D0093	# addiu       $t5, $zero, 0x93
	.word	0xA3AD0044	# sb          $t5, 0x44($sp)
	jal	delay4_rom
	.word	0xA2040001	# sb          $a0, 0x1($s0)
	.word	0x240E0010	# addiu       $t6, $zero, 0x10
	jal	delay4_rom
	.word	0xA20E0002	# sb          $t6, 0x2($s0)
	.word	0x93AF0044	# lbu         $t7, 0x44($sp)
	jal	delay4_rom
	.word	0xA20F0000	# sb          $t7, 0x0($s0)
	.word	0x93B80040	# lbu         $t8, 0x40($sp)
	jal	delay4_rom
	.word	0xA2180000	# sb          $t8, 0x0($s0)
	.word	0x3C08BFC1	# lui         $t0, 0xBFC1
	.word	0x8D08E530	# lw          $t0, -0x1AD0($t0)
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	jal	delay4_rom
	.word	0xA119000E	# sb          $t9, 0xE($t0)
	.word	0x8FA40058	# lw          $a0, 0x58($sp)
	jal	post_code
	.word	0x2484000A	# addiu       $a0, $a0, 0xA
	.word	0x24097530	# addiu       $t1, $zero, 0x7530
	.word	0xAFA9003C	# sw          $t1, 0x3C($sp)
	.word	0x8FAA003C	# lw          $t2, 0x3C($sp)
	.word	0x00000000	# nop
	.word	0x254BFFFF	# addiu       $t3, $t2, -0x1
	.word	0xAFAB003C	# sw          $t3, 0x3C($sp)
	.word	0x8FAC003C	# lw          $t4, 0x3C($sp)
	.word	0x00000000	# nop
	.word	0x19800009	# blez        $t4, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x8FAD003C	# lw          $t5, 0x3C($sp)
	.word	0x00000000	# nop
	.word	0x25AEFFFF	# addiu       $t6, $t5, -0x1
	.word	0xAFAE003C	# sw          $t6, 0x3C($sp)
	.word	0x8FAF003C	# lw          $t7, 0x3C($sp)
	.word	0x00000000	# nop
	.word	0x1DE0FFFA	# bgtz        $t7, . + 4 + (-0x6 << 2)
	.word	0x8FAD003C	# lw          $t5, 0x3C($sp)
	.word	0x92020001	# lbu         $v0, 0x1($s0)
	.word	0x240303E7	# addiu       $v1, $zero, 0x3E7
	.word	0x30580001	# andi        $t8, $v0, 0x1
	.word	0x1300001D	# beqz        $t8, . + 4 + (0x1D << 2)
	.word	0x240F0050	# addiu       $t7, $zero, 0x50
	.word	0x2419012C	# addiu       $t9, $zero, 0x12C
	.word	0xAFB90038	# sw          $t9, 0x38($sp)
	.word	0x8FA80038	# lw          $t0, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x2509FFFF	# addiu       $t1, $t0, -0x1
	.word	0xAFA90038	# sw          $t1, 0x38($sp)
	.word	0x8FAA0038	# lw          $t2, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x19400009	# blez        $t2, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x8FAB0038	# lw          $t3, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x256CFFFF	# addiu       $t4, $t3, -0x1
	.word	0xAFAC0038	# sw          $t4, 0x38($sp)
	.word	0x8FAD0038	# lw          $t5, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x1DA0FFFA	# bgtz        $t5, . + 4 + (-0x6 << 2)
	.word	0x8FAB0038	# lw          $t3, 0x38($sp)
	.word	0x92000003	# lbu         $zero, 0x3($s0)
	.word	0x2463FFFF	# addiu       $v1, $v1, -0x1
	.word	0x18600007	# blez        $v1, . + 4 + (0x7 << 2)
	.word	0x240F0050	# addiu       $t7, $zero, 0x50
	.word	0x92020001	# lbu         $v0, 0x1($s0)
	.word	0x00000000	# nop
	.word	0x304E0001	# andi        $t6, $v0, 0x1
	.word	0x15C0FFE7	# bnez        $t6, . + 4 + (-0x19 << 2)
	.word	0x2419012C	# addiu       $t9, $zero, 0x12C
	.word	0x240F0050	# addiu       $t7, $zero, 0x50
	jal	delay4_rom
	.word	0xA20F0002	# sb          $t7, 0x2($s0)
	.word	0x24180040	# addiu       $t8, $zero, 0x40
	jal	delay4_rom
	.word	0xA2180002	# sb          $t8, 0x2($s0)
	.word	0x8FB90058	# lw          $t9, 0x58($sp)
	.word	0x3C09A001	# lui         $t1, 0xA001
	.word	0x00194100	# sll         $t0, $t9, 4
	.word	0x01194021	# addu        $t0, $t0, $t9
	.word	0x00084080	# sll         $t0, $t0, 2
	.word	0x01194023	# subu        $t0, $t0, $t9
	.word	0x00084080	# sll         $t0, $t0, 2
	.word	0x3C0AA001	# lui         $t2, 0xA001
	.word	0x254ABF54	# addiu       $t2, $t2, -0x40AC
	.word	0x2529BF48	# addiu       $t1, $t1, -0x40B8
	.word	0x01091821	# addu        $v1, $t0, $t1
	.word	0x010A1021	# addu        $v0, $t0, $t2
	.word	0xAC620008	# sw          $v0, 0x8($v1)
	.word	0xAC620004	# sw          $v0, 0x4($v1)
	jal	post_code
	.word	0x2404000B	# addiu       $a0, $zero, 0xB
	.word	0x8FB0002C	# lw          $s0, 0x2C($sp)
	.word	0x00000000	# nop
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x27BD0058	# addiu       $sp, $sp, 0x58
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	duart_set_baud
	.set	reorder
