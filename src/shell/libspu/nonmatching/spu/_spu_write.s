/*
 * _spu_write: NON_MATCHING in src/shell/libspu/spu.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	_spu_write 2
_spu_write:
	.frame	$sp, 0, $31
	.word	0x27BDFFA8	# addiu       $sp, $sp, -0x58
	.word	0xAFB1001C	# sw          $s1, 0x1C($sp)
	.word	0x3C118008	# lui         $s1, 0x8008
	.word	0x8E3197E0	# lw          $s1, -0x6820($s1)
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	.word	0xAFB50028	# sw          $s5, 0x28($sp)
	.word	0xAFB40024	# sw          $s4, 0x24($sp)
	.word	0xAFB20020	# sw          $s2, 0x20($sp)
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0x963501AE	# lhu         $s5, 0x1AE($s1)
	.word	0x3C0E800E	# lui         $t6, 0x800E
	.word	0x95CEEE64	# lhu         $t6, -0x119C($t6)
	.word	0x32B507FF	# andi        $s5, $s5, 0x7FF
	.word	0x00A0A021	# addu        $s4, $a1, $zero
	.word	0x32B5FFFF	# andi        $s5, $s5, 0xFFFF
	.word	0x00808021	# addu        $s0, $a0, $zero
	jal	spu_delay
	.word	0xA62E01A6	# sh          $t6, 0x1A6($s1)
	.word	0x962F01AE	# lhu         $t7, 0x1AE($s1)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x31F807FF	# andi        $t8, $t7, 0x7FF
	.word	0x12B80015	# beq         $s5, $t8, . + 4 + (0x15 << 2)
	.word	0x00000000	# nop
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x2A411389	# slti        $at, $s2, 0x1389
	.word	0x1420000B	# bnez        $at, . + 4 + (0xB << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0xAC32EE60	# sw          $s2, -0x11A0($at)
	.word	0x24A59874	# addiu       $a1, $a1, -0x678C
	jal	func_8005A950
	.word	0x24849860	# addiu       $a0, $a0, -0x67A0
	.word	0x3C118008	# lui         $s1, 0x8008
	.word	0x8E3197E0	# lw          $s1, -0x6820($s1)
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x963901AE	# lhu         $t9, 0x1AE($s1)
	.word	0x00000000	# nop
	.word	0x332807FF	# andi        $t0, $t9, 0x7FF
	.word	0x16A8FFEF	# bne         $s5, $t0, . + 4 + (-0x11 << 2)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x1280003A	# beqz        $s4, . + 4 + (0x3A << 2)
	.word	0x00000000	# nop
	.word	0xAFB30030	# sw          $s3, 0x30($sp)
	.word	0x2E810041	# sltiu       $at, $s4, 0x41
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x24130040	# addiu       $s3, $zero, 0x40
	.word	0x02809821	# addu        $s3, $s4, $zero
	.word	0x1A600007	# blez        $s3, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x96020000	# lhu         $v0, 0x0($s0)
	.word	0x24630002	# addiu       $v1, $v1, 0x2
	.word	0x0073082A	# slt         $at, $v1, $s3
	.word	0x26100002	# addiu       $s0, $s0, 0x2
	.word	0x1420FFFB	# bnez        $at, . + 4 + (-0x5 << 2)
	.word	0xA62201A8	# sh          $v0, 0x1A8($s1)
	.word	0x962201AA	# lhu         $v0, 0x1AA($s1)
	.word	0x00000000	# nop
	.word	0x3042FFCF	# andi        $v0, $v0, 0xFFCF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x34420010	# ori         $v0, $v0, 0x10
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	jal	spu_delay
	.word	0xA62201AA	# sh          $v0, 0x1AA($s1)
	.word	0x962901AE	# lhu         $t1, 0x1AE($s1)
	.word	0x00000000	# nop
	.word	0x312A0400	# andi        $t2, $t1, 0x400
	.word	0x11400015	# beqz        $t2, . + 4 + (0x15 << 2)
	.word	0x00000000	# nop
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x2A411389	# slti        $at, $s2, 0x1389
	.word	0x1420000B	# bnez        $at, . + 4 + (0xB << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0xAC32EE60	# sw          $s2, -0x11A0($at)
	.word	0x24A5989C	# addiu       $a1, $a1, -0x6764
	jal	func_8005A950
	.word	0x24849888	# addiu       $a0, $a0, -0x6778
	.word	0x3C118008	# lui         $s1, 0x8008
	.word	0x8E3197E0	# lw          $s1, -0x6820($s1)
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x00009021	# addu        $s2, $zero, $zero
	.word	0x962B01AE	# lhu         $t3, 0x1AE($s1)
	.word	0x00000000	# nop
	.word	0x316C0400	# andi        $t4, $t3, 0x400
	.word	0x1580FFEF	# bnez        $t4, . + 4 + (-0x11 << 2)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x00009021	# addu        $s2, $zero, $zero
	jal	spu_delay
	.word	0x00000000	# nop
	jal	spu_delay
	.word	0x00000000	# nop
	.word	0x0293A023	# subu        $s4, $s4, $s3
	.word	0x1680FFCC	# bnez        $s4, . + 4 + (-0x34 << 2)
	.word	0x2E810041	# sltiu       $at, $s4, 0x41
	.word	0x8FB30030	# lw          $s3, 0x30($sp)
	.word	0x00000000	# nop
	.word	0x962201AA	# lhu         $v0, 0x1AA($s1)
	.word	0x00000000	# nop
	.word	0x3042FFCF	# andi        $v0, $v0, 0xFFCF
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0xA62201AA	# sh          $v0, 0x1AA($s1)
	.word	0x962D01AE	# lhu         $t5, 0x1AE($s1)
	.word	0x00000000	# nop
	.word	0x31AE07FF	# andi        $t6, $t5, 0x7FF
	.word	0x16AE0003	# bne         $s5, $t6, . + 4 + (0x3 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x10000013	# b           . + 4 + (0x13 << 2)
	.word	0xAC32EE60	# sw          $s2, -0x11A0($at)
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	.word	0x2A411389	# slti        $at, $s2, 0x1389
	.word	0x14200009	# bnez        $at, . + 4 + (0x9 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0xAC32EE60	# sw          $s2, -0x11A0($at)
	.word	0x24A598C4	# addiu       $a1, $a1, -0x673C
	jal	func_8005A950
	.word	0x248498B0	# addiu       $a0, $a0, -0x6750
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x962F01AE	# lhu         $t7, 0x1AE($s1)
	.word	0x00000000	# nop
	.word	0x31F807FF	# andi        $t8, $t7, 0x7FF
	.word	0x16B8FFF0	# bne         $s5, $t8, . + 4 + (-0x10 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xAC32EE60	# sw          $s2, -0x11A0($at)
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x8FB1001C	# lw          $s1, 0x1C($sp)
	.word	0x8FB20020	# lw          $s2, 0x20($sp)
	.word	0x8FB40024	# lw          $s4, 0x24($sp)
	.word	0x8FB50028	# lw          $s5, 0x28($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0058	# addiu       $sp, $sp, 0x58
	.end	_spu_write
	.set	reorder
