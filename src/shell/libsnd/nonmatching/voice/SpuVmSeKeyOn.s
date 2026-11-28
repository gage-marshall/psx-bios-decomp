/*
 * SpuVmSeKeyOn: NON_MATCHING in src/shell/libsnd/voice.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SpuVmSeKeyOn 2
SpuVmSeKeyOn:
	.frame	$sp, 0, $31
	.word	0x27BDFE90	# addiu       $sp, $sp, -0x170
	.word	0xAFB00020	# sw          $s0, 0x20($sp)
	.word	0x00058400	# sll         $s0, $a1, 16
	.word	0xAFB10024	# sw          $s1, 0x24($sp)
	.word	0xAFA60178	# sw          $a2, 0x178($sp)
	.word	0x00048C00	# sll         $s1, $a0, 16
	.word	0x00108403	# sra         $s0, $s0, 16
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	.word	0xAFB20028	# sw          $s2, 0x28($sp)
	.word	0x87A50178	# lh          $a1, 0x178($sp)
	.word	0x30F2FFFF	# andi        $s2, $a3, 0xFFFF
	.word	0x00118C03	# sra         $s1, $s1, 16
	jal	SpuVmVSetUp
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x10400003	# beqz        $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x100000A4	# b           . + 4 + (0xA4 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0xAFB30050	# sw          $s3, 0x50($sp)
	.word	0x3C13800E	# lui         $s3, 0x800E
	.word	0x8273EE1F	# lb          $s3, -0x11E1($s3)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x87A60178	# lh          $a2, 0x178($sp)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x97A30180	# lhu         $v1, 0x180($sp)
	.word	0x97AE0184	# lhu         $t6, 0x184($sp)
	.word	0x8DEF9F3C	# lw          $t7, -0x60C4($t7)
	.word	0xAFBE0048	# sw          $fp, 0x48($sp)
	.word	0x0240F021	# addu        $fp, $s2, $zero
	.word	0x0006C100	# sll         $t8, $a2, 4
	.word	0xAFB7004C	# sw          $s7, 0x4C($sp)
	.word	0xA031EE18	# sb          $s1, -0x11E8($at)
	.word	0xA03EEE1A	# sb          $fp, -0x11E6($at)
	.word	0xA020EE1B	# sb          $zero, -0x11E5($at)
	.word	0xA023EE1C	# sb          $v1, -0x11E4($at)
	.word	0xA02EEE1D	# sb          $t6, -0x11E3($at)
	.word	0x01F81021	# addu        $v0, $t7, $t8
	.word	0x90590001	# lbu         $t9, 0x1($v0)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xA039EE22	# sb          $t9, -0x11DE($at)
	.word	0x90480004	# lbu         $t0, 0x4($v0)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0xA028EE23	# sb          $t0, -0x11DD($at)
	.word	0x90490000	# lbu         $t1, 0x0($v0)
	.word	0x8D4A9F38	# lw          $t2, -0x60C8($t2)
	.word	0xA029EE24	# sb          $t1, -0x11DC($at)
	.word	0x954B0012	# lhu         $t3, 0x12($t2)
	.word	0x0000B821	# addu        $s7, $zero, $zero
	.word	0x026B082B	# sltu        $at, $s3, $t3
	.word	0x14200006	# bnez        $at, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x8FB30050	# lw          $s3, 0x50($sp)
	.word	0x8FB7004C	# lw          $s7, 0x4C($sp)
	.word	0x8FBE0048	# lw          $fp, 0x48($sp)
	.word	0x1000007E	# b           . + 4 + (0x7E << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x14600008	# bnez        $v1, . + 4 + (0x8 << 2)
	.word	0x27A40068	# addiu       $a0, $sp, 0x68
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x02002821	# addu        $a1, $s0, $zero
	jal	SpuVmSeKeyOff
	.word	0x02403821	# addu        $a3, $s2, $zero
	.word	0x10000072	# b           . + 4 + (0x72 << 2)
	.word	0x02E01021	# addu        $v0, $s7, $zero
	.word	0x27A40068	# addiu       $a0, $sp, 0x68
	jal	snd_vm_collect_tones
	.word	0x27A500E8	# addiu       $a1, $sp, 0xE8
	.word	0x304C00FF	# andi        $t4, $v0, 0xFF
	.word	0x305200FF	# andi        $s2, $v0, 0xFF
	.word	0x1180006A	# beqz        $t4, . + 4 + (0x6A << 2)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0xAFB4003C	# sw          $s4, 0x3C($sp)
	.word	0x3C14800E	# lui         $s4, 0x800E
	.word	0xAFB50038	# sw          $s5, 0x38($sp)
	.word	0x3C13800E	# lui         $s3, 0x800E
	.word	0x3C15800E	# lui         $s5, 0x800E
	.word	0xAFB60034	# sw          $s6, 0x34($sp)
	.word	0x8273EE1F	# lb          $s3, -0x11E1($s3)
	.word	0x8294EE19	# lb          $s4, -0x11E7($s4)
	.word	0x24160001	# addiu       $s6, $zero, 0x1
	.word	0x26B5EAA8	# addiu       $s5, $s5, -0x1558
	.word	0x27AD0170	# addiu       $t5, $sp, 0x170
	.word	0x020D7021	# addu        $t6, $s0, $t5
	.word	0x91CFFF78	# lbu         $t7, -0x88($t6)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x020DC021	# addu        $t8, $s0, $t5
	.word	0xA42FEE2E	# sh          $t7, -0x11D2($at)
	.word	0x8311FEF8	# lb          $s1, -0x108($t8)
	.word	0x00134100	# sll         $t0, $s3, 4
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x01114821	# addu        $t1, $t0, $s1
	.word	0x8F399F40	# lw          $t9, -0x60C0($t9)
	.word	0x312AFFFF	# andi        $t2, $t1, 0xFFFF
	.word	0x000A5940	# sll         $t3, $t2, 5
	.word	0x032B1021	# addu        $v0, $t9, $t3
	.word	0x904C0000	# lbu         $t4, 0x0($v0)
	.word	0x00000000	# nop
	.word	0xA02CEE28	# sb          $t4, -0x11D8($at)
	.word	0x904E0002	# lbu         $t6, 0x2($v0)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xA02EEE26	# sb          $t6, -0x11DA($at)
	.word	0x904F0003	# lbu         $t7, 0x3($v0)
	.word	0x00000000	# nop
	.word	0xA02FEE27	# sb          $t7, -0x11D9($at)
	.word	0x904D0004	# lbu         $t5, 0x4($v0)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xA02DEE29	# sb          $t5, -0x11D7($at)
	.word	0x90580005	# lbu         $t8, 0x5($v0)
	.word	0x00000000	# nop
	.word	0xA038EE2A	# sb          $t8, -0x11D6($at)
	.word	0x90480001	# lbu         $t0, 0x1($v0)
	.word	0x00000000	# nop
	.word	0xA028EE2D	# sb          $t0, -0x11D3($at)
	.word	0x90490006	# lbu         $t1, 0x6($v0)
	.word	0x00000000	# nop
	.word	0xA029EE2B	# sb          $t1, -0x11D5($at)
	.word	0x904A0007	# lbu         $t2, 0x7($v0)
	jal	SpuVmAlloc
	.word	0xA02AEE2C	# sb          $t2, -0x11D4($at)
	.word	0x3C0C800E	# lui         $t4, 0x800E
	.word	0x818CEAA0	# lb          $t4, -0x1560($t4)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x0002CC00	# sll         $t9, $v0, 16
	.word	0x00195C03	# sra         $t3, $t9, 16
	.word	0xA422EE30	# sh          $v0, -0x11D0($at)
	.word	0x016C082A	# slt         $at, $t3, $t4
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x10000026	# b           . + 4 + (0x26 << 2)
	.word	0xA031EE25	# sb          $s1, -0x11DB($at)
	.word	0x3C0E800E	# lui         $t6, 0x800E
	.word	0x85CEEE30	# lh          $t6, -0x11D0($t6)
	.word	0x3C0D800E	# lui         $t5, 0x800E
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x02AF1021	# addu        $v0, $s5, $t7
	.word	0xA0560017	# sb          $s6, 0x17($v0)
	.word	0xA4400002	# sh          $zero, 0x2($v0)
	.word	0x81ADEE18	# lb          $t5, -0x11E8($t5)
	.word	0xA4540012	# sh          $s4, 0x12($v0)
	.word	0xA453000C	# sh          $s3, 0xC($v0)
	.word	0xA44D000A	# sh          $t5, 0xA($v0)
	.word	0x87B80178	# lh          $t8, 0x178($sp)
	.word	0xA4510010	# sh          $s1, 0x10($v0)
	.word	0xA45E0008	# sh          $fp, 0x8($v0)
	.word	0x3C08800E	# lui         $t0, 0x800E
	.word	0xA458000E	# sh          $t8, 0xE($v0)
	.word	0x8108EE28	# lb          $t0, -0x11D8($t0)
	.word	0x3C09800E	# lui         $t1, 0x800E
	.word	0xA4480014	# sh          $t0, 0x14($v0)
	.word	0x8529EE2E	# lh          $t1, -0x11D2($t1)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xA4490000	# sh          $t1, 0x0($v0)
	jal	snd_vm_set_voice_regs
	.word	0xA031EE25	# sb          $s1, -0x11DB($at)
	jal	snd_vm_note_pitch
	.word	0x00000000	# nop
	.word	0x02402021	# addu        $a0, $s2, $zero
	jal	SpuVmKeyOnNow
	.word	0x3045FFFF	# andi        $a1, $v0, 0xFFFF
	.word	0x3C19800E	# lui         $t9, 0x800E
	.word	0x8739EE30	# lh          $t9, -0x11D0($t9)
	.word	0x3C13800E	# lui         $s3, 0x800E
	.word	0x00175100	# sll         $t2, $s7, 4
	.word	0x8273EE1F	# lb          $s3, -0x11E1($s3)
	.word	0x0159B825	# or          $s7, $t2, $t9
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x321000FF	# andi        $s0, $s0, 0xFF
	.word	0x0212082B	# sltu        $at, $s0, $s2
	.word	0x1420FFA7	# bnez        $at, . + 4 + (-0x59 << 2)
	.word	0x27AD0170	# addiu       $t5, $sp, 0x170
	.word	0x8FB4003C	# lw          $s4, 0x3C($sp)
	.word	0x8FB50038	# lw          $s5, 0x38($sp)
	.word	0x8FB60034	# lw          $s6, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x02E01021	# addu        $v0, $s7, $zero
	.word	0x8FB7004C	# lw          $s7, 0x4C($sp)
	.word	0x8FB30050	# lw          $s3, 0x50($sp)
	.word	0x8FBE0048	# lw          $fp, 0x48($sp)
	.word	0x00000000	# nop
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8FB00020	# lw          $s0, 0x20($sp)
	.word	0x8FB10024	# lw          $s1, 0x24($sp)
	.word	0x8FB20028	# lw          $s2, 0x28($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0170	# addiu       $sp, $sp, 0x170
	.end	SpuVmSeKeyOn
	.set	reorder
