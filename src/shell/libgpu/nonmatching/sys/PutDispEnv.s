/*
 * PutDispEnv: NON_MATCHING in src/shell/libgpu/sys.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	PutDispEnv 2
PutDispEnv:
	.frame	$sp, 0, $31
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE9294	# lw          $t6, -0x6D6C($t6)
	.word	0x27BDFFD0	# addiu       $sp, $sp, -0x30
	.word	0xAFBF0014	# sw          $ra, 0x14($sp)
	.word	0x00805021	# addu        $t2, $a0, $zero
	.word	0x11C0000D	# beqz        $t6, . + 4 + (0xD << 2)
	.word	0x3C050800	# lui         $a1, 0x800
	.word	0xAFA5002C	# sw          $a1, 0x2C($sp)
	.word	0x01402021	# addu        $a0, $t2, $zero
	jal	gpu_disp_start_x
	.word	0xAFAA0030	# sw          $t2, 0x30($sp)
	.word	0x8FAA0030	# lw          $t2, 0x30($sp)
	.word	0x8FA5002C	# lw          $a1, 0x2C($sp)
	.word	0x854F0002	# lh          $t7, 0x2($t2)
	.word	0x304B0FFF	# andi        $t3, $v0, 0xFFF
	.word	0x31F80FFF	# andi        $t8, $t7, 0xFFF
	.word	0x0018CB00	# sll         $t9, $t8, 12
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x032B1825	# or          $v1, $t9, $t3
	.word	0x854C0002	# lh          $t4, 0x2($t2)
	.word	0x854F0000	# lh          $t7, 0x0($t2)
	.word	0x318D01FF	# andi        $t5, $t4, 0x1FF
	.word	0x000D7280	# sll         $t6, $t5, 10
	.word	0x31F803FF	# andi        $t8, $t7, 0x3FF
	.word	0x01D81825	# or          $v1, $t6, $t8
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39928C	# lw          $t9, -0x6D74($t9)
	.word	0xAFA5002C	# sw          $a1, 0x2C($sp)
	.word	0xAFAA0030	# sw          $t2, 0x30($sp)
	.word	0x8F2B0010	# lw          $t3, 0x10($t9)
	.word	0x3C010500	# lui         $at, 0x500
	.word	0x0160F809	# jalr        $t3
	.word	0x00612025	# or          $a0, $v1, $at
	.word	0x8FAA0030	# lw          $t2, 0x30($sp)
	.word	0x8FA5002C	# lw          $a1, 0x2C($sp)
	.word	0x85470008	# lh          $a3, 0x8($t2)
	.word	0x8546000A	# lh          $a2, 0xA($t2)
	.word	0x00E00821	# addu        $at, $a3, $zero
	.word	0x00013880	# sll         $a3, $at, 2
	.word	0x8542000C	# lh          $v0, 0xC($t2)
	.word	0x00E13821	# addu        $a3, $a3, $at
	.word	0x00073840	# sll         $a3, $a3, 1
	.word	0x24E70260	# addiu       $a3, $a3, 0x260
	.word	0x10400003	# beqz        $v0, . + 4 + (0x3 << 2)
	.word	0x24C60010	# addiu       $a2, $a2, 0x10
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x24030100	# addiu       $v1, $zero, 0x100
	.word	0x00036080	# sll         $t4, $v1, 2
	.word	0x8542000E	# lh          $v0, 0xE($t2)
	.word	0x01836021	# addu        $t4, $t4, $v1
	.word	0x000C6040	# sll         $t4, $t4, 1
	.word	0x10400003	# beqz        $v0, . + 4 + (0x3 << 2)
	.word	0x00EC4821	# addu        $t1, $a3, $t4
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x240300F0	# addiu       $v1, $zero, 0xF0
	.word	0x28E101F4	# slti        $at, $a3, 0x1F4
	.word	0x10200003	# beqz        $at, . + 4 + (0x3 << 2)
	.word	0x00C34021	# addu        $t0, $a2, $v1
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x240701F4	# addiu       $a3, $zero, 0x1F4
	.word	0x28E10CDB	# slti        $at, $a3, 0xCDB
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x00E01821	# addu        $v1, $a3, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x24030CDA	# addiu       $v1, $zero, 0xCDA
	.word	0x00E01821	# addu        $v1, $a3, $zero
	.word	0x00603821	# addu        $a3, $v1, $zero
	.word	0x24E20050	# addiu       $v0, $a3, 0x50
	.word	0x0122082A	# slt         $at, $t1, $v0
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x29210CDB	# slti        $at, $t1, 0xCDB
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x00404821	# addu        $t1, $v0, $zero
	.word	0x29210CDB	# slti        $at, $t1, 0xCDB
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x01201821	# addu        $v1, $t1, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x24030CDA	# addiu       $v1, $zero, 0xCDA
	.word	0x01201821	# addu        $v1, $t1, $zero
	.word	0x00604821	# addu        $t1, $v1, $zero
	.word	0x04C10004	# bgez        $a2, . + 4 + (0x4 << 2)
	.word	0x28C10138	# slti        $at, $a2, 0x138
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x00003021	# addu        $a2, $zero, $zero
	.word	0x28C10138	# slti        $at, $a2, 0x138
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x00C01821	# addu        $v1, $a2, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x24030137	# addiu       $v1, $zero, 0x137
	.word	0x00C01821	# addu        $v1, $a2, $zero
	.word	0x00603021	# addu        $a2, $v1, $zero
	.word	0x0106082A	# slt         $at, $t0, $a2
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x29010138	# slti        $at, $t0, 0x138
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0x00C04021	# addu        $t0, $a2, $zero
	.word	0x29010138	# slti        $at, $t0, 0x138
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0x01001821	# addu        $v1, $t0, $zero
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x24030137	# addiu       $v1, $zero, 0x137
	.word	0x01001821	# addu        $v1, $t0, $zero
	.word	0x00604021	# addu        $t0, $v1, $zero
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8F39928C	# lw          $t9, -0x6D74($t9)
	.word	0x312D0FFF	# andi        $t5, $t1, 0xFFF
	.word	0xAFA5002C	# sw          $a1, 0x2C($sp)
	.word	0xAFA60020	# sw          $a2, 0x20($sp)
	.word	0xAFA8001C	# sw          $t0, 0x1C($sp)
	.word	0xAFAA0030	# sw          $t2, 0x30($sp)
	.word	0x8F2B0010	# lw          $t3, 0x10($t9)
	.word	0x000D7B00	# sll         $t7, $t5, 12
	.word	0x3C010600	# lui         $at, 0x600
	.word	0x01E17025	# or          $t6, $t7, $at
	.word	0x30F80FFF	# andi        $t8, $a3, 0xFFF
	.word	0x0160F809	# jalr        $t3
	.word	0x01D82025	# or          $a0, $t6, $t8
	.word	0x8FA8001C	# lw          $t0, 0x1C($sp)
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18928C	# lw          $t8, -0x6D74($t8)
	.word	0x8FA60020	# lw          $a2, 0x20($sp)
	.word	0x310C03FF	# andi        $t4, $t0, 0x3FF
	.word	0x8F190010	# lw          $t9, 0x10($t8)
	.word	0x000C6A80	# sll         $t5, $t4, 10
	.word	0x3C010700	# lui         $at, 0x700
	.word	0x8FA5002C	# lw          $a1, 0x2C($sp)
	.word	0x8FAA0030	# lw          $t2, 0x30($sp)
	.word	0x01A17825	# or          $t7, $t5, $at
	.word	0x30CE03FF	# andi        $t6, $a2, 0x3FF
	.word	0x0320F809	# jalr        $t9
	.word	0x01EE2025	# or          $a0, $t7, $t6
	.word	0x8FAA0030	# lw          $t2, 0x30($sp)
	.word	0x8FA5002C	# lw          $a1, 0x2C($sp)
	.word	0x91430012	# lbu         $v1, 0x12($t2)
	.word	0x24010001	# addiu       $at, $zero, 0x1
	.word	0x14610003	# bne         $v1, $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x3C050800	# lui         $a1, 0x800
	.word	0x34A50008	# ori         $a1, $a1, 0x8
	.word	0x914B0011	# lbu         $t3, 0x11($t2)
	.word	0x00000000	# nop
	.word	0x11600002	# beqz        $t3, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x34A50010	# ori         $a1, $a1, 0x10
	.word	0x914C0010	# lbu         $t4, 0x10($t2)
	.word	0x00000000	# nop
	.word	0x11800002	# beqz        $t4, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x34A50020	# ori         $a1, $a1, 0x20
	.word	0x3C0D8008	# lui         $t5, 0x8008
	.word	0x8DAD9298	# lw          $t5, -0x6D68($t5)
	.word	0x00000000	# nop
	.word	0x11A00002	# beqz        $t5, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x34A50080	# ori         $a1, $a1, 0x80
	.word	0x85420004	# lh          $v0, 0x4($t2)
	.word	0x00000000	# nop
	.word	0x28410119	# slti        $at, $v0, 0x119
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x28410161	# slti        $at, $v0, 0x161
	.word	0x10000011	# b           . + 4 + (0x11 << 2)
	.word	0x00000000	# nop
	.word	0x28410161	# slti        $at, $v0, 0x161
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x28410191	# slti        $at, $v0, 0x191
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0x34A50001	# ori         $a1, $a1, 0x1
	.word	0x28410191	# slti        $at, $v0, 0x191
	.word	0x10200004	# beqz        $at, . + 4 + (0x4 << 2)
	.word	0x28410231	# slti        $at, $v0, 0x231
	.word	0x10000007	# b           . + 4 + (0x7 << 2)
	.word	0x34A50040	# ori         $a1, $a1, 0x40
	.word	0x28410231	# slti        $at, $v0, 0x231
	.word	0x10200003	# beqz        $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x34A50002	# ori         $a1, $a1, 0x2
	.word	0x34A50003	# ori         $a1, $a1, 0x3
	.word	0x10600004	# beqz        $v1, . + 4 + (0x4 << 2)
	.word	0x24030100	# addiu       $v1, $zero, 0x100
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x24030120	# addiu       $v1, $zero, 0x120
	.word	0x24030100	# addiu       $v1, $zero, 0x100
	.word	0x854F0006	# lh          $t7, 0x6($t2)
	.word	0x00000000	# nop
	.word	0x006F082A	# slt         $at, $v1, $t7
	.word	0x14200003	# bnez        $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x34A50024	# ori         $a1, $a1, 0x24
	.word	0x3C0E8008	# lui         $t6, 0x8008
	.word	0x8DCE928C	# lw          $t6, -0x6D74($t6)
	.word	0xAFAA0030	# sw          $t2, 0x30($sp)
	.word	0x8DD80010	# lw          $t8, 0x10($t6)
	.word	0x00A02021	# addu        $a0, $a1, $zero
	.word	0x0300F809	# jalr        $t8
	.word	0x00000000	# nop
	.word	0x8FAA0030	# lw          $t2, 0x30($sp)
	.word	0x3C04800E	# lui         $a0, 0x800E
	.word	0x2484DEC0	# addiu       $a0, $a0, -0x2140
	.word	0x24060014	# addiu       $a2, $zero, 0x14
	jal	gpu_copy_bytes
	.word	0x01402821	# addu        $a1, $t2, $zero
	.word	0x8FAA0030	# lw          $t2, 0x30($sp)
	.word	0x8FBF0014	# lw          $ra, 0x14($sp)
	.word	0x27BD0030	# addiu       $sp, $sp, 0x30
	.word	0x03E00008	# jr          $ra
	.word	0x01401021	# addu        $v0, $t2, $zero
	.end	PutDispEnv
	.set	reorder
