/*
 * SpuVmSeKeyOn: NON_MATCHING in src/scph1000/shell/libsnd/voice.c; its words as the ROM has them (jp11).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SpuVmSeKeyOn 2
SpuVmSeKeyOn:
	.frame	$sp, 0, $31
	.word	0x27BDFEA0	# addiu       $sp, $sp, -0x160
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0x00058400	# sll         $s0, $a1, 16
	.word	0xAFB1001C	# sw          $s1, 0x1C($sp)
	.word	0xAFA60168	# sw          $a2, 0x168($sp)
	.word	0x00048C00	# sll         $s1, $a0, 16
	.word	0x00108403	# sra         $s0, $s0, 16
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFB20020	# sw          $s2, 0x20($sp)
	.word	0x87A50168	# lh          $a1, 0x168($sp)
	.word	0x30F2FFFF	# andi        $s2, $a3, 0xFFFF
	.word	0x00118C03	# sra         $s1, $s1, 16
	jal	SpuVmVSetUp
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x10400003	# beqz        $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x100000A4	# b           . + 4 + (0xA4 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0xAFB30040	# sw          $s3, 0x40($sp)
	.word	0x3C138010	# lui         $s3, 0x8010
	.word	0x8273F7DF	# lb          $s3, -0x821($s3)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x87A60168	# lh          $a2, 0x168($sp)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x97A30170	# lhu         $v1, 0x170($sp)
	.word	0x97AE0174	# lhu         $t6, 0x174($sp)
	.word	0x8DEFC524	# lw          $t7, -0x3ADC($t7)
	.word	0xAFBE0038	# sw          $fp, 0x38($sp)
	.word	0x0240F021	# addu        $fp, $s2, $zero
	.word	0x0006C100	# sll         $t8, $a2, 4
	.word	0xAFB7003C	# sw          $s7, 0x3C($sp)
	.word	0xA031F7D8	# sb          $s1, -0x828($at)
	.word	0xA03EF7DA	# sb          $fp, -0x826($at)
	.word	0xA020F7DB	# sb          $zero, -0x825($at)
	.word	0xA023F7DC	# sb          $v1, -0x824($at)
	.word	0xA02EF7DD	# sb          $t6, -0x823($at)
	.word	0x01F81021	# addu        $v0, $t7, $t8
	.word	0x90590001	# lbu         $t9, 0x1($v0)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA039F7E2	# sb          $t9, -0x81E($at)
	.word	0x90480004	# lbu         $t0, 0x4($v0)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0xA028F7E3	# sb          $t0, -0x81D($at)
	.word	0x90490000	# lbu         $t1, 0x0($v0)
	.word	0x8D4AC520	# lw          $t2, -0x3AE0($t2)
	.word	0xA029F7E4	# sb          $t1, -0x81C($at)
	.word	0x954B0012	# lhu         $t3, 0x12($t2)
	.word	0x0000B821	# addu        $s7, $zero, $zero
	.word	0x026B082B	# sltu        $at, $s3, $t3
	.word	0x14200006	# bnez        $at, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x8FB30040	# lw          $s3, 0x40($sp)
	.word	0x8FB7003C	# lw          $s7, 0x3C($sp)
	.word	0x8FBE0038	# lw          $fp, 0x38($sp)
	.word	0x1000007E	# b           . + 4 + (0x7E << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x14600008	# bnez        $v1, . + 4 + (0x8 << 2)
	.word	0x27A40058	# addiu       $a0, $sp, 0x58
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x02002821	# addu        $a1, $s0, $zero
	jal	SpuVmSeKeyOff
	.word	0x02403821	# addu        $a3, $s2, $zero
	.word	0x10000072	# b           . + 4 + (0x72 << 2)
	.word	0x02E01021	# addu        $v0, $s7, $zero
	.word	0x27A40058	# addiu       $a0, $sp, 0x58
	jal	snd_vm_collect_tones
	.word	0x27A500D8	# addiu       $a1, $sp, 0xD8
	.word	0x304C00FF	# andi        $t4, $v0, 0xFF
	.word	0x305200FF	# andi        $s2, $v0, 0xFF
	.word	0x1180006A	# beqz        $t4, . + 4 + (0x6A << 2)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0xAFB40030	# sw          $s4, 0x30($sp)
	.word	0x3C148010	# lui         $s4, 0x8010
	.word	0xAFB5002C	# sw          $s5, 0x2C($sp)
	.word	0x3C138010	# lui         $s3, 0x8010
	.word	0x3C158010	# lui         $s5, 0x8010
	.word	0xAFB60028	# sw          $s6, 0x28($sp)
	.word	0x8273F7DF	# lb          $s3, -0x821($s3)
	.word	0x8294F7D9	# lb          $s4, -0x827($s4)
	.word	0x24160001	# addiu       $s6, $zero, 0x1
	.word	0x26B5F468	# addiu       $s5, $s5, -0xB98
	.word	0x27AD0160	# addiu       $t5, $sp, 0x160
	.word	0x020D7021	# addu        $t6, $s0, $t5
	.word	0x91CFFF78	# lbu         $t7, -0x88($t6)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x020DC021	# addu        $t8, $s0, $t5
	.word	0xA42FF7EE	# sh          $t7, -0x812($at)
	.word	0x8311FEF8	# lb          $s1, -0x108($t8)
	.word	0x00134100	# sll         $t0, $s3, 4
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x01114821	# addu        $t1, $t0, $s1
	.word	0x8F39C528	# lw          $t9, -0x3AD8($t9)
	.word	0x312AFFFF	# andi        $t2, $t1, 0xFFFF
	.word	0x000A5940	# sll         $t3, $t2, 5
	.word	0x032B1021	# addu        $v0, $t9, $t3
	.word	0x904C0000	# lbu         $t4, 0x0($v0)
	.word	0x00000000	# nop
	.word	0xA02CF7E8	# sb          $t4, -0x818($at)
	.word	0x904E0002	# lbu         $t6, 0x2($v0)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA02EF7E6	# sb          $t6, -0x81A($at)
	.word	0x904F0003	# lbu         $t7, 0x3($v0)
	.word	0x00000000	# nop
	.word	0xA02FF7E7	# sb          $t7, -0x819($at)
	.word	0x904D0004	# lbu         $t5, 0x4($v0)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA02DF7E9	# sb          $t5, -0x817($at)
	.word	0x90580005	# lbu         $t8, 0x5($v0)
	.word	0x00000000	# nop
	.word	0xA038F7EA	# sb          $t8, -0x816($at)
	.word	0x90480001	# lbu         $t0, 0x1($v0)
	.word	0x00000000	# nop
	.word	0xA028F7ED	# sb          $t0, -0x813($at)
	.word	0x90490006	# lbu         $t1, 0x6($v0)
	.word	0x00000000	# nop
	.word	0xA029F7EB	# sb          $t1, -0x815($at)
	.word	0x904A0007	# lbu         $t2, 0x7($v0)
	jal	SpuVmAlloc
	.word	0xA02AF7EC	# sb          $t2, -0x814($at)
	.word	0x3C0C8010	# lui         $t4, 0x8010
	.word	0x818CF460	# lb          $t4, -0xBA0($t4)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x0002CC00	# sll         $t9, $v0, 16
	.word	0x00195C03	# sra         $t3, $t9, 16
	.word	0xA422F7F0	# sh          $v0, -0x810($at)
	.word	0x016C082A	# slt         $at, $t3, $t4
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x10000026	# b           . + 4 + (0x26 << 2)
	.word	0xA031F7E5	# sb          $s1, -0x81B($at)
	.word	0x3C0E8010	# lui         $t6, 0x8010
	.word	0x85CEF7F0	# lh          $t6, -0x810($t6)
	.word	0x3C0D8010	# lui         $t5, 0x8010
	.word	0x000E7880	# sll         $t7, $t6, 2
	.word	0x01EE7823	# subu        $t7, $t7, $t6
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x02AF1021	# addu        $v0, $s5, $t7
	.word	0xA0560017	# sb          $s6, 0x17($v0)
	.word	0xA4400002	# sh          $zero, 0x2($v0)
	.word	0x81ADF7D8	# lb          $t5, -0x828($t5)
	.word	0xA4540012	# sh          $s4, 0x12($v0)
	.word	0xA453000C	# sh          $s3, 0xC($v0)
	.word	0xA44D000A	# sh          $t5, 0xA($v0)
	.word	0x87B80168	# lh          $t8, 0x168($sp)
	.word	0xA4510010	# sh          $s1, 0x10($v0)
	.word	0xA45E0008	# sh          $fp, 0x8($v0)
	.word	0x3C088010	# lui         $t0, 0x8010
	.word	0xA458000E	# sh          $t8, 0xE($v0)
	.word	0x8108F7E8	# lb          $t0, -0x818($t0)
	.word	0x3C098010	# lui         $t1, 0x8010
	.word	0xA4480014	# sh          $t0, 0x14($v0)
	.word	0x8529F7EE	# lh          $t1, -0x812($t1)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA4490000	# sh          $t1, 0x0($v0)
	jal	snd_vm_set_voice_regs
	.word	0xA031F7E5	# sb          $s1, -0x81B($at)
	jal	snd_vm_note_pitch
	.word	0x00000000	# nop
	.word	0x02402021	# addu        $a0, $s2, $zero
	jal	SpuVmKeyOnNow
	.word	0x3045FFFF	# andi        $a1, $v0, 0xFFFF
	.word	0x3C198010	# lui         $t9, 0x8010
	.word	0x8739F7F0	# lh          $t9, -0x810($t9)
	.word	0x3C138010	# lui         $s3, 0x8010
	.word	0x00175100	# sll         $t2, $s7, 4
	.word	0x8273F7DF	# lb          $s3, -0x821($s3)
	.word	0x0159B825	# or          $s7, $t2, $t9
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x321000FF	# andi        $s0, $s0, 0xFF
	.word	0x0212082B	# sltu        $at, $s0, $s2
	.word	0x1420FFA7	# bnez        $at, . + 4 + (-0x59 << 2)
	.word	0x27AD0160	# addiu       $t5, $sp, 0x160
	.word	0x8FB40030	# lw          $s4, 0x30($sp)
	.word	0x8FB5002C	# lw          $s5, 0x2C($sp)
	.word	0x8FB60028	# lw          $s6, 0x28($sp)
	.word	0x00000000	# nop
	.word	0x02E01021	# addu        $v0, $s7, $zero
	.word	0x8FB7003C	# lw          $s7, 0x3C($sp)
	.word	0x8FB30040	# lw          $s3, 0x40($sp)
	.word	0x8FBE0038	# lw          $fp, 0x38($sp)
	.word	0x00000000	# nop
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x8FB1001C	# lw          $s1, 0x1C($sp)
	.word	0x8FB20020	# lw          $s2, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0160	# addiu       $sp, $sp, 0x160
	.end	SpuVmSeKeyOn
	.set	reorder
