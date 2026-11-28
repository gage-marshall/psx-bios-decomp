/*
 * sio_init_port: NON_MATCHING in src/shell/libetc/sio.c; its words as the ROM has them (jp11).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	sio_init_port 2
sio_init_port:
	.frame	$sp, 0, $31
	.word	0x3084FFFF	# andi        $a0, $a0, 0xFFFF
	.word	0x28810003	# slti        $at, $a0, 0x3
	.word	0x30A5FFFF	# andi        $a1, $a1, 0xFFFF
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x00C03821	# addu        $a3, $a2, $zero
	.word	0x03E00008	# jr          $ra
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCEC344	# lw          $t6, -0x3CBC($t6)
	.word	0x00047900	# sll         $t7, $a0, 4
	.word	0x3C01F200	# lui         $at, 0xF200
	.word	0x00811026	# xor         $v0, $a0, $at
	.word	0x01CF1821	# addu        $v1, $t6, $t7
	.word	0xA4600004	# sh          $zero, 0x4($v1)
	.word	0x2C420001	# sltiu       $v0, $v0, 0x1
	.word	0xA4650008	# sh          $a1, 0x8($v1)
	.word	0x14400004	# bnez        $v0, . + 4 + (0x4 << 2)
	.word	0x24060048	# addiu       $a2, $zero, 0x48
	.word	0x34580001	# ori         $t8, $v0, 0x1
	.word	0x1300000B	# beqz        $t8, . + 4 + (0xB << 2)
	.word	0x34490002	# ori         $t1, $v0, 0x2
	.word	0x30F90010	# andi        $t9, $a3, 0x10
	.word	0x13200003	# beqz        $t9, . + 4 + (0x3 << 2)
	.word	0x30E80001	# andi        $t0, $a3, 0x1
	.word	0x24060049	# addiu       $a2, $zero, 0x49
	.word	0x30E80001	# andi        $t0, $a3, 0x1
	.word	0x1500000B	# bnez        $t0, . + 4 + (0xB << 2)
	.word	0x30EB1000	# andi        $t3, $a3, 0x1000
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x34C60100	# ori         $a2, $a2, 0x100
	.word	0x34490002	# ori         $t1, $v0, 0x2
	.word	0x11200006	# beqz        $t1, . + 4 + (0x6 << 2)
	.word	0x30EB1000	# andi        $t3, $a3, 0x1000
	.word	0x30EA0001	# andi        $t2, $a3, 0x1
	.word	0x15400003	# bnez        $t2, . + 4 + (0x3 << 2)
	.word	0x30EB1000	# andi        $t3, $a3, 0x1000
	.word	0x24060248	# addiu       $a2, $zero, 0x248
	.word	0x30EB1000	# andi        $t3, $a3, 0x1000
	.word	0x11600002	# beqz        $t3, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x34C60010	# ori         $a2, $a2, 0x10
	.word	0xA4660004	# sh          $a2, 0x4($v1)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	sio_init_port
	.set	reorder
