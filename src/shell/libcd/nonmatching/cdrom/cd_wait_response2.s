/*
 * cd_wait_response2: NON_MATCHING in src/shell/libcd/cdrom.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cd_wait_response2 2
cd_wait_response2:
	.frame	$sp, 0, $31
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x27BDFFD8	# addiu       $sp, $sp, -0x28
	.word	0x8CA59C5C	# lw          $a1, -0x63A4($a1)
	.word	0x8C849C50	# lw          $a0, -0x63B0($a0)
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0xA0860000	# sb          $a2, 0x0($a0)
	.word	0x90A20000	# lbu         $v0, 0x0($a1)
	.word	0x00000000	# nop
	.word	0x30430007	# andi        $v1, $v0, 0x7
	.word	0x1060FFFB	# beqz        $v1, . + 4 + (-0x5 << 2)
	.word	0x00000000	# nop
	jal	cd_ack_irq_flags
	.word	0xAFA3001C	# sw          $v1, 0x1C($sp)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE9C54	# lw          $t6, -0x63AC($t6)
	.word	0x8FA3001C	# lw          $v1, 0x1C($sp)
	.word	0x24010005	# addiu       $at, $zero, 0x5
	.word	0x91C40000	# lbu         $a0, 0x0($t6)
	.word	0x14610004	# bne         $v1, $at, . + 4 + (0x4 << 2)
	.word	0x00801021	# addu        $v0, $a0, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x00801021	# addu        $v0, $a0, $zero
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0028	# addiu       $sp, $sp, 0x28
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	cd_wait_response2
	.set	reorder
