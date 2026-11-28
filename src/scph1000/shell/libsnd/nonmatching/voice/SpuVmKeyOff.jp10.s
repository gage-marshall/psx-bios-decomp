/*
 * SpuVmKeyOff: NON_MATCHING in src/scph1000/shell/libsnd/voice.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SpuVmKeyOff 2
SpuVmKeyOff:
	.frame	$sp, 0, $31
	.word	0x00041C00	# sll         $v1, $a0, 16
	.word	0x00031C03	# sra         $v1, $v1, 16
	.word	0x00037080	# sll         $t6, $v1, 2
	.word	0x01C37023	# subu        $t6, $t6, $v1
	.word	0x3C0F8010	# lui         $t7, 0x8010
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0x25EFB758	# addiu       $t7, $t7, -0x48A8
	.word	0x000E70C0	# sll         $t6, $t6, 3
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x01CF1021	# addu        $v0, $t6, $t7
	.word	0x80580017	# lb          $t8, 0x17($v0)
	.word	0x00052C00	# sll         $a1, $a1, 16
	.word	0x00063400	# sll         $a2, $a2, 16
	.word	0x00073C00	# sll         $a3, $a3, 16
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x00073C03	# sra         $a3, $a3, 16
	.word	0x00063403	# sra         $a2, $a2, 16
	.word	0x17010017	# bne         $t8, $at, . + 4 + (0x17 << 2)
	.word	0x00052C03	# sra         $a1, $a1, 16
	.word	0x84590012	# lh          $t9, 0x12($v0)
	.word	0x00000000	# nop
	.word	0x14B90013	# bne         $a1, $t9, . + 4 + (0x13 << 2)
	.word	0x00000000	# nop
	.word	0x8448000E	# lh          $t0, 0xE($v0)
	.word	0x00000000	# nop
	.word	0x14C8000F	# bne         $a2, $t0, . + 4 + (0xF << 2)
	.word	0x00000000	# nop
	.word	0x84490010	# lh          $t1, 0x10($v0)
	.word	0x00000000	# nop
	.word	0x14E9000B	# bne         $a3, $t1, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x87AA0028	# lh          $t2, 0x28($sp)
	.word	0x844B0008	# lh          $t3, 0x8($v0)
	.word	0x00000000	# nop
	.word	0x154B0006	# bne         $t2, $t3, . + 4 + (0x6 << 2)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA423BAE0	# sh          $v1, -0x4520($at)
	jal	SpuVmKeyOffNow
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	SpuVmKeyOff
	.set	reorder
