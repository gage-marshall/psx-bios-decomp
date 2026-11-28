/*
 * snd_vm_note2pitch: NON_MATCHING in src/scph1000/shell/libsnd/voice.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	snd_vm_note2pitch 2
snd_vm_note2pitch:
	.frame	$sp, 0, $31
	.word	0x3C0E8010	# lui         $t6, 0x8010
	.word	0x81CEBACF	# lb          $t6, -0x4531($t6)
	.word	0x3C188010	# lui         $t8, 0x8010
	.word	0x8318BAD5	# lb          $t8, -0x452B($t8)
	.word	0x000E7900	# sll         $t7, $t6, 4
	.word	0x01F81821	# addu        $v1, $t7, $t8
	.word	0x00031C00	# sll         $v1, $v1, 16
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39CD10	# lw          $t9, -0x32F0($t9)
	.word	0x00031C03	# sra         $v1, $v1, 16
	.word	0x00034140	# sll         $t0, $v1, 5
	.word	0x03284821	# addu        $t1, $t9, $t0
	.word	0x912A0005	# lbu         $t2, 0x5($t1)
	.word	0x30A5FFFF	# andi        $a1, $a1, 0xFFFF
	.word	0x00AA1021	# addu        $v0, $a1, $t2
	.word	0x000210C2	# srl         $v0, $v0, 3
	.word	0x00021400	# sll         $v0, $v0, 16
	.word	0x00021403	# sra         $v0, $v0, 16
	.word	0x28410010	# slti        $at, $v0, 0x10
	.word	0x3084FFFF	# andi        $a0, $a0, 0xFFFF
	.word	0x14200005	# bnez        $at, . + 4 + (0x5 << 2)
	.word	0x00003021	# addu        $a2, $zero, $zero
	.word	0x2442FFF0	# addiu       $v0, $v0, -0x10
	.word	0x00021400	# sll         $v0, $v0, 16
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x00021403	# sra         $v0, $v0, 16
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x8D6BCD10	# lw          $t3, -0x32F0($t3)
	.word	0x00036140	# sll         $t4, $v1, 5
	.word	0x016C6821	# addu        $t5, $t3, $t4
	.word	0x91AE0004	# lbu         $t6, 0x4($t5)
	.word	0x2401000C	# addiu       $at, $zero, 0xC
	.word	0x008E7823	# subu        $t7, $a0, $t6
	.word	0x25F8003C	# addiu       $t8, $t7, 0x3C
	.word	0x0018CC00	# sll         $t9, $t8, 16
	.word	0x00194403	# sra         $t0, $t9, 16
	.word	0x00C83021	# addu        $a2, $a2, $t0
	.word	0x00063400	# sll         $a2, $a2, 16
	.word	0x00063403	# sra         $a2, $a2, 16
	.word	0x00C1001A	# div         $zero, $a2, $at
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x00004810	# mfhi        $t1
	.word	0x00095400	# sll         $t2, $t1, 16
	.word	0x000A5C03	# sra         $t3, $t2, 16
	.word	0x00003812	# mflo        $a3
	.word	0x000B6100	# sll         $t4, $t3, 4
	.word	0x00073C00	# sll         $a3, $a3, 16
	.word	0x01826821	# addu        $t5, $t4, $v0
	.word	0x00073C03	# sra         $a3, $a3, 16
	.word	0x000D7040	# sll         $t6, $t5, 1
	.word	0x24E7FFFB	# addiu       $a3, $a3, -0x5
	.word	0x00AE2821	# addu        $a1, $a1, $t6
	.word	0x00073C00	# sll         $a3, $a3, 16
	.word	0x94A5C4AC	# lhu         $a1, -0x3B54($a1)
	.word	0x00073C03	# sra         $a3, $a3, 16
	.word	0x18E00004	# blez        $a3, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x00E52804	# sllv        $a1, $a1, $a3
	.word	0x10000006	# b           . + 4 + (0x6 << 2)
	.word	0x30A5FFFF	# andi        $a1, $a1, 0xFFFF
	.word	0x04E10004	# bgez        $a3, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x00077823	# negu        $t7, $a3
	.word	0x01E52806	# srlv        $a1, $a1, $t7
	.word	0x30A5FFFF	# andi        $a1, $a1, 0xFFFF
	.word	0x03E00008	# jr          $ra
	.word	0x00A01021	# addu        $v0, $a1, $zero
	.end	snd_vm_note2pitch
	.set	reorder
