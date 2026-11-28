/*
 * grid_init: NON_MATCHING in src/scph1002/shell/grid.c; its words as the ROM has them (eu20).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	grid_init 2
grid_init:
	.frame	$sp, 0, $31
	.word	0x27BDFF90	# addiu       $sp, $sp, -0x70
	.word	0xAFBE0050	# sw          $fp, 0x50($sp)
	.word	0xAFB60048	# sw          $s6, 0x48($sp)
	.word	0xAFB7004C	# sw          $s7, 0x4C($sp)
	.word	0xAFB40040	# sw          $s4, 0x40($sp)
	.word	0xAFB10034	# sw          $s1, 0x34($sp)
	.word	0xAFBF0054	# sw          $ra, 0x54($sp)
	.word	0xAFB50044	# sw          $s5, 0x44($sp)
	.word	0x8FB10088	# lw          $s1, 0x88($sp)
	.word	0x8FB70080	# lw          $s7, 0x80($sp)
	.word	0x8FB6008C	# lw          $s6, 0x8C($sp)
	.word	0x8FBE0084	# lw          $fp, 0x84($sp)
	.word	0x00A0A021	# addu        $s4, $a1, $zero
	.word	0xAFB20038	# sw          $s2, 0x38($sp)
	.word	0xAFB3003C	# sw          $s3, 0x3C($sp)
	.word	0xAFA60078	# sw          $a2, 0x78($sp)
	.word	0xA494080A	# sh          $s4, 0x80A($a0)
	.word	0x8FAE0078	# lw          $t6, 0x78($sp)
	.word	0x00E0A821	# addu        $s5, $a3, $zero
	.word	0x03D47823	# subu        $t7, $fp, $s4
	.word	0xA4950800	# sh          $s5, 0x800($a0)
	.word	0x01F5C023	# subu        $t8, $t7, $s5
	.word	0xA4970802	# sh          $s7, 0x802($a0)
	.word	0xA48E0808	# sh          $t6, 0x808($a0)
	.word	0xAFB8005C	# sw          $t8, 0x5C($sp)
	.word	0xA4980804	# sh          $t8, 0x804($a0)
	.word	0xA4910806	# sh          $s1, 0x806($a0)
	.word	0x92D90000	# lbu         $t9, 0x0($s6)
	.word	0x00809021	# addu        $s2, $a0, $zero
	.word	0xA099080C	# sb          $t9, 0x80C($a0)
	.word	0x92C80001	# lbu         $t0, 0x1($s6)
	.word	0x24930400	# addiu       $s3, $a0, 0x400
	.word	0xA088080D	# sb          $t0, 0x80D($a0)
	.word	0x92C90002	# lbu         $t1, 0x2($s6)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0xA089080E	# sb          $t1, 0x80E($a0)
	.word	0x8FAA0078	# lw          $t2, 0x78($sp)
	.word	0x00000000	# nop
	.word	0x19400038	# blez        $t2, . + 4 + (0x38 << 2)
	.word	0x8FBF0054	# lw          $ra, 0x54($sp)
	.word	0xAFB00058	# sw          $s0, 0x58($sp)
	.word	0x0051082A	# slt         $at, $v0, $s1
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x00408021	# addu        $s0, $v0, $zero
	.word	0x10000012	# b           . + 4 + (0x12 << 2)
	.word	0xAFA2006C	# sw          $v0, 0x6C($sp)
	.word	0xAFA2006C	# sw          $v0, 0x6C($sp)
	.word	0x8FA2006C	# lw          $v0, 0x6C($sp)
	.word	0x02402021	# addu        $a0, $s2, $zero
	.word	0xAFBE0010	# sw          $fp, 0x10($sp)
	.word	0xAFB10014	# sw          $s1, 0x14($sp)
	.word	0x26520010	# addiu       $s2, $s2, 0x10
	.word	0x02002821	# addu        $a1, $s0, $zero
	.word	0x02A03021	# addu        $a2, $s5, $zero
	.word	0x02E03821	# addu        $a3, $s7, $zero
	jal	grid_make_hline
	.word	0xAFB60018	# sw          $s6, 0x18($sp)
	.word	0x02148021	# addu        $s0, $s0, $s4
	.word	0x0211082A	# slt         $at, $s0, $s1
	.word	0x1420FFF4	# bnez        $at, . + 4 + (-0xC << 2)
	.word	0x8FA2006C	# lw          $v0, 0x6C($sp)
	.word	0x8FB0006C	# lw          $s0, 0x6C($sp)
	.word	0x00000000	# nop
	.word	0x8FA2006C	# lw          $v0, 0x6C($sp)
	.word	0x8FAB005C	# lw          $t3, 0x5C($sp)
	.word	0x00000000	# nop
	.word	0x004B082A	# slt         $at, $v0, $t3
	.word	0x10200014	# beqz        $at, . + 4 + (0x14 << 2)
	.word	0x8FAD0078	# lw          $t5, 0x78($sp)
	.word	0xAFA2006C	# sw          $v0, 0x6C($sp)
	.word	0x8FA2006C	# lw          $v0, 0x6C($sp)
	.word	0x02602021	# addu        $a0, $s3, $zero
	.word	0xAFBE0010	# sw          $fp, 0x10($sp)
	.word	0xAFB10014	# sw          $s1, 0x14($sp)
	.word	0x26730010	# addiu       $s3, $s3, 0x10
	.word	0x02002821	# addu        $a1, $s0, $zero
	.word	0x02A03021	# addu        $a2, $s5, $zero
	.word	0x02E03821	# addu        $a3, $s7, $zero
	jal	grid_make_vline
	.word	0xAFB60018	# sw          $s6, 0x18($sp)
	.word	0x8FAC005C	# lw          $t4, 0x5C($sp)
	.word	0x02148021	# addu        $s0, $s0, $s4
	.word	0x020C082A	# slt         $at, $s0, $t4
	.word	0x1420FFF3	# bnez        $at, . + 4 + (-0xD << 2)
	.word	0x8FA2006C	# lw          $v0, 0x6C($sp)
	.word	0x8FA2006C	# lw          $v0, 0x6C($sp)
	.word	0x00000000	# nop
	.word	0x8FAD0078	# lw          $t5, 0x78($sp)
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x004D082A	# slt         $at, $v0, $t5
	.word	0x1420FFCF	# bnez        $at, . + 4 + (-0x31 << 2)
	.word	0x0051082A	# slt         $at, $v0, $s1
	.word	0x8FB00058	# lw          $s0, 0x58($sp)
	.word	0x00000000	# nop
	.word	0x8FBF0054	# lw          $ra, 0x54($sp)
	.word	0x8FB10034	# lw          $s1, 0x34($sp)
	.word	0x8FB20038	# lw          $s2, 0x38($sp)
	.word	0x8FB3003C	# lw          $s3, 0x3C($sp)
	.word	0x8FB40040	# lw          $s4, 0x40($sp)
	.word	0x8FB50044	# lw          $s5, 0x44($sp)
	.word	0x8FB60048	# lw          $s6, 0x48($sp)
	.word	0x8FB7004C	# lw          $s7, 0x4C($sp)
	.word	0x8FBE0050	# lw          $fp, 0x50($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0070	# addiu       $sp, $sp, 0x70
	.end	grid_init
	.set	reorder
