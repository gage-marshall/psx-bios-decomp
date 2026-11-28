/*
 * SsVabTransBody: NON_MATCHING in src/scph1000/shell/libsnd/voice.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SsVabTransBody 2
SsVabTransBody:
	.frame	$sp, 0, $31
	.word	0x00051C00	# sll         $v1, $a1, 16
	.word	0x00031C03	# sra         $v1, $v1, 16
	.word	0x27BDFFD0	# addiu       $sp, $sp, -0x30
	.word	0x28610002	# slti        $at, $v1, 0x2
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x10200003	# beqz        $at, . + 4 + (0x3 << 2)
	.word	0xAFA40030	# sw          $a0, 0x30($sp)
	.word	0x04610003	# bgez        $v1, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x1000002E	# b           . + 4 + (0x2E << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C0E8010	# lui         $t6, 0x8010
	.word	0x25CEBAA2	# addiu       $t6, $t6, -0x455E
	.word	0x006E7821	# addu        $t7, $v1, $t6
	.word	0xAFAF0024	# sw          $t7, 0x24($sp)
	.word	0x91F80000	# lbu         $t8, 0x0($t7)
	.word	0x24010002	# addiu       $at, $zero, 0x2
	.word	0x13010004	# beq         $t8, $at, . + 4 + (0x4 << 2)
	.word	0x0003C880	# sll         $t9, $v1, 2
	.word	0x10000024	# b           . + 4 + (0x24 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x0003C880	# sll         $t9, $v1, 2
	.word	0x3C088010	# lui         $t0, 0x8010
	.word	0x01194021	# addu        $t0, $t0, $t9
	.word	0x8D08BAF4	# lw          $t0, -0x450C($t0)
	.word	0xAFB90020	# sw          $t9, 0x20($sp)
	.word	0xA7A30034	# sh          $v1, 0x34($sp)
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	jal	SpuSetTransferMode
	.word	0xAFA8002C	# sw          $t0, 0x2C($sp)
	.word	0x87A30034	# lh          $v1, 0x34($sp)
	.word	0x8FA4002C	# lw          $a0, 0x2C($sp)
	jal	SpuSetTransferStartAddr
	.word	0x00000000	# nop
	.word	0x8FA90020	# lw          $t1, 0x20($sp)
	.word	0x3C0A8010	# lui         $t2, 0x8010
	.word	0x254ABAF8	# addiu       $t2, $t2, -0x4508
	.word	0x012A5821	# addu        $t3, $t1, $t2
	.word	0xAFAB001C	# sw          $t3, 0x1C($sp)
	.word	0x87A30034	# lh          $v1, 0x34($sp)
	.word	0x8D650000	# lw          $a1, 0x0($t3)
	.word	0x8FA40030	# lw          $a0, 0x30($sp)
	jal	SpuWrite
	.word	0x00000000	# nop
	.word	0x8FAC001C	# lw          $t4, 0x1C($sp)
	.word	0x87A30034	# lh          $v1, 0x34($sp)
	.word	0x8D8D0000	# lw          $t5, 0x0($t4)
	.word	0x00000000	# nop
	.word	0x104D0004	# beq         $v0, $t5, . + 4 + (0x4 << 2)
	.word	0x8FAF0024	# lw          $t7, 0x24($sp)
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x8FAF0024	# lw          $t7, 0x24($sp)
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0xA1EE0000	# sb          $t6, 0x0($t7)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0030	# addiu       $sp, $sp, 0x30
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	SsVabTransBody
	.set	reorder
