/*
 * shell/sgfx/v40: the CD player sound scope's graphics (rsin/rcos, sprite pool, waveform drawing), built with the PsyQ SDK (GCC + ASPSX)
 * Data as code: the ROM's words (scph7000), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	func_8003EDA0
func_8003EDA0:
	.word	0x3C058009	/* lui         $a1, 0x8009 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE84	/* lw          $a0, -0x417C($a0) */
	.word	0x8CA5BE80	/* lw          $a1, -0x4180($a1) */
	.word	0x00000000	/* nop */
	.word	0x00A4102A	/* slt         $v0, $a1, $a0 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x00802825	/* move        $a1, $a0 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE88	/* lw          $v1, -0x4178($v1) */
	.word	0x00000000	/* nop */
	.word	0x00A3102A	/* slt         $v0, $a1, $v1 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x00602825	/* move        $a1, $v1 */
	.word	0x3C068009	/* lui         $a2, 0x8009 */
	.word	0x8CC6BE80	/* lw          $a2, -0x4180($a2) */
	.word	0x00000000	/* nop */
	.word	0x0086102A	/* slt         $v0, $a0, $a2 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x0066102A	/* slt         $v0, $v1, $a2 */
	.word	0x00803025	/* move        $a2, $a0 */
	.word	0x0066102A	/* slt         $v0, $v1, $a2 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x00603025	/* move        $a2, $v1 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC25BE8C	/* sw          $a1, -0x4174($at) */
	.word	0x10A00015	/* beqz        $a1, . + 4 + (0x15 << 2) */
	.word	0x00A61023	/* subu        $v0, $a1, $a2 */
	.word	0x00021200	/* sll         $v0, $v0, 8 */
	.word	0x0045001A	/* div         $zero, $v0, $a1 */
	.word	0x14A00002	/* bnez        $a1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x14A10004	/* bne         $a1, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14410002	/* bne         $v0, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0xAC22BE90	/* sw          $v0, -0x4170($at) */
	.word	0x28420100	/* slti        $v0, $v0, 0x100 */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0800FB9D	/* j           func_8003EE74 */
	.word	0xAC22BE90	/* sw          $v0, -0x4170($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC20BE90	/* sw          $zero, -0x4170($at) */
	.globl	func_8003EE74
func_8003EE74:
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE90	/* lw          $v0, -0x4170($v0) */
	.word	0x00000000	/* nop */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0800FC46	/* j           func_8003F118 */
	.word	0xAC20BE94	/* sw          $zero, -0x416C($at) */
	.word	0x3C088009	/* lui         $t0, 0x8009 */
	.word	0x8D08BE80	/* lw          $t0, -0x4180($t0) */
	.word	0x00000000	/* nop */
	.word	0x15050032	/* bne         $t0, $a1, . + 4 + (0x32 << 2) */
	.word	0x3C042AAA	/* lui         $a0, 0x2AAA */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE84	/* lw          $v0, -0x417C($v0) */
	.word	0x3484AAAB	/* ori         $a0, $a0, 0xAAAB */
	.word	0x00A21023	/* subu        $v0, $a1, $v0 */
	.word	0x00021200	/* sll         $v0, $v0, 8 */
	.word	0x00440018	/* mult        $v0, $a0 */
	.word	0x000217C3	/* sra         $v0, $v0, 31 */
	.word	0x00A61823	/* subu        $v1, $a1, $a2 */
	.word	0x00004810	/* mfhi        $t1 */
	.word	0x01221023	/* subu        $v0, $t1, $v0 */
	.word	0x00000000	/* nop */
	.word	0x0043001A	/* div         $zero, $v0, $v1 */
	.word	0x14600002	/* bnez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x14610004	/* bne         $v1, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14410002	/* bne         $v0, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE88	/* lw          $v0, -0x4178($v0) */
	.word	0x00000000	/* nop */
	.word	0x00A21023	/* subu        $v0, $a1, $v0 */
	.word	0x00021200	/* sll         $v0, $v0, 8 */
	.word	0x00003812	/* mflo        $a3 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00440018	/* mult        $v0, $a0 */
	.word	0x000217C3	/* sra         $v0, $v0, 31 */
	.word	0x00004810	/* mfhi        $t1 */
	.word	0x01221023	/* subu        $v0, $t1, $v0 */
	.word	0x00000000	/* nop */
	.word	0x0043001A	/* div         $zero, $v0, $v1 */
	.word	0x14600002	/* bnez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x14610004	/* bne         $v1, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14410002	/* bne         $v0, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0800FC3D	/* j           func_8003F0F4 */
	.word	0x00A71023	/* subu        $v0, $a1, $a3 */
	.word	0x3C078009	/* lui         $a3, 0x8009 */
	.word	0x8CE7BE84	/* lw          $a3, -0x417C($a3) */
	.word	0x00000000	/* nop */
	.word	0x14E5002F	/* bne         $a3, $a1, . + 4 + (0x2F << 2) */
	.word	0x3484AAAB	/* ori         $a0, $a0, 0xAAAB */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE88	/* lw          $v0, -0x4178($v0) */
	.word	0x00E61823	/* subu        $v1, $a3, $a2 */
	.word	0x00E21023	/* subu        $v0, $a3, $v0 */
	.word	0x00021200	/* sll         $v0, $v0, 8 */
	.word	0x00440018	/* mult        $v0, $a0 */
	.word	0x000217C3	/* sra         $v0, $v0, 31 */
	.word	0x00004810	/* mfhi        $t1 */
	.word	0x01221023	/* subu        $v0, $t1, $v0 */
	.word	0x00000000	/* nop */
	.word	0x0043001A	/* div         $zero, $v0, $v1 */
	.word	0x14600002	/* bnez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x14610004	/* bne         $v1, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14410002	/* bne         $v0, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x00E81023	/* subu        $v0, $a3, $t0 */
	.word	0x00021200	/* sll         $v0, $v0, 8 */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00440018	/* mult        $v0, $a0 */
	.word	0x000217C3	/* sra         $v0, $v0, 31 */
	.word	0x00004810	/* mfhi        $t1 */
	.word	0x01221023	/* subu        $v0, $t1, $v0 */
	.word	0x00000000	/* nop */
	.word	0x0043001A	/* div         $zero, $v0, $v1 */
	.word	0x14600002	/* bnez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x14610004	/* bne         $v1, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14410002	/* bne         $v0, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x24A2FFAB	/* addiu       $v0, $a1, -0x55 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0800FC3D	/* j           func_8003F0F4 */
	.word	0x00C21023	/* subu        $v0, $a2, $v0 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE88	/* lw          $v0, -0x4178($v0) */
	.word	0x00000000	/* nop */
	.word	0x1445002D	/* bne         $v0, $a1, . + 4 + (0x2D << 2) */
	.word	0x3C042AAA	/* lui         $a0, 0x2AAA */
	.word	0x00A81023	/* subu        $v0, $a1, $t0 */
	.word	0x00021200	/* sll         $v0, $v0, 8 */
	.word	0x3484AAAB	/* ori         $a0, $a0, 0xAAAB */
	.word	0x00440018	/* mult        $v0, $a0 */
	.word	0x000217C3	/* sra         $v0, $v0, 31 */
	.word	0x00A61823	/* subu        $v1, $a1, $a2 */
	.word	0x00004810	/* mfhi        $t1 */
	.word	0x01221023	/* subu        $v0, $t1, $v0 */
	.word	0x00000000	/* nop */
	.word	0x0043001A	/* div         $zero, $v0, $v1 */
	.word	0x14600002	/* bnez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x14610004	/* bne         $v1, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14410002	/* bne         $v0, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x00A71023	/* subu        $v0, $a1, $a3 */
	.word	0x00021200	/* sll         $v0, $v0, 8 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00440018	/* mult        $v0, $a0 */
	.word	0x000217C3	/* sra         $v0, $v0, 31 */
	.word	0x00004810	/* mfhi        $t1 */
	.word	0x01221023	/* subu        $v0, $t1, $v0 */
	.word	0x00000000	/* nop */
	.word	0x0043001A	/* div         $zero, $v0, $v1 */
	.word	0x14600002	/* bnez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x14610004	/* bne         $v1, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14410002	/* bne         $v0, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x00003812	/* mflo        $a3 */
	.word	0x00E61023	/* subu        $v0, $a3, $a2 */
	.word	0x244200AA	/* addiu       $v0, $v0, 0xAA */
	.globl	func_8003F0F4
func_8003F0F4:
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22BE94	/* sw          $v0, -0x416C($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE94	/* lw          $v0, -0x416C($v0) */
	.word	0x00000000	/* nop */
	.word	0x04410003	/* bgez        $v0, . + 4 + (0x3 << 2) */
	.word	0x24420100	/* addiu       $v0, $v0, 0x100 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22BE94	/* sw          $v0, -0x416C($at) */
	.globl	func_8003F118
func_8003F118:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_8003F120
func_8003F120:
	.word	0x3C078009	/* lui         $a3, 0x8009 */
	.word	0x8CE7BE90	/* lw          $a3, -0x4170($a3) */
	.word	0x00000000	/* nop */
	.word	0x14E0000A	/* bnez        $a3, . + 4 + (0xA << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE8C	/* lw          $v0, -0x4174($v0) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22BE88	/* sw          $v0, -0x4178($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22BE84	/* sw          $v0, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0800FD11	/* j           func_8003F444 */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE94	/* lw          $v0, -0x416C($v0) */
	.word	0x00000000	/* nop */
	.word	0x24440100	/* addiu       $a0, $v0, 0x100 */
	.word	0x04810002	/* bgez        $a0, . + 4 + (0x2 << 2) */
	.word	0x00802825	/* move        $a1, $a0 */
	.word	0x244501FF	/* addiu       $a1, $v0, 0x1FF */
	.word	0x00051203	/* sra         $v0, $a1, 8 */
	.word	0x00021200	/* sll         $v0, $v0, 8 */
	.word	0x3C032AAA	/* lui         $v1, 0x2AAA */
	.word	0x3463AAAB	/* ori         $v1, $v1, 0xAAAB */
	.word	0x00823023	/* subu        $a2, $a0, $v0 */
	.word	0x00C30018	/* mult        $a2, $v1 */
	.word	0x00071200	/* sll         $v0, $a3, 8 */
	.word	0x3C040001	/* lui         $a0, 0x1 */
	.word	0x00822023	/* subu        $a0, $a0, $v0 */
	.word	0x3C098009	/* lui         $t1, 0x8009 */
	.word	0x8D29BE8C	/* lw          $t1, -0x4174($t1) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00092C00	/* sll         $a1, $t1, 16 */
	.word	0xAC26BE94	/* sw          $a2, -0x416C($at) */
	.word	0x00006010	/* mfhi        $t4 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00830018	/* mult        $a0, $v1 */
	.word	0x000427C3	/* sra         $a0, $a0, 31 */
	.word	0x00005010	/* mfhi        $t2 */
	.word	0x01445023	/* subu        $t2, $t2, $a0 */
	.word	0x00000000	/* nop */
	.word	0x00A30018	/* mult        $a1, $v1 */
	.word	0x00061FC3	/* sra         $v1, $a2, 31 */
	.word	0x01831823	/* subu        $v1, $t4, $v1 */
	.word	0x00052FC3	/* sra         $a1, $a1, 31 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021840	/* sll         $v1, $v0, 1 */
	.word	0x2862002B	/* slti        $v0, $v1, 0x2B */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x01054023	/* subu        $t0, $t0, $a1 */
	.word	0x00000000	/* nop */
	.word	0x012A0018	/* mult        $t1, $t2 */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x1040000A	/* beqz        $v0, . + 4 + (0xA << 2) */
	.word	0x00E60018	/* mult        $a3, $a2 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x01421021	/* addu        $v0, $t2, $v0 */
	.word	0x00000000	/* nop */
	.word	0x01220018	/* mult        $t1, $v0 */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0800FCCF	/* j           func_8003F33C */
	.word	0x01001825	/* move        $v1, $t0 */
	.word	0x28620056	/* slti        $v0, $v1, 0x56 */
	.word	0x1040000C	/* beqz        $v0, . + 4 + (0xC << 2) */
	.word	0x24C2FFD6	/* addiu       $v0, $a2, -0x2A */
	.word	0x00E20018	/* mult        $a3, $v0 */
	.word	0x24022AAA	/* addiu       $v0, $zero, 0x2AAA */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x00000000	/* nop */
	.word	0x01220018	/* mult        $t1, $v0 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0800FCCF	/* j           func_8003F33C */
	.word	0x01002025	/* move        $a0, $t0 */
	.word	0x28620081	/* slti        $v0, $v1, 0x81 */
	.word	0x10400009	/* beqz        $v0, . + 4 + (0x9 << 2) */
	.word	0x24C2FFAB	/* addiu       $v0, $a2, -0x55 */
	.word	0x00E20018	/* mult        $a3, $v0 */
	.word	0x00A01825	/* move        $v1, $a1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x01421021	/* addu        $v0, $t2, $v0 */
	.word	0x00000000	/* nop */
	.word	0x01220018	/* mult        $t1, $v0 */
	.word	0x0800FCCC	/* j           func_8003F330 */
	.word	0x01002025	/* move        $a0, $t0 */
	.word	0x286200AB	/* slti        $v0, $v1, 0xAB */
	.word	0x1040000D	/* beqz        $v0, . + 4 + (0xD << 2) */
	.word	0x24C2FF80	/* addiu       $v0, $a2, -0x80 */
	.word	0x00E20018	/* mult        $a3, $v0 */
	.word	0x24022AAA	/* addiu       $v0, $zero, 0x2AAA */
	.word	0x00A01825	/* move        $v1, $a1 */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x00441023	/* subu        $v0, $v0, $a0 */
	.word	0x00000000	/* nop */
	.word	0x01220018	/* mult        $t1, $v0 */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0800FCCF	/* j           func_8003F33C */
	.word	0x01002825	/* move        $a1, $t0 */
	.word	0x286200D6	/* slti        $v0, $v1, 0xD6 */
	.word	0x1040000C	/* beqz        $v0, . + 4 + (0xC << 2) */
	.word	0x24C2FF56	/* addiu       $v0, $a2, -0xAA */
	.word	0x00E20018	/* mult        $a3, $v0 */
	.word	0x00A02025	/* move        $a0, $a1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x01421021	/* addu        $v0, $t2, $v0 */
	.word	0x00000000	/* nop */
	.word	0x01220018	/* mult        $t1, $v0 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0800FCCF	/* j           func_8003F33C */
	.word	0x01002825	/* move        $a1, $t0 */
	.word	0x24C2FF2B	/* addiu       $v0, $a2, -0xD5 */
	.word	0x00E20018	/* mult        $a3, $v0 */
	.word	0x24022AAA	/* addiu       $v0, $zero, 0x2AAA */
	.word	0x01001825	/* move        $v1, $t0 */
	.word	0x00A02025	/* move        $a0, $a1 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x00461023	/* subu        $v0, $v0, $a2 */
	.word	0x00000000	/* nop */
	.word	0x01220018	/* mult        $t1, $v0 */
	.globl	func_8003F330
func_8003F330:
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.globl	func_8003F33C
func_8003F33C:
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021840	/* sll         $v1, $v0, 1 */
	.word	0x04610004	/* bgez        $v1, . + 4 + (0x4 << 2) */
	.word	0x00033403	/* sra         $a2, $v1, 16 */
	.word	0x3402FFFF	/* ori         $v0, $zero, 0xFFFF */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00033403	/* sra         $a2, $v1, 16 */
	.word	0x00041040	/* sll         $v0, $a0, 1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC26BE80	/* sw          $a2, -0x4180($at) */
	.word	0x00021840	/* sll         $v1, $v0, 1 */
	.word	0x04610004	/* bgez        $v1, . + 4 + (0x4 << 2) */
	.word	0x00031403	/* sra         $v0, $v1, 16 */
	.word	0x3402FFFF	/* ori         $v0, $zero, 0xFFFF */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031403	/* sra         $v0, $v1, 16 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22BE84	/* sw          $v0, -0x417C($at) */
	.word	0x00051040	/* sll         $v0, $a1, 1 */
	.word	0x00451021	/* addu        $v0, $v0, $a1 */
	.word	0x00021840	/* sll         $v1, $v0, 1 */
	.word	0x04610004	/* bgez        $v1, . + 4 + (0x4 << 2) */
	.word	0x00031403	/* sra         $v0, $v1, 16 */
	.word	0x3402FFFF	/* ori         $v0, $zero, 0xFFFF */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031403	/* sra         $v0, $v1, 16 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22BE88	/* sw          $v0, -0x4178($at) */
	.word	0x28C20100	/* slti        $v0, $a2, 0x100 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0800FCF7	/* j           func_8003F3DC */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x04C10003	/* bgez        $a2, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC20BE80	/* sw          $zero, -0x4180($at) */
	.globl	func_8003F3DC
func_8003F3DC:
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0x00000000	/* nop */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0800FD04	/* j           func_8003F410 */
	.word	0xAC22BE84	/* sw          $v0, -0x417C($at) */
	.word	0x04610003	/* bgez        $v1, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC20BE84	/* sw          $zero, -0x417C($at) */
	.globl	func_8003F410
func_8003F410:
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE88	/* lw          $v1, -0x4178($v1) */
	.word	0x00000000	/* nop */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0800FD11	/* j           func_8003F444 */
	.word	0xAC22BE88	/* sw          $v0, -0x4178($at) */
	.word	0x04610003	/* bgez        $v1, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC20BE88	/* sw          $zero, -0x4178($at) */
	.globl	func_8003F444
func_8003F444:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.globl	func_8003F450
func_8003F450:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0xAFB40020	/* sw          $s4, 0x20($sp) */
	.word	0xAFB50024	/* sw          $s5, 0x24($sp) */
	.word	0xAFB60028	/* sw          $s6, 0x28($sp) */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0xAFB3001C	/* sw          $s3, 0x1C($sp) */
	.word	0x8FB40048	/* lw          $s4, 0x48($sp) */
	.word	0x8FB10044	/* lw          $s1, 0x44($sp) */
	.word	0x8FB00040	/* lw          $s0, 0x40($sp) */
	.word	0x00E09825	/* move        $s3, $a3 */
	.word	0x00C09025	/* move        $s2, $a2 */
	.word	0x00A0B025	/* move        $s6, $a1 */
	.word	0x0080A825	/* move        $s5, $a0 */
	.word	0xAFBF002C	/* sw          $ra, 0x2C($sp) */
	.word	0x0C010079	/* jal         func_800401E4 */
	.word	0x24040001	/* addiu       $a0, $zero, 0x1 */
	.word	0x00001825	/* move        $v1, $zero */
	.word	0xAE200000	/* sw          $zero, 0x0($s1) */
	.word	0xAE000000	/* sw          $zero, 0x0($s0) */
	.word	0xAE600000	/* sw          $zero, 0x0($s3) */
	.word	0x24630001	/* addiu       $v1, $v1, 0x1 */
	.word	0x28620040	/* slti        $v0, $v1, 0x40 */
	.word	0xAE400000	/* sw          $zero, 0x0($s2) */
	.word	0x26520004	/* addiu       $s2, $s2, 0x4 */
	.word	0x26730004	/* addiu       $s3, $s3, 0x4 */
	.word	0x26100004	/* addiu       $s0, $s0, 0x4 */
	.word	0x1440FFF6	/* bnez        $v0, . + 4 + (-0xA << 2) */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x2442615E	/* addiu       $v0, $v0, 0x615E */
	.word	0x240300FF	/* addiu       $v1, $zero, 0xFF */
	.word	0xA4400000	/* sh          $zero, 0x0($v0) */
	.word	0x2463FFFF	/* addiu       $v1, $v1, -0x1 */
	.word	0x0461FFFD	/* bgez        $v1, . + 4 + (-0x3 << 2) */
	.word	0x2442FFFE	/* addiu       $v0, $v0, -0x2 */
	.word	0x1280000E	/* beqz        $s4, . + 4 + (0xE << 2) */
	.word	0x00000000	/* nop */
	.word	0x00001825	/* move        $v1, $zero */
	.word	0x00032080	/* sll         $a0, $v1, 2 */
	.word	0x24630001	/* addiu       $v1, $v1, 0x1 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00942021	/* addu        $a0, $a0, $s4 */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.word	0x28620040	/* slti        $v0, $v1, 0x40 */
	.word	0x1440FFF6	/* bnez        $v0, . + 4 + (-0xA << 2) */
	.word	0x00032080	/* sll         $a0, $v1, 2 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC356160	/* sw          $s5, 0x6160($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0xAC366164	/* sw          $s6, 0x6164($at) */
	.word	0x8FB60028	/* lw          $s6, 0x28($sp) */
	.word	0x8FB50024	/* lw          $s5, 0x24($sp) */
	.word	0x8FB40020	/* lw          $s4, 0x20($sp) */
	.word	0x8FB3001C	/* lw          $s3, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_8003F558
func_8003F558:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0x00C09825	/* move        $s3, $a2 */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0x00A09025	/* move        $s2, $a1 */
	.word	0x3C068015	/* lui         $a2, 0x8015 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x8FB40044	/* lw          $s4, 0x44($sp) */
	.word	0x2484F100	/* addiu       $a0, $a0, -0xF00 */
	.word	0x24C6F900	/* addiu       $a2, $a2, -0x700 */
	.word	0x240500FF	/* addiu       $a1, $zero, 0xFF */
	.word	0xAFBF002C	/* sw          $ra, 0x2C($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x2407FFFF	/* addiu       $a3, $zero, -0x1 */
	.word	0x8CC30000	/* lw          $v1, 0x0($a2) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x24C60004	/* addiu       $a2, $a2, 0x4 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.word	0x24A5FFFF	/* addiu       $a1, $a1, -0x1 */
	.word	0x14A7FFF8	/* bne         $a1, $a3, . + 4 + (-0x8 << 2) */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x3C118015	/* lui         $s1, 0x8015 */
	.word	0x26310100	/* addiu       $s1, $s1, 0x100 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C108015	/* lui         $s0, 0x8015 */
	.word	0x26100500	/* addiu       $s0, $s0, 0x500 */
	.word	0x24A55F60	/* addiu       $a1, $a1, 0x5F60 */
	.word	0x2484F100	/* addiu       $a0, $a0, -0xF00 */
	.word	0x02203025	/* move        $a2, $s1 */
	.word	0x0C00FDEC	/* jal         func_8003F7B0 */
	.word	0x02003825	/* move        $a3, $s0 */
	.word	0xAFB40010	/* sw          $s4, 0x10($sp) */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x02002825	/* move        $a1, $s0 */
	.word	0x02403025	/* move        $a2, $s2 */
	.word	0x0C00FF04	/* jal         func_8003FC10 */
	.word	0x02603825	/* move        $a3, $s3 */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_8003F620
func_8003F620:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0x00C09825	/* move        $s3, $a2 */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0x00A09025	/* move        $s2, $a1 */
	.word	0x3C068015	/* lui         $a2, 0x8015 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x8FB40044	/* lw          $s4, 0x44($sp) */
	.word	0x2484F100	/* addiu       $a0, $a0, -0xF00 */
	.word	0x24C6F900	/* addiu       $a2, $a2, -0x700 */
	.word	0x240500FF	/* addiu       $a1, $zero, 0xFF */
	.word	0xAFBF002C	/* sw          $ra, 0x2C($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x2407FFFF	/* addiu       $a3, $zero, -0x1 */
	.word	0x8CC30000	/* lw          $v1, 0x0($a2) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x24C60004	/* addiu       $a2, $a2, 0x4 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.word	0x24A5FFFF	/* addiu       $a1, $a1, -0x1 */
	.word	0x14A7FFF8	/* bne         $a1, $a3, . + 4 + (-0x8 << 2) */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x3C118015	/* lui         $s1, 0x8015 */
	.word	0x26310100	/* addiu       $s1, $s1, 0x100 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C108015	/* lui         $s0, 0x8015 */
	.word	0x26100500	/* addiu       $s0, $s0, 0x500 */
	.word	0x24A55F60	/* addiu       $a1, $a1, 0x5F60 */
	.word	0x2484F100	/* addiu       $a0, $a0, -0xF00 */
	.word	0x02203025	/* move        $a2, $s1 */
	.word	0x0C00FDEC	/* jal         func_8003F7B0 */
	.word	0x02003825	/* move        $a3, $s0 */
	.word	0xAFB40010	/* sw          $s4, 0x10($sp) */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x02002825	/* move        $a1, $s0 */
	.word	0x02403025	/* move        $a2, $s2 */
	.word	0x0C00FE6A	/* jal         func_8003F9A8 */
	.word	0x02603825	/* move        $a3, $s3 */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_8003F6E8
func_8003F6E8:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0x00C09825	/* move        $s3, $a2 */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0x00A09025	/* move        $s2, $a1 */
	.word	0x3C068015	/* lui         $a2, 0x8015 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x8FB40044	/* lw          $s4, 0x44($sp) */
	.word	0x2484F100	/* addiu       $a0, $a0, -0xF00 */
	.word	0x24C6F900	/* addiu       $a2, $a2, -0x700 */
	.word	0x240500FF	/* addiu       $a1, $zero, 0xFF */
	.word	0xAFBF002C	/* sw          $ra, 0x2C($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x2407FFFF	/* addiu       $a3, $zero, -0x1 */
	.word	0x8CC30000	/* lw          $v1, 0x0($a2) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x24C60004	/* addiu       $a2, $a2, 0x4 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.word	0x24A5FFFF	/* addiu       $a1, $a1, -0x1 */
	.word	0x14A7FFF8	/* bne         $a1, $a3, . + 4 + (-0x8 << 2) */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x3C118015	/* lui         $s1, 0x8015 */
	.word	0x26310100	/* addiu       $s1, $s1, 0x100 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C108015	/* lui         $s0, 0x8015 */
	.word	0x26100500	/* addiu       $s0, $s0, 0x500 */
	.word	0x24A55F60	/* addiu       $a1, $a1, 0x5F60 */
	.word	0x2484F100	/* addiu       $a0, $a0, -0xF00 */
	.word	0x02203025	/* move        $a2, $s1 */
	.word	0x0C00FDEC	/* jal         func_8003F7B0 */
	.word	0x02003825	/* move        $a3, $s0 */
	.word	0xAFB40010	/* sw          $s4, 0x10($sp) */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x02002825	/* move        $a1, $s0 */
	.word	0x02403025	/* move        $a2, $s2 */
	.word	0x0C00FEB6	/* jal         func_8003FAD8 */
	.word	0x02603825	/* move        $a3, $s3 */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_8003F7B0
func_8003F7B0:
	.word	0x27BDFFC0	/* addiu       $sp, $sp, -0x40 */
	.word	0xAFB20028	/* sw          $s2, 0x28($sp) */
	.word	0x00C09025	/* move        $s2, $a2 */
	.word	0xAFB10024	/* sw          $s1, 0x24($sp) */
	.word	0x00E08825	/* move        $s1, $a3 */
	.word	0x02203025	/* move        $a2, $s1 */
	.word	0x02401825	/* move        $v1, $s2 */
	.word	0xAFBF0038	/* sw          $ra, 0x38($sp) */
	.word	0xAFB50034	/* sw          $s5, 0x34($sp) */
	.word	0xAFB40030	/* sw          $s4, 0x30($sp) */
	.word	0xAFB3002C	/* sw          $s3, 0x2C($sp) */
	.word	0xAFB00020	/* sw          $s0, 0x20($sp) */
	.word	0x00007825	/* move        $t7, $zero */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x25EF0001	/* addiu       $t7, $t7, 0x1 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x84A20000	/* lh          $v0, 0x0($a1) */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0xACC20000	/* sw          $v0, 0x0($a2) */
	.word	0x29E20100	/* slti        $v0, $t7, 0x100 */
	.word	0x24A50002	/* addiu       $a1, $a1, 0x2 */
	.word	0x24630004	/* addiu       $v1, $v1, 0x4 */
	.word	0x1440FFF6	/* bnez        $v0, . + 4 + (-0xA << 2) */
	.word	0x24C60004	/* addiu       $a2, $a2, 0x4 */
	.word	0x3C14800B	/* lui         $s4, 0x800B */
	.word	0x3C13800B	/* lui         $s3, 0x800B */
	.word	0x26736568	/* addiu       $s3, $s3, 0x6568 */
	.word	0x26946168	/* addiu       $s4, $s4, 0x6168 */
	.word	0x24100001	/* addiu       $s0, $zero, 0x1 */
	.word	0x240E0100	/* addiu       $t6, $zero, 0x100 */
	.word	0x00007825	/* move        $t7, $zero */
	.word	0x000E7043	/* sra         $t6, $t6, 1 */
	.word	0x0000C825	/* move        $t9, $zero */
	.word	0x1A00003B	/* blez        $s0, . + 4 + (0x3B << 2) */
	.word	0x0000C025	/* move        $t8, $zero */
	.word	0x19C00033	/* blez        $t6, . + 4 + (0x33 << 2) */
	.word	0x00005825	/* move        $t3, $zero */
	.word	0x02806825	/* move        $t5, $s4 */
	.word	0x02606025	/* move        $t4, $s3 */
	.word	0x032B2021	/* addu        $a0, $t9, $t3 */
	.word	0x00041880	/* sll         $v1, $a0, 2 */
	.word	0x008E2021	/* addu        $a0, $a0, $t6 */
	.word	0x00042080	/* sll         $a0, $a0, 2 */
	.word	0x00925021	/* addu        $t2, $a0, $s2 */
	.word	0x00724821	/* addu        $t1, $v1, $s2 */
	.word	0x8D260000	/* lw          $a2, 0x0($t1) */
	.word	0x8D450000	/* lw          $a1, 0x0($t2) */
	.word	0x00711821	/* addu        $v1, $v1, $s1 */
	.word	0x00912021	/* addu        $a0, $a0, $s1 */
	.word	0x8C880000	/* lw          $t0, 0x0($a0) */
	.word	0x8C670000	/* lw          $a3, 0x0($v1) */
	.word	0x00C51021	/* addu        $v0, $a2, $a1 */
	.word	0xAD220000	/* sw          $v0, 0x0($t1) */
	.word	0x00E81021	/* addu        $v0, $a3, $t0 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x00C53023	/* subu        $a2, $a2, $a1 */
	.word	0x00C20018	/* mult        $a2, $v0 */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x00E83823	/* subu        $a3, $a3, $t0 */
	.word	0x256B0001	/* addiu       $t3, $t3, 0x1 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00E20018	/* mult        $a3, $v0 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00621023	/* subu        $v0, $v1, $v0 */
	.word	0x00021303	/* sra         $v0, $v0, 12 */
	.word	0xAD420000	/* sw          $v0, 0x0($t2) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x00000000	/* nop */
	.word	0x00C20018	/* mult        $a2, $v0 */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00E20018	/* mult        $a3, $v0 */
	.word	0x00101080	/* sll         $v0, $s0, 2 */
	.word	0x01A26821	/* addu        $t5, $t5, $v0 */
	.word	0x01826021	/* addu        $t4, $t4, $v0 */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00681021	/* addu        $v0, $v1, $t0 */
	.word	0x00021303	/* sra         $v0, $v0, 12 */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.word	0x016E102A	/* slt         $v0, $t3, $t6 */
	.word	0x1440FFD2	/* bnez        $v0, . + 4 + (-0x2E << 2) */
	.word	0x032B2021	/* addu        $a0, $t9, $t3 */
	.word	0x000E1040	/* sll         $v0, $t6, 1 */
	.word	0x0322C821	/* addu        $t9, $t9, $v0 */
	.word	0x27180001	/* addiu       $t8, $t8, 0x1 */
	.word	0x0310102A	/* slt         $v0, $t8, $s0 */
	.word	0x1440FFC7	/* bnez        $v0, . + 4 + (-0x39 << 2) */
	.word	0x00000000	/* nop */
	.word	0x25EF0001	/* addiu       $t7, $t7, 0x1 */
	.word	0x29E20008	/* slti        $v0, $t7, 0x8 */
	.word	0x1440FFBF	/* bnez        $v0, . + 4 + (-0x41 << 2) */
	.word	0x00108040	/* sll         $s0, $s0, 1 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C0100BB	/* jal         func_800402EC */
	.word	0x24050100	/* addiu       $a1, $zero, 0x100 */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x0C0100BB	/* jal         func_800402EC */
	.word	0x24050100	/* addiu       $a1, $zero, 0x100 */
	.word	0x00007825	/* move        $t7, $zero */
	.word	0x02203825	/* move        $a3, $s1 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x25EF0001	/* addiu       $t7, $t7, 0x1 */
	.word	0x000211C3	/* sra         $v0, $v0, 7 */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.word	0x8CE20000	/* lw          $v0, 0x0($a3) */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x000211C3	/* sra         $v0, $v0, 7 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0x29E20100	/* slti        $v0, $t7, 0x100 */
	.word	0x1440FFF6	/* bnez        $v0, . + 4 + (-0xA << 2) */
	.word	0x24E70004	/* addiu       $a3, $a3, 0x4 */
	.word	0x8FBF0038	/* lw          $ra, 0x38($sp) */
	.word	0x8FB50034	/* lw          $s5, 0x34($sp) */
	.word	0x8FB40030	/* lw          $s4, 0x30($sp) */
	.word	0x8FB3002C	/* lw          $s3, 0x2C($sp) */
	.word	0x8FB20028	/* lw          $s2, 0x28($sp) */
	.word	0x8FB10024	/* lw          $s1, 0x24($sp) */
	.word	0x8FB00020	/* lw          $s0, 0x20($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0040	/* addiu       $sp, $sp, 0x40 */
	.globl	func_8003F9A8
func_8003F9A8:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0xAFB60028	/* sw          $s6, 0x28($sp) */
	.word	0xAFB40020	/* sw          $s4, 0x20($sp) */
	.word	0x3C1651EB	/* lui         $s6, 0x51EB */
	.word	0xAFB50024	/* sw          $s5, 0x24($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0xAFB3001C	/* sw          $s3, 0x1C($sp) */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0x8FB40040	/* lw          $s4, 0x40($sp) */
	.word	0x00809025	/* move        $s2, $a0 */
	.word	0x00A09825	/* move        $s3, $a1 */
	.word	0x00E08025	/* move        $s0, $a3 */
	.word	0x00C08825	/* move        $s1, $a2 */
	.word	0x0000A825	/* move        $s5, $zero */
	.word	0x36D6851F	/* ori         $s6, $s6, 0x851F */
	.word	0xAFBF002C	/* sw          $ra, 0x2C($sp) */
	.word	0x8E420000	/* lw          $v0, 0x0($s2) */
	.word	0x00000000	/* nop */
	.word	0x00420018	/* mult        $v0, $v0 */
	.word	0x8E620000	/* lw          $v0, 0x0($s3) */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00420018	/* mult        $v0, $v0 */
	.word	0x00004812	/* mflo        $t1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00692021	/* addu        $a0, $v1, $t1 */
	.word	0x8E830000	/* lw          $v1, 0x0($s4) */
	.word	0x000222C3	/* sra         $a0, $v0, 11 */
	.word	0x00830018	/* mult        $a0, $v1 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x000321C2	/* srl         $a0, $v1, 7 */
	.word	0x2C820400	/* sltiu       $v0, $a0, 0x400 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240403FF	/* addiu       $a0, $zero, 0x3FF */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021900	/* sll         $v1, $v0, 4 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00560018	/* mult        $v0, $s6 */
	.word	0x000217C3	/* sra         $v0, $v0, 31 */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x00081943	/* sra         $v1, $t0, 5 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x0064102B	/* sltu        $v0, $v1, $a0 */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0xAE040000	/* sw          $a0, 0x0($s0) */
	.word	0x0800FEA4	/* j           func_8003FA90 */
	.word	0xAE240000	/* sw          $a0, 0x0($s1) */
	.word	0xAE030000	/* sw          $v1, 0x0($s0) */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.globl	func_8003FA90
func_8003FA90:
	.word	0x26B50001	/* addiu       $s5, $s5, 0x1 */
	.word	0x2AA20040	/* slti        $v0, $s5, 0x40 */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x26100004	/* addiu       $s0, $s0, 0x4 */
	.word	0x26940004	/* addiu       $s4, $s4, 0x4 */
	.word	0x26730004	/* addiu       $s3, $s3, 0x4 */
	.word	0x1440FFD0	/* bnez        $v0, . + 4 + (-0x30 << 2) */
	.word	0x26520004	/* addiu       $s2, $s2, 0x4 */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0x8FB60028	/* lw          $s6, 0x28($sp) */
	.word	0x8FB50024	/* lw          $s5, 0x24($sp) */
	.word	0x8FB40020	/* lw          $s4, 0x20($sp) */
	.word	0x8FB3001C	/* lw          $s3, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_8003FAD8
func_8003FAD8:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0xAFB60028	/* sw          $s6, 0x28($sp) */
	.word	0xAFB40020	/* sw          $s4, 0x20($sp) */
	.word	0x3C1651EB	/* lui         $s6, 0x51EB */
	.word	0xAFB50024	/* sw          $s5, 0x24($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0xAFB3001C	/* sw          $s3, 0x1C($sp) */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0x8FB40040	/* lw          $s4, 0x40($sp) */
	.word	0x00809025	/* move        $s2, $a0 */
	.word	0x00A09825	/* move        $s3, $a1 */
	.word	0x00E08025	/* move        $s0, $a3 */
	.word	0x00C08825	/* move        $s1, $a2 */
	.word	0x0000A825	/* move        $s5, $zero */
	.word	0x36D6851F	/* ori         $s6, $s6, 0x851F */
	.word	0xAFBF002C	/* sw          $ra, 0x2C($sp) */
	.word	0x8E420000	/* lw          $v0, 0x0($s2) */
	.word	0x00000000	/* nop */
	.word	0x00420018	/* mult        $v0, $v0 */
	.word	0x8E620000	/* lw          $v0, 0x0($s3) */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00420018	/* mult        $v0, $v0 */
	.word	0x00004812	/* mflo        $t1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00692021	/* addu        $a0, $v1, $t1 */
	.word	0x8E830000	/* lw          $v1, 0x0($s4) */
	.word	0x000222C3	/* sra         $a0, $v0, 11 */
	.word	0x00830018	/* mult        $a0, $v1 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x000321C2	/* srl         $a0, $v1, 7 */
	.word	0x2C820400	/* sltiu       $v0, $a0, 0x400 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240403FF	/* addiu       $a0, $zero, 0x3FF */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021900	/* sll         $v1, $v0, 4 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00560018	/* mult        $v0, $s6 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0x90248A70	/* lbu         $a0, -0x7590($at) */
	.word	0x000217C3	/* sra         $v0, $v0, 31 */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x00081943	/* sra         $v1, $t0, 5 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x0064102B	/* sltu        $v0, $v1, $a0 */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0xAE040000	/* sw          $a0, 0x0($s0) */
	.word	0x0800FEF2	/* j           func_8003FBC8 */
	.word	0xAE240000	/* sw          $a0, 0x0($s1) */
	.word	0xAE030000	/* sw          $v1, 0x0($s0) */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.globl	func_8003FBC8
func_8003FBC8:
	.word	0x26B50001	/* addiu       $s5, $s5, 0x1 */
	.word	0x2AA20040	/* slti        $v0, $s5, 0x40 */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x26100004	/* addiu       $s0, $s0, 0x4 */
	.word	0x26940004	/* addiu       $s4, $s4, 0x4 */
	.word	0x26730004	/* addiu       $s3, $s3, 0x4 */
	.word	0x1440FFCE	/* bnez        $v0, . + 4 + (-0x32 << 2) */
	.word	0x26520004	/* addiu       $s2, $s2, 0x4 */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0x8FB60028	/* lw          $s6, 0x28($sp) */
	.word	0x8FB50024	/* lw          $s5, 0x24($sp) */
	.word	0x8FB40020	/* lw          $s4, 0x20($sp) */
	.word	0x8FB3001C	/* lw          $s3, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_8003FC10
func_8003FC10:
	.word	0x27BDFF80	/* addiu       $sp, $sp, -0x80 */
	.word	0xAFBF007C	/* sw          $ra, 0x7C($sp) */
	.word	0xAFBE0078	/* sw          $fp, 0x78($sp) */
	.word	0xAFB70074	/* sw          $s7, 0x74($sp) */
	.word	0xAFB60070	/* sw          $s6, 0x70($sp) */
	.word	0xAFB5006C	/* sw          $s5, 0x6C($sp) */
	.word	0xAFB40068	/* sw          $s4, 0x68($sp) */
	.word	0xAFB30064	/* sw          $s3, 0x64($sp) */
	.word	0xAFB20060	/* sw          $s2, 0x60($sp) */
	.word	0xAFB1005C	/* sw          $s1, 0x5C($sp) */
	.word	0xAFB00058	/* sw          $s0, 0x58($sp) */
	.word	0xAFA40010	/* sw          $a0, 0x10($sp) */
	.word	0xAFA50018	/* sw          $a1, 0x18($sp) */
	.word	0xAFA60020	/* sw          $a2, 0x20($sp) */
	.word	0xAFA70028	/* sw          $a3, 0x28($sp) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x24080001	/* addiu       $t0, $zero, 0x1 */
	.word	0x00420018	/* mult        $v0, $v0 */
	.word	0x8CA20000	/* lw          $v0, 0x0($a1) */
	.word	0xAFA80030	/* sw          $t0, 0x30($sp) */
	.word	0x3C0851EB	/* lui         $t0, 0x51EB */
	.word	0x3508851F	/* ori         $t0, $t0, 0x851F */
	.word	0xAFA80050	/* sw          $t0, 0x50($sp) */
	.word	0x3C088008	/* lui         $t0, 0x8008 */
	.word	0x85088E70	/* lh          $t0, -0x7190($t0) */
	.word	0xAFA00048	/* sw          $zero, 0x48($sp) */
	.word	0xAFA00040	/* sw          $zero, 0x40($sp) */
	.word	0x24170001	/* addiu       $s7, $zero, 0x1 */
	.word	0x241E0064	/* addiu       $fp, $zero, 0x64 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0xAFA80038	/* sw          $t0, 0x38($sp) */
	.word	0x00000000	/* nop */
	.word	0x00420018	/* mult        $v0, $v0 */
	.word	0x00004812	/* mflo        $t1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00692021	/* addu        $a0, $v1, $t1 */
	.word	0x00409825	/* move        $s3, $v0 */
	.word	0x8FA80030	/* lw          $t0, 0x30($sp) */
	.word	0x3C168008	/* lui         $s6, 0x8008 */
	.word	0x00081040	/* sll         $v0, $t0, 1 */
	.word	0x02C2B021	/* addu        $s6, $s6, $v0 */
	.word	0x86D68E70	/* lh          $s6, -0x7190($s6) */
	.word	0x00000000	/* nop */
	.word	0x02DE102A	/* slt         $v0, $s6, $fp */
	.word	0x1040004D	/* beqz        $v0, . + 4 + (0x4D << 2) */
	.word	0x00171880	/* sll         $v1, $s7, 2 */
	.word	0x8FA80048	/* lw          $t0, 0x48($sp) */
	.word	0x00000000	/* nop */
	.word	0x00088080	/* sll         $s0, $t0, 2 */
	.word	0x8FA80010	/* lw          $t0, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x02088821	/* addu        $s1, $s0, $t0 */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x8FA80018	/* lw          $t0, 0x18($sp) */
	.word	0x00420018	/* mult        $v0, $v0 */
	.word	0x02088021	/* addu        $s0, $s0, $t0 */
	.word	0x8E020000	/* lw          $v0, 0x0($s0) */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00420018	/* mult        $v0, $v0 */
	.word	0x00004812	/* mflo        $t1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00692021	/* addu        $a0, $v1, $t1 */
	.word	0x8FA80010	/* lw          $t0, 0x10($sp) */
	.word	0x00172080	/* sll         $a0, $s7, 2 */
	.word	0x00881821	/* addu        $v1, $a0, $t0 */
	.word	0x8C630000	/* lw          $v1, 0x0($v1) */
	.word	0x8FA80018	/* lw          $t0, 0x18($sp) */
	.word	0x00630018	/* mult        $v1, $v1 */
	.word	0x00882021	/* addu        $a0, $a0, $t0 */
	.word	0x8C830000	/* lw          $v1, 0x0($a0) */
	.word	0x00409025	/* move        $s2, $v0 */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00630018	/* mult        $v1, $v1 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00A32021	/* addu        $a0, $a1, $v1 */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x00000000	/* nop */
	.word	0x00630018	/* mult        $v1, $v1 */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x00408025	/* move        $s0, $v0 */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00630018	/* mult        $v1, $v1 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00832021	/* addu        $a0, $a0, $v1 */
	.word	0x8FA80040	/* lw          $t0, 0x40($sp) */
	.word	0x02028023	/* subu        $s0, $s0, $v0 */
	.word	0x02C81023	/* subu        $v0, $s6, $t0 */
	.word	0x02020018	/* mult        $s0, $v0 */
	.word	0x8FA80050	/* lw          $t0, 0x50($sp) */
	.word	0x00008012	/* mflo        $s0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x02080018	/* mult        $s0, $t0 */
	.word	0x001087C3	/* sra         $s0, $s0, 31 */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x00081143	/* sra         $v0, $t0, 5 */
	.word	0x00501023	/* subu        $v0, $v0, $s0 */
	.word	0x8FA80038	/* lw          $t0, 0x38($sp) */
	.word	0x02429021	/* addu        $s2, $s2, $v0 */
	.word	0x02721821	/* addu        $v1, $s3, $s2 */
	.word	0x02C81023	/* subu        $v0, $s6, $t0 */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x02409825	/* move        $s3, $s2 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x000317C2	/* srl         $v0, $v1, 31 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0801002E	/* j           func_800400B8 */
	.word	0x0003A843	/* sra         $s5, $v1, 1 */
	.word	0x8FA80010	/* lw          $t0, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x00681021	/* addu        $v0, $v1, $t0 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x8FA80018	/* lw          $t0, 0x18($sp) */
	.word	0x00420018	/* mult        $v0, $v0 */
	.word	0x00681821	/* addu        $v1, $v1, $t0 */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00420018	/* mult        $v0, $v0 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00832021	/* addu        $a0, $a0, $v1 */
	.word	0x8FA80038	/* lw          $t0, 0x38($sp) */
	.word	0x02621021	/* addu        $v0, $s3, $v0 */
	.word	0x03C81823	/* subu        $v1, $fp, $t0 */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x03C04025	/* move        $t0, $fp */
	.word	0xAFBE0040	/* sw          $fp, 0x40($sp) */
	.word	0x251E0064	/* addiu       $fp, $t0, 0x64 */
	.word	0xAFB70048	/* sw          $s7, 0x48($sp) */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x0002A843	/* sra         $s5, $v0, 1 */
	.word	0x02DE102A	/* slt         $v0, $s6, $fp */
	.word	0x14400034	/* bnez        $v0, . + 4 + (0x34 << 2) */
	.word	0x26F70001	/* addiu       $s7, $s7, 0x1 */
	.word	0x8FA80010	/* lw          $t0, 0x10($sp) */
	.word	0x00171880	/* sll         $v1, $s7, 2 */
	.word	0x00681021	/* addu        $v0, $v1, $t0 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x8FA80018	/* lw          $t0, 0x18($sp) */
	.word	0x00420018	/* mult        $v0, $v0 */
	.word	0x00681821	/* addu        $v1, $v1, $t0 */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00420018	/* mult        $v0, $v0 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00832021	/* addu        $a0, $a0, $v1 */
	.word	0x8FA80048	/* lw          $t0, 0x48($sp) */
	.word	0x00409025	/* move        $s2, $v0 */
	.word	0x00082080	/* sll         $a0, $t0, 2 */
	.word	0x8FA80010	/* lw          $t0, 0x10($sp) */
	.word	0x02409825	/* move        $s3, $s2 */
	.word	0x00881821	/* addu        $v1, $a0, $t0 */
	.word	0x8C630000	/* lw          $v1, 0x0($v1) */
	.word	0x8FA80018	/* lw          $t0, 0x18($sp) */
	.word	0x00630018	/* mult        $v1, $v1 */
	.word	0x00882021	/* addu        $a0, $a0, $t0 */
	.word	0x8C830000	/* lw          $v1, 0x0($a0) */
	.word	0xAFB70048	/* sw          $s7, 0x48($sp) */
	.word	0xAFBE0040	/* sw          $fp, 0x40($sp) */
	.word	0x03C04025	/* move        $t0, $fp */
	.word	0x251E0064	/* addiu       $fp, $t0, 0x64 */
	.word	0x26F70001	/* addiu       $s7, $s7, 0x1 */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00630018	/* mult        $v1, $v1 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00A32021	/* addu        $a0, $a1, $v1 */
	.word	0x02621021	/* addu        $v0, $s3, $v0 */
	.word	0x00021840	/* sll         $v1, $v0, 1 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x000318C0	/* sll         $v1, $v1, 3 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031840	/* sll         $v1, $v1, 1 */
	.word	0x02DE102A	/* slt         $v0, $s6, $fp */
	.word	0x1040FFCE	/* beqz        $v0, . + 4 + (-0x32 << 2) */
	.word	0x02A3A821	/* addu        $s5, $s5, $v1 */
	.word	0x8FA80040	/* lw          $t0, 0x40($sp) */
	.word	0x00000000	/* nop */
	.word	0x0116102A	/* slt         $v0, $t0, $s6 */
	.word	0x10400055	/* beqz        $v0, . + 4 + (0x55 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FA80048	/* lw          $t0, 0x48($sp) */
	.word	0x00000000	/* nop */
	.word	0x00088880	/* sll         $s1, $t0, 2 */
	.word	0x8FA80010	/* lw          $t0, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x02289021	/* addu        $s2, $s1, $t0 */
	.word	0x8E420000	/* lw          $v0, 0x0($s2) */
	.word	0x8FA80018	/* lw          $t0, 0x18($sp) */
	.word	0x00420018	/* mult        $v0, $v0 */
	.word	0x02288821	/* addu        $s1, $s1, $t0 */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00420018	/* mult        $v0, $v0 */
	.word	0x00004812	/* mflo        $t1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00692021	/* addu        $a0, $v1, $t1 */
	.word	0x8FA80010	/* lw          $t0, 0x10($sp) */
	.word	0x00172080	/* sll         $a0, $s7, 2 */
	.word	0x00881821	/* addu        $v1, $a0, $t0 */
	.word	0x8C630000	/* lw          $v1, 0x0($v1) */
	.word	0x8FA80018	/* lw          $t0, 0x18($sp) */
	.word	0x00630018	/* mult        $v1, $v1 */
	.word	0x00882021	/* addu        $a0, $a0, $t0 */
	.word	0x8C830000	/* lw          $v1, 0x0($a0) */
	.word	0x0040A025	/* move        $s4, $v0 */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00630018	/* mult        $v1, $v1 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00A32021	/* addu        $a0, $a1, $v1 */
	.word	0x8E430000	/* lw          $v1, 0x0($s2) */
	.word	0x00408025	/* move        $s0, $v0 */
	.word	0x00630018	/* mult        $v1, $v1 */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00630018	/* mult        $v1, $v1 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00832021	/* addu        $a0, $a0, $v1 */
	.word	0x8FA80040	/* lw          $t0, 0x40($sp) */
	.word	0x02028023	/* subu        $s0, $s0, $v0 */
	.word	0x02C89823	/* subu        $s3, $s6, $t0 */
	.word	0x02130018	/* mult        $s0, $s3 */
	.word	0x8E420000	/* lw          $v0, 0x0($s2) */
	.word	0x8FA80050	/* lw          $t0, 0x50($sp) */
	.word	0x00008012	/* mflo        $s0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00420018	/* mult        $v0, $v0 */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00420018	/* mult        $v0, $v0 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00622021	/* addu        $a0, $v1, $v0 */
	.word	0x00000000	/* nop */
	.word	0x02080018	/* mult        $s0, $t0 */
	.word	0x001087C3	/* sra         $s0, $s0, 31 */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x00081143	/* sra         $v0, $t0, 5 */
	.word	0x00501023	/* subu        $v0, $v0, $s0 */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x02829021	/* addu        $s2, $s4, $v0 */
	.word	0x02421021	/* addu        $v0, $s2, $v0 */
	.word	0x00530018	/* mult        $v0, $s3 */
	.word	0x02409825	/* move        $s3, $s2 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0x02A2A821	/* addu        $s5, $s5, $v0 */
	.word	0x8FA80038	/* lw          $t0, 0x38($sp) */
	.word	0x00000000	/* nop */
	.globl	func_800400B8
func_800400B8:
	.word	0x02C81823	/* subu        $v1, $s6, $t0 */
	.word	0x02A3001A	/* div         $zero, $s5, $v1 */
	.word	0x8FA80030	/* lw          $t0, 0x30($sp) */
	.word	0x14600002	/* bnez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x14610004	/* bne         $v1, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x16A10002	/* bne         $s5, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x00083080	/* sll         $a2, $t0, 2 */
	.word	0x8FA80090	/* lw          $t0, 0x90($sp) */
	.word	0x00000000	/* nop */
	.word	0x00C81021	/* addu        $v0, $a2, $t0 */
	.word	0x8C42FFFC	/* lw          $v0, -0x4($v0) */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x000322C3	/* sra         $a0, $v1, 11 */
	.word	0x00000000	/* nop */
	.word	0x00820018	/* mult        $a0, $v0 */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x000821C2	/* srl         $a0, $t0, 7 */
	.word	0x2C820400	/* sltiu       $v0, $a0, 0x400 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0xAFB60038	/* sw          $s6, 0x38($sp) */
	.word	0x240403FF	/* addiu       $a0, $zero, 0x3FF */
	.word	0x8FA80028	/* lw          $t0, 0x28($sp) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x00C82821	/* addu        $a1, $a2, $t0 */
	.word	0x8CA3FFFC	/* lw          $v1, -0x4($a1) */
	.word	0x8FA80050	/* lw          $t0, 0x50($sp) */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021900	/* sll         $v1, $v0, 4 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00480018	/* mult        $v0, $t0 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0x90248A70	/* lbu         $a0, -0x7590($at) */
	.word	0x000217C3	/* sra         $v0, $v0, 31 */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x00081943	/* sra         $v1, $t0, 5 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x0064102B	/* sltu        $v0, $v1, $a0 */
	.word	0x10400007	/* beqz        $v0, . + 4 + (0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0xACA4FFFC	/* sw          $a0, -0x4($a1) */
	.word	0x8FA80020	/* lw          $t0, 0x20($sp) */
	.word	0x00000000	/* nop */
	.word	0x00C81021	/* addu        $v0, $a2, $t0 */
	.word	0x08010067	/* j           func_8004019C */
	.word	0xAC44FFFC	/* sw          $a0, -0x4($v0) */
	.word	0xACA3FFFC	/* sw          $v1, -0x4($a1) */
	.word	0x8FA80020	/* lw          $t0, 0x20($sp) */
	.word	0x00000000	/* nop */
	.word	0x00C81021	/* addu        $v0, $a2, $t0 */
	.word	0xAC43FFFC	/* sw          $v1, -0x4($v0) */
	.globl	func_8004019C
func_8004019C:
	.word	0x8FA80030	/* lw          $t0, 0x30($sp) */
	.word	0x00000000	/* nop */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0x2D020041	/* sltiu       $v0, $t0, 0x41 */
	.word	0x1440FEBF	/* bnez        $v0, . + 4 + (-0x141 << 2) */
	.word	0xAFA80030	/* sw          $t0, 0x30($sp) */
	.word	0x8FBF007C	/* lw          $ra, 0x7C($sp) */
	.word	0x8FBE0078	/* lw          $fp, 0x78($sp) */
	.word	0x8FB70074	/* lw          $s7, 0x74($sp) */
	.word	0x8FB60070	/* lw          $s6, 0x70($sp) */
	.word	0x8FB5006C	/* lw          $s5, 0x6C($sp) */
	.word	0x8FB40068	/* lw          $s4, 0x68($sp) */
	.word	0x8FB30064	/* lw          $s3, 0x64($sp) */
	.word	0x8FB20060	/* lw          $s2, 0x60($sp) */
	.word	0x8FB1005C	/* lw          $s1, 0x5C($sp) */
	.word	0x8FB00058	/* lw          $s0, 0x58($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0080	/* addiu       $sp, $sp, 0x80 */
	.globl	func_800401E4
func_800401E4:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0x3C06800B	/* lui         $a2, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E76168	/* addiu       $a3, $a3, 0x6168 */
	.word	0x24C66568	/* addiu       $a2, $a2, 0x6568 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x00802825	/* move        $a1, $a0 */
	.word	0x0C010086	/* jal         func_80040218 */
	.word	0x24040100	/* addiu       $a0, $zero, 0x100 */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_80040218
func_80040218:
	.word	0x27BDFFC8	/* addiu       $sp, $sp, -0x38 */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0xAFB60030	/* sw          $s6, 0x30($sp) */
	.word	0x2416F000	/* addiu       $s6, $zero, -0x1000 */
	.word	0x00809825	/* move        $s3, $a0 */
	.word	0xAFBF0034	/* sw          $ra, 0x34($sp) */
	.word	0xAFB5002C	/* sw          $s5, 0x2C($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0x04A10002	/* bgez        $a1, . + 4 + (0x2 << 2) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x24161000	/* addiu       $s6, $zero, 0x1000 */
	.word	0x1A60001D	/* blez        $s3, . + 4 + (0x1D << 2) */
	.word	0x00009025	/* move        $s2, $zero */
	.word	0x00E0A825	/* move        $s5, $a3 */
	.word	0x00C0A025	/* move        $s4, $a2 */
	.word	0x00008825	/* move        $s1, $zero */
	.word	0x0233001A	/* div         $zero, $s1, $s3 */
	.word	0x26520001	/* addiu       $s2, $s2, 0x1 */
	.word	0x16600002	/* bnez        $s3, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x16610004	/* bne         $s3, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x16210002	/* bne         $s1, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x02368821	/* addu        $s1, $s1, $s6 */
	.word	0x00008012	/* mflo        $s0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0167FA	/* jal         func_80059FE8 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x0C016842	/* jal         func_8005A108 */
	.word	0xAE820000	/* sw          $v0, 0x0($s4) */
	.word	0xAEA20000	/* sw          $v0, 0x0($s5) */
	.word	0x0253102A	/* slt         $v0, $s2, $s3 */
	.word	0x26B50004	/* addiu       $s5, $s5, 0x4 */
	.word	0x1440FFE8	/* bnez        $v0, . + 4 + (-0x18 << 2) */
	.word	0x26940004	/* addiu       $s4, $s4, 0x4 */
	.word	0x8FBF0034	/* lw          $ra, 0x34($sp) */
	.word	0x8FB60030	/* lw          $s6, 0x30($sp) */
	.word	0x8FB5002C	/* lw          $s5, 0x2C($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0038	/* addiu       $sp, $sp, 0x38 */
	.globl	func_800402EC
func_800402EC:
	.word	0x27BDFFF8	/* addiu       $sp, $sp, -0x8 */
	.word	0x18A00015	/* blez        $a1, . + 4 + (0x15 << 2) */
	.word	0x00004025	/* move        $t0, $zero */
	.word	0x3C09800B	/* lui         $t1, 0x800B */
	.word	0x25296968	/* addiu       $t1, $t1, 0x6968 */
	.word	0x240A0008	/* addiu       $t2, $zero, 0x8 */
	.word	0x01003825	/* move        $a3, $t0 */
	.word	0x31030001	/* andi        $v1, $t0, 0x1 */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0x00073843	/* sra         $a3, $a3, 1 */
	.word	0x30E20001	/* andi        $v0, $a3, 0x1 */
	.word	0x00031840	/* sll         $v1, $v1, 1 */
	.word	0x24C60001	/* addiu       $a2, $a2, 0x1 */
	.word	0x14CAFFFB	/* bne         $a2, $t2, . + 4 + (-0x5 << 2) */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0xAD220000	/* sw          $v0, 0x0($t1) */
	.word	0x0105102A	/* slt         $v0, $t0, $a1 */
	.word	0x1440FFF0	/* bnez        $v0, . + 4 + (-0x10 << 2) */
	.word	0x25290004	/* addiu       $t1, $t1, 0x4 */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E76968	/* addiu       $a3, $a3, 0x6968 */
	.word	0x04A10002	/* bgez        $a1, . + 4 + (0x2 << 2) */
	.word	0x00A01025	/* move        $v0, $a1 */
	.word	0x24A2001F	/* addiu       $v0, $a1, 0x1F */
	.word	0x00024143	/* sra         $t0, $v0, 5 */
	.word	0x2508FFFF	/* addiu       $t0, $t0, -0x1 */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x11020066	/* beq         $t0, $v0, . + 4 + (0x66 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2409FFFF	/* addiu       $t1, $zero, -0x1 */
	.word	0x24E6007C	/* addiu       $a2, $a3, 0x7C */
	.word	0x2483007C	/* addiu       $v1, $a0, 0x7C */
	.word	0x8CE20000	/* lw          $v0, 0x0($a3) */
	.word	0x24E70080	/* addiu       $a3, $a3, 0x80 */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.word	0x8CC2FF88	/* lw          $v0, -0x78($a2) */
	.word	0x2508FFFF	/* addiu       $t0, $t0, -0x1 */
	.word	0xAC62FF88	/* sw          $v0, -0x78($v1) */
	.word	0x8CC2FF8C	/* lw          $v0, -0x74($a2) */
	.word	0x24840080	/* addiu       $a0, $a0, 0x80 */
	.word	0xAC62FF8C	/* sw          $v0, -0x74($v1) */
	.word	0x8CC2FF90	/* lw          $v0, -0x70($a2) */
	.word	0x24C60080	/* addiu       $a2, $a2, 0x80 */
	.word	0xAC62FF90	/* sw          $v0, -0x70($v1) */
	.word	0x8CC2FF14	/* lw          $v0, -0xEC($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FF94	/* sw          $v0, -0x6C($v1) */
	.word	0x8CC2FF18	/* lw          $v0, -0xE8($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FF98	/* sw          $v0, -0x68($v1) */
	.word	0x8CC2FF1C	/* lw          $v0, -0xE4($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FF9C	/* sw          $v0, -0x64($v1) */
	.word	0x8CC2FF20	/* lw          $v0, -0xE0($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFA0	/* sw          $v0, -0x60($v1) */
	.word	0x8CC2FF24	/* lw          $v0, -0xDC($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFA4	/* sw          $v0, -0x5C($v1) */
	.word	0x8CC2FF28	/* lw          $v0, -0xD8($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFA8	/* sw          $v0, -0x58($v1) */
	.word	0x8CC2FF2C	/* lw          $v0, -0xD4($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFAC	/* sw          $v0, -0x54($v1) */
	.word	0x8CC2FF30	/* lw          $v0, -0xD0($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFB0	/* sw          $v0, -0x50($v1) */
	.word	0x8CC2FF34	/* lw          $v0, -0xCC($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFB4	/* sw          $v0, -0x4C($v1) */
	.word	0x8CC2FF38	/* lw          $v0, -0xC8($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFB8	/* sw          $v0, -0x48($v1) */
	.word	0x8CC2FF3C	/* lw          $v0, -0xC4($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFBC	/* sw          $v0, -0x44($v1) */
	.word	0x8CC2FF40	/* lw          $v0, -0xC0($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFC0	/* sw          $v0, -0x40($v1) */
	.word	0x8CC2FF44	/* lw          $v0, -0xBC($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFC4	/* sw          $v0, -0x3C($v1) */
	.word	0x8CC2FF48	/* lw          $v0, -0xB8($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFC8	/* sw          $v0, -0x38($v1) */
	.word	0x8CC2FF4C	/* lw          $v0, -0xB4($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFCC	/* sw          $v0, -0x34($v1) */
	.word	0x8CC2FF50	/* lw          $v0, -0xB0($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFD0	/* sw          $v0, -0x30($v1) */
	.word	0x8CC2FF54	/* lw          $v0, -0xAC($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFD4	/* sw          $v0, -0x2C($v1) */
	.word	0x8CC2FF58	/* lw          $v0, -0xA8($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFD8	/* sw          $v0, -0x28($v1) */
	.word	0x8CC2FF5C	/* lw          $v0, -0xA4($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFDC	/* sw          $v0, -0x24($v1) */
	.word	0x8CC2FF60	/* lw          $v0, -0xA0($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFE0	/* sw          $v0, -0x20($v1) */
	.word	0x8CC2FF64	/* lw          $v0, -0x9C($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFE4	/* sw          $v0, -0x1C($v1) */
	.word	0x8CC2FF68	/* lw          $v0, -0x98($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFE8	/* sw          $v0, -0x18($v1) */
	.word	0x8CC2FF6C	/* lw          $v0, -0x94($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFEC	/* sw          $v0, -0x14($v1) */
	.word	0x8CC2FF70	/* lw          $v0, -0x90($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFF0	/* sw          $v0, -0x10($v1) */
	.word	0x8CC2FF74	/* lw          $v0, -0x8C($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFF4	/* sw          $v0, -0xC($v1) */
	.word	0x8CC2FF78	/* lw          $v0, -0x88($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFF8	/* sw          $v0, -0x8($v1) */
	.word	0x8CC2FF7C	/* lw          $v0, -0x84($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC62FFFC	/* sw          $v0, -0x4($v1) */
	.word	0x8CC2FF80	/* lw          $v0, -0x80($a2) */
	.word	0x00000000	/* nop */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x1509FF9F	/* bne         $t0, $t1, . + 4 + (-0x61 << 2) */
	.word	0x24630080	/* addiu       $v1, $v1, 0x80 */
	.word	0x04A10002	/* bgez        $a1, . + 4 + (0x2 << 2) */
	.word	0x00A01025	/* move        $v0, $a1 */
	.word	0x24A2001F	/* addiu       $v0, $a1, 0x1F */
	.word	0x00024143	/* sra         $t0, $v0, 5 */
	.word	0x00081140	/* sll         $v0, $t0, 5 */
	.word	0x00A24023	/* subu        $t0, $a1, $v0 */
	.word	0x2508FFFF	/* addiu       $t0, $t0, -0x1 */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x11020007	/* beq         $t0, $v0, . + 4 + (0x7 << 2) */
	.word	0x2403FFFF	/* addiu       $v1, $zero, -0x1 */
	.word	0x8CE20000	/* lw          $v0, 0x0($a3) */
	.word	0x24E70004	/* addiu       $a3, $a3, 0x4 */
	.word	0x2508FFFF	/* addiu       $t0, $t0, -0x1 */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.word	0x1503FFFB	/* bne         $t0, $v1, . + 4 + (-0x5 << 2) */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0008	/* addiu       $sp, $sp, 0x8 */
	.word	0x00000000	/* nop */
	.globl	sgfx_start
sgfx_start:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24426F70	/* addiu       $v0, $v0, 0x6F70 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x24840900	/* addiu       $a0, $a0, 0x900 */
	.word	0x24427070	/* addiu       $v0, $v0, 0x7070 */
	.word	0x3C06800B	/* lui         $a2, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E76E70	/* addiu       $a3, $a3, 0x6E70 */
	.word	0x24C66D70	/* addiu       $a2, $a2, 0x6D70 */
	.word	0xAFA20014	/* sw          $v0, 0x14($sp) */
	.word	0x24850400	/* addiu       $a1, $a0, 0x400 */
	.word	0xAFBF0028	/* sw          $ra, 0x28($sp) */
	.word	0xAFB10024	/* sw          $s1, 0x24($sp) */
	.word	0xAFB00020	/* sw          $s0, 0x20($sp) */
	.word	0x0C00FD14	/* jal         func_8003F450 */
	.word	0xAFA00018	/* sw          $zero, 0x18($sp) */
	.word	0x0C01068F	/* jal         func_80041A3C */
	.word	0x00000000	/* nop */
	.word	0x0C017214	/* jal         func_8005C850 */
	.word	0x00000000	/* nop */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0x10430007	/* beq         $v0, $v1, . + 4 + (0x7 << 2) */
	.word	0x24070180	/* addiu       $a3, $zero, 0x180 */
	.word	0x0C017214	/* jal         func_8005C850 */
	.word	0x00000000	/* nop */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x14430002	/* bne         $v0, $v1, . + 4 + (0x2 << 2) */
	.word	0x24070060	/* addiu       $a3, $zero, 0x60 */
	.word	0x24070180	/* addiu       $a3, $zero, 0x180 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x3C100002	/* lui         $s0, 0x2 */
	.word	0x8C848F1C	/* lw          $a0, -0x70E4($a0) */
	.word	0x36108B34	/* ori         $s0, $s0, 0x8B34 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0xAFA00010	/* sw          $zero, 0x10($sp) */
	.word	0x0C0174AB	/* jal         func_8005D2AC */
	.word	0x00902021	/* addu        $a0, $a0, $s0 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F1C	/* lw          $v0, -0x70E4($v0) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00508021	/* addu        $s0, $v0, $s0 */
	.word	0x8E040000	/* lw          $a0, 0x0($s0) */
	.word	0x8E050004	/* lw          $a1, 0x4($s0) */
	.word	0x8E080008	/* lw          $t0, 0x8($s0) */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xAC241674	/* sw          $a0, 0x1674($at) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xAC251678	/* sw          $a1, 0x1678($at) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xAC28167C	/* sw          $t0, 0x167C($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F1C	/* lw          $v0, -0x70E4($v0) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x3C030002	/* lui         $v1, 0x2 */
	.word	0x34638680	/* ori         $v1, $v1, 0x8680 */
	.word	0xAC208F28	/* sw          $zero, -0x70D8($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00437821	/* addu        $t7, $v0, $v1 */
	.word	0x24030008	/* addiu       $v1, $zero, 0x8 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA0238683	/* sb          $v1, -0x797D($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x24030038	/* addiu       $v1, $zero, 0x38 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA0238687	/* sb          $v1, -0x7979($at) */
	.word	0x3C040003	/* lui         $a0, 0x3 */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x90848687	/* lbu         $a0, -0x7979($a0) */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA0208684	/* sb          $zero, -0x797C($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x24050020	/* addiu       $a1, $zero, 0x20 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA0258685	/* sb          $a1, -0x797B($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x240300FF	/* addiu       $v1, $zero, 0xFF */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA0238686	/* sb          $v1, -0x797A($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA020868C	/* sb          $zero, -0x7974($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA025868D	/* sb          $a1, -0x7973($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA023868E	/* sb          $v1, -0x7972($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA0208694	/* sb          $zero, -0x796C($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA0208695	/* sb          $zero, -0x796B($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA0208696	/* sb          $zero, -0x796A($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA020869C	/* sb          $zero, -0x7964($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA020869D	/* sb          $zero, -0x7963($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA020869E	/* sb          $zero, -0x7962($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x308400FD	/* andi        $a0, $a0, 0xFD */
	.word	0xA0248687	/* sb          $a0, -0x7979($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x3C0B8008	/* lui         $t3, 0x8008 */
	.word	0x8D6B8F1C	/* lw          $t3, -0x70E4($t3) */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA4208698	/* sh          $zero, -0x7968($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA4208688	/* sh          $zero, -0x7978($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x24030040	/* addiu       $v1, $zero, 0x40 */
	.word	0x3C070002	/* lui         $a3, 0x2 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA42386A0	/* sh          $v1, -0x7960($at) */
	.word	0x34E78B40	/* ori         $a3, $a3, 0x8B40 */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x3C060002	/* lui         $a2, 0x2 */
	.word	0x01674821	/* addu        $t1, $t3, $a3 */
	.word	0x34C688C0	/* ori         $a2, $a2, 0x88C0 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA4238690	/* sh          $v1, -0x7970($at) */
	.word	0x01263021	/* addu        $a2, $t1, $a2 */
	.word	0x01205025	/* move        $t2, $t1 */
	.word	0x01E04025	/* move        $t0, $t7 */
	.word	0x25EC0020	/* addiu       $t4, $t7, 0x20 */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x8D030004	/* lw          $v1, 0x4($t0) */
	.word	0x8D040008	/* lw          $a0, 0x8($t0) */
	.word	0x8D05000C	/* lw          $a1, 0xC($t0) */
	.word	0x25080010	/* addiu       $t0, $t0, 0x10 */
	.word	0xACC20000	/* sw          $v0, 0x0($a2) */
	.word	0xACC30004	/* sw          $v1, 0x4($a2) */
	.word	0xACC40008	/* sw          $a0, 0x8($a2) */
	.word	0xACC5000C	/* sw          $a1, 0xC($a2) */
	.word	0x150CFFF6	/* bne         $t0, $t4, . + 4 + (-0xA << 2) */
	.word	0x24C60010	/* addiu       $a2, $a2, 0x10 */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x00000000	/* nop */
	.word	0xACC20000	/* sw          $v0, 0x0($a2) */
	.word	0x3C020002	/* lui         $v0, 0x2 */
	.word	0x34428680	/* ori         $v0, $v0, 0x8680 */
	.word	0x01223821	/* addu        $a3, $t1, $v0 */
	.word	0x3C020002	/* lui         $v0, 0x2 */
	.word	0x344288C0	/* ori         $v0, $v0, 0x88C0 */
	.word	0x01423021	/* addu        $a2, $t2, $v0 */
	.word	0x24C80020	/* addiu       $t0, $a2, 0x20 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x8CC30004	/* lw          $v1, 0x4($a2) */
	.word	0x8CC40008	/* lw          $a0, 0x8($a2) */
	.word	0x8CC5000C	/* lw          $a1, 0xC($a2) */
	.word	0x24C60010	/* addiu       $a2, $a2, 0x10 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0xACE30004	/* sw          $v1, 0x4($a3) */
	.word	0xACE40008	/* sw          $a0, 0x8($a3) */
	.word	0xACE5000C	/* sw          $a1, 0xC($a3) */
	.word	0x14C8FFF6	/* bne         $a2, $t0, . + 4 + (-0xA << 2) */
	.word	0x24E70010	/* addiu       $a3, $a3, 0x10 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x00000000	/* nop */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0x3C020002	/* lui         $v0, 0x2 */
	.word	0x344288C0	/* ori         $v0, $v0, 0x88C0 */
	.word	0x01623821	/* addu        $a3, $t3, $v0 */
	.word	0x3C020002	/* lui         $v0, 0x2 */
	.word	0x34428680	/* ori         $v0, $v0, 0x8680 */
	.word	0x01223021	/* addu        $a2, $t1, $v0 */
	.word	0x24C80020	/* addiu       $t0, $a2, 0x20 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x8CC30004	/* lw          $v1, 0x4($a2) */
	.word	0x8CC40008	/* lw          $a0, 0x8($a2) */
	.word	0x8CC5000C	/* lw          $a1, 0xC($a2) */
	.word	0x24C60010	/* addiu       $a2, $a2, 0x10 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0xACE30004	/* sw          $v1, 0x4($a3) */
	.word	0xACE40008	/* sw          $a0, 0x8($a3) */
	.word	0xACE5000C	/* sw          $a1, 0xC($a3) */
	.word	0x14C8FFF6	/* bne         $a2, $t0, . + 4 + (-0xA << 2) */
	.word	0x24E70010	/* addiu       $a3, $a3, 0x10 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x3C190002	/* lui         $t9, 0x2 */
	.word	0x3C180002	/* lui         $t8, 0x2 */
	.word	0x3C110005	/* lui         $s1, 0x5 */
	.word	0x3C100005	/* lui         $s0, 0x5 */
	.word	0x36101400	/* ori         $s0, $s0, 0x1400 */
	.word	0x363111C0	/* ori         $s1, $s1, 0x11C0 */
	.word	0x371888C0	/* ori         $t8, $t8, 0x88C0 */
	.word	0x37398680	/* ori         $t9, $t9, 0x8680 */
	.word	0x240C0001	/* addiu       $t4, $zero, 0x1 */
	.word	0x25EE0020	/* addiu       $t6, $t7, 0x20 */
	.word	0x240B0048	/* addiu       $t3, $zero, 0x48 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F1C	/* lw          $v0, -0x70E4($v0) */
	.word	0x01E03825	/* move        $a3, $t7 */
	.word	0x01621021	/* addu        $v0, $t3, $v0 */
	.word	0x00504021	/* addu        $t0, $v0, $s0 */
	.word	0x01003025	/* move        $a2, $t0 */
	.word	0x00596821	/* addu        $t5, $v0, $t9 */
	.word	0x00585021	/* addu        $t2, $v0, $t8 */
	.word	0x00514821	/* addu        $t1, $v0, $s1 */
	.word	0x8CE20000	/* lw          $v0, 0x0($a3) */
	.word	0x8CE30004	/* lw          $v1, 0x4($a3) */
	.word	0x8CE40008	/* lw          $a0, 0x8($a3) */
	.word	0x8CE5000C	/* lw          $a1, 0xC($a3) */
	.word	0x24E70010	/* addiu       $a3, $a3, 0x10 */
	.word	0xACC20000	/* sw          $v0, 0x0($a2) */
	.word	0xACC30004	/* sw          $v1, 0x4($a2) */
	.word	0xACC40008	/* sw          $a0, 0x8($a2) */
	.word	0xACC5000C	/* sw          $a1, 0xC($a2) */
	.word	0x14EEFFF6	/* bne         $a3, $t6, . + 4 + (-0xA << 2) */
	.word	0x24C60010	/* addiu       $a2, $a2, 0x10 */
	.word	0x8CE20000	/* lw          $v0, 0x0($a3) */
	.word	0x01203825	/* move        $a3, $t1 */
	.word	0xACC20000	/* sw          $v0, 0x0($a2) */
	.word	0x01003025	/* move        $a2, $t0 */
	.word	0x24C80020	/* addiu       $t0, $a2, 0x20 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x8CC30004	/* lw          $v1, 0x4($a2) */
	.word	0x8CC40008	/* lw          $a0, 0x8($a2) */
	.word	0x8CC5000C	/* lw          $a1, 0xC($a2) */
	.word	0x24C60010	/* addiu       $a2, $a2, 0x10 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0xACE30004	/* sw          $v1, 0x4($a3) */
	.word	0xACE40008	/* sw          $a0, 0x8($a3) */
	.word	0xACE5000C	/* sw          $a1, 0xC($a3) */
	.word	0x14C8FFF6	/* bne         $a2, $t0, . + 4 + (-0xA << 2) */
	.word	0x24E70010	/* addiu       $a3, $a3, 0x10 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x01203025	/* move        $a2, $t1 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0x01403825	/* move        $a3, $t2 */
	.word	0x24C80020	/* addiu       $t0, $a2, 0x20 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x8CC30004	/* lw          $v1, 0x4($a2) */
	.word	0x8CC40008	/* lw          $a0, 0x8($a2) */
	.word	0x8CC5000C	/* lw          $a1, 0xC($a2) */
	.word	0x24C60010	/* addiu       $a2, $a2, 0x10 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0xACE30004	/* sw          $v1, 0x4($a3) */
	.word	0xACE40008	/* sw          $a0, 0x8($a3) */
	.word	0xACE5000C	/* sw          $a1, 0xC($a3) */
	.word	0x14C8FFF6	/* bne         $a2, $t0, . + 4 + (-0xA << 2) */
	.word	0x24E70010	/* addiu       $a3, $a3, 0x10 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x01403025	/* move        $a2, $t2 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0x01A03825	/* move        $a3, $t5 */
	.word	0x24C80020	/* addiu       $t0, $a2, 0x20 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x8CC30004	/* lw          $v1, 0x4($a2) */
	.word	0x8CC40008	/* lw          $a0, 0x8($a2) */
	.word	0x8CC5000C	/* lw          $a1, 0xC($a2) */
	.word	0x24C60010	/* addiu       $a2, $a2, 0x10 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0xACE30004	/* sw          $v1, 0x4($a3) */
	.word	0xACE40008	/* sw          $a0, 0x8($a3) */
	.word	0xACE5000C	/* sw          $a1, 0xC($a3) */
	.word	0x14C8FFF6	/* bne         $a2, $t0, . + 4 + (-0xA << 2) */
	.word	0x24E70010	/* addiu       $a3, $a3, 0x10 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x258C0001	/* addiu       $t4, $t4, 0x1 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0x29820008	/* slti        $v0, $t4, 0x8 */
	.word	0x1440FFB7	/* bnez        $v0, . + 4 + (-0x49 << 2) */
	.word	0x256B0048	/* addiu       $t3, $t3, 0x48 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F1C	/* lw          $v0, -0x70E4($v0) */
	.word	0x3C030002	/* lui         $v1, 0x2 */
	.word	0x346386A4	/* ori         $v1, $v1, 0x86A4 */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00437821	/* addu        $t7, $v0, $v1 */
	.word	0x24030008	/* addiu       $v1, $zero, 0x8 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA02386A7	/* sb          $v1, -0x7959($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x24030038	/* addiu       $v1, $zero, 0x38 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA02386AB	/* sb          $v1, -0x7955($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x240300FF	/* addiu       $v1, $zero, 0xFF */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA02386AA	/* sb          $v1, -0x7956($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA02386B2	/* sb          $v1, -0x794E($at) */
	.word	0x3C030003	/* lui         $v1, 0x3 */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x906386AB	/* lbu         $v1, -0x7955($v1) */
	.word	0x24040020	/* addiu       $a0, $zero, 0x20 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA02486A9	/* sb          $a0, -0x7957($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA02486B1	/* sb          $a0, -0x794F($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA02086A8	/* sb          $zero, -0x7958($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA02086B0	/* sb          $zero, -0x7950($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA02086B8	/* sb          $zero, -0x7948($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA02086B9	/* sb          $zero, -0x7947($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA02086BA	/* sb          $zero, -0x7946($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA02086C0	/* sb          $zero, -0x7940($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA02086C1	/* sb          $zero, -0x793F($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA02086C2	/* sb          $zero, -0x793E($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x24040240	/* addiu       $a0, $zero, 0x240 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA42486BC	/* sh          $a0, -0x7944($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA42486AC	/* sh          $a0, -0x7954($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x306300FD	/* andi        $v1, $v1, 0xFD */
	.word	0xA02386AB	/* sb          $v1, -0x7955($at) */
	.word	0x3C0A8008	/* lui         $t2, 0x8008 */
	.word	0x8D4A8F1C	/* lw          $t2, -0x70E4($t2) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x24030280	/* addiu       $v1, $zero, 0x280 */
	.word	0x3C050002	/* lui         $a1, 0x2 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA42386C4	/* sh          $v1, -0x793C($at) */
	.word	0x34A58B40	/* ori         $a1, $a1, 0x8B40 */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x3C060002	/* lui         $a2, 0x2 */
	.word	0x01454821	/* addu        $t1, $t2, $a1 */
	.word	0x34C688E4	/* ori         $a2, $a2, 0x88E4 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xA42386B4	/* sh          $v1, -0x794C($at) */
	.word	0x01263021	/* addu        $a2, $t1, $a2 */
	.word	0x01204025	/* move        $t0, $t1 */
	.word	0x01E03825	/* move        $a3, $t7 */
	.word	0x25EB0020	/* addiu       $t3, $t7, 0x20 */
	.word	0x8CE20000	/* lw          $v0, 0x0($a3) */
	.word	0x8CE30004	/* lw          $v1, 0x4($a3) */
	.word	0x8CE40008	/* lw          $a0, 0x8($a3) */
	.word	0x8CE5000C	/* lw          $a1, 0xC($a3) */
	.word	0x24E70010	/* addiu       $a3, $a3, 0x10 */
	.word	0xACC20000	/* sw          $v0, 0x0($a2) */
	.word	0xACC30004	/* sw          $v1, 0x4($a2) */
	.word	0xACC40008	/* sw          $a0, 0x8($a2) */
	.word	0xACC5000C	/* sw          $a1, 0xC($a2) */
	.word	0x14EBFFF6	/* bne         $a3, $t3, . + 4 + (-0xA << 2) */
	.word	0x24C60010	/* addiu       $a2, $a2, 0x10 */
	.word	0x8CE20000	/* lw          $v0, 0x0($a3) */
	.word	0x00000000	/* nop */
	.word	0xACC20000	/* sw          $v0, 0x0($a2) */
	.word	0x3C020002	/* lui         $v0, 0x2 */
	.word	0x344286A4	/* ori         $v0, $v0, 0x86A4 */
	.word	0x01223821	/* addu        $a3, $t1, $v0 */
	.word	0x3C020002	/* lui         $v0, 0x2 */
	.word	0x344288E4	/* ori         $v0, $v0, 0x88E4 */
	.word	0x01023021	/* addu        $a2, $t0, $v0 */
	.word	0x24C80020	/* addiu       $t0, $a2, 0x20 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x8CC30004	/* lw          $v1, 0x4($a2) */
	.word	0x8CC40008	/* lw          $a0, 0x8($a2) */
	.word	0x8CC5000C	/* lw          $a1, 0xC($a2) */
	.word	0x24C60010	/* addiu       $a2, $a2, 0x10 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0xACE30004	/* sw          $v1, 0x4($a3) */
	.word	0xACE40008	/* sw          $a0, 0x8($a3) */
	.word	0xACE5000C	/* sw          $a1, 0xC($a3) */
	.word	0x14C8FFF6	/* bne         $a2, $t0, . + 4 + (-0xA << 2) */
	.word	0x24E70010	/* addiu       $a3, $a3, 0x10 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x00000000	/* nop */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0x3C020002	/* lui         $v0, 0x2 */
	.word	0x344288E4	/* ori         $v0, $v0, 0x88E4 */
	.word	0x01423821	/* addu        $a3, $t2, $v0 */
	.word	0x3C020002	/* lui         $v0, 0x2 */
	.word	0x344286A4	/* ori         $v0, $v0, 0x86A4 */
	.word	0x01223021	/* addu        $a2, $t1, $v0 */
	.word	0x24C80020	/* addiu       $t0, $a2, 0x20 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x8CC30004	/* lw          $v1, 0x4($a2) */
	.word	0x8CC40008	/* lw          $a0, 0x8($a2) */
	.word	0x8CC5000C	/* lw          $a1, 0xC($a2) */
	.word	0x24C60010	/* addiu       $a2, $a2, 0x10 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0xACE30004	/* sw          $v1, 0x4($a3) */
	.word	0xACE40008	/* sw          $a0, 0x8($a3) */
	.word	0xACE5000C	/* sw          $a1, 0xC($a3) */
	.word	0x14C8FFF6	/* bne         $a2, $t0, . + 4 + (-0xA << 2) */
	.word	0x24E70010	/* addiu       $a3, $a3, 0x10 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x3C190002	/* lui         $t9, 0x2 */
	.word	0x3C180002	/* lui         $t8, 0x2 */
	.word	0x3C110005	/* lui         $s1, 0x5 */
	.word	0x3C100005	/* lui         $s0, 0x5 */
	.word	0x36101424	/* ori         $s0, $s0, 0x1424 */
	.word	0x363111E4	/* ori         $s1, $s1, 0x11E4 */
	.word	0x371888E4	/* ori         $t8, $t8, 0x88E4 */
	.word	0x373986A4	/* ori         $t9, $t9, 0x86A4 */
	.word	0x240C0001	/* addiu       $t4, $zero, 0x1 */
	.word	0x240D0048	/* addiu       $t5, $zero, 0x48 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F1C	/* lw          $v0, -0x70E4($v0) */
	.word	0x01E03825	/* move        $a3, $t7 */
	.word	0x004D1021	/* addu        $v0, $v0, $t5 */
	.word	0x00504021	/* addu        $t0, $v0, $s0 */
	.word	0x01003025	/* move        $a2, $t0 */
	.word	0x00597021	/* addu        $t6, $v0, $t9 */
	.word	0x00585821	/* addu        $t3, $v0, $t8 */
	.word	0x00515021	/* addu        $t2, $v0, $s1 */
	.word	0x24E90020	/* addiu       $t1, $a3, 0x20 */
	.word	0x8CE20000	/* lw          $v0, 0x0($a3) */
	.word	0x8CE30004	/* lw          $v1, 0x4($a3) */
	.word	0x8CE40008	/* lw          $a0, 0x8($a3) */
	.word	0x8CE5000C	/* lw          $a1, 0xC($a3) */
	.word	0x24E70010	/* addiu       $a3, $a3, 0x10 */
	.word	0xACC20000	/* sw          $v0, 0x0($a2) */
	.word	0xACC30004	/* sw          $v1, 0x4($a2) */
	.word	0xACC40008	/* sw          $a0, 0x8($a2) */
	.word	0xACC5000C	/* sw          $a1, 0xC($a2) */
	.word	0x14E9FFF6	/* bne         $a3, $t1, . + 4 + (-0xA << 2) */
	.word	0x24C60010	/* addiu       $a2, $a2, 0x10 */
	.word	0x8CE20000	/* lw          $v0, 0x0($a3) */
	.word	0x01403825	/* move        $a3, $t2 */
	.word	0xACC20000	/* sw          $v0, 0x0($a2) */
	.word	0x01003025	/* move        $a2, $t0 */
	.word	0x24C80020	/* addiu       $t0, $a2, 0x20 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x8CC30004	/* lw          $v1, 0x4($a2) */
	.word	0x8CC40008	/* lw          $a0, 0x8($a2) */
	.word	0x8CC5000C	/* lw          $a1, 0xC($a2) */
	.word	0x24C60010	/* addiu       $a2, $a2, 0x10 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0xACE30004	/* sw          $v1, 0x4($a3) */
	.word	0xACE40008	/* sw          $a0, 0x8($a3) */
	.word	0xACE5000C	/* sw          $a1, 0xC($a3) */
	.word	0x14C8FFF6	/* bne         $a2, $t0, . + 4 + (-0xA << 2) */
	.word	0x24E70010	/* addiu       $a3, $a3, 0x10 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x01403025	/* move        $a2, $t2 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0x01603825	/* move        $a3, $t3 */
	.word	0x24C80020	/* addiu       $t0, $a2, 0x20 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x8CC30004	/* lw          $v1, 0x4($a2) */
	.word	0x8CC40008	/* lw          $a0, 0x8($a2) */
	.word	0x8CC5000C	/* lw          $a1, 0xC($a2) */
	.word	0x24C60010	/* addiu       $a2, $a2, 0x10 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0xACE30004	/* sw          $v1, 0x4($a3) */
	.word	0xACE40008	/* sw          $a0, 0x8($a3) */
	.word	0xACE5000C	/* sw          $a1, 0xC($a3) */
	.word	0x14C8FFF6	/* bne         $a2, $t0, . + 4 + (-0xA << 2) */
	.word	0x24E70010	/* addiu       $a3, $a3, 0x10 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x01603025	/* move        $a2, $t3 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0x01C03825	/* move        $a3, $t6 */
	.word	0x24C80020	/* addiu       $t0, $a2, 0x20 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x8CC30004	/* lw          $v1, 0x4($a2) */
	.word	0x8CC40008	/* lw          $a0, 0x8($a2) */
	.word	0x8CC5000C	/* lw          $a1, 0xC($a2) */
	.word	0x24C60010	/* addiu       $a2, $a2, 0x10 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0xACE30004	/* sw          $v1, 0x4($a3) */
	.word	0xACE40008	/* sw          $a0, 0x8($a3) */
	.word	0xACE5000C	/* sw          $a1, 0xC($a3) */
	.word	0x14C8FFF6	/* bne         $a2, $t0, . + 4 + (-0xA << 2) */
	.word	0x24E70010	/* addiu       $a3, $a3, 0x10 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x258C0001	/* addiu       $t4, $t4, 0x1 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0x29820008	/* slti        $v0, $t4, 0x8 */
	.word	0x1440FFB6	/* bnez        $v0, . + 4 + (-0x4A << 2) */
	.word	0x25AD0048	/* addiu       $t5, $t5, 0x48 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C848F1C	/* lw          $a0, -0x70E4($a0) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA0228B03	/* sb          $v0, -0x74FD($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x24020040	/* addiu       $v0, $zero, 0x40 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA0228B07	/* sb          $v0, -0x74F9($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x240200F0	/* addiu       $v0, $zero, 0xF0 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA4228B0E	/* sh          $v0, -0x74F2($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA4228B0A	/* sh          $v0, -0x74F6($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x24020080	/* addiu       $v0, $zero, 0x80 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA0228B05	/* sb          $v0, -0x74FB($at) */
	.word	0x3C020003	/* lui         $v0, 0x3 */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x90428B07	/* lbu         $v0, -0x74F9($v0) */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA4208B08	/* sh          $zero, -0x74F8($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA0208B04	/* sb          $zero, -0x74FC($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x240300FF	/* addiu       $v1, $zero, 0xFF */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA0238B06	/* sb          $v1, -0x74FA($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0x304200FD	/* andi        $v0, $v0, 0xFD */
	.word	0xA0228B07	/* sb          $v0, -0x74F9($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x24020280	/* addiu       $v0, $zero, 0x280 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA4228B0C	/* sh          $v0, -0x74F4($at) */
	.word	0x3C020003	/* lui         $v0, 0x3 */
	.word	0x3C040003	/* lui         $a0, 0x3 */
	.word	0x3C050003	/* lui         $a1, 0x3 */
	.word	0x3C060003	/* lui         $a2, 0x3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x8C428B00	/* lw          $v0, -0x7500($v0) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00C33021	/* addu        $a2, $a2, $v1 */
	.word	0x00A32821	/* addu        $a1, $a1, $v1 */
	.word	0x00832021	/* addu        $a0, $a0, $v1 */
	.word	0x8C848B04	/* lw          $a0, -0x74FC($a0) */
	.word	0x8CA58B08	/* lw          $a1, -0x74F8($a1) */
	.word	0x8CC68B0C	/* lw          $a2, -0x74F4($a2) */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xAC221640	/* sw          $v0, 0x1640($at) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xAC241644	/* sw          $a0, 0x1644($at) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xAC251648	/* sw          $a1, 0x1648($at) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xAC26164C	/* sw          $a2, 0x164C($at) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x24020017	/* addiu       $v0, $zero, 0x17 */
	.word	0xAC228F00	/* sw          $v0, -0x7100($at) */
	.word	0x0C017214	/* jal         func_8005C850 */
	.word	0x24110001	/* addiu       $s1, $zero, 0x1 */
	.word	0x10510003	/* beq         $v0, $s1, . + 4 + (0x3 << 2) */
	.word	0x3C100002	/* lui         $s0, 0x2 */
	.word	0x0C017214	/* jal         func_8005C850 */
	.word	0x00000000	/* nop */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C848F1C	/* lw          $a0, -0x70E4($a0) */
	.word	0x36108B10	/* ori         $s0, $s0, 0x8B10 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0xAFA00010	/* sw          $zero, 0x10($sp) */
	.word	0x0C0174AB	/* jal         func_8005D2AC */
	.word	0x00902021	/* addu        $a0, $a0, $s0 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F1C	/* lw          $v0, -0x70E4($v0) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00508021	/* addu        $s0, $v0, $s0 */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x8E040004	/* lw          $a0, 0x4($s0) */
	.word	0x8E050008	/* lw          $a1, 0x8($s0) */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xAC231650	/* sw          $v1, 0x1650($at) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xAC241654	/* sw          $a0, 0x1654($at) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x0C017214	/* jal         func_8005C850 */
	.word	0xAC251658	/* sw          $a1, 0x1658($at) */
	.word	0x10510007	/* beq         $v0, $s1, . + 4 + (0x7 << 2) */
	.word	0x24070080	/* addiu       $a3, $zero, 0x80 */
	.word	0x0C017214	/* jal         func_8005C850 */
	.word	0x00000000	/* nop */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x14430002	/* bne         $v0, $v1, . + 4 + (0x2 << 2) */
	.word	0x24070020	/* addiu       $a3, $zero, 0x20 */
	.word	0x24070080	/* addiu       $a3, $zero, 0x80 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x3C100002	/* lui         $s0, 0x2 */
	.word	0x8C848F1C	/* lw          $a0, -0x70E4($a0) */
	.word	0x36108B1C	/* ori         $s0, $s0, 0x8B1C */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0xAFA00010	/* sw          $zero, 0x10($sp) */
	.word	0x0C0174AB	/* jal         func_8005D2AC */
	.word	0x00902021	/* addu        $a0, $a0, $s0 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F1C	/* lw          $v0, -0x70E4($v0) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00508021	/* addu        $s0, $v0, $s0 */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x8E040004	/* lw          $a0, 0x4($s0) */
	.word	0x8E050008	/* lw          $a1, 0x8($s0) */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xAC23165C	/* sw          $v1, 0x165C($at) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xAC241660	/* sw          $a0, 0x1660($at) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x0C017214	/* jal         func_8005C850 */
	.word	0xAC251664	/* sw          $a1, 0x1664($at) */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0x10430007	/* beq         $v0, $v1, . + 4 + (0x7 << 2) */
	.word	0x24070180	/* addiu       $a3, $zero, 0x180 */
	.word	0x0C017214	/* jal         func_8005C850 */
	.word	0x00000000	/* nop */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x14430002	/* bne         $v0, $v1, . + 4 + (0x2 << 2) */
	.word	0x24070060	/* addiu       $a3, $zero, 0x60 */
	.word	0x24070180	/* addiu       $a3, $zero, 0x180 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x3C100002	/* lui         $s0, 0x2 */
	.word	0x8C848F1C	/* lw          $a0, -0x70E4($a0) */
	.word	0x36108B28	/* ori         $s0, $s0, 0x8B28 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0xAFA00010	/* sw          $zero, 0x10($sp) */
	.word	0x0C0174AB	/* jal         func_8005D2AC */
	.word	0x00902021	/* addu        $a0, $a0, $s0 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F1C	/* lw          $v0, -0x70E4($v0) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00508021	/* addu        $s0, $v0, $s0 */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x8E040004	/* lw          $a0, 0x4($s0) */
	.word	0x8E050008	/* lw          $a1, 0x8($s0) */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xAC231668	/* sw          $v1, 0x1668($at) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xAC24166C	/* sw          $a0, 0x166C($at) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xAC251670	/* sw          $a1, 0x1670($at) */
	.word	0x8FBF0028	/* lw          $ra, 0x28($sp) */
	.word	0x8FB00020	/* lw          $s0, 0x20($sp) */
	.word	0x8FB10024	/* lw          $s1, 0x24($sp) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC207170	/* sw          $zero, 0x7170($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	sgfx_set_work_area
sgfx_set_work_area:
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC248F1C	/* sw          $a0, -0x70E4($at) */
	.globl	func_80040FF4
func_80040FF4:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_draw
sgfx_draw:
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C637170	/* lw          $v1, 0x7170($v1) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808025	/* move        $s0, $a0 */
	.word	0x1060000D	/* beqz        $v1, . + 4 + (0xD << 2) */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x3402FF00	/* ori         $v0, $zero, 0xFF00 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC227174	/* sw          $v0, 0x7174($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C42906C	/* lw          $v0, -0x6F94($v0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x2463FFFF	/* addiu       $v1, $v1, -0x1 */
	.word	0x30420001	/* andi        $v0, $v0, 0x1 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0xAC237170	/* sw          $v1, 0x7170($at) */
	.word	0x0C011DFE	/* jal         func_800477F8 */
	.word	0x00000000	/* nop */
	.word	0x0C01083C	/* jal         func_800420F0 */
	.word	0x00000000	/* nop */
	.word	0x0C010868	/* jal         func_800421A0 */
	.word	0x00000000	/* nop */
	.word	0x0C01076B	/* jal         func_80041DAC */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F00	/* lw          $v0, -0x7100($v0) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C228F34	/* lw          $v0, -0x70CC($at) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C228F94	/* lw          $v0, -0x706C($at) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x0C010821	/* jal         func_80042084 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C637174	/* lw          $v1, 0x7174($v1) */
	.word	0x3402FF00	/* ori         $v0, $zero, 0xFF00 */
	.word	0x14620005	/* bne         $v1, $v0, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F04	/* lw          $v1, -0x70FC($v1) */
	.word	0x08010436	/* j           func_800410D8 */
	.word	0x00000000	/* nop */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F04	/* lw          $v1, -0x70FC($v1) */
	.word	0x00000000	/* nop */
	.word	0x14600002	/* bnez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.globl	func_800410D8
func_800410D8:
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429074	/* lw          $v0, -0x6F8C($v0) */
	.word	0x00000000	/* nop */
	.word	0x14400017	/* bnez        $v0, . + 4 + (0x17 << 2) */
	.word	0x00031880	/* sll         $v1, $v1, 2 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C42906C	/* lw          $v0, -0x6F94($v0) */
	.word	0x8C238FF4	/* lw          $v1, -0x700C($at) */
	.word	0x00000000	/* nop */
	.word	0x0043001A	/* div         $zero, $v0, $v1 */
	.word	0x14600002	/* bnez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x14610004	/* bne         $v1, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14410002	/* bne         $v0, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x00001810	/* mfhi        $v1 */
	.word	0x14600004	/* bnez        $v1, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x0C011E1C	/* jal         func_80047870 */
	.word	0xAC208F14	/* sw          $zero, -0x70EC($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F20	/* lw          $v0, -0x70E0($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C63906C	/* lw          $v1, -0x6F94($v1) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x38420001	/* xori        $v0, $v0, 0x1 */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0xAC228F20	/* sw          $v0, -0x70E0($at) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x24630001	/* addiu       $v1, $v1, 0x1 */
	.word	0xAC23906C	/* sw          $v1, -0x6F94($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	sgfx_step
sgfx_step:
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429074	/* lw          $v0, -0x6F8C($v0) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x38420001	/* xori        $v0, $v0, 0x1 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC229074	/* sw          $v0, -0x6F8C($at) */
	.globl	sgfx_pattern_count
sgfx_pattern_count:
	.word	0x03E00008	/* jr          $ra */
	.word	0x24020018	/* addiu       $v0, $zero, 0x18 */
	.globl	sgfx_get_pattern
sgfx_get_pattern:
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F00	/* lw          $v0, -0x7100($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_set_pattern
sgfx_set_pattern:
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC248F00	/* sw          $a0, -0x7100($at) */
	.word	0x2C820018	/* sltiu       $v0, $a0, 0x18 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x24020017	/* addiu       $v0, $zero, 0x17 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x08010477	/* j           func_800411DC */
	.word	0xAC228F00	/* sw          $v0, -0x7100($at) */
	.word	0x04810003	/* bgez        $a0, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC208F00	/* sw          $zero, -0x7100($at) */
	.globl	func_800411DC
func_800411DC:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_key_right
sgfx_key_right:
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F00	/* lw          $v1, -0x7100($v1) */
	.word	0x3C02AAAA	/* lui         $v0, 0xAAAA */
	.word	0x3442AAAB	/* ori         $v0, $v0, 0xAAAB */
	.word	0x24630001	/* addiu       $v1, $v1, 0x1 */
	.word	0x00620019	/* multu       $v1, $v0 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x00002810	/* mfhi        $a1 */
	.word	0x00052102	/* srl         $a0, $a1, 4 */
	.word	0x00041040	/* sll         $v0, $a0, 1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC238F00	/* sw          $v1, -0x7100($at) */
	.globl	sgfx_key_left
sgfx_key_left:
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F00	/* lw          $v1, -0x7100($v1) */
	.word	0x3C02AAAA	/* lui         $v0, 0xAAAA */
	.word	0x3442AAAB	/* ori         $v0, $v0, 0xAAAB */
	.word	0x24630017	/* addiu       $v1, $v1, 0x17 */
	.word	0x00620019	/* multu       $v1, $v0 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x00002810	/* mfhi        $a1 */
	.word	0x00052102	/* srl         $a0, $a1, 4 */
	.word	0x00041040	/* sll         $v0, $a0, 1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC238F00	/* sw          $v1, -0x7100($at) */
	.globl	func_8004125C
func_8004125C:
	.word	0x03E00008	/* jr          $ra */
	.word	0x24020009	/* addiu       $v0, $zero, 0x9 */
	.globl	sgfx_set_param_b
sgfx_set_param_b:
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC248F04	/* sw          $a0, -0x70FC($at) */
	.word	0x2C820009	/* sltiu       $v0, $a0, 0x9 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x24020008	/* addiu       $v0, $zero, 0x8 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x080104A5	/* j           func_80041294 */
	.word	0xAC228F04	/* sw          $v0, -0x70FC($at) */
	.word	0x04810003	/* bgez        $a0, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC208F04	/* sw          $zero, -0x70FC($at) */
	.globl	func_80041294
func_80041294:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_get_param_b
sgfx_get_param_b:
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F04	/* lw          $v0, -0x70FC($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_key_down
sgfx_key_down:
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F04	/* lw          $v0, -0x70FC($v0) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0xAC228F04	/* sw          $v0, -0x70FC($at) */
	.word	0x2C420009	/* sltiu       $v0, $v0, 0x9 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x24020008	/* addiu       $v0, $zero, 0x8 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC228F04	/* sw          $v0, -0x70FC($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_key_up
sgfx_key_up:
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F04	/* lw          $v0, -0x70FC($v0) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0x04410003	/* bgez        $v0, . + 4 + (0x3 << 2) */
	.word	0xAC228F04	/* sw          $v0, -0x70FC($at) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC208F04	/* sw          $zero, -0x70FC($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_set_hold
sgfx_set_hold:
	.word	0x14800008	/* bnez        $a0, . + 4 + (0x8 << 2) */
	.word	0x24020800	/* addiu       $v0, $zero, 0x800 */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C637174	/* lw          $v1, 0x7174($v1) */
	.word	0x24027FFF	/* addiu       $v0, $zero, 0x7FFF */
	.word	0x0043102A	/* slt         $v0, $v0, $v1 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x3402FF00	/* ori         $v0, $zero, 0xFF00 */
	.word	0x24620064	/* addiu       $v0, $v1, 0x64 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC227174	/* sw          $v0, 0x7174($at) */
	.globl	sgfx_set_level
sgfx_set_level:
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC248F08	/* sw          $a0, -0x70F8($at) */
	.globl	sgfx_key_square
sgfx_key_square:
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x24420400	/* addiu       $v0, $v0, 0x400 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC228F08	/* sw          $v0, -0x70F8($at) */
	.globl	sgfx_set_param_a
sgfx_set_param_a:
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC248F0C	/* sw          $a0, -0x70F4($at) */
	.word	0x28820301	/* slti        $v0, $a0, 0x301 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x28820010	/* slti        $v0, $a0, 0x10 */
	.word	0x080104DF	/* j           func_8004137C */
	.word	0x24020300	/* addiu       $v0, $zero, 0x300 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x24020010	/* addiu       $v0, $zero, 0x10 */
	.globl	func_8004137C
func_8004137C:
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC228F0C	/* sw          $v0, -0x70F4($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_get_param_a
sgfx_get_param_a:
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F0C	/* lw          $v0, -0x70F4($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_key_up_cross
sgfx_key_up_cross:
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC228F24	/* sw          $v0, -0x70DC($at) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F0C	/* lw          $v1, -0x70F4($v1) */
	.word	0x2402003C	/* addiu       $v0, $zero, 0x3C */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC228F28	/* sw          $v0, -0x70D8($at) */
	.word	0x24620001	/* addiu       $v0, $v1, 0x1 */
	.word	0x00031943	/* sra         $v1, $v1, 5 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC228F0C	/* sw          $v0, -0x70F4($at) */
	.word	0x28420301	/* slti        $v0, $v0, 0x301 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x24020300	/* addiu       $v0, $zero, 0x300 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC228F0C	/* sw          $v0, -0x70F4($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_key_down_cross
sgfx_key_down_cross:
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC228F24	/* sw          $v0, -0x70DC($at) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F0C	/* lw          $v1, -0x70F4($v1) */
	.word	0x2402003C	/* addiu       $v0, $zero, 0x3C */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC228F28	/* sw          $v0, -0x70D8($at) */
	.word	0x2462FFFF	/* addiu       $v0, $v1, -0x1 */
	.word	0x00031943	/* sra         $v1, $v1, 5 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC228F0C	/* sw          $v0, -0x70F4($at) */
	.word	0x28420010	/* slti        $v0, $v0, 0x10 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x24020010	/* addiu       $v0, $zero, 0x10 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC228F0C	/* sw          $v0, -0x70F4($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_set_auto
sgfx_set_auto:
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC248F30	/* sw          $a0, -0x70D0($at) */
	.globl	func_80041448
func_80041448:
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F30	/* lw          $v0, -0x70D0($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_get_blend
sgfx_get_blend:
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C427174	/* lw          $v0, 0x7174($v0) */
	.word	0x00000000	/* nop */
	.word	0x3842FF00	/* xori        $v0, $v0, 0xFF00 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x0002102B	/* sltu        $v0, $zero, $v0 */
	.globl	sgfx_key_circle
sgfx_key_circle:
	.word	0x24020023	/* addiu       $v0, $zero, 0x23 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC227170	/* sw          $v0, 0x7170($at) */
	.globl	func_80041480
func_80041480:
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x8CA59094	/* lw          $a1, -0x6F6C($a1) */
	.word	0x3C025555	/* lui         $v0, 0x5555 */
	.word	0x34425556	/* ori         $v0, $v0, 0x5556 */
	.word	0x00A20018	/* mult        $a1, $v0 */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x00806825	/* move        $t5, $a0 */
	.word	0x8C42897C	/* lw          $v0, -0x7684($v0) */
	.word	0x3C04800C	/* lui         $a0, 0x800C */
	.word	0x8C848978	/* lw          $a0, -0x7688($a0) */
	.word	0x00021200	/* sll         $v0, $v0, 8 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x3C068008	/* lui         $a2, 0x8008 */
	.word	0x8CC69070	/* lw          $a2, -0x6F90($a2) */
	.word	0x8C429088	/* lw          $v0, -0x6F78($v0) */
	.word	0x00004810	/* mfhi        $t1 */
	.word	0x3C03800C	/* lui         $v1, 0x800C */
	.word	0x8C638980	/* lw          $v1, -0x7680($v1) */
	.word	0x00C20018	/* mult        $a2, $v0 */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C022A00	/* lui         $v0, 0x2A00 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x3C0751EB	/* lui         $a3, 0x51EB */
	.word	0x34E7851F	/* ori         $a3, $a3, 0x851F */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00C70018	/* mult        $a2, $a3 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x27BDFF98	/* addiu       $sp, $sp, -0x68 */
	.word	0x3C080001	/* lui         $t0, 0x1 */
	.word	0x3508E000	/* ori         $t0, $t0, 0xE000 */
	.word	0xAFB40050	/* sw          $s4, 0x50($sp) */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0068A021	/* addu        $s4, $v1, $t0 */
	.word	0x00051FC3	/* sra         $v1, $a1, 31 */
	.word	0x01231823	/* subu        $v1, $t1, $v1 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00A22823	/* subu        $a1, $a1, $v0 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24427178	/* addiu       $v0, $v0, 0x7178 */
	.word	0x00052AC0	/* sll         $a1, $a1, 11 */
	.word	0xAFB50054	/* sw          $s5, 0x54($sp) */
	.word	0x00A2A821	/* addu        $s5, $a1, $v0 */
	.word	0xAFB60058	/* sw          $s6, 0x58($sp) */
	.word	0x00003810	/* mfhi        $a3 */
	.word	0x00071143	/* sra         $v0, $a3, 5 */
	.word	0x3C168008	/* lui         $s6, 0x8008 */
	.word	0xAFBE0060	/* sw          $fp, 0x60($sp) */
	.word	0x000637C3	/* sra         $a2, $a2, 31 */
	.word	0x3C0E00FF	/* lui         $t6, 0xFF */
	.word	0x35CEFFFF	/* ori         $t6, $t6, 0xFFFF */
	.word	0x00461023	/* subu        $v0, $v0, $a2 */
	.word	0x3C1E8015	/* lui         $fp, 0x8015 */
	.word	0xAFB7005C	/* sw          $s7, 0x5C($sp) */
	.word	0xAFB3004C	/* sw          $s3, 0x4C($sp) */
	.word	0x8ED69098	/* lw          $s6, -0x6F68($s6) */
	.word	0x26930004	/* addiu       $s3, $s4, 0x4 */
	.word	0x0000B825	/* move        $s7, $zero */
	.word	0x27DEF100	/* addiu       $fp, $fp, -0xF00 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0xAFAE0020	/* sw          $t6, 0x20($sp) */
	.word	0xAFBF0064	/* sw          $ra, 0x64($sp) */
	.word	0xAFB20048	/* sw          $s2, 0x48($sp) */
	.word	0xAFB10044	/* sw          $s1, 0x44($sp) */
	.word	0xAFB00040	/* sw          $s0, 0x40($sp) */
	.word	0xAFA40018	/* sw          $a0, 0x18($sp) */
	.word	0x00171880	/* sll         $v1, $s7, 2 */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x8C23F900	/* lw          $v1, -0x700($at) */
	.word	0x8FC20000	/* lw          $v0, 0x0($fp) */
	.word	0x001780C0	/* sll         $s0, $s7, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00028A43	/* sra         $s1, $v0, 9 */
	.word	0xAEB10000	/* sw          $s1, 0x0($s5) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429078	/* lw          $v0, -0x6F88($v0) */
	.word	0x8FAE0010	/* lw          $t6, 0x10($sp) */
	.word	0xAFAD0038	/* sw          $t5, 0x38($sp) */
	.word	0x02028021	/* addu        $s0, $s0, $v0 */
	.word	0x022E8821	/* addu        $s1, $s1, $t6 */
	.word	0x0C016842	/* jal         func_8005A108 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x00007012	/* mflo        $t6 */
	.word	0x000E12C3	/* sra         $v0, $t6, 11 */
	.word	0x00000000	/* nop */
	.word	0x0C0167FA	/* jal         func_80059FE8 */
	.word	0x24520140	/* addiu       $s2, $v0, 0x140 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x24020005	/* addiu       $v0, $zero, 0x5 */
	.word	0xA262FFFF	/* sb          $v0, -0x1($s3) */
	.word	0x24020028	/* addiu       $v0, $zero, 0x28 */
	.word	0xA2620003	/* sb          $v0, 0x3($s3) */
	.word	0x8FAE0018	/* lw          $t6, 0x18($sp) */
	.word	0x02562823	/* subu        $a1, $s2, $s6 */
	.word	0xAE6E0000	/* sw          $t6, 0x0($s3) */
	.word	0x30A5FFFF	/* andi        $a1, $a1, 0xFFFF */
	.word	0x02562021	/* addu        $a0, $s2, $s6 */
	.word	0x3084FFFF	/* andi        $a0, $a0, 0xFFFF */
	.word	0x26F70001	/* addiu       $s7, $s7, 0x1 */
	.word	0x00007012	/* mflo        $t6 */
	.word	0x000E12C3	/* sra         $v0, $t6, 11 */
	.word	0x244600F0	/* addiu       $a2, $v0, 0xF0 */
	.word	0x00D61823	/* subu        $v1, $a2, $s6 */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x00A31025	/* or          $v0, $a1, $v1 */
	.word	0xAE620004	/* sw          $v0, 0x4($s3) */
	.word	0x00D61021	/* addu        $v0, $a2, $s6 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00831825	/* or          $v1, $a0, $v1 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x00A22825	/* or          $a1, $a1, $v0 */
	.word	0xAE65000C	/* sw          $a1, 0xC($s3) */
	.word	0xAE640010	/* sw          $a0, 0x10($s3) */
	.word	0xAE630008	/* sw          $v1, 0x8($s3) */
	.word	0x8E830000	/* lw          $v1, 0x0($s4) */
	.word	0x8FAD0038	/* lw          $t5, 0x38($sp) */
	.word	0x3C0EFF00	/* lui         $t6, 0xFF00 */
	.word	0x006E1824	/* and         $v1, $v1, $t6 */
	.word	0x8FAE0020	/* lw          $t6, 0x20($sp) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x27DE0004	/* addiu       $fp, $fp, 0x4 */
	.word	0x004E1024	/* and         $v0, $v0, $t6 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE830000	/* sw          $v1, 0x0($s4) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x028E1824	/* and         $v1, $s4, $t6 */
	.word	0x3C0EFF00	/* lui         $t6, 0xFF00 */
	.word	0x004E1024	/* and         $v0, $v0, $t6 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xADA20000	/* sw          $v0, 0x0($t5) */
	.word	0x2AE20200	/* slti        $v0, $s7, 0x200 */
	.word	0x26B50004	/* addiu       $s5, $s5, 0x4 */
	.word	0x26730018	/* addiu       $s3, $s3, 0x18 */
	.word	0x1440FFB9	/* bnez        $v0, . + 4 + (-0x47 << 2) */
	.word	0x26940018	/* addiu       $s4, $s4, 0x18 */
	.word	0x3C0E8008	/* lui         $t6, 0x8008 */
	.word	0x25CE908C	/* addiu       $t6, $t6, -0x6F74 */
	.word	0x3C0C00FF	/* lui         $t4, 0xFF */
	.word	0x358CFFFF	/* ori         $t4, $t4, 0xFFFF */
	.word	0xAFAE0028	/* sw          $t6, 0x28($sp) */
	.word	0x240A0001	/* addiu       $t2, $zero, 0x1 */
	.word	0x241E000C	/* addiu       $fp, $zero, 0xC */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x8CA59094	/* lw          $a1, -0x6F6C($a1) */
	.word	0x3C025555	/* lui         $v0, 0x5555 */
	.word	0x34425556	/* ori         $v0, $v0, 0x5556 */
	.word	0x00AA2821	/* addu        $a1, $a1, $t2 */
	.word	0x00A20018	/* mult        $a1, $v0 */
	.word	0x8FAE0028	/* lw          $t6, 0x28($sp) */
	.word	0x3C078008	/* lui         $a3, 0x8008 */
	.word	0x8CE79070	/* lw          $a3, -0x6F90($a3) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x3C03800C	/* lui         $v1, 0x800C */
	.word	0x007E1821	/* addu        $v1, $v1, $fp */
	.word	0x3C04800C	/* lui         $a0, 0x800C */
	.word	0x8C63897C	/* lw          $v1, -0x7684($v1) */
	.word	0x009E2021	/* addu        $a0, $a0, $fp */
	.word	0x8C848978	/* lw          $a0, -0x7688($a0) */
	.word	0x00031A00	/* sll         $v1, $v1, 8 */
	.word	0x00005810	/* mfhi        $t3 */
	.word	0x3C0951EB	/* lui         $t1, 0x51EB */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0x00E20018	/* mult        $a3, $v0 */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x005E1021	/* addu        $v0, $v0, $fp */
	.word	0x8C428980	/* lw          $v0, -0x7680($v0) */
	.word	0x3529851F	/* ori         $t1, $t1, 0x851F */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x000A4080	/* sll         $t0, $t2, 2 */
	.word	0x00481021	/* addu        $v0, $v0, $t0 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C639078	/* lw          $v1, -0x6F88($v1) */
	.word	0x00003812	/* mflo        $a3 */
	.word	0x8C42907C	/* lw          $v0, -0x6F84($v0) */
	.word	0x3C168008	/* lui         $s6, 0x8008 */
	.word	0x00E90018	/* mult        $a3, $t1 */
	.word	0x00629821	/* addu        $s3, $v1, $v0 */
	.word	0x00051FC3	/* sra         $v1, $a1, 31 */
	.word	0x01631823	/* subu        $v1, $t3, $v1 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00A22823	/* subu        $a1, $a1, $v0 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24427178	/* addiu       $v0, $v0, 0x7178 */
	.word	0x00052AC0	/* sll         $a1, $a1, 11 */
	.word	0x00A2A821	/* addu        $s5, $a1, $v0 */
	.word	0x00073FC3	/* sra         $a3, $a3, 31 */
	.word	0x00004810	/* mfhi        $t1 */
	.word	0x00091143	/* sra         $v0, $t1, 5 */
	.word	0x02C8B021	/* addu        $s6, $s6, $t0 */
	.word	0x3C062A00	/* lui         $a2, 0x2A00 */
	.word	0x00862025	/* or          $a0, $a0, $a2 */
	.word	0x00471023	/* subu        $v0, $v0, $a3 */
	.word	0x8ED69098	/* lw          $s6, -0x6F68($s6) */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0xAFA40018	/* sw          $a0, 0x18($sp) */
	.word	0x0000B825	/* move        $s7, $zero */
	.word	0x26900004	/* addiu       $s0, $s4, 0x4 */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x8FAE0010	/* lw          $t6, 0x10($sp) */
	.word	0xAFAD0038	/* sw          $t5, 0x38($sp) */
	.word	0xAFAC0034	/* sw          $t4, 0x34($sp) */
	.word	0xAFAA0030	/* sw          $t2, 0x30($sp) */
	.word	0x02602025	/* move        $a0, $s3 */
	.word	0x0C016842	/* jal         func_8005A108 */
	.word	0x004E8821	/* addu        $s1, $v0, $t6 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x02602025	/* move        $a0, $s3 */
	.word	0x00007012	/* mflo        $t6 */
	.word	0x000E12C3	/* sra         $v0, $t6, 11 */
	.word	0x00000000	/* nop */
	.word	0x0C0167FA	/* jal         func_80059FE8 */
	.word	0x24520140	/* addiu       $s2, $v0, 0x140 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x240E0005	/* addiu       $t6, $zero, 0x5 */
	.word	0xA20EFFFF	/* sb          $t6, -0x1($s0) */
	.word	0x240E0028	/* addiu       $t6, $zero, 0x28 */
	.word	0xA20E0003	/* sb          $t6, 0x3($s0) */
	.word	0x8FAE0018	/* lw          $t6, 0x18($sp) */
	.word	0x02562023	/* subu        $a0, $s2, $s6 */
	.word	0xAE0E0000	/* sw          $t6, 0x0($s0) */
	.word	0x3084FFFF	/* andi        $a0, $a0, 0xFFFF */
	.word	0x26F70001	/* addiu       $s7, $s7, 0x1 */
	.word	0x26B50004	/* addiu       $s5, $s5, 0x4 */
	.word	0x26730008	/* addiu       $s3, $s3, 0x8 */
	.word	0x00007012	/* mflo        $t6 */
	.word	0x000E12C3	/* sra         $v0, $t6, 11 */
	.word	0x244600F0	/* addiu       $a2, $v0, 0xF0 */
	.word	0x00D61023	/* subu        $v0, $a2, $s6 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00821825	/* or          $v1, $a0, $v0 */
	.word	0xAE030004	/* sw          $v1, 0x4($s0) */
	.word	0x02561821	/* addu        $v1, $s2, $s6 */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x00621025	/* or          $v0, $v1, $v0 */
	.word	0xAE020008	/* sw          $v0, 0x8($s0) */
	.word	0x00D61021	/* addu        $v0, $a2, $s6 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE030010	/* sw          $v1, 0x10($s0) */
	.word	0xAE04000C	/* sw          $a0, 0xC($s0) */
	.word	0x8FAD0038	/* lw          $t5, 0x38($sp) */
	.word	0x8E820000	/* lw          $v0, 0x0($s4) */
	.word	0x8FAC0034	/* lw          $t4, 0x34($sp) */
	.word	0x8DA30000	/* lw          $v1, 0x0($t5) */
	.word	0x3C0EFF00	/* lui         $t6, 0xFF00 */
	.word	0x004E1024	/* and         $v0, $v0, $t6 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAE820000	/* sw          $v0, 0x0($s4) */
	.word	0x8DA70000	/* lw          $a3, 0x0($t5) */
	.word	0x028C1024	/* and         $v0, $s4, $t4 */
	.word	0x00EE3824	/* and         $a3, $a3, $t6 */
	.word	0x00E23825	/* or          $a3, $a3, $v0 */
	.word	0xADA70000	/* sw          $a3, 0x0($t5) */
	.word	0x8FAA0030	/* lw          $t2, 0x30($sp) */
	.word	0x2AE20200	/* slti        $v0, $s7, 0x200 */
	.word	0x26100018	/* addiu       $s0, $s0, 0x18 */
	.word	0x1440FFC2	/* bnez        $v0, . + 4 + (-0x3E << 2) */
	.word	0x26940018	/* addiu       $s4, $s4, 0x18 */
	.word	0x8FAE0028	/* lw          $t6, 0x28($sp) */
	.word	0x254A0001	/* addiu       $t2, $t2, 0x1 */
	.word	0x2D420003	/* sltiu       $v0, $t2, 0x3 */
	.word	0x27DE000C	/* addiu       $fp, $fp, 0xC */
	.word	0x25CE0004	/* addiu       $t6, $t6, 0x4 */
	.word	0x1440FF81	/* bnez        $v0, . + 4 + (-0x7F << 2) */
	.word	0xAFAE0028	/* sw          $t6, 0x28($sp) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C430000	/* lw          $v1, 0x0($v0) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00E62024	/* and         $a0, $a3, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0xAC430000	/* sw          $v1, 0x0($v0) */
	.word	0x8DA30000	/* lw          $v1, 0x0($t5) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C848F04	/* lw          $a0, -0x70FC($a0) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C42906C	/* lw          $v0, -0x6F94($v0) */
	.word	0xADA30000	/* sw          $v1, 0x0($t5) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x00042080	/* sll         $a0, $a0, 2 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x8C638FF4	/* lw          $v1, -0x700C($v1) */
	.word	0x00000000	/* nop */
	.word	0x0043001A	/* div         $zero, $v0, $v1 */
	.word	0x14600002	/* bnez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x14610004	/* bne         $v1, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14410002	/* bne         $v0, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429078	/* lw          $v0, -0x6F88($v0) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x24420008	/* addiu       $v0, $v0, 0x8 */
	.word	0xAC229078	/* sw          $v0, -0x6F88($at) */
	.word	0x00001810	/* mfhi        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x1460000E	/* bnez        $v1, . + 4 + (0xE << 2) */
	.word	0x3C025555	/* lui         $v0, 0x5555 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C849094	/* lw          $a0, -0x6F6C($a0) */
	.word	0x34425556	/* ori         $v0, $v0, 0x5556 */
	.word	0x24840002	/* addiu       $a0, $a0, 0x2 */
	.word	0x00820018	/* mult        $a0, $v0 */
	.word	0x00041FC3	/* sra         $v1, $a0, 31 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x00007010	/* mfhi        $t6 */
	.word	0x01C31823	/* subu        $v1, $t6, $v1 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00822023	/* subu        $a0, $a0, $v0 */
	.word	0xAC249094	/* sw          $a0, -0x6F6C($at) */
	.word	0x8FBF0064	/* lw          $ra, 0x64($sp) */
	.word	0x8FBE0060	/* lw          $fp, 0x60($sp) */
	.word	0x8FB7005C	/* lw          $s7, 0x5C($sp) */
	.word	0x8FB60058	/* lw          $s6, 0x58($sp) */
	.word	0x8FB50054	/* lw          $s5, 0x54($sp) */
	.word	0x8FB40050	/* lw          $s4, 0x50($sp) */
	.word	0x8FB3004C	/* lw          $s3, 0x4C($sp) */
	.word	0x8FB20048	/* lw          $s2, 0x48($sp) */
	.word	0x8FB10044	/* lw          $s1, 0x44($sp) */
	.word	0x8FB00040	/* lw          $s0, 0x40($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0068	/* addiu       $sp, $sp, 0x68 */
	.globl	func_80041A3C
func_80041A3C:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0x3C04800C	/* lui         $a0, 0x800C */
	.word	0x248489DC	/* addiu       $a0, $a0, -0x7624 */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0x0C017CF7	/* jal         func_8005F3DC */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x34028000	/* ori         $v0, $zero, 0x8000 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC227174	/* sw          $v0, 0x7174($at) */
	.word	0x24020080	/* addiu       $v0, $zero, 0x80 */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0xA02289E0	/* sb          $v0, -0x7620($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0xA02289E1	/* sb          $v0, -0x761F($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0xA02289E2	/* sb          $v0, -0x761E($at) */
	.word	0x24020280	/* addiu       $v0, $zero, 0x280 */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0xA42289E8	/* sh          $v0, -0x7618($at) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x904289E3	/* lbu         $v0, -0x761D($v0) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0xA42089E4	/* sh          $zero, -0x761C($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0xA42089E6	/* sh          $zero, -0x761A($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x240301E0	/* addiu       $v1, $zero, 0x1E0 */
	.word	0xA42389EA	/* sh          $v1, -0x7616($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x34420002	/* ori         $v0, $v0, 0x2 */
	.word	0x0C017214	/* jal         func_8005C850 */
	.word	0xA02289E3	/* sb          $v0, -0x761D($at) */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0x10430007	/* beq         $v0, $v1, . + 4 + (0x7 << 2) */
	.word	0x24070100	/* addiu       $a3, $zero, 0x100 */
	.word	0x0C017214	/* jal         func_8005C850 */
	.word	0x00000000	/* nop */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x14430002	/* bne         $v0, $v1, . + 4 + (0x2 << 2) */
	.word	0x24070040	/* addiu       $a3, $zero, 0x40 */
	.word	0x24070100	/* addiu       $a3, $zero, 0x100 */
	.word	0x3C10800C	/* lui         $s0, 0x800C */
	.word	0x261089D0	/* addiu       $s0, $s0, -0x7630 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0xAFA00010	/* sw          $zero, 0x10($sp) */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x0C0174AB	/* jal         func_8005D2AC */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x0C017D50	/* jal         func_8005F540 */
	.word	0x2485000C	/* addiu       $a1, $a0, 0xC */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	func_80041B18
func_80041B18:
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42F100	/* lw          $v0, -0xF00($v0) */
	.word	0x27BDFFC8	/* addiu       $sp, $sp, -0x38 */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0x00029183	/* sra         $s2, $v0, 6 */
	.word	0x02520018	/* mult        $s2, $s2 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42F900	/* lw          $v0, -0x700($v0) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x00028983	/* sra         $s1, $v0, 6 */
	.word	0xAFB60028	/* sw          $s6, 0x28($sp) */
	.word	0x0080B025	/* move        $s6, $a0 */
	.word	0xAFBF0034	/* sw          $ra, 0x34($sp) */
	.word	0xAFBE0030	/* sw          $fp, 0x30($sp) */
	.word	0xAFB7002C	/* sw          $s7, 0x2C($sp) */
	.word	0xAFB50024	/* sw          $s5, 0x24($sp) */
	.word	0x00001812	/* mflo        $v1 */
	.word	0xAFB40020	/* sw          $s4, 0x20($sp) */
	.word	0xAFB3001C	/* sw          $s3, 0x1C($sp) */
	.word	0x02310018	/* mult        $s1, $s1 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00652021	/* addu        $a0, $v1, $a1 */
	.word	0x00000000	/* nop */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00042300	/* sll         $a0, $a0, 12 */
	.word	0x00021303	/* sra         $v0, $v0, 12 */
	.word	0x24030096	/* addiu       $v1, $zero, 0x96 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C041B4E	/* lui         $a0, 0x1B4E */
	.word	0x348481B5	/* ori         $a0, $a0, 0x81B5 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00440018	/* mult        $v0, $a0 */
	.word	0x000217C3	/* sra         $v0, $v0, 31 */
	.word	0x00003010	/* mfhi        $a2 */
	.word	0x00061903	/* sra         $v1, $a2, 4 */
	.word	0x00622023	/* subu        $a0, $v1, $v0 */
	.word	0x04810003	/* bgez        $a0, . + 4 + (0x3 << 2) */
	.word	0x288200C1	/* slti        $v0, $a0, 0xC1 */
	.word	0x080106F5	/* j           func_80041BD4 */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x26430140	/* addiu       $v1, $s2, 0x140 */
	.word	0x240400C0	/* addiu       $a0, $zero, 0xC0 */
	.globl	func_80041BD4
func_80041BD4:
	.word	0x26430140	/* addiu       $v1, $s2, 0x140 */
	.word	0x262200F0	/* addiu       $v0, $s1, 0xF0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x00628825	/* or          $s1, $v1, $v0 */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x2442899C	/* addiu       $v0, $v0, -0x7664 */
	.word	0x0040B825	/* move        $s7, $v0 */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C4289A4	/* lw          $v0, -0x765C($v0) */
	.word	0x8EE30000	/* lw          $v1, 0x0($s7) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x3C025000	/* lui         $v0, 0x5000 */
	.word	0x3C1500FF	/* lui         $s5, 0xFF */
	.word	0x36B5FFFF	/* ori         $s5, $s5, 0xFFFF */
	.word	0x00622025	/* or          $a0, $v1, $v0 */
	.word	0x24130001	/* addiu       $s3, $zero, 0x1 */
	.word	0x3C1EFF00	/* lui         $fp, 0xFF00 */
	.word	0x24140014	/* addiu       $s4, $zero, 0x14 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x00000000	/* nop */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x3402C000	/* ori         $v0, $zero, 0xC000 */
	.word	0x02821021	/* addu        $v0, $s4, $v0 */
	.word	0x00628021	/* addu        $s0, $v1, $v0 */
	.word	0x24020004	/* addiu       $v0, $zero, 0x4 */
	.word	0xA2020003	/* sb          $v0, 0x3($s0) */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x00131880	/* sll         $v1, $s3, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0xAE110008	/* sw          $s1, 0x8($s0) */
	.word	0xAE040004	/* sw          $a0, 0x4($s0) */
	.word	0x8C42F100	/* lw          $v0, -0xF00($v0) */
	.word	0x00000000	/* nop */
	.word	0x00029183	/* sra         $s2, $v0, 6 */
	.word	0x02520018	/* mult        $s2, $s2 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x8C42F900	/* lw          $v0, -0x700($v0) */
	.word	0x26430140	/* addiu       $v1, $s2, 0x140 */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x00028983	/* sra         $s1, $v0, 6 */
	.word	0x262200F0	/* addiu       $v0, $s1, 0xF0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x02310018	/* mult        $s1, $s1 */
	.word	0x00628825	/* or          $s1, $v1, $v0 */
	.word	0xAE110010	/* sw          $s1, 0x10($s0) */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00852021	/* addu        $a0, $a0, $a1 */
	.word	0x00000000	/* nop */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00042300	/* sll         $a0, $a0, 12 */
	.word	0x00021303	/* sra         $v0, $v0, 12 */
	.word	0x24030100	/* addiu       $v1, $zero, 0x100 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00022083	/* sra         $a0, $v0, 2 */
	.word	0x04810003	/* bgez        $a0, . + 4 + (0x3 << 2) */
	.word	0x288200C1	/* slti        $v0, $a0, 0xC1 */
	.word	0x08010747	/* j           func_80041D1C */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240400C0	/* addiu       $a0, $zero, 0xC0 */
	.globl	func_80041D1C
func_80041D1C:
	.word	0x8EE30000	/* lw          $v1, 0x0($s7) */
	.word	0x8EE20008	/* lw          $v0, 0x8($s7) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x3C025000	/* lui         $v0, 0x5000 */
	.word	0x00622025	/* or          $a0, $v1, $v0 */
	.word	0xAE04000C	/* sw          $a0, 0xC($s0) */
	.word	0x8EC20000	/* lw          $v0, 0x0($s6) */
	.word	0x8E050000	/* lw          $a1, 0x0($s0) */
	.word	0x00551024	/* and         $v0, $v0, $s5 */
	.word	0x00BE2824	/* and         $a1, $a1, $fp */
	.word	0x00A22825	/* or          $a1, $a1, $v0 */
	.word	0xAE050000	/* sw          $a1, 0x0($s0) */
	.word	0x8EC30000	/* lw          $v1, 0x0($s6) */
	.word	0x02151024	/* and         $v0, $s0, $s5 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x26730001	/* addiu       $s3, $s3, 0x1 */
	.word	0x2A620200	/* slti        $v0, $s3, 0x200 */
	.word	0x26940014	/* addiu       $s4, $s4, 0x14 */
	.word	0x1440FFAD	/* bnez        $v0, . + 4 + (-0x53 << 2) */
	.word	0xAEC30000	/* sw          $v1, 0x0($s6) */
	.word	0x8FBF0034	/* lw          $ra, 0x34($sp) */
	.word	0x8FBE0030	/* lw          $fp, 0x30($sp) */
	.word	0x8FB7002C	/* lw          $s7, 0x2C($sp) */
	.word	0x8FB60028	/* lw          $s6, 0x28($sp) */
	.word	0x8FB50024	/* lw          $s5, 0x24($sp) */
	.word	0x8FB40020	/* lw          $s4, 0x20($sp) */
	.word	0x8FB3001C	/* lw          $s3, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0038	/* addiu       $sp, $sp, 0x38 */
	.globl	func_80041DAC
func_80041DAC:
	.word	0x27BDFFF0	/* addiu       $sp, $sp, -0x10 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F28	/* lw          $v0, -0x70D8($v0) */
	.word	0xAFB20008	/* sw          $s2, 0x8($sp) */
	.word	0xAFB10004	/* sw          $s1, 0x4($sp) */
	.word	0x00806825	/* move        $t5, $a0 */
	.word	0x104000AA	/* beqz        $v0, . + 4 + (0xAA << 2) */
	.word	0xAFB00000	/* sw          $s0, 0x0($sp) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F30	/* lw          $v1, -0x70D0($v1) */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x106000A4	/* beqz        $v1, . + 4 + (0xA4 << 2) */
	.word	0xAC228F28	/* sw          $v0, -0x70D8($at) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F0C	/* lw          $v1, -0x70F4($v1) */
	.word	0x00000000	/* nop */
	.word	0x28620020	/* slti        $v0, $v1, 0x20 */
	.word	0x1440000E	/* bnez        $v0, . + 4 + (0xE << 2) */
	.word	0x0060C825	/* move        $t9, $v1 */
	.word	0x28620040	/* slti        $v0, $v1, 0x40 */
	.word	0x1440000B	/* bnez        $v0, . + 4 + (0xB << 2) */
	.word	0x0003C843	/* sra         $t9, $v1, 1 */
	.word	0x28620080	/* slti        $v0, $v1, 0x80 */
	.word	0x14400008	/* bnez        $v0, . + 4 + (0x8 << 2) */
	.word	0x0003C883	/* sra         $t9, $v1, 2 */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x0003C8C3	/* sra         $t9, $v1, 3 */
	.word	0x28620200	/* slti        $v0, $v1, 0x200 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x0003C903	/* sra         $t9, $v1, 4 */
	.word	0x0003C943	/* sra         $t9, $v1, 5 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C050002	/* lui         $a1, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34A58B00	/* ori         $a1, $a1, 0x8B00 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00452821	/* addu        $a1, $v0, $a1 */
	.word	0x8CA40000	/* lw          $a0, 0x0($a1) */
	.word	0x8DA30000	/* lw          $v1, 0x0($t5) */
	.word	0x3C0700FF	/* lui         $a3, 0xFF */
	.word	0x34E7FFFF	/* ori         $a3, $a3, 0xFFFF */
	.word	0x3C06FF00	/* lui         $a2, 0xFF00 */
	.word	0x00862024	/* and         $a0, $a0, $a2 */
	.word	0x00671824	/* and         $v1, $v1, $a3 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xACA40000	/* sw          $a0, 0x0($a1) */
	.word	0x8DA30000	/* lw          $v1, 0x0($t5) */
	.word	0x00A72824	/* and         $a1, $a1, $a3 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00651825	/* or          $v1, $v1, $a1 */
	.word	0x3C0C00FF	/* lui         $t4, 0xFF */
	.word	0x358CFFFF	/* ori         $t4, $t4, 0xFFFF */
	.word	0xADA30000	/* sw          $v1, 0x0($t5) */
	.word	0x0040C025	/* move        $t8, $v0 */
	.word	0x00008825	/* move        $s1, $zero */
	.word	0x3C0FFF00	/* lui         $t7, 0xFF00 */
	.word	0x241200F0	/* addiu       $s2, $zero, 0xF0 */
	.word	0x00007025	/* move        $t6, $zero */
	.word	0x24100010	/* addiu       $s0, $zero, 0x10 */
	.word	0x03300018	/* mult        $t9, $s0 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x04410003	/* bgez        $v0, . + 4 + (0x3 << 2) */
	.word	0x000230C3	/* sra         $a2, $v0, 3 */
	.word	0x24420007	/* addiu       $v0, $v0, 0x7 */
	.word	0x000230C3	/* sra         $a2, $v0, 3 */
	.word	0x28C200F0	/* slti        $v0, $a2, 0xF0 */
	.word	0x10400061	/* beqz        $v0, . + 4 + (0x61 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F24	/* lw          $v0, -0x70DC($v0) */
	.word	0x00000000	/* nop */
	.word	0x04410004	/* bgez        $v0, . + 4 + (0x4 << 2) */
	.word	0x24C50004	/* addiu       $a1, $a2, 0x4 */
	.word	0x24C5FFFC	/* addiu       $a1, $a2, -0x4 */
	.word	0x080107C5	/* j           func_80041F14 */
	.word	0x24C60004	/* addiu       $a2, $a2, 0x4 */
	.word	0x24C6FFFC	/* addiu       $a2, $a2, -0x4 */
	.globl	func_80041F14
func_80041F14:
	.word	0x3C020002	/* lui         $v0, 0x2 */
	.word	0x34428680	/* ori         $v0, $v0, 0x8680 */
	.word	0x01C21021	/* addu        $v0, $t6, $v0 */
	.word	0x03025821	/* addu        $t3, $t8, $v0 */
	.word	0x00A04025	/* move        $t0, $a1 */
	.word	0x00C01825	/* move        $v1, $a2 */
	.word	0x24C600F0	/* addiu       $a2, $a2, 0xF0 */
	.word	0x24A500F0	/* addiu       $a1, $a1, 0xF0 */
	.word	0xA5650012	/* sh          $a1, 0x12($t3) */
	.word	0xA565000A	/* sh          $a1, 0xA($t3) */
	.word	0xA5660022	/* sh          $a2, 0x22($t3) */
	.word	0xA566001A	/* sh          $a2, 0x1A($t3) */
	.word	0x02434823	/* subu        $t1, $s2, $v1 */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x006F1824	/* and         $v1, $v1, $t7 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x016C1824	/* and         $v1, $t3, $t4 */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x004F1024	/* and         $v0, $v0, $t7 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x348486A4	/* ori         $a0, $a0, 0x86A4 */
	.word	0x01C42021	/* addu        $a0, $t6, $a0 */
	.word	0xADA20000	/* sw          $v0, 0x0($t5) */
	.word	0x03045821	/* addu        $t3, $t8, $a0 */
	.word	0xA5650012	/* sh          $a1, 0x12($t3) */
	.word	0xA565000A	/* sh          $a1, 0xA($t3) */
	.word	0xA5660022	/* sh          $a2, 0x22($t3) */
	.word	0xA566001A	/* sh          $a2, 0x1A($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x006F1824	/* and         $v1, $v1, $t7 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x016C1824	/* and         $v1, $t3, $t4 */
	.word	0x3C070002	/* lui         $a3, 0x2 */
	.word	0x004F1024	/* and         $v0, $v0, $t7 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x34E788C0	/* ori         $a3, $a3, 0x88C0 */
	.word	0x01C73821	/* addu        $a3, $t6, $a3 */
	.word	0xADA20000	/* sw          $v0, 0x0($t5) */
	.word	0x03075821	/* addu        $t3, $t8, $a3 */
	.word	0x02484023	/* subu        $t0, $s2, $t0 */
	.word	0xA5680012	/* sh          $t0, 0x12($t3) */
	.word	0xA568000A	/* sh          $t0, 0xA($t3) */
	.word	0xA5690022	/* sh          $t1, 0x22($t3) */
	.word	0xA569001A	/* sh          $t1, 0x1A($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x006F1824	/* and         $v1, $v1, $t7 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x016C1824	/* and         $v1, $t3, $t4 */
	.word	0x3C0A0002	/* lui         $t2, 0x2 */
	.word	0x004F1024	/* and         $v0, $v0, $t7 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x354A88E4	/* ori         $t2, $t2, 0x88E4 */
	.word	0x01CA5021	/* addu        $t2, $t6, $t2 */
	.word	0xADA20000	/* sw          $v0, 0x0($t5) */
	.word	0x030A5821	/* addu        $t3, $t8, $t2 */
	.word	0xA5680012	/* sh          $t0, 0x12($t3) */
	.word	0xA568000A	/* sh          $t0, 0xA($t3) */
	.word	0xA5690022	/* sh          $t1, 0x22($t3) */
	.word	0xA569001A	/* sh          $t1, 0x1A($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x006F1824	/* and         $v1, $v1, $t7 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x8DA30000	/* lw          $v1, 0x0($t5) */
	.word	0x016C1024	/* and         $v0, $t3, $t4 */
	.word	0x006F1824	/* and         $v1, $v1, $t7 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x26310001	/* addiu       $s1, $s1, 0x1 */
	.word	0x2A220008	/* slti        $v0, $s1, 0x8 */
	.word	0x25CE0048	/* addiu       $t6, $t6, 0x48 */
	.word	0x26100010	/* addiu       $s0, $s0, 0x10 */
	.word	0x1440FF96	/* bnez        $v0, . + 4 + (-0x6A << 2) */
	.word	0xADA30000	/* sw          $v1, 0x0($t5) */
	.word	0x8FB20008	/* lw          $s2, 0x8($sp) */
	.word	0x8FB10004	/* lw          $s1, 0x4($sp) */
	.word	0x8FB00000	/* lw          $s0, 0x0($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0010	/* addiu       $sp, $sp, 0x10 */
	.globl	func_80042084
func_80042084:
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C427174	/* lw          $v0, 0x7174($v0) */
	.word	0x3C03800C	/* lui         $v1, 0x800C */
	.word	0x246389DC	/* addiu       $v1, $v1, -0x7624 */
	.word	0x8C65FFF4	/* lw          $a1, -0xC($v1) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0xA02289E0	/* sb          $v0, -0x7620($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0xA02289E1	/* sb          $v0, -0x761F($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0xA02289E2	/* sb          $v0, -0x761E($at) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C07FF00	/* lui         $a3, 0xFF00 */
	.word	0x00A72824	/* and         $a1, $a1, $a3 */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00A22825	/* or          $a1, $a1, $v0 */
	.word	0xAC65FFF4	/* sw          $a1, -0xC($v1) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x2463FFF4	/* addiu       $v1, $v1, -0xC */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00471024	/* and         $v0, $v0, $a3 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.globl	func_800420F0
func_800420F0:
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429070	/* lw          $v0, -0x6F90($v0) */
	.word	0x8C638F0C	/* lw          $v1, -0x70F4($v1) */
	.word	0x3C078015	/* lui         $a3, 0x8015 */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x3C0251EB	/* lui         $v0, 0x51EB */
	.word	0x3442851F	/* ori         $v0, $v0, 0x851F */
	.word	0x3C058015	/* lui         $a1, 0x8015 */
	.word	0x24A5F100	/* addiu       $a1, $a1, -0xF00 */
	.word	0x24E7F900	/* addiu       $a3, $a3, -0x700 */
	.word	0x00004025	/* move        $t0, $zero */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x24420900	/* addiu       $v0, $v0, 0x900 */
	.word	0x24460400	/* addiu       $a2, $v0, 0x400 */
	.word	0x00402025	/* move        $a0, $v0 */
	.word	0x00031FC3	/* sra         $v1, $v1, 31 */
	.word	0x00004810	/* mfhi        $t1 */
	.word	0x00091143	/* sra         $v0, $t1, 5 */
	.word	0x00431823	/* subu        $v1, $v0, $v1 */
	.word	0x84820000	/* lh          $v0, 0x0($a0) */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x24840002	/* addiu       $a0, $a0, 0x2 */
	.word	0x24C60002	/* addiu       $a2, $a2, 0x2 */
	.word	0x24A50004	/* addiu       $a1, $a1, 0x4 */
	.word	0x00004812	/* mflo        $t1 */
	.word	0x00091203	/* sra         $v0, $t1, 8 */
	.word	0xACA2FFFC	/* sw          $v0, -0x4($a1) */
	.word	0x84C2FFFE	/* lh          $v0, -0x2($a2) */
	.word	0x00000000	/* nop */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x00004812	/* mflo        $t1 */
	.word	0x00091203	/* sra         $v0, $t1, 8 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.word	0x29020200	/* slti        $v0, $t0, 0x200 */
	.word	0x1440FFEF	/* bnez        $v0, . + 4 + (-0x11 << 2) */
	.word	0x24E70004	/* addiu       $a3, $a3, 0x4 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_800421A0
func_800421A0:
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F00	/* lw          $v0, -0x7100($v0) */
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8C638F34	/* lw          $v1, -0x70CC($v1) */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x2C620018	/* sltiu       $v0, $v1, 0x18 */
	.word	0x104002CC	/* beqz        $v0, . + 4 + (0x2CC << 2) */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C228600	/* lw          $v0, -0x7A00($at) */
	.word	0x00000000	/* nop */
	.word	0x00400008	/* jr          $v0 */
	.word	0x00000000	/* nop */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429018	/* lw          $v0, -0x6FE8($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63901C	/* lw          $v1, -0x6FE4($v1) */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C849020	/* lw          $a0, -0x6FE0($a0) */
	.word	0xAC23BE84	/* sw          $v1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0xAC24BE88	/* sw          $a0, -0x4178($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE94	/* lw          $v1, -0x416C($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAC23BE94	/* sw          $v1, -0x416C($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0xAC228978	/* sw          $v0, -0x7688($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE88	/* lw          $a0, -0x4178($a0) */
	.word	0xAC23897C	/* sw          $v1, -0x7684($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x8CA59024	/* lw          $a1, -0x6FDC($a1) */
	.word	0xAC248980	/* sw          $a0, -0x7680($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068008	/* lui         $a2, 0x8008 */
	.word	0x8CC69028	/* lw          $a2, -0x6FD8($a2) */
	.word	0xAC25BE80	/* sw          $a1, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078008	/* lui         $a3, 0x8008 */
	.word	0x8CE7902C	/* lw          $a3, -0x6FD4($a3) */
	.word	0xAC26BE84	/* sw          $a2, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0xAC27BE88	/* sw          $a3, -0x4178($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE94	/* lw          $v1, -0x416C($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAC23BE94	/* sw          $v1, -0x416C($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0xAC228984	/* sw          $v0, -0x767C($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE88	/* lw          $a0, -0x4178($a0) */
	.word	0xAC238988	/* sw          $v1, -0x7678($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x08010B41	/* j           func_80042D04 */
	.word	0xAC24898C	/* sw          $a0, -0x7674($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429018	/* lw          $v0, -0x6FE8($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63901C	/* lw          $v1, -0x6FE4($v1) */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C849020	/* lw          $a0, -0x6FE0($a0) */
	.word	0xAC23BE84	/* sw          $v1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0xAC24BE88	/* sw          $a0, -0x4178($at) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22BE8C	/* sw          $v0, -0x4174($at) */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C848F08	/* lw          $a0, -0x70F8($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE94	/* lw          $v0, -0x416C($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x00042202	/* srl         $a0, $a0, 8 */
	.word	0x8C63BE90	/* lw          $v1, -0x4170($v1) */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x080108F4	/* j           func_800423D0 */
	.word	0x2463FFE2	/* addiu       $v1, $v1, -0x1E */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429018	/* lw          $v0, -0x6FE8($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63901C	/* lw          $v1, -0x6FE4($v1) */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C849020	/* lw          $a0, -0x6FE0($a0) */
	.word	0xAC23BE84	/* sw          $v1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0xAC24BE88	/* sw          $a0, -0x4178($at) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22BE8C	/* sw          $v0, -0x4174($at) */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C848F08	/* lw          $a0, -0x70F8($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE90	/* lw          $v1, -0x4170($v1) */
	.word	0x8C42BE94	/* lw          $v0, -0x416C($v0) */
	.word	0x00042202	/* srl         $a0, $a0, 8 */
	.word	0x2463FFEC	/* addiu       $v1, $v1, -0x14 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.globl	func_800423D0
func_800423D0:
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22BE94	/* sw          $v0, -0x416C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAC23BE90	/* sw          $v1, -0x4170($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0xAC228978	/* sw          $v0, -0x7688($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE88	/* lw          $a0, -0x4178($a0) */
	.word	0xAC23897C	/* sw          $v1, -0x7684($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x08010B41	/* j           func_80042D04 */
	.word	0xAC248980	/* sw          $a0, -0x7680($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429018	/* lw          $v0, -0x6FE8($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63901C	/* lw          $v1, -0x6FE4($v1) */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C849020	/* lw          $a0, -0x6FE0($a0) */
	.word	0xAC23BE84	/* sw          $v1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0xAC24BE88	/* sw          $a0, -0x4178($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE94	/* lw          $v1, -0x416C($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAC23BE94	/* sw          $v1, -0x416C($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0xAC228978	/* sw          $v0, -0x7688($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE88	/* lw          $a0, -0x4178($a0) */
	.word	0xAC23897C	/* sw          $v1, -0x7684($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x8CA59024	/* lw          $a1, -0x6FDC($a1) */
	.word	0xAC248980	/* sw          $a0, -0x7680($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068008	/* lui         $a2, 0x8008 */
	.word	0x8CC69028	/* lw          $a2, -0x6FD8($a2) */
	.word	0xAC25BE80	/* sw          $a1, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078008	/* lui         $a3, 0x8008 */
	.word	0x8CE7902C	/* lw          $a3, -0x6FD4($a3) */
	.word	0xAC26BE84	/* sw          $a2, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x08010A15	/* j           func_80042854 */
	.word	0xAC27BE88	/* sw          $a3, -0x4178($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429018	/* lw          $v0, -0x6FE8($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63901C	/* lw          $v1, -0x6FE4($v1) */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C849020	/* lw          $a0, -0x6FE0($a0) */
	.word	0xAC23BE84	/* sw          $v1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x24120014	/* addiu       $s2, $zero, 0x14 */
	.word	0x00008825	/* move        $s1, $zero */
	.word	0xAC24BE88	/* sw          $a0, -0x4178($at) */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0x00008025	/* move        $s0, $zero */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE94	/* lw          $v1, -0x416C($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0xAC23BE94	/* sw          $v1, -0x416C($at) */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0x26310001	/* addiu       $s1, $s1, 0x1 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0xAC228978	/* sw          $v0, -0x7688($at) */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0xAC23897C	/* sw          $v1, -0x7684($at) */
	.word	0x8C84BE88	/* lw          $a0, -0x4178($a0) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE94	/* lw          $v0, -0x416C($v0) */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0xAC248980	/* sw          $a0, -0x7680($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00521021	/* addu        $v0, $v0, $s2 */
	.word	0xAC22BE94	/* sw          $v0, -0x416C($at) */
	.word	0x2A220006	/* slti        $v0, $s1, 0x6 */
	.word	0x1440FFE8	/* bnez        $v0, . + 4 + (-0x18 << 2) */
	.word	0x2610000C	/* addiu       $s0, $s0, 0xC */
	.word	0x08010B41	/* j           func_80042D04 */
	.word	0x00000000	/* nop */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429018	/* lw          $v0, -0x6FE8($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63901C	/* lw          $v1, -0x6FE4($v1) */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C849020	/* lw          $a0, -0x6FE0($a0) */
	.word	0xAC23BE84	/* sw          $v1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x24120014	/* addiu       $s2, $zero, 0x14 */
	.word	0x00008825	/* move        $s1, $zero */
	.word	0xAC24BE88	/* sw          $a0, -0x4178($at) */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0x00008025	/* move        $s0, $zero */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE94	/* lw          $v1, -0x416C($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0xAC23BE94	/* sw          $v1, -0x416C($at) */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0x26310001	/* addiu       $s1, $s1, 0x1 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0xAC228978	/* sw          $v0, -0x7688($at) */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0xAC23897C	/* sw          $v1, -0x7684($at) */
	.word	0x8C84BE88	/* lw          $a0, -0x4178($a0) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE94	/* lw          $v0, -0x416C($v0) */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0xAC248980	/* sw          $a0, -0x7680($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00521021	/* addu        $v0, $v0, $s2 */
	.word	0xAC22BE94	/* sw          $v0, -0x416C($at) */
	.word	0x2A220006	/* slti        $v0, $s1, 0x6 */
	.word	0x1440FFE8	/* bnez        $v0, . + 4 + (-0x18 << 2) */
	.word	0x2610000C	/* addiu       $s0, $s0, 0xC */
	.word	0x08010B41	/* j           func_80042D04 */
	.word	0x00000000	/* nop */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429018	/* lw          $v0, -0x6FE8($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63901C	/* lw          $v1, -0x6FE4($v1) */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C849020	/* lw          $a0, -0x6FE0($a0) */
	.word	0xAC23BE84	/* sw          $v1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x2412000A	/* addiu       $s2, $zero, 0xA */
	.word	0xAC24BE88	/* sw          $a0, -0x4178($at) */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0x00008825	/* move        $s1, $zero */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C848F08	/* lw          $a0, -0x70F8($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE94	/* lw          $v0, -0x416C($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x00042202	/* srl         $a0, $a0, 8 */
	.word	0x8C63BE90	/* lw          $v1, -0x4170($v1) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0xAC22BE94	/* sw          $v0, -0x416C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x2463FFEC	/* addiu       $v1, $v1, -0x14 */
	.word	0xAC23BE90	/* sw          $v1, -0x4170($at) */
	.word	0x00008025	/* move        $s0, $zero */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0x26310001	/* addiu       $s1, $s1, 0x1 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0xAC228978	/* sw          $v0, -0x7688($at) */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0xAC23897C	/* sw          $v1, -0x7684($at) */
	.word	0x8C84BE88	/* lw          $a0, -0x4178($a0) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE94	/* lw          $v0, -0x416C($v0) */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0xAC248980	/* sw          $a0, -0x7680($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00521021	/* addu        $v0, $v0, $s2 */
	.word	0xAC22BE94	/* sw          $v0, -0x416C($at) */
	.word	0x2A220003	/* slti        $v0, $s1, 0x3 */
	.word	0x1440FFE8	/* bnez        $v0, . + 4 + (-0x18 << 2) */
	.word	0x2610000C	/* addiu       $s0, $s0, 0xC */
	.word	0x08010B41	/* j           func_80042D04 */
	.word	0x00000000	/* nop */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429018	/* lw          $v0, -0x6FE8($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63901C	/* lw          $v1, -0x6FE4($v1) */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C849020	/* lw          $a0, -0x6FE0($a0) */
	.word	0xAC23BE84	/* sw          $v1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0xAC24BE88	/* sw          $a0, -0x4178($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE94	/* lw          $v1, -0x416C($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAC23BE94	/* sw          $v1, -0x416C($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0x3C05800C	/* lui         $a1, 0x800C */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE88	/* lw          $a0, -0x4178($a0) */
	.word	0x24A58978	/* addiu       $a1, $a1, -0x7688 */
	.word	0x24420014	/* addiu       $v0, $v0, 0x14 */
	.word	0xACA20000	/* sw          $v0, 0x0($a1) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x24630014	/* addiu       $v1, $v1, 0x14 */
	.word	0xAC23897C	/* sw          $v1, -0x7684($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x24840014	/* addiu       $a0, $a0, 0x14 */
	.word	0xAC248980	/* sw          $a0, -0x7680($at) */
	.word	0x28420100	/* slti        $v0, $v0, 0x100 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0xACA20000	/* sw          $v0, 0x0($a1) */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x28820100	/* slti        $v0, $a0, 0x100 */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0xAC22897C	/* sw          $v0, -0x7684($at) */
	.word	0x28820100	/* slti        $v0, $a0, 0x100 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0xAC228980	/* sw          $v0, -0x7680($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429024	/* lw          $v0, -0x6FDC($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C639028	/* lw          $v1, -0x6FD8($v1) */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C84902C	/* lw          $a0, -0x6FD4($a0) */
	.word	0xAC23BE84	/* sw          $v1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC24BE88	/* sw          $a0, -0x4178($at) */
	.globl	func_80042854
func_80042854:
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0x00000000	/* nop */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE94	/* lw          $v1, -0x416C($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAC23BE94	/* sw          $v1, -0x416C($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x24420014	/* addiu       $v0, $v0, 0x14 */
	.word	0xAC228984	/* sw          $v0, -0x767C($at) */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE88	/* lw          $a0, -0x4178($a0) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x24630014	/* addiu       $v1, $v1, 0x14 */
	.word	0xAC238988	/* sw          $v1, -0x7678($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x24840014	/* addiu       $a0, $a0, 0x14 */
	.word	0xAC24898C	/* sw          $a0, -0x7674($at) */
	.word	0x28420100	/* slti        $v0, $v0, 0x100 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0xAC228984	/* sw          $v0, -0x767C($at) */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x28820100	/* slti        $v0, $a0, 0x100 */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0xAC228988	/* sw          $v0, -0x7678($at) */
	.word	0x28820100	/* slti        $v0, $a0, 0x100 */
	.word	0x14400104	/* bnez        $v0, . + 4 + (0x104 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x08010B41	/* j           func_80042D04 */
	.word	0xAC22898C	/* sw          $v0, -0x7674($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429018	/* lw          $v0, -0x6FE8($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63901C	/* lw          $v1, -0x6FE4($v1) */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C849020	/* lw          $a0, -0x6FE0($a0) */
	.word	0xAC23BE84	/* sw          $v1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0xAC24BE88	/* sw          $a0, -0x4178($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE94	/* lw          $v1, -0x416C($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAC23BE94	/* sw          $v1, -0x416C($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0xAC228978	/* sw          $v0, -0x7688($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE88	/* lw          $a0, -0x4178($a0) */
	.word	0xAC23897C	/* sw          $v1, -0x7684($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x8CA59030	/* lw          $a1, -0x6FD0($a1) */
	.word	0xAC248980	/* sw          $a0, -0x7680($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068008	/* lui         $a2, 0x8008 */
	.word	0x8CC69034	/* lw          $a2, -0x6FCC($a2) */
	.word	0xAC25BE80	/* sw          $a1, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078008	/* lui         $a3, 0x8008 */
	.word	0x8CE79038	/* lw          $a3, -0x6FC8($a3) */
	.word	0xAC26BE84	/* sw          $a2, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0xAC27BE88	/* sw          $a3, -0x4178($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE94	/* lw          $v1, -0x416C($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAC23BE94	/* sw          $v1, -0x416C($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0xAC228990	/* sw          $v0, -0x7670($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE88	/* lw          $a0, -0x4178($a0) */
	.word	0xAC238994	/* sw          $v1, -0x766C($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x08010B41	/* j           func_80042D04 */
	.word	0xAC248998	/* sw          $a0, -0x7668($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429018	/* lw          $v0, -0x6FE8($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63901C	/* lw          $v1, -0x6FE4($v1) */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C849020	/* lw          $a0, -0x6FE0($a0) */
	.word	0xAC23BE84	/* sw          $v1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0xAC24BE88	/* sw          $a0, -0x4178($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE94	/* lw          $v1, -0x416C($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAC23BE94	/* sw          $v1, -0x416C($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0xAC228978	/* sw          $v0, -0x7688($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE88	/* lw          $a0, -0x4178($a0) */
	.word	0xAC23897C	/* sw          $v1, -0x7684($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x8CA5903C	/* lw          $a1, -0x6FC4($a1) */
	.word	0xAC248980	/* sw          $a0, -0x7680($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068008	/* lui         $a2, 0x8008 */
	.word	0x8CC69040	/* lw          $a2, -0x6FC0($a2) */
	.word	0xAC25BE80	/* sw          $a1, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078008	/* lui         $a3, 0x8008 */
	.word	0x8CE79044	/* lw          $a3, -0x6FBC($a3) */
	.word	0xAC26BE84	/* sw          $a2, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x08010AC1	/* j           func_80042B04 */
	.word	0xAC27BE88	/* sw          $a3, -0x4178($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C42903C	/* lw          $v0, -0x6FC4($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C639040	/* lw          $v1, -0x6FC0($v1) */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C849044	/* lw          $a0, -0x6FBC($a0) */
	.word	0xAC23BE84	/* sw          $v1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC24BE88	/* sw          $a0, -0x4178($at) */
	.globl	func_80042B04
func_80042B04:
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0x00000000	/* nop */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE94	/* lw          $v1, -0x416C($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAC23BE94	/* sw          $v1, -0x416C($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0xAC22899C	/* sw          $v0, -0x7664($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE88	/* lw          $a0, -0x4178($a0) */
	.word	0xAC2389A0	/* sw          $v1, -0x7660($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x08010B41	/* j           func_80042D04 */
	.word	0xAC2489A4	/* sw          $a0, -0x765C($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429060	/* lw          $v0, -0x6FA0($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C639064	/* lw          $v1, -0x6F9C($v1) */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C849068	/* lw          $a0, -0x6F98($a0) */
	.word	0xAC23BE84	/* sw          $v1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0xAC24BE88	/* sw          $a0, -0x4178($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE94	/* lw          $v1, -0x416C($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAC23BE94	/* sw          $v1, -0x416C($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0xAC2289C0	/* sw          $v0, -0x7640($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE88	/* lw          $a0, -0x4178($a0) */
	.word	0xAC2389C4	/* sw          $v1, -0x763C($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x8CA59048	/* lw          $a1, -0x6FB8($a1) */
	.word	0xAC2489C8	/* sw          $a0, -0x7638($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068008	/* lui         $a2, 0x8008 */
	.word	0x8CC6904C	/* lw          $a2, -0x6FB4($a2) */
	.word	0xAC25BE80	/* sw          $a1, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078008	/* lui         $a3, 0x8008 */
	.word	0x8CE79050	/* lw          $a3, -0x6FB0($a3) */
	.word	0xAC26BE84	/* sw          $a2, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0xAC27BE88	/* sw          $a3, -0x4178($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE94	/* lw          $v1, -0x416C($v1) */
	.word	0x24420400	/* addiu       $v0, $v0, 0x400 */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAC23BE94	/* sw          $v1, -0x416C($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0xAC2289A8	/* sw          $v0, -0x7658($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE88	/* lw          $a0, -0x4178($a0) */
	.word	0xAC2389AC	/* sw          $v1, -0x7654($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x8CA59054	/* lw          $a1, -0x6FAC($a1) */
	.word	0xAC2489B0	/* sw          $a0, -0x7650($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068008	/* lui         $a2, 0x8008 */
	.word	0x8CC69058	/* lw          $a2, -0x6FA8($a2) */
	.word	0xAC25BE80	/* sw          $a1, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078008	/* lui         $a3, 0x8008 */
	.word	0x8CE7905C	/* lw          $a3, -0x6FA4($a3) */
	.word	0xAC26BE84	/* sw          $a2, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0xAC27BE88	/* sw          $a3, -0x4178($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE94	/* lw          $v1, -0x416C($v1) */
	.word	0x24420400	/* addiu       $v0, $v0, 0x400 */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAC23BE94	/* sw          $v1, -0x416C($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0xAC2289B4	/* sw          $v0, -0x764C($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE88	/* lw          $a0, -0x4178($a0) */
	.word	0xAC2389B8	/* sw          $v1, -0x7648($at) */
	.word	0x3C01800C	/* lui         $at, 0x800C */
	.word	0xAC2489BC	/* sw          $a0, -0x7644($at) */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	func_80042D1C
func_80042D1C:
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x27BDFFC0	/* addiu       $sp, $sp, -0x40 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0xAFB60030	/* sw          $s6, 0x30($sp) */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x0080B025	/* move        $s6, $a0 */
	.word	0x3C040001	/* lui         $a0, 0x1 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34849800	/* ori         $a0, $a0, 0x9800 */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0xAFBE0038	/* sw          $fp, 0x38($sp) */
	.word	0xAFB70034	/* sw          $s7, 0x34($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0064A021	/* addu        $s4, $v1, $a0 */
	.word	0x3C178015	/* lui         $s7, 0x8015 */
	.word	0x3C1E00FF	/* lui         $fp, 0xFF */
	.word	0x3C13800C	/* lui         $s3, 0x800C */
	.word	0xAFB5002C	/* sw          $s5, 0x2C($sp) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x26900020	/* addiu       $s0, $s4, 0x20 */
	.word	0x0000A825	/* move        $s5, $zero */
	.word	0x26738978	/* addiu       $s3, $s3, -0x7688 */
	.word	0x37DEFFFF	/* ori         $fp, $fp, 0xFFFF */
	.word	0x26F7F100	/* addiu       $s7, $s7, -0xF00 */
	.word	0xAFBF003C	/* sw          $ra, 0x3C($sp) */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0x3C0AFF00	/* lui         $t2, 0xFF00 */
	.word	0x8EE20000	/* lw          $v0, 0x0($s7) */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00028983	/* sra         $s1, $v0, 6 */
	.word	0x02310018	/* mult        $s1, $s1 */
	.word	0x00151080	/* sll         $v0, $s5, 2 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C22F900	/* lw          $v0, -0x700($at) */
	.word	0xAFAA0010	/* sw          $t2, 0x10($sp) */
	.word	0x00029183	/* sra         $s2, $v0, 6 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x02520018	/* mult        $s2, $s2 */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00652021	/* addu        $a0, $v1, $a1 */
	.word	0x8FAA0010	/* lw          $t2, 0x10($sp) */
	.word	0x00024A83	/* sra         $t1, $v0, 10 */
	.word	0x15200002	/* bnez        $t1, . + 4 + (0x2 << 2) */
	.word	0x24020008	/* addiu       $v0, $zero, 0x8 */
	.word	0x24090001	/* addiu       $t1, $zero, 0x1 */
	.word	0xA202FFE3	/* sb          $v0, -0x1D($s0) */
	.word	0x24020038	/* addiu       $v0, $zero, 0x38 */
	.word	0xA202FFE7	/* sb          $v0, -0x19($s0) */
	.word	0x8E640004	/* lw          $a0, 0x4($s3) */
	.word	0x8E630008	/* lw          $v1, 0x8($s3) */
	.word	0x8E620000	/* lw          $v0, 0x0($s3) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x3C033A00	/* lui         $v1, 0x3A00 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAE02FFE4	/* sw          $v0, -0x1C($s0) */
	.word	0x8E640010	/* lw          $a0, 0x10($s3) */
	.word	0x8E620014	/* lw          $v0, 0x14($s3) */
	.word	0x8E63000C	/* lw          $v1, 0xC($s3) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE03FFEC	/* sw          $v1, -0x14($s0) */
	.word	0x8E640004	/* lw          $a0, 0x4($s3) */
	.word	0x8E620008	/* lw          $v0, 0x8($s3) */
	.word	0x8E630000	/* lw          $v1, 0x0($s3) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE03FFF4	/* sw          $v1, -0xC($s0) */
	.word	0x2524FF10	/* addiu       $a0, $t1, -0xF0 */
	.word	0x2525FEC0	/* addiu       $a1, $t1, -0x140 */
	.word	0x02252823	/* subu        $a1, $s1, $a1 */
	.word	0x02442023	/* subu        $a0, $s2, $a0 */
	.word	0x00042400	/* sll         $a0, $a0, 16 */
	.word	0x30A5FFFF	/* andi        $a1, $a1, 0xFFFF */
	.word	0x8E680014	/* lw          $t0, 0x14($s3) */
	.word	0x8E66000C	/* lw          $a2, 0xC($s3) */
	.word	0x8E670010	/* lw          $a3, 0x10($s3) */
	.word	0x00A41025	/* or          $v0, $a1, $a0 */
	.word	0xAE02FFE8	/* sw          $v0, -0x18($s0) */
	.word	0x252200F0	/* addiu       $v0, $t1, 0xF0 */
	.word	0x25230140	/* addiu       $v1, $t1, 0x140 */
	.word	0x02231821	/* addu        $v1, $s1, $v1 */
	.word	0x02421021	/* addu        $v0, $s2, $v0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x00073A00	/* sll         $a3, $a3, 8 */
	.word	0x00642025	/* or          $a0, $v1, $a0 */
	.word	0x00084400	/* sll         $t0, $t0, 16 */
	.word	0x00C73025	/* or          $a2, $a2, $a3 */
	.word	0x00C83025	/* or          $a2, $a2, $t0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x00A22825	/* or          $a1, $a1, $v0 */
	.word	0xAE05FFF8	/* sw          $a1, -0x8($s0) */
	.word	0xAE030000	/* sw          $v1, 0x0($s0) */
	.word	0xAE06FFFC	/* sw          $a2, -0x4($s0) */
	.word	0xAE04FFF0	/* sw          $a0, -0x10($s0) */
	.word	0x8EC20000	/* lw          $v0, 0x0($s6) */
	.word	0x8E830000	/* lw          $v1, 0x0($s4) */
	.word	0x005E1024	/* and         $v0, $v0, $fp */
	.word	0x006A1824	/* and         $v1, $v1, $t2 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE830000	/* sw          $v1, 0x0($s4) */
	.word	0x8EC70000	/* lw          $a3, 0x0($s6) */
	.word	0x029E1024	/* and         $v0, $s4, $fp */
	.word	0x00EA3824	/* and         $a3, $a3, $t2 */
	.word	0x00E23825	/* or          $a3, $a3, $v0 */
	.word	0x26B50001	/* addiu       $s5, $s5, 0x1 */
	.word	0x2AA20200	/* slti        $v0, $s5, 0x200 */
	.word	0x26940024	/* addiu       $s4, $s4, 0x24 */
	.word	0x26F70004	/* addiu       $s7, $s7, 0x4 */
	.word	0x26100024	/* addiu       $s0, $s0, 0x24 */
	.word	0x1440FFA0	/* bnez        $v0, . + 4 + (-0x60 << 2) */
	.word	0xAEC70000	/* sw          $a3, 0x0($s6) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C430000	/* lw          $v1, 0x0($v0) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00E62024	/* and         $a0, $a3, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0xAC430000	/* sw          $v1, 0x0($v0) */
	.word	0x8EC30000	/* lw          $v1, 0x0($s6) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAEC30000	/* sw          $v1, 0x0($s6) */
	.word	0x8FBF003C	/* lw          $ra, 0x3C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x8FB5002C	/* lw          $s5, 0x2C($sp) */
	.word	0x8FB60030	/* lw          $s6, 0x30($sp) */
	.word	0x8FB70034	/* lw          $s7, 0x34($sp) */
	.word	0x8FBE0038	/* lw          $fp, 0x38($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0040	/* addiu       $sp, $sp, 0x40 */
	.globl	func_80042FD0
func_80042FD0:
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42F100	/* lw          $v0, -0xF00($v0) */
	.word	0x27BDFF90	/* addiu       $sp, $sp, -0x70 */
	.word	0xAFB20050	/* sw          $s2, 0x50($sp) */
	.word	0xAFB5005C	/* sw          $s5, 0x5C($sp) */
	.word	0x00029183	/* sra         $s2, $v0, 6 */
	.word	0x2A42FEDE	/* slti        $v0, $s2, -0x122 */
	.word	0x0080A825	/* move        $s5, $a0 */
	.word	0xAFBF006C	/* sw          $ra, 0x6C($sp) */
	.word	0xAFBE0068	/* sw          $fp, 0x68($sp) */
	.word	0xAFB70064	/* sw          $s7, 0x64($sp) */
	.word	0xAFB60060	/* sw          $s6, 0x60($sp) */
	.word	0xAFB40058	/* sw          $s4, 0x58($sp) */
	.word	0xAFB30054	/* sw          $s3, 0x54($sp) */
	.word	0xAFB1004C	/* sw          $s1, 0x4C($sp) */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0xAFB00048	/* sw          $s0, 0x48($sp) */
	.word	0x08010C0B	/* j           func_8004302C */
	.word	0x2412FEDE	/* addiu       $s2, $zero, -0x122 */
	.word	0x2A420123	/* slti        $v0, $s2, 0x123 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24120122	/* addiu       $s2, $zero, 0x122 */
	.globl	func_8004302C
func_8004302C:
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42F900	/* lw          $v0, -0x700($v0) */
	.word	0x00000000	/* nop */
	.word	0x00028983	/* sra         $s1, $v0, 6 */
	.word	0x2A22FF2E	/* slti        $v0, $s1, -0xD2 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x2A2200D3	/* slti        $v0, $s1, 0xD3 */
	.word	0x08010C17	/* j           func_8004305C */
	.word	0x2411FF2E	/* addiu       $s1, $zero, -0xD2 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x26430140	/* addiu       $v1, $s2, 0x140 */
	.word	0x241100D2	/* addiu       $s1, $zero, 0xD2 */
	.globl	func_8004305C
func_8004305C:
	.word	0x26430140	/* addiu       $v1, $s2, 0x140 */
	.word	0x02520018	/* mult        $s2, $s2 */
	.word	0x262200F0	/* addiu       $v0, $s1, 0xF0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAFA30018	/* sw          $v1, 0x18($sp) */
	.word	0x3C05800C	/* lui         $a1, 0x800C */
	.word	0x8CA5897C	/* lw          $a1, -0x7684($a1) */
	.word	0x3C03800C	/* lui         $v1, 0x800C */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C428980	/* lw          $v0, -0x7680($v0) */
	.word	0x8C638978	/* lw          $v1, -0x7688($v1) */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x00052A00	/* sll         $a1, $a1, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x02310018	/* mult        $s1, $s1 */
	.word	0x00651825	/* or          $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x3C023200	/* lui         $v0, 0x3200 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAFA30030	/* sw          $v1, 0x30($sp) */
	.word	0x3C05800C	/* lui         $a1, 0x800C */
	.word	0x8CA58988	/* lw          $a1, -0x7678($a1) */
	.word	0x3C03800C	/* lui         $v1, 0x800C */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C42898C	/* lw          $v0, -0x7674($v0) */
	.word	0x8C638984	/* lw          $v1, -0x767C($v1) */
	.word	0x24070001	/* addiu       $a3, $zero, 0x1 */
	.word	0xAFA70010	/* sw          $a3, 0x10($sp) */
	.word	0x00052A00	/* sll         $a1, $a1, 8 */
	.word	0x3C0700FF	/* lui         $a3, 0xFF */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00651825	/* or          $v1, $v1, $a1 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x34E7FFFF	/* ori         $a3, $a3, 0xFFFF */
	.word	0x3C168015	/* lui         $s6, 0x8015 */
	.word	0x26D6F104	/* addiu       $s6, $s6, -0xEFC */
	.word	0xAFA70040	/* sw          $a3, 0x40($sp) */
	.word	0xAFA30038	/* sw          $v1, 0x38($sp) */
	.word	0x241E001C	/* addiu       $fp, $zero, 0x1C */
	.word	0x24170004	/* addiu       $s7, $zero, 0x4 */
	.word	0xAFA00020	/* sw          $zero, 0x20($sp) */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00862021	/* addu        $a0, $a0, $a2 */
	.word	0x00021183	/* sra         $v0, $v0, 6 */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x02402825	/* move        $a1, $s2 */
	.word	0x0C0169BC	/* jal         func_8005A6F0 */
	.word	0xAFA20028	/* sw          $v0, 0x28($sp) */
	.word	0x00029B03	/* sra         $s3, $v0, 12 */
	.word	0x8EC20000	/* lw          $v0, 0x0($s6) */
	.word	0x00000000	/* nop */
	.word	0x00029183	/* sra         $s2, $v0, 6 */
	.word	0x2A42FEDE	/* slti        $v0, $s2, -0x122 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x2A420123	/* slti        $v0, $s2, 0x123 */
	.word	0x08010C56	/* j           func_80043158 */
	.word	0x2412FEDE	/* addiu       $s2, $zero, -0x122 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24120122	/* addiu       $s2, $zero, 0x122 */
	.globl	func_80043158
func_80043158:
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x00571021	/* addu        $v0, $v0, $s7 */
	.word	0x8C42F900	/* lw          $v0, -0x700($v0) */
	.word	0x00000000	/* nop */
	.word	0x00028983	/* sra         $s1, $v0, 6 */
	.word	0x2A22FF2E	/* slti        $v0, $s1, -0xD2 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x2A2200D3	/* slti        $v0, $s1, 0xD3 */
	.word	0x08010C63	/* j           func_8004318C */
	.word	0x2411FF2E	/* addiu       $s1, $zero, -0xD2 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x02520018	/* mult        $s2, $s2 */
	.word	0x241100D2	/* addiu       $s1, $zero, 0xD2 */
	.globl	func_8004318C
func_8004318C:
	.word	0x02520018	/* mult        $s2, $s2 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x02310018	/* mult        $s1, $s1 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0165BF	/* jal         func_800596FC */
	.word	0x00432021	/* addu        $a0, $v0, $v1 */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x02402825	/* move        $a1, $s2 */
	.word	0x0C0169BC	/* jal         func_8005A6F0 */
	.word	0x0002A183	/* sra         $s4, $v0, 6 */
	.word	0x00028303	/* sra         $s0, $v0, 12 */
	.word	0x0270102A	/* slt         $v0, $s3, $s0 */
	.word	0x10400008	/* beqz        $v0, . + 4 + (0x8 << 2) */
	.word	0x26620800	/* addiu       $v0, $s3, 0x800 */
	.word	0x0050102A	/* slt         $v0, $v0, $s0 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x02701023	/* subu        $v0, $s3, $s0 */
	.word	0x08010C83	/* j           func_8004320C */
	.word	0x24501000	/* addiu       $s0, $v0, 0x1000 */
	.word	0x08010C83	/* j           func_8004320C */
	.word	0x02138023	/* subu        $s0, $s0, $s3 */
	.word	0x26020800	/* addiu       $v0, $s0, 0x800 */
	.word	0x0053102A	/* slt         $v0, $v0, $s3 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x02131023	/* subu        $v0, $s0, $s3 */
	.word	0x08010C83	/* j           func_8004320C */
	.word	0x24501000	/* addiu       $s0, $v0, 0x1000 */
	.word	0x02708023	/* subu        $s0, $s3, $s0 */
	.globl	func_8004320C
func_8004320C:
	.word	0x0C016504	/* jal         func_80059410 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x8FA70028	/* lw          $a3, 0x28($sp) */
	.word	0x00000000	/* nop */
	.word	0x00F40018	/* mult        $a3, $s4 */
	.word	0x00003812	/* mflo        $a3 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00E20018	/* mult        $a3, $v0 */
	.word	0x00003812	/* mflo        $a3 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x04E10002	/* bgez        $a3, . + 4 + (0x2 << 2) */
	.word	0x00E01025	/* move        $v0, $a3 */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x8FA70020	/* lw          $a3, 0x20($sp) */
	.word	0x00000000	/* nop */
	.word	0x00E23821	/* addu        $a3, $a3, $v0 */
	.word	0x3C021117	/* lui         $v0, 0x1117 */
	.word	0x0047102A	/* slt         $v0, $v0, $a3 */
	.word	0x14400043	/* bnez        $v0, . + 4 + (0x43 << 2) */
	.word	0xAFA70020	/* sw          $a3, 0x20($sp) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C040001	/* lui         $a0, 0x1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34846000	/* ori         $a0, $a0, 0x6000 */
	.word	0x03C42021	/* addu        $a0, $fp, $a0 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x26440140	/* addiu       $a0, $s2, 0x140 */
	.word	0x262200F0	/* addiu       $v0, $s1, 0xF0 */
	.word	0x8FA70018	/* lw          $a3, 0x18($sp) */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3084FFFF	/* andi        $a0, $a0, 0xFFFF */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0xAC670010	/* sw          $a3, 0x10($v1) */
	.word	0xAFA40018	/* sw          $a0, 0x18($sp) */
	.word	0x24020006	/* addiu       $v0, $zero, 0x6 */
	.word	0xA0620003	/* sb          $v0, 0x3($v1) */
	.word	0x3C0500F0	/* lui         $a1, 0xF0 */
	.word	0x34A50140	/* ori         $a1, $a1, 0x140 */
	.word	0x24020032	/* addiu       $v0, $zero, 0x32 */
	.word	0xA0620007	/* sb          $v0, 0x7($v1) */
	.word	0xAC650008	/* sw          $a1, 0x8($v1) */
	.word	0x8FA70018	/* lw          $a3, 0x18($sp) */
	.word	0x8C640000	/* lw          $a0, 0x0($v1) */
	.word	0xAC670018	/* sw          $a3, 0x18($v1) */
	.word	0x8FA70030	/* lw          $a3, 0x30($sp) */
	.word	0x27DE001C	/* addiu       $fp, $fp, 0x1C */
	.word	0xAC670004	/* sw          $a3, 0x4($v1) */
	.word	0x8FA70038	/* lw          $a3, 0x38($sp) */
	.word	0x02009825	/* move        $s3, $s0 */
	.word	0xAC670014	/* sw          $a3, 0x14($v1) */
	.word	0xAC67000C	/* sw          $a3, 0xC($v1) */
	.word	0x3C07FF00	/* lui         $a3, 0xFF00 */
	.word	0x00872024	/* and         $a0, $a0, $a3 */
	.word	0x8FA70040	/* lw          $a3, 0x40($sp) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x26F70004	/* addiu       $s7, $s7, 0x4 */
	.word	0x00471024	/* and         $v0, $v0, $a3 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0xAC640000	/* sw          $a0, 0x0($v1) */
	.word	0x8FA70010	/* lw          $a3, 0x10($sp) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x24E70001	/* addiu       $a3, $a3, 0x1 */
	.word	0xAFA70010	/* sw          $a3, 0x10($sp) */
	.word	0x3C07FF00	/* lui         $a3, 0xFF00 */
	.word	0x00471024	/* and         $v0, $v0, $a3 */
	.word	0x8FA70040	/* lw          $a3, 0x40($sp) */
	.word	0x00000000	/* nop */
	.word	0x00671824	/* and         $v1, $v1, $a3 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAEA20000	/* sw          $v0, 0x0($s5) */
	.word	0x8FA70010	/* lw          $a3, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x28E200AA	/* slti        $v0, $a3, 0xAA */
	.word	0x1440FF71	/* bnez        $v0, . + 4 + (-0x8F << 2) */
	.word	0x26D60004	/* addiu       $s6, $s6, 0x4 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B10	/* ori         $a0, $a0, 0x8B10 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8EA30000	/* lw          $v1, 0x0($s5) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00852024	/* and         $a0, $a0, $a1 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8EA30000	/* lw          $v1, 0x0($s5) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAEA30000	/* sw          $v1, 0x0($s5) */
	.word	0x8FBF006C	/* lw          $ra, 0x6C($sp) */
	.word	0x8FB00048	/* lw          $s0, 0x48($sp) */
	.word	0x8FB1004C	/* lw          $s1, 0x4C($sp) */
	.word	0x8FB20050	/* lw          $s2, 0x50($sp) */
	.word	0x8FB30054	/* lw          $s3, 0x54($sp) */
	.word	0x8FB40058	/* lw          $s4, 0x58($sp) */
	.word	0x8FB5005C	/* lw          $s5, 0x5C($sp) */
	.word	0x8FB60060	/* lw          $s6, 0x60($sp) */
	.word	0x8FB70064	/* lw          $s7, 0x64($sp) */
	.word	0x8FBE0068	/* lw          $fp, 0x68($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0070	/* addiu       $sp, $sp, 0x70 */
	.globl	func_80043410
func_80043410:
	.word	0x27BDFFF8	/* addiu       $sp, $sp, -0x8 */
	.word	0xAFB10004	/* sw          $s1, 0x4($sp) */
	.word	0xAFB00000	/* sw          $s0, 0x0($sp) */
	.word	0x3C18800C	/* lui         $t8, 0x800C */
	.word	0x3C0A00FF	/* lui         $t2, 0xFF */
	.word	0x3C0E8015	/* lui         $t6, 0x8015 */
	.word	0x25CEF100	/* addiu       $t6, $t6, -0xF00 */
	.word	0x354AFFFF	/* ori         $t2, $t2, 0xFFFF */
	.word	0x27188984	/* addiu       $t8, $t8, -0x767C */
	.word	0x24100050	/* addiu       $s0, $zero, 0x50 */
	.word	0x24110004	/* addiu       $s1, $zero, 0x4 */
	.word	0x00805825	/* move        $t3, $a0 */
	.word	0x00006025	/* move        $t4, $zero */
	.word	0x241900FF	/* addiu       $t9, $zero, 0xFF */
	.word	0x3C0FFF00	/* lui         $t7, 0xFF00 */
	.word	0x00006825	/* move        $t5, $zero */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x2442F900	/* addiu       $v0, $v0, -0x700 */
	.word	0x000C4080	/* sll         $t0, $t4, 2 */
	.word	0x01024021	/* addu        $t0, $t0, $v0 */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x8DC70000	/* lw          $a3, 0x0($t6) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x00E23821	/* addu        $a3, $a3, $v0 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x8CA58F1C	/* lw          $a1, -0x70E4($a1) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x3404C000	/* ori         $a0, $zero, 0xC000 */
	.word	0x01A42021	/* addu        $a0, $t5, $a0 */
	.word	0x3406C014	/* ori         $a2, $zero, 0xC014 */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0x00A42021	/* addu        $a0, $a1, $a0 */
	.word	0x01A63021	/* addu        $a2, $t5, $a2 */
	.word	0x00A63021	/* addu        $a2, $a1, $a2 */
	.word	0xA0910003	/* sb          $s1, 0x3($a0) */
	.word	0xA0900007	/* sb          $s0, 0x7($a0) */
	.word	0x000C1100	/* sll         $v0, $t4, 4 */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.word	0xA0D00007	/* sb          $s0, 0x7($a2) */
	.word	0xA0D10003	/* sb          $s1, 0x3($a2) */
	.word	0xA0A20003	/* sb          $v0, 0x3($a1) */
	.word	0x24020040	/* addiu       $v0, $zero, 0x40 */
	.word	0xA0A20007	/* sb          $v0, 0x7($a1) */
	.word	0x8D080000	/* lw          $t0, 0x0($t0) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x01801825	/* move        $v1, $t4 */
	.word	0x00481021	/* addu        $v0, $v0, $t0 */
	.word	0x00021243	/* sra         $v0, $v0, 9 */
	.word	0x24420140	/* addiu       $v0, $v0, 0x140 */
	.word	0xA4A2000C	/* sh          $v0, 0xC($a1) */
	.word	0xA4A20008	/* sh          $v0, 0x8($a1) */
	.word	0xA4A3000E	/* sh          $v1, 0xE($a1) */
	.word	0xA4A3000A	/* sh          $v1, 0xA($a1) */
	.word	0xA0B90006	/* sb          $t9, 0x6($a1) */
	.word	0xA0B90005	/* sb          $t9, 0x5($a1) */
	.word	0xA0B90004	/* sb          $t9, 0x4($a1) */
	.word	0x000739C3	/* sra         $a3, $a3, 7 */
	.word	0x24E90140	/* addiu       $t1, $a3, 0x140 */
	.word	0x24E200DC	/* addiu       $v0, $a3, 0xDC */
	.word	0xA4820008	/* sh          $v0, 0x8($a0) */
	.word	0xA4890010	/* sh          $t1, 0x10($a0) */
	.word	0xA0800006	/* sb          $zero, 0x6($a0) */
	.word	0xA0800005	/* sb          $zero, 0x5($a0) */
	.word	0xA0800004	/* sb          $zero, 0x4($a0) */
	.word	0xA4830012	/* sh          $v1, 0x12($a0) */
	.word	0xA483000A	/* sh          $v1, 0xA($a0) */
	.word	0x8F020000	/* lw          $v0, 0x0($t8) */
	.word	0x24E701A4	/* addiu       $a3, $a3, 0x1A4 */
	.word	0xA082000C	/* sb          $v0, 0xC($a0) */
	.word	0x8F020004	/* lw          $v0, 0x4($t8) */
	.word	0x258C0001	/* addiu       $t4, $t4, 0x1 */
	.word	0xA082000D	/* sb          $v0, 0xD($a0) */
	.word	0x8F020008	/* lw          $v0, 0x8($t8) */
	.word	0x25AD0028	/* addiu       $t5, $t5, 0x28 */
	.word	0xA082000E	/* sb          $v0, 0xE($a0) */
	.word	0xA4C30012	/* sh          $v1, 0x12($a2) */
	.word	0xA4C70010	/* sh          $a3, 0x10($a2) */
	.word	0xA4C3000A	/* sh          $v1, 0xA($a2) */
	.word	0xA4C90008	/* sh          $t1, 0x8($a2) */
	.word	0x8F020000	/* lw          $v0, 0x0($t8) */
	.word	0x25CE0004	/* addiu       $t6, $t6, 0x4 */
	.word	0xA0C20004	/* sb          $v0, 0x4($a2) */
	.word	0x8F020004	/* lw          $v0, 0x4($t8) */
	.word	0x00000000	/* nop */
	.word	0xA0C20005	/* sb          $v0, 0x5($a2) */
	.word	0x8F020008	/* lw          $v0, 0x8($t8) */
	.word	0xA0C0000E	/* sb          $zero, 0xE($a2) */
	.word	0xA0C0000D	/* sb          $zero, 0xD($a2) */
	.word	0xA0C0000C	/* sb          $zero, 0xC($a2) */
	.word	0xA0C20006	/* sb          $v0, 0x6($a2) */
	.word	0x90820007	/* lbu         $v0, 0x7($a0) */
	.word	0x00000000	/* nop */
	.word	0x34420002	/* ori         $v0, $v0, 0x2 */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.word	0x90C20007	/* lbu         $v0, 0x7($a2) */
	.word	0x00000000	/* nop */
	.word	0x34420002	/* ori         $v0, $v0, 0x2 */
	.word	0xA0C20007	/* sb          $v0, 0x7($a2) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x004A1024	/* and         $v0, $v0, $t2 */
	.word	0x006F1824	/* and         $v1, $v1, $t7 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x00AA2824	/* and         $a1, $a1, $t2 */
	.word	0x004F1024	/* and         $v0, $v0, $t7 */
	.word	0x00451025	/* or          $v0, $v0, $a1 */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x8C830000	/* lw          $v1, 0x0($a0) */
	.word	0x004A1024	/* and         $v0, $v0, $t2 */
	.word	0x006F1824	/* and         $v1, $v1, $t7 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAC830000	/* sw          $v1, 0x0($a0) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x008A2024	/* and         $a0, $a0, $t2 */
	.word	0x004F1024	/* and         $v0, $v0, $t7 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x8CC30000	/* lw          $v1, 0x0($a2) */
	.word	0x004A1024	/* and         $v0, $v0, $t2 */
	.word	0x006F1824	/* and         $v1, $v1, $t7 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACC30000	/* sw          $v1, 0x0($a2) */
	.word	0x8D670000	/* lw          $a3, 0x0($t3) */
	.word	0x00CA3024	/* and         $a2, $a2, $t2 */
	.word	0x00EF3824	/* and         $a3, $a3, $t7 */
	.word	0x00E63825	/* or          $a3, $a3, $a2 */
	.word	0x298201E0	/* slti        $v0, $t4, 0x1E0 */
	.word	0x1440FF86	/* bnez        $v0, . + 4 + (-0x7A << 2) */
	.word	0xAD670000	/* sw          $a3, 0x0($t3) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C430000	/* lw          $v1, 0x0($v0) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00E62024	/* and         $a0, $a3, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0xAC430000	/* sw          $v1, 0x0($v0) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x8FB00000	/* lw          $s0, 0x0($sp) */
	.word	0x8FB10004	/* lw          $s1, 0x4($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0008	/* addiu       $sp, $sp, 0x8 */
	.globl	func_800436BC
func_800436BC:
	.word	0x00805025	/* move        $t2, $a0 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x3C058015	/* lui         $a1, 0x8015 */
	.word	0x24A5F900	/* addiu       $a1, $a1, -0x700 */
	.word	0x2484F100	/* addiu       $a0, $a0, -0xF00 */
	.word	0x00006825	/* move        $t5, $zero */
	.word	0x00005825	/* move        $t3, $zero */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x24A50004	/* addiu       $a1, $a1, 0x4 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x256B0001	/* addiu       $t3, $t3, 0x1 */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x04610002	/* bgez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x00031823	/* negu        $v1, $v1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x01A26821	/* addu        $t5, $t5, $v0 */
	.word	0x296201E0	/* slti        $v0, $t3, 0x1E0 */
	.word	0x1440FFF3	/* bnez        $v0, . + 4 + (-0xD << 2) */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x3C0E800C	/* lui         $t6, 0x800C */
	.word	0x3C0900FF	/* lui         $t1, 0xFF */
	.word	0x3529FFFF	/* ori         $t1, $t1, 0xFFFF */
	.word	0x25CE8984	/* addiu       $t6, $t6, -0x767C */
	.word	0x000D6B83	/* sra         $t5, $t5, 14 */
	.word	0x00005825	/* move        $t3, $zero */
	.word	0x24190004	/* addiu       $t9, $zero, 0x4 */
	.word	0x24180050	/* addiu       $t8, $zero, 0x50 */
	.word	0x3C0CFF00	/* lui         $t4, 0xFF00 */
	.word	0x00007825	/* move        $t7, $zero */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x00000000	/* nop */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x3402C000	/* ori         $v0, $zero, 0xC000 */
	.word	0x01E21021	/* addu        $v0, $t7, $v0 */
	.word	0x00623021	/* addu        $a2, $v1, $v0 */
	.word	0x3402C014	/* ori         $v0, $zero, 0xC014 */
	.word	0x01E21021	/* addu        $v0, $t7, $v0 */
	.word	0x00624021	/* addu        $t0, $v1, $v0 */
	.word	0x3402C028	/* ori         $v0, $zero, 0xC028 */
	.word	0x01E21021	/* addu        $v0, $t7, $v0 */
	.word	0x00622821	/* addu        $a1, $v1, $v0 */
	.word	0x3402C03C	/* ori         $v0, $zero, 0xC03C */
	.word	0xA0D90003	/* sb          $t9, 0x3($a2) */
	.word	0xA0D80007	/* sb          $t8, 0x7($a2) */
	.word	0x01E21021	/* addu        $v0, $t7, $v0 */
	.word	0x00623821	/* addu        $a3, $v1, $v0 */
	.word	0xA1180007	/* sb          $t8, 0x7($t0) */
	.word	0xA1190003	/* sb          $t9, 0x3($t0) */
	.word	0xA0B80007	/* sb          $t8, 0x7($a1) */
	.word	0xA0B90003	/* sb          $t9, 0x3($a1) */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x000B1880	/* sll         $v1, $t3, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0xA0F80007	/* sb          $t8, 0x7($a3) */
	.word	0xA0F90003	/* sb          $t9, 0x3($a3) */
	.word	0x8C42F100	/* lw          $v0, -0xF00($v0) */
	.word	0x00000000	/* nop */
	.word	0x00022183	/* sra         $a0, $v0, 6 */
	.word	0x25A2FF24	/* addiu       $v0, $t5, -0xDC */
	.word	0x00821023	/* subu        $v0, $a0, $v0 */
	.word	0xA4C20008	/* sh          $v0, 0x8($a2) */
	.word	0x25A2FEC0	/* addiu       $v0, $t5, -0x140 */
	.word	0x00821023	/* subu        $v0, $a0, $v0 */
	.word	0xA4C20010	/* sh          $v0, 0x10($a2) */
	.word	0xA5020008	/* sh          $v0, 0x8($t0) */
	.word	0x25A2FE5C	/* addiu       $v0, $t5, -0x1A4 */
	.word	0x00821023	/* subu        $v0, $a0, $v0 */
	.word	0xA5020010	/* sh          $v0, 0x10($t0) */
	.word	0xA0C00006	/* sb          $zero, 0x6($a2) */
	.word	0xA0C00005	/* sb          $zero, 0x5($a2) */
	.word	0xA0C00004	/* sb          $zero, 0x4($a2) */
	.word	0xA4CB0012	/* sh          $t3, 0x12($a2) */
	.word	0xA4CB000A	/* sh          $t3, 0xA($a2) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0C2000C	/* sb          $v0, 0xC($a2) */
	.word	0x8DC20004	/* lw          $v0, 0x4($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0C2000D	/* sb          $v0, 0xD($a2) */
	.word	0x8DC20008	/* lw          $v0, 0x8($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0C2000E	/* sb          $v0, 0xE($a2) */
	.word	0xA50B0012	/* sh          $t3, 0x12($t0) */
	.word	0xA50B000A	/* sh          $t3, 0xA($t0) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0xA1020004	/* sb          $v0, 0x4($t0) */
	.word	0x8DC20004	/* lw          $v0, 0x4($t6) */
	.word	0x00000000	/* nop */
	.word	0xA1020005	/* sb          $v0, 0x5($t0) */
	.word	0x8DC20008	/* lw          $v0, 0x8($t6) */
	.word	0xA100000E	/* sb          $zero, 0xE($t0) */
	.word	0xA1020006	/* sb          $v0, 0x6($t0) */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0xA100000D	/* sb          $zero, 0xD($t0) */
	.word	0xA100000C	/* sb          $zero, 0xC($t0) */
	.word	0x8C42F900	/* lw          $v0, -0x700($v0) */
	.word	0x00000000	/* nop */
	.word	0x00022183	/* sra         $a0, $v0, 6 */
	.word	0x25A200DC	/* addiu       $v0, $t5, 0xDC */
	.word	0x00821021	/* addu        $v0, $a0, $v0 */
	.word	0xA4A20008	/* sh          $v0, 0x8($a1) */
	.word	0x25A20140	/* addiu       $v0, $t5, 0x140 */
	.word	0x00821021	/* addu        $v0, $a0, $v0 */
	.word	0xA4A20010	/* sh          $v0, 0x10($a1) */
	.word	0xA4E20008	/* sh          $v0, 0x8($a3) */
	.word	0x25A201A4	/* addiu       $v0, $t5, 0x1A4 */
	.word	0x00821021	/* addu        $v0, $a0, $v0 */
	.word	0xA4E20010	/* sh          $v0, 0x10($a3) */
	.word	0xA0A00006	/* sb          $zero, 0x6($a1) */
	.word	0xA0A00005	/* sb          $zero, 0x5($a1) */
	.word	0xA0A00004	/* sb          $zero, 0x4($a1) */
	.word	0xA4AB0012	/* sh          $t3, 0x12($a1) */
	.word	0xA4AB000A	/* sh          $t3, 0xA($a1) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0A2000C	/* sb          $v0, 0xC($a1) */
	.word	0x8DC20004	/* lw          $v0, 0x4($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0A2000D	/* sb          $v0, 0xD($a1) */
	.word	0x8DC20008	/* lw          $v0, 0x8($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0A2000E	/* sb          $v0, 0xE($a1) */
	.word	0xA4EB0012	/* sh          $t3, 0x12($a3) */
	.word	0xA4EB000A	/* sh          $t3, 0xA($a3) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0E20004	/* sb          $v0, 0x4($a3) */
	.word	0x8DC20004	/* lw          $v0, 0x4($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0E20005	/* sb          $v0, 0x5($a3) */
	.word	0x8DC20008	/* lw          $v0, 0x8($t6) */
	.word	0xA0E0000E	/* sb          $zero, 0xE($a3) */
	.word	0xA0E20006	/* sb          $v0, 0x6($a3) */
	.word	0x31620001	/* andi        $v0, $t3, 0x1 */
	.word	0xA0E0000D	/* sb          $zero, 0xD($a3) */
	.word	0x10400029	/* beqz        $v0, . + 4 + (0x29 << 2) */
	.word	0xA0E0000C	/* sb          $zero, 0xC($a3) */
	.word	0x8CC30000	/* lw          $v1, 0x0($a2) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACC30000	/* sw          $v1, 0x0($a2) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x00C91824	/* and         $v1, $a2, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD420000	/* sw          $v0, 0x0($t2) */
	.word	0x8D030000	/* lw          $v1, 0x0($t0) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD030000	/* sw          $v1, 0x0($t0) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x01091824	/* and         $v1, $t0, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD420000	/* sw          $v0, 0x0($t2) */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x00A91824	/* and         $v1, $a1, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD420000	/* sw          $v0, 0x0($t2) */
	.word	0x8CE30000	/* lw          $v1, 0x0($a3) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACE30000	/* sw          $v1, 0x0($a3) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x00000000	/* nop */
	.word	0x08010E94	/* j           func_80043A50 */
	.word	0x00E91824	/* and         $v1, $a3, $t1 */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x00A91824	/* and         $v1, $a1, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD420000	/* sw          $v0, 0x0($t2) */
	.word	0x8CE30000	/* lw          $v1, 0x0($a3) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACE30000	/* sw          $v1, 0x0($a3) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x00E91824	/* and         $v1, $a3, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD420000	/* sw          $v0, 0x0($t2) */
	.word	0x8CC30000	/* lw          $v1, 0x0($a2) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACC30000	/* sw          $v1, 0x0($a2) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x00C91824	/* and         $v1, $a2, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD420000	/* sw          $v0, 0x0($t2) */
	.word	0x8D030000	/* lw          $v1, 0x0($t0) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD030000	/* sw          $v1, 0x0($t0) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x01091824	/* and         $v1, $t0, $t1 */
	.globl	func_80043A50
func_80043A50:
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD420000	/* sw          $v0, 0x0($t2) */
	.word	0x256B0001	/* addiu       $t3, $t3, 0x1 */
	.word	0x296201E0	/* slti        $v0, $t3, 0x1E0 */
	.word	0x1440FF34	/* bnez        $v0, . + 4 + (-0xCC << 2) */
	.word	0x25EF0050	/* addiu       $t7, $t7, 0x50 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B10	/* ori         $a0, $a0, 0x8B10 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8D430000	/* lw          $v1, 0x0($t2) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00852024	/* and         $a0, $a0, $a1 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8D430000	/* lw          $v1, 0x0($t2) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAD430000	/* sw          $v1, 0x0($t2) */
	.globl	func_80043AE4
func_80043AE4:
	.word	0x27BDFFA8	/* addiu       $sp, $sp, -0x58 */
	.word	0xAFB20048	/* sw          $s2, 0x48($sp) */
	.word	0xAFB10044	/* sw          $s1, 0x44($sp) */
	.word	0xAFB00040	/* sw          $s0, 0x40($sp) */
	.word	0x3C0F800C	/* lui         $t7, 0x800C */
	.word	0x3C0D00FF	/* lui         $t5, 0xFF */
	.word	0x3C0C8015	/* lui         $t4, 0x8015 */
	.word	0x3C0B8015	/* lui         $t3, 0x8015 */
	.word	0x3C090001	/* lui         $t1, 0x1 */
	.word	0x3529E000	/* ori         $t1, $t1, 0xE000 */
	.word	0x256BF100	/* addiu       $t3, $t3, -0xF00 */
	.word	0x258CF900	/* addiu       $t4, $t4, -0x700 */
	.word	0x35ADFFFF	/* ori         $t5, $t5, 0xFFFF */
	.word	0x25EF8984	/* addiu       $t7, $t7, -0x767C */
	.word	0x3C10FF00	/* lui         $s0, 0xFF00 */
	.word	0x2411002A	/* addiu       $s1, $zero, 0x2A */
	.word	0x24120005	/* addiu       $s2, $zero, 0x5 */
	.word	0xAFB40050	/* sw          $s4, 0x50($sp) */
	.word	0xAFB3004C	/* sw          $s3, 0x4C($sp) */
	.word	0x00805025	/* move        $t2, $a0 */
	.word	0x00007025	/* move        $t6, $zero */
	.word	0x00004025	/* move        $t0, $zero */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x8D840000	/* lw          $a0, 0x0($t4) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x00693821	/* addu        $a3, $v1, $t1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x000211C3	/* sra         $v0, $v0, 7 */
	.word	0x244300E8	/* addiu       $v1, $v0, 0xE8 */
	.word	0x244200F8	/* addiu       $v0, $v0, 0xF8 */
	.word	0x25040048	/* addiu       $a0, $t0, 0x48 */
	.word	0x25050038	/* addiu       $a1, $t0, 0x38 */
	.word	0xA4E50008	/* sh          $a1, 0x8($a3) */
	.word	0xA4E50010	/* sh          $a1, 0x10($a3) */
	.word	0xA4E4000C	/* sh          $a0, 0xC($a3) */
	.word	0xA4E40014	/* sh          $a0, 0x14($a3) */
	.word	0xA4E20012	/* sh          $v0, 0x12($a3) */
	.word	0xA4E20016	/* sh          $v0, 0x16($a3) */
	.word	0xA4E3000A	/* sh          $v1, 0xA($a3) */
	.word	0xA4E3000E	/* sh          $v1, 0xE($a3) */
	.word	0xA0F20003	/* sb          $s2, 0x3($a3) */
	.word	0xA0F10007	/* sb          $s1, 0x7($a3) */
	.word	0x8DE20000	/* lw          $v0, 0x0($t7) */
	.word	0x8CE60000	/* lw          $a2, 0x0($a3) */
	.word	0xA0E20004	/* sb          $v0, 0x4($a3) */
	.word	0x8DE20004	/* lw          $v0, 0x4($t7) */
	.word	0x00D03024	/* and         $a2, $a2, $s0 */
	.word	0xA0E20005	/* sb          $v0, 0x5($a3) */
	.word	0x8DE20008	/* lw          $v0, 0x8($t7) */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0xA0E20006	/* sb          $v0, 0x6($a3) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x25290018	/* addiu       $t1, $t1, 0x18 */
	.word	0x004D1024	/* and         $v0, $v0, $t5 */
	.word	0x00C23025	/* or          $a2, $a2, $v0 */
	.word	0xACE60000	/* sw          $a2, 0x0($a3) */
	.word	0x8D430000	/* lw          $v1, 0x0($t2) */
	.word	0x00ED1024	/* and         $v0, $a3, $t5 */
	.word	0x00701824	/* and         $v1, $v1, $s0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x29020200	/* slti        $v0, $t0, 0x200 */
	.word	0x25CE0001	/* addiu       $t6, $t6, 0x1 */
	.word	0x258C0004	/* addiu       $t4, $t4, 0x4 */
	.word	0x256B0004	/* addiu       $t3, $t3, 0x4 */
	.word	0x1440FFCA	/* bnez        $v0, . + 4 + (-0x36 << 2) */
	.word	0xAD430000	/* sw          $v1, 0x0($t2) */
	.word	0x240C0040	/* addiu       $t4, $zero, 0x40 */
	.word	0x2405000E	/* addiu       $a1, $zero, 0xE */
	.word	0x27A20038	/* addiu       $v0, $sp, 0x38 */
	.word	0xAC400000	/* sw          $zero, 0x0($v0) */
	.word	0x24A5FFFF	/* addiu       $a1, $a1, -0x1 */
	.word	0x04A1FFFD	/* bgez        $a1, . + 4 + (-0x3 << 2) */
	.word	0x2442FFFC	/* addiu       $v0, $v0, -0x4 */
	.word	0x3C130001	/* lui         $s3, 0x1 */
	.word	0x3C18800C	/* lui         $t8, 0x800C */
	.word	0x3C0D00FF	/* lui         $t5, 0xFF */
	.word	0x3C198015	/* lui         $t9, 0x8015 */
	.word	0x2739F100	/* addiu       $t9, $t9, -0xF00 */
	.word	0x35ADFFFF	/* ori         $t5, $t5, 0xFFFF */
	.word	0x27188978	/* addiu       $t8, $t8, -0x7688 */
	.word	0x3673E000	/* ori         $s3, $s3, 0xE000 */
	.word	0x00004025	/* move        $t0, $zero */
	.word	0x24120005	/* addiu       $s2, $zero, 0x5 */
	.word	0x24110028	/* addiu       $s1, $zero, 0x28 */
	.word	0x241401E0	/* addiu       $s4, $zero, 0x1E0 */
	.word	0x00081080	/* sll         $v0, $t0, 2 */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C22F900	/* lw          $v0, -0x700($at) */
	.word	0x8F230000	/* lw          $v1, 0x0($t9) */
	.word	0x00000000	/* nop */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031023	/* negu        $v0, $v1 */
	.word	0x04410003	/* bgez        $v0, . + 4 + (0x3 << 2) */
	.word	0x00021B03	/* sra         $v1, $v0, 12 */
	.word	0x24420FFF	/* addiu       $v0, $v0, 0xFFF */
	.word	0x00021B03	/* sra         $v1, $v0, 12 */
	.word	0x24620007	/* addiu       $v0, $v1, 0x7 */
	.word	0x2C42000E	/* sltiu       $v0, $v0, 0xE */
	.word	0x10400006	/* beqz        $v0, . + 4 + (0x6 << 2) */
	.word	0x00031880	/* sll         $v1, $v1, 2 */
	.word	0x007D1821	/* addu        $v1, $v1, $sp */
	.word	0x8C62001C	/* lw          $v0, 0x1C($v1) */
	.word	0x00000000	/* nop */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0xAC62001C	/* sw          $v0, 0x1C($v1) */
	.word	0x25020001	/* addiu       $v0, $t0, 0x1 */
	.word	0x3042001F	/* andi        $v0, $v0, 0x1F */
	.word	0x1440005C	/* bnez        $v0, . + 4 + (0x5C << 2) */
	.word	0x000E1040	/* sll         $v0, $t6, 1 */
	.word	0x004E1021	/* addu        $v0, $v0, $t6 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00534821	/* addu        $t1, $v0, $s3 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x01808025	/* move        $s0, $t4 */
	.word	0x258B0020	/* addiu       $t3, $t4, 0x20 */
	.word	0x3C0FFF00	/* lui         $t7, 0xFF00 */
	.word	0x03A02025	/* move        $a0, $sp */
	.word	0x02803025	/* move        $a2, $s4 */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x00000000	/* nop */
	.word	0x10400049	/* beqz        $v0, . + 4 + (0x49 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x25CE0001	/* addiu       $t6, $t6, 0x1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00693821	/* addu        $a3, $v1, $t1 */
	.word	0xA0F20003	/* sb          $s2, 0x3($a3) */
	.word	0xA0F10007	/* sb          $s1, 0x7($a3) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x00000000	/* nop */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x28620021	/* slti        $v0, $v1, 0x21 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x25290018	/* addiu       $t1, $t1, 0x18 */
	.word	0x24030020	/* addiu       $v1, $zero, 0x20 */
	.word	0x8F020000	/* lw          $v0, 0x0($t8) */
	.word	0x00000000	/* nop */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2442001F	/* addiu       $v0, $v0, 0x1F */
	.word	0x00021143	/* sra         $v0, $v0, 5 */
	.word	0xA0E20004	/* sb          $v0, 0x4($a3) */
	.word	0x8F020004	/* lw          $v0, 0x4($t8) */
	.word	0x00000000	/* nop */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2442001F	/* addiu       $v0, $v0, 0x1F */
	.word	0x00021143	/* sra         $v0, $v0, 5 */
	.word	0xA0E20005	/* sb          $v0, 0x5($a3) */
	.word	0x8F020008	/* lw          $v0, 0x8($t8) */
	.word	0x00000000	/* nop */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2442001F	/* addiu       $v0, $v0, 0x1F */
	.word	0x00021143	/* sra         $v0, $v0, 5 */
	.word	0xA0E20006	/* sb          $v0, 0x6($a3) */
	.word	0x24C2FFE0	/* addiu       $v0, $a2, -0x20 */
	.word	0xA4E2000A	/* sh          $v0, 0xA($a3) */
	.word	0xA4E2000E	/* sh          $v0, 0xE($a3) */
	.word	0x00C01025	/* move        $v0, $a2 */
	.word	0xA4E20012	/* sh          $v0, 0x12($a3) */
	.word	0xA4E20016	/* sh          $v0, 0x16($a3) */
	.word	0xA4EC0008	/* sh          $t4, 0x8($a3) */
	.word	0xA4EB000C	/* sh          $t3, 0xC($a3) */
	.word	0xA4F00010	/* sh          $s0, 0x10($a3) */
	.word	0xA4EB0014	/* sh          $t3, 0x14($a3) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x8CE30000	/* lw          $v1, 0x0($a3) */
	.word	0x004D1024	/* and         $v0, $v0, $t5 */
	.word	0x006F1824	/* and         $v1, $v1, $t7 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACE30000	/* sw          $v1, 0x0($a3) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x00ED1824	/* and         $v1, $a3, $t5 */
	.word	0x004F1024	/* and         $v0, $v0, $t7 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD420000	/* sw          $v0, 0x0($t2) */
	.word	0xAC800000	/* sw          $zero, 0x0($a0) */
	.word	0x24A50001	/* addiu       $a1, $a1, 0x1 */
	.word	0x28A2000F	/* slti        $v0, $a1, 0xF */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x1440FFB0	/* bnez        $v0, . + 4 + (-0x50 << 2) */
	.word	0x24C6FFE0	/* addiu       $a2, $a2, -0x20 */
	.word	0x258C0020	/* addiu       $t4, $t4, 0x20 */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0x29020200	/* slti        $v0, $t0, 0x200 */
	.word	0x1440FF89	/* bnez        $v0, . + 4 + (-0x77 << 2) */
	.word	0x27390004	/* addiu       $t9, $t9, 0x4 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8D430000	/* lw          $v1, 0x0($t2) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00852024	/* and         $a0, $a0, $a1 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8D430000	/* lw          $v1, 0x0($t2) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD430000	/* sw          $v1, 0x0($t2) */
	.word	0x8FB00040	/* lw          $s0, 0x40($sp) */
	.word	0x8FB10044	/* lw          $s1, 0x44($sp) */
	.word	0x8FB20048	/* lw          $s2, 0x48($sp) */
	.word	0x8FB3004C	/* lw          $s3, 0x4C($sp) */
	.word	0x8FB40050	/* lw          $s4, 0x50($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0058	/* addiu       $sp, $sp, 0x58 */
	.globl	func_80043ED4
func_80043ED4:
	.word	0x27BDFFF0	/* addiu       $sp, $sp, -0x10 */
	.word	0x00804825	/* move        $t1, $a0 */
	.word	0x3C058015	/* lui         $a1, 0x8015 */
	.word	0x24A5F100	/* addiu       $a1, $a1, -0xF00 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0xAFB3000C	/* sw          $s3, 0xC($sp) */
	.word	0xAFB20008	/* sw          $s2, 0x8($sp) */
	.word	0xAFB10004	/* sw          $s1, 0x4($sp) */
	.word	0xAFB00000	/* sw          $s0, 0x0($sp) */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x2484F900	/* addiu       $a0, $a0, -0x700 */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x00033183	/* sra         $a2, $v1, 6 */
	.word	0x000618C0	/* sll         $v1, $a2, 3 */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x00023983	/* sra         $a3, $v0, 6 */
	.word	0x00661823	/* subu        $v1, $v1, $a2 */
	.word	0x00031100	/* sll         $v0, $v1, 4 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x24D00140	/* addiu       $s0, $a2, 0x140 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x24F800F0	/* addiu       $t8, $a3, 0xF0 */
	.word	0x244200FF	/* addiu       $v0, $v0, 0xFF */
	.word	0x00021203	/* sra         $v0, $v0, 8 */
	.word	0x000718C0	/* sll         $v1, $a3, 3 */
	.word	0x00671823	/* subu        $v1, $v1, $a3 */
	.word	0x24590140	/* addiu       $t9, $v0, 0x140 */
	.word	0x00031100	/* sll         $v0, $v1, 4 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x244200FF	/* addiu       $v0, $v0, 0xFF */
	.word	0x00021203	/* sra         $v0, $v0, 8 */
	.word	0x3C08800C	/* lui         $t0, 0x800C */
	.word	0x3C0E00FF	/* lui         $t6, 0xFF */
	.word	0x3C0D0001	/* lui         $t5, 0x1 */
	.word	0x35AD9824	/* ori         $t5, $t5, 0x9824 */
	.word	0x35CEFFFF	/* ori         $t6, $t6, 0xFFFF */
	.word	0x25088978	/* addiu       $t0, $t0, -0x7688 */
	.word	0x244A00F0	/* addiu       $t2, $v0, 0xF0 */
	.word	0x240F0001	/* addiu       $t7, $zero, 0x1 */
	.word	0x24130008	/* addiu       $s3, $zero, 0x8 */
	.word	0x2412003A	/* addiu       $s2, $zero, 0x3A */
	.word	0x3C11FF00	/* lui         $s1, 0xFF00 */
	.word	0x248C0004	/* addiu       $t4, $a0, 0x4 */
	.word	0x24AB0004	/* addiu       $t3, $a1, 0x4 */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x00023983	/* sra         $a3, $v0, 6 */
	.word	0x00033183	/* sra         $a2, $v1, 6 */
	.word	0x000610C0	/* sll         $v0, $a2, 3 */
	.word	0x00461023	/* subu        $v0, $v0, $a2 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C848F20	/* lw          $a0, -0x70E0($a0) */
	.word	0x00021900	/* sll         $v1, $v0, 4 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x00041180	/* sll         $v0, $a0, 6 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00032840	/* sll         $a1, $v1, 1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x006D2021	/* addu        $a0, $v1, $t5 */
	.word	0xA0930003	/* sb          $s3, 0x3($a0) */
	.word	0xA0920007	/* sb          $s2, 0x7($a0) */
	.word	0xA4990008	/* sh          $t9, 0x8($a0) */
	.word	0xA48A000A	/* sh          $t2, 0xA($a0) */
	.word	0xA4900010	/* sh          $s0, 0x10($a0) */
	.word	0x04A10002	/* bgez        $a1, . + 4 + (0x2 << 2) */
	.word	0xA4980012	/* sh          $t8, 0x12($a0) */
	.word	0x24A500FF	/* addiu       $a1, $a1, 0xFF */
	.word	0x00051203	/* sra         $v0, $a1, 8 */
	.word	0x000718C0	/* sll         $v1, $a3, 3 */
	.word	0x00671823	/* subu        $v1, $v1, $a3 */
	.word	0x24590140	/* addiu       $t9, $v0, 0x140 */
	.word	0x00031100	/* sll         $v0, $v1, 4 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0xA4990018	/* sh          $t9, 0x18($a0) */
	.word	0x244200FF	/* addiu       $v0, $v0, 0xFF */
	.word	0x00021203	/* sra         $v0, $v0, 8 */
	.word	0x244A00F0	/* addiu       $t2, $v0, 0xF0 */
	.word	0x24D00140	/* addiu       $s0, $a2, 0x140 */
	.word	0x24F800F0	/* addiu       $t8, $a3, 0xF0 */
	.word	0xA4980022	/* sh          $t8, 0x22($a0) */
	.word	0xA4900020	/* sh          $s0, 0x20($a0) */
	.word	0xA48A001A	/* sh          $t2, 0x1A($a0) */
	.word	0xA0800004	/* sb          $zero, 0x4($a0) */
	.word	0xA0800005	/* sb          $zero, 0x5($a0) */
	.word	0xA0800006	/* sb          $zero, 0x6($a0) */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x8C830000	/* lw          $v1, 0x0($a0) */
	.word	0xA082000C	/* sb          $v0, 0xC($a0) */
	.word	0x8D020004	/* lw          $v0, 0x4($t0) */
	.word	0x00711824	/* and         $v1, $v1, $s1 */
	.word	0xA082000D	/* sb          $v0, 0xD($a0) */
	.word	0x8D020008	/* lw          $v0, 0x8($t0) */
	.word	0xA0800016	/* sb          $zero, 0x16($a0) */
	.word	0xA0800015	/* sb          $zero, 0x15($a0) */
	.word	0xA0800014	/* sb          $zero, 0x14($a0) */
	.word	0xA082000E	/* sb          $v0, 0xE($a0) */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x25EF0001	/* addiu       $t7, $t7, 0x1 */
	.word	0xA082001C	/* sb          $v0, 0x1C($a0) */
	.word	0x8D020004	/* lw          $v0, 0x4($t0) */
	.word	0x25AD0024	/* addiu       $t5, $t5, 0x24 */
	.word	0xA082001D	/* sb          $v0, 0x1D($a0) */
	.word	0x8D020008	/* lw          $v0, 0x8($t0) */
	.word	0x258C0004	/* addiu       $t4, $t4, 0x4 */
	.word	0xA082001E	/* sb          $v0, 0x1E($a0) */
	.word	0x8D220000	/* lw          $v0, 0x0($t1) */
	.word	0x256B0004	/* addiu       $t3, $t3, 0x4 */
	.word	0x004E1024	/* and         $v0, $v0, $t6 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAC830000	/* sw          $v1, 0x0($a0) */
	.word	0x8D270000	/* lw          $a3, 0x0($t1) */
	.word	0x008E1024	/* and         $v0, $a0, $t6 */
	.word	0x00F13824	/* and         $a3, $a3, $s1 */
	.word	0x00E23825	/* or          $a3, $a3, $v0 */
	.word	0x29E20100	/* slti        $v0, $t7, 0x100 */
	.word	0x1440FFAE	/* bnez        $v0, . + 4 + (-0x52 << 2) */
	.word	0xAD270000	/* sw          $a3, 0x0($t1) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C430000	/* lw          $v1, 0x0($v0) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00E62024	/* and         $a0, $a3, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0xAC430000	/* sw          $v1, 0x0($v0) */
	.word	0x8D230000	/* lw          $v1, 0x0($t1) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD230000	/* sw          $v1, 0x0($t1) */
	.word	0x8FB00000	/* lw          $s0, 0x0($sp) */
	.word	0x8FB10004	/* lw          $s1, 0x4($sp) */
	.word	0x8FB20008	/* lw          $s2, 0x8($sp) */
	.word	0x8FB3000C	/* lw          $s3, 0xC($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0010	/* addiu       $sp, $sp, 0x10 */
	.globl	func_80044168
func_80044168:
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C4290A4	/* lw          $v0, -0x6F5C($v0) */
	.word	0x27BDFFC0	/* addiu       $sp, $sp, -0x40 */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0xAFB60030	/* sw          $s6, 0x30($sp) */
	.word	0xAFB5002C	/* sw          $s5, 0x2C($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0x0000A025	/* move        $s4, $zero */
	.word	0x2415FFFF	/* addiu       $s5, $zero, -0x1 */
	.word	0x24160001	/* addiu       $s6, $zero, 0x1 */
	.word	0x00809825	/* move        $s3, $a0 */
	.word	0xAFBF003C	/* sw          $ra, 0x3C($sp) */
	.word	0xAFBE0038	/* sw          $fp, 0x38($sp) */
	.word	0xAFB70034	/* sw          $s7, 0x34($sp) */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x1040000B	/* beqz        $v0, . + 4 + (0xB << 2) */
	.word	0xAFB50010	/* sw          $s5, 0x10($sp) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x3C07800C	/* lui         $a3, 0x800C */
	.word	0x24E789F0	/* addiu       $a3, $a3, -0x7610 */
	.word	0x24A590B8	/* addiu       $a1, $a1, -0x6F48 */
	.word	0x248490B4	/* addiu       $a0, $a0, -0x6F4C */
	.word	0xAC2090A4	/* sw          $zero, -0x6F5C($at) */
	.word	0x0C0111A4	/* jal         func_80044690 */
	.word	0x24060010	/* addiu       $a2, $zero, 0x10 */
	.word	0x3C098008	/* lui         $t1, 0x8008 */
	.word	0x3C078008	/* lui         $a3, 0x8008 */
	.word	0x3C08800C	/* lui         $t0, 0x800C */
	.word	0x00005825	/* move        $t3, $zero */
	.word	0x3C1E8015	/* lui         $fp, 0x8015 */
	.word	0x3C19800C	/* lui         $t9, 0x800C */
	.word	0x3C0F00FF	/* lui         $t7, 0xFF */
	.word	0x8D0889F0	/* lw          $t0, -0x7610($t0) */
	.word	0x8CE790B8	/* lw          $a3, -0x6F48($a3) */
	.word	0x8D2990B4	/* lw          $t1, -0x6F4C($t1) */
	.word	0x35EFFFFF	/* ori         $t7, $t7, 0xFFFF */
	.word	0x27398978	/* addiu       $t9, $t9, -0x7688 */
	.word	0x27DEF900	/* addiu       $fp, $fp, -0x700 */
	.word	0x000B1040	/* sll         $v0, $t3, 1 */
	.word	0x00005025	/* move        $t2, $zero */
	.word	0x0000C025	/* move        $t8, $zero */
	.word	0x3C17FF00	/* lui         $s7, 0xFF00 */
	.word	0x00006825	/* move        $t5, $zero */
	.word	0x00007025	/* move        $t6, $zero */
	.word	0x3C158015	/* lui         $s5, 0x8015 */
	.word	0x26B50900	/* addiu       $s5, $s5, 0x900 */
	.word	0x00551821	/* addu        $v1, $v0, $s5 */
	.word	0x3C158015	/* lui         $s5, 0x8015 */
	.word	0x26B50D00	/* addiu       $s5, $s5, 0xD00 */
	.word	0x00551021	/* addu        $v0, $v0, $s5 */
	.word	0x84420000	/* lh          $v0, 0x0($v0) */
	.word	0x84630000	/* lh          $v1, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0x00623021	/* addu        $a2, $v1, $v0 */
	.word	0x04C10002	/* bgez        $a2, . + 4 + (0x2 << 2) */
	.word	0x24040001	/* addiu       $a0, $zero, 0x1 */
	.word	0x2404FFFF	/* addiu       $a0, $zero, -0x1 */
	.word	0x8FB50010	/* lw          $s5, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x12A40002	/* beq         $s5, $a0, . + 4 + (0x2 << 2) */
	.word	0x000B1080	/* sll         $v0, $t3, 2 */
	.word	0x26940001	/* addiu       $s4, $s4, 0x1 */
	.word	0x3C158015	/* lui         $s5, 0x8015 */
	.word	0x26B5F100	/* addiu       $s5, $s5, -0xF00 */
	.word	0x00551821	/* addu        $v1, $v0, $s5 */
	.word	0xAFA40010	/* sw          $a0, 0x10($sp) */
	.word	0x005E1021	/* addu        $v0, $v0, $fp */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x8C630000	/* lw          $v1, 0x0($v1) */
	.word	0x00006025	/* move        $t4, $zero */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x2522000B	/* addiu       $v0, $t1, 0xB */
	.word	0x2C420296	/* sltiu       $v0, $v0, 0x296 */
	.word	0x10400021	/* beqz        $v0, . + 4 + (0x21 << 2) */
	.word	0x00033283	/* sra         $a2, $v1, 10 */
	.word	0x24E2000B	/* addiu       $v0, $a3, 0xB */
	.word	0x2C4201F6	/* sltiu       $v0, $v0, 0x1F6 */
	.word	0x1040001D	/* beqz        $v0, . + 4 + (0x1D << 2) */
	.word	0x3C040001	/* lui         $a0, 0x1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3484E000	/* ori         $a0, $a0, 0xE000 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x01C42021	/* addu        $a0, $t6, $a0 */
	.word	0x00648021	/* addu        $s0, $v1, $a0 */
	.word	0x24020005	/* addiu       $v0, $zero, 0x5 */
	.word	0xA2020003	/* sb          $v0, 0x3($s0) */
	.word	0x2402002A	/* addiu       $v0, $zero, 0x2A */
	.word	0xA2020007	/* sb          $v0, 0x7($s0) */
	.word	0x8F220000	/* lw          $v0, 0x0($t9) */
	.word	0x25CE0018	/* addiu       $t6, $t6, 0x18 */
	.word	0xA2020004	/* sb          $v0, 0x4($s0) */
	.word	0x8F220004	/* lw          $v0, 0x4($t9) */
	.word	0x240C0001	/* addiu       $t4, $zero, 0x1 */
	.word	0xA2020005	/* sb          $v0, 0x5($s0) */
	.word	0x8F220008	/* lw          $v0, 0x8($t9) */
	.word	0x27180001	/* addiu       $t8, $t8, 0x1 */
	.word	0xA2020006	/* sb          $v0, 0x6($s0) */
	.word	0x05000045	/* bltz        $t0, . + 4 + (0x45 << 2) */
	.word	0x29020002	/* slti        $v0, $t0, 0x2 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x29020004	/* slti        $v0, $t0, 0x4 */
	.word	0x10400041	/* beqz        $v0, . + 4 + (0x41 << 2) */
	.word	0x00000000	/* nop */
	.word	0x080110F0	/* j           func_800443C0 */
	.word	0x00000000	/* nop */
	.word	0x11800011	/* beqz        $t4, . + 4 + (0x11 << 2) */
	.word	0x01262021	/* addu        $a0, $t1, $a2 */
	.word	0x2485FFF5	/* addiu       $a1, $a0, -0xB */
	.word	0x24E3FFF5	/* addiu       $v1, $a3, -0xB */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x30A5FFFF	/* andi        $a1, $a1, 0xFFFF */
	.word	0x00A31025	/* or          $v0, $a1, $v1 */
	.word	0xAE020008	/* sw          $v0, 0x8($s0) */
	.word	0x24E2000B	/* addiu       $v0, $a3, 0xB */
	.word	0x2484000B	/* addiu       $a0, $a0, 0xB */
	.word	0x3084FFFF	/* andi        $a0, $a0, 0xFFFF */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00831825	/* or          $v1, $a0, $v1 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x00A22825	/* or          $a1, $a1, $v0 */
	.word	0xAE050010	/* sw          $a1, 0x10($s0) */
	.word	0xAE040014	/* sw          $a0, 0x14($s0) */
	.word	0xAE03000C	/* sw          $v1, 0xC($s0) */
	.word	0x11000005	/* beqz        $t0, . + 4 + (0x5 << 2) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x11020005	/* beq         $t0, $v0, . + 4 + (0x5 << 2) */
	.word	0x01269021	/* addu        $s2, $t1, $a2 */
	.word	0x080110ED	/* j           func_800443B4 */
	.word	0x00000000	/* nop */
	.word	0x080110EC	/* j           func_800443B0 */
	.word	0x24E70004	/* addiu       $a3, $a3, 0x4 */
	.word	0x24E7FFFC	/* addiu       $a3, $a3, -0x4 */
	.globl	func_800443B0
func_800443B0:
	.word	0x01269021	/* addu        $s2, $t1, $a2 */
	.globl	func_800443B4
func_800443B4:
	.word	0x00E08825	/* move        $s1, $a3 */
	.word	0x0801110F	/* j           func_8004443C */
	.word	0x254A0003	/* addiu       $t2, $t2, 0x3 */
	.globl	func_800443C0
func_800443C0:
	.word	0x11800011	/* beqz        $t4, . + 4 + (0x11 << 2) */
	.word	0x2525FFF5	/* addiu       $a1, $t1, -0xB */
	.word	0x00E62021	/* addu        $a0, $a3, $a2 */
	.word	0x2483FFF5	/* addiu       $v1, $a0, -0xB */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x30A5FFFF	/* andi        $a1, $a1, 0xFFFF */
	.word	0x00A31025	/* or          $v0, $a1, $v1 */
	.word	0xAE020008	/* sw          $v0, 0x8($s0) */
	.word	0x2522000B	/* addiu       $v0, $t1, 0xB */
	.word	0x2484000B	/* addiu       $a0, $a0, 0xB */
	.word	0x00042400	/* sll         $a0, $a0, 16 */
	.word	0x3042FFFF	/* andi        $v0, $v0, 0xFFFF */
	.word	0x00431825	/* or          $v1, $v0, $v1 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0x00A42825	/* or          $a1, $a1, $a0 */
	.word	0xAE050010	/* sw          $a1, 0x10($s0) */
	.word	0xAE020014	/* sw          $v0, 0x14($s0) */
	.word	0xAE03000C	/* sw          $v1, 0xC($s0) */
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0x11020005	/* beq         $t0, $v0, . + 4 + (0x5 << 2) */
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.word	0x11020005	/* beq         $t0, $v0, . + 4 + (0x5 << 2) */
	.word	0x01209025	/* move        $s2, $t1 */
	.word	0x0801110D	/* j           func_80044434 */
	.word	0x00000000	/* nop */
	.word	0x0801110C	/* j           func_80044430 */
	.word	0x25290004	/* addiu       $t1, $t1, 0x4 */
	.word	0x2529FFFC	/* addiu       $t1, $t1, -0x4 */
	.globl	func_80044430
func_80044430:
	.word	0x01209025	/* move        $s2, $t1 */
	.globl	func_80044434
func_80044434:
	.word	0x00E68821	/* addu        $s1, $a3, $a2 */
	.word	0x254A0004	/* addiu       $t2, $t2, 0x4 */
	.globl	func_8004443C
func_8004443C:
	.word	0x1180000D	/* beqz        $t4, . + 4 + (0xD << 2) */
	.word	0x2B0206F0	/* slti        $v0, $t8, 0x6F0 */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x8E620000	/* lw          $v0, 0x0($s3) */
	.word	0x00771824	/* and         $v1, $v1, $s7 */
	.word	0x004F1024	/* and         $v0, $v0, $t7 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE030000	/* sw          $v1, 0x0($s0) */
	.word	0x8E620000	/* lw          $v0, 0x0($s3) */
	.word	0x020F1824	/* and         $v1, $s0, $t7 */
	.word	0x00571024	/* and         $v0, $v0, $s7 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAE620000	/* sw          $v0, 0x0($s3) */
	.word	0x2B0206F0	/* slti        $v0, $t8, 0x6F0 */
	.word	0x1040002C	/* beqz        $v0, . + 4 + (0x2C << 2) */
	.word	0x25640001	/* addiu       $a0, $t3, 0x1 */
	.word	0x04810002	/* bgez        $a0, . + 4 + (0x2 << 2) */
	.word	0x00801025	/* move        $v0, $a0 */
	.word	0x25620200	/* addiu       $v0, $t3, 0x200 */
	.word	0x00025A43	/* sra         $t3, $v0, 9 */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x004D1021	/* addu        $v0, $v0, $t5 */
	.word	0x8C4289F4	/* lw          $v0, -0x760C($v0) */
	.word	0x000B1A40	/* sll         $v1, $t3, 9 */
	.word	0x0142102A	/* slt         $v0, $t2, $v0 */
	.word	0x1440001F	/* bnez        $v0, . + 4 + (0x1F << 2) */
	.word	0x00835823	/* subu        $t3, $a0, $v1 */
	.word	0x25AD0008	/* addiu       $t5, $t5, 0x8 */
	.word	0x3C08800C	/* lui         $t0, 0x800C */
	.word	0x010D4021	/* addu        $t0, $t0, $t5 */
	.word	0x8D0889F0	/* lw          $t0, -0x7610($t0) */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x15020003	/* bne         $t0, $v0, . + 4 + (0x3 << 2) */
	.word	0x000B1880	/* sll         $v1, $t3, 2 */
	.word	0x08011147	/* j           func_8004451C */
	.word	0x0000B025	/* move        $s6, $zero */
	.word	0x3C158015	/* lui         $s5, 0x8015 */
	.word	0x26B5F100	/* addiu       $s5, $s5, -0xF00 */
	.word	0x00751021	/* addu        $v0, $v1, $s5 */
	.word	0x007E1821	/* addu        $v1, $v1, $fp */
	.word	0x8C630000	/* lw          $v1, 0x0($v1) */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x0500000B	/* bltz        $t0, . + 4 + (0xB << 2) */
	.word	0x00023283	/* sra         $a2, $v0, 10 */
	.word	0x29020002	/* slti        $v0, $t0, 0x2 */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x29020004	/* slti        $v0, $t0, 0x4 */
	.word	0x02464823	/* subu        $t1, $s2, $a2 */
	.word	0x08011147	/* j           func_8004451C */
	.word	0x02203825	/* move        $a3, $s1 */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x00005025	/* move        $t2, $zero */
	.word	0x02404825	/* move        $t1, $s2 */
	.word	0x02263823	/* subu        $a3, $s1, $a2 */
	.globl	func_8004451C
func_8004451C:
	.word	0x00005025	/* move        $t2, $zero */
	.word	0x16C0FF41	/* bnez        $s6, . + 4 + (-0xBF << 2) */
	.word	0x000B1040	/* sll         $v0, $t3, 1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x8CA590A8	/* lw          $a1, -0x6F58($a1) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C088888	/* lui         $t0, 0x8888 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x35088889	/* ori         $t0, $t0, 0x8889 */
	.word	0x24A50001	/* addiu       $a1, $a1, 0x1 */
	.word	0x00A80018	/* mult        $a1, $t0 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC2590A8	/* sw          $a1, -0x6F58($at) */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8E630000	/* lw          $v1, 0x0($s3) */
	.word	0x3C0700FF	/* lui         $a3, 0xFF */
	.word	0x34E7FFFF	/* ori         $a3, $a3, 0xFFFF */
	.word	0x3C06FF00	/* lui         $a2, 0xFF00 */
	.word	0x00862024	/* and         $a0, $a0, $a2 */
	.word	0x00671824	/* and         $v1, $v1, $a3 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8E630000	/* lw          $v1, 0x0($s3) */
	.word	0x00471024	/* and         $v0, $v0, $a3 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE630000	/* sw          $v1, 0x0($s3) */
	.word	0x0000A810	/* mfhi        $s5 */
	.word	0x02A51821	/* addu        $v1, $s5, $a1 */
	.word	0x000319C3	/* sra         $v1, $v1, 7 */
	.word	0x000517C3	/* sra         $v0, $a1, 31 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x00031100	/* sll         $v0, $v1, 4 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x00021100	/* sll         $v0, $v0, 4 */
	.word	0x10A20010	/* beq         $a1, $v0, . + 4 + (0x10 << 2) */
	.word	0x2A82001E	/* slti        $v0, $s4, 0x1E */
	.word	0x10400018	/* beqz        $v0, . + 4 + (0x18 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C6390AC	/* lw          $v1, -0x6F54($v1) */
	.word	0x8C4290B0	/* lw          $v0, -0x6F50($v0) */
	.word	0x00000000	/* nop */
	.word	0x0043102A	/* slt         $v0, $v0, $v1 */
	.word	0x10400010	/* beqz        $v0, . + 4 + (0x10 << 2) */
	.word	0x2862003D	/* slti        $v0, $v1, 0x3D */
	.word	0x1440000E	/* bnez        $v0, . + 4 + (0xE << 2) */
	.word	0x00031043	/* sra         $v0, $v1, 1 */
	.word	0x0282102A	/* slt         $v0, $s4, $v0 */
	.word	0x1040000B	/* beqz        $v0, . + 4 + (0xB << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x3C07800C	/* lui         $a3, 0x800C */
	.word	0x24E789F0	/* addiu       $a3, $a3, -0x7610 */
	.word	0x24A590B8	/* addiu       $a1, $a1, -0x6F48 */
	.word	0x248490B4	/* addiu       $a0, $a0, -0x6F4C */
	.word	0xAC2090A8	/* sw          $zero, -0x6F58($at) */
	.word	0x0C0111A4	/* jal         func_80044690 */
	.word	0x24060010	/* addiu       $a2, $zero, 0x10 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C4290B0	/* lw          $v0, -0x6F50($v0) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC3490B0	/* sw          $s4, -0x6F50($at) */
	.word	0x8FBF003C	/* lw          $ra, 0x3C($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x8FBE0038	/* lw          $fp, 0x38($sp) */
	.word	0x8FB70034	/* lw          $s7, 0x34($sp) */
	.word	0x8FB60030	/* lw          $s6, 0x30($sp) */
	.word	0x8FB5002C	/* lw          $s5, 0x2C($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x27BD0040	/* addiu       $sp, $sp, 0x40 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC2290AC	/* sw          $v0, -0x6F54($at) */
	.globl	func_80044690
func_80044690:
	.word	0x27BDFFC0	/* addiu       $sp, $sp, -0x40 */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0x24D4FFFF	/* addiu       $s4, $a2, -0x1 */
	.word	0xAFB5002C	/* sw          $s5, 0x2C($sp) */
	.word	0x00E0A825	/* move        $s5, $a3 */
	.word	0x001410C0	/* sll         $v0, $s4, 3 */
	.word	0xAFB70034	/* sw          $s7, 0x34($sp) */
	.word	0xAFB60030	/* sw          $s6, 0x30($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0x2411FFFF	/* addiu       $s1, $zero, -0x1 */
	.word	0x00551021	/* addu        $v0, $v0, $s5 */
	.word	0xAFBF003C	/* sw          $ra, 0x3C($sp) */
	.word	0xAFBE0038	/* sw          $fp, 0x38($sp) */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0xAC510000	/* sw          $s1, 0x0($v0) */
	.word	0x00009825	/* move        $s3, $zero */
	.word	0x00A0B025	/* move        $s6, $a1 */
	.word	0x0080B825	/* move        $s7, $a0 */
	.word	0x1A80003D	/* blez        $s4, . + 4 + (0x3D << 2) */
	.word	0xAC400004	/* sw          $zero, 0x4($v0) */
	.word	0x3C1E8007	/* lui         $fp, 0x8007 */
	.word	0x27DE8660	/* addiu       $fp, $fp, -0x79A0 */
	.word	0x02A09025	/* move        $s2, $s5 */
	.word	0x26230001	/* addiu       $v1, $s1, 0x1 */
	.word	0x2C620005	/* sltiu       $v0, $v1, 0x5 */
	.word	0x10400020	/* beqz        $v0, . + 4 + (0x20 << 2) */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x005E1021	/* addu        $v0, $v0, $fp */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00400008	/* jr          $v0 */
	.word	0x00000000	/* nop */
	.word	0x0C01A05C	/* jal         func_80068170 */
	.word	0x00000000	/* nop */
	.word	0x00402025	/* move        $a0, $v0 */
	.word	0x04810002	/* bgez        $a0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24820003	/* addiu       $v0, $a0, 0x3 */
	.word	0x00028083	/* sra         $s0, $v0, 2 */
	.word	0x00101080	/* sll         $v0, $s0, 2 */
	.word	0x080111E0	/* j           func_80044780 */
	.word	0x00828023	/* subu        $s0, $a0, $v0 */
	.word	0x0C01A05C	/* jal         func_80068170 */
	.word	0x00000000	/* nop */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431821	/* addu        $v1, $v0, $v1 */
	.word	0x00031843	/* sra         $v1, $v1, 1 */
	.word	0x00031840	/* sll         $v1, $v1, 1 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x080111E0	/* j           func_80044780 */
	.word	0x24500002	/* addiu       $s0, $v0, 0x2 */
	.word	0x0C01A05C	/* jal         func_80068170 */
	.word	0x00000000	/* nop */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431821	/* addu        $v1, $v0, $v1 */
	.word	0x00038043	/* sra         $s0, $v1, 1 */
	.word	0x00101840	/* sll         $v1, $s0, 1 */
	.word	0x00438023	/* subu        $s0, $v0, $v1 */
	.globl	func_80044780
func_80044780:
	.word	0x0C01A05C	/* jal         func_80068170 */
	.word	0xAE500000	/* sw          $s0, 0x0($s2) */
	.word	0x3C031B4E	/* lui         $v1, 0x1B4E */
	.word	0x346381B5	/* ori         $v1, $v1, 0x81B5 */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x00021FC3	/* sra         $v1, $v0, 31 */
	.word	0x26730001	/* addiu       $s3, $s3, 0x1 */
	.word	0x02008825	/* move        $s1, $s0 */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x00082903	/* sra         $a1, $t0, 4 */
	.word	0x00A32823	/* subu        $a1, $a1, $v1 */
	.word	0x00052080	/* sll         $a0, $a1, 2 */
	.word	0x00852021	/* addu        $a0, $a0, $a1 */
	.word	0x00041900	/* sll         $v1, $a0, 4 */
	.word	0x00641823	/* subu        $v1, $v1, $a0 */
	.word	0x00031840	/* sll         $v1, $v1, 1 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x2442007D	/* addiu       $v0, $v0, 0x7D */
	.word	0xAE420004	/* sw          $v0, 0x4($s2) */
	.word	0x0274102A	/* slt         $v0, $s3, $s4 */
	.word	0x1440FFC8	/* bnez        $v0, . + 4 + (-0x38 << 2) */
	.word	0x26520008	/* addiu       $s2, $s2, 0x8 */
	.word	0x8EA30000	/* lw          $v1, 0x0($s5) */
	.word	0x00000000	/* nop */
	.word	0x04600026	/* bltz        $v1, . + 4 + (0x26 << 2) */
	.word	0x28620002	/* slti        $v0, $v1, 0x2 */
	.word	0x10400013	/* beqz        $v0, . + 4 + (0x13 << 2) */
	.word	0x28620004	/* slti        $v0, $v1, 0x4 */
	.word	0x0C01A05C	/* jal         func_80068170 */
	.word	0x00000000	/* nop */
	.word	0x3C0351EB	/* lui         $v1, 0x51EB */
	.word	0x3463851F	/* ori         $v1, $v1, 0x851F */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x00021FC3	/* sra         $v1, $v0, 31 */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x00082103	/* sra         $a0, $t0, 4 */
	.word	0x00832023	/* subu        $a0, $a0, $v1 */
	.word	0x00041840	/* sll         $v1, $a0, 1 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x000318C0	/* sll         $v1, $v1, 3 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x00031840	/* sll         $v1, $v1, 1 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x24420127	/* addiu       $v0, $v0, 0x127 */
	.word	0x0801121F	/* j           func_8004487C */
	.word	0xAEE20000	/* sw          $v0, 0x0($s7) */
	.word	0x10400010	/* beqz        $v0, . + 4 + (0x10 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C01A05C	/* jal         func_80068170 */
	.word	0x00000000	/* nop */
	.word	0x3C036666	/* lui         $v1, 0x6666 */
	.word	0x34636667	/* ori         $v1, $v1, 0x6667 */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x00021FC3	/* sra         $v1, $v0, 31 */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x00082103	/* sra         $a0, $t0, 4 */
	.word	0x00832023	/* subu        $a0, $a0, $v1 */
	.word	0x00041880	/* sll         $v1, $a0, 2 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x000318C0	/* sll         $v1, $v1, 3 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x244200DC	/* addiu       $v0, $v0, 0xDC */
	.word	0xAEC20000	/* sw          $v0, 0x0($s6) */
	.globl	func_8004487C
func_8004487C:
	.word	0x8EA70000	/* lw          $a3, 0x0($s5) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x10E20010	/* beq         $a3, $v0, . + 4 + (0x10 << 2) */
	.word	0x28E20002	/* slti        $v0, $a3, 0x2 */
	.word	0x10400005	/* beqz        $v0, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x10E0000A	/* beqz        $a3, . + 4 + (0xA << 2) */
	.word	0x00000000	/* nop */
	.word	0x08011238	/* j           func_800448E0 */
	.word	0x00000000	/* nop */
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0x10E2000A	/* beq         $a3, $v0, . + 4 + (0xA << 2) */
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.word	0x10E2000A	/* beq         $a3, $v0, . + 4 + (0xA << 2) */
	.word	0x2402027F	/* addiu       $v0, $zero, 0x27F */
	.word	0x08011238	/* j           func_800448E0 */
	.word	0x00000000	/* nop */
	.word	0x08011238	/* j           func_800448E0 */
	.word	0xAEC00000	/* sw          $zero, 0x0($s6) */
	.word	0x240201E0	/* addiu       $v0, $zero, 0x1E0 */
	.word	0x08011238	/* j           func_800448E0 */
	.word	0xAEC20000	/* sw          $v0, 0x0($s6) */
	.word	0x08011238	/* j           func_800448E0 */
	.word	0xAEE00000	/* sw          $zero, 0x0($s7) */
	.word	0xAEE20000	/* sw          $v0, 0x0($s7) */
	.globl	func_800448E0
func_800448E0:
	.word	0x8FBF003C	/* lw          $ra, 0x3C($sp) */
	.word	0x8FBE0038	/* lw          $fp, 0x38($sp) */
	.word	0x8FB70034	/* lw          $s7, 0x34($sp) */
	.word	0x8FB60030	/* lw          $s6, 0x30($sp) */
	.word	0x8FB5002C	/* lw          $s5, 0x2C($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0040	/* addiu       $sp, $sp, 0x40 */
	.globl	func_80044910
func_80044910:
	.word	0x27BDFFA0	/* addiu       $sp, $sp, -0x60 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429018	/* lw          $v0, -0x6FE8($v0) */
	.word	0xAFB5004C	/* sw          $s5, 0x4C($sp) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63901C	/* lw          $v1, -0x6FE4($v1) */
	.word	0x0080A825	/* move        $s5, $a0 */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C849020	/* lw          $a0, -0x6FE0($a0) */
	.word	0xAC23BE84	/* sw          $v1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAFB70054	/* sw          $s7, 0x54($sp) */
	.word	0x0000B825	/* move        $s7, $zero */
	.word	0xAFB20040	/* sw          $s2, 0x40($sp) */
	.word	0xAFBF005C	/* sw          $ra, 0x5C($sp) */
	.word	0xAFBE0058	/* sw          $fp, 0x58($sp) */
	.word	0xAFB60050	/* sw          $s6, 0x50($sp) */
	.word	0xAFB40048	/* sw          $s4, 0x48($sp) */
	.word	0xAFB30044	/* sw          $s3, 0x44($sp) */
	.word	0xAFB1003C	/* sw          $s1, 0x3C($sp) */
	.word	0xAFB00038	/* sw          $s0, 0x38($sp) */
	.word	0xAFA90014	/* sw          $t1, 0x14($sp) */
	.word	0xAC24BE88	/* sw          $a0, -0x4178($at) */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0x00009025	/* move        $s2, $zero */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x24420900	/* addiu       $v0, $v0, 0x900 */
	.word	0x24450400	/* addiu       $a1, $v0, 0x400 */
	.word	0x00402025	/* move        $a0, $v0 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE94	/* lw          $v1, -0x416C($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8FA90014	/* lw          $t1, 0x14($sp) */
	.word	0xAC23BE94	/* sw          $v1, -0x416C($at) */
	.word	0x84A30000	/* lh          $v1, 0x0($a1) */
	.word	0x84820000	/* lh          $v0, 0x0($a0) */
	.word	0x24A50002	/* addiu       $a1, $a1, 0x2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x26520001	/* addiu       $s2, $s2, 0x1 */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x02E2B821	/* addu        $s7, $s7, $v0 */
	.word	0x2A4200F0	/* slti        $v0, $s2, 0xF0 */
	.word	0x1440FFF6	/* bnez        $v0, . + 4 + (-0xA << 2) */
	.word	0x24840002	/* addiu       $a0, $a0, 0x2 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C6390BC	/* lw          $v1, -0x6F44($v1) */
	.word	0x00000000	/* nop */
	.word	0x02E3102A	/* slt         $v0, $s7, $v1 */
	.word	0x1040000B	/* beqz        $v0, . + 4 + (0xB << 2) */
	.word	0x00031140	/* sll         $v0, $v1, 5 */
	.word	0x0060B825	/* move        $s7, $v1 */
	.word	0x00571023	/* subu        $v0, $v0, $s7 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00571021	/* addu        $v0, $v0, $s7 */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x00021203	/* sra         $v0, $v0, 8 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC2290BC	/* sw          $v0, -0x6F44($at) */
	.word	0x0801128B	/* j           func_80044A2C */
	.word	0x0017BB83	/* sra         $s7, $s7, 14 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC3790BC	/* sw          $s7, -0x6F44($at) */
	.word	0x0017BB83	/* sra         $s7, $s7, 14 */
	.globl	func_80044A2C
func_80044A2C:
	.word	0x2AE200C9	/* slti        $v0, $s7, 0xC9 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x240B0001	/* addiu       $t3, $zero, 0x1 */
	.word	0x241700C8	/* addiu       $s7, $zero, 0xC8 */
	.word	0x3C038015	/* lui         $v1, 0x8015 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42F900	/* lw          $v0, -0x700($v0) */
	.word	0x8C63F100	/* lw          $v1, -0xF00($v1) */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x3C0C40FF	/* lui         $t4, 0x40FF */
	.word	0x3C1400FF	/* lui         $s4, 0xFF */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8C84F904	/* lw          $a0, -0x6FC($a0) */
	.word	0x00031A03	/* sra         $v1, $v1, 8 */
	.word	0x3694FFFF	/* ori         $s4, $s4, 0xFFFF */
	.word	0x358CFFFF	/* ori         $t4, $t4, 0xFFFF */
	.word	0x00009025	/* move        $s2, $zero */
	.word	0x240F0003	/* addiu       $t7, $zero, 0x3 */
	.word	0x240E0040	/* addiu       $t6, $zero, 0x40 */
	.word	0x240D0140	/* addiu       $t5, $zero, 0x140 */
	.word	0x3C1EFF00	/* lui         $fp, 0xFF00 */
	.word	0x3C185200	/* lui         $t8, 0x5200 */
	.word	0x00004025	/* move        $t0, $zero */
	.word	0x04610002	/* bgez        $v1, . + 4 + (0x2 << 2) */
	.word	0x0060B025	/* move        $s6, $v1 */
	.word	0x0016B023	/* negu        $s6, $s6 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42F104	/* lw          $v0, -0xEFC($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x00021203	/* sra         $v0, $v0, 8 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00405025	/* move        $t2, $v0 */
	.word	0x000A5023	/* negu        $t2, $t2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00628821	/* addu        $s1, $v1, $v0 */
	.word	0x26300004	/* addiu       $s0, $s1, 0x4 */
	.word	0x3242000F	/* andi        $v0, $s2, 0xF */
	.word	0x14400010	/* bnez        $v0, . + 4 + (0x10 << 2) */
	.word	0x02401025	/* move        $v0, $s2 */
	.word	0x000B1080	/* sll         $v0, $t3, 2 */
	.word	0x3C038015	/* lui         $v1, 0x8015 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C22F900	/* lw          $v0, -0x700($at) */
	.word	0x8C63F100	/* lw          $v1, -0xF00($v1) */
	.word	0x256B0001	/* addiu       $t3, $t3, 0x1 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031A03	/* sra         $v1, $v1, 8 */
	.word	0x0140B025	/* move        $s6, $t2 */
	.word	0x04610002	/* bgez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00605025	/* move        $t2, $v1 */
	.word	0x000A5023	/* negu        $t2, $t2 */
	.word	0x02401025	/* move        $v0, $s2 */
	.word	0x01562023	/* subu        $a0, $t2, $s6 */
	.word	0xA20FFFFF	/* sb          $t7, -0x1($s0) */
	.word	0x06410002	/* bgez        $s2, . + 4 + (0x2 << 2) */
	.word	0xA20E0003	/* sb          $t6, 0x3($s0) */
	.word	0x2642000F	/* addiu       $v0, $s2, 0xF */
	.word	0x00021103	/* sra         $v0, $v0, 4 */
	.word	0x00021100	/* sll         $v0, $v0, 4 */
	.word	0x02421023	/* subu        $v0, $s2, $v0 */
	.word	0x00820018	/* mult        $a0, $v0 */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x04810002	/* bgez        $a0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2484000F	/* addiu       $a0, $a0, 0xF */
	.word	0x00042103	/* sra         $a0, $a0, 4 */
	.word	0x02C42021	/* addu        $a0, $s6, $a0 */
	.word	0x01A41023	/* subu        $v0, $t5, $a0 */
	.word	0xA6020004	/* sh          $v0, 0x4($s0) */
	.word	0xA6020008	/* sh          $v0, 0x8($s0) */
	.word	0xA6120006	/* sh          $s2, 0x6($s0) */
	.word	0xA612000A	/* sh          $s2, 0xA($s0) */
	.word	0xAE0C0000	/* sw          $t4, 0x0($s0) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x00541024	/* and         $v0, $v0, $s4 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x02341824	/* and         $v1, $s1, $s4 */
	.word	0x005E1024	/* and         $v0, $v0, $fp */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAEA20000	/* sw          $v0, 0x0($s5) */
	.word	0x24840140	/* addiu       $a0, $a0, 0x140 */
	.word	0xA20E0013	/* sb          $t6, 0x13($s0) */
	.word	0xAE0C0010	/* sw          $t4, 0x10($s0) */
	.word	0xA6040014	/* sh          $a0, 0x14($s0) */
	.word	0xA6040018	/* sh          $a0, 0x18($s0) */
	.word	0xA612001A	/* sh          $s2, 0x1A($s0) */
	.word	0xA6120016	/* sh          $s2, 0x16($s0) */
	.word	0xA20F000F	/* sb          $t7, 0xF($s0) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x8E230010	/* lw          $v1, 0x10($s1) */
	.word	0x00541024	/* and         $v0, $v0, $s4 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE230010	/* sw          $v1, 0x10($s1) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x26310010	/* addiu       $s1, $s1, 0x10 */
	.word	0x02341824	/* and         $v1, $s1, $s4 */
	.word	0x005E1024	/* and         $v0, $v0, $fp */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAEA20000	/* sw          $v0, 0x0($s5) */
	.word	0x26100010	/* addiu       $s0, $s0, 0x10 */
	.word	0x26100010	/* addiu       $s0, $s0, 0x10 */
	.word	0x32420007	/* andi        $v0, $s2, 0x7 */
	.word	0x2653FFF8	/* addiu       $s3, $s2, -0x8 */
	.word	0x14400021	/* bnez        $v0, . + 4 + (0x21 << 2) */
	.word	0x26310010	/* addiu       $s1, $s1, 0x10 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE94	/* lw          $v0, -0x416C($v0) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0xAC22BE94	/* sw          $v0, -0x416C($at) */
	.word	0xAFA80010	/* sw          $t0, 0x10($sp) */
	.word	0xAFAA0018	/* sw          $t2, 0x18($sp) */
	.word	0xAFAB001C	/* sw          $t3, 0x1C($sp) */
	.word	0xAFAC0020	/* sw          $t4, 0x20($sp) */
	.word	0xAFAD0024	/* sw          $t5, 0x24($sp) */
	.word	0xAFAE0028	/* sw          $t6, 0x28($sp) */
	.word	0xAFAF002C	/* sw          $t7, 0x2C($sp) */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAFB80030	/* sw          $t8, 0x30($sp) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE84	/* lw          $v1, -0x417C($v1) */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE88	/* lw          $v0, -0x4178($v0) */
	.word	0x8C84BE80	/* lw          $a0, -0x4180($a0) */
	.word	0x00031A00	/* sll         $v1, $v1, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0x8FB80030	/* lw          $t8, 0x30($sp) */
	.word	0x8FAF002C	/* lw          $t7, 0x2C($sp) */
	.word	0x8FAE0028	/* lw          $t6, 0x28($sp) */
	.word	0x8FAD0024	/* lw          $t5, 0x24($sp) */
	.word	0x8FAC0020	/* lw          $t4, 0x20($sp) */
	.word	0x8FAB001C	/* lw          $t3, 0x1C($sp) */
	.word	0x8FAA0018	/* lw          $t2, 0x18($sp) */
	.word	0x8FA80010	/* lw          $t0, 0x10($sp) */
	.word	0x00824825	/* or          $t1, $a0, $v0 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x8CA58F1C	/* lw          $a1, -0x70E4($a1) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x3404C000	/* ori         $a0, $zero, 0xC000 */
	.word	0x01042021	/* addu        $a0, $t0, $a0 */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0x00A42021	/* addu        $a0, $a1, $a0 */
	.word	0x3402C014	/* ori         $v0, $zero, 0xC014 */
	.word	0x01021021	/* addu        $v0, $t0, $v0 */
	.word	0x24030050	/* addiu       $v1, $zero, 0x50 */
	.word	0x24060004	/* addiu       $a2, $zero, 0x4 */
	.word	0xA0860003	/* sb          $a2, 0x3($a0) */
	.word	0xA0830007	/* sb          $v1, 0x7($a0) */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0xA0A60003	/* sb          $a2, 0x3($a1) */
	.word	0xA0A30007	/* sb          $v1, 0x7($a1) */
	.word	0xA20E0003	/* sb          $t6, 0x3($s0) */
	.word	0xA20FFFFF	/* sb          $t7, -0x1($s0) */
	.word	0x01B71023	/* subu        $v0, $t5, $s7 */
	.word	0x00561023	/* subu        $v0, $v0, $s6 */
	.word	0xA4820008	/* sh          $v0, 0x8($a0) */
	.word	0x01B61023	/* subu        $v0, $t5, $s6 */
	.word	0xA4820010	/* sh          $v0, 0x10($a0) */
	.word	0x26C20140	/* addiu       $v0, $s6, 0x140 */
	.word	0xAC89000C	/* sw          $t1, 0xC($a0) */
	.word	0xAC980004	/* sw          $t8, 0x4($a0) */
	.word	0xA4930012	/* sh          $s3, 0x12($a0) */
	.word	0xA493000A	/* sh          $s3, 0xA($a0) */
	.word	0xA4A20008	/* sh          $v0, 0x8($a1) */
	.word	0x26E20140	/* addiu       $v0, $s7, 0x140 */
	.word	0x02C21021	/* addu        $v0, $s6, $v0 */
	.word	0xA4A20010	/* sh          $v0, 0x10($a1) */
	.word	0x01381025	/* or          $v0, $t1, $t8 */
	.word	0xACA20004	/* sw          $v0, 0x4($a1) */
	.word	0x24020141	/* addiu       $v0, $zero, 0x141 */
	.word	0x00561023	/* subu        $v0, $v0, $s6 */
	.word	0xACA0000C	/* sw          $zero, 0xC($a1) */
	.word	0xA4B30012	/* sh          $s3, 0x12($a1) */
	.word	0xA4B3000A	/* sh          $s3, 0xA($a1) */
	.word	0xA6020004	/* sh          $v0, 0x4($s0) */
	.word	0x26C2013F	/* addiu       $v0, $s6, 0x13F */
	.word	0xA6020008	/* sh          $v0, 0x8($s0) */
	.word	0x3C024200	/* lui         $v0, 0x4200 */
	.word	0x01221025	/* or          $v0, $t1, $v0 */
	.word	0xAE020000	/* sw          $v0, 0x0($s0) */
	.word	0xA613000A	/* sh          $s3, 0xA($s0) */
	.word	0xA6130006	/* sh          $s3, 0x6($s0) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x8C830000	/* lw          $v1, 0x0($a0) */
	.word	0x00541024	/* and         $v0, $v0, $s4 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAC830000	/* sw          $v1, 0x0($a0) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x00942024	/* and         $a0, $a0, $s4 */
	.word	0x005E1024	/* and         $v0, $v0, $fp */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0xAEA20000	/* sw          $v0, 0x0($s5) */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x00541024	/* and         $v0, $v0, $s4 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x00B42824	/* and         $a1, $a1, $s4 */
	.word	0x005E1024	/* and         $v0, $v0, $fp */
	.word	0x00451025	/* or          $v0, $v0, $a1 */
	.word	0xAEA20000	/* sw          $v0, 0x0($s5) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x00541024	/* and         $v0, $v0, $s4 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.word	0x8EA70000	/* lw          $a3, 0x0($s5) */
	.word	0x02341024	/* and         $v0, $s1, $s4 */
	.word	0x00FE3824	/* and         $a3, $a3, $fp */
	.word	0x00E23825	/* or          $a3, $a3, $v0 */
	.word	0x26520001	/* addiu       $s2, $s2, 0x1 */
	.word	0x2A4201E8	/* slti        $v0, $s2, 0x1E8 */
	.word	0x26310010	/* addiu       $s1, $s1, 0x10 */
	.word	0x25080028	/* addiu       $t0, $t0, 0x28 */
	.word	0x26100010	/* addiu       $s0, $s0, 0x10 */
	.word	0x1440FF39	/* bnez        $v0, . + 4 + (-0xC7 << 2) */
	.word	0xAEA70000	/* sw          $a3, 0x0($s5) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C430000	/* lw          $v1, 0x0($v0) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00E62024	/* and         $a0, $a3, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0xAC430000	/* sw          $v1, 0x0($v0) */
	.word	0x8EA30000	/* lw          $v1, 0x0($s5) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAEA30000	/* sw          $v1, 0x0($s5) */
	.word	0x8FBF005C	/* lw          $ra, 0x5C($sp) */
	.word	0x8FB00038	/* lw          $s0, 0x38($sp) */
	.word	0x8FB1003C	/* lw          $s1, 0x3C($sp) */
	.word	0x8FB20040	/* lw          $s2, 0x40($sp) */
	.word	0x8FB30044	/* lw          $s3, 0x44($sp) */
	.word	0x8FB40048	/* lw          $s4, 0x48($sp) */
	.word	0x8FB5004C	/* lw          $s5, 0x4C($sp) */
	.word	0x8FB60050	/* lw          $s6, 0x50($sp) */
	.word	0x8FB70054	/* lw          $s7, 0x54($sp) */
	.word	0x8FBE0058	/* lw          $fp, 0x58($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0060	/* addiu       $sp, $sp, 0x60 */
	.globl	func_80044EA4
func_80044EA4:
	.word	0x27BDFFA0	/* addiu       $sp, $sp, -0x60 */
	.word	0xAFB70054	/* sw          $s7, 0x54($sp) */
	.word	0x0080B825	/* move        $s7, $a0 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0xAFB40048	/* sw          $s4, 0x48($sp) */
	.word	0x3C07FFFE	/* lui         $a3, 0xFFFE */
	.word	0x3C060001	/* lui         $a2, 0x1 */
	.word	0x3C058015	/* lui         $a1, 0x8015 */
	.word	0x24A5F900	/* addiu       $a1, $a1, -0x700 */
	.word	0x34C6FFFE	/* ori         $a2, $a2, 0xFFFE */
	.word	0x34E70002	/* ori         $a3, $a3, 0x2 */
	.word	0x0000A025	/* move        $s4, $zero */
	.word	0x2484F100	/* addiu       $a0, $a0, -0xF00 */
	.word	0xAFBF005C	/* sw          $ra, 0x5C($sp) */
	.word	0xAFBE0058	/* sw          $fp, 0x58($sp) */
	.word	0xAFB60050	/* sw          $s6, 0x50($sp) */
	.word	0xAFB5004C	/* sw          $s5, 0x4C($sp) */
	.word	0xAFB30044	/* sw          $s3, 0x44($sp) */
	.word	0xAFB20040	/* sw          $s2, 0x40($sp) */
	.word	0xAFB1003C	/* sw          $s1, 0x3C($sp) */
	.word	0xAFB00038	/* sw          $s0, 0x38($sp) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x00000000	/* nop */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00028A43	/* sra         $s1, $v0, 9 */
	.word	0x0226102A	/* slt         $v0, $s1, $a2 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00F1102A	/* slt         $v0, $a3, $s1 */
	.word	0x02203025	/* move        $a2, $s1 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x02203825	/* move        $a3, $s1 */
	.word	0x26940001	/* addiu       $s4, $s4, 0x1 */
	.word	0x2A820200	/* slti        $v0, $s4, 0x200 */
	.word	0x24A50004	/* addiu       $a1, $a1, 0x4 */
	.word	0x1440FFF0	/* bnez        $v0, . + 4 + (-0x10 << 2) */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x00061023	/* negu        $v0, $a2 */
	.word	0x24420014	/* addiu       $v0, $v0, 0x14 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C6390C4	/* lw          $v1, -0x6F3C($v1) */
	.word	0x00473821	/* addu        $a3, $v0, $a3 */
	.word	0xAFA20020	/* sw          $v0, 0x20($sp) */
	.word	0x00E3102A	/* slt         $v0, $a3, $v1 */
	.word	0x1040000A	/* beqz        $v0, . + 4 + (0xA << 2) */
	.word	0xAFA70028	/* sw          $a3, 0x28($sp) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x244200FF	/* addiu       $v0, $v0, 0xFF */
	.word	0x00021203	/* sra         $v0, $v0, 8 */
	.word	0x080113E4	/* j           func_80044F90 */
	.word	0xAFA20028	/* sw          $v0, 0x28($sp) */
	.word	0x8FA80028	/* lw          $t0, 0x28($sp) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC2890C4	/* sw          $t0, -0x6F3C($at) */
	.globl	func_80044F90
func_80044F90:
	.word	0x8FA80028	/* lw          $t0, 0x28($sp) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC2890C4	/* sw          $t0, -0x6F3C($at) */
	.word	0x25080004	/* addiu       $t0, $t0, 0x4 */
	.word	0x290200C9	/* slti        $v0, $t0, 0xC9 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0xAFA80028	/* sw          $t0, 0x28($sp) */
	.word	0x240800C8	/* addiu       $t0, $zero, 0xC8 */
	.word	0xAFA80028	/* sw          $t0, 0x28($sp) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C05800C	/* lui         $a1, 0x800C */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x8CA5897C	/* lw          $a1, -0x7684($a1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x3C04800C	/* lui         $a0, 0x800C */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C848980	/* lw          $a0, -0x7680($a0) */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0xAC25BE84	/* sw          $a1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C428978	/* lw          $v0, -0x7688($v0) */
	.word	0x3C0800FF	/* lui         $t0, 0xFF */
	.word	0xAC24BE88	/* sw          $a0, -0x4178($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3508FFFF	/* ori         $t0, $t0, 0xFFFF */
	.word	0x3C060001	/* lui         $a2, 0x1 */
	.word	0x3C168015	/* lui         $s6, 0x8015 */
	.word	0x26D6F100	/* addiu       $s6, $s6, -0xF00 */
	.word	0x34C6E000	/* ori         $a2, $a2, 0xE000 */
	.word	0xAFA80030	/* sw          $t0, 0x30($sp) */
	.word	0x0000A025	/* move        $s4, $zero */
	.word	0x0000F025	/* move        $fp, $zero */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0x0066A821	/* addu        $s5, $v1, $a2 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC20BE8C	/* sw          $zero, -0x4174($at) */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0x26B30004	/* addiu       $s3, $s5, 0x4 */
	.word	0x00141880	/* sll         $v1, $s4, 2 */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x8C23F900	/* lw          $v1, -0x700($at) */
	.word	0x8EC20000	/* lw          $v0, 0x0($s6) */
	.word	0x001490C0	/* sll         $s2, $s4, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x8FA80020	/* lw          $t0, 0x20($sp) */
	.word	0x00028A43	/* sra         $s1, $v0, 9 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C016842	/* jal         func_8005A108 */
	.word	0x02288821	/* addu        $s1, $s1, $t0 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0167FA	/* jal         func_80059FE8 */
	.word	0x000882C3	/* sra         $s0, $t0, 11 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x24020005	/* addiu       $v0, $zero, 0x5 */
	.word	0xA262FFFF	/* sb          $v0, -0x1($s3) */
	.word	0x2605013C	/* addiu       $a1, $s0, 0x13C */
	.word	0x24020028	/* addiu       $v0, $zero, 0x28 */
	.word	0xA2620003	/* sb          $v0, 0x3($s3) */
	.word	0x30A5FFFF	/* andi        $a1, $a1, 0xFFFF */
	.word	0x26100144	/* addiu       $s0, $s0, 0x144 */
	.word	0x3210FFFF	/* andi        $s0, $s0, 0xFFFF */
	.word	0x001E30C0	/* sll         $a2, $fp, 3 */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x000822C3	/* sra         $a0, $t0, 11 */
	.word	0x248300EC	/* addiu       $v1, $a0, 0xEC */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x00A31025	/* or          $v0, $a1, $v1 */
	.word	0x248400F4	/* addiu       $a0, $a0, 0xF4 */
	.word	0x00042400	/* sll         $a0, $a0, 16 */
	.word	0x02031825	/* or          $v1, $s0, $v1 */
	.word	0x00A42825	/* or          $a1, $a1, $a0 */
	.word	0xAE65000C	/* sw          $a1, 0xC($s3) */
	.word	0xAE630008	/* sw          $v1, 0x8($s3) */
	.word	0x02048025	/* or          $s0, $s0, $a0 */
	.word	0xAE620004	/* sw          $v0, 0x4($s3) */
	.word	0x04C10002	/* bgez        $a2, . + 4 + (0x2 << 2) */
	.word	0xAE700010	/* sw          $s0, 0x10($s3) */
	.word	0x24C601FF	/* addiu       $a2, $a2, 0x1FF */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x00061243	/* sra         $v0, $a2, 9 */
	.word	0x8C8490C0	/* lw          $a0, -0x6F40($a0) */
	.word	0x244500C8	/* addiu       $a1, $v0, 0xC8 */
	.word	0x04810002	/* bgez        $a0, . + 4 + (0x2 << 2) */
	.word	0x00801825	/* move        $v1, $a0 */
	.word	0x24830FFF	/* addiu       $v1, $a0, 0xFFF */
	.word	0x00031B03	/* sra         $v1, $v1, 12 */
	.word	0x00031B00	/* sll         $v1, $v1, 12 */
	.word	0x00831823	/* subu        $v1, $a0, $v1 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000220C0	/* sll         $a0, $v0, 3 */
	.word	0x04810002	/* bgez        $a0, . + 4 + (0x2 << 2) */
	.word	0x3C0251EB	/* lui         $v0, 0x51EB */
	.word	0x24840FFF	/* addiu       $a0, $a0, 0xFFF */
	.word	0x00042303	/* sra         $a0, $a0, 12 */
	.word	0x00A42023	/* subu        $a0, $a1, $a0 */
	.word	0x3442851F	/* ori         $v0, $v0, 0x851F */
	.word	0x00820018	/* mult        $a0, $v0 */
	.word	0x000417C3	/* sra         $v0, $a0, 31 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x27DE0019	/* addiu       $fp, $fp, 0x19 */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x00081983	/* sra         $v1, $t0, 6 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00822023	/* subu        $a0, $a0, $v0 */
	.word	0xAC24BE8C	/* sw          $a0, -0x4174($at) */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0x26D60004	/* addiu       $s6, $s6, 0x4 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE84	/* lw          $a0, -0x417C($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE88	/* lw          $v1, -0x4178($v1) */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x3C032A00	/* lui         $v1, 0x2A00 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAE620000	/* sw          $v0, 0x0($s3) */
	.word	0x8EA30000	/* lw          $v1, 0x0($s5) */
	.word	0x3C08FF00	/* lui         $t0, 0xFF00 */
	.word	0x00681824	/* and         $v1, $v1, $t0 */
	.word	0x8FA80030	/* lw          $t0, 0x30($sp) */
	.word	0x8EE20000	/* lw          $v0, 0x0($s7) */
	.word	0x26940001	/* addiu       $s4, $s4, 0x1 */
	.word	0x00481024	/* and         $v0, $v0, $t0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAEA30000	/* sw          $v1, 0x0($s5) */
	.word	0x8EE20000	/* lw          $v0, 0x0($s7) */
	.word	0x02A81824	/* and         $v1, $s5, $t0 */
	.word	0x3C08FF00	/* lui         $t0, 0xFF00 */
	.word	0x00481024	/* and         $v0, $v0, $t0 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAEE20000	/* sw          $v0, 0x0($s7) */
	.word	0x2A820200	/* slti        $v0, $s4, 0x200 */
	.word	0x26730018	/* addiu       $s3, $s3, 0x18 */
	.word	0x1440FF8F	/* bnez        $v0, . + 4 + (-0x71 << 2) */
	.word	0x26B50018	/* addiu       $s5, $s5, 0x18 */
	.word	0x3C128008	/* lui         $s2, 0x8008 */
	.word	0x8E5290C0	/* lw          $s2, -0x6F40($s2) */
	.word	0x00000000	/* nop */
	.word	0x0C016842	/* jal         func_8005A108 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C0167FA	/* jal         func_80059FE8 */
	.word	0x00408025	/* move        $s0, $v0 */
	.word	0x00108100	/* sll         $s0, $s0, 4 */
	.word	0x00021100	/* sll         $v0, $v0, 4 */
	.word	0x000212C3	/* sra         $v0, $v0, 11 */
	.word	0x001082C3	/* sra         $s0, $s0, 11 */
	.word	0x26100140	/* addiu       $s0, $s0, 0x140 */
	.word	0x244200F0	/* addiu       $v0, $v0, 0xF0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3210FFFF	/* andi        $s0, $s0, 0xFFFF */
	.word	0x02028025	/* or          $s0, $s0, $v0 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C016842	/* jal         func_8005A108 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C0167FA	/* jal         func_80059FE8 */
	.word	0x00408025	/* move        $s0, $v0 */
	.word	0x8FA80028	/* lw          $t0, 0x28($sp) */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x01100018	/* mult        $t0, $s0 */
	.word	0x8C848F20	/* lw          $a0, -0x70E0($a0) */
	.word	0x3C05800C	/* lui         $a1, 0x800C */
	.word	0x00041980	/* sll         $v1, $a0, 6 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x000318C0	/* sll         $v1, $v1, 3 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x00032080	/* sll         $a0, $v1, 2 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C848F1C	/* lw          $a0, -0x70E4($a0) */
	.word	0x00031980	/* sll         $v1, $v1, 6 */
	.word	0x00003812	/* mflo        $a3 */
	.word	0x8CA58980	/* lw          $a1, -0x7680($a1) */
	.word	0x00832021	/* addu        $a0, $a0, $v1 */
	.word	0x01020018	/* mult        $t0, $v0 */
	.word	0x3C03800C	/* lui         $v1, 0x800C */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63897C	/* lw          $v1, -0x7684($v1) */
	.word	0xAC25BE88	/* sw          $a1, -0x4178($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C428978	/* lw          $v0, -0x7688($v0) */
	.word	0xAC23BE84	/* sw          $v1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x00071AC3	/* sra         $v1, $a3, 11 */
	.word	0x00004812	/* mflo        $t1 */
	.word	0x000912C3	/* sra         $v0, $t1, 11 */
	.word	0x3C060001	/* lui         $a2, 0x1 */
	.word	0x34C69800	/* ori         $a2, $a2, 0x9800 */
	.word	0x244200F0	/* addiu       $v0, $v0, 0xF0 */
	.word	0x24630140	/* addiu       $v1, $v1, 0x140 */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x0086B021	/* addu        $s6, $a0, $a2 */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0x00628025	/* or          $s0, $v1, $v0 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAC20BE8C	/* sw          $zero, -0x4174($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE84	/* lw          $v0, -0x417C($v0) */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE80	/* lw          $a0, -0x4180($a0) */
	.word	0x00021200	/* sll         $v0, $v0, 8 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE88	/* lw          $v1, -0x4178($v1) */
	.word	0x8C427174	/* lw          $v0, 0x7174($v0) */
	.word	0x24080040	/* addiu       $t0, $zero, 0x40 */
	.word	0xAFA80018	/* sw          $t0, 0x18($sp) */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x28422000	/* slti        $v0, $v0, 0x2000 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x00839825	/* or          $s3, $a0, $v1 */
	.word	0x24080080	/* addiu       $t0, $zero, 0x80 */
	.word	0xAFA80018	/* sw          $t0, 0x18($sp) */
	.word	0x3C1E00FF	/* lui         $fp, 0xFF */
	.word	0x8FB50018	/* lw          $s5, 0x18($sp) */
	.word	0x37DEFFFF	/* ori         $fp, $fp, 0xFFFF */
	.word	0x24140001	/* addiu       $s4, $zero, 0x1 */
	.word	0x26D1001C	/* addiu       $s1, $s6, 0x1C */
	.word	0x24020008	/* addiu       $v0, $zero, 0x8 */
	.word	0xA222FFE7	/* sb          $v0, -0x19($s1) */
	.word	0x24020038	/* addiu       $v0, $zero, 0x38 */
	.word	0xA222FFEB	/* sb          $v0, -0x15($s1) */
	.word	0x8FA80010	/* lw          $t0, 0x10($sp) */
	.word	0xAE30FFF4	/* sw          $s0, -0xC($s1) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0xAE28FFEC	/* sw          $t0, -0x14($s1) */
	.word	0x8C6390C0	/* lw          $v1, -0x6F40($v1) */
	.word	0x001411C0	/* sll         $v0, $s4, 7 */
	.word	0x00629021	/* addu        $s2, $v1, $v0 */
	.word	0x0C016842	/* jal         func_8005A108 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C0167FA	/* jal         func_80059FE8 */
	.word	0x00408025	/* move        $s0, $v0 */
	.word	0x00108100	/* sll         $s0, $s0, 4 */
	.word	0x00021100	/* sll         $v0, $v0, 4 */
	.word	0x000212C3	/* sra         $v0, $v0, 11 */
	.word	0x001082C3	/* sra         $s0, $s0, 11 */
	.word	0x26100140	/* addiu       $s0, $s0, 0x140 */
	.word	0x244200F0	/* addiu       $v0, $v0, 0xF0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3210FFFF	/* andi        $s0, $s0, 0xFFFF */
	.word	0x02028025	/* or          $s0, $s0, $v0 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C016842	/* jal         func_8005A108 */
	.word	0xAE30FFFC	/* sw          $s0, -0x4($s1) */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C0167FA	/* jal         func_80059FE8 */
	.word	0x00408025	/* move        $s0, $v0 */
	.word	0x8FA80028	/* lw          $t0, 0x28($sp) */
	.word	0xAE33FFF0	/* sw          $s3, -0x10($s1) */
	.word	0x01100018	/* mult        $t0, $s0 */
	.word	0x02A02825	/* move        $a1, $s5 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00031AC3	/* sra         $v1, $v1, 11 */
	.word	0x24630140	/* addiu       $v1, $v1, 0x140 */
	.word	0x01020018	/* mult        $t0, $v0 */
	.word	0x3C023A00	/* lui         $v0, 0x3A00 */
	.word	0x02621025	/* or          $v0, $s3, $v0 */
	.word	0xAE22FFE8	/* sw          $v0, -0x18($s1) */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x000412C3	/* sra         $v0, $a0, 11 */
	.word	0x244200F0	/* addiu       $v0, $v0, 0xF0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00628025	/* or          $s0, $v1, $v0 */
	.word	0x06A10002	/* bgez        $s5, . + 4 + (0x2 << 2) */
	.word	0xAE300004	/* sw          $s0, 0x4($s1) */
	.word	0x26A5001F	/* addiu       $a1, $s5, 0x1F */
	.word	0x00051143	/* sra         $v0, $a1, 5 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22BE8C	/* sw          $v0, -0x4174($at) */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0x26940001	/* addiu       $s4, $s4, 0x1 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE84	/* lw          $a0, -0x417C($a0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE88	/* lw          $v0, -0x4178($v0) */
	.word	0x8C63BE80	/* lw          $v1, -0x4180($v1) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x8FA80018	/* lw          $t0, 0x18($sp) */
	.word	0x00629825	/* or          $s3, $v1, $v0 */
	.word	0xAE33FFF8	/* sw          $s3, -0x8($s1) */
	.word	0xAE330000	/* sw          $s3, 0x0($s1) */
	.word	0x8EE20000	/* lw          $v0, 0x0($s7) */
	.word	0x8EC30000	/* lw          $v1, 0x0($s6) */
	.word	0x02A8A821	/* addu        $s5, $s5, $t0 */
	.word	0x3C08FF00	/* lui         $t0, 0xFF00 */
	.word	0x005E1024	/* and         $v0, $v0, $fp */
	.word	0x00681824	/* and         $v1, $v1, $t0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAEC30000	/* sw          $v1, 0x0($s6) */
	.word	0x8EE70000	/* lw          $a3, 0x0($s7) */
	.word	0x02DE1024	/* and         $v0, $s6, $fp */
	.word	0x00E83824	/* and         $a3, $a3, $t0 */
	.word	0x00E23825	/* or          $a3, $a3, $v0 */
	.word	0x2A820021	/* slti        $v0, $s4, 0x21 */
	.word	0x26D60024	/* addiu       $s6, $s6, 0x24 */
	.word	0x26310024	/* addiu       $s1, $s1, 0x24 */
	.word	0x1440FFAA	/* bnez        $v0, . + 4 + (-0x56 << 2) */
	.word	0xAEE70000	/* sw          $a3, 0x0($s7) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C427174	/* lw          $v0, 0x7174($v0) */
	.word	0x00000000	/* nop */
	.word	0x28422000	/* slti        $v0, $v0, 0x2000 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x0801153F	/* j           func_800454FC */
	.word	0x34848B28	/* ori         $a0, $a0, 0x8B28 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.globl	func_800454FC
func_800454FC:
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C430000	/* lw          $v1, 0x0($v0) */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00E62024	/* and         $a0, $a3, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0xAC430000	/* sw          $v1, 0x0($v0) */
	.word	0x8EE30000	/* lw          $v1, 0x0($s7) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAEE30000	/* sw          $v1, 0x0($s7) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C4290C0	/* lw          $v0, -0x6F40($v0) */
	.word	0x8FBF005C	/* lw          $ra, 0x5C($sp) */
	.word	0x8FB00038	/* lw          $s0, 0x38($sp) */
	.word	0x8FB1003C	/* lw          $s1, 0x3C($sp) */
	.word	0x8FB20040	/* lw          $s2, 0x40($sp) */
	.word	0x8FB30044	/* lw          $s3, 0x44($sp) */
	.word	0x8FB40048	/* lw          $s4, 0x48($sp) */
	.word	0x8FB5004C	/* lw          $s5, 0x4C($sp) */
	.word	0x8FB60050	/* lw          $s6, 0x50($sp) */
	.word	0x8FB70054	/* lw          $s7, 0x54($sp) */
	.word	0x8FBE0058	/* lw          $fp, 0x58($sp) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x24420032	/* addiu       $v0, $v0, 0x32 */
	.word	0xAC2290C0	/* sw          $v0, -0x6F40($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0060	/* addiu       $sp, $sp, 0x60 */
	.globl	func_800455A8
func_800455A8:
	.word	0x27BDFF70	/* addiu       $sp, $sp, -0x90 */
	.word	0x27A20074	/* addiu       $v0, $sp, 0x74 */
	.word	0xAFB5008C	/* sw          $s5, 0x8C($sp) */
	.word	0xAFB40088	/* sw          $s4, 0x88($sp) */
	.word	0xAFB30084	/* sw          $s3, 0x84($sp) */
	.word	0xAFB20080	/* sw          $s2, 0x80($sp) */
	.word	0xAFB1007C	/* sw          $s1, 0x7C($sp) */
	.word	0xAFB00078	/* sw          $s0, 0x78($sp) */
	.word	0x00807825	/* move        $t7, $a0 */
	.word	0x00007025	/* move        $t6, $zero */
	.word	0x24180040	/* addiu       $t8, $zero, 0x40 */
	.word	0x2407001D	/* addiu       $a3, $zero, 0x1D */
	.word	0xAC400000	/* sw          $zero, 0x0($v0) */
	.word	0x24E7FFFF	/* addiu       $a3, $a3, -0x1 */
	.word	0x04E1FFFD	/* bgez        $a3, . + 4 + (-0x3 << 2) */
	.word	0x2442FFFC	/* addiu       $v0, $v0, -0x4 */
	.word	0x3C140001	/* lui         $s4, 0x1 */
	.word	0x3C10800C	/* lui         $s0, 0x800C */
	.word	0x3C0D00FF	/* lui         $t5, 0xFF */
	.word	0x3C118015	/* lui         $s1, 0x8015 */
	.word	0x2631F100	/* addiu       $s1, $s1, -0xF00 */
	.word	0x35ADFFFF	/* ori         $t5, $t5, 0xFFFF */
	.word	0x26108978	/* addiu       $s0, $s0, -0x7688 */
	.word	0x3694E000	/* ori         $s4, $s4, 0xE000 */
	.word	0x00006025	/* move        $t4, $zero */
	.word	0x24130005	/* addiu       $s3, $zero, 0x5 */
	.word	0x24120028	/* addiu       $s2, $zero, 0x28 */
	.word	0x241501E8	/* addiu       $s5, $zero, 0x1E8 */
	.word	0x000C1080	/* sll         $v0, $t4, 2 */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C22F900	/* lw          $v0, -0x700($at) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x00000000	/* nop */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031023	/* negu        $v0, $v1 */
	.word	0x04410003	/* bgez        $v0, . + 4 + (0x3 << 2) */
	.word	0x00021AC3	/* sra         $v1, $v0, 11 */
	.word	0x244207FF	/* addiu       $v0, $v0, 0x7FF */
	.word	0x00021AC3	/* sra         $v1, $v0, 11 */
	.word	0x2462000F	/* addiu       $v0, $v1, 0xF */
	.word	0x2C42001E	/* sltiu       $v0, $v0, 0x1E */
	.word	0x10400006	/* beqz        $v0, . + 4 + (0x6 << 2) */
	.word	0x00031880	/* sll         $v1, $v1, 2 */
	.word	0x007D1821	/* addu        $v1, $v1, $sp */
	.word	0x8C62003C	/* lw          $v0, 0x3C($v1) */
	.word	0x00000000	/* nop */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0xAC62003C	/* sw          $v0, 0x3C($v1) */
	.word	0x25820001	/* addiu       $v0, $t4, 0x1 */
	.word	0x3042000F	/* andi        $v0, $v0, 0xF */
	.word	0x1440005F	/* bnez        $v0, . + 4 + (0x5F << 2) */
	.word	0x000E1040	/* sll         $v0, $t6, 1 */
	.word	0x004E1021	/* addu        $v0, $v0, $t6 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00544821	/* addu        $t1, $v0, $s4 */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0x270BFFF6	/* addiu       $t3, $t8, -0xA */
	.word	0x270A001A	/* addiu       $t2, $t8, 0x1A */
	.word	0x3C19FF00	/* lui         $t9, 0xFF00 */
	.word	0x03A03025	/* move        $a2, $sp */
	.word	0x02A04025	/* move        $t0, $s5 */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x00000000	/* nop */
	.word	0x1040004C	/* beqz        $v0, . + 4 + (0x4C << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x25CE0001	/* addiu       $t6, $t6, 0x1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00692821	/* addu        $a1, $v1, $t1 */
	.word	0xA0B30003	/* sb          $s3, 0x3($a1) */
	.word	0xA0B20007	/* sb          $s2, 0x7($a1) */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x00000000	/* nop */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x28620011	/* slti        $v0, $v1, 0x11 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x25290018	/* addiu       $t1, $t1, 0x18 */
	.word	0x24030010	/* addiu       $v1, $zero, 0x10 */
	.word	0x8E020000	/* lw          $v0, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2442000F	/* addiu       $v0, $v0, 0xF */
	.word	0x00021103	/* sra         $v0, $v0, 4 */
	.word	0xA0A20004	/* sb          $v0, 0x4($a1) */
	.word	0x8E020004	/* lw          $v0, 0x4($s0) */
	.word	0x00000000	/* nop */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2442000F	/* addiu       $v0, $v0, 0xF */
	.word	0x00021103	/* sra         $v0, $v0, 4 */
	.word	0xA0A20005	/* sb          $v0, 0x5($a1) */
	.word	0x8E020008	/* lw          $v0, 0x8($s0) */
	.word	0x00000000	/* nop */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2442000F	/* addiu       $v0, $v0, 0xF */
	.word	0x00021103	/* sra         $v0, $v0, 4 */
	.word	0xA0A20006	/* sb          $v0, 0x6($a1) */
	.word	0x2502FFE6	/* addiu       $v0, $t0, -0x1A */
	.word	0x90A30007	/* lbu         $v1, 0x7($a1) */
	.word	0xA4A2000A	/* sh          $v0, 0xA($a1) */
	.word	0xA4A2000E	/* sh          $v0, 0xE($a1) */
	.word	0x2502000A	/* addiu       $v0, $t0, 0xA */
	.word	0x34630002	/* ori         $v1, $v1, 0x2 */
	.word	0xA0A30007	/* sb          $v1, 0x7($a1) */
	.word	0xA4A20012	/* sh          $v0, 0x12($a1) */
	.word	0xA4A20016	/* sh          $v0, 0x16($a1) */
	.word	0xA4AB0008	/* sh          $t3, 0x8($a1) */
	.word	0xA4AA000C	/* sh          $t2, 0xC($a1) */
	.word	0xA4AB0010	/* sh          $t3, 0x10($a1) */
	.word	0xA4AA0014	/* sh          $t2, 0x14($a1) */
	.word	0x8DE20000	/* lw          $v0, 0x0($t7) */
	.word	0x8CA40000	/* lw          $a0, 0x0($a1) */
	.word	0x004D1024	/* and         $v0, $v0, $t5 */
	.word	0x00992024	/* and         $a0, $a0, $t9 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0xACA40000	/* sw          $a0, 0x0($a1) */
	.word	0x8DE20000	/* lw          $v0, 0x0($t7) */
	.word	0x00AD1824	/* and         $v1, $a1, $t5 */
	.word	0x00591024	/* and         $v0, $v0, $t9 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xADE20000	/* sw          $v0, 0x0($t7) */
	.word	0xACC00000	/* sw          $zero, 0x0($a2) */
	.word	0x24E70001	/* addiu       $a3, $a3, 0x1 */
	.word	0x28E2001E	/* slti        $v0, $a3, 0x1E */
	.word	0x24C60004	/* addiu       $a2, $a2, 0x4 */
	.word	0x1440FFAD	/* bnez        $v0, . + 4 + (-0x53 << 2) */
	.word	0x2508FFF0	/* addiu       $t0, $t0, -0x10 */
	.word	0x27180010	/* addiu       $t8, $t8, 0x10 */
	.word	0x258C0001	/* addiu       $t4, $t4, 0x1 */
	.word	0x29820200	/* slti        $v0, $t4, 0x200 */
	.word	0x1440FF86	/* bnez        $v0, . + 4 + (-0x7A << 2) */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B28	/* ori         $a0, $a0, 0x8B28 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8DE30000	/* lw          $v1, 0x0($t7) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00852024	/* and         $a0, $a0, $a1 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8DE30000	/* lw          $v1, 0x0($t7) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xADE30000	/* sw          $v1, 0x0($t7) */
	.word	0x8FB00078	/* lw          $s0, 0x78($sp) */
	.word	0x8FB1007C	/* lw          $s1, 0x7C($sp) */
	.word	0x8FB20080	/* lw          $s2, 0x80($sp) */
	.word	0x8FB30084	/* lw          $s3, 0x84($sp) */
	.word	0x8FB40088	/* lw          $s4, 0x88($sp) */
	.word	0x8FB5008C	/* lw          $s5, 0x8C($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0090	/* addiu       $sp, $sp, 0x90 */
	.globl	func_80045898
func_80045898:
	.word	0x3C08800C	/* lui         $t0, 0x800C */
	.word	0x3C0C00FF	/* lui         $t4, 0xFF */
	.word	0x3C0A8015	/* lui         $t2, 0x8015 */
	.word	0x3C098015	/* lui         $t1, 0x8015 */
	.word	0x2529F100	/* addiu       $t1, $t1, -0xF00 */
	.word	0x254AF900	/* addiu       $t2, $t2, -0x700 */
	.word	0x358CFFFF	/* ori         $t4, $t4, 0xFFFF */
	.word	0x25088978	/* addiu       $t0, $t0, -0x7688 */
	.word	0x00806825	/* move        $t5, $a0 */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0x24190004	/* addiu       $t9, $zero, 0x4 */
	.word	0x24180050	/* addiu       $t8, $zero, 0x50 */
	.word	0x240F00F0	/* addiu       $t7, $zero, 0xF0 */
	.word	0x3C0EFF00	/* lui         $t6, 0xFF00 */
	.word	0x340BC000	/* ori         $t3, $zero, 0xC000 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x8D240000	/* lw          $a0, 0x0($t1) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8D450000	/* lw          $a1, 0x0($t2) */
	.word	0x006B3021	/* addu        $a2, $v1, $t3 */
	.word	0xA0D90003	/* sb          $t9, 0x3($a2) */
	.word	0xA0D80007	/* sb          $t8, 0x7($a2) */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x00852021	/* addu        $a0, $a0, $a1 */
	.word	0xA0C20004	/* sb          $v0, 0x4($a2) */
	.word	0x8D020004	/* lw          $v0, 0x4($t0) */
	.word	0x000421C3	/* sra         $a0, $a0, 7 */
	.word	0xA0C20005	/* sb          $v0, 0x5($a2) */
	.word	0x8D020008	/* lw          $v0, 0x8($t0) */
	.word	0x00000000	/* nop */
	.word	0xA0C20006	/* sb          $v0, 0x6($a2) */
	.word	0x8D02000C	/* lw          $v0, 0xC($t0) */
	.word	0x00000000	/* nop */
	.word	0xA0C2000C	/* sb          $v0, 0xC($a2) */
	.word	0x8D020010	/* lw          $v0, 0x10($t0) */
	.word	0x00000000	/* nop */
	.word	0xA0C2000D	/* sb          $v0, 0xD($a2) */
	.word	0x8D020014	/* lw          $v0, 0x14($t0) */
	.word	0x00000000	/* nop */
	.word	0xA0C2000E	/* sb          $v0, 0xE($a2) */
	.word	0x2882FF01	/* slti        $v0, $a0, -0xFF */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x28820100	/* slti        $v0, $a0, 0x100 */
	.word	0x08011660	/* j           func_80045980 */
	.word	0x2404FF01	/* addiu       $a0, $zero, -0xFF */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240400FF	/* addiu       $a0, $zero, 0xFF */
	.globl	func_80045980
func_80045980:
	.word	0x24E20040	/* addiu       $v0, $a3, 0x40 */
	.word	0xA4C20008	/* sh          $v0, 0x8($a2) */
	.word	0xA4C20010	/* sh          $v0, 0x10($a2) */
	.word	0x248200F0	/* addiu       $v0, $a0, 0xF0 */
	.word	0xA4C20012	/* sh          $v0, 0x12($a2) */
	.word	0xA4CF000A	/* sh          $t7, 0xA($a2) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x8CC30000	/* lw          $v1, 0x0($a2) */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x006E1824	/* and         $v1, $v1, $t6 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACC30000	/* sw          $v1, 0x0($a2) */
	.word	0x8DA30000	/* lw          $v1, 0x0($t5) */
	.word	0x00CC1024	/* and         $v0, $a2, $t4 */
	.word	0x006E1824	/* and         $v1, $v1, $t6 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x24E70001	/* addiu       $a3, $a3, 0x1 */
	.word	0x28E20200	/* slti        $v0, $a3, 0x200 */
	.word	0x256B0014	/* addiu       $t3, $t3, 0x14 */
	.word	0x254A0004	/* addiu       $t2, $t2, 0x4 */
	.word	0x25290004	/* addiu       $t1, $t1, 0x4 */
	.word	0x1440FFBF	/* bnez        $v0, . + 4 + (-0x41 << 2) */
	.word	0xADA30000	/* sw          $v1, 0x0($t5) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_800459E4
func_800459E4:
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429070	/* lw          $v0, -0x6F90($v0) */
	.word	0x00806025	/* move        $t4, $a0 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x3C0451EB	/* lui         $a0, 0x51EB */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x000318C0	/* sll         $v1, $v1, 3 */
	.word	0x3484851F	/* ori         $a0, $a0, 0x851F */
	.word	0x00640018	/* mult        $v1, $a0 */
	.word	0x27BDFFF8	/* addiu       $sp, $sp, -0x8 */
	.word	0xAFB00000	/* sw          $s0, 0x0($sp) */
	.word	0x00031FC3	/* sra         $v1, $v1, 31 */
	.word	0x3C0B800C	/* lui         $t3, 0x800C */
	.word	0x3C0A00FF	/* lui         $t2, 0xFF */
	.word	0x3C088015	/* lui         $t0, 0x8015 */
	.word	0x3C078015	/* lui         $a3, 0x8015 */
	.word	0x24E7F100	/* addiu       $a3, $a3, -0xF00 */
	.word	0x2508F900	/* addiu       $t0, $t0, -0x700 */
	.word	0x354AFFFF	/* ori         $t2, $t2, 0xFFFF */
	.word	0x256B8978	/* addiu       $t3, $t3, -0x7688 */
	.word	0x00008010	/* mfhi        $s0 */
	.word	0x00101143	/* sra         $v0, $s0, 5 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x240300F0	/* addiu       $v1, $zero, 0xF0 */
	.word	0x00627823	/* subu        $t7, $v1, $v0 */
	.word	0x244E00F0	/* addiu       $t6, $v0, 0xF0 */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x24190004	/* addiu       $t9, $zero, 0x4 */
	.word	0x24180050	/* addiu       $t8, $zero, 0x50 */
	.word	0x3C0DFF00	/* lui         $t5, 0xFF00 */
	.word	0x3409C000	/* ori         $t1, $zero, 0xC000 */
	.word	0x8CE30000	/* lw          $v1, 0x0($a3) */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x00000000	/* nop */
	.word	0x00622021	/* addu        $a0, $v1, $v0 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x000411C3	/* sra         $v0, $a0, 7 */
	.word	0x24440080	/* addiu       $a0, $v0, 0x80 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00692821	/* addu        $a1, $v1, $t1 */
	.word	0xA0B90003	/* sb          $t9, 0x3($a1) */
	.word	0x04810003	/* bgez        $a0, . + 4 + (0x3 << 2) */
	.word	0xA0B80007	/* sb          $t8, 0x7($a1) */
	.word	0x080116B4	/* j           func_80045AD0 */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x28820100	/* slti        $v0, $a0, 0x100 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240400FF	/* addiu       $a0, $zero, 0xFF */
	.globl	func_80045AD0
func_80045AD0:
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0xA0A40005	/* sb          $a0, 0x5($a1) */
	.word	0xA0A20004	/* sb          $v0, 0x4($a1) */
	.word	0x8D620008	/* lw          $v0, 0x8($t3) */
	.word	0xA0A4000C	/* sb          $a0, 0xC($a1) */
	.word	0xA0A20006	/* sb          $v0, 0x6($a1) */
	.word	0x8D62001C	/* lw          $v0, 0x1C($t3) */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0xA0A2000D	/* sb          $v0, 0xD($a1) */
	.word	0x8D640020	/* lw          $a0, 0x20($t3) */
	.word	0x24C20040	/* addiu       $v0, $a2, 0x40 */
	.word	0xA4A20008	/* sh          $v0, 0x8($a1) */
	.word	0xA4A20010	/* sh          $v0, 0x10($a1) */
	.word	0xA4AE0012	/* sh          $t6, 0x12($a1) */
	.word	0xA4AF000A	/* sh          $t7, 0xA($a1) */
	.word	0xA0A4000E	/* sb          $a0, 0xE($a1) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x006D1824	/* and         $v1, $v1, $t5 */
	.word	0x004A1024	/* and         $v0, $v0, $t2 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.word	0x8D830000	/* lw          $v1, 0x0($t4) */
	.word	0x00AA1024	/* and         $v0, $a1, $t2 */
	.word	0x006D1824	/* and         $v1, $v1, $t5 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x24C60001	/* addiu       $a2, $a2, 0x1 */
	.word	0x28C20200	/* slti        $v0, $a2, 0x200 */
	.word	0x25290014	/* addiu       $t1, $t1, 0x14 */
	.word	0x25080004	/* addiu       $t0, $t0, 0x4 */
	.word	0x24E70004	/* addiu       $a3, $a3, 0x4 */
	.word	0x1440FFC5	/* bnez        $v0, . + 4 + (-0x3B << 2) */
	.word	0xAD830000	/* sw          $v1, 0x0($t4) */
	.word	0x8FB00000	/* lw          $s0, 0x0($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0008	/* addiu       $sp, $sp, 0x8 */
	.globl	func_80045B5C
func_80045B5C:
	.word	0x27BDFFF8	/* addiu       $sp, $sp, -0x8 */
	.word	0xAFB00000	/* sw          $s0, 0x0($sp) */
	.word	0x3C07800C	/* lui         $a3, 0x800C */
	.word	0x3C0B00FF	/* lui         $t3, 0xFF */
	.word	0x3C098015	/* lui         $t1, 0x8015 */
	.word	0x3C088015	/* lui         $t0, 0x8015 */
	.word	0x2508F100	/* addiu       $t0, $t0, -0xF00 */
	.word	0x2529F900	/* addiu       $t1, $t1, -0x700 */
	.word	0x356BFFFF	/* ori         $t3, $t3, 0xFFFF */
	.word	0x24E78978	/* addiu       $a3, $a3, -0x7688 */
	.word	0x24100004	/* addiu       $s0, $zero, 0x4 */
	.word	0x00806025	/* move        $t4, $a0 */
	.word	0x00006825	/* move        $t5, $zero */
	.word	0x24190050	/* addiu       $t9, $zero, 0x50 */
	.word	0x24180140	/* addiu       $t8, $zero, 0x140 */
	.word	0x240F00F0	/* addiu       $t7, $zero, 0xF0 */
	.word	0x3C0EFF00	/* lui         $t6, 0xFF00 */
	.word	0x340AC000	/* ori         $t2, $zero, 0xC000 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x8D250000	/* lw          $a1, 0x0($t1) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8D040000	/* lw          $a0, 0x0($t0) */
	.word	0x006A1821	/* addu        $v1, $v1, $t2 */
	.word	0xA0700003	/* sb          $s0, 0x3($v1) */
	.word	0xA0790007	/* sb          $t9, 0x7($v1) */
	.word	0x8CE20000	/* lw          $v0, 0x0($a3) */
	.word	0x00052983	/* sra         $a1, $a1, 6 */
	.word	0xA0620004	/* sb          $v0, 0x4($v1) */
	.word	0x8CE20004	/* lw          $v0, 0x4($a3) */
	.word	0x00042183	/* sra         $a0, $a0, 6 */
	.word	0xA0620005	/* sb          $v0, 0x5($v1) */
	.word	0x8CE20008	/* lw          $v0, 0x8($a3) */
	.word	0x24840140	/* addiu       $a0, $a0, 0x140 */
	.word	0xA0620006	/* sb          $v0, 0x6($v1) */
	.word	0x8CE20024	/* lw          $v0, 0x24($a3) */
	.word	0x24A500F0	/* addiu       $a1, $a1, 0xF0 */
	.word	0xA062000C	/* sb          $v0, 0xC($v1) */
	.word	0x8CE20028	/* lw          $v0, 0x28($a3) */
	.word	0x8C660000	/* lw          $a2, 0x0($v1) */
	.word	0xA062000D	/* sb          $v0, 0xD($v1) */
	.word	0x8CE2002C	/* lw          $v0, 0x2C($a3) */
	.word	0xA4650012	/* sh          $a1, 0x12($v1) */
	.word	0xA4640010	/* sh          $a0, 0x10($v1) */
	.word	0xA46F000A	/* sh          $t7, 0xA($v1) */
	.word	0xA4780008	/* sh          $t8, 0x8($v1) */
	.word	0xA062000E	/* sb          $v0, 0xE($v1) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x00CE3024	/* and         $a2, $a2, $t6 */
	.word	0x004B1024	/* and         $v0, $v0, $t3 */
	.word	0x00C23025	/* or          $a2, $a2, $v0 */
	.word	0xAC660000	/* sw          $a2, 0x0($v1) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x006B1824	/* and         $v1, $v1, $t3 */
	.word	0x004E1024	/* and         $v0, $v0, $t6 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD820000	/* sw          $v0, 0x0($t4) */
	.word	0x25AD0001	/* addiu       $t5, $t5, 0x1 */
	.word	0x29A20200	/* slti        $v0, $t5, 0x200 */
	.word	0x25290004	/* addiu       $t1, $t1, 0x4 */
	.word	0x25080004	/* addiu       $t0, $t0, 0x4 */
	.word	0x1440FFCB	/* bnez        $v0, . + 4 + (-0x35 << 2) */
	.word	0x254A0014	/* addiu       $t2, $t2, 0x14 */
	.word	0x8FB00000	/* lw          $s0, 0x0($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0008	/* addiu       $sp, $sp, 0x8 */
	.globl	func_80045C88
func_80045C88:
	.word	0x27BDFFA0	/* addiu       $sp, $sp, -0x60 */
	.word	0xAFB00038	/* sw          $s0, 0x38($sp) */
	.word	0x3C108015	/* lui         $s0, 0x8015 */
	.word	0x2610F100	/* addiu       $s0, $s0, -0xF00 */
	.word	0xAFB60050	/* sw          $s6, 0x50($sp) */
	.word	0xAFBF005C	/* sw          $ra, 0x5C($sp) */
	.word	0xAFBE0058	/* sw          $fp, 0x58($sp) */
	.word	0xAFB70054	/* sw          $s7, 0x54($sp) */
	.word	0xAFB5004C	/* sw          $s5, 0x4C($sp) */
	.word	0xAFB40048	/* sw          $s4, 0x48($sp) */
	.word	0xAFB30044	/* sw          $s3, 0x44($sp) */
	.word	0xAFB20040	/* sw          $s2, 0x40($sp) */
	.word	0xAFB1003C	/* sw          $s1, 0x3C($sp) */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42F900	/* lw          $v0, -0x700($v0) */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x0080B025	/* move        $s6, $a0 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429070	/* lw          $v0, -0x6F90($v0) */
	.word	0x00038A43	/* sra         $s1, $v1, 9 */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0x02228821	/* addu        $s1, $s1, $v0 */
	.word	0x2404FC00	/* addiu       $a0, $zero, -0x400 */
	.word	0x0C016842	/* jal         func_8005A108 */
	.word	0xAFA20020	/* sw          $v0, 0x20($sp) */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x2404FC00	/* addiu       $a0, $zero, -0x400 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x000612C3	/* sra         $v0, $a2, 11 */
	.word	0x24420140	/* addiu       $v0, $v0, 0x140 */
	.word	0x0C0167FA	/* jal         func_80059FE8 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0xAFA60030	/* sw          $a2, 0x30($sp) */
	.word	0x3C12800C	/* lui         $s2, 0x800C */
	.word	0x8FB50010	/* lw          $s5, 0x10($sp) */
	.word	0x26528978	/* addiu       $s2, $s2, -0x7688 */
	.word	0x24140001	/* addiu       $s4, $zero, 0x1 */
	.word	0x2413FC08	/* addiu       $s3, $zero, -0x3F8 */
	.word	0x261E0004	/* addiu       $fp, $s0, 0x4 */
	.word	0x2417001C	/* addiu       $s7, $zero, 0x1C */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x000612C3	/* sra         $v0, $a2, 11 */
	.word	0x244200F0	/* addiu       $v0, $v0, 0xF0 */
	.word	0xAFA20018	/* sw          $v0, 0x18($sp) */
	.word	0x8FA40018	/* lw          $a0, 0x18($sp) */
	.word	0x00000000	/* nop */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C060001	/* lui         $a2, 0x1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34C66000	/* ori         $a2, $a2, 0x6000 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x02E61021	/* addu        $v0, $s7, $a2 */
	.word	0xAFA60028	/* sw          $a2, 0x28($sp) */
	.word	0x24060006	/* addiu       $a2, $zero, 0x6 */
	.word	0x00628021	/* addu        $s0, $v1, $v0 */
	.word	0xA2060003	/* sb          $a2, 0x3($s0) */
	.word	0x24060030	/* addiu       $a2, $zero, 0x30 */
	.word	0xA2060007	/* sb          $a2, 0x7($s0) */
	.word	0x24060140	/* addiu       $a2, $zero, 0x140 */
	.word	0xA6060008	/* sh          $a2, 0x8($s0) */
	.word	0x240600F0	/* addiu       $a2, $zero, 0xF0 */
	.word	0xA606000A	/* sh          $a2, 0xA($s0) */
	.word	0xA6040012	/* sh          $a0, 0x12($s0) */
	.word	0xA6150010	/* sh          $s5, 0x10($s0) */
	.word	0x00141880	/* sll         $v1, $s4, 2 */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x8C23F900	/* lw          $v1, -0x700($at) */
	.word	0x8FC20000	/* lw          $v0, 0x0($fp) */
	.word	0x8FA60020	/* lw          $a2, 0x20($sp) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00028A43	/* sra         $s1, $v0, 9 */
	.word	0x02602025	/* move        $a0, $s3 */
	.word	0x0C016842	/* jal         func_8005A108 */
	.word	0x02268821	/* addu        $s1, $s1, $a2 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x02602025	/* move        $a0, $s3 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x000612C3	/* sra         $v0, $a2, 11 */
	.word	0x00000000	/* nop */
	.word	0x0C0167FA	/* jal         func_80059FE8 */
	.word	0x24550140	/* addiu       $s5, $v0, 0x140 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0xA6150018	/* sh          $s5, 0x18($s0) */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x26940001	/* addiu       $s4, $s4, 0x1 */
	.word	0x26F7001C	/* addiu       $s7, $s7, 0x1C */
	.word	0x27DE0004	/* addiu       $fp, $fp, 0x4 */
	.word	0x26730008	/* addiu       $s3, $s3, 0x8 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x000612C3	/* sra         $v0, $a2, 11 */
	.word	0x244400F0	/* addiu       $a0, $v0, 0xF0 */
	.word	0xA604001A	/* sh          $a0, 0x1A($s0) */
	.word	0x8E420000	/* lw          $v0, 0x0($s2) */
	.word	0x3C06FF00	/* lui         $a2, 0xFF00 */
	.word	0xA2020004	/* sb          $v0, 0x4($s0) */
	.word	0x8E420004	/* lw          $v0, 0x4($s2) */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0xA2020005	/* sb          $v0, 0x5($s0) */
	.word	0x8E420008	/* lw          $v0, 0x8($s2) */
	.word	0x00000000	/* nop */
	.word	0xA2020006	/* sb          $v0, 0x6($s0) */
	.word	0x8E420024	/* lw          $v0, 0x24($s2) */
	.word	0x00000000	/* nop */
	.word	0xA202000C	/* sb          $v0, 0xC($s0) */
	.word	0x8E420028	/* lw          $v0, 0x28($s2) */
	.word	0x00000000	/* nop */
	.word	0xA202000D	/* sb          $v0, 0xD($s0) */
	.word	0x8E42002C	/* lw          $v0, 0x2C($s2) */
	.word	0x00000000	/* nop */
	.word	0xA202000E	/* sb          $v0, 0xE($s0) */
	.word	0x8E420024	/* lw          $v0, 0x24($s2) */
	.word	0x00000000	/* nop */
	.word	0xA2020014	/* sb          $v0, 0x14($s0) */
	.word	0x8E420028	/* lw          $v0, 0x28($s2) */
	.word	0x00000000	/* nop */
	.word	0xA2020015	/* sb          $v0, 0x15($s0) */
	.word	0x8E42002C	/* lw          $v0, 0x2C($s2) */
	.word	0x00000000	/* nop */
	.word	0xA2020016	/* sb          $v0, 0x16($s0) */
	.word	0x8FA60030	/* lw          $a2, 0x30($sp) */
	.word	0x8EC20000	/* lw          $v0, 0x0($s6) */
	.word	0x00000000	/* nop */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE030000	/* sw          $v1, 0x0($s0) */
	.word	0x8EC30000	/* lw          $v1, 0x0($s6) */
	.word	0x3C06FF00	/* lui         $a2, 0xFF00 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x8FA60030	/* lw          $a2, 0x30($sp) */
	.word	0x00000000	/* nop */
	.word	0x02061024	/* and         $v0, $s0, $a2 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x2A820200	/* slti        $v0, $s4, 0x200 */
	.word	0x1440FF9E	/* bnez        $v0, . + 4 + (-0x62 << 2) */
	.word	0xAEC30000	/* sw          $v1, 0x0($s6) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x24060006	/* addiu       $a2, $zero, 0x6 */
	.word	0xA0266003	/* sb          $a2, 0x6003($at) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x24060030	/* addiu       $a2, $zero, 0x30 */
	.word	0xA0266007	/* sb          $a2, 0x6007($at) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x24060140	/* addiu       $a2, $zero, 0x140 */
	.word	0xA4266008	/* sh          $a2, 0x6008($at) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x240600F0	/* addiu       $a2, $zero, 0xF0 */
	.word	0xA426600A	/* sh          $a2, 0x600A($at) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA4356010	/* sh          $s5, 0x6010($at) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA4246012	/* sh          $a0, 0x6012($at) */
	.word	0x97A60010	/* lhu         $a2, 0x10($sp) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA4266018	/* sh          $a2, 0x6018($at) */
	.word	0x97A60018	/* lhu         $a2, 0x18($sp) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA426601A	/* sh          $a2, 0x601A($at) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C428978	/* lw          $v0, -0x7688($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA0226004	/* sb          $v0, 0x6004($at) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C42897C	/* lw          $v0, -0x7684($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA0226005	/* sb          $v0, 0x6005($at) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C428980	/* lw          $v0, -0x7680($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA0226006	/* sb          $v0, 0x6006($at) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C42899C	/* lw          $v0, -0x7664($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA022600C	/* sb          $v0, 0x600C($at) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C4289A0	/* lw          $v0, -0x7660($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA022600D	/* sb          $v0, 0x600D($at) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C4289A4	/* lw          $v0, -0x765C($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA022600E	/* sb          $v0, 0x600E($at) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C42899C	/* lw          $v0, -0x7664($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA0226014	/* sb          $v0, 0x6014($at) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C4289A0	/* lw          $v0, -0x7660($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA0226015	/* sb          $v0, 0x6015($at) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C4289A4	/* lw          $v0, -0x765C($v0) */
	.word	0x8FA60028	/* lw          $a2, 0x28($sp) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA0226016	/* sb          $v0, 0x6016($at) */
	.word	0x00668021	/* addu        $s0, $v1, $a2 */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x8EC20000	/* lw          $v0, 0x0($s6) */
	.word	0x3C0400FF	/* lui         $a0, 0xFF */
	.word	0x3484FFFF	/* ori         $a0, $a0, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00441024	/* and         $v0, $v0, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE030000	/* sw          $v1, 0x0($s0) */
	.word	0x8EC20000	/* lw          $v0, 0x0($s6) */
	.word	0x02042024	/* and         $a0, $s0, $a0 */
	.word	0x00451024	/* and         $v0, $v0, $a1 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0xAEC20000	/* sw          $v0, 0x0($s6) */
	.word	0x8FBF005C	/* lw          $ra, 0x5C($sp) */
	.word	0x8FB00038	/* lw          $s0, 0x38($sp) */
	.word	0x8FB1003C	/* lw          $s1, 0x3C($sp) */
	.word	0x8FB20040	/* lw          $s2, 0x40($sp) */
	.word	0x8FB30044	/* lw          $s3, 0x44($sp) */
	.word	0x8FB40048	/* lw          $s4, 0x48($sp) */
	.word	0x8FB5004C	/* lw          $s5, 0x4C($sp) */
	.word	0x8FB60050	/* lw          $s6, 0x50($sp) */
	.word	0x8FB70054	/* lw          $s7, 0x54($sp) */
	.word	0x8FBE0058	/* lw          $fp, 0x58($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0060	/* addiu       $sp, $sp, 0x60 */
	.globl	func_800460B0
func_800460B0:
	.word	0x3C09800C	/* lui         $t1, 0x800C */
	.word	0x3C0D00FF	/* lui         $t5, 0xFF */
	.word	0x3C0B8015	/* lui         $t3, 0x8015 */
	.word	0x3C0A8015	/* lui         $t2, 0x8015 */
	.word	0x254AF100	/* addiu       $t2, $t2, -0xF00 */
	.word	0x256BF900	/* addiu       $t3, $t3, -0x700 */
	.word	0x35ADFFFF	/* ori         $t5, $t5, 0xFFFF */
	.word	0x25298978	/* addiu       $t1, $t1, -0x7688 */
	.word	0x00807025	/* move        $t6, $a0 */
	.word	0x00004025	/* move        $t0, $zero */
	.word	0x24190004	/* addiu       $t9, $zero, 0x4 */
	.word	0x24180050	/* addiu       $t8, $zero, 0x50 */
	.word	0x3C0FFF00	/* lui         $t7, 0xFF00 */
	.word	0x340CC000	/* ori         $t4, $zero, 0xC000 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x8D650000	/* lw          $a1, 0x0($t3) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8D440000	/* lw          $a0, 0x0($t2) */
	.word	0x006C1821	/* addu        $v1, $v1, $t4 */
	.word	0xA0790003	/* sb          $t9, 0x3($v1) */
	.word	0xA0780007	/* sb          $t8, 0x7($v1) */
	.word	0x8D220000	/* lw          $v0, 0x0($t1) */
	.word	0x000529C3	/* sra         $a1, $a1, 7 */
	.word	0xA0620004	/* sb          $v0, 0x4($v1) */
	.word	0x8D220004	/* lw          $v0, 0x4($t1) */
	.word	0x000421C3	/* sra         $a0, $a0, 7 */
	.word	0xA0620005	/* sb          $v0, 0x5($v1) */
	.word	0x8D220008	/* lw          $v0, 0x8($t1) */
	.word	0x248400F0	/* addiu       $a0, $a0, 0xF0 */
	.word	0xA0620006	/* sb          $v0, 0x6($v1) */
	.word	0x8D220024	/* lw          $v0, 0x24($t1) */
	.word	0x24A500F0	/* addiu       $a1, $a1, 0xF0 */
	.word	0xA062000C	/* sb          $v0, 0xC($v1) */
	.word	0x8D220028	/* lw          $v0, 0x28($t1) */
	.word	0x8C660000	/* lw          $a2, 0x0($v1) */
	.word	0xA062000D	/* sb          $v0, 0xD($v1) */
	.word	0x8D27002C	/* lw          $a3, 0x2C($t1) */
	.word	0x25020040	/* addiu       $v0, $t0, 0x40 */
	.word	0xA4620008	/* sh          $v0, 0x8($v1) */
	.word	0xA4620010	/* sh          $v0, 0x10($v1) */
	.word	0xA4650012	/* sh          $a1, 0x12($v1) */
	.word	0xA464000A	/* sh          $a0, 0xA($v1) */
	.word	0xA067000E	/* sb          $a3, 0xE($v1) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x00CF3024	/* and         $a2, $a2, $t7 */
	.word	0x004D1024	/* and         $v0, $v0, $t5 */
	.word	0x00C23025	/* or          $a2, $a2, $v0 */
	.word	0xAC660000	/* sw          $a2, 0x0($v1) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x006D1824	/* and         $v1, $v1, $t5 */
	.word	0x004F1024	/* and         $v0, $v0, $t7 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xADC20000	/* sw          $v0, 0x0($t6) */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0x29020200	/* slti        $v0, $t0, 0x200 */
	.word	0x256B0004	/* addiu       $t3, $t3, 0x4 */
	.word	0x254A0004	/* addiu       $t2, $t2, 0x4 */
	.word	0x1440FFCA	/* bnez        $v0, . + 4 + (-0x36 << 2) */
	.word	0x258C0014	/* addiu       $t4, $t4, 0x14 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_800461CC
func_800461CC:
	.word	0x27BDFFF8	/* addiu       $sp, $sp, -0x8 */
	.word	0xAFB00000	/* sw          $s0, 0x0($sp) */
	.word	0x3C0A800C	/* lui         $t2, 0x800C */
	.word	0x3C0E00FF	/* lui         $t6, 0xFF */
	.word	0x3C0C8015	/* lui         $t4, 0x8015 */
	.word	0x3C0B8015	/* lui         $t3, 0x8015 */
	.word	0x256BF100	/* addiu       $t3, $t3, -0xF00 */
	.word	0x258CF900	/* addiu       $t4, $t4, -0x700 */
	.word	0x35CEFFFF	/* ori         $t6, $t6, 0xFFFF */
	.word	0x254A899C	/* addiu       $t2, $t2, -0x7664 */
	.word	0x24100004	/* addiu       $s0, $zero, 0x4 */
	.word	0x00807825	/* move        $t7, $a0 */
	.word	0x00004825	/* move        $t1, $zero */
	.word	0x24190050	/* addiu       $t9, $zero, 0x50 */
	.word	0x3C18FF00	/* lui         $t8, 0xFF00 */
	.word	0x340DC000	/* ori         $t5, $zero, 0xC000 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x8D880000	/* lw          $t0, 0x0($t4) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8D640000	/* lw          $a0, 0x0($t3) */
	.word	0x006D1821	/* addu        $v1, $v1, $t5 */
	.word	0xA0700003	/* sb          $s0, 0x3($v1) */
	.word	0xA0790007	/* sb          $t9, 0x7($v1) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x00882021	/* addu        $a0, $a0, $t0 */
	.word	0xA0620004	/* sb          $v0, 0x4($v1) */
	.word	0x8D420004	/* lw          $v0, 0x4($t2) */
	.word	0x000421C3	/* sra         $a0, $a0, 7 */
	.word	0xA0620005	/* sb          $v0, 0x5($v1) */
	.word	0x8D420008	/* lw          $v0, 0x8($t2) */
	.word	0x25260044	/* addiu       $a2, $t1, 0x44 */
	.word	0xA0620006	/* sb          $v0, 0x6($v1) */
	.word	0x8D42FFDC	/* lw          $v0, -0x24($t2) */
	.word	0x8C650000	/* lw          $a1, 0x0($v1) */
	.word	0xA062000C	/* sb          $v0, 0xC($v1) */
	.word	0x8D42FFE0	/* lw          $v0, -0x20($t2) */
	.word	0x00B82824	/* and         $a1, $a1, $t8 */
	.word	0xA062000D	/* sb          $v0, 0xD($v1) */
	.word	0x8D47FFE4	/* lw          $a3, -0x1C($t2) */
	.word	0x2522003C	/* addiu       $v0, $t1, 0x3C */
	.word	0xA4620008	/* sh          $v0, 0x8($v1) */
	.word	0x248200F0	/* addiu       $v0, $a0, 0xF0 */
	.word	0x248400F8	/* addiu       $a0, $a0, 0xF8 */
	.word	0xA4640012	/* sh          $a0, 0x12($v1) */
	.word	0xA462000A	/* sh          $v0, 0xA($v1) */
	.word	0xA4660010	/* sh          $a2, 0x10($v1) */
	.word	0xA067000E	/* sb          $a3, 0xE($v1) */
	.word	0x8DE20000	/* lw          $v0, 0x0($t7) */
	.word	0x25290001	/* addiu       $t1, $t1, 0x1 */
	.word	0x004E1024	/* and         $v0, $v0, $t6 */
	.word	0x00A22825	/* or          $a1, $a1, $v0 */
	.word	0xAC650000	/* sw          $a1, 0x0($v1) */
	.word	0x8DE20000	/* lw          $v0, 0x0($t7) */
	.word	0x006E1824	/* and         $v1, $v1, $t6 */
	.word	0x00581024	/* and         $v0, $v0, $t8 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xADE20000	/* sw          $v0, 0x0($t7) */
	.word	0x29220200	/* slti        $v0, $t1, 0x200 */
	.word	0x258C0004	/* addiu       $t4, $t4, 0x4 */
	.word	0x256B0004	/* addiu       $t3, $t3, 0x4 */
	.word	0x1440FFC9	/* bnez        $v0, . + 4 + (-0x37 << 2) */
	.word	0x25AD0014	/* addiu       $t5, $t5, 0x14 */
	.word	0x8FB00000	/* lw          $s0, 0x0($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0008	/* addiu       $sp, $sp, 0x8 */
	.globl	func_800462F8
func_800462F8:
	.word	0x3C038015	/* lui         $v1, 0x8015 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x2442F100	/* addiu       $v0, $v0, -0xF00 */
	.word	0x2463F900	/* addiu       $v1, $v1, -0x700 */
	.word	0x246A0004	/* addiu       $t2, $v1, 0x4 */
	.word	0x24490004	/* addiu       $t1, $v0, 0x4 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x8C630000	/* lw          $v1, 0x0($v1) */
	.word	0x00806025	/* move        $t4, $a0 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000211C3	/* sra         $v0, $v0, 7 */
	.word	0x3C07800C	/* lui         $a3, 0x800C */
	.word	0x3C0B00FF	/* lui         $t3, 0xFF */
	.word	0x356BFFFF	/* ori         $t3, $t3, 0xFFFF */
	.word	0x24E7899C	/* addiu       $a3, $a3, -0x7664 */
	.word	0x244400F0	/* addiu       $a0, $v0, 0xF0 */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x240F0004	/* addiu       $t7, $zero, 0x4 */
	.word	0x240E0050	/* addiu       $t6, $zero, 0x50 */
	.word	0x3C0DFF00	/* lui         $t5, 0xFF00 */
	.word	0x3408C000	/* ori         $t0, $zero, 0xC000 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x254A0004	/* addiu       $t2, $t2, 0x4 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00681821	/* addu        $v1, $v1, $t0 */
	.word	0x24C20040	/* addiu       $v0, $a2, 0x40 */
	.word	0xA4620008	/* sh          $v0, 0x8($v1) */
	.word	0xA4620010	/* sh          $v0, 0x10($v1) */
	.word	0xA06F0003	/* sb          $t7, 0x3($v1) */
	.word	0xA06E0007	/* sb          $t6, 0x7($v1) */
	.word	0xA464000A	/* sh          $a0, 0xA($v1) */
	.word	0x8D44FFFC	/* lw          $a0, -0x4($t2) */
	.word	0x8D220000	/* lw          $v0, 0x0($t1) */
	.word	0x8C650000	/* lw          $a1, 0x0($v1) */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x000211C3	/* sra         $v0, $v0, 7 */
	.word	0x244400F0	/* addiu       $a0, $v0, 0xF0 */
	.word	0xA4640012	/* sh          $a0, 0x12($v1) */
	.word	0x8CE20000	/* lw          $v0, 0x0($a3) */
	.word	0x00AD2824	/* and         $a1, $a1, $t5 */
	.word	0xA0620004	/* sb          $v0, 0x4($v1) */
	.word	0x8CE20004	/* lw          $v0, 0x4($a3) */
	.word	0x24C60001	/* addiu       $a2, $a2, 0x1 */
	.word	0xA0620005	/* sb          $v0, 0x5($v1) */
	.word	0x8CE20008	/* lw          $v0, 0x8($a3) */
	.word	0x25290004	/* addiu       $t1, $t1, 0x4 */
	.word	0xA0620006	/* sb          $v0, 0x6($v1) */
	.word	0x8CE20000	/* lw          $v0, 0x0($a3) */
	.word	0x00000000	/* nop */
	.word	0xA062000C	/* sb          $v0, 0xC($v1) */
	.word	0x8CE20004	/* lw          $v0, 0x4($a3) */
	.word	0x00000000	/* nop */
	.word	0xA062000D	/* sb          $v0, 0xD($v1) */
	.word	0x8CE20008	/* lw          $v0, 0x8($a3) */
	.word	0x00000000	/* nop */
	.word	0xA062000E	/* sb          $v0, 0xE($v1) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x00000000	/* nop */
	.word	0x004B1024	/* and         $v0, $v0, $t3 */
	.word	0x00A22825	/* or          $a1, $a1, $v0 */
	.word	0xAC650000	/* sw          $a1, 0x0($v1) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x006B1824	/* and         $v1, $v1, $t3 */
	.word	0x004D1024	/* and         $v0, $v0, $t5 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD820000	/* sw          $v0, 0x0($t4) */
	.word	0x28C201FF	/* slti        $v0, $a2, 0x1FF */
	.word	0x1440FFC7	/* bnez        $v0, . + 4 + (-0x39 << 2) */
	.word	0x25080014	/* addiu       $t0, $t0, 0x14 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_8004643C
func_8004643C:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24427070	/* addiu       $v0, $v0, 0x7070 */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0x00808825	/* move        $s1, $a0 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x26106E70	/* addiu       $s0, $s0, 0x6E70 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E76F70	/* addiu       $a3, $a3, 0x6F70 */
	.word	0x24A56D70	/* addiu       $a1, $a1, 0x6D70 */
	.word	0x02003025	/* move        $a2, $s0 */
	.word	0x244290C8	/* addiu       $v0, $v0, -0x6F38 */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0xAFBF0024	/* sw          $ra, 0x24($sp) */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0x0C00FD56	/* jal         func_8003F558 */
	.word	0xAFA20014	/* sw          $v0, 0x14($sp) */
	.word	0x3C04800C	/* lui         $a0, 0x800C */
	.word	0x8C8489B8	/* lw          $a0, -0x7648($a0) */
	.word	0x3C03800C	/* lui         $v1, 0x800C */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C4289BC	/* lw          $v0, -0x7644($v0) */
	.word	0x8C6389B4	/* lw          $v1, -0x764C($v1) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x3C023800	/* lui         $v0, 0x3800 */
	.word	0x00627025	/* or          $t6, $v1, $v0 */
	.word	0x3C04800C	/* lui         $a0, 0x800C */
	.word	0x8C8489C4	/* lw          $a0, -0x763C($a0) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x3C03800C	/* lui         $v1, 0x800C */
	.word	0x8C6389C0	/* lw          $v1, -0x7640($v1) */
	.word	0x8C4289C8	/* lw          $v0, -0x7638($v0) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00625025	/* or          $t2, $v1, $v0 */
	.word	0x3C04800C	/* lui         $a0, 0x800C */
	.word	0x8C8489AC	/* lw          $a0, -0x7654($a0) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x3C03800C	/* lui         $v1, 0x800C */
	.word	0x8C6389A8	/* lw          $v1, -0x7658($v1) */
	.word	0x8C4289B0	/* lw          $v0, -0x7650($v0) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x3C0F0001	/* lui         $t7, 0x1 */
	.word	0x02009025	/* move        $s2, $s0 */
	.word	0x3C0900FF	/* lui         $t1, 0xFF */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00626825	/* or          $t5, $v1, $v0 */
	.word	0x3529FFFF	/* ori         $t1, $t1, 0xFFFF */
	.word	0x2410FF00	/* addiu       $s0, $zero, -0x100 */
	.word	0x35EF9800	/* ori         $t7, $t7, 0x9800 */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x3C0C00F0	/* lui         $t4, 0xF0 */
	.word	0x241900F0	/* addiu       $t9, $zero, 0xF0 */
	.word	0x24180008	/* addiu       $t8, $zero, 0x8 */
	.word	0x3C0BFF00	/* lui         $t3, 0xFF00 */
	.word	0x00061080	/* sll         $v0, $a2, 2 */
	.word	0x00521021	/* addu        $v0, $v0, $s2 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x00024040	/* sll         $t0, $v0, 1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x000610C0	/* sll         $v0, $a2, 3 */
	.word	0x00461021	/* addu        $v0, $v0, $a2 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x004F1021	/* addu        $v0, $v0, $t7 */
	.word	0x00623821	/* addu        $a3, $v1, $v0 */
	.word	0x01101024	/* and         $v0, $t0, $s0 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240800FF	/* addiu       $t0, $zero, 0xFF */
	.word	0x24C60001	/* addiu       $a2, $a2, 0x1 */
	.word	0x000618C0	/* sll         $v1, $a2, 3 */
	.word	0x250200F0	/* addiu       $v0, $t0, 0xF0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x24640040	/* addiu       $a0, $v1, 0x40 */
	.word	0x00821025	/* or          $v0, $a0, $v0 */
	.word	0xACE20008	/* sw          $v0, 0x8($a3) */
	.word	0x2462002E	/* addiu       $v0, $v1, 0x2E */
	.word	0x3042FFFF	/* andi        $v0, $v0, 0xFFFF */
	.word	0x004C1025	/* or          $v0, $v0, $t4 */
	.word	0xACE20010	/* sw          $v0, 0x10($a3) */
	.word	0x03281023	/* subu        $v0, $t9, $t0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x24630052	/* addiu       $v1, $v1, 0x52 */
	.word	0x006C1825	/* or          $v1, $v1, $t4 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0xA0F80003	/* sb          $t8, 0x3($a3) */
	.word	0xACE40020	/* sw          $a0, 0x20($a3) */
	.word	0xACE30018	/* sw          $v1, 0x18($a3) */
	.word	0xACEE0004	/* sw          $t6, 0x4($a3) */
	.word	0xACEA000C	/* sw          $t2, 0xC($a3) */
	.word	0xACEA0014	/* sw          $t2, 0x14($a3) */
	.word	0xACED001C	/* sw          $t5, 0x1C($a3) */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x8CE50000	/* lw          $a1, 0x0($a3) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x00AB2824	/* and         $a1, $a1, $t3 */
	.word	0x00A22825	/* or          $a1, $a1, $v0 */
	.word	0xACE50000	/* sw          $a1, 0x0($a3) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x00E91024	/* and         $v0, $a3, $t1 */
	.word	0x006B1824	/* and         $v1, $v1, $t3 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x28C20040	/* slti        $v0, $a2, 0x40 */
	.word	0x1440FFC4	/* bnez        $v0, . + 4 + (-0x3C << 2) */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.word	0x8FBF0024	/* lw          $ra, 0x24($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.globl	func_80046648
func_80046648:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24427070	/* addiu       $v0, $v0, 0x7070 */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0x00808825	/* move        $s1, $a0 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x26106E70	/* addiu       $s0, $s0, 0x6E70 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E76F70	/* addiu       $a3, $a3, 0x6F70 */
	.word	0x24A56D70	/* addiu       $a1, $a1, 0x6D70 */
	.word	0x02003025	/* move        $a2, $s0 */
	.word	0x244290C8	/* addiu       $v0, $v0, -0x6F38 */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0xAFBF002C	/* sw          $ra, 0x2C($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0x0C00FD56	/* jal         func_8003F558 */
	.word	0xAFA20014	/* sw          $v0, 0x14($sp) */
	.word	0x3C03800C	/* lui         $v1, 0x800C */
	.word	0x8C63897C	/* lw          $v1, -0x7684($v1) */
	.word	0x3C05800C	/* lui         $a1, 0x800C */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C428980	/* lw          $v0, -0x7680($v0) */
	.word	0x8CA58978	/* lw          $a1, -0x7688($a1) */
	.word	0x00031A00	/* sll         $v1, $v1, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00A32825	/* or          $a1, $a1, $v1 */
	.word	0x00A22825	/* or          $a1, $a1, $v0 */
	.word	0x3C023800	/* lui         $v0, 0x3800 */
	.word	0x00A2C825	/* or          $t9, $a1, $v0 */
	.word	0x3C04800C	/* lui         $a0, 0x800C */
	.word	0x8C8489A0	/* lw          $a0, -0x7660($a0) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x3C03800C	/* lui         $v1, 0x800C */
	.word	0x8C63899C	/* lw          $v1, -0x7664($v1) */
	.word	0x8C4289A4	/* lw          $v0, -0x765C($v0) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x3C120001	/* lui         $s2, 0x1 */
	.word	0x3C0800FF	/* lui         $t0, 0xFF */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00624825	/* or          $t1, $v1, $v0 */
	.word	0x3508FFFF	/* ori         $t0, $t0, 0xFFFF */
	.word	0x36529800	/* ori         $s2, $s2, 0x9800 */
	.word	0x00A0C025	/* move        $t8, $a1 */
	.word	0x00005825	/* move        $t3, $zero */
	.word	0x26140004	/* addiu       $s4, $s0, 0x4 */
	.word	0x3C0F0125	/* lui         $t7, 0x125 */
	.word	0x240E0125	/* addiu       $t6, $zero, 0x125 */
	.word	0x24130008	/* addiu       $s3, $zero, 0x8 */
	.word	0x3C0DFF00	/* lui         $t5, 0xFF00 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x8C848F1C	/* lw          $a0, -0x70E4($a0) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x000B3080	/* sll         $a2, $t3, 2 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x00D01021	/* addu        $v0, $a2, $s0 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x000B38C0	/* sll         $a3, $t3, 3 */
	.word	0x00EB1821	/* addu        $v1, $a3, $t3 */
	.word	0x00031880	/* sll         $v1, $v1, 2 */
	.word	0x00022840	/* sll         $a1, $v0, 1 */
	.word	0x28A2012D	/* slti        $v0, $a1, 0x12D */
	.word	0x00721821	/* addu        $v1, $v1, $s2 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00835021	/* addu        $t2, $a0, $v1 */
	.word	0x2405012C	/* addiu       $a1, $zero, 0x12C */
	.word	0x00D41021	/* addu        $v0, $a2, $s4 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00023040	/* sll         $a2, $v0, 1 */
	.word	0x28C2012D	/* slti        $v0, $a2, 0x12D */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x24E30044	/* addiu       $v1, $a3, 0x44 */
	.word	0x2406012C	/* addiu       $a2, $zero, 0x12C */
	.word	0x006F1025	/* or          $v0, $v1, $t7 */
	.word	0xAD420008	/* sw          $v0, 0x8($t2) */
	.word	0x01C51023	/* subu        $v0, $t6, $a1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x25650001	/* addiu       $a1, $t3, 0x1 */
	.word	0x000560C0	/* sll         $t4, $a1, 3 */
	.word	0xAD430010	/* sw          $v1, 0x10($t2) */
	.word	0x25830044	/* addiu       $v1, $t4, 0x44 */
	.word	0x006F1025	/* or          $v0, $v1, $t7 */
	.word	0xAD420018	/* sw          $v0, 0x18($t2) */
	.word	0x01C61023	/* subu        $v0, $t6, $a2 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xA1530003	/* sb          $s3, 0x3($t2) */
	.word	0xAD430020	/* sw          $v1, 0x20($t2) */
	.word	0xAD590004	/* sw          $t9, 0x4($t2) */
	.word	0xAD49000C	/* sw          $t1, 0xC($t2) */
	.word	0xAD580014	/* sw          $t8, 0x14($t2) */
	.word	0xAD49001C	/* sw          $t1, 0x1C($t2) */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x8D440000	/* lw          $a0, 0x0($t2) */
	.word	0x00481024	/* and         $v0, $v0, $t0 */
	.word	0x008D2024	/* and         $a0, $a0, $t5 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0xAD440000	/* sw          $a0, 0x0($t2) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x01481024	/* and         $v0, $t2, $t0 */
	.word	0x006D1824	/* and         $v1, $v1, $t5 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x00A05825	/* move        $t3, $a1 */
	.word	0x2962003F	/* slti        $v0, $t3, 0x3F */
	.word	0x1440FFBF	/* bnez        $v0, . + 4 + (-0x41 << 2) */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C040001	/* lui         $a0, 0x1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x018B1021	/* addu        $v0, $t4, $t3 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x34849800	/* ori         $a0, $a0, 0x9800 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x00625021	/* addu        $t2, $v1, $v0 */
	.word	0x24020008	/* addiu       $v0, $zero, 0x8 */
	.word	0xA1420003	/* sb          $v0, 0x3($t2) */
	.word	0xA1420003	/* sb          $v0, 0x3($t2) */
	.word	0x3C090125	/* lui         $t1, 0x125 */
	.word	0x3C080125	/* lui         $t0, 0x125 */
	.word	0x3C070126	/* lui         $a3, 0x126 */
	.word	0x3C060126	/* lui         $a2, 0x126 */
	.word	0x34C60240	/* ori         $a2, $a2, 0x240 */
	.word	0x34E70040	/* ori         $a3, $a3, 0x40 */
	.word	0x35080240	/* ori         $t0, $t0, 0x240 */
	.word	0x35290040	/* ori         $t1, $t1, 0x40 */
	.word	0x24020038	/* addiu       $v0, $zero, 0x38 */
	.word	0x3C03800C	/* lui         $v1, 0x800C */
	.word	0x24638978	/* addiu       $v1, $v1, -0x7688 */
	.word	0xA1420007	/* sb          $v0, 0x7($t2) */
	.word	0xAD490008	/* sw          $t1, 0x8($t2) */
	.word	0xAD480010	/* sw          $t0, 0x10($t2) */
	.word	0xAD470018	/* sw          $a3, 0x18($t2) */
	.word	0xAD460020	/* sw          $a2, 0x20($t2) */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x8D450000	/* lw          $a1, 0x0($t2) */
	.word	0xA1420004	/* sb          $v0, 0x4($t2) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C42897C	/* lw          $v0, -0x7684($v0) */
	.word	0x3C04FF00	/* lui         $a0, 0xFF00 */
	.word	0xA1420005	/* sb          $v0, 0x5($t2) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C428980	/* lw          $v0, -0x7680($v0) */
	.word	0x00A42824	/* and         $a1, $a1, $a0 */
	.word	0xA1420006	/* sb          $v0, 0x6($t2) */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0xA142000C	/* sb          $v0, 0xC($t2) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C42897C	/* lw          $v0, -0x7684($v0) */
	.word	0x00000000	/* nop */
	.word	0xA142000D	/* sb          $v0, 0xD($t2) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C428980	/* lw          $v0, -0x7680($v0) */
	.word	0x00000000	/* nop */
	.word	0xA142000E	/* sb          $v0, 0xE($t2) */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0xA1420014	/* sb          $v0, 0x14($t2) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C42897C	/* lw          $v0, -0x7684($v0) */
	.word	0x00000000	/* nop */
	.word	0xA1420015	/* sb          $v0, 0x15($t2) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C428980	/* lw          $v0, -0x7680($v0) */
	.word	0x00000000	/* nop */
	.word	0xA1420016	/* sb          $v0, 0x16($t2) */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x3C0300FF	/* lui         $v1, 0xFF */
	.word	0xA142001C	/* sb          $v0, 0x1C($t2) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C42897C	/* lw          $v0, -0x7684($v0) */
	.word	0x3463FFFF	/* ori         $v1, $v1, 0xFFFF */
	.word	0xA142001D	/* sb          $v0, 0x1D($t2) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x8C428980	/* lw          $v0, -0x7680($v0) */
	.word	0x00000000	/* nop */
	.word	0xA142001E	/* sb          $v0, 0x1E($t2) */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x00000000	/* nop */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x00A22825	/* or          $a1, $a1, $v0 */
	.word	0xAD450000	/* sw          $a1, 0x0($t2) */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x01431824	/* and         $v1, $t2, $v1 */
	.word	0x00441024	/* and         $v0, $v0, $a0 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAE220000	/* sw          $v0, 0x0($s1) */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_800469BC
func_800469BC:
	.word	0x27BDFFC0	/* addiu       $sp, $sp, -0x40 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24427070	/* addiu       $v0, $v0, 0x7070 */
	.word	0xAFB00030	/* sw          $s0, 0x30($sp) */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0xAFB10034	/* sw          $s1, 0x34($sp) */
	.word	0x00808825	/* move        $s1, $a0 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x26106E70	/* addiu       $s0, $s0, 0x6E70 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E76F70	/* addiu       $a3, $a3, 0x6F70 */
	.word	0x24A56D70	/* addiu       $a1, $a1, 0x6D70 */
	.word	0x02003025	/* move        $a2, $s0 */
	.word	0x244290C8	/* addiu       $v0, $v0, -0x6F38 */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0xAFBF0038	/* sw          $ra, 0x38($sp) */
	.word	0x0C00FDBA	/* jal         func_8003F6E8 */
	.word	0xAFA20014	/* sw          $v0, 0x14($sp) */
	.word	0x3C068008	/* lui         $a2, 0x8008 */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x24A591C8	/* addiu       $a1, $a1, -0x6E38 */
	.word	0x24C691E0	/* addiu       $a2, $a2, -0x6E20 */
	.word	0x00006825	/* move        $t5, $zero */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0x27A40018	/* addiu       $a0, $sp, 0x18 */
	.word	0xAFA0002C	/* sw          $zero, 0x2C($sp) */
	.word	0xAFA00028	/* sw          $zero, 0x28($sp) */
	.word	0xAFA00024	/* sw          $zero, 0x24($sp) */
	.word	0xAFA00020	/* sw          $zero, 0x20($sp) */
	.word	0xAFA0001C	/* sw          $zero, 0x1C($sp) */
	.word	0xAFA00018	/* sw          $zero, 0x18($sp) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x00431821	/* addu        $v1, $v0, $v1 */
	.word	0xAC830000	/* sw          $v1, 0x0($a0) */
	.word	0x8CA20000	/* lw          $v0, 0x0($a1) */
	.word	0x00000000	/* nop */
	.word	0x14E20009	/* bne         $a3, $v0, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x24C60004	/* addiu       $a2, $a2, 0x4 */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x24A50004	/* addiu       $a1, $a1, 0x4 */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x01A26821	/* addu        $t5, $t5, $v0 */
	.word	0xAC82FFFC	/* sw          $v0, -0x4($a0) */
	.word	0x24E70001	/* addiu       $a3, $a3, 0x1 */
	.word	0x28E20040	/* slti        $v0, $a3, 0x40 */
	.word	0x1440FFEC	/* bnez        $v0, . + 4 + (-0x14 << 2) */
	.word	0x26100004	/* addiu       $s0, $s0, 0x4 */
	.word	0x15A00009	/* bnez        $t5, . + 4 + (0x9 << 2) */
	.word	0x24090040	/* addiu       $t1, $zero, 0x40 */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0xAFA2002C	/* sw          $v0, 0x2C($sp) */
	.word	0xAFA20028	/* sw          $v0, 0x28($sp) */
	.word	0xAFA20024	/* sw          $v0, 0x24($sp) */
	.word	0xAFA20020	/* sw          $v0, 0x20($sp) */
	.word	0xAFA2001C	/* sw          $v0, 0x1C($sp) */
	.word	0xAFA20018	/* sw          $v0, 0x18($sp) */
	.word	0x240D0006	/* addiu       $t5, $zero, 0x6 */
	.word	0x000D1943	/* sra         $v1, $t5, 5 */
	.word	0x286200F1	/* slti        $v0, $v1, 0xF1 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x240400F0	/* addiu       $a0, $zero, 0xF0 */
	.word	0x240300F0	/* addiu       $v1, $zero, 0xF0 */
	.word	0x3C0800FF	/* lui         $t0, 0xFF */
	.word	0x3C0F0001	/* lui         $t7, 0x1 */
	.word	0x3C0E0001	/* lui         $t6, 0x1 */
	.word	0x35CE9800	/* ori         $t6, $t6, 0x9800 */
	.word	0x35EF9824	/* ori         $t7, $t7, 0x9824 */
	.word	0x3508FFFF	/* ori         $t0, $t0, 0xFFFF */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0x24190008	/* addiu       $t9, $zero, 0x8 */
	.word	0x24180038	/* addiu       $t8, $zero, 0x38 */
	.word	0x00836023	/* subu        $t4, $a0, $v1 */
	.word	0x246B00F0	/* addiu       $t3, $v1, 0xF0 */
	.word	0x3C10FF00	/* lui         $s0, 0xFF00 */
	.word	0x00005025	/* move        $t2, $zero */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x8C848F1C	/* lw          $a0, -0x70E4($a0) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x00071080	/* sll         $v0, $a3, 2 */
	.word	0x03A21021	/* addu        $v0, $sp, $v0 */
	.word	0x8C460018	/* lw          $a2, 0x18($v0) */
	.word	0x008E2821	/* addu        $a1, $a0, $t6 */
	.word	0xA0B90003	/* sb          $t9, 0x3($a1) */
	.word	0xA0B80007	/* sb          $t8, 0x7($a1) */
	.word	0x008F2021	/* addu        $a0, $a0, $t7 */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x004A1021	/* addu        $v0, $v0, $t2 */
	.word	0xA0990003	/* sb          $t9, 0x3($a0) */
	.word	0xA0980007	/* sb          $t8, 0x7($a0) */
	.word	0x00063240	/* sll         $a2, $a2, 9 */
	.word	0x00CD001A	/* div         $zero, $a2, $t5 */
	.word	0x90428978	/* lbu         $v0, -0x7688($v0) */
	.word	0x24E70001	/* addiu       $a3, $a3, 0x1 */
	.word	0xA0820014	/* sb          $v0, 0x14($a0) */
	.word	0xA0820004	/* sb          $v0, 0x4($a0) */
	.word	0xA0A2000C	/* sb          $v0, 0xC($a1) */
	.word	0xA0A2001C	/* sb          $v0, 0x1C($a1) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x004A1021	/* addu        $v0, $v0, $t2 */
	.word	0x9042897C	/* lbu         $v0, -0x7684($v0) */
	.word	0x25EF0048	/* addiu       $t7, $t7, 0x48 */
	.word	0xA0820015	/* sb          $v0, 0x15($a0) */
	.word	0xA0820005	/* sb          $v0, 0x5($a0) */
	.word	0xA0A2000D	/* sb          $v0, 0xD($a1) */
	.word	0xA0A2001D	/* sb          $v0, 0x1D($a1) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x004A1021	/* addu        $v0, $v0, $t2 */
	.word	0x90428980	/* lbu         $v0, -0x7680($v0) */
	.word	0x15A00002	/* bnez        $t5, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x15A10004	/* bne         $t5, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14C10002	/* bne         $a2, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0xA0820016	/* sb          $v0, 0x16($a0) */
	.word	0xA0820006	/* sb          $v0, 0x6($a0) */
	.word	0xA0A2000E	/* sb          $v0, 0xE($a1) */
	.word	0xA0A2001E	/* sb          $v0, 0x1E($a1) */
	.word	0xA080000C	/* sb          $zero, 0xC($a0) */
	.word	0xA080001C	/* sb          $zero, 0x1C($a0) */
	.word	0xA0A00004	/* sb          $zero, 0x4($a1) */
	.word	0xA0A00014	/* sb          $zero, 0x14($a1) */
	.word	0xA080000D	/* sb          $zero, 0xD($a0) */
	.word	0xA080001D	/* sb          $zero, 0x1D($a0) */
	.word	0xA0A00005	/* sb          $zero, 0x5($a1) */
	.word	0xA0A00015	/* sb          $zero, 0x15($a1) */
	.word	0xA080000E	/* sb          $zero, 0xE($a0) */
	.word	0xA080001E	/* sb          $zero, 0x1E($a0) */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x000617C2	/* srl         $v0, $a2, 31 */
	.word	0x00C21021	/* addu        $v0, $a2, $v0 */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0x01221021	/* addu        $v0, $t1, $v0 */
	.word	0xA4A20010	/* sh          $v0, 0x10($a1) */
	.word	0xA4A20020	/* sh          $v0, 0x20($a1) */
	.word	0xA4AB0022	/* sh          $t3, 0x22($a1) */
	.word	0xA4AB001A	/* sh          $t3, 0x1A($a1) */
	.word	0xA4A90018	/* sh          $t1, 0x18($a1) */
	.word	0xA4AC0012	/* sh          $t4, 0x12($a1) */
	.word	0xA4AC000A	/* sh          $t4, 0xA($a1) */
	.word	0xA4A90008	/* sh          $t1, 0x8($a1) */
	.word	0xA0A00006	/* sb          $zero, 0x6($a1) */
	.word	0xA0A00016	/* sb          $zero, 0x16($a1) */
	.word	0x01263021	/* addu        $a2, $t1, $a2 */
	.word	0xA4860010	/* sh          $a2, 0x10($a0) */
	.word	0xA4860020	/* sh          $a2, 0x20($a0) */
	.word	0xA48B0022	/* sh          $t3, 0x22($a0) */
	.word	0xA48B001A	/* sh          $t3, 0x1A($a0) */
	.word	0xA4820018	/* sh          $v0, 0x18($a0) */
	.word	0xA48C0012	/* sh          $t4, 0x12($a0) */
	.word	0xA48C000A	/* sh          $t4, 0xA($a0) */
	.word	0xA4820008	/* sh          $v0, 0x8($a0) */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x00481024	/* and         $v0, $v0, $t0 */
	.word	0x00701824	/* and         $v1, $v1, $s0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x00A82824	/* and         $a1, $a1, $t0 */
	.word	0x00501024	/* and         $v0, $v0, $s0 */
	.word	0x00451025	/* or          $v0, $v0, $a1 */
	.word	0xAE220000	/* sw          $v0, 0x0($s1) */
	.word	0x8C830000	/* lw          $v1, 0x0($a0) */
	.word	0x00481024	/* and         $v0, $v0, $t0 */
	.word	0x00701824	/* and         $v1, $v1, $s0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAC830000	/* sw          $v1, 0x0($a0) */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x00882024	/* and         $a0, $a0, $t0 */
	.word	0x00501024	/* and         $v0, $v0, $s0 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0xAE220000	/* sw          $v0, 0x0($s1) */
	.word	0x2CE20006	/* sltiu       $v0, $a3, 0x6 */
	.word	0x254A000C	/* addiu       $t2, $t2, 0xC */
	.word	0x25CE0048	/* addiu       $t6, $t6, 0x48 */
	.word	0x1440FF8E	/* bnez        $v0, . + 4 + (-0x72 << 2) */
	.word	0x00C04825	/* move        $t1, $a2 */
	.word	0x8FBF0038	/* lw          $ra, 0x38($sp) */
	.word	0x8FB10034	/* lw          $s1, 0x34($sp) */
	.word	0x8FB00030	/* lw          $s0, 0x30($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0040	/* addiu       $sp, $sp, 0x40 */
	.globl	func_80046CE4
func_80046CE4:
	.word	0x27BDFF98	/* addiu       $sp, $sp, -0x68 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24427070	/* addiu       $v0, $v0, 0x7070 */
	.word	0xAFB00040	/* sw          $s0, 0x40($sp) */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0xAFB10044	/* sw          $s1, 0x44($sp) */
	.word	0x00808825	/* move        $s1, $a0 */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x26106E70	/* addiu       $s0, $s0, 0x6E70 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E76F70	/* addiu       $a3, $a3, 0x6F70 */
	.word	0x24A56D70	/* addiu       $a1, $a1, 0x6D70 */
	.word	0x02003025	/* move        $a2, $s0 */
	.word	0x244290C8	/* addiu       $v0, $v0, -0x6F38 */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0xAFBF0060	/* sw          $ra, 0x60($sp) */
	.word	0xAFB7005C	/* sw          $s7, 0x5C($sp) */
	.word	0xAFB60058	/* sw          $s6, 0x58($sp) */
	.word	0xAFB50054	/* sw          $s5, 0x54($sp) */
	.word	0xAFB40050	/* sw          $s4, 0x50($sp) */
	.word	0xAFB3004C	/* sw          $s3, 0x4C($sp) */
	.word	0xAFB20048	/* sw          $s2, 0x48($sp) */
	.word	0x0C00FDBA	/* jal         func_8003F6E8 */
	.word	0xAFA20014	/* sw          $v0, 0x14($sp) */
	.word	0x3C068008	/* lui         $a2, 0x8008 */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x24A591F8	/* addiu       $a1, $a1, -0x6E08 */
	.word	0x24C69210	/* addiu       $a2, $a2, -0x6DF0 */
	.word	0x00006825	/* move        $t5, $zero */
	.word	0x27A40018	/* addiu       $a0, $sp, 0x18 */
	.word	0xAFA0002C	/* sw          $zero, 0x2C($sp) */
	.word	0xAFA00028	/* sw          $zero, 0x28($sp) */
	.word	0xAFA00024	/* sw          $zero, 0x24($sp) */
	.word	0xAFA00020	/* sw          $zero, 0x20($sp) */
	.word	0xAFA0001C	/* sw          $zero, 0x1C($sp) */
	.word	0xAFA00018	/* sw          $zero, 0x18($sp) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x00431821	/* addu        $v1, $v0, $v1 */
	.word	0xAC830000	/* sw          $v1, 0x0($a0) */
	.word	0x8CA20000	/* lw          $v0, 0x0($a1) */
	.word	0x00000000	/* nop */
	.word	0x15A20009	/* bne         $t5, $v0, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x24C60004	/* addiu       $a2, $a2, 0x4 */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x24A50004	/* addiu       $a1, $a1, 0x4 */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x0000B812	/* mflo        $s7 */
	.word	0xAC97FFFC	/* sw          $s7, -0x4($a0) */
	.word	0x00000000	/* nop */
	.word	0x25AD0001	/* addiu       $t5, $t5, 0x1 */
	.word	0x29A20040	/* slti        $v0, $t5, 0x40 */
	.word	0x1440FFEC	/* bnez        $v0, . + 4 + (-0x14 << 2) */
	.word	0x26100004	/* addiu       $s0, $s0, 0x4 */
	.word	0x3C170001	/* lui         $s7, 0x1 */
	.word	0x36F76000	/* ori         $s7, $s7, 0x6000 */
	.word	0x3C0A00FF	/* lui         $t2, 0xFF */
	.word	0x3C188008	/* lui         $t8, 0x8008 */
	.word	0x3C0B8008	/* lui         $t3, 0x8008 */
	.word	0x256B923C	/* addiu       $t3, $t3, -0x6DC4 */
	.word	0x27189254	/* addiu       $t8, $t8, -0x6DAC */
	.word	0x354AFFFF	/* ori         $t2, $t2, 0xFFFF */
	.word	0xAFB70038	/* sw          $s7, 0x38($sp) */
	.word	0x00006025	/* move        $t4, $zero */
	.word	0x240D0005	/* addiu       $t5, $zero, 0x5 */
	.word	0x241900F0	/* addiu       $t9, $zero, 0xF0 */
	.word	0x24130280	/* addiu       $s3, $zero, 0x280 */
	.word	0x3C12FF00	/* lui         $s2, 0xFF00 */
	.word	0x24150014	/* addiu       $s5, $zero, 0x14 */
	.word	0x2414003C	/* addiu       $s4, $zero, 0x3C */
	.word	0x03B51021	/* addu        $v0, $sp, $s5 */
	.word	0x8C420018	/* lw          $v0, 0x18($v0) */
	.word	0x8F030000	/* lw          $v1, 0x0($t8) */
	.word	0x000270C3	/* sra         $t6, $v0, 3 */
	.word	0x00021103	/* sra         $v0, $v0, 4 */
	.word	0x0043001A	/* div         $zero, $v0, $v1 */
	.word	0x14600002	/* bnez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x14610004	/* bne         $v1, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14410002	/* bne         $v0, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x29C200F1	/* slti        $v0, $t6, 0xF1 */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x08011B9C	/* j           func_80046E70 */
	.word	0x240E00F0	/* addiu       $t6, $zero, 0xF0 */
	.word	0x1DC00002	/* bgtz        $t6, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240E0001	/* addiu       $t6, $zero, 0x1 */
	.globl	func_80046E70
func_80046E70:
	.word	0x8F020000	/* lw          $v0, 0x0($t8) */
	.word	0x00000000	/* nop */
	.word	0x244301FF	/* addiu       $v1, $v0, 0x1FF */
	.word	0x0062001A	/* div         $zero, $v1, $v0 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x14410004	/* bne         $v0, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14610002	/* bne         $v1, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x18800082	/* blez        $a0, . + 4 + (0x82 << 2) */
	.word	0x00007825	/* move        $t7, $zero */
	.word	0x000C10C0	/* sll         $v0, $t4, 3 */
	.word	0x8FB70038	/* lw          $s7, 0x38($sp) */
	.word	0x004C1023	/* subu        $v0, $v0, $t4 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x02808025	/* move        $s0, $s4 */
	.word	0x032EB023	/* subu        $s6, $t9, $t6 */
	.word	0x00574821	/* addu        $t1, $v0, $s7 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x8CA58F1C	/* lw          $a1, -0x70E4($a1) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0x00A92021	/* addu        $a0, $a1, $t1 */
	.word	0x24020006	/* addiu       $v0, $zero, 0x6 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020032	/* addiu       $v0, $zero, 0x32 */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x00501021	/* addu        $v0, $v0, $s0 */
	.word	0xA080000C	/* sb          $zero, 0xC($a0) */
	.word	0xA0800004	/* sb          $zero, 0x4($a0) */
	.word	0xA080000D	/* sb          $zero, 0xD($a0) */
	.word	0xA0800005	/* sb          $zero, 0x5($a0) */
	.word	0xA080000E	/* sb          $zero, 0xE($a0) */
	.word	0xA0800006	/* sb          $zero, 0x6($a0) */
	.word	0x8C428978	/* lw          $v0, -0x7688($v0) */
	.word	0x2529001C	/* addiu       $t1, $t1, 0x1C */
	.word	0xA0820014	/* sb          $v0, 0x14($a0) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x00501021	/* addu        $v0, $v0, $s0 */
	.word	0x8C42897C	/* lw          $v0, -0x7684($v0) */
	.word	0x8C830004	/* lw          $v1, 0x4($a0) */
	.word	0xA0820015	/* sb          $v0, 0x15($a0) */
	.word	0x3C02800C	/* lui         $v0, 0x800C */
	.word	0x00501021	/* addu        $v0, $v0, $s0 */
	.word	0x8C428980	/* lw          $v0, -0x7680($v0) */
	.word	0x8C87000C	/* lw          $a3, 0xC($a0) */
	.word	0xA0820016	/* sb          $v0, 0x16($a0) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x8C860008	/* lw          $a2, 0x8($a0) */
	.word	0x00A92821	/* addu        $a1, $a1, $t1 */
	.word	0xACA30004	/* sw          $v1, 0x4($a1) */
	.word	0xACA7000C	/* sw          $a3, 0xC($a1) */
	.word	0xACA20000	/* sw          $v0, 0x0($a1) */
	.word	0xACA60008	/* sw          $a2, 0x8($a1) */
	.word	0x8C860018	/* lw          $a2, 0x18($a0) */
	.word	0x8C830014	/* lw          $v1, 0x14($a0) */
	.word	0x8C820010	/* lw          $v0, 0x10($a0) */
	.word	0xACA60018	/* sw          $a2, 0x18($a1) */
	.word	0xACA30014	/* sw          $v1, 0x14($a1) */
	.word	0xACA20010	/* sw          $v0, 0x10($a1) */
	.word	0xA499000A	/* sh          $t9, 0xA($a0) */
	.word	0xA4880008	/* sh          $t0, 0x8($a0) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0xA4990012	/* sh          $t9, 0x12($a0) */
	.word	0x01021021	/* addu        $v0, $t0, $v0 */
	.word	0xA4820010	/* sh          $v0, 0x10($a0) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0xA496001A	/* sh          $s6, 0x1A($a0) */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0x01021021	/* addu        $v0, $t0, $v0 */
	.word	0xA4820018	/* sh          $v0, 0x18($a0) */
	.word	0x02681023	/* subu        $v0, $s3, $t0 */
	.word	0xA4A20008	/* sh          $v0, 0x8($a1) */
	.word	0xA4B9000A	/* sh          $t9, 0xA($a1) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0xA4B90012	/* sh          $t9, 0x12($a1) */
	.word	0x01021021	/* addu        $v0, $t0, $v0 */
	.word	0x02621023	/* subu        $v0, $s3, $v0 */
	.word	0xA4A20010	/* sh          $v0, 0x10($a1) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x25EF0001	/* addiu       $t7, $t7, 0x1 */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0x01021021	/* addu        $v0, $t0, $v0 */
	.word	0x02621023	/* subu        $v0, $s3, $v0 */
	.word	0xA4A20018	/* sh          $v0, 0x18($a1) */
	.word	0x25C200F0	/* addiu       $v0, $t6, 0xF0 */
	.word	0xA4A2001A	/* sh          $v0, 0x1A($a1) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x006A1824	/* and         $v1, $v1, $t2 */
	.word	0x00521024	/* and         $v0, $v0, $s2 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x008A2024	/* and         $a0, $a0, $t2 */
	.word	0x00721824	/* and         $v1, $v1, $s2 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.word	0x8CA20000	/* lw          $v0, 0x0($a1) */
	.word	0x006A1824	/* and         $v1, $v1, $t2 */
	.word	0x00521024	/* and         $v0, $v0, $s2 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xACA20000	/* sw          $v0, 0x0($a1) */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x00AA2824	/* and         $a1, $a1, $t2 */
	.word	0x00521024	/* and         $v0, $v0, $s2 */
	.word	0x00451025	/* or          $v0, $v0, $a1 */
	.word	0xAE220000	/* sw          $v0, 0x0($s1) */
	.word	0x8F030000	/* lw          $v1, 0x0($t8) */
	.word	0x2529001C	/* addiu       $t1, $t1, 0x1C */
	.word	0x246201FF	/* addiu       $v0, $v1, 0x1FF */
	.word	0x0043001A	/* div         $zero, $v0, $v1 */
	.word	0x258C0002	/* addiu       $t4, $t4, 0x2 */
	.word	0x14600002	/* bnez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x14610004	/* bne         $v1, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14410002	/* bne         $v0, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x01E4102A	/* slt         $v0, $t7, $a0 */
	.word	0x00000000	/* nop */
	.word	0x1440FF87	/* bnez        $v0, . + 4 + (-0x79 << 2) */
	.word	0x01034021	/* addu        $t0, $t0, $v1 */
	.word	0x2718FFFC	/* addiu       $t8, $t8, -0x4 */
	.word	0x256BFFFC	/* addiu       $t3, $t3, -0x4 */
	.word	0x26B5FFFC	/* addiu       $s5, $s5, -0x4 */
	.word	0x25ADFFFF	/* addiu       $t5, $t5, -0x1 */
	.word	0x05A1FF50	/* bgez        $t5, . + 4 + (-0xB0 << 2) */
	.word	0x2694FFF4	/* addiu       $s4, $s4, -0xC */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00852024	/* and         $a0, $a0, $a1 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.word	0x8FBF0060	/* lw          $ra, 0x60($sp) */
	.word	0x8FB00040	/* lw          $s0, 0x40($sp) */
	.word	0x8FB10044	/* lw          $s1, 0x44($sp) */
	.word	0x8FB20048	/* lw          $s2, 0x48($sp) */
	.word	0x8FB3004C	/* lw          $s3, 0x4C($sp) */
	.word	0x8FB40050	/* lw          $s4, 0x50($sp) */
	.word	0x8FB50054	/* lw          $s5, 0x54($sp) */
	.word	0x8FB60058	/* lw          $s6, 0x58($sp) */
	.word	0x8FB7005C	/* lw          $s7, 0x5C($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0068	/* addiu       $sp, $sp, 0x68 */
	.globl	func_80047174
func_80047174:
	.word	0x27BDFF40	/* addiu       $sp, $sp, -0xC0 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24427070	/* addiu       $v0, $v0, 0x7070 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C427174	/* lw          $v0, 0x7174($v0) */
	.word	0xAFB00098	/* sw          $s0, 0x98($sp) */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x246390C8	/* addiu       $v1, $v1, -0x6F38 */
	.word	0x26106E70	/* addiu       $s0, $s0, 0x6E70 */
	.word	0xAFA40030	/* sw          $a0, 0x30($sp) */
	.word	0x24080001	/* addiu       $t0, $zero, 0x1 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x3842FF00	/* xori        $v0, $v0, 0xFF00 */
	.word	0x0002102B	/* sltu        $v0, $zero, $v0 */
	.word	0x24E76F70	/* addiu       $a3, $a3, 0x6F70 */
	.word	0x24A56D70	/* addiu       $a1, $a1, 0x6D70 */
	.word	0xAFA80078	/* sw          $t0, 0x78($sp) */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x02003025	/* move        $a2, $s0 */
	.word	0xAFA30014	/* sw          $v1, 0x14($sp) */
	.word	0xAFBF00BC	/* sw          $ra, 0xBC($sp) */
	.word	0xAFBE00B8	/* sw          $fp, 0xB8($sp) */
	.word	0xAFB700B4	/* sw          $s7, 0xB4($sp) */
	.word	0xAFB600B0	/* sw          $s6, 0xB0($sp) */
	.word	0xAFB500AC	/* sw          $s5, 0xAC($sp) */
	.word	0xAFB400A8	/* sw          $s4, 0xA8($sp) */
	.word	0xAFB300A4	/* sw          $s3, 0xA4($sp) */
	.word	0xAFB200A0	/* sw          $s2, 0xA0($sp) */
	.word	0xAFB1009C	/* sw          $s1, 0x9C($sp) */
	.word	0xAFA00080	/* sw          $zero, 0x80($sp) */
	.word	0xAFA00040	/* sw          $zero, 0x40($sp) */
	.word	0x0C00FDBA	/* jal         func_8003F6E8 */
	.word	0xAFA20038	/* sw          $v0, 0x38($sp) */
	.word	0x3C068008	/* lui         $a2, 0x8008 */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x24A59284	/* addiu       $a1, $a1, -0x6D7C */
	.word	0x24C6929C	/* addiu       $a2, $a2, -0x6D64 */
	.word	0x27A40018	/* addiu       $a0, $sp, 0x18 */
	.word	0xAFA0002C	/* sw          $zero, 0x2C($sp) */
	.word	0xAFA00028	/* sw          $zero, 0x28($sp) */
	.word	0xAFA00024	/* sw          $zero, 0x24($sp) */
	.word	0xAFA00020	/* sw          $zero, 0x20($sp) */
	.word	0xAFA0001C	/* sw          $zero, 0x1C($sp) */
	.word	0xAFA00018	/* sw          $zero, 0x18($sp) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x00431821	/* addu        $v1, $v0, $v1 */
	.word	0xAC830000	/* sw          $v1, 0x0($a0) */
	.word	0x8FA80040	/* lw          $t0, 0x40($sp) */
	.word	0x8CA20000	/* lw          $v0, 0x0($a1) */
	.word	0x00000000	/* nop */
	.word	0x1502000D	/* bne         $t0, $v0, . + 4 + (0xD << 2) */
	.word	0x00000000	/* nop */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x8FA80080	/* lw          $t0, 0x80($sp) */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x24C60004	/* addiu       $a2, $a2, 0x4 */
	.word	0x24A50004	/* addiu       $a1, $a1, 0x4 */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x01024021	/* addu        $t0, $t0, $v0 */
	.word	0xAFA80080	/* sw          $t0, 0x80($sp) */
	.word	0xAC82FFFC	/* sw          $v0, -0x4($a0) */
	.word	0x8FA80040	/* lw          $t0, 0x40($sp) */
	.word	0x00000000	/* nop */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0x29020040	/* slti        $v0, $t0, 0x40 */
	.word	0x26100004	/* addiu       $s0, $s0, 0x4 */
	.word	0x1440FFE6	/* bnez        $v0, . + 4 + (-0x1A << 2) */
	.word	0xAFA80040	/* sw          $t0, 0x40($sp) */
	.word	0x8FA80080	/* lw          $t0, 0x80($sp) */
	.word	0x00000000	/* nop */
	.word	0x1500000C	/* bnez        $t0, . + 4 + (0xC << 2) */
	.word	0x000840C3	/* sra         $t0, $t0, 3 */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x24080006	/* addiu       $t0, $zero, 0x6 */
	.word	0xAFA80080	/* sw          $t0, 0x80($sp) */
	.word	0x8FA80080	/* lw          $t0, 0x80($sp) */
	.word	0xAFA2002C	/* sw          $v0, 0x2C($sp) */
	.word	0xAFA20028	/* sw          $v0, 0x28($sp) */
	.word	0xAFA20024	/* sw          $v0, 0x24($sp) */
	.word	0xAFA20020	/* sw          $v0, 0x20($sp) */
	.word	0xAFA2001C	/* sw          $v0, 0x1C($sp) */
	.word	0xAFA20018	/* sw          $v0, 0x18($sp) */
	.word	0x000840C3	/* sra         $t0, $t0, 3 */
	.word	0x29020501	/* slti        $v0, $t0, 0x501 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0xAFA80058	/* sw          $t0, 0x58($sp) */
	.word	0x24080500	/* addiu       $t0, $zero, 0x500 */
	.word	0xAFA80058	/* sw          $t0, 0x58($sp) */
	.word	0x8FA80058	/* lw          $t0, 0x58($sp) */
	.word	0x24020280	/* addiu       $v0, $zero, 0x280 */
	.word	0x00481023	/* subu        $v0, $v0, $t0 */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C0800FF	/* lui         $t0, 0xFF */
	.word	0x3508FFFF	/* ori         $t0, $t0, 0xFFFF */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0xAFA20050	/* sw          $v0, 0x50($sp) */
	.word	0xAFA80088	/* sw          $t0, 0x88($sp) */
	.word	0xAFA00048	/* sw          $zero, 0x48($sp) */
	.word	0xAFA00040	/* sw          $zero, 0x40($sp) */
	.word	0xAFA00090	/* sw          $zero, 0x90($sp) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C429018	/* lw          $v0, -0x6FE8($v0) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63901C	/* lw          $v1, -0x6FE4($v1) */
	.word	0xAC22BE80	/* sw          $v0, -0x4180($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C849020	/* lw          $a0, -0x6FE0($a0) */
	.word	0xAC23BE84	/* sw          $v1, -0x417C($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C00FB68	/* jal         func_8003EDA0 */
	.word	0xAC24BE88	/* sw          $a0, -0x4178($at) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C428F08	/* lw          $v0, -0x70F8($v0) */
	.word	0x8FA80090	/* lw          $t0, 0x90($sp) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE94	/* lw          $v1, -0x416C($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x00481021	/* addu        $v0, $v0, $t0 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAC23BE94	/* sw          $v1, -0x416C($at) */
	.word	0x8FA80040	/* lw          $t0, 0x40($sp) */
	.word	0x00000000	/* nop */
	.word	0x00082080	/* sll         $a0, $t0, 2 */
	.word	0x03A41021	/* addu        $v0, $sp, $a0 */
	.word	0x8C420018	/* lw          $v0, 0x18($v0) */
	.word	0x8FA80058	/* lw          $t0, 0x58($sp) */
	.word	0x00000000	/* nop */
	.word	0x01020018	/* mult        $t0, $v0 */
	.word	0x8FA80080	/* lw          $t0, 0x80($sp) */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0048001A	/* div         $zero, $v0, $t0 */
	.word	0x15000002	/* bnez        $t0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x15010004	/* bne         $t0, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14410002	/* bne         $v0, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x3C088009	/* lui         $t0, 0x8009 */
	.word	0x8D08BE8C	/* lw          $t0, -0x4174($t0) */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00029843	/* sra         $s3, $v0, 1 */
	.word	0x00000000	/* nop */
	.word	0x126000C3	/* beqz        $s3, . + 4 + (0xC3 << 2) */
	.word	0xAFA80060	/* sw          $t0, 0x60($sp) */
	.word	0x8FA80078	/* lw          $t0, 0x78($sp) */
	.word	0x3C058008	/* lui         $a1, 0x8008 */
	.word	0x00081140	/* sll         $v0, $t0, 5 */
	.word	0x00481023	/* subu        $v0, $v0, $t0 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00481021	/* addu        $v0, $v0, $t0 */
	.word	0x00021100	/* sll         $v0, $v0, 4 */
	.word	0x0053001A	/* div         $zero, $v0, $s3 */
	.word	0x24A592B4	/* addiu       $a1, $a1, -0x6D4C */
	.word	0x00852821	/* addu        $a1, $a0, $a1 */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x16600002	/* bnez        $s3, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x16610004	/* bne         $s3, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14410002	/* bne         $v0, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x3C118008	/* lui         $s1, 0x8008 */
	.word	0x8E3192CC	/* lw          $s1, -0x6D34($s1) */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00718821	/* addu        $s1, $v1, $s1 */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x0C016842	/* jal         func_8005A108 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.word	0x02620018	/* mult        $s3, $v0 */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00084303	/* sra         $t0, $t0, 12 */
	.word	0x00000000	/* nop */
	.word	0x0C0167FA	/* jal         func_80059FE8 */
	.word	0xAFA80068	/* sw          $t0, 0x68($sp) */
	.word	0x02620018	/* mult        $s3, $v0 */
	.word	0x8FA80050	/* lw          $t0, 0x50($sp) */
	.word	0x00000000	/* nop */
	.word	0x01134021	/* addu        $t0, $t0, $s3 */
	.word	0xAFA80050	/* sw          $t0, 0x50($sp) */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00084303	/* sra         $t0, $t0, 12 */
	.word	0x00000000	/* nop */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAFA80070	/* sw          $t0, 0x70($sp) */
	.word	0x3C058009	/* lui         $a1, 0x8009 */
	.word	0x8CA5BE84	/* lw          $a1, -0x417C($a1) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42BE88	/* lw          $v0, -0x4178($v0) */
	.word	0x8C63BE80	/* lw          $v1, -0x4180($v1) */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x00052A00	/* sll         $a1, $a1, 8 */
	.word	0x8C8492CC	/* lw          $a0, -0x6D34($a0) */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00651825	/* or          $v1, $v1, $a1 */
	.word	0x0C0167FA	/* jal         func_80059FE8 */
	.word	0x00629025	/* or          $s2, $v1, $v0 */
	.word	0x8FA80050	/* lw          $t0, 0x50($sp) */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x2510FEC0	/* addiu       $s0, $t0, -0x140 */
	.word	0x02020018	/* mult        $s0, $v0 */
	.word	0x8C8492CC	/* lw          $a0, -0x6D34($a0) */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00081303	/* sra         $v0, $t0, 12 */
	.word	0x00000000	/* nop */
	.word	0x0C016842	/* jal         func_8005A108 */
	.word	0x245E00F0	/* addiu       $fp, $v0, 0xF0 */
	.word	0x02020018	/* mult        $s0, $v0 */
	.word	0x8FA80078	/* lw          $t0, 0x78($sp) */
	.word	0x24150001	/* addiu       $s5, $zero, 0x1 */
	.word	0x00084023	/* negu        $t0, $t0 */
	.word	0xAFA80078	/* sw          $t0, 0x78($sp) */
	.word	0x8FA80048	/* lw          $t0, 0x48($sp) */
	.word	0x26340080	/* addiu       $s4, $s1, 0x80 */
	.word	0x000810C0	/* sll         $v0, $t0, 3 */
	.word	0x00481023	/* subu        $v0, $v0, $t0 */
	.word	0x0002B880	/* sll         $s7, $v0, 2 */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00081303	/* sra         $v0, $t0, 12 */
	.word	0x24560140	/* addiu       $s6, $v0, 0x140 */
	.word	0x3C040001	/* lui         $a0, 0x1 */
	.word	0x34846000	/* ori         $a0, $a0, 0x6000 */
	.word	0x24020010	/* addiu       $v0, $zero, 0x10 */
	.word	0x00551023	/* subu        $v0, $v0, $s5 */
	.word	0x02E42021	/* addu        $a0, $s7, $a0 */
	.word	0x8FA80048	/* lw          $t0, 0x48($sp) */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x26F7001C	/* addiu       $s7, $s7, 0x1C */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0xAFA80048	/* sw          $t0, 0x48($sp) */
	.word	0x8FA80060	/* lw          $t0, 0x60($sp) */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x01020018	/* mult        $t0, $v0 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00648821	/* addu        $s1, $v1, $a0 */
	.word	0x24020006	/* addiu       $v0, $zero, 0x6 */
	.word	0xA2220003	/* sb          $v0, 0x3($s1) */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x24020030	/* addiu       $v0, $zero, 0x30 */
	.word	0xA2220007	/* sb          $v0, 0x7($s1) */
	.word	0x04A10002	/* bgez        $a1, . + 4 + (0x2 << 2) */
	.word	0xAE32000C	/* sw          $s2, 0xC($s1) */
	.word	0x24A5000F	/* addiu       $a1, $a1, 0xF */
	.word	0x00051103	/* sra         $v0, $a1, 4 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C00FC48	/* jal         func_8003F120 */
	.word	0xAC22BE8C	/* sw          $v0, -0x4174($at) */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84BE84	/* lw          $a0, -0x417C($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63BE88	/* lw          $v1, -0x4178($v1) */
	.word	0x8C42BE80	/* lw          $v0, -0x4180($v0) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x8FA80038	/* lw          $t0, 0x38($sp) */
	.word	0x3C033000	/* lui         $v1, 0x3000 */
	.word	0x11000003	/* beqz        $t0, . + 4 + (0x3 << 2) */
	.word	0x00439025	/* or          $s2, $v0, $v1 */
	.word	0x3C020200	/* lui         $v0, 0x200 */
	.word	0x02429025	/* or          $s2, $s2, $v0 */
	.word	0x02802025	/* move        $a0, $s4 */
	.word	0xAE320004	/* sw          $s2, 0x4($s1) */
	.word	0x0C016842	/* jal         func_8005A108 */
	.word	0xAE320014	/* sw          $s2, 0x14($s1) */
	.word	0x02620018	/* mult        $s3, $v0 */
	.word	0x02802025	/* move        $a0, $s4 */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0167FA	/* jal         func_80059FE8 */
	.word	0x00088303	/* sra         $s0, $t0, 12 */
	.word	0x8FA80068	/* lw          $t0, 0x68($sp) */
	.word	0x02620018	/* mult        $s3, $v0 */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0xAFB00068	/* sw          $s0, 0x68($sp) */
	.word	0x02C81021	/* addu        $v0, $s6, $t0 */
	.word	0xA6220010	/* sh          $v0, 0x10($s1) */
	.word	0xA63E000A	/* sh          $fp, 0xA($s1) */
	.word	0xA6360008	/* sh          $s6, 0x8($s1) */
	.word	0x8FA80070	/* lw          $t0, 0x70($sp) */
	.word	0x26B50001	/* addiu       $s5, $s5, 0x1 */
	.word	0x03C81021	/* addu        $v0, $fp, $t0 */
	.word	0xA6220012	/* sh          $v0, 0x12($s1) */
	.word	0x8FA80068	/* lw          $t0, 0x68($sp) */
	.word	0x00000000	/* nop */
	.word	0x02C81021	/* addu        $v0, $s6, $t0 */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00082303	/* sra         $a0, $t0, 12 */
	.word	0xA6220018	/* sh          $v0, 0x18($s1) */
	.word	0x03C41021	/* addu        $v0, $fp, $a0 */
	.word	0xA622001A	/* sh          $v0, 0x1A($s1) */
	.word	0x8FA80030	/* lw          $t0, 0x30($sp) */
	.word	0x00000000	/* nop */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x3C08FF00	/* lui         $t0, 0xFF00 */
	.word	0x00681824	/* and         $v1, $v1, $t0 */
	.word	0x8FA80088	/* lw          $t0, 0x88($sp) */
	.word	0x00000000	/* nop */
	.word	0x00481024	/* and         $v0, $v0, $t0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.word	0x8FA80030	/* lw          $t0, 0x30($sp) */
	.word	0x00000000	/* nop */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x3C08FF00	/* lui         $t0, 0xFF00 */
	.word	0x00481024	/* and         $v0, $v0, $t0 */
	.word	0x8FA80088	/* lw          $t0, 0x88($sp) */
	.word	0xAFA40070	/* sw          $a0, 0x70($sp) */
	.word	0x02281824	/* and         $v1, $s1, $t0 */
	.word	0x8FA80030	/* lw          $t0, 0x30($sp) */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD020000	/* sw          $v0, 0x0($t0) */
	.word	0x2AA20021	/* slti        $v0, $s5, 0x21 */
	.word	0x1440FF94	/* bnez        $v0, . + 4 + (-0x6C << 2) */
	.word	0x26940080	/* addiu       $s4, $s4, 0x80 */
	.word	0x8FA80050	/* lw          $t0, 0x50($sp) */
	.word	0x00000000	/* nop */
	.word	0x01134021	/* addu        $t0, $t0, $s3 */
	.word	0xAFA80050	/* sw          $t0, 0x50($sp) */
	.word	0x8FA80090	/* lw          $t0, 0x90($sp) */
	.word	0x00000000	/* nop */
	.word	0x25080014	/* addiu       $t0, $t0, 0x14 */
	.word	0xAFA80090	/* sw          $t0, 0x90($sp) */
	.word	0x8FA80040	/* lw          $t0, 0x40($sp) */
	.word	0x00000000	/* nop */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0x2D020006	/* sltiu       $v0, $t0, 0x6 */
	.word	0x1440FF00	/* bnez        $v0, . + 4 + (-0x100 << 2) */
	.word	0xAFA80040	/* sw          $t0, 0x40($sp) */
	.word	0x3C028008	/* lui         $v0, 0x8008 */
	.word	0x8C4292CC	/* lw          $v0, -0x6D34($v0) */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C637174	/* lw          $v1, 0x7174($v1) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x24420008	/* addiu       $v0, $v0, 0x8 */
	.word	0xAC2292CC	/* sw          $v0, -0x6D34($at) */
	.word	0x28632000	/* slti        $v1, $v1, 0x2000 */
	.word	0x10600003	/* beqz        $v1, . + 4 + (0x3 << 2) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x08011DD6	/* j           func_80047758 */
	.word	0x34848B28	/* ori         $a0, $a0, 0x8B28 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.globl	func_80047758
func_80047758:
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F20	/* lw          $v1, -0x70E0($v1) */
	.word	0x8FA80030	/* lw          $t0, 0x30($sp) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038008	/* lui         $v1, 0x8008 */
	.word	0x8C638F1C	/* lw          $v1, -0x70E4($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8D030000	/* lw          $v1, 0x0($t0) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00852024	/* and         $a0, $a0, $a1 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8D030000	/* lw          $v1, 0x0($t0) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD030000	/* sw          $v1, 0x0($t0) */
	.word	0x8FBF00BC	/* lw          $ra, 0xBC($sp) */
	.word	0x8FB00098	/* lw          $s0, 0x98($sp) */
	.word	0x8FB1009C	/* lw          $s1, 0x9C($sp) */
	.word	0x8FB200A0	/* lw          $s2, 0xA0($sp) */
	.word	0x8FB300A4	/* lw          $s3, 0xA4($sp) */
	.word	0x8FB400A8	/* lw          $s4, 0xA8($sp) */
	.word	0x8FB500AC	/* lw          $s5, 0xAC($sp) */
	.word	0x8FB600B0	/* lw          $s6, 0xB0($sp) */
	.word	0x8FB700B4	/* lw          $s7, 0xB4($sp) */
	.word	0x8FBE00B8	/* lw          $fp, 0xB8($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD00C0	/* addiu       $sp, $sp, 0xC0 */
	.globl	func_800477F8
func_800477F8:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x0C01A05C	/* jal         func_80068170 */
	.word	0x00000000	/* nop */
	.word	0x3C03B216	/* lui         $v1, 0xB216 */
	.word	0x346342C9	/* ori         $v1, $v1, 0x42C9 */
	.word	0x00430019	/* multu       $v0, $v1 */
	.word	0x3C048008	/* lui         $a0, 0x8008 */
	.word	0x8C848F00	/* lw          $a0, -0x7100($a0) */
	.word	0x00003010	/* mfhi        $a2 */
	.word	0x00062902	/* srl         $a1, $a2, 4 */
	.word	0x00051840	/* sll         $v1, $a1, 1 */
	.word	0x00651821	/* addu        $v1, $v1, $a1 */
	.word	0x000318C0	/* sll         $v1, $v1, 3 */
	.word	0x00651823	/* subu        $v1, $v1, $a1 */
	.word	0x00432823	/* subu        $a1, $v0, $v1 */
	.word	0x00A4202A	/* slt         $a0, $a1, $a0 */
	.word	0x14800004	/* bnez        $a0, . + 4 + (0x4 << 2) */
	.word	0x24A20001	/* addiu       $v0, $a1, 0x1 */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0x08011E16	/* j           func_80047858 */
	.word	0xAC228F00	/* sw          $v0, -0x7100($at) */
	.word	0x3C018008	/* lui         $at, 0x8008 */
	.word	0xAC258F00	/* sw          $a1, -0x7100($at) */
	.globl	func_80047858
func_80047858:
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
