/*
 * SpuVmFlush: NON_MATCHING in src/scph1000/shell/libsnd/voice.c; its words as the ROM has them (jp11).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SpuVmFlush 2
SpuVmFlush:
	.frame	$sp, 0, $31
	.word	0x3C038010	# lui         $v1, 0x8010
	.word	0x8063F460	# lb          $v1, -0xBA0($v1)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x10600011	# beqz        $v1, . + 4 + (0x11 << 2)
	.word	0x00000000	# nop
	.word	0x3C048010	# lui         $a0, 0x8010
	.word	0x2484F468	# addiu       $a0, $a0, -0xB98
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCEBCB4	# lw          $t6, -0x434C($t6)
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
	.word	0x956BC534	# lhu         $t3, -0x3ACC($t3)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x954AC538	# lhu         $t2, -0x3AC8($t2)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x95EFC536	# lhu         $t7, -0x3ACA($t7)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x01606027	# not         $t4, $t3
	.word	0x95CEC53A	# lhu         $t6, -0x3AC6($t6)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x014C6824	# and         $t5, $t2, $t4
	.word	0xA42DC538	# sh          $t5, -0x3AC8($at)
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x01E0C027	# not         $t8, $t7
	.word	0x8D29BCB4	# lw          $t1, -0x434C($t1)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x01D84024	# and         $t0, $t6, $t8
	.word	0xA428C53A	# sh          $t0, -0x3AC6($at)
	.word	0x31B9FFFF	# andi        $t9, $t5, 0xFFFF
	.word	0xA539018C	# sh          $t9, 0x18C($t1)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x3C0B8008	# lui         $t3, 0x8008
	.word	0x956BC53A	# lhu         $t3, -0x3AC6($t3)
	.word	0x8D4ABCB4	# lw          $t2, -0x434C($t2)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0xA54B018E	# sh          $t3, 0x18E($t2)
	.word	0x3C0C8008	# lui         $t4, 0x8008
	.word	0x958CC534	# lhu         $t4, -0x3ACC($t4)
	.word	0x8DEFBCB4	# lw          $t7, -0x434C($t7)
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0xA5EC0188	# sh          $t4, 0x188($t7)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x95CEC536	# lhu         $t6, -0x3ACA($t6)
	.word	0x8F18BCB4	# lw          $t8, -0x434C($t8)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0xA70E018A	# sh          $t6, 0x18A($t8)
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x9508C53C	# lhu         $t0, -0x3AC4($t0)
	.word	0x8DADBCB4	# lw          $t5, -0x434C($t5)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0xA5A80198	# sh          $t0, 0x198($t5)
	.word	0x3C098008	# lui         $t1, 0x8008
	.word	0x8D29BCB4	# lw          $t1, -0x434C($t1)
	.word	0x9739C53E	# lhu         $t9, -0x3AC2($t9)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xA539019A	# sh          $t9, 0x19A($t1)
	.word	0xA420C538	# sh          $zero, -0x3AC8($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xA420C53A	# sh          $zero, -0x3AC6($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xA420C534	# sh          $zero, -0x3ACC($at)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x03E00008	# jr          $ra
	.word	0xA420C536	# sh          $zero, -0x3ACA($at)
	.end	SpuVmFlush
	.set	reorder
