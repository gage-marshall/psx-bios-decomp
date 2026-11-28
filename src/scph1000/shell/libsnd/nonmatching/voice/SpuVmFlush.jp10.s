/*
 * SpuVmFlush: NON_MATCHING in src/scph1000/shell/libsnd/voice.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SpuVmFlush 2
SpuVmFlush:
	.frame	$sp, 0, $31
	.word	0x3C038010	# lui         $v1, 0x8010
	.word	0x8063B750	# lb          $v1, -0x48B0($v1)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x10600011	# beqz        $v1, . + 4 + (0x11 << 2)
	.word	0x00000000	# nop
	.word	0x3C048010	# lui         $a0, 0x8010
	.word	0x2484B758	# addiu       $a0, $a0, -0x48A8
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCEC4A4	# lw          $t6, -0x3B5C($t6)
	.word	0x00027900	# sll         $t7, $v0, 4
	.word	0x00024080	# sll         $t0, $v0, 2
	.word	0x01024023	# subu        $t0, $t0, $v0
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x01CFC021	# addu        $t8, $t6, $t7
	.word	0x9719000C	# lhu         $t9, 0xC($t8)
	.word	0x000840C0	# sll         $t0, $t0, 3
	.word	0x304200FF	# andi        $v0, $v0, 0xFF
	.word	0x00884821	# addu        $t1, $a0, $t0
	.word	0x0043082B	# sltu        $at, $v0, $v1
	.word	0x1420FFF3	# bnez        $at, . + 4 + (-0xD << 2)
	.word	0xA5390006	# sh          $t9, 0x6($t1)
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x956BCD1C	# lhu         $t3, -0x32E4($t3)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x954ACD20	# lhu         $t2, -0x32E0($t2)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x95EFCD1E	# lhu         $t7, -0x32E2($t7)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x01606027	# not         $t4, $t3
	.word	0x95CECD22	# lhu         $t6, -0x32DE($t6)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x014C6824	# and         $t5, $t2, $t4
	.word	0xA42DCD20	# sh          $t5, -0x32E0($at)
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x01E0C027	# not         $t8, $t7
	.word	0x8D29C4A4	# lw          $t1, -0x3B5C($t1)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x01D84024	# and         $t0, $t6, $t8
	.word	0xA428CD22	# sh          $t0, -0x32DE($at)
	.word	0x31B9FFFF	# andi        $t9, $t5, 0xFFFF
	.word	0xA539018C	# sh          $t9, 0x18C($t1)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x956BCD22	# lhu         $t3, -0x32DE($t3)
	.word	0x8D4AC4A4	# lw          $t2, -0x3B5C($t2)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0xA54B018E	# sh          $t3, 0x18E($t2)
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x958CCD1C	# lhu         $t4, -0x32E4($t4)
	.word	0x8DEFC4A4	# lw          $t7, -0x3B5C($t7)
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0xA5EC0188	# sh          $t4, 0x188($t7)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x95CECD1E	# lhu         $t6, -0x32E2($t6)
	.word	0x8F18C4A4	# lw          $t8, -0x3B5C($t8)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0xA70E018A	# sh          $t6, 0x18A($t8)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x9508CD24	# lhu         $t0, -0x32DC($t0)
	.word	0x8DADC4A4	# lw          $t5, -0x3B5C($t5)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0xA5A80198	# sh          $t0, 0x198($t5)
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29C4A4	# lw          $t1, -0x3B5C($t1)
	.word	0x9739CD26	# lhu         $t9, -0x32DA($t9)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xA539019A	# sh          $t9, 0x19A($t1)
	.word	0xA420CD20	# sh          $zero, -0x32E0($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xA420CD22	# sh          $zero, -0x32DE($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xA420CD1C	# sh          $zero, -0x32E4($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x03E00008	# jr          $ra
	.word	0xA420CD1E	# sh          $zero, -0x32E2($at)
	.end	SpuVmFlush
	.set	reorder
