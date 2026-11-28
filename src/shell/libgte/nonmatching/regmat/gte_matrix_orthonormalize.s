/*
 * gte_matrix_orthonormalize: NON_MATCHING in src/shell/libgte/regmat.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	gte_matrix_orthonormalize 2
gte_matrix_orthonormalize:
	.frame	$sp, 0, $31
	.word	0x27BDFF00	# addiu       $sp, $sp, -0x100
	.word	0xAFBF002C	# sw          $ra, 0x2C($sp)
	.word	0xAFB00028	# sw          $s0, 0x28($sp)
	.word	0x848E000A	# lh          $t6, 0xA($a0)
	.word	0x848B0000	# lh          $t3, 0x0($a0)
	.word	0x84860002	# lh          $a2, 0x2($a0)
	.word	0x84880004	# lh          $t0, 0x4($a0)
	.word	0x848C0006	# lh          $t4, 0x6($a0)
	.word	0x848A0008	# lh          $t2, 0x8($a0)
	.word	0xA7AE00EA	# sh          $t6, 0xEA($sp)
	.word	0x849F0010	# lh          $ra, 0x10($a0)
	.word	0x254AF000	# addiu       $t2, $t2, -0x1000
	.word	0x27FFF000	# addiu       $ra, $ra, -0x1000
	.word	0x000A5400	# sll         $t2, $t2, 16
	.word	0x001FFC00	# sll         $ra, $ra, 16
	.word	0x000A5403	# sra         $t2, $t2, 16
	.word	0x001FFC03	# sra         $ra, $ra, 16
	.word	0x015F0019	# multu       $t2, $ra
	.word	0x848D000E	# lh          $t5, 0xE($a0)
	.word	0x87B800EA	# lh          $t8, 0xEA($sp)
	.word	0x8487000C	# lh          $a3, 0xC($a0)
	.word	0x256BF000	# addiu       $t3, $t3, -0x1000
	.word	0x000B5C00	# sll         $t3, $t3, 16
	.word	0x000B5C03	# sra         $t3, $t3, 16
	.word	0xA7A700EC	# sh          $a3, 0xEC($sp)
	.word	0xA7AA00E8	# sh          $t2, 0xE8($sp)
	.word	0x00A08021	# addu        $s0, $a1, $zero
	.word	0x27A50124	# addiu       $a1, $sp, 0x124
	.word	0x27A90100	# addiu       $t1, $sp, 0x100
	.word	0x00007812	# mflo        $t7
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x030D0019	# multu       $t8, $t5
	.word	0x0000C812	# mflo        $t9
	.word	0x01F97023	# subu        $t6, $t7, $t9
	.word	0xAFAE00BC	# sw          $t6, 0xBC($sp)
	.word	0x01070019	# multu       $t0, $a3
	.word	0x00001012	# mflo        $v0
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x019F0019	# multu       $t4, $ra
	.word	0x00007812	# mflo        $t7
	.word	0x01E2C823	# subu        $t9, $t7, $v0
	.word	0xAFB900C0	# sw          $t9, 0xC0($sp)
	.word	0x018D0019	# multu       $t4, $t5
	.word	0x00007012	# mflo        $t6
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x01470019	# multu       $t2, $a3
	.word	0x00007812	# mflo        $t7
	.word	0x01CFC823	# subu        $t9, $t6, $t7
	.word	0xAFB900C4	# sw          $t9, 0xC4($sp)
	.word	0x00DF0019	# multu       $a2, $ra
	.word	0x00007012	# mflo        $t6
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x010D0019	# multu       $t0, $t5
	.word	0x00007812	# mflo        $t7
	.word	0x01CF1823	# subu        $v1, $t6, $t7
	.word	0xAFA300C8	# sw          $v1, 0xC8($sp)
	.word	0x017F0019	# multu       $t3, $ra
	.word	0xAFA300D4	# sw          $v1, 0xD4($sp)
	.word	0x0000C812	# mflo        $t9
	.word	0x03227023	# subu        $t6, $t9, $v0
	.word	0xAFAE00CC	# sw          $t6, 0xCC($sp)
	.word	0x016D0019	# multu       $t3, $t5
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x00007812	# mflo        $t7
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00C70019	# multu       $a2, $a3
	.word	0x24070003	# addiu       $a3, $zero, 0x3
	.word	0x0000C812	# mflo        $t9
	.word	0x01F97023	# subu        $t6, $t7, $t9
	.word	0xAFAE00D0	# sw          $t6, 0xD0($sp)
	.word	0x01780019	# multu       $t3, $t8
	.word	0x00007812	# mflo        $t7
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x010C0019	# multu       $t0, $t4
	.word	0x0000C812	# mflo        $t9
	.word	0x01F97023	# subu        $t6, $t7, $t9
	.word	0xAFAE00D8	# sw          $t6, 0xD8($sp)
	.word	0x016A0019	# multu       $t3, $t2
	.word	0x0000C012	# mflo        $t8
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00CC0019	# multu       $a2, $t4
	.word	0x00007812	# mflo        $t7
	.word	0x030FC823	# subu        $t9, $t8, $t7
	.word	0xAFB900DC	# sw          $t9, 0xDC($sp)
	.word	0x87AA00E8	# lh          $t2, 0xE8($sp)
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x01202021	# addu        $a0, $t1, $zero
	.word	0x8C82FFBC	# lw          $v0, -0x44($a0)
	.word	0x00000000	# nop
	.word	0x04410003	# bgez        $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x00027023	# negu        $t6, $v0
	.word	0xAC8EFFBC	# sw          $t6, -0x44($a0)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x1467FFF8	# bne         $v1, $a3, . + 4 + (-0x8 << 2)
	.word	0x24840004	# addiu       $a0, $a0, 0x4
	.word	0x2529000C	# addiu       $t1, $t1, 0xC
	.word	0x0125082B	# sltu        $at, $t1, $a1
	.word	0x1420FFF2	# bnez        $at, . + 4 + (-0xE << 2)
	.word	0x87AA00E8	# lh          $t2, 0xE8($sp)
	.word	0xA7A600E2	# sh          $a2, 0xE2($sp)
	.word	0xA7A800E4	# sh          $t0, 0xE4($sp)
	.word	0x8FA500BC	# lw          $a1, 0xBC($sp)
	.word	0x00004021	# addu        $t0, $zero, $zero
	.word	0x00003021	# addu        $a2, $zero, $zero
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x27A90100	# addiu       $t1, $sp, 0x100
	.word	0x27AA0124	# addiu       $t2, $sp, 0x124
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x01202021	# addu        $a0, $t1, $zero
	.word	0x8C98FFBC	# lw          $t8, -0x44($a0)
	.word	0x00000000	# nop
	.word	0x00B8082A	# slt         $at, $a1, $t8
	.word	0x10200006	# beqz        $at, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x00C31021	# addu        $v0, $a2, $v1
	.word	0x00027880	# sll         $t7, $v0, 2
	.word	0x03AF2821	# addu        $a1, $sp, $t7
	.word	0x8CA500BC	# lw          $a1, 0xBC($a1)
	.word	0x00404021	# addu        $t0, $v0, $zero
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0x1467FFF4	# bne         $v1, $a3, . + 4 + (-0xC << 2)
	.word	0x24840004	# addiu       $a0, $a0, 0x4
	.word	0x2529000C	# addiu       $t1, $t1, 0xC
	.word	0x012A082B	# sltu        $at, $t1, $t2
	.word	0x1420FFEE	# bnez        $at, . + 4 + (-0x12 << 2)
	.word	0x24C60003	# addiu       $a2, $a2, 0x3
	.word	0x01001021	# addu        $v0, $t0, $zero
	.word	0x2C410009	# sltiu       $at, $v0, 0x9
	.word	0x10200027	# beqz        $at, . + 4 + (0x27 << 2)
	.word	0x00000000	# nop
	.word	0x0002C880	# sll         $t9, $v0, 2
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x00390821	# addu        $at, $at, $t9
	.word	0x8C39ADF0	# lw          $t9, -0x5210($at)
	.word	0x00000000	# nop
	.word	0x03200008	# jr          $t9
	.word	0x00000000	# nop
L8004CDCC:
	.word	0xAFAB0094	# sw          $t3, 0x94($sp)
	.word	0xAFAC00A4	# sw          $t4, 0xA4($sp)
	.word	0x87AE00E2	# lh          $t6, 0xE2($sp)
	.word	0x87B800E4	# lh          $t8, 0xE4($sp)
	.word	0x87AF00E8	# lh          $t7, 0xE8($sp)
	.word	0x87B900EA	# lh          $t9, 0xEA($sp)
	.word	0xAFAE0098	# sw          $t6, 0x98($sp)
	.word	0xAFB8009C	# sw          $t8, 0x9C($sp)
	.word	0xAFAF00A8	# sw          $t7, 0xA8($sp)
	.word	0x10000015	# b           . + 4 + (0x15 << 2)
	.word	0xAFB900AC	# sw          $t9, 0xAC($sp)
L8004CDF8:
	.word	0xAFAB0094	# sw          $t3, 0x94($sp)
	.word	0xAFAD00A8	# sw          $t5, 0xA8($sp)
	.word	0x87AE00E2	# lh          $t6, 0xE2($sp)
	.word	0x87B800E4	# lh          $t8, 0xE4($sp)
	.word	0x87AF00EC	# lh          $t7, 0xEC($sp)
	.word	0xAFBF00AC	# sw          $ra, 0xAC($sp)
	.word	0xAFAE0098	# sw          $t6, 0x98($sp)
	.word	0xAFB8009C	# sw          $t8, 0x9C($sp)
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0xAFAF00A4	# sw          $t7, 0xA4($sp)
L8004CE20:
	.word	0xAFAC0094	# sw          $t4, 0x94($sp)
	.word	0xAFAD00A8	# sw          $t5, 0xA8($sp)
	.word	0x87B900E8	# lh          $t9, 0xE8($sp)
	.word	0x87AE00EA	# lh          $t6, 0xEA($sp)
	.word	0x87B800EC	# lh          $t8, 0xEC($sp)
	.word	0xAFBF00AC	# sw          $ra, 0xAC($sp)
	.word	0xAFB90098	# sw          $t9, 0x98($sp)
	.word	0xAFAE009C	# sw          $t6, 0x9C($sp)
	.word	0x10000001	# b           . + 4 + (0x1 << 2)
	.word	0xAFB800A4	# sw          $t8, 0xA4($sp)
	.word	0x27A40094	# addiu       $a0, $sp, 0x94
	.word	0x27A500A4	# addiu       $a1, $sp, 0xA4
	jal	OuterProduct12
	.word	0x27A60084	# addiu       $a2, $sp, 0x84
	.word	0x27A40084	# addiu       $a0, $sp, 0x84
	jal	fx_vec32_normalize
	.word	0x27A50074	# addiu       $a1, $sp, 0x74
	.word	0x8FAF0074	# lw          $t7, 0x74($sp)
	.word	0x27A40094	# addiu       $a0, $sp, 0x94
	.word	0xA60F0000	# sh          $t7, 0x0($s0)
	.word	0x8FB90078	# lw          $t9, 0x78($sp)
	.word	0x27A50054	# addiu       $a1, $sp, 0x54
	.word	0xA6190006	# sh          $t9, 0x6($s0)
	.word	0x8FAE007C	# lw          $t6, 0x7C($sp)
	jal	fx_vec32_normalize
	.word	0xA60E000C	# sh          $t6, 0xC($s0)
	.word	0x8FB80054	# lw          $t8, 0x54($sp)
	.word	0x27A40074	# addiu       $a0, $sp, 0x74
	.word	0xA6180002	# sh          $t8, 0x2($s0)
	.word	0x8FAF0058	# lw          $t7, 0x58($sp)
	.word	0x27A50054	# addiu       $a1, $sp, 0x54
	.word	0xA60F0008	# sh          $t7, 0x8($s0)
	.word	0x8FB9005C	# lw          $t9, 0x5C($sp)
	.word	0x27A60084	# addiu       $a2, $sp, 0x84
	jal	OuterProduct12
	.word	0xA619000E	# sh          $t9, 0xE($s0)
	.word	0x27A40084	# addiu       $a0, $sp, 0x84
	jal	fx_vec32_normalize
	.word	0x27A50064	# addiu       $a1, $sp, 0x64
	.word	0x8FAE0064	# lw          $t6, 0x64($sp)
	.word	0x00000000	# nop
	.word	0xA60E0004	# sh          $t6, 0x4($s0)
	.word	0x8FB80068	# lw          $t8, 0x68($sp)
	.word	0x00000000	# nop
	.word	0xA618000A	# sh          $t8, 0xA($s0)
	.word	0x8FAF006C	# lw          $t7, 0x6C($sp)
	.word	0x00000000	# nop
	.word	0xA60F0010	# sh          $t7, 0x10($s0)
	.word	0x8FBF002C	# lw          $ra, 0x2C($sp)
	.word	0x8FB00028	# lw          $s0, 0x28($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0100	# addiu       $sp, $sp, 0x100
	.end	gte_matrix_orthonormalize
	.set	reorder
	.rdata
	.align	2
	.word	L8004CE20
	.word	L8004CE20
	.word	L8004CE20
	.word	L8004CDF8
	.word	L8004CDF8
	.word	L8004CDF8
	.word	L8004CDCC
	.word	L8004CDCC
	.word	L8004CDCC
	.text
