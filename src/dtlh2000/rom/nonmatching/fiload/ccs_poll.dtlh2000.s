/*
 * ccs_poll: NON_MATCHING in src/dtlh2000/rom/fiload.c; its words as the ROM has them (dtlh2000).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	ccs_poll 2
ccs_poll:
	.frame	$sp, 0, $31
	.word	0x3C03A001	# lui         $v1, 0xA001
	.word	0x8C63A26C	# lw          $v1, -0x5D94($v1)
	.word	0x27BDFFB0	# addiu       $sp, $sp, -0x50
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x90620000	# lbu         $v0, 0x0($v1)
	.word	0x00000000	# nop
	.word	0x304E0001	# andi        $t6, $v0, 0x1
	.word	0x15C0000D	# bnez        $t6, . + 4 + (0xD << 2)
	.word	0x00000000	# nop
	.word	0x304F0010	# andi        $t7, $v0, 0x10
	.word	0x11E00006	# beqz        $t7, . + 4 + (0x6 << 2)
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0xAC20A254	# sw          $zero, -0x5DAC($at)
	.word	0x3C18A001	# lui         $t8, 0xA001
	.word	0x8F18A254	# lw          $t8, -0x5DAC($t8)
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0xAC38A24C	# sw          $t8, -0x5DB4($at)
	jal	ccs_run_line
	.word	0x00000000	# nop
	.word	0x1000009B	# b           . + 4 + (0x9B << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x94790004	# lhu         $t9, 0x4($v1)
	.word	0x00000000	# nop
	.word	0xA7B90044	# sh          $t9, 0x44($sp)
	.word	0x93A20044	# lbu         $v0, 0x44($sp)
	.word	0x00000000	# nop
	.word	0x00021142	# srl         $v0, $v0, 5
	.word	0x10400007	# beqz        $v0, . + 4 + (0x7 << 2)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x10410007	# beq         $v0, $at, . + 4 + (0x7 << 2)
	.word	0x24010005	# addiu       $at, $zero, 0x5
	.word	0x10410007	# beq         $v0, $at, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x24060006	# addiu       $a2, $zero, 0x6
	.word	0x10000006	# b           . + 4 + (0x6 << 2)
	.word	0x2406000A	# addiu       $a2, $zero, 0xA
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0x2406000C	# addiu       $a2, $zero, 0xC
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0x10000083	# b           . + 4 + (0x83 << 2)
	.word	0xAC20A24C	# sw          $zero, -0x5DB4($at)
	.word	0x24C2FFFE	# addiu       $v0, $a2, -0x2
	.word	0x27A40046	# addiu       $a0, $sp, 0x46
	.word	0x04410002	# bgez        $v0, . + 4 + (0x2 << 2)
	.word	0x00400821	# addu        $at, $v0, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00011043	# sra         $v0, $at, 1
	.word	0x18400041	# blez        $v0, . + 4 + (0x41 << 2)
	.word	0x00402821	# addu        $a1, $v0, $zero
	.word	0x90620000	# lbu         $v0, 0x0($v1)
	.word	0x00000000	# nop
	.word	0x30480001	# andi        $t0, $v0, 0x1
	.word	0x15000011	# bnez        $t0, . + 4 + (0x11 << 2)
	.word	0x00000000	# nop
	.word	0x30490010	# andi        $t1, $v0, 0x10
	.word	0x11200009	# beqz        $t1, . + 4 + (0x9 << 2)
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0xAC20A254	# sw          $zero, -0x5DAC($at)
	.word	0x3C0AA001	# lui         $t2, 0xA001
	.word	0x8D4AA254	# lw          $t2, -0x5DAC($t2)
	.word	0x3C01A001	# lui         $at, 0xA001
	jal	ccs_run_line
	.word	0xAC2AA24C	# sw          $t2, -0x5DB4($at)
	.word	0x1000006C	# b           . + 4 + (0x6C << 2)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x90620000	# lbu         $v0, 0x0($v1)
	.word	0x00000000	# nop
	.word	0x304B0001	# andi        $t3, $v0, 0x1
	.word	0x1160FFF2	# beqz        $t3, . + 4 + (-0xE << 2)
	.word	0x30490010	# andi        $t1, $v0, 0x10
	.word	0x946C0004	# lhu         $t4, 0x4($v1)
	.word	0x24A5FFFF	# addiu       $a1, $a1, -0x1
	.word	0x24840002	# addiu       $a0, $a0, 0x2
	.word	0x1CA0FFE7	# bgtz        $a1, . + 4 + (-0x19 << 2)
	.word	0xA48CFFFE	# sh          $t4, -0x2($a0)
	.word	0x10000026	# b           . + 4 + (0x26 << 2)
	.word	0x93AD0044	# lbu         $t5, 0x44($sp)
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0x1000005A	# b           . + 4 + (0x5A << 2)
	.word	0xAC20A24C	# sw          $zero, -0x5DB4($at)
	jal	ccs_ident
	.word	0x27A40044	# addiu       $a0, $sp, 0x44
	.word	0x10000056	# b           . + 4 + (0x56 << 2)
	.word	0x00000000	# nop
	jal	ccs_status
	.word	0x27A40044	# addiu       $a0, $sp, 0x44
	.word	0x10000052	# b           . + 4 + (0x52 << 2)
	.word	0x00000000	# nop
	jal	ccs_srec_line
	.word	0x27A40044	# addiu       $a0, $sp, 0x44
	.word	0x1000004E	# b           . + 4 + (0x4E << 2)
	.word	0x00000000	# nop
	jal	ccs_srec_load
	.word	0x27A40044	# addiu       $a0, $sp, 0x44
	.word	0x1000004A	# b           . + 4 + (0x4A << 2)
	.word	0x00000000	# nop
	jal	ccs_peek
	.word	0x27A40044	# addiu       $a0, $sp, 0x44
	.word	0x10000046	# b           . + 4 + (0x46 << 2)
	.word	0x00000000	# nop
	jal	ccs_register
	.word	0x27A40044	# addiu       $a0, $sp, 0x44
	.word	0x10000042	# b           . + 4 + (0x42 << 2)
	.word	0x00000000	# nop
	jal	ccs_memory
	.word	0x27A40044	# addiu       $a0, $sp, 0x44
	.word	0x1000003E	# b           . + 4 + (0x3E << 2)
	.word	0x00000000	# nop
	.word	0x3C04BFC1	# lui         $a0, 0xBFC1
	jal	ccs_error
	.word	0x24845B70	# addiu       $a0, $a0, 0x5B70
	.word	0x10000039	# b           . + 4 + (0x39 << 2)
	.word	0x00000000	# nop
	.word	0x93AD0044	# lbu         $t5, 0x44($sp)
	.word	0x24010022	# addiu       $at, $zero, 0x22
	.word	0x11A1FFF4	# beq         $t5, $at, . + 4 + (-0xC << 2)
	.word	0x2DA10023	# sltiu       $at, $t5, 0x23
	.word	0x10200023	# beqz        $at, . + 4 + (0x23 << 2)
	.word	0x2401000A	# addiu       $at, $zero, 0xA
	.word	0x11A1FFE0	# beq         $t5, $at, . + 4 + (-0x20 << 2)
	.word	0x2DA1000B	# sltiu       $at, $t5, 0xB
	.word	0x1020000F	# beqz        $at, . + 4 + (0xF << 2)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x11A1FFD8	# beq         $t5, $at, . + 4 + (-0x28 << 2)
	.word	0x2DA10004	# sltiu       $at, $t5, 0x4
	.word	0x10200006	# beqz        $at, . + 4 + (0x6 << 2)
	.word	0x93AE0044	# lbu         $t6, 0x44($sp)
	.word	0x11A00029	# beqz        $t5, . + 4 + (0x29 << 2)
	.word	0x00000000	# nop
	.word	0x1000FFEA	# b           . + 4 + (-0x16 << 2)
	.word	0x00000000	# nop
	.word	0x93AE0044	# lbu         $t6, 0x44($sp)
	.word	0x24010008	# addiu       $at, $zero, 0x8
	.word	0x11C1FFDA	# beq         $t6, $at, . + 4 + (-0x26 << 2)
	.word	0x00000000	# nop
	.word	0x1000FFE4	# b           . + 4 + (-0x1C << 2)
	.word	0x00000000	# nop
	.word	0x93AF0044	# lbu         $t7, 0x44($sp)
	.word	0x24010019	# addiu       $at, $zero, 0x19
	.word	0x11E1FFC1	# beq         $t7, $at, . + 4 + (-0x3F << 2)
	.word	0x2DE1001A	# sltiu       $at, $t7, 0x1A
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x24010012	# addiu       $at, $zero, 0x12
	.word	0x11E1FFC0	# beq         $t7, $at, . + 4 + (-0x40 << 2)
	.word	0x00000000	# nop
	.word	0x1000FFDA	# b           . + 4 + (-0x26 << 2)
	.word	0x00000000	# nop
	.word	0x93B80044	# lbu         $t8, 0x44($sp)
	.word	0x24010021	# addiu       $at, $zero, 0x21
	.word	0x1301FFCE	# beq         $t8, $at, . + 4 + (-0x32 << 2)
	.word	0x00000000	# nop
	.word	0x1000FFD4	# b           . + 4 + (-0x2C << 2)
	.word	0x00000000	# nop
	.word	0x93B90044	# lbu         $t9, 0x44($sp)
	.word	0x2401002A	# addiu       $at, $zero, 0x2A
	.word	0x1321000D	# beq         $t9, $at, . + 4 + (0xD << 2)
	.word	0x2F21002B	# sltiu       $at, $t9, 0x2B
	.word	0x10200005	# beqz        $at, . + 4 + (0x5 << 2)
	.word	0x24010028	# addiu       $at, $zero, 0x28
	.word	0x13210009	# beq         $t9, $at, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x1000FFCA	# b           . + 4 + (-0x36 << 2)
	.word	0x00000000	# nop
	.word	0x93A80044	# lbu         $t0, 0x44($sp)
	.word	0x2401002B	# addiu       $at, $zero, 0x2B
	.word	0x1101FFB6	# beq         $t0, $at, . + 4 + (-0x4A << 2)
	.word	0x00000000	# nop
	.word	0x1000FFC4	# b           . + 4 + (-0x3C << 2)
	.word	0x00000000	# nop
	jal	ccs_run_line
	.word	0x00000000	# nop
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0050	# addiu       $sp, $sp, 0x50
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	ccs_poll
	.set	reorder
