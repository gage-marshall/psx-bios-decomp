/*
 * _clr: NON_MATCHING in src/shell/libgpu/sys.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	_clr 2
_clr:
	.frame	$sp, 0, $31
	.word	0x27BDFFE0	# addiu       $sp, $sp, -0x20
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x848E0000	# lh          $t6, 0x0($a0)
	.word	0x00000000	# nop
	.word	0xA7AE0018	# sh          $t6, 0x18($sp)
	.word	0x848F0002	# lh          $t7, 0x2($a0)
	.word	0x00000000	# nop
	.word	0xA7AF001A	# sh          $t7, 0x1A($sp)
	.word	0x84980004	# lh          $t8, 0x4($a0)
	.word	0x00000000	# nop
	.word	0xA7B8001C	# sh          $t8, 0x1C($sp)
	.word	0x84990006	# lh          $t9, 0x6($a0)
	.word	0x87A8001C	# lh          $t0, 0x1C($sp)
	.word	0xA7B9001E	# sh          $t9, 0x1E($sp)
	.word	0x05010004	# bgez        $t0, . + 4 + (0x4 << 2)
	.word	0x87A9001C	# lh          $t1, 0x1C($sp)
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0xA7A0001C	# sh          $zero, 0x1C($sp)
	.word	0x87A9001C	# lh          $t1, 0x1C($sp)
	.word	0x00000000	# nop
	.word	0x29210400	# slti        $at, $t1, 0x400
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x87A2001C	# lh          $v0, 0x1C($sp)
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x240203FF	# addiu       $v0, $zero, 0x3FF
	.word	0x87A2001C	# lh          $v0, 0x1C($sp)
	.word	0x00000000	# nop
	.word	0xA7A2001C	# sh          $v0, 0x1C($sp)
	.word	0x87AA001E	# lh          $t2, 0x1E($sp)
	.word	0x00000000	# nop
	.word	0x05410003	# bgez        $t2, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000018	# b           . + 4 + (0x18 << 2)
	.word	0xA7A0001E	# sh          $zero, 0x1E($sp)
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C639294	# lw          $v1, -0x6D6C($v1)
	.word	0x00000000	# nop
	.word	0x10600004	# beqz        $v1, . + 4 + (0x4 << 2)
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x240203FF	# addiu       $v0, $zero, 0x3FF
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x87AB001E	# lh          $t3, 0x1E($sp)
	.word	0x00000000	# nop
	.word	0x004B082A	# slt         $at, $v0, $t3
	.word	0x10200008	# beqz        $at, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0x10600004	# beqz        $v1, . + 4 + (0x4 << 2)
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x240203FF	# addiu       $v0, $zero, 0x3FF
	.word	0x240201FF	# addiu       $v0, $zero, 0x1FF
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x87A3001E	# lh          $v1, 0x1E($sp)
	.word	0x00000000	# nop
	.word	0xA7A3001E	# sh          $v1, 0x1E($sp)
	.word	0x87AC0018	# lh          $t4, 0x18($sp)
	.word	0x00000000	# nop
	.word	0x318D003F	# andi        $t5, $t4, 0x3F
	.word	0x15A00007	# bnez        $t5, . + 4 + (0x7 << 2)
	.word	0x3C0200FF	# lui         $v0, 0xFF
	.word	0x87AE001C	# lh          $t6, 0x1C($sp)
	.word	0x00000000	# nop
	.word	0x31CF003F	# andi        $t7, $t6, 0x3F
	.word	0x11E00037	# beqz        $t7, . + 4 + (0x37 << 2)
	.word	0x3C0B04FF	# lui         $t3, 0x4FF
	.word	0x3C0200FF	# lui         $v0, 0xFF
	.word	0x3C18800E	# lui         $t8, 0x800E
	.word	0x3442FFFF	# ori         $v0, $v0, 0xFFFF
	.word	0x2718E9F8	# addiu       $t8, $t8, -0x1608
	.word	0x0302C824	# and         $t9, $t8, $v0
	.word	0x3C010700	# lui         $at, 0x700
	.word	0x03214025	# or          $t0, $t9, $at
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C09E300	# lui         $t1, 0xE300
	.word	0xAC28E9D8	# sw          $t0, -0x1628($at)
	.word	0xAC29E9DC	# sw          $t1, -0x1624($at)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C0AE4FF	# lui         $t2, 0xE4FF
	.word	0x354AFFFF	# ori         $t2, $t2, 0xFFFF
	.word	0x3C0BE500	# lui         $t3, 0xE500
	.word	0xAC2AE9E0	# sw          $t2, -0x1620($at)
	.word	0xAC2BE9E4	# sw          $t3, -0x161C($at)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C0CE600	# lui         $t4, 0xE600
	.word	0xAC2CE9E8	# sw          $t4, -0x1618($at)
	.word	0x3C016000	# lui         $at, 0x6000
	.word	0x00A26824	# and         $t5, $a1, $v0
	.word	0x01A17025	# or          $t6, $t5, $at
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xAC2EE9EC	# sw          $t6, -0x1614($at)
	.word	0x8FAF0018	# lw          $t7, 0x18($sp)
	.word	0x8FB8001C	# lw          $t8, 0x1C($sp)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C1903FF	# lui         $t9, 0x3FF
	.word	0xAC2FE9F0	# sw          $t7, -0x1610($at)
	.word	0xAC38E9F4	# sw          $t8, -0x160C($at)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3739FFFF	# ori         $t9, $t9, 0xFFFF
	.word	0xAC39E9F8	# sw          $t9, -0x1608($at)
	jal	_param
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	.word	0x3C01E300	# lui         $at, 0xE300
	.word	0x00414025	# or          $t0, $v0, $at
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xAC28E9FC	# sw          $t0, -0x1604($at)
	jal	_param
	.word	0x24040004	# addiu       $a0, $zero, 0x4
	.word	0x3C01E400	# lui         $at, 0xE400
	.word	0x00414825	# or          $t1, $v0, $at
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xAC29EA00	# sw          $t1, -0x1600($at)
	jal	_param
	.word	0x24040005	# addiu       $a0, $zero, 0x5
	.word	0x3C01E500	# lui         $at, 0xE500
	.word	0x00415025	# or          $t2, $v0, $at
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x10000013	# b           . + 4 + (0x13 << 2)
	.word	0xAC2AEA04	# sw          $t2, -0x15FC($at)
	.word	0x3C0B04FF	# lui         $t3, 0x4FF
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C0200FF	# lui         $v0, 0xFF
	.word	0x356BFFFF	# ori         $t3, $t3, 0xFFFF
	.word	0x3C0CE600	# lui         $t4, 0xE600
	.word	0x3442FFFF	# ori         $v0, $v0, 0xFFFF
	.word	0xAC2BE9D8	# sw          $t3, -0x1628($at)
	.word	0xAC2CE9DC	# sw          $t4, -0x1624($at)
	.word	0x3C010200	# lui         $at, 0x200
	.word	0x00A26824	# and         $t5, $a1, $v0
	.word	0x01A17025	# or          $t6, $t5, $at
	.word	0x8FAF0018	# lw          $t7, 0x18($sp)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x8FB8001C	# lw          $t8, 0x1C($sp)
	.word	0xAC2EE9E0	# sw          $t6, -0x1620($at)
	.word	0xAC2FE9E4	# sw          $t7, -0x161C($at)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xAC38E9E8	# sw          $t8, -0x1618($at)
	.word	0x3C04800E	# lui         $a0, 0x800E
	jal	_cwc
	.word	0x2484E9D8	# addiu       $a0, $a0, -0x1628
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0020	# addiu       $sp, $sp, 0x20
	.word	0x03E00008	# jr          $ra
	.word	0x00001021	# addu        $v0, $zero, $zero
	.end	_clr
	.set	reorder
