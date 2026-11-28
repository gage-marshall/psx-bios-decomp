/*
 * _drs: NON_MATCHING in src/scph1000/shell/libgpu/sys.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	_drs 2
_drs:
	.frame	$sp, 0, $31
	.word	0x27BDFFB0	# addiu       $sp, $sp, -0x50
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFB20020	# sw          $s2, 0x20($sp)
	.word	0xAFB1001C	# sw          $s1, 0x1C($sp)
	.word	0x848E0000	# lh          $t6, 0x0($a0)
	.word	0x00A09021	# addu        $s2, $a1, $zero
	.word	0xA7AE0048	# sh          $t6, 0x48($sp)
	.word	0x848F0002	# lh          $t7, 0x2($a0)
	.word	0x3C110080	# lui         $s1, 0x80
	.word	0xA7AF004A	# sh          $t7, 0x4A($sp)
	.word	0x84980004	# lh          $t8, 0x4($a0)
	.word	0x00000000	# nop
	.word	0xA7B8004C	# sh          $t8, 0x4C($sp)
	.word	0x84990006	# lh          $t9, 0x6($a0)
	.word	0x87A8004C	# lh          $t0, 0x4C($sp)
	.word	0xA7B9004E	# sh          $t9, 0x4E($sp)
	.word	0x1D000005	# bgtz        $t0, . + 4 + (0x5 << 2)
	.word	0x87AA004C	# lh          $t2, 0x4C($sp)
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0xA7A9004C	# sh          $t1, 0x4C($sp)
	.word	0x87AA004C	# lh          $t2, 0x4C($sp)
	.word	0x00000000	# nop
	.word	0x29410400	# slti        $at, $t2, 0x400
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x87A3004C	# lh          $v1, 0x4C($sp)
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x240303FF	# addiu       $v1, $zero, 0x3FF
	.word	0x87A3004C	# lh          $v1, 0x4C($sp)
	.word	0x00000000	# nop
	.word	0xA7A3004C	# sh          $v1, 0x4C($sp)
	.word	0x87AB004E	# lh          $t3, 0x4E($sp)
	.word	0x00000000	# nop
	.word	0x1D600005	# bgtz        $t3, . + 4 + (0x5 << 2)
	.word	0x87AD004E	# lh          $t5, 0x4E($sp)
	.word	0x240C0001	# addiu       $t4, $zero, 0x1
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0xA7AC004E	# sh          $t4, 0x4E($sp)
	.word	0x87AD004E	# lh          $t5, 0x4E($sp)
	.word	0x00000000	# nop
	.word	0x29A10200	# slti        $at, $t5, 0x200
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x87A2004E	# lh          $v0, 0x4E($sp)
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x87A2004E	# lh          $v0, 0x4E($sp)
	.word	0x00000000	# nop
	.word	0xA7A2004E	# sh          $v0, 0x4E($sp)
	.word	0x87AE004C	# lh          $t6, 0x4C($sp)
	.word	0x87AF004E	# lh          $t7, 0x4E($sp)
	.word	0x00000000	# nop
	.word	0x01CF0019	# multu       $t6, $t7
	.word	0x0000C012	# mflo        $t8
	.word	0x27190001	# addiu       $t9, $t8, 0x1
	.word	0x07210002	# bgez        $t9, . + 4 + (0x2 << 2)
	.word	0x03200821	# addu        $at, $t9, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00014043	# sra         $t0, $at, 1
	.word	0x15000003	# bnez        $t0, . + 4 + (0x3 << 2)
	.word	0xAFA80040	# sw          $t0, 0x40($sp)
	.word	0x1000005D	# b           . + 4 + (0x5D << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C068008	# lui         $a2, 0x8008
	.word	0x8CC6C33C	# lw          $a2, -0x3CC4($a2)
	.word	0xAFB00028	# sw          $s0, 0x28($sp)
	.word	0x8CC90000	# lw          $t1, 0x0($a2)
	.word	0x3C100400	# lui         $s0, 0x400
	.word	0x01305024	# and         $t2, $t1, $s0
	.word	0x1540000E	# bnez        $t2, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x02201821	# addu        $v1, $s1, $zero
	.word	0x14600006	# bnez        $v1, . + 4 + (0x6 << 2)
	.word	0x2631FFFF	# addiu       $s1, $s1, -0x1
	jal	gpu_timeout_dump
	.word	0x00000000	# nop
	.word	0x3C068008	# lui         $a2, 0x8008
	.word	0x8CC6C33C	# lw          $a2, -0x3CC4($a2)
	.word	0x00000000	# nop
	.word	0x8CCB0000	# lw          $t3, 0x0($a2)
	.word	0x00000000	# nop
	.word	0x01706024	# and         $t4, $t3, $s0
	.word	0x1180FFF5	# beqz        $t4, . + 4 + (-0xB << 2)
	.word	0x02201821	# addu        $v1, $s1, $zero
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x8CA5C338	# lw          $a1, -0x3CC8($a1)
	.word	0x3C0D0100	# lui         $t5, 0x100
	.word	0x3C0EC000	# lui         $t6, 0xC000
	.word	0xACAD0000	# sw          $t5, 0x0($a1)
	.word	0xACAE0000	# sw          $t6, 0x0($a1)
	.word	0x8FAF0048	# lw          $t7, 0x48($sp)
	.word	0x3C020800	# lui         $v0, 0x800
	.word	0xACAF0000	# sw          $t7, 0x0($a1)
	.word	0x8FB8004C	# lw          $t8, 0x4C($sp)
	.word	0x00000000	# nop
	.word	0xACB80000	# sw          $t8, 0x0($a1)
	.word	0x8CD90000	# lw          $t9, 0x0($a2)
	.word	0x00000000	# nop
	.word	0x03224024	# and         $t0, $t9, $v0
	.word	0x15000007	# bnez        $t0, . + 4 + (0x7 << 2)
	.word	0x8FA40040	# lw          $a0, 0x40($sp)
	.word	0x8CC90000	# lw          $t1, 0x0($a2)
	.word	0x00000000	# nop
	.word	0x01225024	# and         $t2, $t1, $v0
	.word	0x1140FFFC	# beqz        $t2, . + 4 + (-0x4 << 2)
	.word	0x00000000	# nop
	.word	0x8FA40040	# lw          $a0, 0x40($sp)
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
	.word	0x8CAB0000	# lw          $t3, 0x0($a1)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x2442FFFF	# addiu       $v0, $v0, -0x1
	.word	0x26520004	# addiu       $s2, $s2, 0x4
	.word	0x1460FFFB	# bnez        $v1, . + 4 + (-0x5 << 2)
	.word	0xAE4BFFFC	# sw          $t3, -0x4($s2)
	.word	0x8FA20040	# lw          $v0, 0x40($sp)
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x04410002	# bgez        $v0, . + 4 + (0x2 << 2)
	.word	0x00400821	# addu        $at, $v0, $zero
	.word	0x2421000F	# addiu       $at, $at, 0xF
	.word	0x00011103	# sra         $v0, $at, 4
	.word	0x10400017	# beqz        $v0, . + 4 + (0x17 << 2)
	.word	0x8FB00028	# lw          $s0, 0x28($sp)
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C63C358	# lw          $v1, -0x3CA8($v1)
	.word	0x3C0C0400	# lui         $t4, 0x400
	.word	0x358C0003	# ori         $t4, $t4, 0x3
	.word	0xACCC0000	# sw          $t4, 0x0($a2)
	.word	0x8C6D0000	# lw          $t5, 0x0($v1)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x35AE0800	# ori         $t6, $t5, 0x800
	.word	0xAC6E0000	# sw          $t6, 0x0($v1)
	.word	0x8DEFC340	# lw          $t7, -0x3CC0($t7)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0xADF20000	# sw          $s2, 0x0($t7)
	.word	0x8D08C344	# lw          $t0, -0x3CBC($t0)
	.word	0x0002C400	# sll         $t8, $v0, 16
	.word	0x37190010	# ori         $t9, $t8, 0x10
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0xAD190000	# sw          $t9, 0x0($t0)
	.word	0x8D4AC348	# lw          $t2, -0x3CB8($t2)
	.word	0x3C090100	# lui         $t1, 0x100
	.word	0x35290200	# ori         $t1, $t1, 0x200
	.word	0xAD490000	# sw          $t1, 0x0($t2)
	.word	0x8FB00028	# lw          $s0, 0x28($sp)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB1001C	# lw          $s1, 0x1C($sp)
	.word	0x8FB20020	# lw          $s2, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0050	# addiu       $sp, $sp, 0x50
	.end	_drs
	.set	reorder
