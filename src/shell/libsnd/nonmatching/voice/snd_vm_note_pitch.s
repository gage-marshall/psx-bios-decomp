/*
 * snd_vm_note_pitch: NON_MATCHING in src/shell/libsnd/voice.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	snd_vm_note_pitch 2
snd_vm_note_pitch:
	.frame	$sp, 0, $31
	.word	0x3C02800E	# lui         $v0, 0x800E
	.word	0x3C03800E	# lui         $v1, 0x800E
	.word	0x8063EE29	# lb          $v1, -0x11D7($v1)
	.word	0x8042EE1A	# lb          $v0, -0x11E6($v0)
	.word	0x3C05800E	# lui         $a1, 0x800E
	.word	0x80A5EE2A	# lb          $a1, -0x11D6($a1)
	.word	0x00433023	# subu        $a2, $v0, $v1
	.word	0x24C6003C	# addiu       $a2, $a2, 0x3C
	.word	0x00063400	# sll         $a2, $a2, 16
	.word	0x00063403	# sra         $a2, $a2, 16
	.word	0x00000000	# nop
	.word	0x04A10002	# bgez        $a1, . + 4 + (0x2 << 2)
	.word	0x00A00821	# addu        $at, $a1, $zero
	.word	0x24210007	# addiu       $at, $at, 0x7
	.word	0x000128C3	# sra         $a1, $at, 3
	.word	0x2401000C	# addiu       $at, $zero, 0xC
	.word	0x00C1001A	# div         $zero, $a2, $at
	.word	0x00004012	# mflo        $t0
	.word	0x30AEFFFF	# andi        $t6, $a1, 0xFFFF
	.word	0x00083C00	# sll         $a3, $t0, 16
	.word	0x2DC10010	# sltiu       $at, $t6, 0x10
	.word	0x30A4FFFF	# andi        $a0, $a1, 0xFFFF
	.word	0x14200002	# bnez        $at, . + 4 + (0x2 << 2)
	.word	0x00073C03	# sra         $a3, $a3, 16
	.word	0x2404000F	# addiu       $a0, $zero, 0xF
	.word	0x2401000C	# addiu       $at, $zero, 0xC
	.word	0x00C1001A	# div         $zero, $a2, $at
	.word	0x00083C00	# sll         $a3, $t0, 16
	.word	0x00045840	# sll         $t3, $a0, 1
	.word	0x00073C03	# sra         $a3, $a3, 16
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24E7FFFB	# addiu       $a3, $a3, -0x5
	.word	0x00073C00	# sll         $a3, $a3, 16
	.word	0x00073C03	# sra         $a3, $a3, 16
	.word	0x00007810	# mfhi        $t7
	.word	0x000FC400	# sll         $t8, $t7, 16
	.word	0x0018CC03	# sra         $t9, $t8, 16
	.word	0x00194900	# sll         $t1, $t9, 4
	.word	0x00095040	# sll         $t2, $t1, 1
	.word	0x014B6021	# addu        $t4, $t2, $t3
	.word	0x00AC2821	# addu        $a1, $a1, $t4
	.word	0x94A5963C	# lhu         $a1, -0x69C4($a1)
	.word	0x18E00004	# blez        $a3, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x00E52804	# sllv        $a1, $a1, $a3
	.word	0x10000006	# b           . + 4 + (0x6 << 2)
	.word	0x30A5FFFF	# andi        $a1, $a1, 0xFFFF
	.word	0x04E10004	# bgez        $a3, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x00076823	# negu        $t5, $a3
	.word	0x01A52806	# srlv        $a1, $a1, $t5
	.word	0x30A5FFFF	# andi        $a1, $a1, 0xFFFF
	.word	0x03E00008	# jr          $ra
	.word	0x00A01021	# addu        $v0, $a1, $zero
	.end	snd_vm_note_pitch
	.set	reorder
