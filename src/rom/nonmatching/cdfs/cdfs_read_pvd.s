/*
 * cdfs_read_pvd: NON_MATCHING in src/rom/cdfs.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	cdfs_read_pvd 2
cdfs_read_pvd:
	.frame	$sp, 0, $31
	.word	0x27BDFFA0	# addiu       $sp, $sp, -0x60
	.word	0xAFB10018	# sw          $s1, 0x18($sp)
	.word	0x3C11A001	# lui         $s1, 0xA001
	.word	0x2631B070	# addiu       $s1, $s1, -0x4F90
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0xAFB00014	# sw          $s0, 0x14($sp)
	.word	0x02203021	# addu        $a2, $s1, $zero
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	jal	CdReadSector
	.word	0x24050010	# addiu       $a1, $zero, 0x10
	.word	0x24100001	# addiu       $s0, $zero, 0x1
	.word	0x10500003	# beq         $v0, $s0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000082	# b           . + 4 + (0x82 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C04A001	# lui         $a0, 0xA001
	.word	0x3C05BFC1	# lui         $a1, 0xBFC1
	.word	0x24A5E2E0	# addiu       $a1, $a1, -0x1D20
	.word	0x2484B071	# addiu       $a0, $a0, -0x4F8F
	jal	strncmp
	.word	0x24060005	# addiu       $a2, $zero, 0x5
	.word	0x10400003	# beqz        $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000078	# b           . + 4 + (0x78 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x3C02A001	# lui         $v0, 0xA001
	.word	0x9042B111	# lbu         $v0, -0x4EEF($v0)
	.word	0x3C0FA001	# lui         $t7, 0xA001
	.word	0x91EFB110	# lbu         $t7, -0x4EF0($t7)
	.word	0x3C0EA001	# lui         $t6, 0xA001
	.word	0x3C18A001	# lui         $t8, 0xA001
	.word	0x00021200	# sll         $v0, $v0, 8
	.word	0x8DCEB0F4	# lw          $t6, -0x4F0C($t6)
	.word	0x9318B10F	# lbu         $t8, -0x4EF1($t8)
	.word	0x004F1021	# addu        $v0, $v0, $t7
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0x00021200	# sll         $v0, $v0, 8
	.word	0x3C19A001	# lui         $t9, 0xA001
	.word	0x9339B10E	# lbu         $t9, -0x4EF2($t9)
	.word	0x3C08A001	# lui         $t0, 0xA001
	.word	0xAC2E9D70	# sw          $t6, -0x6290($at)
	.word	0x00581021	# addu        $v0, $v0, $t8
	.word	0x8D08B0C0	# lw          $t0, -0x4F40($t0)
	.word	0x3C03A001	# lui         $v1, 0xA001
	.word	0x00021200	# sll         $v0, $v0, 8
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0x8C63B0FC	# lw          $v1, -0x4F04($v1)
	.word	0x00591021	# addu        $v0, $v0, $t9
	.word	0xAC229D78	# sw          $v0, -0x6288($at)
	.word	0xAC289D7C	# sw          $t0, -0x6284($at)
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x02203021	# addu        $a2, $s1, $zero
	.word	0xAC239D74	# sw          $v1, -0x628C($at)
	jal	CdReadSector
	.word	0x00602821	# addu        $a1, $v1, $zero
	.word	0x10500003	# beq         $v0, $s0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000055	# b           . + 4 + (0x55 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0xAFB40028	# sw          $s4, 0x28($sp)
	.word	0x3C14A001	# lui         $s4, 0xA001
	.word	0xAFB20030	# sw          $s2, 0x30($sp)
	.word	0xAFB3002C	# sw          $s3, 0x2C($sp)
	.word	0x2694B870	# addiu       $s4, $s4, -0x4790
	.word	0x02201021	# addu        $v0, $s1, $zero
	.word	0x3C09A001	# lui         $t1, 0xA001
	.word	0x8D299D7C	# lw          $t1, -0x6284($t1)
	.word	0x8C4A0000	# lw          $t2, 0x0($v0)
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0x012A5826	# xor         $t3, $t1, $t2
	.word	0xAC2B9D7C	# sw          $t3, -0x6284($at)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0x0054082B	# sltu        $at, $v0, $s4
	.word	0x1420FFF7	# bnez        $at, . + 4 + (-0x9 << 2)
	.word	0x00000000	# nop
	.word	0x3C12A001	# lui         $s2, 0xA001
	.word	0xAFB50024	# sw          $s5, 0x24($sp)
	.word	0xAFB60020	# sw          $s6, 0x20($sp)
	.word	0x02208021	# addu        $s0, $s1, $zero
	.word	0x265295B0	# addiu       $s2, $s2, -0x6A50
	.word	0x24130001	# addiu       $s3, $zero, 0x1
	.word	0x2416002D	# addiu       $s6, $zero, 0x2D
	.word	0x24150001	# addiu       $s5, $zero, 0x1
	.word	0x920C0000	# lbu         $t4, 0x0($s0)
	.word	0x00000000	# nop
	.word	0x15800005	# bnez        $t4, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x8FB50024	# lw          $s5, 0x24($sp)
	.word	0x8FB60020	# lw          $s6, 0x20($sp)
	.word	0x1000002D	# b           . + 4 + (0x2D << 2)
	.word	0x2669FFFF	# addiu       $t1, $s3, -0x1
	.word	0x92020005	# lbu         $v0, 0x5($s0)
	.word	0x920D0004	# lbu         $t5, 0x4($s0)
	.word	0x00021200	# sll         $v0, $v0, 8
	.word	0x920E0003	# lbu         $t6, 0x3($s0)
	.word	0x004D1021	# addu        $v0, $v0, $t5
	.word	0x00021200	# sll         $v0, $v0, 8
	.word	0x920F0002	# lbu         $t7, 0x2($s0)
	.word	0x004E1021	# addu        $v0, $v0, $t6
	.word	0x00021200	# sll         $v0, $v0, 8
	.word	0x004F1021	# addu        $v0, $v0, $t7
	.word	0xAE420008	# sw          $v0, 0x8($s2)
	.word	0x92030006	# lbu         $v1, 0x6($s0)
	.word	0x92180007	# lbu         $t8, 0x7($s0)
	.word	0xAE530000	# sw          $s3, 0x0($s2)
	.word	0x00781821	# addu        $v1, $v1, $t8
	.word	0x3063FFFF	# andi        $v1, $v1, 0xFFFF
	.word	0xAE430004	# sw          $v1, 0x4($s2)
	.word	0x92110000	# lbu         $s1, 0x0($s0)
	.word	0x26730001	# addiu       $s3, $s3, 0x1
	.word	0x2644000C	# addiu       $a0, $s2, 0xC
	.word	0x26050008	# addiu       $a1, $s0, 0x8
	jal	memcpy
	.word	0x02203021	# addu        $a2, $s1, $zero
	.word	0x0251C821	# addu        $t9, $s2, $s1
	.word	0xA320000C	# sb          $zero, 0xC($t9)
	.word	0x92020000	# lbu         $v0, 0x0($s0)
	.word	0x00000000	# nop
	.word	0x30480001	# andi        $t0, $v0, 0x1
	.word	0x16A80004	# bne         $s5, $t0, . + 4 + (0x4 << 2)
	.word	0x00000000	# nop
	.word	0x02028021	# addu        $s0, $s0, $v0
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0x26100009	# addiu       $s0, $s0, 0x9
	.word	0x02028021	# addu        $s0, $s0, $v0
	.word	0x26100008	# addiu       $s0, $s0, 0x8
	.word	0x0214082B	# sltu        $at, $s0, $s4
	.word	0x10200003	# beqz        $at, . + 4 + (0x3 << 2)
	.word	0x2652002C	# addiu       $s2, $s2, 0x2C
	.word	0x1676FFD1	# bne         $s3, $s6, . + 4 + (-0x2F << 2)
	.word	0x00000000	# nop
	.word	0x8FB50024	# lw          $s5, 0x24($sp)
	.word	0x8FB60020	# lw          $s6, 0x20($sp)
	.word	0x00000000	# nop
	.word	0x2669FFFF	# addiu       $t1, $s3, -0x1
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0xAC299E00	# sw          $t1, -0x6200($at)
	.word	0x3C01A001	# lui         $at, 0xA001
	.word	0x8FB3002C	# lw          $s3, 0x2C($sp)
	.word	0x8FB20030	# lw          $s2, 0x30($sp)
	.word	0x8FB40028	# lw          $s4, 0x28($sp)
	.word	0xAC209E08	# sw          $zero, -0x61F8($at)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x8FB00014	# lw          $s0, 0x14($sp)
	.word	0x8FB10018	# lw          $s1, 0x18($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0060	# addiu       $sp, $sp, 0x60
	.end	cdfs_read_pvd
	.set	reorder
