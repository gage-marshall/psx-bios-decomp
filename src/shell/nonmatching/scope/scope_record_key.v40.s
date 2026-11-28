/*
 * scope_record_key: NON_MATCHING in src/shell/scope.c; its words as the ROM has them (v40).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	scope_record_key 2
scope_record_key:
	.frame	$sp, 0, $31
	.word	0x27BDFFE0	# addiu       $sp, $sp, -0x20
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0xAFA40020	# sw          $a0, 0x20($sp)
	jal	scope_check_play_end
	.word	0xAFA50024	# sw          $a1, 0x24($sp)
	.word	0x8FA70020	# lw          $a3, 0x20($sp)
	.word	0x10400003	# beqz        $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000061	# b           . + 4 + (0x61 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C0E8012	# lui         $t6, 0x8012
	.word	0x8DCEF838	# lw          $t6, -0x7C8($t6)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x15C10005	# bne         $t6, $at, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x8FAF0024	# lw          $t7, 0x24($sp)
	.word	0x24010010	# addiu       $at, $zero, 0x10
	.word	0x15E10003	# bne         $t7, $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000056	# b           . + 4 + (0x56 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C038012	# lui         $v1, 0x8012
	.word	0x8C63F840	# lw          $v1, -0x7C0($v1)
	.word	0x3C058012	# lui         $a1, 0x8012
	.word	0x24A5FAC4	# addiu       $a1, $a1, -0x53C
	.word	0x0003C0C0	# sll         $t8, $v1, 3
	.word	0x3C068012	# lui         $a2, 0x8012
	.word	0x00B8C821	# addu        $t9, $a1, $t8
	.word	0x8CC6F854	# lw          $a2, -0x7AC($a2)
	.word	0x8F280000	# lw          $t0, 0x0($t9)
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x10C80031	# beq         $a2, $t0, . + 4 + (0x31 << 2)
	.word	0x24010100	# addiu       $at, $zero, 0x100
	.word	0x24640001	# addiu       $a0, $v1, 0x1
	.word	0x10800009	# beqz        $a0, . + 4 + (0x9 << 2)
	.word	0x2C810002	# sltiu       $at, $a0, 0x2
	.word	0x000448C0	# sll         $t1, $a0, 3
	.word	0x00A95021	# addu        $t2, $a1, $t1
	.word	0x954BFFFE	# lhu         $t3, -0x2($t2)
	.word	0x00000000	# nop
	.word	0x15600003	# bnez        $t3, . + 4 + (0x3 << 2)
	.word	0x2C810002	# sltiu       $at, $a0, 0x2
	.word	0x2484FFFF	# addiu       $a0, $a0, -0x1
	.word	0x2C810002	# sltiu       $at, $a0, 0x2
	.word	0x14200017	# bnez        $at, . + 4 + (0x17 << 2)
	.word	0x2C810384	# sltiu       $at, $a0, 0x384
	.word	0x000460C0	# sll         $t4, $a0, 3
	.word	0x00AC1021	# addu        $v0, $a1, $t4
	.word	0x944DFFFE	# lhu         $t5, -0x2($v0)
	.word	0x944EFFF6	# lhu         $t6, -0xA($v0)
	.word	0x00000000	# nop
	.word	0x15AE0010	# bne         $t5, $t6, . + 4 + (0x10 << 2)
	.word	0x2C810384	# sltiu       $at, $a0, 0x384
	.word	0x9443FFF4	# lhu         $v1, -0xC($v0)
	.word	0x8C58FFF0	# lw          $t8, -0x10($v0)
	.word	0x8C4FFFF8	# lw          $t7, -0x8($v0)
	.word	0x0303C821	# addu        $t9, $t8, $v1
	.word	0x27280001	# addiu       $t0, $t9, 0x1
	.word	0x15E80008	# bne         $t7, $t0, . + 4 + (0x8 << 2)
	.word	0x3401FFFF	# ori         $at, $zero, 0xFFFF
	.word	0x0061082B	# sltu        $at, $v1, $at
	.word	0x10200006	# beqz        $at, . + 4 + (0x6 << 2)
	.word	0x2C810384	# sltiu       $at, $a0, 0x384
	.word	0x24690001	# addiu       $t1, $v1, 0x1
	.word	0xA449FFF4	# sh          $t1, -0xC($v0)
	.word	0x2484FFFF	# addiu       $a0, $a0, -0x1
	.word	0x2442FFF8	# addiu       $v0, $v0, -0x8
	.word	0x2C810384	# sltiu       $at, $a0, 0x384
	.word	0x14200006	# bnez        $at, . + 4 + (0x6 << 2)
	.word	0x000450C0	# sll         $t2, $a0, 3
	jal	scope_stop
	.word	0x00000000	# nop
	.word	0x10000021	# b           . + 4 + (0x21 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x000450C0	# sll         $t2, $a0, 3
	.word	0x00AA1021	# addu        $v0, $a1, $t2
	.word	0xAC460000	# sw          $a2, 0x0($v0)
	.word	0xA4400006	# sh          $zero, 0x6($v0)
	.word	0xA4400004	# sh          $zero, 0x4($v0)
	.word	0x00801821	# addu        $v1, $a0, $zero
	.word	0x24010100	# addiu       $at, $zero, 0x100
	.word	0x14E1000F	# bne         $a3, $at, . + 4 + (0xF << 2)
	.word	0x00000000	# nop
	.word	0x14600003	# bnez        $v1, . + 4 + (0x3 << 2)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0xAC23F840	# sw          $v1, -0x7C0($at)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC23FA6C	# sw          $v1, -0x594($at)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xAC23F840	# sw          $v1, -0x7C0($at)
	jal	scope_stop
	.word	0x00000000	# nop
	.word	0x1000000A	# b           . + 4 + (0xA << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x000458C0	# sll         $t3, $a0, 3
	.word	0xAC23F840	# sw          $v1, -0x7C0($at)
	.word	0x00AB1021	# addu        $v0, $a1, $t3
	.word	0x944C0006	# lhu         $t4, 0x6($v0)
	.word	0x00000000	# nop
	.word	0x01876825	# or          $t5, $t4, $a3
	.word	0xA44D0006	# sh          $t5, 0x6($v0)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0020	# addiu       $sp, $sp, 0x20
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	scope_record_key
	.set	reorder
