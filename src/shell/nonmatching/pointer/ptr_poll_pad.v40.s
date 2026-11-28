/*
 * ptr_poll_pad: NON_MATCHING in src/shell/pointer.c; its words as the ROM has them (v40).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	ptr_poll_pad 2
ptr_poll_pad:
	.frame	$sp, 0, $31
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE87C8	# lw          $t6, -0x7838($t6)
	.word	0x27BDFFB8	# addiu       $sp, $sp, -0x48
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x1DC00085	# bgtz        $t6, . + 4 + (0x85 << 2)
	.word	0xAFA40048	# sw          $a0, 0x48($sp)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF87CC	# lw          $t7, -0x7834($t7)
	.word	0x00000000	# nop
	.word	0x15E00081	# bnez        $t7, . + 4 + (0x81 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27A40044	# addiu       $a0, $sp, 0x44
	.word	0x27A50040	# addiu       $a1, $sp, 0x40
	jal	ptr_poll_input
	.word	0x27A60038	# addiu       $a2, $sp, 0x38
	.word	0x3C01800B	# lui         $at, 0x800B
	.word	0xAC225E38	# sw          $v0, 0x5E38($at)
	.word	0x8FA70038	# lw          $a3, 0x38($sp)
	.word	0x24010010	# addiu       $at, $zero, 0x10
	.word	0x14410048	# bne         $v0, $at, . + 4 + (0x48 << 2)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x8FA40044	# lw          $a0, 0x44($sp)
	.word	0x8FA50040	# lw          $a1, 0x40($sp)
	.word	0x3C06800B	# lui         $a2, 0x800B
	.word	0x27B80034	# addiu       $t8, $sp, 0x34
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC27BDD4	# sw          $a3, -0x422C($at)
	.word	0xAFB80010	# sw          $t8, 0x10($sp)
	jal	ptr_hit_test_buttons
	.word	0x24C65E34	# addiu       $a2, $a2, 0x5E34
	.word	0x3C078009	# lui         $a3, 0x8009
	.word	0x8CE7BDD4	# lw          $a3, -0x422C($a3)
	.word	0x00000000	# nop
	.word	0x14E00004	# bnez        $a3, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC398A64	# sw          $t9, -0x759C($at)
	.word	0x14400009	# bnez        $v0, . + 4 + (0x9 << 2)
	.word	0x3C010100	# lui         $at, 0x100
	.word	0x34210100	# ori         $at, $at, 0x100
	.word	0x10E10016	# beq         $a3, $at, . + 4 + (0x16 << 2)
	.word	0x00000000	# nop
	.word	0x10E00002	# beqz        $a3, . + 4 + (0x2 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC208A64	# sw          $zero, -0x759C($at)
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x2401FFFE	# addiu       $at, $zero, -0x2
	.word	0x14410007	# bne         $v0, $at, . + 4 + (0x7 << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2087C8	# sw          $zero, -0x7838($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24080040	# addiu       $t0, $zero, 0x40
	.word	0xAC2887CC	# sw          $t0, -0x7834($at)
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14410005	# bne         $v0, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x14E00003	# bnez        $a3, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x8FA70034	# lw          $a3, 0x34($sp)
	.word	0x00000000	# nop
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D298A64	# lw          $t1, -0x759C($t1)
	.word	0x00000000	# nop
	.word	0x15200002	# bnez        $t1, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C0A8009	# lui         $t2, 0x8009
	.word	0x8D4ABDE4	# lw          $t2, -0x421C($t2)
	.word	0x00000000	# nop
	.word	0x11400003	# beqz        $t2, . + 4 + (0x3 << 2)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x1000003E	# b           . + 4 + (0x3E << 2)
	.word	0xAC27BDD4	# sw          $a3, -0x422C($at)
	.word	0x3C0100F0	# lui         $at, 0xF0
	.word	0x342100F0	# ori         $at, $at, 0xF0
	.word	0x00E15824	# and         $t3, $a3, $at
	.word	0x15600003	# bnez        $t3, . + 4 + (0x3 << 2)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x10000037	# b           . + 4 + (0x37 << 2)
	.word	0xAC27BDD4	# sw          $a3, -0x422C($at)
	.word	0x240C0040	# addiu       $t4, $zero, 0x40
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2C87CC	# sw          $t4, -0x7834($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x10000030	# b           . + 4 + (0x30 << 2)
	.word	0xAC27BDD4	# sw          $a3, -0x422C($at)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410003	# bne         $v0, $at, . + 4 + (0x3 << 2)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0x1000002B	# b           . + 4 + (0x2B << 2)
	.word	0xAC27BDD4	# sw          $a3, -0x422C($at)
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC27BDD4	# sw          $a3, -0x422C($at)
	jal	ptr_check_hot_buttons
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x2401FFFE	# addiu       $at, $zero, -0x2
	.word	0x1441000D	# bne         $v0, $at, . + 4 + (0xD << 2)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC2087C8	# sw          $zero, -0x7838($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x240D0040	# addiu       $t5, $zero, 0x40
	.word	0xAC2D87CC	# sw          $t5, -0x7834($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018009	# lui         $at, 0x8009
	jal	obj_get_selected_id
	.word	0xAC27BDD4	# sw          $a3, -0x422C($at)
	jal	obj_get_sprite
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x3C01800B	# lui         $at, 0x800B
	.word	0xAC225E34	# sw          $v0, 0x5E34($at)
	.word	0x3C0E8009	# lui         $t6, 0x8009
	.word	0x8DCEBDE4	# lw          $t6, -0x421C($t6)
	.word	0x00000000	# nop
	.word	0x15C00014	# bnez        $t6, . + 4 + (0x14 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C078009	# lui         $a3, 0x8009
	.word	0x8CE7BDD4	# lw          $a3, -0x422C($a3)
	.word	0x3C0100F0	# lui         $at, 0xF0
	.word	0x342100F0	# ori         $at, $at, 0xF0
	.word	0x00E17824	# and         $t7, $a3, $at
	.word	0x11E0000D	# beqz        $t7, . + 4 + (0xD << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x24180040	# addiu       $t8, $zero, 0x40
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC3887CC	# sw          $t8, -0x7834($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018009	# lui         $at, 0x8009
	jal	obj_get_selected_id
	.word	0xAC27BDD4	# sw          $a3, -0x422C($at)
	jal	obj_get_sprite
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x3C01800B	# lui         $at, 0x800B
	.word	0xAC225E34	# sw          $v0, 0x5E34($at)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0048	# addiu       $sp, $sp, 0x48
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	ptr_poll_pad
	.set	reorder
