/*
 * _clr: NON_MATCHING in src/shell/libgpu/sys.c; its words as the ROM has them (vcd22).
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
	.word	0x8C6393A4	# lw          $v1, -0x6C5C($v1)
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
	.word	0x2718EB08	# addiu       $t8, $t8, -0x14F8
	.word	0x0302C824	# and         $t9, $t8, $v0
	.word	0x3C010700	# lui         $at, 0x700
	.word	0x03214025	# or          $t0, $t9, $at
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C09E300	# lui         $t1, 0xE300
	.word	0xAC28EAE8	# sw          $t0, -0x1518($at)
	.word	0xAC29EAEC	# sw          $t1, -0x1514($at)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C0AE4FF	# lui         $t2, 0xE4FF
	.word	0x354AFFFF	# ori         $t2, $t2, 0xFFFF
	.word	0x3C0BE500	# lui         $t3, 0xE500
	.word	0xAC2AEAF0	# sw          $t2, -0x1510($at)
	.word	0xAC2BEAF4	# sw          $t3, -0x150C($at)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C0CE600	# lui         $t4, 0xE600
	.word	0xAC2CEAF8	# sw          $t4, -0x1508($at)
	.word	0x3C016000	# lui         $at, 0x6000
	.word	0x00A26824	# and         $t5, $a1, $v0
	.word	0x01A17025	# or          $t6, $t5, $at
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xAC2EEAFC	# sw          $t6, -0x1504($at)
	.word	0x8FAF0018	# lw          $t7, 0x18($sp)
	.word	0x8FB8001C	# lw          $t8, 0x1C($sp)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C1903FF	# lui         $t9, 0x3FF
	.word	0xAC2FEB00	# sw          $t7, -0x1500($at)
	.word	0xAC38EB04	# sw          $t8, -0x14FC($at)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3739FFFF	# ori         $t9, $t9, 0xFFFF
	.word	0xAC39EB08	# sw          $t9, -0x14F8($at)
	jal	_param
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	.word	0x3C01E300	# lui         $at, 0xE300
	.word	0x00414025	# or          $t0, $v0, $at
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xAC28EB0C	# sw          $t0, -0x14F4($at)
	jal	_param
	.word	0x24040004	# addiu       $a0, $zero, 0x4
	.word	0x3C01E400	# lui         $at, 0xE400
	.word	0x00414825	# or          $t1, $v0, $at
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xAC29EB10	# sw          $t1, -0x14F0($at)
	jal	_param
	.word	0x24040005	# addiu       $a0, $zero, 0x5
	.word	0x3C01E500	# lui         $at, 0xE500
	.word	0x00415025	# or          $t2, $v0, $at
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x10000013	# b           . + 4 + (0x13 << 2)
	.word	0xAC2AEB14	# sw          $t2, -0x14EC($at)
	.word	0x3C0B04FF	# lui         $t3, 0x4FF
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C0200FF	# lui         $v0, 0xFF
	.word	0x356BFFFF	# ori         $t3, $t3, 0xFFFF
	.word	0x3C0CE600	# lui         $t4, 0xE600
	.word	0x3442FFFF	# ori         $v0, $v0, 0xFFFF
	.word	0xAC2BEAE8	# sw          $t3, -0x1518($at)
	.word	0xAC2CEAEC	# sw          $t4, -0x1514($at)
	.word	0x3C010200	# lui         $at, 0x200
	.word	0x00A26824	# and         $t5, $a1, $v0
	.word	0x01A17025	# or          $t6, $t5, $at
	.word	0x8FAF0018	# lw          $t7, 0x18($sp)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x8FB8001C	# lw          $t8, 0x1C($sp)
	.word	0xAC2EEAF0	# sw          $t6, -0x1510($at)
	.word	0xAC2FEAF4	# sw          $t7, -0x150C($at)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xAC38EAF8	# sw          $t8, -0x1508($at)
	.word	0x3C04800E	# lui         $a0, 0x800E
	jal	_cwc
	.word	0x2484EAE8	# addiu       $a0, $a0, -0x1518
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0020	# addiu       $sp, $sp, 0x20
	.word	0x03E00008	# jr          $ra
	.word	0x00001021	# addu        $v0, $zero, $zero
	.end	_clr
	.set	reorder
