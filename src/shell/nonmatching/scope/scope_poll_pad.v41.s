/*
 * scope_poll_pad: NON_MATCHING in src/shell/scope.c; its words as the ROM has them (v41).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	scope_poll_pad 2
scope_poll_pad:
	.frame	$sp, 0, $31
	.word	0x27BDFFB0	# addiu       $sp, $sp, -0x50
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFA60058	# sw          $a2, 0x58($sp)
	.word	0xAFA7005C	# sw          $a3, 0x5C($sp)
	jal	ptr_poll_input
	.word	0x27A6004C	# addiu       $a2, $sp, 0x4C
	.word	0x8FAE0060	# lw          $t6, 0x60($sp)
	.word	0x00000000	# nop
	.word	0xADC20000	# sw          $v0, 0x0($t6)
	.word	0x8FA5005C	# lw          $a1, 0x5C($sp)
	.word	0x8FA40058	# lw          $a0, 0x58($sp)
	jal	ptr_get_motion
	.word	0x00000000	# nop
	.word	0x8FAF0060	# lw          $t7, 0x60($sp)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x8DF80000	# lw          $t8, 0x0($t7)
	.word	0x00000000	# nop
	.word	0x17010007	# bne         $t8, $at, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	jal	scope_stop
	.word	0x00000000	# nop
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC20AD7C	# sw          $zero, -0x5284($at)
	.word	0x10000130	# b           . + 4 + (0x130 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C198012	# lui         $t9, 0x8012
	.word	0x8F39EA08	# lw          $t9, -0x15F8($t9)
	.word	0x24010005	# addiu       $at, $zero, 0x5
	.word	0x13210005	# beq         $t9, $at, . + 4 + (0x5 << 2)
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x00000000	# nop
	.word	0x14E00005	# bnez        $a3, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x24080006	# addiu       $t0, $zero, 0x6
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x10000030	# b           . + 4 + (0x30 << 2)
	.word	0xAC28EA08	# sw          $t0, -0x15F8($at)
	.word	0x3C098012	# lui         $t1, 0x8012
	.word	0x8D29EA08	# lw          $t1, -0x15F8($t1)
	.word	0x24010006	# addiu       $at, $zero, 0x6
	.word	0x1521001B	# bne         $t1, $at, . + 4 + (0x1B << 2)
	.word	0x00000000	# nop
	.word	0x10E00019	# beqz        $a3, . + 4 + (0x19 << 2)
	.word	0x00000000	# nop
	.word	0x30EA080F	# andi        $t2, $a3, 0x80F
	.word	0x15400016	# bnez        $t2, . + 4 + (0x16 << 2)
	.word	0x24010040	# addiu       $at, $zero, 0x40
	.word	0x10E10014	# beq         $a3, $at, . + 4 + (0x14 << 2)
	.word	0x00000000	# nop
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC2BEA08	# sw          $t3, -0x15F8($at)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC20EA24	# sw          $zero, -0x15DC($at)
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	jal	scope_marker
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	jal	scope_clear_recording
	.word	0x00000000	# nop
	jal	sgfx_get_param_a
	.word	0x00000000	# nop
	.word	0x3C018012	# lui         $at, 0x8012
	jal	sgfx_get_param_b
	.word	0xAC22EC40	# sw          $v0, -0x13C0($at)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0xAC22EC44	# sw          $v0, -0x13BC($at)
	.word	0x3C0C8012	# lui         $t4, 0x8012
	.word	0x8D8CEA08	# lw          $t4, -0x15F8($t4)
	.word	0x24010007	# addiu       $at, $zero, 0x7
	.word	0x1581000C	# bne         $t4, $at, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x10E00005	# beqz        $a3, . + 4 + (0x5 << 2)
	.word	0x24010040	# addiu       $at, $zero, 0x40
	.word	0x10E10003	# beq         $a3, $at, . + 4 + (0x3 << 2)
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0x14E10006	# bne         $a3, $at, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x240D0002	# addiu       $t5, $zero, 0x2
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC2DEA08	# sw          $t5, -0x15F8($at)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC20EA24	# sw          $zero, -0x15DC($at)
	.word	0x3C0E8012	# lui         $t6, 0x8012
	.word	0x8DCEEA08	# lw          $t6, -0x15F8($t6)
	.word	0x24010002	# addiu       $at, $zero, 0x2
	.word	0x15C10072	# bne         $t6, $at, . + 4 + (0x72 << 2)
	.word	0x24010044	# addiu       $at, $zero, 0x44
	.word	0x10E10070	# beq         $a3, $at, . + 4 + (0x70 << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8007	# lui         $t7, 0x8007
	.word	0x8DEF8A90	# lw          $t7, -0x7570($t7)
	.word	0x00000000	# nop
	.word	0x10EF001A	# beq         $a3, $t7, . + 4 + (0x1A << 2)
	.word	0x00000000	# nop
	.word	0x8FB80060	# lw          $t8, 0x60($sp)
	.word	0x24010010	# addiu       $at, $zero, 0x10
	.word	0x8F020000	# lw          $v0, 0x0($t8)
	.word	0x00000000	# nop
	.word	0x14410006	# bne         $v0, $at, . + 4 + (0x6 << 2)
	.word	0x24010010	# addiu       $at, $zero, 0x10
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x3C010100	# lui         $at, 0x100
	.word	0x34210100	# ori         $at, $at, 0x100
	.word	0x10E1000A	# beq         $a3, $at, . + 4 + (0xA << 2)
	.word	0x24010010	# addiu       $at, $zero, 0x10
	.word	0x14410005	# bne         $v0, $at, . + 4 + (0x5 << 2)
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0x00000000	# nop
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x24010100	# addiu       $at, $zero, 0x100
	.word	0x14E10006	# bne         $a3, $at, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	jal	scope_stop
	.word	0x00000000	# nop
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x10000052	# b           . + 4 + (0x52 << 2)
	.word	0x00000000	# nop
	.word	0x3C068012	# lui         $a2, 0x8012
	.word	0x8CC6EA0C	# lw          $a2, -0x15F4($a2)
	.word	0x3C098012	# lui         $t1, 0x8012
	.word	0x2529EC94	# addiu       $t1, $t1, -0x136C
	.word	0x000640C0	# sll         $t0, $a2, 3
	.word	0x3C198012	# lui         $t9, 0x8012
	.word	0x01091821	# addu        $v1, $t0, $t1
	.word	0x8F39EA24	# lw          $t9, -0x15DC($t9)
	.word	0x8C620000	# lw          $v0, 0x0($v1)
	.word	0x03202021	# addu        $a0, $t9, $zero
	.word	0x0322082B	# sltu        $at, $t9, $v0
	.word	0x1420003D	# bnez        $at, . + 4 + (0x3D << 2)
	.word	0x00000000	# nop
	.word	0x946A0004	# lhu         $t2, 0x4($v1)
	.word	0x00E02821	# addu        $a1, $a3, $zero
	.word	0x004A5821	# addu        $t3, $v0, $t2
	.word	0x0179082B	# sltu        $at, $t3, $t9
	.word	0x10200018	# beqz        $at, . + 4 + (0x18 << 2)
	.word	0x0082082B	# sltu        $at, $a0, $v0
	.word	0x3C0C8012	# lui         $t4, 0x8012
	.word	0x8D8CEC3C	# lw          $t4, -0x13C4($t4)
	.word	0x24C60001	# addiu       $a2, $a2, 0x1
	.word	0x00CC082B	# sltu        $at, $a2, $t4
	.word	0x1420000B	# bnez        $at, . + 4 + (0xB << 2)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC26EA0C	# sw          $a2, -0x15F4($at)
	jal	scope_rewind
	.word	0xAFA50034	# sw          $a1, 0x34($sp)
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x3C068012	# lui         $a2, 0x8012
	.word	0x8FA50034	# lw          $a1, 0x34($sp)
	.word	0x8C84EA24	# lw          $a0, -0x15DC($a0)
	.word	0x8CC6EA0C	# lw          $a2, -0x15F4($a2)
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x00000000	# nop
	.word	0x3C0E8012	# lui         $t6, 0x8012
	.word	0x25CEEC94	# addiu       $t6, $t6, -0x136C
	.word	0x000668C0	# sll         $t5, $a2, 3
	.word	0x01AE1821	# addu        $v1, $t5, $t6
	.word	0x8C620000	# lw          $v0, 0x0($v1)
	.word	0x00000000	# nop
	.word	0x0082082B	# sltu        $at, $a0, $v0
	.word	0x10200003	# beqz        $at, . + 4 + (0x3 << 2)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0xAC26EA0C	# sw          $a2, -0x15F4($at)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC26EA0C	# sw          $a2, -0x15F4($at)
	.word	0x946F0004	# lhu         $t7, 0x4($v1)
	.word	0x00000000	# nop
	.word	0x004FC021	# addu        $t8, $v0, $t7
	.word	0x0304082B	# sltu        $at, $t8, $a0
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x30A8080F	# andi        $t0, $a1, 0x80F
	.word	0x94670006	# lhu         $a3, 0x6($v1)
	.word	0x00000000	# nop
	.word	0x30A8080F	# andi        $t0, $a1, 0x80F
	.word	0x11000004	# beqz        $t0, . + 4 + (0x4 << 2)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x00A03821	# addu        $a3, $a1, $zero
	.word	0x10000014	# b           . + 4 + (0x14 << 2)
	.word	0xAC25EA2C	# sw          $a1, -0x15D4($at)
	.word	0x10A00006	# beqz        $a1, . + 4 + (0x6 << 2)
	.word	0x24010040	# addiu       $at, $zero, 0x40
	.word	0x10A10004	# beq         $a1, $at, . + 4 + (0x4 << 2)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x00A03821	# addu        $a3, $a1, $zero
	.word	0x1000000D	# b           . + 4 + (0xD << 2)
	.word	0xAC20EA2C	# sw          $zero, -0x15D4($at)
	.word	0x10E0000B	# beqz        $a3, . + 4 + (0xB << 2)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x10000009	# b           . + 4 + (0x9 << 2)
	.word	0xAC27EA2C	# sw          $a3, -0x15D4($at)
	.word	0x10E00007	# beqz        $a3, . + 4 + (0x7 << 2)
	.word	0x24010040	# addiu       $at, $zero, 0x40
	.word	0x10E10005	# beq         $a3, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x30E9080F	# andi        $t1, $a3, 0x80F
	.word	0x15200002	# bnez        $t1, . + 4 + (0x2 << 2)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC20EA2C	# sw          $zero, -0x15D4($at)
	.word	0x3C0A8007	# lui         $t2, 0x8007
	.word	0x8D4A8A90	# lw          $t2, -0x7570($t2)
	.word	0x00000000	# nop
	.word	0x10EA0073	# beq         $a3, $t2, . + 4 + (0x73 << 2)
	.word	0x00000000	# nop
	.word	0x8FB90060	# lw          $t9, 0x60($sp)
	.word	0xAFA7004C	# sw          $a3, 0x4C($sp)
	.word	0x8F2B0000	# lw          $t3, 0x0($t9)
	.word	0x24010010	# addiu       $at, $zero, 0x10
	.word	0x15610016	# bne         $t3, $at, . + 4 + (0x16 << 2)
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x3C010100	# lui         $at, 0x100
	.word	0x34210100	# ori         $at, $at, 0x100
	.word	0x14E10068	# bne         $a3, $at, . + 4 + (0x68 << 2)
	.word	0x00000000	# nop
	jal	scope_enable
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C058009	# lui         $a1, 0x8009
	.word	0x8CA5AD50	# lw          $a1, -0x52B0($a1)
	.word	0x24040140	# addiu       $a0, $zero, 0x140
	.word	0x00000000	# nop
	.word	0x04A10002	# bgez        $a1, . + 4 + (0x2 << 2)
	.word	0x00A00821	# addu        $at, $a1, $zero
	.word	0x24210001	# addiu       $at, $at, 0x1
	.word	0x00012843	# sra         $a1, $at, 1
	jal	ptr_set_position
	.word	0x00000000	# nop
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x10000059	# b           . + 4 + (0x59 << 2)
	.word	0x00000000	# nop
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x24010100	# addiu       $at, $zero, 0x100
	.word	0x14E10007	# bne         $a3, $at, . + 4 + (0x7 << 2)
	.word	0x24010048	# addiu       $at, $zero, 0x48
	jal	scope_enable
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x10000050	# b           . + 4 + (0x50 << 2)
	.word	0x00000000	# nop
	.word	0x24010048	# addiu       $at, $zero, 0x48
	.word	0x14E10025	# bne         $a3, $at, . + 4 + (0x25 << 2)
	.word	0x24010044	# addiu       $at, $zero, 0x44
	.word	0x3C0C8012	# lui         $t4, 0x8012
	.word	0x8D8CEA08	# lw          $t4, -0x15F8($t4)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x11810006	# beq         $t4, $at, . + 4 + (0x6 << 2)
	.word	0xAFA7004C	# sw          $a3, 0x4C($sp)
	.word	0x24010005	# addiu       $at, $zero, 0x5
	.word	0x11810003	# beq         $t4, $at, . + 4 + (0x3 << 2)
	.word	0x24010006	# addiu       $at, $zero, 0x6
	.word	0x1581000B	# bne         $t4, $at, . + 4 + (0xB << 2)
	.word	0x240F0005	# addiu       $t7, $zero, 0x5
	.word	0x8FAE0060	# lw          $t6, 0x60($sp)
	.word	0x240D0001	# addiu       $t5, $zero, 0x1
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC2DEA08	# sw          $t5, -0x15F8($at)
	.word	0x8DC50000	# lw          $a1, 0x0($t6)
	jal	scope_record_key
	.word	0x24040100	# addiu       $a0, $zero, 0x100
	.word	0x10000039	# b           . + 4 + (0x39 << 2)
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x240F0005	# addiu       $t7, $zero, 0x5
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC2FEA08	# sw          $t7, -0x15F8($at)
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	jal	scope_marker
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	jal	scope_clear_recording
	.word	0x00000000	# nop
	jal	sgfx_get_param_a
	.word	0x00000000	# nop
	.word	0x3C018012	# lui         $at, 0x8012
	jal	sgfx_get_param_b
	.word	0xAC22EC40	# sw          $v0, -0x13C0($at)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x10000028	# b           . + 4 + (0x28 << 2)
	.word	0xAC22EC44	# sw          $v0, -0x13BC($at)
	.word	0x24010044	# addiu       $at, $zero, 0x44
	.word	0x14E10024	# bne         $a3, $at, . + 4 + (0x24 << 2)
	.word	0x00000000	# nop
	.word	0x3C188012	# lui         $t8, 0x8012
	.word	0x8F18EA08	# lw          $t8, -0x15F8($t8)
	.word	0x24010002	# addiu       $at, $zero, 0x2
	.word	0x17010003	# bne         $t8, $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0xAFA7004C	# sw          $a3, 0x4C($sp)
	.word	0x3C088012	# lui         $t0, 0x8012
	.word	0x8D08EA08	# lw          $t0, -0x15F8($t0)
	.word	0x24010007	# addiu       $at, $zero, 0x7
	.word	0x15010007	# bne         $t0, $at, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0xAFA7004C	# sw          $a3, 0x4C($sp)
	jal	scope_stop
	.word	0x00000000	# nop
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x10000013	# b           . + 4 + (0x13 << 2)
	.word	0xAFA7004C	# sw          $a3, 0x4C($sp)
	.word	0x3C098012	# lui         $t1, 0x8012
	.word	0x8D29EC3C	# lw          $t1, -0x13C4($t1)
	.word	0xAFA7004C	# sw          $a3, 0x4C($sp)
	.word	0x1120000B	# beqz        $t1, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x240A0007	# addiu       $t2, $zero, 0x7
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC2AEA08	# sw          $t2, -0x15F8($at)
	.word	0x24040002	# addiu       $a0, $zero, 0x2
	jal	scope_marker
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	jal	scope_rewind
	.word	0x00000000	# nop
	jal	sgfx_set_auto
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x00000000	# nop
	.word	0xAFA7004C	# sw          $a3, 0x4C($sp)
	.word	0x8FA7004C	# lw          $a3, 0x4C($sp)
	.word	0x00000000	# nop
	.word	0x3C018009	# lui         $at, 0x8009
	.word	0xAC27AD7C	# sw          $a3, -0x5284($at)
	.word	0x00E01021	# addu        $v0, $a3, $zero
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x27BD0050	# addiu       $sp, $sp, 0x50
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	scope_poll_pad
	.set	reorder
