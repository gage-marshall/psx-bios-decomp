/*
 * spu_mem_compact: NON_MATCHING in src/shell/libspu/malloc.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	spu_mem_compact 2
spu_mem_compact:
	.frame	$sp, 0, $31
	.word	0x3C038008	# lui         $v1, 0x8008
	.word	0x8C639C34	# lw          $v1, -0x63CC($v1)
	.word	0x27BDFFF8	# addiu       $sp, $sp, -0x8
	.word	0xAFB00004	# sw          $s0, 0x4($sp)
	.word	0x1C600008	# bgtz        $v1, . + 4 + (0x8 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C04800E	# lui         $a0, 0x800E
	.word	0x8C84EE84	# lw          $a0, -0x117C($a0)
	.word	0x3C0D0FFF	# lui         $t5, 0xFFF
	.word	0x3C0C2FFF	# lui         $t4, 0x2FFF
	.word	0x358CFFFF	# ori         $t4, $t4, 0xFFFF
	.word	0x1000002D	# b           . + 4 + (0x2D << 2)
	.word	0x35ADFFFF	# ori         $t5, $t5, 0xFFFF
	.word	0x3C04800E	# lui         $a0, 0x800E
	.word	0x8C84EE84	# lw          $a0, -0x117C($a0)
	.word	0x3C0C2FFF	# lui         $t4, 0x2FFF
	.word	0x3C0D0FFF	# lui         $t5, 0xFFF
	.word	0x35ADFFFF	# ori         $t5, $t5, 0xFFFF
	.word	0x358CFFFF	# ori         $t4, $t4, 0xFFFF
	.word	0x3C0B8000	# lui         $t3, 0x8000
	.word	0x00802821	# addu        $a1, $a0, $zero
	.word	0x8CA60000	# lw          $a2, 0x0($a1)
	.word	0x24480001	# addiu       $t0, $v0, 0x1
	.word	0x00CB7024	# and         $t6, $a2, $t3
	.word	0x11C0001A	# beqz        $t6, . + 4 + (0x1A << 2)
	.word	0x00000000	# nop
	.word	0x01003821	# addu        $a3, $t0, $zero
	.word	0x000778C0	# sll         $t7, $a3, 3
	.word	0x008F4821	# addu        $t1, $a0, $t7
	.word	0x8D2A0000	# lw          $t2, 0x0($t1)
	.word	0x00000000	# nop
	.word	0x158A0004	# bne         $t4, $t2, . + 4 + (0x4 << 2)
	.word	0x014BC024	# and         $t8, $t2, $t3
	.word	0x1000FFFB	# b           . + 4 + (-0x5 << 2)
	.word	0x25290008	# addiu       $t1, $t1, 0x8
	.word	0x014BC024	# and         $t8, $t2, $t3
	.word	0x1300000E	# beqz        $t8, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x8CAE0004	# lw          $t6, 0x4($a1)
	.word	0x00CDC824	# and         $t9, $a2, $t5
	.word	0x014DC024	# and         $t8, $t2, $t5
	.word	0x032E7821	# addu        $t7, $t9, $t6
	.word	0x15F80008	# bne         $t7, $t8, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0xAD2C0000	# sw          $t4, 0x0($t1)
	.word	0x8CB90004	# lw          $t9, 0x4($a1)
	.word	0x8D2E0004	# lw          $t6, 0x4($t1)
	.word	0x00000000	# nop
	.word	0x032E7821	# addu        $t7, $t9, $t6
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0xACAF0004	# sw          $t7, 0x4($a1)
	.word	0x01001021	# addu        $v0, $t0, $zero
	.word	0x24A50008	# addiu       $a1, $a1, 0x8
	.word	0x0043082A	# slt         $at, $v0, $v1
	.word	0x1420FFDE	# bnez        $at, . + 4 + (-0x22 << 2)
	.word	0x00000000	# nop
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x1C600004	# bgtz        $v1, . + 4 + (0x4 << 2)
	.word	0x00802821	# addu        $a1, $a0, $zero
	.word	0x1000002C	# b           . + 4 + (0x2C << 2)
	.word	0x3C104000	# lui         $s0, 0x4000
	.word	0x00802821	# addu        $a1, $a0, $zero
	.word	0x3C104000	# lui         $s0, 0x4000
	.word	0x8CB80000	# lw          $t8, 0x0($a1)
	.word	0x00000000	# nop
	.word	0x0310C824	# and         $t9, $t8, $s0
	.word	0x13200004	# beqz        $t9, . + 4 + (0x4 << 2)
	.word	0x246EFFFF	# addiu       $t6, $v1, -0x1
	.word	0x10000023	# b           . + 4 + (0x23 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x246EFFFF	# addiu       $t6, $v1, -0x1
	.word	0x004E082A	# slt         $at, $v0, $t6
	.word	0x24480001	# addiu       $t0, $v0, 0x1
	.word	0x10200019	# beqz        $at, . + 4 + (0x19 << 2)
	.word	0x01003821	# addu        $a3, $t0, $zero
	.word	0x000778C0	# sll         $t7, $a3, 3
	.word	0x008F4821	# addu        $t1, $a0, $t7
	.word	0x8D2A0000	# lw          $t2, 0x0($t1)
	.word	0x00000000	# nop
	.word	0x0150C024	# and         $t8, $t2, $s0
	.word	0x17000013	# bnez        $t8, . + 4 + (0x13 << 2)
	.word	0x01001021	# addu        $v0, $t0, $zero
	.word	0x8CA60000	# lw          $a2, 0x0($a1)
	.word	0x014DC824	# and         $t9, $t2, $t5
	.word	0x00CD7024	# and         $t6, $a2, $t5
	.word	0x032E082B	# sltu        $at, $t9, $t6
	.word	0x10200008	# beqz        $at, . + 4 + (0x8 << 2)
	.word	0x00000000	# nop
	.word	0xACAA0000	# sw          $t2, 0x0($a1)
	.word	0x8D2F0004	# lw          $t7, 0x4($t1)
	.word	0x8CAB0004	# lw          $t3, 0x4($a1)
	.word	0xACAF0004	# sw          $t7, 0x4($a1)
	.word	0x00C01021	# addu        $v0, $a2, $zero
	.word	0xAD220000	# sw          $v0, 0x0($t1)
	.word	0xAD2B0004	# sw          $t3, 0x4($t1)
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0x00E3082A	# slt         $at, $a3, $v1
	.word	0x1420FFEB	# bnez        $at, . + 4 + (-0x15 << 2)
	.word	0x25290008	# addiu       $t1, $t1, 0x8
	.word	0x01001021	# addu        $v0, $t0, $zero
	.word	0x0043082A	# slt         $at, $v0, $v1
	.word	0x1420FFD9	# bnez        $at, . + 4 + (-0x27 << 2)
	.word	0x24A50008	# addiu       $a1, $a1, 0x8
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x18600019	# blez        $v1, . + 4 + (0x19 << 2)
	.word	0x00000000	# nop
	.word	0x00802821	# addu        $a1, $a0, $zero
	.word	0x8CA60000	# lw          $a2, 0x0($a1)
	.word	0x00000000	# nop
	.word	0x00D0C024	# and         $t8, $a2, $s0
	.word	0x17000013	# bnez        $t8, . + 4 + (0x13 << 2)
	.word	0x00000000	# nop
	.word	0x1586000E	# bne         $t4, $a2, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F399C38	# lw          $t9, -0x63C8($t9)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x001970C0	# sll         $t6, $t9, 3
	.word	0x008E1821	# addu        $v1, $a0, $t6
	.word	0x8C6F0000	# lw          $t7, 0x0($v1)
	.word	0x00000000	# nop
	.word	0xACAF0000	# sw          $t7, 0x0($a1)
	.word	0x8C780004	# lw          $t8, 0x4($v1)
	.word	0x00000000	# nop
	.word	0xACB80004	# sw          $t8, 0x4($a1)
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0xAC229C38	# sw          $v0, -0x63C8($at)
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x1443FFEA	# bne         $v0, $v1, . + 4 + (-0x16 << 2)
	.word	0x24A50008	# addiu       $a1, $a1, 0x8
	.word	0x8FB00004	# lw          $s0, 0x4($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0008	# addiu       $sp, $sp, 0x8
	.end	spu_mem_compact
	.set	reorder
