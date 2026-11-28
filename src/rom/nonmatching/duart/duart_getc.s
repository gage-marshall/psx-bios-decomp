/*
 * duart_getc: NON_MATCHING in src/rom/duart.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	duart_getc 2
duart_getc:
	.frame	$sp, 0, $31
	.word	0x27BDFFB8	# addiu       $sp, $sp, -0x48
	.word	0xAFA40048	# sw          $a0, 0x48($sp)
	.word	0x8FAE0048	# lw          $t6, 0x48($sp)
	.word	0x3C03A001	# lui         $v1, 0xA001
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x006F1821	# addu        $v1, $v1, $t7
	.word	0x8C63A028	# lw          $v1, -0x5FD8($v1)
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x90620001	# lbu         $v0, 0x1($v1)
	.word	0x00000000	# nop
	.word	0x30580001	# andi        $t8, $v0, 0x1
	.word	0x17000004	# bnez        $t8, . + 4 + (0x4 << 2)
	.word	0x30590010	# andi        $t9, $v0, 0x10
	.word	0x1000007A	# b           . + 4 + (0x7A << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x30590010	# andi        $t9, $v0, 0x10
	.word	0x13200039	# beqz        $t9, . + 4 + (0x39 << 2)
	.word	0x305900C0	# andi        $t9, $v0, 0xC0
	.word	0x90680001	# lbu         $t0, 0x1($v1)
	.word	0x2402270F	# addiu       $v0, $zero, 0x270F
	.word	0x31090001	# andi        $t1, $t0, 0x1
	.word	0x1120002F	# beqz        $t1, . + 4 + (0x2F << 2)
	.word	0x24180040	# addiu       $t8, $zero, 0x40
	.word	0x240A001E	# addiu       $t2, $zero, 0x1E
	.word	0xAFAA0034	# sw          $t2, 0x34($sp)
	.word	0x8FAB0034	# lw          $t3, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x256CFFFF	# addiu       $t4, $t3, -0x1
	.word	0xAFAC0034	# sw          $t4, 0x34($sp)
	.word	0x8FAD0034	# lw          $t5, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x19A00009	# blez        $t5, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x8FAE0034	# lw          $t6, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x25CFFFFF	# addiu       $t7, $t6, -0x1
	.word	0xAFAF0034	# sw          $t7, 0x34($sp)
	.word	0x8FB80034	# lw          $t8, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x1F00FFFA	# bgtz        $t8, . + 4 + (-0x6 << 2)
	.word	0x8FAE0034	# lw          $t6, 0x34($sp)
	.word	0x90600003	# lbu         $zero, 0x3($v1)
	.word	0x2419001E	# addiu       $t9, $zero, 0x1E
	.word	0xAFB90030	# sw          $t9, 0x30($sp)
	.word	0x8FA80030	# lw          $t0, 0x30($sp)
	.word	0x00000000	# nop
	.word	0x2509FFFF	# addiu       $t1, $t0, -0x1
	.word	0xAFA90030	# sw          $t1, 0x30($sp)
	.word	0x8FAA0030	# lw          $t2, 0x30($sp)
	.word	0x00000000	# nop
	.word	0x19400009	# blez        $t2, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x8FAB0030	# lw          $t3, 0x30($sp)
	.word	0x00000000	# nop
	.word	0x256CFFFF	# addiu       $t4, $t3, -0x1
	.word	0xAFAC0030	# sw          $t4, 0x30($sp)
	.word	0x8FAD0030	# lw          $t5, 0x30($sp)
	.word	0x00000000	# nop
	.word	0x1DA0FFFA	# bgtz        $t5, . + 4 + (-0x6 << 2)
	.word	0x8FAB0030	# lw          $t3, 0x30($sp)
	.word	0x2442FFFF	# addiu       $v0, $v0, -0x1
	.word	0x18400007	# blez        $v0, . + 4 + (0x7 << 2)
	.word	0x24180040	# addiu       $t8, $zero, 0x40
	.word	0x906E0001	# lbu         $t6, 0x1($v1)
	.word	0x00000000	# nop
	.word	0x31CF0001	# andi        $t7, $t6, 0x1
	.word	0x15E0FFD5	# bnez        $t7, . + 4 + (-0x2B << 2)
	.word	0x240A001E	# addiu       $t2, $zero, 0x1E
	.word	0x24180040	# addiu       $t8, $zero, 0x40
	jal	delay4_rom
	.word	0xA0780002	# sb          $t8, 0x2($v1)
	.word	0x10000040	# b           . + 4 + (0x40 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x305900C0	# andi        $t9, $v0, 0xC0
	.word	0x13200029	# beqz        $t9, . + 4 + (0x29 << 2)
	.word	0x00000000	# nop
	.word	0x24080050	# addiu       $t0, $zero, 0x50
	.word	0xA0680002	# sb          $t0, 0x2($v1)
	jal	delay4_rom
	.word	0xAFA30044	# sw          $v1, 0x44($sp)
	.word	0x8FA30044	# lw          $v1, 0x44($sp)
	.word	0x24090040	# addiu       $t1, $zero, 0x40
	jal	delay4_rom
	.word	0xA0690002	# sb          $t1, 0x2($v1)
	.word	0x8FAA0048	# lw          $t2, 0x48($sp)
	.word	0x3C0CA001	# lui         $t4, 0xA001
	.word	0x258CA020	# addiu       $t4, $t4, -0x5FE0
	.word	0x000A5880	# sll         $t3, $t2, 2
	.word	0x016C1021	# addu        $v0, $t3, $t4
	.word	0x8C440000	# lw          $a0, 0x0($v0)
	jal	duart_prev_baud
	.word	0xAFA20024	# sw          $v0, 0x24($sp)
	.word	0x8FAD0024	# lw          $t5, 0x24($sp)
	jal	delay4_rom
	.word	0xADA20000	# sw          $v0, 0x0($t5)
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0x8FA40048	# lw          $a0, 0x48($sp)
	jal	duart_set_baud
	.word	0xAC2EA030	# sw          $t6, -0x5FD0($at)
	.word	0x8FA20024	# lw          $v0, 0x24($sp)
	.word	0x3C0FA001	# lui         $t7, 0xA001
	.word	0x25EFA020	# addiu       $t7, $t7, -0x5FE0
	.word	0x104F0004	# beq         $v0, $t7, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x3C05BFC1	# lui         $a1, 0xBFC1
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x24A5E584	# addiu       $a1, $a1, -0x1A7C
	.word	0x3C05BFC1	# lui         $a1, 0xBFC1
	.word	0x24A5E590	# addiu       $a1, $a1, -0x1A70
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	.word	0x8C460000	# lw          $a2, 0x0($v0)
	jal	printf
	.word	0x2484E568	# addiu       $a0, $a0, -0x1A98
	.word	0x10000015	# b           . + 4 + (0x15 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x90640003	# lbu         $a0, 0x3($v1)
	.word	0x2418001E	# addiu       $t8, $zero, 0x1E
	.word	0xAFB80028	# sw          $t8, 0x28($sp)
	.word	0x8FB90028	# lw          $t9, 0x28($sp)
	.word	0x00000000	# nop
	.word	0x2728FFFF	# addiu       $t0, $t9, -0x1
	.word	0xAFA80028	# sw          $t0, 0x28($sp)
	.word	0x8FA90028	# lw          $t1, 0x28($sp)
	.word	0x00000000	# nop
	.word	0x1920000A	# blez        $t1, . + 4 + (0xA << 2)
	.word	0x34820100	# ori         $v0, $a0, 0x100
	.word	0x8FAA0028	# lw          $t2, 0x28($sp)
	.word	0x00000000	# nop
	.word	0x254BFFFF	# addiu       $t3, $t2, -0x1
	.word	0xAFAB0028	# sw          $t3, 0x28($sp)
	.word	0x8FAC0028	# lw          $t4, 0x28($sp)
	.word	0x00000000	# nop
	.word	0x1D80FFFA	# bgtz        $t4, . + 4 + (-0x6 << 2)
	.word	0x8FAA0028	# lw          $t2, 0x28($sp)
	.word	0x34820100	# ori         $v0, $a0, 0x100
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0048	# addiu       $sp, $sp, 0x48
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	duart_getc
	.set	reorder
