/*
 * ptr_poll_pad: NON_MATCHING in src/shell/pointer.c; its words as the ROM has them (v41).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	ptr_poll_pad 2
ptr_poll_pad:
	.frame	$sp, 0, $31
	.word	0x3C0E8007	# lui         $t6, 0x8007
	.word	0x8DCE48E4	# lw          $t6, 0x48E4($t6)
	.word	0x27BDFFC8	# addiu       $sp, $sp, -0x38
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x1DC00085	# bgtz        $t6, . + 4 + (0x85 << 2)
	.word	0xAFA40038	# sw          $a0, 0x38($sp)
	.word	0x3C0F8007	# lui         $t7, 0x8007
	.word	0x8DEF48E8	# lw          $t7, 0x48E8($t7)
	.word	0x00000000	# nop
	.word	0x15E00081	# bnez        $t7, . + 4 + (0x81 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27A40034	# addiu       $a0, $sp, 0x34
	.word	0x27A50030	# addiu       $a1, $sp, 0x30
	jal	ptr_poll_input
	.word	0x27A60028	# addiu       $a2, $sp, 0x28
	.word	0x3C01800B	# lui         $at, 0x800B
	.word	0xAC224C58	# sw          $v0, 0x4C58($at)
	.word	0x8FA70028	# lw          $a3, 0x28($sp)
	.word	0x24010010	# addiu       $at, $zero, 0x10
	.word	0x14410048	# bne         $v0, $at, . + 4 + (0x48 << 2)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x8FA40034	# lw          $a0, 0x34($sp)
	.word	0x8FA50030	# lw          $a1, 0x30($sp)
	.word	0x3C06800B	# lui         $a2, 0x800B
	.word	0x27B80024	# addiu       $t8, $sp, 0x24
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC27AD7C	# sw          $a3, -0x5284($at)
	.word	0xAFB80010	# sw          $t8, 0x10($sp)
	jal	ptr_hit_test_buttons
	.word	0x24C64C54	# addiu       $a2, $a2, 0x4C54
	.word	0x3C078009	# lui         $a3, 0x8009
	.word	0x8CE7AD7C	# lw          $a3, -0x5284($a3)
	.word	0x00000000	# nop
	.word	0x14E00004	# bnez        $a3, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC394B80	# sw          $t9, 0x4B80($at)
	.word	0x14400009	# bnez        $v0, . + 4 + (0x9 << 2)
	.word	0x3C010100	# lui         $at, 0x100
	.word	0x34210100	# ori         $at, $at, 0x100
	.word	0x10E10016	# beq         $a3, $at, . + 4 + (0x16 << 2)
	.word	0x00000000	# nop
	.word	0x10E00002	# beqz        $a3, . + 4 + (0x2 << 2)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC204B80	# sw          $zero, 0x4B80($at)
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x2401FFFE	# addiu       $at, $zero, -0x2
	.word	0x14410007	# bne         $v0, $at, . + 4 + (0x7 << 2)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2048E4	# sw          $zero, 0x48E4($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x24080040	# addiu       $t0, $zero, 0x40
	.word	0xAC2848E8	# sw          $t0, 0x48E8($at)
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410005	# bne         $v0, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x14E00003	# bnez        $a3, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x8FA70024	# lw          $a3, 0x24($sp)
	.word	0x00000000	# nop
	.word	0x3C098007	# lui         $t1, 0x8007
	.word	0x8D294B80	# lw          $t1, 0x4B80($t1)
	.word	0x00000000	# nop
	.word	0x15200002	# bnez        $t1, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C0A8009	# lui         $t2, 0x8009
	.word	0x8D4AAD8C	# lw          $t2, -0x5274($t2)
	.word	0x00000000	# nop
	.word	0x11400003	# beqz        $t2, . + 4 + (0x3 << 2)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x1000003E	# b           . + 4 + (0x3E << 2)
	.word	0xAC27AD7C	# sw          $a3, -0x5284($at)
	.word	0x3C0100F0	# lui         $at, 0xF0
	.word	0x342100F0	# ori         $at, $at, 0xF0
	.word	0x00E15824	# and         $t3, $a3, $at
	.word	0x15600003	# bnez        $t3, . + 4 + (0x3 << 2)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x10000037	# b           . + 4 + (0x37 << 2)
	.word	0xAC27AD7C	# sw          $a3, -0x5284($at)
	.word	0x240C0040	# addiu       $t4, $zero, 0x40
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2C48E8	# sw          $t4, 0x48E8($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x10000030	# b           . + 4 + (0x30 << 2)
	.word	0xAC27AD7C	# sw          $a3, -0x5284($at)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410003	# bne         $v0, $at, . + 4 + (0x3 << 2)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x1000002B	# b           . + 4 + (0x2B << 2)
	.word	0xAC27AD7C	# sw          $a3, -0x5284($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC27AD7C	# sw          $a3, -0x5284($at)
	jal	ptr_check_hot_buttons
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x2401FFFE	# addiu       $at, $zero, -0x2
	.word	0x1441000D	# bne         $v0, $at, . + 4 + (0xD << 2)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC2048E4	# sw          $zero, 0x48E4($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x240D0040	# addiu       $t5, $zero, 0x40
	.word	0xAC2D48E8	# sw          $t5, 0x48E8($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018009	# lui         $at, 0x8009
	jal	obj_get_selected_id
	.word	0xAC27AD7C	# sw          $a3, -0x5284($at)
	jal	obj_get_sprite
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x3C01800B	# lui         $at, 0x800B
	.word	0xAC224C54	# sw          $v0, 0x4C54($at)
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x8DCEAD8C	# lw          $t6, -0x5274($t6)
	.word	0x00000000	# nop
	.word	0x15C00014	# bnez        $t6, . + 4 + (0x14 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C078009	# lui         $a3, 0x8009
	.word	0x8CE7AD7C	# lw          $a3, -0x5284($a3)
	.word	0x3C0100F0	# lui         $at, 0xF0
	.word	0x342100F0	# ori         $at, $at, 0xF0
	.word	0x00E17824	# and         $t7, $a3, $at
	.word	0x11E0000D	# beqz        $t7, . + 4 + (0xD << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x24180040	# addiu       $t8, $zero, 0x40
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC3848E8	# sw          $t8, 0x48E8($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018009	# lui         $at, 0x8009
	jal	obj_get_selected_id
	.word	0xAC27AD7C	# sw          $a3, -0x5284($at)
	jal	obj_get_sprite
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x3C01800B	# lui         $at, 0x800B
	.word	0xAC224C54	# sw          $v0, 0x4C54($at)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0038	# addiu       $sp, $sp, 0x38
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	ptr_poll_pad
	.set	reorder
