/*
 * ptr_poll_pad: NON_MATCHING in src/shell/pointer.c; its words as the ROM has them (v44).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	ptr_poll_pad 2
ptr_poll_pad:
	.frame	$sp, 0, $31
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCEA524	# lw          $t6, -0x5ADC($t6)
	.word	0x27BDFFC8	# addiu       $sp, $sp, -0x38
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x1DC00078	# bgtz        $t6, . + 4 + (0x78 << 2)
	.word	0xAFA40038	# sw          $a0, 0x38($sp)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEFA528	# lw          $t7, -0x5AD8($t7)
	.word	0x00000000	# nop
	.word	0x15E00074	# bnez        $t7, . + 4 + (0x74 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27A40034	# addiu       $a0, $sp, 0x34
	.word	0x27A50030	# addiu       $a1, $sp, 0x30
	jal	ptr_poll_input
	.word	0x27A60028	# addiu       $a2, $sp, 0x28
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC22A8A8	# sw          $v0, -0x5758($at)
	.word	0x8FA70028	# lw          $a3, 0x28($sp)
	.word	0x24010010	# addiu       $at, $zero, 0x10
	.word	0x14410044	# bne         $v0, $at, . + 4 + (0x44 << 2)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x8FA40034	# lw          $a0, 0x34($sp)
	.word	0x8FA50030	# lw          $a1, 0x30($sp)
	.word	0x3C06800C	# lui         $a2, 0x800C
	.word	0x27B80024	# addiu       $t8, $sp, 0x24
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC2709BC	# sw          $a3, 0x9BC($at)
	.word	0xAFB80010	# sw          $t8, 0x10($sp)
	jal	ptr_hit_test_buttons
	.word	0x24C6A8A4	# addiu       $a2, $a2, -0x575C
	.word	0x3C078009	# lui         $a3, 0x8009
	.word	0x8CE709BC	# lw          $a3, 0x9BC($a3)
	.word	0x00000000	# nop
	.word	0x14E00004	# bnez        $a3, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC39A7A8	# sw          $t9, -0x5858($at)
	.word	0x14400009	# bnez        $v0, . + 4 + (0x9 << 2)
	.word	0x3C010100	# lui         $at, 0x100
	.word	0x34210100	# ori         $at, $at, 0x100
	.word	0x10E10012	# beq         $a3, $at, . + 4 + (0x12 << 2)
	.word	0x00000000	# nop
	.word	0x10E00002	# beqz        $a3, . + 4 + (0x2 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20A7A8	# sw          $zero, -0x5858($at)
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x2401FFFE	# addiu       $at, $zero, -0x2
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410005	# bne         $v0, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x14E00003	# bnez        $a3, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x8FA70024	# lw          $a3, 0x24($sp)
	.word	0x00000000	# nop
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8D08A7A8	# lw          $t0, -0x5858($t0)
	.word	0x00000000	# nop
	.word	0x15000002	# bnez        $t0, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C098009	# lui         $t1, 0x8009
	.word	0x8D2909CC	# lw          $t1, 0x9CC($t1)
	.word	0x00000000	# nop
	.word	0x11200003	# beqz        $t1, . + 4 + (0x3 << 2)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x10000035	# b           . + 4 + (0x35 << 2)
	.word	0xAC2709BC	# sw          $a3, 0x9BC($at)
	.word	0x3C0100F0	# lui         $at, 0xF0
	.word	0x342100F0	# ori         $at, $at, 0xF0
	.word	0x00E15024	# and         $t2, $a3, $at
	.word	0x15400003	# bnez        $t2, . + 4 + (0x3 << 2)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x1000002E	# b           . + 4 + (0x2E << 2)
	.word	0xAC2709BC	# sw          $a3, 0x9BC($at)
	.word	0x240B0040	# addiu       $t3, $zero, 0x40
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2BA528	# sw          $t3, -0x5AD8($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x10000027	# b           . + 4 + (0x27 << 2)
	.word	0xAC2709BC	# sw          $a3, 0x9BC($at)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410003	# bne         $v0, $at, . + 4 + (0x3 << 2)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x10000022	# b           . + 4 + (0x22 << 2)
	.word	0xAC2709BC	# sw          $a3, 0x9BC($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC2709BC	# sw          $a3, 0x9BC($at)
	jal	ptr_check_hot_buttons
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x2401FFFE	# addiu       $at, $zero, -0x2
	.word	0x14410004	# bne         $v0, $at, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC2709BC	# sw          $a3, 0x9BC($at)
	.word	0x3C0C8009	# lui         $t4, 0x8009
	.word	0x8D8C09CC	# lw          $t4, 0x9CC($t4)
	.word	0x3C078009	# lui         $a3, 0x8009
	.word	0x8CE709BC	# lw          $a3, 0x9BC($a3)
	.word	0x15800012	# bnez        $t4, . + 4 + (0x12 << 2)
	.word	0x3C0100F0	# lui         $at, 0xF0
	.word	0x342100F0	# ori         $at, $at, 0xF0
	.word	0x00E16824	# and         $t5, $a3, $at
	.word	0x15A00003	# bnez        $t5, . + 4 + (0x3 << 2)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0xAC2709BC	# sw          $a3, 0x9BC($at)
	.word	0x240E0040	# addiu       $t6, $zero, 0x40
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2EA528	# sw          $t6, -0x5AD8($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018009	# lui         $at, 0x8009
	jal	obj_get_selected_id
	.word	0xAC2709BC	# sw          $a3, 0x9BC($at)
	jal	obj_get_sprite
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x3C01800C	# lui         $at, 0x800C
	.word	0xAC22A8A4	# sw          $v0, -0x575C($at)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0038	# addiu       $sp, $sp, 0x38
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	ptr_poll_pad
	.set	reorder
