/*
 * cd_toc_gettd: NON_MATCHING in src/rom/cdrom.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cd_toc_gettd 2
cd_toc_gettd:
	.frame	$sp, 0, $31
	.word	0x3C03A001	# lui         $v1, 0xA001
	.word	0x906391B8	# lbu         $v1, -0x6E48($v1)
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	.word	0x8C84DF5C	# lw          $a0, -0x20A4($a0)
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0x3C0EA001	# lui         $t6, 0xA001
	.word	0x8DCE91A4	# lw          $t6, -0x6E5C($t6)
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x00037880	# sll         $t7, $v1, 2
	.word	0x90980000	# lbu         $t8, 0x0($a0)
	.word	0x01E37823	# subu        $t7, $t7, $v1
	.word	0x01CF1021	# addu        $v0, $t6, $t7
	.word	0xA058FFFD	# sb          $t8, -0x3($v0)
	.word	0x90990000	# lbu         $t9, 0x0($a0)
	.word	0x3C08A001	# lui         $t0, 0xA001
	.word	0xA059FFFE	# sb          $t9, -0x2($v0)
	.word	0x910891B7	# lbu         $t0, -0x6E49($t0)
	.word	0x00000000	# nop
	.word	0x0103082B	# sltu        $at, $t0, $v1
	.word	0x1020000A	# beqz        $at, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x3409FFFF	# ori         $t1, $zero, 0xFFFF
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0x3C04F000	# lui         $a0, 0xF000
	.word	0xAC299154	# sw          $t1, -0x6EAC($at)
	.word	0x34840003	# ori         $a0, $a0, 0x3
	jal	B_DeliverEvent
	.word	0x24050020	# addiu       $a1, $zero, 0x20
	.word	0x10000023	# b           . + 4 + (0x23 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x3C05BFC1	# lui         $a1, 0xBFC1
	.word	0x8CA5DF58	# lw          $a1, -0x20A8($a1)
	.word	0x24010010	# addiu       $at, $zero, 0x10
	.word	0x90A20000	# lbu         $v0, 0x0($a1)
	.word	0x00000000	# nop
	.word	0x304A0010	# andi        $t2, $v0, 0x10
	.word	0x11410006	# beq         $t2, $at, . + 4 + (0x6 << 2)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	jal	cd_send_init
	.word	0x00000000	# nop
	.word	0x10000017	# b           . + 4 + (0x17 << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x0061001B	# divu        $zero, $v1, $at
	.word	0xA0A00000	# sb          $zero, 0x0($a1)
	.word	0x3C0FBFC1	# lui         $t7, 0xBFC1
	.word	0x8DEFDF60	# lw          $t7, -0x20A0($t7)
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0x24180014	# addiu       $t8, $zero, 0x14
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x24190014	# addiu       $t9, $zero, 0x14
	.word	0x306300FF	# andi        $v1, $v1, 0xFF
	.word	0x00005812	# mflo        $t3
	.word	0x000B6100	# sll         $t4, $t3, 4
	.word	0x318D00FF	# andi        $t5, $t4, 0xFF
	.word	0x00007010	# mfhi        $t6
	.word	0x01AE1021	# addu        $v0, $t5, $t6
	.word	0x304200FF	# andi        $v0, $v0, 0xFF
	.word	0xA1E20000	# sb          $v0, 0x0($t7)
	.word	0xAC389154	# sw          $t8, -0x6EAC($at)
	.word	0xA0990000	# sb          $t9, 0x0($a0)
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0xA02391B8	# sb          $v1, -0x6E48($at)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	cd_toc_gettd
	.set	reorder
