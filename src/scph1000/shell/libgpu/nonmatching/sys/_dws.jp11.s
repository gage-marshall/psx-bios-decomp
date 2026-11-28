/*
 * _dws: NON_MATCHING in src/scph1000/shell/libgpu/sys.c; its words as the ROM has them (jp11).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	_dws 2
_dws:
	.frame	$sp, 0, $31
	.word	0x27BDFFB0	# addiu       $sp, $sp, -0x50
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	.word	0xAFB20028	# sw          $s2, 0x28($sp)
	.word	0xAFB00020	# sw          $s0, 0x20($sp)
	.word	0xAFB10024	# sw          $s1, 0x24($sp)
	.word	0xAFA0003C	# sw          $zero, 0x3C($sp)
	.word	0x848E0000	# lh          $t6, 0x0($a0)
	.word	0x00A09021	# addu        $s2, $a1, $zero
	.word	0xA7AE0034	# sh          $t6, 0x34($sp)
	.word	0x848F0002	# lh          $t7, 0x2($a0)
	.word	0x3C110080	# lui         $s1, 0x80
	.word	0xA7AF0036	# sh          $t7, 0x36($sp)
	.word	0x84980004	# lh          $t8, 0x4($a0)
	.word	0x00000000	# nop
	.word	0xA7B80038	# sh          $t8, 0x38($sp)
	.word	0x84990006	# lh          $t9, 0x6($a0)
	.word	0x87A80038	# lh          $t0, 0x38($sp)
	.word	0xA7B9003A	# sh          $t9, 0x3A($sp)
	.word	0x1D000005	# bgtz        $t0, . + 4 + (0x5 << 2)
	.word	0x87AA0038	# lh          $t2, 0x38($sp)
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0xA7A90038	# sh          $t1, 0x38($sp)
	.word	0x87AA0038	# lh          $t2, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x29410400	# slti        $at, $t2, 0x400
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x87A30038	# lh          $v1, 0x38($sp)
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x240303FF	# addiu       $v1, $zero, 0x3FF
	.word	0x87A30038	# lh          $v1, 0x38($sp)
	.word	0x00000000	# nop
	.word	0xA7A30038	# sh          $v1, 0x38($sp)
	.word	0x87AB003A	# lh          $t3, 0x3A($sp)
	.word	0x00000000	# nop
	.word	0x1D600005	# bgtz        $t3, . + 4 + (0x5 << 2)
	.word	0x87AD003A	# lh          $t5, 0x3A($sp)
	.word	0x240C0001	# addiu       $t4, $zero, 0x1
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0xA7AC003A	# sh          $t4, 0x3A($sp)
	.word	0x87AD003A	# lh          $t5, 0x3A($sp)
	.word	0x00000000	# nop
	.word	0x29A10200	# slti        $at, $t5, 0x200
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x87A2003A	# lh          $v0, 0x3A($sp)
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x87A2003A	# lh          $v0, 0x3A($sp)
	.word	0x00000000	# nop
	.word	0xA7A2003A	# sh          $v0, 0x3A($sp)
	.word	0x87AE0034	# lh          $t6, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x29C10400	# slti        $at, $t6, 0x400
	.word	0x1420000A	# bnez        $at, . + 4 + (0xA << 2)
	.word	0x87A80038	# lh          $t0, 0x38($sp)
	.word	0x25CFFC00	# addiu       $t7, $t6, -0x400
	.word	0x05E10002	# bgez        $t7, . + 4 + (0x2 << 2)
	.word	0x01E00821	# addu        $at, $t7, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x0001C043	# sra         $t8, $at, 1
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0xA7B80034	# sh          $t8, 0x34($sp)
	.word	0xAFB9003C	# sw          $t9, 0x3C($sp)
	.word	0x87A80038	# lh          $t0, 0x38($sp)
	.word	0x87A9003A	# lh          $t1, 0x3A($sp)
	.word	0x3C068008	# lui         $a2, 0x8008
	.word	0x01090019	# multu       $t0, $t1
	.word	0x8CC6B03C	# lw          $a2, -0x4FC4($a2)
	.word	0x3C100400	# lui         $s0, 0x400
	.word	0x00005012	# mflo        $t2
	.word	0x254B0001	# addiu       $t3, $t2, 0x1
	.word	0x05610002	# bgez        $t3, . + 4 + (0x2 << 2)
	.word	0x01600821	# addu        $at, $t3, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00016043	# sra         $t4, $at, 1
	.word	0xAFAC0048	# sw          $t4, 0x48($sp)
	.word	0x8CCD0000	# lw          $t5, 0x0($a2)
	.word	0x00000000	# nop
	.word	0x01B07024	# and         $t6, $t5, $s0
	.word	0x15C0000E	# bnez        $t6, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x02201821	# addu        $v1, $s1, $zero
	.word	0x14600006	# bnez        $v1, . + 4 + (0x6 << 2)
	.word	0x2631FFFF	# addiu       $s1, $s1, -0x1
	jal	gpu_timeout_dump
	.word	0x00000000	# nop
	.word	0x3C068008	# lui         $a2, 0x8008
	.word	0x8CC6B03C	# lw          $a2, -0x4FC4($a2)
	.word	0x00000000	# nop
	.word	0x8CCF0000	# lw          $t7, 0x0($a2)
	.word	0x00000000	# nop
	.word	0x01F0C024	# and         $t8, $t7, $s0
	.word	0x1300FFF5	# beqz        $t8, . + 4 + (-0xB << 2)
	.word	0x02201821	# addu        $v1, $s1, $zero
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x8CA5B038	# lw          $a1, -0x4FC8($a1)
	.word	0x3C190100	# lui         $t9, 0x100
	.word	0xACB90000	# sw          $t9, 0x0($a1)
	.word	0x8FA8003C	# lw          $t0, 0x3C($sp)
	.word	0x00000000	# nop
	.word	0x11000005	# beqz        $t0, . + 4 + (0x5 << 2)
	.word	0x3C0AA000	# lui         $t2, 0xA000
	.word	0x3C09B000	# lui         $t1, 0xB000
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0xACA90000	# sw          $t1, 0x0($a1)
	.word	0x3C0AA000	# lui         $t2, 0xA000
	.word	0xACAA0000	# sw          $t2, 0x0($a1)
	.word	0x8FAB0034	# lw          $t3, 0x34($sp)
	.word	0x00000000	# nop
	.word	0xACAB0000	# sw          $t3, 0x0($a1)
	.word	0x8FAC0038	# lw          $t4, 0x38($sp)
	.word	0x00000000	# nop
	.word	0xACAC0000	# sw          $t4, 0x0($a1)
	.word	0x8FA40048	# lw          $a0, 0x48($sp)
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x04810004	# bgez        $a0, . + 4 + (0x4 << 2)
	.word	0x3084000F	# andi        $a0, $a0, 0xF
	.word	0x10800002	# beqz        $a0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x2484FFF0	# addiu       $a0, $a0, -0x10
	.word	0x00801821	# addu        $v1, $a0, $zero
	.word	0x10600007	# beqz        $v1, . + 4 + (0x7 << 2)
	.word	0x2482FFFF	# addiu       $v0, $a0, -0x1
	.word	0x8E4D0000	# lw          $t5, 0x0($s2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x2442FFFF	# addiu       $v0, $v0, -0x1
	.word	0x26520004	# addiu       $s2, $s2, 0x4
	.word	0x1460FFFB	# bnez        $v1, . + 4 + (-0x5 << 2)
	.word	0xACAD0000	# sw          $t5, 0x0($a1)
	.word	0x8FA20048	# lw          $v0, 0x48($sp)
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x04410002	# bgez        $v0, . + 4 + (0x2 << 2)
	.word	0x00400821	# addu        $at, $v0, $zero
	.word	0x2421000F	# addiu       $at, $at, 0xF
	.word	0x00011103	# sra         $v0, $at, 4
	.word	0x10400017	# beqz        $v0, . + 4 + (0x17 << 2)
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63B058	# lw          $v1, -0x4FA8($v1)
	.word	0x3C0E0400	# lui         $t6, 0x400
	.word	0x35CE0002	# ori         $t6, $t6, 0x2
	.word	0xACCE0000	# sw          $t6, 0x0($a2)
	.word	0x8C6F0000	# lw          $t7, 0x0($v1)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x35F80800	# ori         $t8, $t7, 0x800
	.word	0xAC780000	# sw          $t8, 0x0($v1)
	.word	0x8F39B040	# lw          $t9, -0x4FC0($t9)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0xAF320000	# sw          $s2, 0x0($t9)
	.word	0x8D4AB044	# lw          $t2, -0x4FBC($t2)
	.word	0x00024400	# sll         $t0, $v0, 16
	.word	0x35090010	# ori         $t1, $t0, 0x10
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0xAD490000	# sw          $t1, 0x0($t2)
	.word	0x8D8CB048	# lw          $t4, -0x4FB8($t4)
	.word	0x3C0B0100	# lui         $t3, 0x100
	.word	0x356B0201	# ori         $t3, $t3, 0x201
	.word	0xAD8B0000	# sw          $t3, 0x0($t4)
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8FB00020	# lw          $s0, 0x20($sp)
	.word	0x8FB10024	# lw          $s1, 0x24($sp)
	.word	0x8FB20028	# lw          $s2, 0x28($sp)
	.word	0x27BD0050	# addiu       $sp, $sp, 0x50
	.word	0x03E00008	# jr          $ra
	.word	0x00001021	# addu        $v0, $zero, $zero
	.end	_dws
	.set	reorder
