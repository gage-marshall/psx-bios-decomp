/*
 * dev_sio_ioctl: NON_MATCHING in src/dtlh2000/kernel/siocons.c; its words as the ROM has them (dtlh2000).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	dev_sio_ioctl 2
dev_sio_ioctl:
	.frame	$sp, 0, $31
	.word	0x27BDFFD0	# addiu       $sp, $sp, -0x30
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x10000081	# b           . + 4 + (0x81 << 2)
	.word	0xAFA00024	# sw          $zero, 0x24($sp)
	jal	sio_getc
	.word	0x00000000	# nop
	.word	0x104000AC	# beqz        $v0, . + 4 + (0xAC << 2)
	.word	0x00402821	# addu        $a1, $v0, $zero
	.word	0x3C040000	# lui         $a0, 0x0
	jal	_cdevinput
	.word	0x24846D20	# addiu       $a0, $a0, 0x6D20
	jal	sio_getc
	.word	0x00000000	# nop
	.word	0x1440FFFA	# bnez        $v0, . + 4 + (-0x6 << 2)
	.word	0x00402821	# addu        $a1, $v0, $zero
	.word	0x100000A4	# b           . + 4 + (0xA4 << 2)
	.word	0x8FA20024	# lw          $v0, 0x24($sp)
	.word	0x14C00007	# bnez        $a2, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x3C0E0000	# lui         $t6, 0x0
	.word	0x8DCE6D20	# lw          $t6, 0x6D20($t6)
	.word	0x3C010000	# lui         $at, 0x0
	.word	0x35CF0001	# ori         $t7, $t6, 0x1
	.word	0x1000009B	# b           . + 4 + (0x9B << 2)
	.word	0xAC2F6D20	# sw          $t7, 0x6D20($at)
	.word	0x3C180000	# lui         $t8, 0x0
	.word	0x8F186D20	# lw          $t8, 0x6D20($t8)
	.word	0x2401FFFE	# addiu       $at, $zero, -0x2
	.word	0x0301C824	# and         $t9, $t8, $at
	.word	0x3C010000	# lui         $at, 0x0
	.word	0x10000094	# b           . + 4 + (0x94 << 2)
	.word	0xAC396D20	# sw          $t9, 0x6D20($at)
	.word	0x10C00007	# beqz        $a2, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x3C080000	# lui         $t0, 0x0
	.word	0x8D086D20	# lw          $t0, 0x6D20($t0)
	.word	0x3C010000	# lui         $at, 0x0
	.word	0x35090004	# ori         $t1, $t0, 0x4
	.word	0x1000008C	# b           . + 4 + (0x8C << 2)
	.word	0xAC296D20	# sw          $t1, 0x6D20($at)
	.word	0x3C0A0000	# lui         $t2, 0x0
	.word	0x8D4A6D20	# lw          $t2, 0x6D20($t2)
	.word	0x2401FFFB	# addiu       $at, $zero, -0x5
	.word	0x01415824	# and         $t3, $t2, $at
	.word	0x3C010000	# lui         $at, 0x0
	.word	0x10000085	# b           . + 4 + (0x85 << 2)
	.word	0xAC2B6D20	# sw          $t3, 0x6D20($at)
	.word	0x10C0000A	# beqz        $a2, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3C020000	# lui         $v0, 0x0
	.word	0x8C425BF4	# lw          $v0, 0x5BF4($v0)
	.word	0x3C0C0000	# lui         $t4, 0x0
	.word	0x8D8C55A0	# lw          $t4, 0x55A0($t4)
	.word	0x34420002	# ori         $v0, $v0, 0x2
	.word	0x3C010000	# lui         $at, 0x0
	.word	0xA582000A	# sh          $v0, 0xA($t4)
	.word	0x1000007A	# b           . + 4 + (0x7A << 2)
	.word	0xAC225BF4	# sw          $v0, 0x5BF4($at)
	.word	0x3C020000	# lui         $v0, 0x0
	.word	0x8C425BF4	# lw          $v0, 0x5BF4($v0)
	.word	0x2401FFFD	# addiu       $at, $zero, -0x3
	.word	0x3C0D0000	# lui         $t5, 0x0
	.word	0x8DAD55A0	# lw          $t5, 0x55A0($t5)
	.word	0x00411024	# and         $v0, $v0, $at
	.word	0x3C010000	# lui         $at, 0x0
	.word	0xA5A2000A	# sh          $v0, 0xA($t5)
	.word	0x10000070	# b           . + 4 + (0x70 << 2)
	.word	0xAC225BF4	# sw          $v0, 0x5BF4($at)
	.word	0x10C0000A	# beqz        $a2, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3C020000	# lui         $v0, 0x0
	.word	0x8C425BF4	# lw          $v0, 0x5BF4($v0)
	.word	0x3C0E0000	# lui         $t6, 0x0
	.word	0x8DCE55A0	# lw          $t6, 0x55A0($t6)
	.word	0x34420020	# ori         $v0, $v0, 0x20
	.word	0x3C010000	# lui         $at, 0x0
	.word	0xA5C2000A	# sh          $v0, 0xA($t6)
	.word	0x10000065	# b           . + 4 + (0x65 << 2)
	.word	0xAC225BF4	# sw          $v0, 0x5BF4($at)
	.word	0x3C020000	# lui         $v0, 0x0
	.word	0x8C425BF4	# lw          $v0, 0x5BF4($v0)
	.word	0x2401FFDF	# addiu       $at, $zero, -0x21
	.word	0x3C0F0000	# lui         $t7, 0x0
	.word	0x8DEF55A0	# lw          $t7, 0x55A0($t7)
	.word	0x00411024	# and         $v0, $v0, $at
	.word	0x3C010000	# lui         $at, 0x0
	.word	0xA5E2000A	# sh          $v0, 0xA($t7)
	.word	0x1000005B	# b           . + 4 + (0x5B << 2)
	.word	0xAC225BF4	# sw          $v0, 0x5BF4($at)
	.word	0x30C3000F	# andi        $v1, $a2, 0xF
	.word	0x28610009	# slti        $at, $v1, 0x9
	.word	0x10200058	# beqz        $at, . + 4 + (0x58 << 2)
	.word	0x8FA20024	# lw          $v0, 0x24($sp)
	.word	0x3C020000	# lui         $v0, 0x0
	.word	0x8C425BF4	# lw          $v0, 0x5BF4($v0)
	.word	0x2401FF33	# addiu       $at, $zero, -0xCD
	.word	0x2478FFFB	# addiu       $t8, $v1, -0x5
	.word	0x00063403	# sra         $a2, $a2, 16
	.word	0x0018C880	# sll         $t9, $t8, 2
	.word	0x30C80003	# andi        $t0, $a2, 0x3
	.word	0x00411024	# and         $v0, $v0, $at
	.word	0x00591025	# or          $v0, $v0, $t9
	.word	0x00084980	# sll         $t1, $t0, 6
	.word	0x00491025	# or          $v0, $v0, $t1
	.word	0x3C010000	# lui         $at, 0x0
	.word	0x10000049	# b           . + 4 + (0x49 << 2)
	.word	0xAC225BF4	# sw          $v0, 0x5BF4($at)
	.word	0x3C020000	# lui         $v0, 0x0
	.word	0x8C425BF4	# lw          $v0, 0x5BF4($v0)
	.word	0x2401FFCF	# addiu       $at, $zero, -0x31
	.word	0x30CA0003	# andi        $t2, $a2, 0x3
	.word	0x00411024	# and         $v0, $v0, $at
	.word	0x000A5900	# sll         $t3, $t2, 4
	.word	0x004B1025	# or          $v0, $v0, $t3
	.word	0x3C010000	# lui         $at, 0x0
	.word	0x1000003F	# b           . + 4 + (0x3F << 2)
	.word	0xAC225BF4	# sw          $v0, 0x5BF4($at)
	.word	0x3C020000	# lui         $v0, 0x0
	.word	0x24426D2C	# addiu       $v0, $v0, 0x6D2C
	.word	0x3C010000	# lui         $at, 0x0
	.word	0xAC226D28	# sw          $v0, 0x6D28($at)
	.word	0x3C010000	# lui         $at, 0x0
	.word	0x10000038	# b           . + 4 + (0x38 << 2)
	.word	0xAC226D24	# sw          $v0, 0x6D24($at)
	jal	C_0F
	.word	0x00000000	# nop
	.word	0x10000034	# b           . + 4 + (0x34 << 2)
	.word	0xAFA20024	# sw          $v0, 0x24($sp)
	jal	sio_set_baud
	.word	0x00C02021	# addu        $a0, $a2, $zero
	.word	0x10000031	# b           . + 4 + (0x31 << 2)
	.word	0x8FA20024	# lw          $v0, 0x24($sp)
	.word	0x24017406	# addiu       $at, $zero, 0x7406
	.word	0x10A1FFA9	# beq         $a1, $at, . + 4 + (-0x57 << 2)
	.word	0x28A17407	# slti        $at, $a1, 0x7407
	.word	0x1020001D	# beqz        $at, . + 4 + (0x1D << 2)
	.word	0x24017403	# addiu       $at, $zero, 0x7403
	.word	0x10A1FFF2	# beq         $a1, $at, . + 4 + (-0xE << 2)
	.word	0x28A17404	# slti        $at, $a1, 0x7404
	.word	0x10200010	# beqz        $at, . + 4 + (0x10 << 2)
	.word	0x24017401	# addiu       $at, $zero, 0x7401
	.word	0x10A1FF83	# beq         $a1, $at, . + 4 + (-0x7D << 2)
	.word	0x28A17402	# slti        $at, $a1, 0x7402
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x24016602	# addiu       $at, $zero, 0x6602
	.word	0x10A1FF72	# beq         $a1, $at, . + 4 + (-0x8E << 2)
	.word	0x00000000	# nop
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0x240C0016	# addiu       $t4, $zero, 0x16
	.word	0x24017402	# addiu       $at, $zero, 0x7402
	.word	0x10A1FFDE	# beq         $a1, $at, . + 4 + (-0x22 << 2)
	.word	0x00000000	# nop
	.word	0x240C0016	# addiu       $t4, $zero, 0x16
	.word	0xAC8C0018	# sw          $t4, 0x18($a0)
	.word	0x1000001A	# b           . + 4 + (0x1A << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x24017405	# addiu       $at, $zero, 0x7405
	.word	0x10A1FF82	# beq         $a1, $at, . + 4 + (-0x7E << 2)
	.word	0x28A17406	# slti        $at, $a1, 0x7406
	.word	0x1020FFF8	# beqz        $at, . + 4 + (-0x8 << 2)
	.word	0x24017404	# addiu       $at, $zero, 0x7404
	.word	0x10A1FFDE	# beq         $a1, $at, . + 4 + (-0x22 << 2)
	.word	0x00000000	# nop
	.word	0x1000FFF5	# b           . + 4 + (-0xB << 2)
	.word	0x240C0016	# addiu       $t4, $zero, 0x16
	.word	0x24017408	# addiu       $at, $zero, 0x7408
	.word	0x10A1FFB2	# beq         $a1, $at, . + 4 + (-0x4E << 2)
	.word	0x28A17409	# slti        $at, $a1, 0x7409
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x24017407	# addiu       $at, $zero, 0x7407
	.word	0x10A1FF99	# beq         $a1, $at, . + 4 + (-0x67 << 2)
	.word	0x00000000	# nop
	.word	0x1000FFEC	# b           . + 4 + (-0x14 << 2)
	.word	0x240C0016	# addiu       $t4, $zero, 0x16
	.word	0x24017409	# addiu       $at, $zero, 0x7409
	.word	0x10A1FFBB	# beq         $a1, $at, . + 4 + (-0x45 << 2)
	.word	0x00000000	# nop
	.word	0x1000FFE7	# b           . + 4 + (-0x19 << 2)
	.word	0x240C0016	# addiu       $t4, $zero, 0x16
	.word	0x8FA20024	# lw          $v0, 0x24($sp)
	.word	0x00000000	# nop
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0030	# addiu       $sp, $sp, 0x30
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	dev_sio_ioctl
	.set	reorder
