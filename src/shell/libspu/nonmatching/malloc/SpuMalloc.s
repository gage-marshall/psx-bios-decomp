/*
 * SpuMalloc: NON_MATCHING in src/shell/libspu/malloc.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SpuMalloc 2
SpuMalloc:
	.frame	$sp, 0, $31
	.word	0x3C07800E	# lui         $a3, 0x800E
	.word	0x8CE7EE80	# lw          $a3, -0x1180($a3)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF9F6C	# lw          $t7, -0x6094($t7)
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x27BDFFD0	# addiu       $sp, $sp, -0x30
	.word	0x00EE1804	# sllv        $v1, $t6, $a3
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x00804021	# addu        $t0, $a0, $zero
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x240BFFFF	# addiu       $t3, $zero, -0x1
	.word	0x15E00003	# bnez        $t7, . + 4 + (0x3 << 2)
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0x00006021	# addu        $t4, $zero, $zero
	.word	0x3C188014	# lui         $t8, 0x8014
	.word	0x8F18E44C	# lw          $t8, -0x1BB4($t8)
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x0018C880	# sll         $t9, $t8, 2
	.word	0x01D97021	# addu        $t6, $t6, $t9
	.word	0x8DCE9950	# lw          $t6, -0x66B0($t6)
	.word	0x3C0F0001	# lui         $t7, 0x1
	.word	0x01EEC023	# subu        $t8, $t7, $t6
	.word	0x00F86004	# sllv        $t4, $t8, $a3
	.word	0x2462FFFF	# addiu       $v0, $v1, -0x1
	.word	0x0040C827	# not         $t9, $v0
	.word	0x01197824	# and         $t7, $t0, $t9
	.word	0x11E00004	# beqz        $t7, . + 4 + (0x4 << 2)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C0D800E	# lui         $t5, 0x800E
	.word	0x8DADEE84	# lw          $t5, -0x117C($t5)
	.word	0x3C064000	# lui         $a2, 0x4000
	.word	0x8DAE0000	# lw          $t6, 0x0($t5)
	.word	0x01034021	# addu        $t0, $t0, $v1
	.word	0x00E84007	# srav        $t0, $t0, $a3
	.word	0x01C6C024	# and         $t8, $t6, $a2
	.word	0x13000005	# beqz        $t8, . + 4 + (0x5 << 2)
	.word	0x00E84004	# sllv        $t0, $t0, $a3
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4A9C34	# lw          $t2, -0x63CC($t2)
	.word	0x1000002C	# b           . + 4 + (0x2C << 2)
	.word	0x00005821	# addu        $t3, $zero, $zero
	.word	0xAFA5002C	# sw          $a1, 0x2C($sp)
	.word	0xAFA80030	# sw          $t0, 0x30($sp)
	.word	0xAFAB0028	# sw          $t3, 0x28($sp)
	jal	spu_mem_compact
	.word	0xAFAC0018	# sw          $t4, 0x18($sp)
	.word	0x3C0A8008	# lui         $t2, 0x8008
	.word	0x8D4A9C34	# lw          $t2, -0x63CC($t2)
	.word	0x8FA5002C	# lw          $a1, 0x2C($sp)
	.word	0x8FA80030	# lw          $t0, 0x30($sp)
	.word	0x8FAB0028	# lw          $t3, 0x28($sp)
	.word	0x8FAC0018	# lw          $t4, 0x18($sp)
	.word	0x1D400005	# bgtz        $t2, . + 4 + (0x5 << 2)
	.word	0x3C064000	# lui         $a2, 0x4000
	.word	0x3C0D800E	# lui         $t5, 0x800E
	.word	0x8DADEE84	# lw          $t5, -0x117C($t5)
	.word	0x1000001C	# b           . + 4 + (0x1C << 2)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x3C0D800E	# lui         $t5, 0x800E
	.word	0x8DADEE84	# lw          $t5, -0x117C($t5)
	.word	0x0005C8C0	# sll         $t9, $a1, 3
	.word	0x3C048000	# lui         $a0, 0x8000
	.word	0x01B91821	# addu        $v1, $t5, $t9
	.word	0x8C620000	# lw          $v0, 0x0($v1)
	.word	0x00000000	# nop
	.word	0x00467824	# and         $t7, $v0, $a2
	.word	0x15E0000B	# bnez        $t7, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x00447024	# and         $t6, $v0, $a0
	.word	0x11C0000A	# beqz        $t6, . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x8C780004	# lw          $t8, 0x4($v1)
	.word	0x00000000	# nop
	.word	0x0308082B	# sltu        $at, $t8, $t0
	.word	0x14200005	# bnez        $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x00A05821	# addu        $t3, $a1, $zero
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0x00A05821	# addu        $t3, $a1, $zero
	.word	0x24A50001	# addiu       $a1, $a1, 0x1
	.word	0x00AA082A	# slt         $at, $a1, $t2
	.word	0x1420FFEC	# bnez        $at, . + 4 + (-0x14 << 2)
	.word	0x24630008	# addiu       $v1, $v1, 0x8
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x15610004	# bne         $t3, $at, . + 4 + (0x4 << 2)
	.word	0x000BC8C0	# sll         $t9, $t3, 3
	.word	0x10000049	# b           . + 4 + (0x49 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x000BC8C0	# sll         $t9, $t3, 3
	.word	0x01B92821	# addu        $a1, $t5, $t9
	.word	0x8CA90000	# lw          $t1, 0x0($a1)
	.word	0x00000000	# nop
	.word	0x01267824	# and         $t7, $t1, $a2
	.word	0x11E00021	# beqz        $t7, . + 4 + (0x21 << 2)
	.word	0x016A082A	# slt         $at, $t3, $t2
	.word	0x1020001D	# beqz        $at, . + 4 + (0x1D << 2)
	.word	0x00000000	# nop
	.word	0x8CAE0004	# lw          $t6, 0x4($a1)
	.word	0x00000000	# nop
	.word	0x01CCC023	# subu        $t8, $t6, $t4
	.word	0x0308082B	# sltu        $at, $t8, $t0
	.word	0x14200015	# bnez        $at, . + 4 + (0x15 << 2)
	.word	0x00000000	# nop
	.word	0x3C040FFF	# lui         $a0, 0xFFF
	.word	0x3484FFFF	# ori         $a0, $a0, 0xFFFF
	.word	0x25670001	# addiu       $a3, $t3, 0x1
	.word	0x01247824	# and         $t7, $t1, $a0
	.word	0x01E87021	# addu        $t6, $t7, $t0
	.word	0x0007C8C0	# sll         $t9, $a3, 3
	.word	0x01B91821	# addu        $v1, $t5, $t9
	.word	0x01C6C025	# or          $t8, $t6, $a2
	.word	0xAC780000	# sw          $t8, 0x0($v1)
	.word	0x8CB90004	# lw          $t9, 0x4($a1)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x03287823	# subu        $t7, $t9, $t0
	.word	0xAC6F0004	# sw          $t7, 0x4($v1)
	.word	0x8CAE0000	# lw          $t6, 0x0($a1)
	.word	0xACA80004	# sw          $t0, 0x4($a1)
	.word	0x01C4C024	# and         $t8, $t6, $a0
	.word	0xACB80000	# sw          $t8, 0x0($a1)
	.word	0x8CA20000	# lw          $v0, 0x0($a1)
	.word	0x10000026	# b           . + 4 + (0x26 << 2)
	.word	0xAC279C38	# sw          $a3, -0x63C8($at)
	.word	0x10000024	# b           . + 4 + (0x24 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x10000022	# b           . + 4 + (0x22 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x8CA60004	# lw          $a2, 0x4($a1)
	.word	0x00000000	# nop
	.word	0x0106082B	# sltu        $at, $t0, $a2
	.word	0x10200018	# beqz        $at, . + 4 + (0x18 << 2)
	.word	0x3C040FFF	# lui         $a0, 0xFFF
	.word	0x3C078008	# lui         $a3, 0x8008
	.word	0x8CE79C38	# lw          $a3, -0x63C8($a3)
	.word	0x00000000	# nop
	.word	0x00EA082A	# slt         $at, $a3, $t2
	.word	0x10200012	# beqz        $at, . + 4 + (0x12 << 2)
	.word	0x3C040FFF	# lui         $a0, 0xFFF
	.word	0x0007C8C0	# sll         $t9, $a3, 3
	.word	0x01B91821	# addu        $v1, $t5, $t9
	.word	0x8C6F0000	# lw          $t7, 0x0($v1)
	.word	0x8C6E0004	# lw          $t6, 0x4($v1)
	.word	0x01282021	# addu        $a0, $t1, $t0
	.word	0x3C018000	# lui         $at, 0x8000
	.word	0xAC6F0008	# sw          $t7, 0x8($v1)
	.word	0x00C81023	# subu        $v0, $a2, $t0
	.word	0x0081C025	# or          $t8, $a0, $at
	.word	0xAC780000	# sw          $t8, 0x0($v1)
	.word	0xAC620004	# sw          $v0, 0x4($v1)
	.word	0xAC6E000C	# sw          $t6, 0xC($v1)
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0x8CA90000	# lw          $t1, 0x0($a1)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC279C38	# sw          $a3, -0x63C8($at)
	.word	0x3C040FFF	# lui         $a0, 0xFFF
	.word	0x3484FFFF	# ori         $a0, $a0, 0xFFFF
	.word	0x0124C824	# and         $t9, $t1, $a0
	.word	0xACB90000	# sw          $t9, 0x0($a1)
	.word	0x8CA20000	# lw          $v0, 0x0($a1)
	.word	0xACA80004	# sw          $t0, 0x4($a1)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0030	# addiu       $sp, $sp, 0x30
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	SpuMalloc
	.set	reorder
