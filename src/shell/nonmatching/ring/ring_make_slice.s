/*
 * ring_make_slice: NON_MATCHING in src/shell/ring.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	ring_make_slice 2
ring_make_slice:
	.frame	$sp, 0, $31
	.word	0x27BDFF98	# addiu       $sp, $sp, -0x68
	.word	0xAFB00038	# sw          $s0, 0x38($sp)
	.word	0xAFBF003C	# sw          $ra, 0x3C($sp)
	.word	0x00808021	# addu        $s0, $a0, $zero
	.word	0xAFA5006C	# sw          $a1, 0x6C($sp)
	.word	0xAFA60070	# sw          $a2, 0x70($sp)
	.word	0xAFA70074	# sw          $a3, 0x74($sp)
	jal	SetPolyG3
	.word	0x02002021	# addu        $a0, $s0, $zero
	.word	0x8FA6008C	# lw          $a2, 0x8C($sp)
	.word	0x8FA50088	# lw          $a1, 0x88($sp)
	.word	0x90CE0000	# lbu         $t6, 0x0($a2)
	.word	0x00000000	# nop
	.word	0xA20E0004	# sb          $t6, 0x4($s0)
	.word	0x90C20001	# lbu         $v0, 0x1($a2)
	.word	0x00000000	# nop
	.word	0xA2020005	# sb          $v0, 0x5($s0)
	.word	0x90C30002	# lbu         $v1, 0x2($a2)
	.word	0x00000000	# nop
	.word	0xA2030006	# sb          $v1, 0x6($s0)
	.word	0x90AF0000	# lbu         $t7, 0x0($a1)
	.word	0x00000000	# nop
	.word	0xA20F000C	# sb          $t7, 0xC($s0)
	.word	0x90A20001	# lbu         $v0, 0x1($a1)
	.word	0x00000000	# nop
	.word	0xA202000D	# sb          $v0, 0xD($s0)
	.word	0x90A30002	# lbu         $v1, 0x2($a1)
	.word	0x00000000	# nop
	.word	0xA203000E	# sb          $v1, 0xE($s0)
	.word	0x90B80000	# lbu         $t8, 0x0($a1)
	.word	0x00000000	# nop
	.word	0xA2180014	# sb          $t8, 0x14($s0)
	.word	0x90A20001	# lbu         $v0, 0x1($a1)
	.word	0x00000000	# nop
	.word	0xA2020015	# sb          $v0, 0x15($s0)
	.word	0x90A30002	# lbu         $v1, 0x2($a1)
	.word	0x00000000	# nop
	.word	0xA2030016	# sb          $v1, 0x16($s0)
	.word	0x8FA4006C	# lw          $a0, 0x6C($sp)
	jal	rcos
	.word	0x00000000	# nop
	.word	0x8FB90078	# lw          $t9, 0x78($sp)
	.word	0x8FAA006C	# lw          $t2, 0x6C($sp)
	.word	0x03220019	# multu       $t9, $v0
	.word	0x8FAB0090	# lw          $t3, 0x90($sp)
	.word	0x00000000	# nop
	.word	0x014B2021	# addu        $a0, $t2, $t3
	.word	0xAFA40040	# sw          $a0, 0x40($sp)
	.word	0x00004012	# mflo        $t0
	.word	0x00084B03	# sra         $t1, $t0, 12
	jal	rcos
	.word	0xAFA90064	# sw          $t1, 0x64($sp)
	.word	0x8FAC0078	# lw          $t4, 0x78($sp)
	.word	0x8FA4006C	# lw          $a0, 0x6C($sp)
	.word	0x01820019	# multu       $t4, $v0
	.word	0x00006812	# mflo        $t5
	.word	0x000D7303	# sra         $t6, $t5, 12
	jal	rsin
	.word	0xAFAE005C	# sw          $t6, 0x5C($sp)
	.word	0x8FAF007C	# lw          $t7, 0x7C($sp)
	.word	0x0002C023	# negu        $t8, $v0
	.word	0x01F80019	# multu       $t7, $t8
	.word	0x8FA40040	# lw          $a0, 0x40($sp)
	.word	0x0000C812	# mflo        $t9
	.word	0x00194303	# sra         $t0, $t9, 12
	jal	rsin
	.word	0xAFA80060	# sw          $t0, 0x60($sp)
	.word	0x8FA30070	# lw          $v1, 0x70($sp)
	.word	0x8FA90080	# lw          $t1, 0x80($sp)
	.word	0x8FA40074	# lw          $a0, 0x74($sp)
	.word	0x00695021	# addu        $t2, $v1, $t1
	.word	0xA60A0008	# sh          $t2, 0x8($s0)
	.word	0x8FAB0084	# lw          $t3, 0x84($sp)
	.word	0x00025023	# negu        $t2, $v0
	.word	0x008B6021	# addu        $t4, $a0, $t3
	.word	0xA60C000A	# sh          $t4, 0xA($s0)
	.word	0x8FAD0064	# lw          $t5, 0x64($sp)
	.word	0x00000000	# nop
	.word	0x01A37021	# addu        $t6, $t5, $v1
	.word	0xA60E0010	# sh          $t6, 0x10($s0)
	.word	0x8FAF0060	# lw          $t7, 0x60($sp)
	.word	0x00000000	# nop
	.word	0x01E4C021	# addu        $t8, $t7, $a0
	.word	0xA6180012	# sh          $t8, 0x12($s0)
	.word	0x8FB9005C	# lw          $t9, 0x5C($sp)
	.word	0x00000000	# nop
	.word	0x03234021	# addu        $t0, $t9, $v1
	.word	0xA6080018	# sh          $t0, 0x18($s0)
	.word	0x8FA9007C	# lw          $t1, 0x7C($sp)
	.word	0x00000000	# nop
	.word	0x012A0019	# multu       $t1, $t2
	.word	0x00005812	# mflo        $t3
	.word	0x000B6303	# sra         $t4, $t3, 12
	.word	0x01846821	# addu        $t5, $t4, $a0
	.word	0xA60D001A	# sh          $t5, 0x1A($s0)
	.word	0x8FBF003C	# lw          $ra, 0x3C($sp)
	.word	0x8FB00038	# lw          $s0, 0x38($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0068	# addiu       $sp, $sp, 0x68
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.word	0x00000000	# nop
	.end	ring_make_slice
	.set	reorder
