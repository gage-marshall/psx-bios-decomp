/*
 * cmd_dir: NON_MATCHING in src/dtlh2000/rom/filecmd.c; its words as the ROM has them (dtlh2000).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cmd_dir 2
cmd_dir:
	.frame	$sp, 0, $31
	.word	0x27BDFF00	# addiu       $sp, $sp, -0x100
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFB60020	# sw          $s6, 0x20($sp)
	.word	0x00801821	# addu        $v1, $a0, $zero
	.word	0x8C6E0000	# lw          $t6, 0x0($v1)
	.word	0x00000000	# nop
	.word	0x29C10002	# slti        $at, $t6, 0x2
	.word	0x10200007	# beqz        $at, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x3C05BFC1	# lui         $a1, 0xBFC1
	.word	0x24A55310	# addiu       $a1, $a1, 0x5310
	jal	strcpy
	.word	0x27A4004C	# addiu       $a0, $sp, 0x4C
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x8C650018	# lw          $a1, 0x18($v1)
	jal	strcpy
	.word	0x27A4004C	# addiu       $a0, $sp, 0x4C
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	jal	printf
	.word	0x24845318	# addiu       $a0, $a0, 0x5318
	.word	0x27A4004C	# addiu       $a0, $sp, 0x4C
	jal	B_firstfile
	.word	0x27A500D8	# addiu       $a1, $sp, 0xD8
	.word	0x27B600D8	# addiu       $s6, $sp, 0xD8
	.word	0x14560052	# bne         $v0, $s6, . + 4 + (0x52 << 2)
	.word	0x00000000	# nop
	.word	0xAFB00040	# sw          $s0, 0x40($sp)
	.word	0xAFB1003C	# sw          $s1, 0x3C($sp)
	.word	0xAFB20038	# sw          $s2, 0x38($sp)
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	.word	0xAFB30034	# sw          $s3, 0x34($sp)
	.word	0xAFB40030	# sw          $s4, 0x30($sp)
	.word	0xAFB5002C	# sw          $s5, 0x2C($sp)
	jal	printf
	.word	0x24845328	# addiu       $a0, $a0, 0x5328
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	jal	printf
	.word	0x24845370	# addiu       $a0, $a0, 0x5370
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	jal	printf
	.word	0x248453B8	# addiu       $a0, $a0, 0x53B8
	.word	0x3C10BFC1	# lui         $s0, 0xBFC1
	.word	0x3C13BFC1	# lui         $s3, 0xBFC1
	.word	0x3C15BFC1	# lui         $s5, 0xBFC1
	.word	0x26B5540C	# addiu       $s5, $s5, 0x540C
	.word	0x26735400	# addiu       $s3, $s3, 0x5400
	.word	0x26104EA0	# addiu       $s0, $s0, 0x4EA0
	.word	0x24120001	# addiu       $s2, $zero, 0x1
	.word	0x24110020	# addiu       $s1, $zero, 0x20
	.word	0x241400A0	# addiu       $s4, $zero, 0xA0
	.word	0x83AF00D8	# lb          $t7, 0xD8($sp)
	.word	0x02C01821	# addu        $v1, $s6, $zero
	.word	0x11E00010	# beqz        $t7, . + 4 + (0x10 << 2)
	.word	0x00000000	# nop
	.word	0x27B800D8	# addiu       $t8, $sp, 0xD8
	.word	0x83020000	# lb          $v0, 0x0($t8)
	.word	0x00000000	# nop
	.word	0x305900FF	# andi        $t9, $v0, 0xFF
	.word	0x02194021	# addu        $t0, $s0, $t9
	.word	0x81090001	# lb          $t1, 0x1($t0)
	.word	0x00000000	# nop
	.word	0x312A0097	# andi        $t2, $t1, 0x97
	.word	0x15400002	# bnez        $t2, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0xA0710000	# sb          $s1, 0x0($v1)
	.word	0x80620001	# lb          $v0, 0x1($v1)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x1440FFF6	# bnez        $v0, . + 4 + (-0xA << 2)
	.word	0x305900FF	# andi        $t9, $v0, 0xFF
	jal	strlen
	.word	0x02C02021	# addu        $a0, $s6, $zero
	.word	0x10400014	# beqz        $v0, . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	.word	0x02602021	# addu        $a0, $s3, $zero
	.word	0x02402821	# addu        $a1, $s2, $zero
	jal	printf
	.word	0x02C03021	# addu        $a2, $s6, $zero
	.word	0x8FAB00EC	# lw          $t3, 0xEC($sp)
	.word	0x00000000	# nop
	.word	0x15740004	# bne         $t3, $s4, . + 4 + (0x4 << 2)
	.word	0x02203821	# addu        $a3, $s1, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x2407002A	# addiu       $a3, $zero, 0x2A
	.word	0x02203821	# addu        $a3, $s1, $zero
	.word	0x8FA200F8	# lw          $v0, 0xF8($sp)
	.word	0x8FA500F0	# lw          $a1, 0xF0($sp)
	.word	0xAFA20010	# sw          $v0, 0x10($sp)
	.word	0x02A02021	# addu        $a0, $s5, $zero
	.word	0xAFA20014	# sw          $v0, 0x14($sp)
	jal	printf
	.word	0x00A03021	# addu        $a2, $a1, $zero
	.word	0x26520001	# addiu       $s2, $s2, 0x1
	jal	B_nextfile
	.word	0x02C02021	# addu        $a0, $s6, $zero
	.word	0x1056FFD4	# beq         $v0, $s6, . + 4 + (-0x2C << 2)
	.word	0x83AF00D8	# lb          $t7, 0xD8($sp)
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	jal	printf
	.word	0x24845428	# addiu       $a0, $a0, 0x5428
	.word	0x8FB00040	# lw          $s0, 0x40($sp)
	.word	0x8FB1003C	# lw          $s1, 0x3C($sp)
	.word	0x8FB20038	# lw          $s2, 0x38($sp)
	.word	0x8FB30034	# lw          $s3, 0x34($sp)
	.word	0x8FB40030	# lw          $s4, 0x30($sp)
	.word	0x8FB5002C	# lw          $s5, 0x2C($sp)
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	jal	printf
	.word	0x24845470	# addiu       $a0, $a0, 0x5470
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB60020	# lw          $s6, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0100	# addiu       $sp, $sp, 0x100
	.end	cmd_dir
	.set	reorder
