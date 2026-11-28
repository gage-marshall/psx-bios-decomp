/*
 * PutDispEnv: NON_MATCHING in src/scph1000/shell/libgpu/sys.c; its words as the ROM has them (jp11).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	PutDispEnv 2
PutDispEnv:
	.frame	$sp, 0, $31
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCEAE28	# lw          $t6, -0x51D8($t6)
	.word	0x27BDFFC0	# addiu       $sp, $sp, -0x40
	.word	0x31CF0004	# andi        $t7, $t6, 0x4
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x00803821	# addu        $a3, $a0, $zero
	.word	0x11E00003	# beqz        $t7, . + 4 + (0x3 << 2)
	.word	0x3C050800	# lui         $a1, 0x800
	.word	0x3C050800	# lui         $a1, 0x800
	.word	0x34A50080	# ori         $a1, $a1, 0x80
	.word	0x90F80010	# lbu         $t8, 0x10($a3)
	.word	0x00000000	# nop
	.word	0x13000002	# beqz        $t8, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x34A50020	# ori         $a1, $a1, 0x20
	.word	0x90F90011	# lbu         $t9, 0x11($a3)
	.word	0x00000000	# nop
	.word	0x13200002	# beqz        $t9, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x34A50010	# ori         $a1, $a1, 0x10
	.word	0x84E2000C	# lh          $v0, 0xC($a3)
	.word	0x84E40008	# lh          $a0, 0x8($a3)
	.word	0x84E8000A	# lh          $t0, 0xA($a3)
	.word	0x10400004	# beqz        $v0, . + 4 + (0x4 << 2)
	.word	0x24060100	# addiu       $a2, $zero, 0x100
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00403021	# addu        $a2, $v0, $zero
	.word	0x24060100	# addiu       $a2, $zero, 0x100
	.word	0x84E2000E	# lh          $v0, 0xE($a3)
	.word	0x00000000	# nop
	.word	0x10400004	# beqz        $v0, . + 4 + (0x4 << 2)
	.word	0x240900F0	# addiu       $t1, $zero, 0xF0
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00404821	# addu        $t1, $v0, $zero
	.word	0x240900F0	# addiu       $t1, $zero, 0xF0
	.word	0x2881FFFA	# slti        $at, $a0, -0x6
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x28810100	# slti        $at, $a0, 0x100
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x2404FFFA	# addiu       $a0, $zero, -0x6
	.word	0x28810100	# slti        $at, $a0, 0x100
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x00801821	# addu        $v1, $a0, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x240300FF	# addiu       $v1, $zero, 0xFF
	.word	0x00801821	# addu        $v1, $a0, $zero
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x2901FFF0	# slti        $at, $t0, -0x10
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x290100F0	# slti        $at, $t0, 0xF0
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x2408FFF0	# addiu       $t0, $zero, -0x10
	.word	0x290100F0	# slti        $at, $t0, 0xF0
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x01001821	# addu        $v1, $t0, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x240300EF	# addiu       $v1, $zero, 0xEF
	.word	0x01001821	# addu        $v1, $t0, $zero
	.word	0x00604021	# addu        $t0, $v1, $zero
	.word	0x18C00009	# blez        $a2, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x240A0100	# addiu       $t2, $zero, 0x100
	.word	0x01441023	# subu        $v0, $t2, $a0
	.word	0x0046082A	# slt         $at, $v0, $a2
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x00C01821	# addu        $v1, $a2, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x00C01821	# addu        $v1, $a2, $zero
	.word	0x1D200004	# bgtz        $t1, . + 4 + (0x4 << 2)
	.word	0x240B00F0	# addiu       $t3, $zero, 0xF0
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0x24090001	# addiu       $t1, $zero, 0x1
	.word	0x240B00F0	# addiu       $t3, $zero, 0xF0
	.word	0x01681023	# subu        $v0, $t3, $t0
	.word	0x0049082A	# slt         $at, $v0, $t1
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x01201821	# addu        $v1, $t1, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x01201821	# addu        $v1, $t1, $zero
	.word	0x00604821	# addu        $t1, $v1, $zero
	.word	0x84E20004	# lh          $v0, 0x4($a3)
	.word	0x00000000	# nop
	.word	0x28410119	# slti        $at, $v0, 0x119
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x28410161	# slti        $at, $v0, 0x161
	.word	0x10000012	# b           . + 4 + (0x12 << 2)
	.word	0x84EC0006	# lh          $t4, 0x6($a3)
	.word	0x28410161	# slti        $at, $v0, 0x161
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x28410191	# slti        $at, $v0, 0x191
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0x34A50001	# ori         $a1, $a1, 0x1
	.word	0x28410191	# slti        $at, $v0, 0x191
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x28410231	# slti        $at, $v0, 0x231
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x34A50040	# ori         $a1, $a1, 0x40
	.word	0x28410231	# slti        $at, $v0, 0x231
	.word	0x10200003	# beqz        $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x34A50002	# ori         $a1, $a1, 0x2
	.word	0x34A50003	# ori         $a1, $a1, 0x3
	.word	0x84EC0006	# lh          $t4, 0x6($a3)
	.word	0x00000000	# nop
	.word	0x298100F1	# slti        $at, $t4, 0xF1
	.word	0x10200003	# beqz        $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0xAFA70040	# sw          $a3, 0x40($sp)
	.word	0x34A50024	# ori         $a1, $a1, 0x24
	.word	0xAFA70040	# sw          $a3, 0x40($sp)
	.word	0xAFA80024	# sw          $t0, 0x24($sp)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	jal	_ctl
	.word	0xAFA9001C	# sw          $t1, 0x1C($sp)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADAE28	# lw          $t5, -0x51D8($t5)
	.word	0x8FA70040	# lw          $a3, 0x40($sp)
	.word	0x8FA80024	# lw          $t0, 0x24($sp)
	.word	0x8FA9001C	# lw          $t1, 0x1C($sp)
	.word	0x11A00016	# beqz        $t5, . + 4 + (0x16 << 2)
	.word	0x00000000	# nop
	.word	0xAFA70040	# sw          $a3, 0x40($sp)
	.word	0xAFA80024	# sw          $t0, 0x24($sp)
	.word	0x00E02021	# addu        $a0, $a3, $zero
	jal	gpu_disp_start_x
	.word	0xAFA9001C	# sw          $t1, 0x1C($sp)
	.word	0x8FA70040	# lw          $a3, 0x40($sp)
	.word	0x3C010500	# lui         $at, 0x500
	.word	0x84EE0002	# lh          $t6, 0x2($a3)
	.word	0x8FA80024	# lw          $t0, 0x24($sp)
	.word	0x31CF0FFF	# andi        $t7, $t6, 0xFFF
	.word	0x000FC300	# sll         $t8, $t7, 12
	.word	0x0301C825	# or          $t9, $t8, $at
	.word	0x8FA9001C	# lw          $t1, 0x1C($sp)
	.word	0x304A0FFF	# andi        $t2, $v0, 0xFFF
	jal	_ctl
	.word	0x032A2025	# or          $a0, $t9, $t2
	.word	0x8FA70040	# lw          $a3, 0x40($sp)
	.word	0x8FA80024	# lw          $t0, 0x24($sp)
	.word	0x8FA9001C	# lw          $t1, 0x1C($sp)
	.word	0x10000012	# b           . + 4 + (0x12 << 2)
	.word	0x3C0406C6	# lui         $a0, 0x6C6
	.word	0x84EB0002	# lh          $t3, 0x2($a3)
	.word	0x84EF0000	# lh          $t7, 0x0($a3)
	.word	0x316C01FF	# andi        $t4, $t3, 0x1FF
	.word	0x000C6A80	# sll         $t5, $t4, 10
	.word	0x3C010500	# lui         $at, 0x500
	.word	0x01A17025	# or          $t6, $t5, $at
	.word	0x31F803FF	# andi        $t8, $t7, 0x3FF
	.word	0xAFA9001C	# sw          $t1, 0x1C($sp)
	.word	0xAFA80024	# sw          $t0, 0x24($sp)
	.word	0x01D82025	# or          $a0, $t6, $t8
	jal	_ctl
	.word	0xAFA70040	# sw          $a3, 0x40($sp)
	.word	0x8FA70040	# lw          $a3, 0x40($sp)
	.word	0x8FA80024	# lw          $t0, 0x24($sp)
	.word	0x8FA9001C	# lw          $t1, 0x1C($sp)
	.word	0x00000000	# nop
	.word	0x3C0406C6	# lui         $a0, 0x6C6
	.word	0xAFA70040	# sw          $a3, 0x40($sp)
	.word	0xAFA80024	# sw          $t0, 0x24($sp)
	.word	0x34840260	# ori         $a0, $a0, 0x260
	jal	_ctl
	.word	0xAFA9001C	# sw          $t1, 0x1C($sp)
	.word	0x8FA80024	# lw          $t0, 0x24($sp)
	.word	0x8FA9001C	# lw          $t1, 0x1C($sp)
	.word	0x3C010700	# lui         $at, 0x700
	.word	0x0109C821	# addu        $t9, $t0, $t1
	.word	0x272A0010	# addiu       $t2, $t9, 0x10
	.word	0x314B03FF	# andi        $t3, $t2, 0x3FF
	.word	0x000B6280	# sll         $t4, $t3, 10
	.word	0x250F0010	# addiu       $t7, $t0, 0x10
	.word	0x8FA70040	# lw          $a3, 0x40($sp)
	.word	0x31EE03FF	# andi        $t6, $t7, 0x3FF
	.word	0x01816825	# or          $t5, $t4, $at
	jal	_ctl
	.word	0x01AE2025	# or          $a0, $t5, $t6
	.word	0x8FA70040	# lw          $a3, 0x40($sp)
	.word	0x3C048010	# lui         $a0, 0x8010
	.word	0x2484AF48	# addiu       $a0, $a0, -0x50B8
	.word	0x24060014	# addiu       $a2, $zero, 0x14
	jal	util_copy_bytes_b
	.word	0x00E02821	# addu        $a1, $a3, $zero
	.word	0x8FA70040	# lw          $a3, 0x40($sp)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0040	# addiu       $sp, $sp, 0x40
	.word	0x03E00008	# jr          $ra
	.word	0x00E01021	# addu        $v0, $a3, $zero
	.end	PutDispEnv
	.set	reorder
