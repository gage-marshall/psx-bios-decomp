/*
 * SpuMallocWithStartAddr: NON_MATCHING in src/shell/libspu/malloc.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	SpuMallocWithStartAddr 2
SpuMallocWithStartAddr:
	.frame	$sp, 0, $31
	.word	0x3C06800E	# lui         $a2, 0x800E
	.word	0x8CC6EE80	# lw          $a2, -0x1180($a2)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF9F6C	# lw          $t7, -0x6094($t7)
	.word	0x240E0001	# addiu       $t6, $zero, 0x1
	.word	0x27BDFFC8	# addiu       $sp, $sp, -0x38
	.word	0x00CE1004	# sllv        $v0, $t6, $a2
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x00803821	# addu        $a3, $a0, $zero
	.word	0x00A04821	# addu        $t1, $a1, $zero
	.word	0x15E00003	# bnez        $t7, . + 4 + (0x3 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0x00006021	# addu        $t4, $zero, $zero
	.word	0x3C188014	# lui         $t8, 0x8014
	.word	0x8F18E44C	# lw          $t8, -0x1BB4($t8)
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x0018C880	# sll         $t9, $t8, 2
	.word	0x01B96821	# addu        $t5, $t5, $t9
	.word	0x8DAD9950	# lw          $t5, -0x66B0($t5)
	.word	0x3C0E0001	# lui         $t6, 0x1
	.word	0x01CD7823	# subu        $t7, $t6, $t5
	.word	0x00CF6004	# sllv        $t4, $t7, $a2
	.word	0x2443FFFF	# addiu       $v1, $v0, -0x1
	.word	0x00602027	# not         $a0, $v1
	.word	0x0124C024	# and         $t8, $t1, $a0
	.word	0x13000004	# beqz        $t8, . + 4 + (0x4 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x01224821	# addu        $t1, $t1, $v0
	.word	0x00C94807	# srav        $t1, $t1, $a2
	.word	0x00E4C824	# and         $t9, $a3, $a0
	.word	0x00C94804	# sllv        $t1, $t1, $a2
	.word	0x13200003	# beqz        $t9, . + 4 + (0x3 << 2)
	.word	0x00E02821	# addu        $a1, $a3, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x00E22821	# addu        $a1, $a3, $v0
	.word	0x00C52807	# srav        $a1, $a1, $a2
	.word	0x00C52804	# sllv        $a1, $a1, $a2
	.word	0x28A11000	# slti        $at, $a1, 0x1000
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x3C0E0001	# lui         $t6, 0x1
	.word	0x1000009B	# b           . + 4 + (0x9B << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C0E0001	# lui         $t6, 0x1
	.word	0x00CE6804	# sllv        $t5, $t6, $a2
	.word	0x01AC7823	# subu        $t7, $t5, $t4
	.word	0x00A91021	# addu        $v0, $a1, $t1
	.word	0x01E2082A	# slt         $at, $t7, $v0
	.word	0x10200003	# beqz        $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000092	# b           . + 4 + (0x92 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C03800E	# lui         $v1, 0x800E
	.word	0x8C63EE84	# lw          $v1, -0x117C($v1)
	.word	0x3C064000	# lui         $a2, 0x4000
	.word	0x8C780000	# lw          $t8, 0x0($v1)
	.word	0x00000000	# nop
	.word	0x0306C824	# and         $t9, $t8, $a2
	.word	0x13200035	# beqz        $t9, . + 4 + (0x35 << 2)
	.word	0x00000000	# nop
	.word	0x8C6E0004	# lw          $t6, 0x4($v1)
	.word	0x28A11001	# slti        $at, $a1, 0x1001
	.word	0x01C56823	# subu        $t5, $t6, $a1
	.word	0x01A92023	# subu        $a0, $t5, $t1
	.word	0x1420001A	# bnez        $at, . + 4 + (0x1A << 2)
	.word	0x24841000	# addiu       $a0, $a0, 0x1000
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F189C34	# lw          $t8, -0x63CC($t8)
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF9C38	# lw          $t7, -0x63C8($t7)
	.word	0x2719FFFE	# addiu       $t9, $t8, -0x2
	.word	0x032F082A	# slt         $at, $t9, $t7
	.word	0x10200003	# beqz        $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x1000007A	# b           . + 4 + (0x7A << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0xAC650008	# sw          $a1, 0x8($v1)
	.word	0xAC69000C	# sw          $t1, 0xC($v1)
	.word	0x3C014000	# lui         $at, 0x4000
	.word	0x3C0E8000	# lui         $t6, 0x8000
	.word	0x0041C025	# or          $t8, $v0, $at
	.word	0xAC780010	# sw          $t8, 0x10($v1)
	.word	0x35CE1000	# ori         $t6, $t6, 0x1000
	.word	0x24ADF000	# addiu       $t5, $a1, -0x1000
	.word	0xAC6E0000	# sw          $t6, 0x0($v1)
	.word	0xAC6D0004	# sw          $t5, 0x4($v1)
	.word	0xAC640014	# sw          $a0, 0x14($v1)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x240F0002	# addiu       $t7, $zero, 0x2
	.word	0x10000014	# b           . + 4 + (0x14 << 2)
	.word	0xAC2F9C38	# sw          $t7, -0x63C8($at)
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE9C34	# lw          $t6, -0x63CC($t6)
	.word	0x8F399C38	# lw          $t9, -0x63C8($t9)
	.word	0x00000000	# nop
	.word	0x032E082A	# slt         $at, $t9, $t6
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x3C014000	# lui         $at, 0x4000
	.word	0x10000061	# b           . + 4 + (0x61 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C014000	# lui         $at, 0x4000
	.word	0xAC650000	# sw          $a1, 0x0($v1)
	.word	0x00416825	# or          $t5, $v0, $at
	.word	0xAC690004	# sw          $t1, 0x4($v1)
	.word	0xAC6D0008	# sw          $t5, 0x8($v1)
	.word	0xAC64000C	# sw          $a0, 0xC($v1)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x24180001	# addiu       $t8, $zero, 0x1
	.word	0xAC389C38	# sw          $t8, -0x63C8($at)
	.word	0x10000056	# b           . + 4 + (0x56 << 2)
	.word	0x00A01021	# addu        $v0, $a1, $zero
	.word	0xAFA50028	# sw          $a1, 0x28($sp)
	.word	0xAFA9003C	# sw          $t1, 0x3C($sp)
	jal	spu_mem_compact
	.word	0xAFAC0018	# sw          $t4, 0x18($sp)
	.word	0x3C03800E	# lui         $v1, 0x800E
	.word	0x8C63EE84	# lw          $v1, -0x117C($v1)
	.word	0x3C0B0FFF	# lui         $t3, 0xFFF
	.word	0x8FA50028	# lw          $a1, 0x28($sp)
	.word	0x8FA9003C	# lw          $t1, 0x3C($sp)
	.word	0x8FAC0018	# lw          $t4, 0x18($sp)
	.word	0x3C064000	# lui         $a2, 0x4000
	.word	0x356BFFFF	# ori         $t3, $t3, 0xFFFF
	.word	0x00004021	# addu        $t0, $zero, $zero
	.word	0x3C0A8000	# lui         $t2, 0x8000
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0x8C430000	# lw          $v1, 0x0($v0)
	.word	0x00000000	# nop
	.word	0x006A7824	# and         $t7, $v1, $t2
	.word	0x11E0002F	# beqz        $t7, . + 4 + (0x2F << 2)
	.word	0x00667824	# and         $t7, $v1, $a2
	.word	0x006B3824	# and         $a3, $v1, $t3
	.word	0x00A7082B	# sltu        $at, $a1, $a3
	.word	0x1420001C	# bnez        $at, . + 4 + (0x1C << 2)
	.word	0x00000000	# nop
	.word	0x8C430004	# lw          $v1, 0x4($v0)
	.word	0x00000000	# nop
	.word	0x00E3C821	# addu        $t9, $a3, $v1
	.word	0x00B9082B	# sltu        $at, $a1, $t9
	.word	0x1420000A	# bnez        $at, . + 4 + (0xA << 2)
	.word	0x0065C023	# subu        $t8, $v1, $a1
	.word	0x8C4E0008	# lw          $t6, 0x8($v0)
	.word	0x00000000	# nop
	.word	0x01C66824	# and         $t5, $t6, $a2
	.word	0x15A00005	# bnez        $t5, . + 4 + (0x5 << 2)
	.word	0x0065C023	# subu        $t8, $v1, $a1
	.word	0x25080001	# addiu       $t0, $t0, 0x1
	.word	0x1000FFEA	# b           . + 4 + (-0x16 << 2)
	.word	0x24420008	# addiu       $v0, $v0, 0x8
	.word	0x0065C023	# subu        $t8, $v1, $a1
	.word	0x03072021	# addu        $a0, $t8, $a3
	.word	0x0089082A	# slt         $at, $a0, $t1
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x01002021	# addu        $a0, $t0, $zero
	.word	0x25080001	# addiu       $t0, $t0, 0x1
	.word	0x1000FFE2	# b           . + 4 + (-0x1E << 2)
	.word	0x24420008	# addiu       $v0, $v0, 0x8
	.word	0x01002021	# addu        $a0, $t0, $zero
	jal	spu_mem_carve
	.word	0x01203021	# addu        $a2, $t1, $zero
	.word	0x10000022	# b           . + 4 + (0x22 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x8C440004	# lw          $a0, 0x4($v0)
	.word	0x00000000	# nop
	.word	0x0089082A	# slt         $at, $a0, $t1
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x01002021	# addu        $a0, $t0, $zero
	.word	0x25080001	# addiu       $t0, $t0, 0x1
	.word	0x1000FFD5	# b           . + 4 + (-0x2B << 2)
	.word	0x24420008	# addiu       $v0, $v0, 0x8
	.word	0x01002021	# addu        $a0, $t0, $zero
	.word	0x00E02821	# addu        $a1, $a3, $zero
	jal	spu_mem_carve
	.word	0x01203021	# addu        $a2, $t1, $zero
	.word	0x10000014	# b           . + 4 + (0x14 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x00667824	# and         $t7, $v1, $a2
	.word	0x15E00004	# bnez        $t7, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x25080001	# addiu       $t0, $t0, 0x1
	.word	0x1000FFC9	# b           . + 4 + (-0x37 << 2)
	.word	0x24420008	# addiu       $v0, $v0, 0x8
	.word	0x8C590004	# lw          $t9, 0x4($v0)
	.word	0x00000000	# nop
	.word	0x032C2023	# subu        $a0, $t9, $t4
	.word	0x0089082A	# slt         $at, $a0, $t1
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x01002021	# addu        $a0, $t0, $zero
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x01002021	# addu        $a0, $t0, $zero
	.word	0x006B2824	# and         $a1, $v1, $t3
	jal	spu_mem_carve
	.word	0x01203021	# addu        $a2, $t1, $zero
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x00601021	# addu        $v0, $v1, $zero
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0038	# addiu       $sp, $sp, 0x38
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	SpuMallocWithStartAddr
	.set	reorder
