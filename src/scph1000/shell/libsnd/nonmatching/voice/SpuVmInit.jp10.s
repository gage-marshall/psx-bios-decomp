/*
 * SpuVmInit: NON_MATCHING in src/scph1000/shell/libsnd/voice.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SpuVmInit 2
SpuVmInit:
	.frame	$sp, 0, $31
	.word	0x27BDFFE8	# addiu       $sp, $sp, -0x18
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0xAFA40018	# sw          $a0, 0x18($sp)
	jal	spu_set_transfer_pending
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xA420C630	# sh          $zero, -0x39D0($at)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x3C058010	# lui         $a1, 0x8010
	.word	0xA420BAA8	# sh          $zero, -0x4558($at)
	.word	0x24A5BB00	# addiu       $a1, $a1, -0x4500
	jal	SpuInitMalloc
	.word	0x24040020	# addiu       $a0, $zero, 0x20
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x3C028010	# lui         $v0, 0x8010
	.word	0xA420BAA0	# sh          $zero, -0x4560($at)
	.word	0x2442BAA2	# addiu       $v0, $v0, -0x455E
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x00447021	# addu        $t6, $v0, $a0
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x3084FFFF	# andi        $a0, $a0, 0xFFFF
	.word	0x1080FFFC	# beqz        $a0, . + 4 + (-0x4 << 2)
	.word	0xA1C00000	# sb          $zero, 0x0($t6)
	.word	0x83A20018	# lb          $v0, 0x18($sp)
	.word	0x00000000	# nop
	.word	0x3042FFFF	# andi        $v0, $v0, 0xFFFF
	.word	0x2C410018	# sltiu       $at, $v0, 0x18
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x00021E00	# sll         $v1, $v0, 24
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x24030018	# addiu       $v1, $zero, 0x18
	.word	0x00021E00	# sll         $v1, $v0, 24
	.word	0x00031E03	# sra         $v1, $v1, 24
	.word	0x00603821	# addu        $a3, $v1, $zero
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA023B750	# sb          $v1, -0x48B0($at)
	.word	0x10E0001A	# beqz        $a3, . + 4 + (0x1A << 2)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C058010	# lui         $a1, 0x8010
	.word	0x24A5B758	# addiu       $a1, $a1, -0x48A8
	.word	0x240300FF	# addiu       $v1, $zero, 0xFF
	.word	0x24060018	# addiu       $a2, $zero, 0x18
	.word	0x00047880	# sll         $t7, $a0, 2
	.word	0x01E47823	# subu        $t7, $t7, $a0
	.word	0x000F78C0	# sll         $t7, $t7, 3
	.word	0x00AF1021	# addu        $v0, $a1, $t7
	.word	0xA4460002	# sh          $a2, 0x2($v0)
	.word	0xA4430000	# sh          $v1, 0x0($v0)
	.word	0xA0400017	# sb          $zero, 0x17($v0)
	.word	0xA4400004	# sh          $zero, 0x4($v0)
	.word	0xA4400006	# sh          $zero, 0x6($v0)
	.word	0xA443000A	# sh          $v1, 0xA($v0)
	.word	0xA440000C	# sh          $zero, 0xC($v0)
	.word	0xA440000E	# sh          $zero, 0xE($v0)
	.word	0xA4430010	# sh          $v1, 0x10($v0)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xA424BAE0	# sh          $a0, -0x4520($at)
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x3084FFFF	# andi        $a0, $a0, 0xFFFF
	.word	0x0087082B	# sltu        $at, $a0, $a3
	.word	0x1420FFEE	# bnez        $at, . + 4 + (-0x12 << 2)
	.word	0x00047880	# sll         $t7, $a0, 2
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C058010	# lui         $a1, 0x8010
	.word	0x24A5B998	# addiu       $a1, $a1, -0x4668
	.word	0x2403007F	# addiu       $v1, $zero, 0x7F
	.word	0x24060040	# addiu       $a2, $zero, 0x40
	.word	0x0004C0C0	# sll         $t8, $a0, 3
	.word	0x00B81021	# addu        $v0, $a1, $t8
	.word	0x24840001	# addiu       $a0, $a0, 0x1
	.word	0x3084FFFF	# andi        $a0, $a0, 0xFFFF
	.word	0xA4430000	# sh          $v1, 0x0($v0)
	.word	0x2C810021	# sltiu       $at, $a0, 0x21
	.word	0xA4430002	# sh          $v1, 0x2($v0)
	.word	0xA4430004	# sh          $v1, 0x4($v0)
	.word	0x1420FFF7	# bnez        $at, . + 4 + (-0x9 << 2)
	.word	0xA4460006	# sh          $a2, 0x6($v0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xA420CD1C	# sh          $zero, -0x32E4($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xA420CD1E	# sh          $zero, -0x32E2($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xA420CD20	# sh          $zero, -0x32E0($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xA420CD24	# sh          $zero, -0x32DC($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xA420CD26	# sh          $zero, -0x32DA($at)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xAC20BAB0	# sw          $zero, -0x4550($at)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0x24193FFF	# addiu       $t9, $zero, 0x3FFF
	.word	0x24083FFF	# addiu       $t0, $zero, 0x3FFF
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0xA439BAB8	# sh          $t9, -0x4548($at)
	.word	0xA428BABA	# sh          $t0, -0x4546($at)
	.word	0x3C018010	# lui         $at, 0x8010
	.word	0xAC20BAB4	# sw          $zero, -0x454C($at)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0018	# addiu       $sp, $sp, 0x18
	.end	SpuVmInit
	.set	reorder
