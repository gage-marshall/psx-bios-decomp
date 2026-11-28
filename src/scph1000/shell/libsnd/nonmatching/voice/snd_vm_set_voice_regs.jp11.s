/*
 * snd_vm_set_voice_regs: NON_MATCHING in src/scph1000/shell/libsnd/voice.c; its words as the ROM has them (jp11).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	snd_vm_set_voice_regs 2
snd_vm_set_voice_regs:
	.frame	$sp, 0, $31
	.word	0x3C028010	# lui         $v0, 0x8010
	.word	0x3C0E8010	# lui         $t6, 0x8010
	.word	0x8442F7F0	# lh          $v0, -0x810($v0)
	.word	0x81CEF7DF	# lb          $t6, -0x821($t6)
	.word	0x3C048010	# lui         $a0, 0x8010
	.word	0x3C188010	# lui         $t8, 0x8010
	.word	0x8484F7EE	# lh          $a0, -0x812($a0)
	.word	0x8318F7E5	# lb          $t8, -0x81B($t8)
	.word	0x000210C0	# sll         $v0, $v0, 3
	.word	0x000E7900	# sll         $t7, $t6, 4
	.word	0x00021400	# sll         $v0, $v0, 16
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x30990001	# andi        $t9, $a0, 0x1
	.word	0x01F81821	# addu        $v1, $t7, $t8
	.word	0x00021403	# sra         $v0, $v0, 16
	.word	0x1B200013	# blez        $t9, . + 4 + (0x13 << 2)
	.word	0xA423F7F4	# sh          $v1, -0x80C($at)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x2489FFFF	# addiu       $t1, $a0, -0x1
	.word	0x05210002	# bgez        $t1, . + 4 + (0x2 << 2)
	.word	0x01200821	# addu        $at, $t1, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00015043	# sra         $t2, $at, 1
	.word	0x8D08C524	# lw          $t0, -0x3ADC($t0)
	.word	0x000A5900	# sll         $t3, $t2, 4
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCEBCB4	# lw          $t6, -0x434C($t6)
	.word	0x010B6021	# addu        $t4, $t0, $t3
	.word	0x958D000C	# lhu         $t5, 0xC($t4)
	.word	0x00022840	# sll         $a1, $v0, 1
	.word	0x01C57821	# addu        $t7, $t6, $a1
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA5ED0006	# sh          $t5, 0x6($t7)
	.word	0x10000012	# b           . + 4 + (0x12 << 2)
	.word	0xA422F7F2	# sh          $v0, -0x80E($at)
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x2499FFFF	# addiu       $t9, $a0, -0x1
	.word	0x07210002	# bgez        $t9, . + 4 + (0x2 << 2)
	.word	0x03200821	# addu        $at, $t9, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00014843	# sra         $t1, $at, 1
	.word	0x8F18C524	# lw          $t8, -0x3ADC($t8)
	.word	0x00095100	# sll         $t2, $t1, 4
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x8D8CBCB4	# lw          $t4, -0x434C($t4)
	.word	0x030A4021	# addu        $t0, $t8, $t2
	.word	0x950B000E	# lhu         $t3, 0xE($t0)
	.word	0x00022840	# sll         $a1, $v0, 1
	.word	0x01857021	# addu        $t6, $t4, $a1
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA5CB0006	# sh          $t3, 0x6($t6)
	.word	0xA422F7F2	# sh          $v0, -0x80E($at)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DADC528	# lw          $t5, -0x3AD8($t5)
	.word	0x00031140	# sll         $v0, $v1, 5
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29BCB4	# lw          $t1, -0x434C($t1)
	.word	0x01A27821	# addu        $t7, $t5, $v0
	.word	0x95F90010	# lhu         $t9, 0x10($t7)
	.word	0x0125C021	# addu        $t8, $t1, $a1
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0xA7190008	# sh          $t9, 0x8($t8)
	.word	0x8D4AC528	# lw          $t2, -0x3AD8($t2)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x3C0B8010	# lui         $t3, 0x8010
	.word	0x01424021	# addu        $t0, $t2, $v0
	.word	0x950C0012	# lhu         $t4, 0x12($t0)
	.word	0x956BF7B8	# lhu         $t3, -0x848($t3)
	.word	0x8DADBCB4	# lw          $t5, -0x434C($t5)
	.word	0x018B7021	# addu        $t6, $t4, $t3
	.word	0x01A57821	# addu        $t7, $t5, $a1
	.word	0x03E00008	# jr          $ra
	.word	0xA5EE000A	# sh          $t6, 0xA($t7)
	.end	snd_vm_set_voice_regs
	.set	reorder
