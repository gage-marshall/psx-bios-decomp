/*
 * shell/sgfx/v41: the CD player sound scope's graphics (rsin/rcos, sprite pool, waveform drawing), built with the PsyQ SDK (GCC + ASPSX)
 * Data as code: the ROM's words (scph7001), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
#if defined(BIOS_SCPH7000W)
	.globl	func_80041840
func_80041840:
	.word	0x3C058009	/* lui         $a1, 0x8009 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE2C	/* lw          $a0, -0x51D4($a0) */
	.word	0x8CA5AE28	/* lw          $a1, -0x51D8($a1) */
	.word	0x00000000	/* nop */
	.word	0x00A4102A	/* slt         $v0, $a1, $a0 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x00802825	/* move        $a1, $a0 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE30	/* lw          $v1, -0x51D0($v1) */
	.word	0x00000000	/* nop */
	.word	0x00A3102A	/* slt         $v0, $a1, $v1 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x00602825	/* move        $a1, $v1 */
	.word	0x3C068009	/* lui         $a2, 0x8009 */
	.word	0x8CC6AE28	/* lw          $a2, -0x51D8($a2) */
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
	.word	0xAC25AE34	/* sw          $a1, -0x51CC($at) */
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
	.word	0xAC22AE38	/* sw          $v0, -0x51C8($at) */
	.word	0x28420100	/* slti        $v0, $v0, 0x100 */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x08010645	/* j           func_80041914 */
	.word	0xAC22AE38	/* sw          $v0, -0x51C8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC20AE38	/* sw          $zero, -0x51C8($at) */
	.globl	func_80041914
func_80041914:
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE38	/* lw          $v0, -0x51C8($v0) */
	.word	0x00000000	/* nop */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x080106EE	/* j           func_80041BB8 */
	.word	0xAC20AE3C	/* sw          $zero, -0x51C4($at) */
	.word	0x3C088009	/* lui         $t0, 0x8009 */
	.word	0x8D08AE28	/* lw          $t0, -0x51D8($t0) */
	.word	0x00000000	/* nop */
	.word	0x15050032	/* bne         $t0, $a1, . + 4 + (0x32 << 2) */
	.word	0x3C042AAA	/* lui         $a0, 0x2AAA */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE2C	/* lw          $v0, -0x51D4($v0) */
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
	.word	0x8C42AE30	/* lw          $v0, -0x51D0($v0) */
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
	.word	0x080106E5	/* j           func_80041B94 */
	.word	0x00A71023	/* subu        $v0, $a1, $a3 */
	.word	0x3C078009	/* lui         $a3, 0x8009 */
	.word	0x8CE7AE2C	/* lw          $a3, -0x51D4($a3) */
	.word	0x00000000	/* nop */
	.word	0x14E5002F	/* bne         $a3, $a1, . + 4 + (0x2F << 2) */
	.word	0x3484AAAB	/* ori         $a0, $a0, 0xAAAB */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE30	/* lw          $v0, -0x51D0($v0) */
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
	.word	0x080106E5	/* j           func_80041B94 */
	.word	0x00C21023	/* subu        $v0, $a2, $v0 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE30	/* lw          $v0, -0x51D0($v0) */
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
	.globl	func_80041B94
func_80041B94:
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x00000000	/* nop */
	.word	0x04410003	/* bgez        $v0, . + 4 + (0x3 << 2) */
	.word	0x24420100	/* addiu       $v0, $v0, 0x100 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.globl	func_80041BB8
func_80041BB8:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_80041BC0
func_80041BC0:
	.word	0x3C078009	/* lui         $a3, 0x8009 */
	.word	0x8CE7AE38	/* lw          $a3, -0x51C8($a3) */
	.word	0x00000000	/* nop */
	.word	0x14E0000A	/* bnez        $a3, . + 4 + (0xA << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE34	/* lw          $v0, -0x51CC($v0) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE30	/* sw          $v0, -0x51D0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE2C	/* sw          $v0, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x080107B9	/* j           func_80041EE4 */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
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
	.word	0x8D29AE34	/* lw          $t1, -0x51CC($t1) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00092C00	/* sll         $a1, $t1, 16 */
	.word	0xAC26AE3C	/* sw          $a2, -0x51C4($at) */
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
	.word	0x08010777	/* j           func_80041DDC */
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
	.word	0x08010777	/* j           func_80041DDC */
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
	.word	0x08010774	/* j           func_80041DD0 */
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
	.word	0x08010777	/* j           func_80041DDC */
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
	.word	0x08010777	/* j           func_80041DDC */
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
	.globl	func_80041DD0
func_80041DD0:
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.globl	func_80041DDC
func_80041DDC:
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
	.word	0xAC26AE28	/* sw          $a2, -0x51D8($at) */
	.word	0x00021840	/* sll         $v1, $v0, 1 */
	.word	0x04610004	/* bgez        $v1, . + 4 + (0x4 << 2) */
	.word	0x00031403	/* sra         $v0, $v1, 16 */
	.word	0x3402FFFF	/* ori         $v0, $zero, 0xFFFF */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031403	/* sra         $v0, $v1, 16 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE2C	/* sw          $v0, -0x51D4($at) */
	.word	0x00051040	/* sll         $v0, $a1, 1 */
	.word	0x00451021	/* addu        $v0, $v0, $a1 */
	.word	0x00021840	/* sll         $v1, $v0, 1 */
	.word	0x04610004	/* bgez        $v1, . + 4 + (0x4 << 2) */
	.word	0x00031403	/* sra         $v0, $v1, 16 */
	.word	0x3402FFFF	/* ori         $v0, $zero, 0xFFFF */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031403	/* sra         $v0, $v1, 16 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE30	/* sw          $v0, -0x51D0($at) */
	.word	0x28C20100	/* slti        $v0, $a2, 0x100 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0801079F	/* j           func_80041E7C */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x04C10003	/* bgez        $a2, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC20AE28	/* sw          $zero, -0x51D8($at) */
	.globl	func_80041E7C
func_80041E7C:
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0x00000000	/* nop */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x080107AC	/* j           func_80041EB0 */
	.word	0xAC22AE2C	/* sw          $v0, -0x51D4($at) */
	.word	0x04610003	/* bgez        $v1, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC20AE2C	/* sw          $zero, -0x51D4($at) */
	.globl	func_80041EB0
func_80041EB0:
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE30	/* lw          $v1, -0x51D0($v1) */
	.word	0x00000000	/* nop */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x080107B9	/* j           func_80041EE4 */
	.word	0xAC22AE30	/* sw          $v0, -0x51D0($at) */
	.word	0x04610003	/* bgez        $v1, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC20AE30	/* sw          $zero, -0x51D0($at) */
	.globl	func_80041EE4
func_80041EE4:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.globl	func_80041EF0
func_80041EF0:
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
	.word	0x0C010B21	/* jal         func_80042C84 */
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
	.word	0x2442508E	/* addiu       $v0, $v0, 0x508E */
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
	.word	0xAC355090	/* sw          $s5, 0x5090($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0xAC365094	/* sw          $s6, 0x5094($at) */
	.word	0x8FB60028	/* lw          $s6, 0x28($sp) */
	.word	0x8FB50024	/* lw          $s5, 0x24($sp) */
	.word	0x8FB40020	/* lw          $s4, 0x20($sp) */
	.word	0x8FB3001C	/* lw          $s3, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_80041FF8
func_80041FF8:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0x00C09825	/* move        $s3, $a2 */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0x00A09025	/* move        $s2, $a1 */
	.word	0x3C068015	/* lui         $a2, 0x8015 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x8FB40044	/* lw          $s4, 0x44($sp) */
	.word	0x2484E2D0	/* addiu       $a0, $a0, -0x1D30 */
	.word	0x24C6EAD0	/* addiu       $a2, $a2, -0x1530 */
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
	.word	0x2631F2D0	/* addiu       $s1, $s1, -0xD30 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C108015	/* lui         $s0, 0x8015 */
	.word	0x2610F6D0	/* addiu       $s0, $s0, -0x930 */
	.word	0x24A54E90	/* addiu       $a1, $a1, 0x4E90 */
	.word	0x2484E2D0	/* addiu       $a0, $a0, -0x1D30 */
	.word	0x02203025	/* move        $a2, $s1 */
	.word	0x0C010894	/* jal         func_80042250 */
	.word	0x02003825	/* move        $a3, $s0 */
	.word	0xAFB40010	/* sw          $s4, 0x10($sp) */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x02002825	/* move        $a1, $s0 */
	.word	0x02403025	/* move        $a2, $s2 */
	.word	0x0C0109AC	/* jal         func_800426B0 */
	.word	0x02603825	/* move        $a3, $s3 */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_800420C0
func_800420C0:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0x00C09825	/* move        $s3, $a2 */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0x00A09025	/* move        $s2, $a1 */
	.word	0x3C068015	/* lui         $a2, 0x8015 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x8FB40044	/* lw          $s4, 0x44($sp) */
	.word	0x2484E2D0	/* addiu       $a0, $a0, -0x1D30 */
	.word	0x24C6EAD0	/* addiu       $a2, $a2, -0x1530 */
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
	.word	0x2631F2D0	/* addiu       $s1, $s1, -0xD30 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C108015	/* lui         $s0, 0x8015 */
	.word	0x2610F6D0	/* addiu       $s0, $s0, -0x930 */
	.word	0x24A54E90	/* addiu       $a1, $a1, 0x4E90 */
	.word	0x2484E2D0	/* addiu       $a0, $a0, -0x1D30 */
	.word	0x02203025	/* move        $a2, $s1 */
	.word	0x0C010894	/* jal         func_80042250 */
	.word	0x02003825	/* move        $a3, $s0 */
	.word	0xAFB40010	/* sw          $s4, 0x10($sp) */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x02002825	/* move        $a1, $s0 */
	.word	0x02403025	/* move        $a2, $s2 */
	.word	0x0C010912	/* jal         func_80042448 */
	.word	0x02603825	/* move        $a3, $s3 */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_80042188
func_80042188:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0x00C09825	/* move        $s3, $a2 */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0x00A09025	/* move        $s2, $a1 */
	.word	0x3C068015	/* lui         $a2, 0x8015 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x8FB40044	/* lw          $s4, 0x44($sp) */
	.word	0x2484E2D0	/* addiu       $a0, $a0, -0x1D30 */
	.word	0x24C6EAD0	/* addiu       $a2, $a2, -0x1530 */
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
	.word	0x2631F2D0	/* addiu       $s1, $s1, -0xD30 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C108015	/* lui         $s0, 0x8015 */
	.word	0x2610F6D0	/* addiu       $s0, $s0, -0x930 */
	.word	0x24A54E90	/* addiu       $a1, $a1, 0x4E90 */
	.word	0x2484E2D0	/* addiu       $a0, $a0, -0x1D30 */
	.word	0x02203025	/* move        $a2, $s1 */
	.word	0x0C010894	/* jal         func_80042250 */
	.word	0x02003825	/* move        $a3, $s0 */
	.word	0xAFB40010	/* sw          $s4, 0x10($sp) */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x02002825	/* move        $a1, $s0 */
	.word	0x02403025	/* move        $a2, $s2 */
	.word	0x0C01095E	/* jal         func_80042578 */
	.word	0x02603825	/* move        $a3, $s3 */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_80042250
func_80042250:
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
	.word	0x26735498	/* addiu       $s3, $s3, 0x5498 */
	.word	0x26945098	/* addiu       $s4, $s4, 0x5098 */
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
	.word	0x0C010B63	/* jal         func_80042D8C */
	.word	0x24050100	/* addiu       $a1, $zero, 0x100 */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x0C010B63	/* jal         func_80042D8C */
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
	.globl	func_80042448
func_80042448:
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0801094C	/* j           func_80042530 */
	.word	0xAE240000	/* sw          $a0, 0x0($s1) */
	.word	0xAE030000	/* sw          $v1, 0x0($s0) */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.globl	func_80042530
func_80042530:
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
	.globl	func_80042578
func_80042578:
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021900	/* sll         $v1, $v0, 4 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00560018	/* mult        $v0, $s6 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0x90244E60	/* lbu         $a0, 0x4E60($at) */
	.word	0x000217C3	/* sra         $v0, $v0, 31 */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x00081943	/* sra         $v1, $t0, 5 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x0064102B	/* sltu        $v0, $v1, $a0 */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0xAE040000	/* sw          $a0, 0x0($s0) */
	.word	0x0801099A	/* j           func_80042668 */
	.word	0xAE240000	/* sw          $a0, 0x0($s1) */
	.word	0xAE030000	/* sw          $v1, 0x0($s0) */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.globl	func_80042668
func_80042668:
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
	.globl	func_800426B0
func_800426B0:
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
	.word	0x3C088007	/* lui         $t0, 0x8007 */
	.word	0x85085260	/* lh          $t0, 0x5260($t0) */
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
	.word	0x0C016683	/* jal         func_80059A0C */
	.word	0x00692021	/* addu        $a0, $v1, $t1 */
	.word	0x00409825	/* move        $s3, $v0 */
	.word	0x8FA80030	/* lw          $t0, 0x30($sp) */
	.word	0x3C168007	/* lui         $s6, 0x8007 */
	.word	0x00081040	/* sll         $v0, $t0, 1 */
	.word	0x02C2B021	/* addu        $s6, $s6, $v0 */
	.word	0x86D65260	/* lh          $s6, 0x5260($s6) */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x08010AD6	/* j           func_80042B58 */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.globl	func_80042B58
func_80042B58:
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00C82821	/* addu        $a1, $a2, $t0 */
	.word	0x8CA3FFFC	/* lw          $v1, -0x4($a1) */
	.word	0x8FA80050	/* lw          $t0, 0x50($sp) */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021900	/* sll         $v1, $v0, 4 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00480018	/* mult        $v0, $t0 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0x90244E60	/* lbu         $a0, 0x4E60($at) */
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
	.word	0x08010B0F	/* j           func_80042C3C */
	.word	0xAC44FFFC	/* sw          $a0, -0x4($v0) */
	.word	0xACA3FFFC	/* sw          $v1, -0x4($a1) */
	.word	0x8FA80020	/* lw          $t0, 0x20($sp) */
	.word	0x00000000	/* nop */
	.word	0x00C81021	/* addu        $v0, $a2, $t0 */
	.word	0xAC43FFFC	/* sw          $v1, -0x4($v0) */
	.globl	func_80042C3C
func_80042C3C:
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
	.globl	func_80042C84
func_80042C84:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0x3C06800B	/* lui         $a2, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E75098	/* addiu       $a3, $a3, 0x5098 */
	.word	0x24C65498	/* addiu       $a2, $a2, 0x5498 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x00802825	/* move        $a1, $a0 */
	.word	0x0C010B2E	/* jal         func_80042CB8 */
	.word	0x24040100	/* addiu       $a0, $zero, 0x100 */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_80042CB8
func_80042CB8:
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
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x0C016906	/* jal         func_8005A418 */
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
	.globl	func_80042D8C
func_80042D8C:
	.word	0x27BDFFF8	/* addiu       $sp, $sp, -0x8 */
	.word	0x18A00015	/* blez        $a1, . + 4 + (0x15 << 2) */
	.word	0x00004025	/* move        $t0, $zero */
	.word	0x3C09800B	/* lui         $t1, 0x800B */
	.word	0x25295898	/* addiu       $t1, $t1, 0x5898 */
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
	.word	0x24E75898	/* addiu       $a3, $a3, 0x5898 */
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC245434	/* sw          $a0, 0x5434($at) */
	.word	0xAFBF0028	/* sw          $ra, 0x28($sp) */
	.word	0xAFB10024	/* sw          $s1, 0x24($sp) */
	.word	0xAFB00020	/* sw          $s0, 0x20($sp) */
	.word	0x10800008	/* beqz        $a0, . + 4 + (0x8 << 2) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x14820010	/* bne         $a0, $v0, . + 4 + (0x10 << 2) */
	.word	0x24020200	/* addiu       $v0, $zero, 0x200 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC225498	/* sw          $v0, 0x5498($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x08010C10	/* j           func_80043040 */
	.word	0x244253E4	/* addiu       $v0, $v0, 0x53E4 */
	.word	0x240201E0	/* addiu       $v0, $zero, 0x1E0 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC225498	/* sw          $v0, 0x5498($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x24425408	/* addiu       $v0, $v0, 0x5408 */
	.globl	func_80043040
func_80043040:
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC225430	/* sw          $v0, 0x5430($at) */
	.word	0x24020009	/* addiu       $v0, $zero, 0x9 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC22542C	/* sw          $v0, 0x542C($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24425EA0	/* addiu       $v0, $v0, 0x5EA0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635498	/* lw          $v1, 0x5498($v1) */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24425FA0	/* addiu       $v0, $v0, 0x5FA0 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x3C06800B	/* lui         $a2, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00031843	/* sra         $v1, $v1, 1 */
	.word	0xAC23549C	/* sw          $v1, 0x549C($at) */
	.word	0x24E75DA0	/* addiu       $a3, $a3, 0x5DA0 */
	.word	0x24C65CA0	/* addiu       $a2, $a2, 0x5CA0 */
	.word	0x2484FAD0	/* addiu       $a0, $a0, -0x530 */
	.word	0xAFA20014	/* sw          $v0, 0x14($sp) */
	.word	0xAFA00018	/* sw          $zero, 0x18($sp) */
	.word	0x0C0107BC	/* jal         func_80041EF0 */
	.word	0x24850400	/* addiu       $a1, $a0, 0x400 */
	.word	0x0C01115F	/* jal         func_8004457C */
	.word	0x00000000	/* nop */
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0x00000000	/* nop */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0x10430007	/* beq         $v0, $v1, . + 4 + (0x7 << 2) */
	.word	0x24070180	/* addiu       $a3, $zero, 0x180 */
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0x00000000	/* nop */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x14430002	/* bne         $v0, $v1, . + 4 + (0x2 << 2) */
	.word	0x24070060	/* addiu       $a3, $zero, 0x60 */
	.word	0x24070180	/* addiu       $a3, $zero, 0x180 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x3C100002	/* lui         $s0, 0x2 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
	.word	0x36108B34	/* ori         $s0, $s0, 0x8B34 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0xAFA00010	/* sw          $zero, 0x10($sp) */
	.word	0x0C01756F	/* jal         func_8005D5BC */
	.word	0x00902021	/* addu        $a0, $a0, $s0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42530C	/* lw          $v0, 0x530C($v0) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42530C	/* lw          $v0, 0x530C($v0) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x3C030002	/* lui         $v1, 0x2 */
	.word	0x34638680	/* ori         $v1, $v1, 0x8680 */
	.word	0xAC205318	/* sw          $zero, 0x5318($at) */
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
	.word	0x3C0B8007	/* lui         $t3, 0x8007 */
	.word	0x8D6B530C	/* lw          $t3, 0x530C($t3) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42530C	/* lw          $v0, 0x530C($v0) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42530C	/* lw          $v0, 0x530C($v0) */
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
	.word	0x3C0A8007	/* lui         $t2, 0x8007 */
	.word	0x8D4A530C	/* lw          $t2, 0x530C($t2) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42530C	/* lw          $v0, 0x530C($v0) */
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
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA0228B03	/* sb          $v0, -0x74FD($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x24020040	/* addiu       $v0, $zero, 0x40 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA0228B07	/* sb          $v0, -0x74F9($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x94A5549C	/* lhu         $a1, 0x549C($a1) */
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
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x24020280	/* addiu       $v0, $zero, 0x280 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA4228B0C	/* sh          $v0, -0x74F4($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA4258B0E	/* sh          $a1, -0x74F2($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA4258B0A	/* sh          $a1, -0x74F6($at) */
	.word	0x3C020003	/* lui         $v0, 0x3 */
	.word	0x3C050003	/* lui         $a1, 0x3 */
	.word	0x3C040003	/* lui         $a0, 0x3 */
	.word	0x3C060003	/* lui         $a2, 0x3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x8C428B00	/* lw          $v0, -0x7500($v0) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00C33021	/* addu        $a2, $a2, $v1 */
	.word	0x00832021	/* addu        $a0, $a0, $v1 */
	.word	0x00A32821	/* addu        $a1, $a1, $v1 */
	.word	0x8CA58B08	/* lw          $a1, -0x74F8($a1) */
	.word	0x8C848B04	/* lw          $a0, -0x74FC($a0) */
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x24020017	/* addiu       $v0, $zero, 0x17 */
	.word	0xAC2252F0	/* sw          $v0, 0x52F0($at) */
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0x24110001	/* addiu       $s1, $zero, 0x1 */
	.word	0x10510003	/* beq         $v0, $s1, . + 4 + (0x3 << 2) */
	.word	0x3C100002	/* lui         $s0, 0x2 */
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0x00000000	/* nop */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
	.word	0x36108B10	/* ori         $s0, $s0, 0x8B10 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0xAFA00010	/* sw          $zero, 0x10($sp) */
	.word	0x0C01756F	/* jal         func_8005D5BC */
	.word	0x00902021	/* addu        $a0, $a0, $s0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42530C	/* lw          $v0, 0x530C($v0) */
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
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0xAC251658	/* sw          $a1, 0x1658($at) */
	.word	0x10510007	/* beq         $v0, $s1, . + 4 + (0x7 << 2) */
	.word	0x24070080	/* addiu       $a3, $zero, 0x80 */
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0x00000000	/* nop */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x14430002	/* bne         $v0, $v1, . + 4 + (0x2 << 2) */
	.word	0x24070020	/* addiu       $a3, $zero, 0x20 */
	.word	0x24070080	/* addiu       $a3, $zero, 0x80 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x3C100002	/* lui         $s0, 0x2 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
	.word	0x36108B1C	/* ori         $s0, $s0, 0x8B1C */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0xAFA00010	/* sw          $zero, 0x10($sp) */
	.word	0x0C01756F	/* jal         func_8005D5BC */
	.word	0x00902021	/* addu        $a0, $a0, $s0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42530C	/* lw          $v0, 0x530C($v0) */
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
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0xAC251664	/* sw          $a1, 0x1664($at) */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0x10430007	/* beq         $v0, $v1, . + 4 + (0x7 << 2) */
	.word	0x24070180	/* addiu       $a3, $zero, 0x180 */
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0x00000000	/* nop */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x14430002	/* bne         $v0, $v1, . + 4 + (0x2 << 2) */
	.word	0x24070060	/* addiu       $a3, $zero, 0x60 */
	.word	0x24070180	/* addiu       $a3, $zero, 0x180 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x3C100002	/* lui         $s0, 0x2 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
	.word	0x36108B28	/* ori         $s0, $s0, 0x8B28 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0xAFA00010	/* sw          $zero, 0x10($sp) */
	.word	0x0C01756F	/* jal         func_8005D5BC */
	.word	0x00902021	/* addu        $a0, $a0, $s0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42530C	/* lw          $v0, 0x530C($v0) */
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
	.word	0xAC2060A0	/* sw          $zero, 0x60A0($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	sgfx_set_work_area
sgfx_set_work_area:
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC24530C	/* sw          $a0, 0x530C($at) */
	.globl	func_80043B00
func_80043B00:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_draw
sgfx_draw:
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6360A0	/* lw          $v1, 0x60A0($v1) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808025	/* move        $s0, $a0 */
	.word	0x1060000D	/* beqz        $v1, . + 4 + (0xD << 2) */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x3402FF00	/* ori         $v0, $zero, 0xFF00 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC2260A4	/* sw          $v0, 0x60A4($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42548C	/* lw          $v0, 0x548C($v0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x2463FFFF	/* addiu       $v1, $v1, -0x1 */
	.word	0x30420001	/* andi        $v0, $v0, 0x1 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0xAC2360A0	/* sw          $v1, 0x60A0($at) */
	.word	0x0C012988	/* jal         func_8004A620 */
	.word	0x00000000	/* nop */
	.word	0x0C0114E6	/* jal         func_80045398 */
	.word	0x00000000	/* nop */
	.word	0x0C011512	/* jal         func_80045448 */
	.word	0x00000000	/* nop */
	.word	0x0C011414	/* jal         func_80045050 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F0	/* lw          $v0, 0x52F0($v0) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C225324	/* lw          $v0, 0x5324($at) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C225384	/* lw          $v0, 0x5384($at) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x0C0114CB	/* jal         func_8004532C */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6360A4	/* lw          $v1, 0x60A4($v1) */
	.word	0x3402FF00	/* ori         $v0, $zero, 0xFF00 */
	.word	0x14620005	/* bne         $v1, $v0, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6352F4	/* lw          $v1, 0x52F4($v1) */
	.word	0x08010EF9	/* j           func_80043BE4 */
	.word	0x00000000	/* nop */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6352F4	/* lw          $v1, 0x52F4($v1) */
	.word	0x00000000	/* nop */
	.word	0x14600002	/* bnez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.globl	func_80043BE4
func_80043BE4:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425494	/* lw          $v0, 0x5494($v0) */
	.word	0x00000000	/* nop */
	.word	0x14400019	/* bnez        $v0, . + 4 + (0x19 << 2) */
	.word	0x00031880	/* sll         $v1, $v1, 2 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425430	/* lw          $v0, 0x5430($v0) */
	.word	0x00000000	/* nop */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42548C	/* lw          $v0, 0x548C($v0) */
	.word	0x8C630000	/* lw          $v1, 0x0($v1) */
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x0C0129A4	/* jal         func_8004A690 */
	.word	0xAC205304	/* sw          $zero, 0x5304($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425310	/* lw          $v0, 0x5310($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63548C	/* lw          $v1, 0x548C($v1) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x38420001	/* xori        $v0, $v0, 0x1 */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0xAC225310	/* sw          $v0, 0x5310($at) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x24630001	/* addiu       $v1, $v1, 0x1 */
	.word	0xAC23548C	/* sw          $v1, 0x548C($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	sgfx_step
sgfx_step:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425494	/* lw          $v0, 0x5494($v0) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x38420001	/* xori        $v0, $v0, 0x1 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC225494	/* sw          $v0, 0x5494($at) */
	.globl	sgfx_pattern_count
sgfx_pattern_count:
	.word	0x03E00008	/* jr          $ra */
	.word	0x24020018	/* addiu       $v0, $zero, 0x18 */
	.globl	sgfx_get_pattern
sgfx_get_pattern:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F0	/* lw          $v0, 0x52F0($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_set_pattern
sgfx_set_pattern:
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2452F0	/* sw          $a0, 0x52F0($at) */
	.word	0x2C820018	/* sltiu       $v0, $a0, 0x18 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x24020017	/* addiu       $v0, $zero, 0x17 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x08010F3C	/* j           func_80043CF0 */
	.word	0xAC2252F0	/* sw          $v0, 0x52F0($at) */
	.word	0x04810003	/* bgez        $a0, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2052F0	/* sw          $zero, 0x52F0($at) */
	.globl	func_80043CF0
func_80043CF0:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_key_right
sgfx_key_right:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6352F0	/* lw          $v1, 0x52F0($v1) */
	.word	0x3C02AAAA	/* lui         $v0, 0xAAAA */
	.word	0x3442AAAB	/* ori         $v0, $v0, 0xAAAB */
	.word	0x24630001	/* addiu       $v1, $v1, 0x1 */
	.word	0x00620019	/* multu       $v1, $v0 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00002810	/* mfhi        $a1 */
	.word	0x00052102	/* srl         $a0, $a1, 4 */
	.word	0x00041040	/* sll         $v0, $a0, 1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC2352F0	/* sw          $v1, 0x52F0($at) */
	.globl	sgfx_key_left
sgfx_key_left:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6352F0	/* lw          $v1, 0x52F0($v1) */
	.word	0x3C02AAAA	/* lui         $v0, 0xAAAA */
	.word	0x3442AAAB	/* ori         $v0, $v0, 0xAAAB */
	.word	0x24630017	/* addiu       $v1, $v1, 0x17 */
	.word	0x00620019	/* multu       $v1, $v0 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00002810	/* mfhi        $a1 */
	.word	0x00052102	/* srl         $a0, $a1, 4 */
	.word	0x00041040	/* sll         $v0, $a0, 1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC2352F0	/* sw          $v1, 0x52F0($at) */
	.globl	func_80043D70
func_80043D70:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42542C	/* lw          $v0, 0x542C($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_set_param_b
sgfx_set_param_b:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63542C	/* lw          $v1, 0x542C($v1) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2452F4	/* sw          $a0, 0x52F4($at) */
	.word	0x0083102A	/* slt         $v0, $a0, $v1 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x2462FFFF	/* addiu       $v0, $v1, -0x1 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x08010F6E	/* j           func_80043DB8 */
	.word	0xAC2252F4	/* sw          $v0, 0x52F4($at) */
	.word	0x04810003	/* bgez        $a0, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2052F4	/* sw          $zero, 0x52F4($at) */
	.globl	func_80043DB8
func_80043DB8:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_get_param_b
sgfx_get_param_b:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F4	/* lw          $v0, 0x52F4($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_key_down
sgfx_key_down:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F4	/* lw          $v0, 0x52F4($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63542C	/* lw          $v1, 0x542C($v1) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0xAC2252F4	/* sw          $v0, 0x52F4($at) */
	.word	0x0043102A	/* slt         $v0, $v0, $v1 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x2462FFFF	/* addiu       $v0, $v1, -0x1 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2252F4	/* sw          $v0, 0x52F4($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_key_up
sgfx_key_up:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F4	/* lw          $v0, 0x52F4($v0) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0x04410003	/* bgez        $v0, . + 4 + (0x3 << 2) */
	.word	0xAC2252F4	/* sw          $v0, 0x52F4($at) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2052F4	/* sw          $zero, 0x52F4($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_set_hold
sgfx_set_hold:
	.word	0x14800008	/* bnez        $a0, . + 4 + (0x8 << 2) */
	.word	0x24020800	/* addiu       $v0, $zero, 0x800 */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6360A4	/* lw          $v1, 0x60A4($v1) */
	.word	0x24027FFF	/* addiu       $v0, $zero, 0x7FFF */
	.word	0x0043102A	/* slt         $v0, $v0, $v1 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x3402FF00	/* ori         $v0, $zero, 0xFF00 */
	.word	0x24620064	/* addiu       $v0, $v1, 0x64 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC2260A4	/* sw          $v0, 0x60A4($at) */
	.globl	sgfx_set_level
sgfx_set_level:
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC2452F8	/* sw          $a0, 0x52F8($at) */
	.globl	sgfx_key_square
sgfx_key_square:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x24420400	/* addiu       $v0, $v0, 0x400 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC2252F8	/* sw          $v0, 0x52F8($at) */
	.globl	sgfx_set_param_a
sgfx_set_param_a:
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2452FC	/* sw          $a0, 0x52FC($at) */
	.word	0x28820301	/* slti        $v0, $a0, 0x301 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x28820010	/* slti        $v0, $a0, 0x10 */
	.word	0x08010FAA	/* j           func_80043EA8 */
	.word	0x24020300	/* addiu       $v0, $zero, 0x300 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x24020010	/* addiu       $v0, $zero, 0x10 */
	.globl	func_80043EA8
func_80043EA8:
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2252FC	/* sw          $v0, 0x52FC($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_get_param_a
sgfx_get_param_a:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252FC	/* lw          $v0, 0x52FC($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_key_up_cross
sgfx_key_up_cross:
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC225314	/* sw          $v0, 0x5314($at) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6352FC	/* lw          $v1, 0x52FC($v1) */
	.word	0x2402003C	/* addiu       $v0, $zero, 0x3C */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC225318	/* sw          $v0, 0x5318($at) */
	.word	0x24620001	/* addiu       $v0, $v1, 0x1 */
	.word	0x00031943	/* sra         $v1, $v1, 5 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2252FC	/* sw          $v0, 0x52FC($at) */
	.word	0x28420301	/* slti        $v0, $v0, 0x301 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x24020300	/* addiu       $v0, $zero, 0x300 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2252FC	/* sw          $v0, 0x52FC($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_key_down_cross
sgfx_key_down_cross:
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC225314	/* sw          $v0, 0x5314($at) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6352FC	/* lw          $v1, 0x52FC($v1) */
	.word	0x2402003C	/* addiu       $v0, $zero, 0x3C */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC225318	/* sw          $v0, 0x5318($at) */
	.word	0x2462FFFF	/* addiu       $v0, $v1, -0x1 */
	.word	0x00031943	/* sra         $v1, $v1, 5 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2252FC	/* sw          $v0, 0x52FC($at) */
	.word	0x28420010	/* slti        $v0, $v0, 0x10 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x24020010	/* addiu       $v0, $zero, 0x10 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2252FC	/* sw          $v0, 0x52FC($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_set_auto
sgfx_set_auto:
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC245320	/* sw          $a0, 0x5320($at) */
	.globl	func_80043F74
func_80043F74:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425320	/* lw          $v0, 0x5320($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_get_blend
sgfx_get_blend:
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4260A4	/* lw          $v0, 0x60A4($v0) */
	.word	0x00000000	/* nop */
	.word	0x3842FF00	/* xori        $v0, $v0, 0xFF00 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x0002102B	/* sltu        $v0, $zero, $v0 */
	.globl	sgfx_key_circle
sgfx_key_circle:
	.word	0x24020023	/* addiu       $v0, $zero, 0x23 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC2260A0	/* sw          $v0, 0x60A0($at) */
	.globl	func_80043FAC
func_80043FAC:
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA554BC	/* lw          $a1, 0x54BC($a1) */
	.word	0x3C025555	/* lui         $v0, 0x5555 */
	.word	0x34425556	/* ori         $v0, $v0, 0x5556 */
	.word	0x00A20018	/* mult        $a1, $v0 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x00806825	/* move        $t5, $a0 */
	.word	0x8C4278AC	/* lw          $v0, 0x78AC($v0) */
	.word	0x3C04800B	/* lui         $a0, 0x800B */
	.word	0x8C8478A8	/* lw          $a0, 0x78A8($a0) */
	.word	0x00021200	/* sll         $v0, $v0, 8 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x8CC65490	/* lw          $a2, 0x5490($a2) */
	.word	0x8C4254B0	/* lw          $v0, 0x54B0($v0) */
	.word	0x00004810	/* mfhi        $t1 */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6378B0	/* lw          $v1, 0x78B0($v1) */
	.word	0x00C20018	/* mult        $a2, $v0 */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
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
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x244260A8	/* addiu       $v0, $v0, 0x60A8 */
	.word	0x00052AC0	/* sll         $a1, $a1, 11 */
	.word	0xAFB50054	/* sw          $s5, 0x54($sp) */
	.word	0x00A2A821	/* addu        $s5, $a1, $v0 */
	.word	0xAFB60058	/* sw          $s6, 0x58($sp) */
	.word	0x00003810	/* mfhi        $a3 */
	.word	0x00071143	/* sra         $v0, $a3, 5 */
	.word	0x3C168007	/* lui         $s6, 0x8007 */
	.word	0xAFBE0060	/* sw          $fp, 0x60($sp) */
	.word	0x000637C3	/* sra         $a2, $a2, 31 */
	.word	0x3C0E00FF	/* lui         $t6, 0xFF */
	.word	0x35CEFFFF	/* ori         $t6, $t6, 0xFFFF */
	.word	0x00461023	/* subu        $v0, $v0, $a2 */
	.word	0x3C1E8015	/* lui         $fp, 0x8015 */
	.word	0xAFB7005C	/* sw          $s7, 0x5C($sp) */
	.word	0xAFB3004C	/* sw          $s3, 0x4C($sp) */
	.word	0x8ED654C0	/* lw          $s6, 0x54C0($s6) */
	.word	0x26930004	/* addiu       $s3, $s4, 0x4 */
	.word	0x0000B825	/* move        $s7, $zero */
	.word	0x27DEE2D0	/* addiu       $fp, $fp, -0x1D30 */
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
	.word	0x8C23EAD0	/* lw          $v1, -0x1530($at) */
	.word	0x8FC20000	/* lw          $v0, 0x0($fp) */
	.word	0x001780C0	/* sll         $s0, $s7, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00028A43	/* sra         $s1, $v0, 9 */
	.word	0xAEB10000	/* sw          $s1, 0x0($s5) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4254A0	/* lw          $v0, 0x54A0($v0) */
	.word	0x8FAE0010	/* lw          $t6, 0x10($sp) */
	.word	0xAFAD0038	/* sw          $t5, 0x38($sp) */
	.word	0x02028021	/* addu        $s0, $s0, $v0 */
	.word	0x022E8821	/* addu        $s1, $s1, $t6 */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x00007012	/* mflo        $t6 */
	.word	0x000E12C3	/* sra         $v0, $t6, 11 */
	.word	0x00000000	/* nop */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x24520140	/* addiu       $s2, $v0, 0x140 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x24020005	/* addiu       $v0, $zero, 0x5 */
	.word	0xA262FFFF	/* sb          $v0, -0x1($s3) */
	.word	0x24020028	/* addiu       $v0, $zero, 0x28 */
	.word	0xA2620003	/* sb          $v0, 0x3($s3) */
	.word	0x8FAE0018	/* lw          $t6, 0x18($sp) */
	.word	0x02562823	/* subu        $a1, $s2, $s6 */
	.word	0xAE6E0000	/* sw          $t6, 0x0($s3) */
	.word	0x30A5FFFF	/* andi        $a1, $a1, 0xFFFF */
	.word	0x02562021	/* addu        $a0, $s2, $s6 */
	.word	0x00007012	/* mflo        $t6 */
	.word	0x000E12C3	/* sra         $v0, $t6, 11 */
	.word	0x00433021	/* addu        $a2, $v0, $v1 */
	.word	0x00D61823	/* subu        $v1, $a2, $s6 */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x00A31025	/* or          $v0, $a1, $v1 */
	.word	0xAE620004	/* sw          $v0, 0x4($s3) */
	.word	0x00D61021	/* addu        $v0, $a2, $s6 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3084FFFF	/* andi        $a0, $a0, 0xFFFF */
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
	.word	0x26F70001	/* addiu       $s7, $s7, 0x1 */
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
	.word	0x27DE0004	/* addiu       $fp, $fp, 0x4 */
	.word	0x26B50004	/* addiu       $s5, $s5, 0x4 */
	.word	0x26730018	/* addiu       $s3, $s3, 0x18 */
	.word	0x1440FFB7	/* bnez        $v0, . + 4 + (-0x49 << 2) */
	.word	0x26940018	/* addiu       $s4, $s4, 0x18 */
	.word	0x3C0E8007	/* lui         $t6, 0x8007 */
	.word	0x25CE54B4	/* addiu       $t6, $t6, 0x54B4 */
	.word	0x3C0C00FF	/* lui         $t4, 0xFF */
	.word	0x358CFFFF	/* ori         $t4, $t4, 0xFFFF */
	.word	0xAFAE0028	/* sw          $t6, 0x28($sp) */
	.word	0x240A0001	/* addiu       $t2, $zero, 0x1 */
	.word	0x241E000C	/* addiu       $fp, $zero, 0xC */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA554BC	/* lw          $a1, 0x54BC($a1) */
	.word	0x3C025555	/* lui         $v0, 0x5555 */
	.word	0x34425556	/* ori         $v0, $v0, 0x5556 */
	.word	0x00AA2821	/* addu        $a1, $a1, $t2 */
	.word	0x00A20018	/* mult        $a1, $v0 */
	.word	0x8FAE0028	/* lw          $t6, 0x28($sp) */
	.word	0x3C078007	/* lui         $a3, 0x8007 */
	.word	0x8CE75490	/* lw          $a3, 0x5490($a3) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x007E1821	/* addu        $v1, $v1, $fp */
	.word	0x3C04800B	/* lui         $a0, 0x800B */
	.word	0x8C6378AC	/* lw          $v1, 0x78AC($v1) */
	.word	0x009E2021	/* addu        $a0, $a0, $fp */
	.word	0x8C8478A8	/* lw          $a0, 0x78A8($a0) */
	.word	0x00031A00	/* sll         $v1, $v1, 8 */
	.word	0x00005810	/* mfhi        $t3 */
	.word	0x3C0951EB	/* lui         $t1, 0x51EB */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0x00E20018	/* mult        $a3, $v0 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x005E1021	/* addu        $v0, $v0, $fp */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
	.word	0x3529851F	/* ori         $t1, $t1, 0x851F */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x000A4080	/* sll         $t0, $t2, 2 */
	.word	0x00481021	/* addu        $v0, $v0, $t0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6354A0	/* lw          $v1, 0x54A0($v1) */
	.word	0x00003812	/* mflo        $a3 */
	.word	0x8C4254A4	/* lw          $v0, 0x54A4($v0) */
	.word	0x3C168007	/* lui         $s6, 0x8007 */
	.word	0x00E90018	/* mult        $a3, $t1 */
	.word	0x00629821	/* addu        $s3, $v1, $v0 */
	.word	0x00051FC3	/* sra         $v1, $a1, 31 */
	.word	0x01631823	/* subu        $v1, $t3, $v1 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00A22823	/* subu        $a1, $a1, $v0 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x244260A8	/* addiu       $v0, $v0, 0x60A8 */
	.word	0x00052AC0	/* sll         $a1, $a1, 11 */
	.word	0x00A2A821	/* addu        $s5, $a1, $v0 */
	.word	0x00073FC3	/* sra         $a3, $a3, 31 */
	.word	0x00004810	/* mfhi        $t1 */
	.word	0x00091143	/* sra         $v0, $t1, 5 */
	.word	0x02C8B021	/* addu        $s6, $s6, $t0 */
	.word	0x3C062A00	/* lui         $a2, 0x2A00 */
	.word	0x00862025	/* or          $a0, $a0, $a2 */
	.word	0x00471023	/* subu        $v0, $v0, $a3 */
	.word	0x8ED654C0	/* lw          $s6, 0x54C0($s6) */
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
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0x004E8821	/* addu        $s1, $v0, $t6 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x02602025	/* move        $a0, $s3 */
	.word	0x00007012	/* mflo        $t6 */
	.word	0x000E12C3	/* sra         $v0, $t6, 11 */
	.word	0x00000000	/* nop */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x24520140	/* addiu       $s2, $v0, 0x140 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x240E0005	/* addiu       $t6, $zero, 0x5 */
	.word	0xA20EFFFF	/* sb          $t6, -0x1($s0) */
	.word	0x240E0028	/* addiu       $t6, $zero, 0x28 */
	.word	0xA20E0003	/* sb          $t6, 0x3($s0) */
	.word	0x8FAE0018	/* lw          $t6, 0x18($sp) */
	.word	0x02562023	/* subu        $a0, $s2, $s6 */
	.word	0xAE0E0000	/* sw          $t6, 0x0($s0) */
	.word	0x3084FFFF	/* andi        $a0, $a0, 0xFFFF */
	.word	0x26F70001	/* addiu       $s7, $s7, 0x1 */
	.word	0x00007012	/* mflo        $t6 */
	.word	0x000E12C3	/* sra         $v0, $t6, 11 */
	.word	0x00433021	/* addu        $a2, $v0, $v1 */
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
	.word	0x26B50004	/* addiu       $s5, $s5, 0x4 */
	.word	0x26730008	/* addiu       $s3, $s3, 0x8 */
	.word	0x26100018	/* addiu       $s0, $s0, 0x18 */
	.word	0x1440FFC0	/* bnez        $v0, . + 4 + (-0x40 << 2) */
	.word	0x26940018	/* addiu       $s4, $s4, 0x18 */
	.word	0x8FAE0028	/* lw          $t6, 0x28($sp) */
	.word	0x254A0001	/* addiu       $t2, $t2, 0x1 */
	.word	0x2D420003	/* sltiu       $v0, $t2, 0x3 */
	.word	0x27DE000C	/* addiu       $fp, $fp, 0xC */
	.word	0x25CE0004	/* addiu       $t6, $t6, 0x4 */
	.word	0x1440FF7F	/* bnez        $v0, . + 4 + (-0x81 << 2) */
	.word	0xAFAE0028	/* sw          $t6, 0x28($sp) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0xADA30000	/* sw          $v1, 0x0($t5) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6352F4	/* lw          $v1, 0x52F4($v1) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425430	/* lw          $v0, 0x5430($v0) */
	.word	0x00031880	/* sll         $v1, $v1, 2 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42548C	/* lw          $v0, 0x548C($v0) */
	.word	0x8C630000	/* lw          $v1, 0x0($v1) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4254A0	/* lw          $v0, 0x54A0($v0) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x24420008	/* addiu       $v0, $v0, 0x8 */
	.word	0xAC2254A0	/* sw          $v0, 0x54A0($at) */
	.word	0x00001810	/* mfhi        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x1460000E	/* bnez        $v1, . + 4 + (0xE << 2) */
	.word	0x3C025555	/* lui         $v0, 0x5555 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C8454BC	/* lw          $a0, 0x54BC($a0) */
	.word	0x34425556	/* ori         $v0, $v0, 0x5556 */
	.word	0x24840002	/* addiu       $a0, $a0, 0x2 */
	.word	0x00820018	/* mult        $a0, $v0 */
	.word	0x00041FC3	/* sra         $v1, $a0, 31 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00007010	/* mfhi        $t6 */
	.word	0x01C31823	/* subu        $v1, $t6, $v1 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00822023	/* subu        $a0, $a0, $v0 */
	.word	0xAC2454BC	/* sw          $a0, 0x54BC($at) */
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
	.globl	func_8004457C
func_8004457C:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0x3C04800B	/* lui         $a0, 0x800B */
	.word	0x2484790C	/* addiu       $a0, $a0, 0x790C */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0x0C017D33	/* jal         func_8005F4CC */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x34028000	/* ori         $v0, $zero, 0x8000 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC2260A4	/* sw          $v0, 0x60A4($at) */
	.word	0x24020080	/* addiu       $v0, $zero, 0x80 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA0227910	/* sb          $v0, 0x7910($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA0227911	/* sb          $v0, 0x7911($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA0227912	/* sb          $v0, 0x7912($at) */
	.word	0x24020280	/* addiu       $v0, $zero, 0x280 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA4227918	/* sh          $v0, 0x7918($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x90427913	/* lbu         $v0, 0x7913($v0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA4207914	/* sh          $zero, 0x7914($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA4207916	/* sh          $zero, 0x7916($at) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x34420002	/* ori         $v0, $v0, 0x2 */
	.word	0x8C635434	/* lw          $v1, 0x5434($v1) */
	.word	0xA0227913	/* sb          $v0, 0x7913($at) */
	.word	0x10600005	/* beqz        $v1, . + 4 + (0x5 << 2) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x14620006	/* bne         $v1, $v0, . + 4 + (0x6 << 2) */
	.word	0x240201FF	/* addiu       $v0, $zero, 0x1FF */
	.word	0x08011184	/* j           func_80044610 */
	.word	0x00000000	/* nop */
	.word	0x240201E0	/* addiu       $v0, $zero, 0x1E0 */
	.globl	func_80044610
func_80044610:
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA422791A	/* sh          $v0, 0x791A($at) */
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0x00000000	/* nop */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0x10430007	/* beq         $v0, $v1, . + 4 + (0x7 << 2) */
	.word	0x24070100	/* addiu       $a3, $zero, 0x100 */
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0x00000000	/* nop */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x14430002	/* bne         $v0, $v1, . + 4 + (0x2 << 2) */
	.word	0x24070040	/* addiu       $a3, $zero, 0x40 */
	.word	0x24070100	/* addiu       $a3, $zero, 0x100 */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0x26107900	/* addiu       $s0, $s0, 0x7900 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0xAFA00010	/* sw          $zero, 0x10($sp) */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x0C01756F	/* jal         func_8005D5BC */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x0C017D8C	/* jal         func_8005F630 */
	.word	0x2485000C	/* addiu       $a1, $a0, 0xC */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	func_8004467C
func_8004467C:
	.word	0x27BDFFA0	/* addiu       $sp, $sp, -0x60 */
	.word	0xAFB70054	/* sw          $s7, 0x54($sp) */
	.word	0x0080B825	/* move        $s7, $a0 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0xAFB40048	/* sw          $s4, 0x48($sp) */
	.word	0x3C07FFFE	/* lui         $a3, 0xFFFE */
	.word	0x3C060001	/* lui         $a2, 0x1 */
	.word	0x3C058015	/* lui         $a1, 0x8015 */
	.word	0x24A5EAD0	/* addiu       $a1, $a1, -0x1530 */
	.word	0x34C6FFFE	/* ori         $a2, $a2, 0xFFFE */
	.word	0x34E70002	/* ori         $a3, $a3, 0x2 */
	.word	0x0000A025	/* move        $s4, $zero */
	.word	0x2484E2D0	/* addiu       $a0, $a0, -0x1D30 */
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
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6354D0	/* lw          $v1, 0x54D0($v1) */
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
	.word	0x080111DA	/* j           func_80044768 */
	.word	0xAFA20028	/* sw          $v0, 0x28($sp) */
	.word	0x8FA80028	/* lw          $t0, 0x28($sp) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2854D0	/* sw          $t0, 0x54D0($at) */
	.globl	func_80044768
func_80044768:
	.word	0x8FA80028	/* lw          $t0, 0x28($sp) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2854D0	/* sw          $t0, 0x54D0($at) */
	.word	0x25080004	/* addiu       $t0, $t0, 0x4 */
	.word	0x290200C9	/* slti        $v0, $t0, 0xC9 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0xAFA80028	/* sw          $t0, 0x28($sp) */
	.word	0x240800C8	/* addiu       $t0, $zero, 0xC8 */
	.word	0xAFA80028	/* sw          $t0, 0x28($sp) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x8CA578AC	/* lw          $a1, 0x78AC($a1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x3C04800B	/* lui         $a0, 0x800B */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C8478B0	/* lw          $a0, 0x78B0($a0) */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0xAC25AE2C	/* sw          $a1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278A8	/* lw          $v0, 0x78A8($v0) */
	.word	0x3C0800FF	/* lui         $t0, 0xFF */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3508FFFF	/* ori         $t0, $t0, 0xFFFF */
	.word	0x3C060001	/* lui         $a2, 0x1 */
	.word	0x3C168015	/* lui         $s6, 0x8015 */
	.word	0x26D6E2D0	/* addiu       $s6, $s6, -0x1D30 */
	.word	0x34C6E000	/* ori         $a2, $a2, 0xE000 */
	.word	0xAFA80030	/* sw          $t0, 0x30($sp) */
	.word	0x0000A025	/* move        $s4, $zero */
	.word	0x0000F025	/* move        $fp, $zero */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0x0066A821	/* addu        $s5, $v1, $a2 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC20AE34	/* sw          $zero, -0x51CC($at) */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0x26B30004	/* addiu       $s3, $s5, 0x4 */
	.word	0x00141880	/* sll         $v1, $s4, 2 */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x8C23EAD0	/* lw          $v1, -0x1530($at) */
	.word	0x8EC20000	/* lw          $v0, 0x0($s6) */
	.word	0x001490C0	/* sll         $s2, $s4, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x8FA80020	/* lw          $t0, 0x20($sp) */
	.word	0x00028A43	/* sra         $s1, $v0, 9 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0x02288821	/* addu        $s1, $s1, $t0 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x000882C3	/* sra         $s0, $t0, 11 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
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
	.word	0x00832021	/* addu        $a0, $a0, $v1 */
	.word	0x2483FFFC	/* addiu       $v1, $a0, -0x4 */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x00A31025	/* or          $v0, $a1, $v1 */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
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
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x00061243	/* sra         $v0, $a2, 9 */
	.word	0x8C8454CC	/* lw          $a0, 0x54CC($a0) */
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
	.word	0xAC24AE34	/* sw          $a0, -0x51CC($at) */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0x26D60004	/* addiu       $s6, $s6, 0x4 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE2C	/* lw          $a0, -0x51D4($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE30	/* lw          $v1, -0x51D0($v1) */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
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
	.word	0x1440FF8C	/* bnez        $v0, . + 4 + (-0x74 << 2) */
	.word	0x26B50018	/* addiu       $s5, $s5, 0x18 */
	.word	0x3C128007	/* lui         $s2, 0x8007 */
	.word	0x8E5254CC	/* lw          $s2, 0x54CC($s2) */
	.word	0x00000000	/* nop */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x00408025	/* move        $s0, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x00108100	/* sll         $s0, $s0, 4 */
	.word	0x00021100	/* sll         $v0, $v0, 4 */
	.word	0x000212C3	/* sra         $v0, $v0, 11 */
	.word	0x001082C3	/* sra         $s0, $s0, 11 */
	.word	0x26100140	/* addiu       $s0, $s0, 0x140 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3210FFFF	/* andi        $s0, $s0, 0xFFFF */
	.word	0x02028025	/* or          $s0, $s0, $v0 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x00408025	/* move        $s0, $v0 */
	.word	0x8FA80028	/* lw          $t0, 0x28($sp) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x01100018	/* mult        $t0, $s0 */
	.word	0x8C845310	/* lw          $a0, 0x5310($a0) */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x00041980	/* sll         $v1, $a0, 6 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x000318C0	/* sll         $v1, $v1, 3 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x00032080	/* sll         $a0, $v1, 2 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
	.word	0x00031980	/* sll         $v1, $v1, 6 */
	.word	0x00003812	/* mflo        $a3 */
	.word	0x8CA578B0	/* lw          $a1, 0x78B0($a1) */
	.word	0x00832021	/* addu        $a0, $a0, $v1 */
	.word	0x01020018	/* mult        $t0, $v0 */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C6378AC	/* lw          $v1, 0x78AC($v1) */
	.word	0x3C060001	/* lui         $a2, 0x1 */
	.word	0xAC25AE30	/* sw          $a1, -0x51D0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x34C69800	/* ori         $a2, $a2, 0x9800 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278A8	/* lw          $v0, 0x78A8($v0) */
	.word	0x0086B021	/* addu        $s6, $a0, $a2 */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84549C	/* lw          $a0, 0x549C($a0) */
	.word	0x00004812	/* mflo        $t1 */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x000912C3	/* sra         $v0, $t1, 11 */
	.word	0x00071AC3	/* sra         $v1, $a3, 11 */
	.word	0x24630140	/* addiu       $v1, $v1, 0x140 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0x00628025	/* or          $s0, $v1, $v0 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC20AE34	/* sw          $zero, -0x51CC($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE2C	/* lw          $v0, -0x51D4($v0) */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE28	/* lw          $a0, -0x51D8($a0) */
	.word	0x00021200	/* sll         $v0, $v0, 8 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE30	/* lw          $v1, -0x51D0($v1) */
	.word	0x8C4260A4	/* lw          $v0, 0x60A4($v0) */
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
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0xAE28FFEC	/* sw          $t0, -0x14($s1) */
	.word	0x8C6354CC	/* lw          $v1, 0x54CC($v1) */
	.word	0x001411C0	/* sll         $v0, $s4, 7 */
	.word	0x00629021	/* addu        $s2, $v1, $v0 */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x00408025	/* move        $s0, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x00108100	/* sll         $s0, $s0, 4 */
	.word	0x00021100	/* sll         $v0, $v0, 4 */
	.word	0x000212C3	/* sra         $v0, $v0, 11 */
	.word	0x001082C3	/* sra         $s0, $s0, 11 */
	.word	0x26100140	/* addiu       $s0, $s0, 0x140 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3210FFFF	/* andi        $s0, $s0, 0xFFFF */
	.word	0x02028025	/* or          $s0, $s0, $v0 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0xAE30FFFC	/* sw          $s0, -0x4($s1) */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x00408025	/* move        $s0, $v0 */
	.word	0x8FA80028	/* lw          $t0, 0x28($sp) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x01100018	/* mult        $t0, $s0 */
	.word	0x8C84549C	/* lw          $a0, 0x549C($a0) */
	.word	0xAE33FFF0	/* sw          $s3, -0x10($s1) */
	.word	0x02A03025	/* move        $a2, $s5 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00031AC3	/* sra         $v1, $v1, 11 */
	.word	0x24630140	/* addiu       $v1, $v1, 0x140 */
	.word	0x01020018	/* mult        $t0, $v0 */
	.word	0x3C023A00	/* lui         $v0, 0x3A00 */
	.word	0x02621025	/* or          $v0, $s3, $v0 */
	.word	0xAE22FFE8	/* sw          $v0, -0x18($s1) */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x000512C3	/* sra         $v0, $a1, 11 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00628025	/* or          $s0, $v1, $v0 */
	.word	0x06A10002	/* bgez        $s5, . + 4 + (0x2 << 2) */
	.word	0xAE300004	/* sw          $s0, 0x4($s1) */
	.word	0x26A6001F	/* addiu       $a2, $s5, 0x1F */
	.word	0x00061143	/* sra         $v0, $a2, 5 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE34	/* sw          $v0, -0x51CC($at) */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0x26940001	/* addiu       $s4, $s4, 0x1 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE2C	/* lw          $a0, -0x51D4($a0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE30	/* lw          $v0, -0x51D0($v0) */
	.word	0x8C63AE28	/* lw          $v1, -0x51D8($v1) */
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
	.word	0x1440FFA6	/* bnez        $v0, . + 4 + (-0x5A << 2) */
	.word	0xAEE70000	/* sw          $a3, 0x0($s7) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4260A4	/* lw          $v0, 0x60A4($v0) */
	.word	0x00000000	/* nop */
	.word	0x28422000	/* slti        $v0, $v0, 0x2000 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x08011340	/* j           func_80044D00 */
	.word	0x34848B28	/* ori         $a0, $a0, 0x8B28 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.globl	func_80044D00
func_80044D00:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4254CC	/* lw          $v0, 0x54CC($v0) */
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x24420032	/* addiu       $v0, $v0, 0x32 */
	.word	0xAC2254CC	/* sw          $v0, 0x54CC($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0060	/* addiu       $sp, $sp, 0x60 */
	.globl	func_80044DAC
func_80044DAC:
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42E2D0	/* lw          $v0, -0x1D30($v0) */
	.word	0x27BDFFC8	/* addiu       $sp, $sp, -0x38 */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0x00029183	/* sra         $s2, $v0, 6 */
	.word	0x02520018	/* mult        $s2, $s2 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42EAD0	/* lw          $v0, -0x1530($v0) */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x04610003	/* bgez        $v1, . + 4 + (0x3 << 2) */
	.word	0x286200C1	/* slti        $v0, $v1, 0xC1 */
	.word	0x0801139A	/* j           func_80044E68 */
	.word	0x00001825	/* move        $v1, $zero */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x24130001	/* addiu       $s3, $zero, 0x1 */
	.word	0x240300C0	/* addiu       $v1, $zero, 0xC0 */
	.globl	func_80044E68
func_80044E68:
	.word	0x24130001	/* addiu       $s3, $zero, 0x1 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x244278CC	/* addiu       $v0, $v0, 0x78CC */
	.word	0x0040B825	/* move        $s7, $v0 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x00032200	/* sll         $a0, $v1, 8 */
	.word	0x8EE30000	/* lw          $v1, 0x0($s7) */
	.word	0x8C4278D4	/* lw          $v0, 0x78D4($v0) */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x3C025000	/* lui         $v0, 0x5000 */
	.word	0x00622025	/* or          $a0, $v1, $v0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0x26430140	/* addiu       $v1, $s2, 0x140 */
	.word	0x00511021	/* addu        $v0, $v0, $s1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x3C1500FF	/* lui         $s5, 0xFF */
	.word	0x36B5FFFF	/* ori         $s5, $s5, 0xFFFF */
	.word	0x00628825	/* or          $s1, $v1, $v0 */
	.word	0x3C1EFF00	/* lui         $fp, 0xFF00 */
	.word	0x24140014	/* addiu       $s4, $zero, 0x14 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x00000000	/* nop */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x8C42E2D0	/* lw          $v0, -0x1D30($v0) */
	.word	0x00000000	/* nop */
	.word	0x00029183	/* sra         $s2, $v0, 6 */
	.word	0x02520018	/* mult        $s2, $s2 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x8C42EAD0	/* lw          $v0, -0x1530($v0) */
	.word	0x26430140	/* addiu       $v1, $s2, 0x140 */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x00028983	/* sra         $s1, $v0, 6 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x00511021	/* addu        $v0, $v0, $s1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x02310018	/* mult        $s1, $s1 */
	.word	0x00628825	/* or          $s1, $v1, $v0 */
	.word	0xAE110010	/* sw          $s1, 0x10($s0) */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00852021	/* addu        $a0, $a0, $a1 */
	.word	0x00000000	/* nop */
	.word	0x0C016683	/* jal         func_80059A0C */
	.word	0x00042300	/* sll         $a0, $a0, 12 */
	.word	0x00021303	/* sra         $v0, $v0, 12 */
	.word	0x24030100	/* addiu       $v1, $zero, 0x100 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021883	/* sra         $v1, $v0, 2 */
	.word	0x04610003	/* bgez        $v1, . + 4 + (0x3 << 2) */
	.word	0x286200C1	/* slti        $v0, $v1, 0xC1 */
	.word	0x080113F0	/* j           func_80044FC0 */
	.word	0x00001825	/* move        $v1, $zero */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240300C0	/* addiu       $v1, $zero, 0xC0 */
	.globl	func_80044FC0
func_80044FC0:
	.word	0x00032200	/* sll         $a0, $v1, 8 */
	.word	0x8EE30000	/* lw          $v1, 0x0($s7) */
	.word	0x8EE20008	/* lw          $v0, 0x8($s7) */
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
	.word	0x1440FFAB	/* bnez        $v0, . + 4 + (-0x55 << 2) */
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
	.globl	func_80045050
func_80045050:
	.word	0x27BDFFF0	/* addiu       $sp, $sp, -0x10 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425318	/* lw          $v0, 0x5318($v0) */
	.word	0xAFB20008	/* sw          $s2, 0x8($sp) */
	.word	0xAFB10004	/* sw          $s1, 0x4($sp) */
	.word	0x00806825	/* move        $t5, $a0 */
	.word	0x104000AB	/* beqz        $v0, . + 4 + (0xAB << 2) */
	.word	0xAFB00000	/* sw          $s0, 0x0($sp) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635320	/* lw          $v1, 0x5320($v1) */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x106000A5	/* beqz        $v1, . + 4 + (0xA5 << 2) */
	.word	0xAC225318	/* sw          $v0, 0x5318($at) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6352FC	/* lw          $v1, 0x52FC($v1) */
	.word	0x00000000	/* nop */
	.word	0x28620020	/* slti        $v0, $v1, 0x20 */
	.word	0x1440000E	/* bnez        $v0, . + 4 + (0xE << 2) */
	.word	0x00608025	/* move        $s0, $v1 */
	.word	0x28620040	/* slti        $v0, $v1, 0x40 */
	.word	0x1440000B	/* bnez        $v0, . + 4 + (0xB << 2) */
	.word	0x00038043	/* sra         $s0, $v1, 1 */
	.word	0x28620080	/* slti        $v0, $v1, 0x80 */
	.word	0x14400008	/* bnez        $v0, . + 4 + (0x8 << 2) */
	.word	0x00038083	/* sra         $s0, $v1, 2 */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x000380C3	/* sra         $s0, $v1, 3 */
	.word	0x28620200	/* slti        $v0, $v1, 0x200 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00038103	/* sra         $s0, $v1, 4 */
	.word	0x00038143	/* sra         $s0, $v1, 5 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C050002	/* lui         $a1, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34A58B00	/* ori         $a1, $a1, 0x8B00 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00452821	/* addu        $a1, $v0, $a1 */
	.word	0x8CA40000	/* lw          $a0, 0x0($a1) */
	.word	0x8DA30000	/* lw          $v1, 0x0($t5) */
	.word	0x3C0700FF	/* lui         $a3, 0xFF */
	.word	0x34E7FFFF	/* ori         $a3, $a3, 0xFFFF */
	.word	0x3C06FF00	/* lui         $a2, 0xFF00 */
	.word	0x3C0F8007	/* lui         $t7, 0x8007 */
	.word	0x00862024	/* and         $a0, $a0, $a2 */
	.word	0x00671824	/* and         $v1, $v1, $a3 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0x8DEF549C	/* lw          $t7, 0x549C($t7) */
	.word	0xACA40000	/* sw          $a0, 0x0($a1) */
	.word	0x8DA30000	/* lw          $v1, 0x0($t5) */
	.word	0x00A72824	/* and         $a1, $a1, $a3 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00651825	/* or          $v1, $v1, $a1 */
	.word	0x3C0C00FF	/* lui         $t4, 0xFF */
	.word	0x358CFFFF	/* ori         $t4, $t4, 0xFFFF */
	.word	0xADA30000	/* sw          $v1, 0x0($t5) */
	.word	0x0040C825	/* move        $t9, $v0 */
	.word	0x00009025	/* move        $s2, $zero */
	.word	0x3C18FF00	/* lui         $t8, 0xFF00 */
	.word	0x00007025	/* move        $t6, $zero */
	.word	0x24110010	/* addiu       $s1, $zero, 0x10 */
	.word	0x02110018	/* mult        $s0, $s1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x04410003	/* bgez        $v0, . + 4 + (0x3 << 2) */
	.word	0x000218C3	/* sra         $v1, $v0, 3 */
	.word	0x24420007	/* addiu       $v0, $v0, 0x7 */
	.word	0x000218C3	/* sra         $v1, $v0, 3 */
	.word	0x006F102A	/* slt         $v0, $v1, $t7 */
	.word	0x10400061	/* beqz        $v0, . + 4 + (0x61 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425314	/* lw          $v0, 0x5314($v0) */
	.word	0x00000000	/* nop */
	.word	0x04410004	/* bgez        $v0, . + 4 + (0x4 << 2) */
	.word	0x24640004	/* addiu       $a0, $v1, 0x4 */
	.word	0x2464FFFC	/* addiu       $a0, $v1, -0x4 */
	.word	0x0801146F	/* j           func_800451BC */
	.word	0x24630004	/* addiu       $v1, $v1, 0x4 */
	.word	0x2463FFFC	/* addiu       $v1, $v1, -0x4 */
	.globl	func_800451BC
func_800451BC:
	.word	0x3C020002	/* lui         $v0, 0x2 */
	.word	0x34428680	/* ori         $v0, $v0, 0x8680 */
	.word	0x01C21021	/* addu        $v0, $t6, $v0 */
	.word	0x03225821	/* addu        $t3, $t9, $v0 */
	.word	0x01E42821	/* addu        $a1, $t7, $a0 */
	.word	0x01E33021	/* addu        $a2, $t7, $v1 */
	.word	0xA5660022	/* sh          $a2, 0x22($t3) */
	.word	0xA566001A	/* sh          $a2, 0x1A($t3) */
	.word	0xA5650012	/* sh          $a1, 0x12($t3) */
	.word	0xA565000A	/* sh          $a1, 0xA($t3) */
	.word	0x00604825	/* move        $t1, $v1 */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x00781824	/* and         $v1, $v1, $t8 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x00804025	/* move        $t0, $a0 */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x016C1824	/* and         $v1, $t3, $t4 */
	.word	0x00581024	/* and         $v0, $v0, $t8 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x348486A4	/* ori         $a0, $a0, 0x86A4 */
	.word	0x01C42021	/* addu        $a0, $t6, $a0 */
	.word	0xADA20000	/* sw          $v0, 0x0($t5) */
	.word	0x03245821	/* addu        $t3, $t9, $a0 */
	.word	0xA5650012	/* sh          $a1, 0x12($t3) */
	.word	0xA565000A	/* sh          $a1, 0xA($t3) */
	.word	0xA5660022	/* sh          $a2, 0x22($t3) */
	.word	0xA566001A	/* sh          $a2, 0x1A($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00781824	/* and         $v1, $v1, $t8 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x016C1824	/* and         $v1, $t3, $t4 */
	.word	0x3C070002	/* lui         $a3, 0x2 */
	.word	0x00581024	/* and         $v0, $v0, $t8 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x34E788C0	/* ori         $a3, $a3, 0x88C0 */
	.word	0x01C73821	/* addu        $a3, $t6, $a3 */
	.word	0xADA20000	/* sw          $v0, 0x0($t5) */
	.word	0x03275821	/* addu        $t3, $t9, $a3 */
	.word	0x01E84023	/* subu        $t0, $t7, $t0 */
	.word	0x01E94823	/* subu        $t1, $t7, $t1 */
	.word	0xA5690022	/* sh          $t1, 0x22($t3) */
	.word	0xA569001A	/* sh          $t1, 0x1A($t3) */
	.word	0xA5680012	/* sh          $t0, 0x12($t3) */
	.word	0xA568000A	/* sh          $t0, 0xA($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00781824	/* and         $v1, $v1, $t8 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x016C1824	/* and         $v1, $t3, $t4 */
	.word	0x3C0A0002	/* lui         $t2, 0x2 */
	.word	0x00581024	/* and         $v0, $v0, $t8 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x354A88E4	/* ori         $t2, $t2, 0x88E4 */
	.word	0x01CA5021	/* addu        $t2, $t6, $t2 */
	.word	0xADA20000	/* sw          $v0, 0x0($t5) */
	.word	0x032A5821	/* addu        $t3, $t9, $t2 */
	.word	0xA5680012	/* sh          $t0, 0x12($t3) */
	.word	0xA568000A	/* sh          $t0, 0xA($t3) */
	.word	0xA5690022	/* sh          $t1, 0x22($t3) */
	.word	0xA569001A	/* sh          $t1, 0x1A($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00781824	/* and         $v1, $v1, $t8 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x8DA30000	/* lw          $v1, 0x0($t5) */
	.word	0x016C1024	/* and         $v0, $t3, $t4 */
	.word	0x00781824	/* and         $v1, $v1, $t8 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x26520001	/* addiu       $s2, $s2, 0x1 */
	.word	0x2A420008	/* slti        $v0, $s2, 0x8 */
	.word	0x25CE0048	/* addiu       $t6, $t6, 0x48 */
	.word	0x26310010	/* addiu       $s1, $s1, 0x10 */
	.word	0x1440FF96	/* bnez        $v0, . + 4 + (-0x6A << 2) */
	.word	0xADA30000	/* sw          $v1, 0x0($t5) */
	.word	0x8FB20008	/* lw          $s2, 0x8($sp) */
	.word	0x8FB10004	/* lw          $s1, 0x4($sp) */
	.word	0x8FB00000	/* lw          $s0, 0x0($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0010	/* addiu       $sp, $sp, 0x10 */
	.globl	func_8004532C
func_8004532C:
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4260A4	/* lw          $v0, 0x60A4($v0) */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x2463790C	/* addiu       $v1, $v1, 0x790C */
	.word	0x8C65FFF4	/* lw          $a1, -0xC($v1) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0xA0227910	/* sb          $v0, 0x7910($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA0227911	/* sb          $v0, 0x7911($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA0227912	/* sb          $v0, 0x7912($at) */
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
	.globl	func_80045398
func_80045398:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425490	/* lw          $v0, 0x5490($v0) */
	.word	0x8C6352FC	/* lw          $v1, 0x52FC($v1) */
	.word	0x3C078015	/* lui         $a3, 0x8015 */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x3C0251EB	/* lui         $v0, 0x51EB */
	.word	0x3442851F	/* ori         $v0, $v0, 0x851F */
	.word	0x3C058015	/* lui         $a1, 0x8015 */
	.word	0x24A5E2D0	/* addiu       $a1, $a1, -0x1D30 */
	.word	0x24E7EAD0	/* addiu       $a3, $a3, -0x1530 */
	.word	0x00004025	/* move        $t0, $zero */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x2442FAD0	/* addiu       $v0, $v0, -0x530 */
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
	.globl	func_80045448
func_80045448:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F0	/* lw          $v0, 0x52F0($v0) */
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8C635324	/* lw          $v1, 0x5324($v1) */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x2C620018	/* sltiu       $v0, $v1, 0x18 */
	.word	0x104002CC	/* beqz        $v0, . + 4 + (0x2CC << 2) */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C228930	/* lw          $v0, -0x76D0($at) */
	.word	0x00000000	/* nop */
	.word	0x00400008	/* jr          $v0 */
	.word	0x00000000	/* nop */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278A8	/* sw          $v0, 0x78A8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA55444	/* lw          $a1, 0x5444($a1) */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x8CC65448	/* lw          $a2, 0x5448($a2) */
	.word	0xAC25AE28	/* sw          $a1, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078007	/* lui         $a3, 0x8007 */
	.word	0x8CE7544C	/* lw          $a3, 0x544C($a3) */
	.word	0xAC26AE2C	/* sw          $a2, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC27AE30	/* sw          $a3, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278B4	/* sw          $v0, 0x78B4($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378B8	/* sw          $v1, 0x78B8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x080117EB	/* j           func_80045FAC */
	.word	0xAC2478BC	/* sw          $a0, 0x78BC($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE34	/* sw          $v0, -0x51CC($at) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C8452F8	/* lw          $a0, 0x52F8($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x00042202	/* srl         $a0, $a0, 8 */
	.word	0x8C63AE38	/* lw          $v1, -0x51C8($v1) */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x0801159E	/* j           func_80045678 */
	.word	0x2463FFE2	/* addiu       $v1, $v1, -0x1E */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE34	/* sw          $v0, -0x51CC($at) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C8452F8	/* lw          $a0, 0x52F8($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE38	/* lw          $v1, -0x51C8($v1) */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x00042202	/* srl         $a0, $a0, 8 */
	.word	0x2463FFEC	/* addiu       $v1, $v1, -0x14 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.globl	func_80045678
func_80045678:
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE38	/* sw          $v1, -0x51C8($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278A8	/* sw          $v0, 0x78A8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x080117EB	/* j           func_80045FAC */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278A8	/* sw          $v0, 0x78A8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA55444	/* lw          $a1, 0x5444($a1) */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x8CC65448	/* lw          $a2, 0x5448($a2) */
	.word	0xAC25AE28	/* sw          $a1, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078007	/* lui         $a3, 0x8007 */
	.word	0x8CE7544C	/* lw          $a3, 0x544C($a3) */
	.word	0xAC26AE2C	/* sw          $a2, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x080116BF	/* j           func_80045AFC */
	.word	0xAC27AE30	/* sw          $a3, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x24120014	/* addiu       $s2, $zero, 0x14 */
	.word	0x00008825	/* move        $s1, $zero */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0x00008025	/* move        $s0, $zero */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0x26310001	/* addiu       $s1, $s1, 0x1 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0xAC2278A8	/* sw          $v0, 0x78A8($at) */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00521021	/* addu        $v0, $v0, $s2 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.word	0x2A220006	/* slti        $v0, $s1, 0x6 */
	.word	0x1440FFE8	/* bnez        $v0, . + 4 + (-0x18 << 2) */
	.word	0x2610000C	/* addiu       $s0, $s0, 0xC */
	.word	0x080117EB	/* j           func_80045FAC */
	.word	0x00000000	/* nop */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x24120014	/* addiu       $s2, $zero, 0x14 */
	.word	0x00008825	/* move        $s1, $zero */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0x00008025	/* move        $s0, $zero */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0x26310001	/* addiu       $s1, $s1, 0x1 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0xAC2278A8	/* sw          $v0, 0x78A8($at) */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00521021	/* addu        $v0, $v0, $s2 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.word	0x2A220006	/* slti        $v0, $s1, 0x6 */
	.word	0x1440FFE8	/* bnez        $v0, . + 4 + (-0x18 << 2) */
	.word	0x2610000C	/* addiu       $s0, $s0, 0xC */
	.word	0x080117EB	/* j           func_80045FAC */
	.word	0x00000000	/* nop */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x2412000A	/* addiu       $s2, $zero, 0xA */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0x00008825	/* move        $s1, $zero */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C8452F8	/* lw          $a0, 0x52F8($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x00042202	/* srl         $a0, $a0, 8 */
	.word	0x8C63AE38	/* lw          $v1, -0x51C8($v1) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x2463FFEC	/* addiu       $v1, $v1, -0x14 */
	.word	0xAC23AE38	/* sw          $v1, -0x51C8($at) */
	.word	0x00008025	/* move        $s0, $zero */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0x26310001	/* addiu       $s1, $s1, 0x1 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0xAC2278A8	/* sw          $v0, 0x78A8($at) */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00521021	/* addu        $v0, $v0, $s2 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.word	0x2A220003	/* slti        $v0, $s1, 0x3 */
	.word	0x1440FFE8	/* bnez        $v0, . + 4 + (-0x18 << 2) */
	.word	0x2610000C	/* addiu       $s0, $s0, 0xC */
	.word	0x080117EB	/* j           func_80045FAC */
	.word	0x00000000	/* nop */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0x24A578A8	/* addiu       $a1, $a1, 0x78A8 */
	.word	0x24420014	/* addiu       $v0, $v0, 0x14 */
	.word	0xACA20000	/* sw          $v0, 0x0($a1) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x24630014	/* addiu       $v1, $v1, 0x14 */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x24840014	/* addiu       $a0, $a0, 0x14 */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x28420100	/* slti        $v0, $v0, 0x100 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0xACA20000	/* sw          $v0, 0x0($a1) */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x28820100	/* slti        $v0, $a0, 0x100 */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC2278AC	/* sw          $v0, 0x78AC($at) */
	.word	0x28820100	/* slti        $v0, $a0, 0x100 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC2278B0	/* sw          $v0, 0x78B0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425444	/* lw          $v0, 0x5444($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C635448	/* lw          $v1, 0x5448($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84544C	/* lw          $a0, 0x544C($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.globl	func_80045AFC
func_80045AFC:
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0x00000000	/* nop */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x24420014	/* addiu       $v0, $v0, 0x14 */
	.word	0xAC2278B4	/* sw          $v0, 0x78B4($at) */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x24630014	/* addiu       $v1, $v1, 0x14 */
	.word	0xAC2378B8	/* sw          $v1, 0x78B8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x24840014	/* addiu       $a0, $a0, 0x14 */
	.word	0xAC2478BC	/* sw          $a0, 0x78BC($at) */
	.word	0x28420100	/* slti        $v0, $v0, 0x100 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC2278B4	/* sw          $v0, 0x78B4($at) */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x28820100	/* slti        $v0, $a0, 0x100 */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC2278B8	/* sw          $v0, 0x78B8($at) */
	.word	0x28820100	/* slti        $v0, $a0, 0x100 */
	.word	0x14400104	/* bnez        $v0, . + 4 + (0x104 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x080117EB	/* j           func_80045FAC */
	.word	0xAC2278BC	/* sw          $v0, 0x78BC($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278A8	/* sw          $v0, 0x78A8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA55450	/* lw          $a1, 0x5450($a1) */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x8CC65454	/* lw          $a2, 0x5454($a2) */
	.word	0xAC25AE28	/* sw          $a1, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078007	/* lui         $a3, 0x8007 */
	.word	0x8CE75458	/* lw          $a3, 0x5458($a3) */
	.word	0xAC26AE2C	/* sw          $a2, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC27AE30	/* sw          $a3, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278C0	/* sw          $v0, 0x78C0($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378C4	/* sw          $v1, 0x78C4($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x080117EB	/* j           func_80045FAC */
	.word	0xAC2478C8	/* sw          $a0, 0x78C8($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278A8	/* sw          $v0, 0x78A8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA5545C	/* lw          $a1, 0x545C($a1) */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x8CC65460	/* lw          $a2, 0x5460($a2) */
	.word	0xAC25AE28	/* sw          $a1, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078007	/* lui         $a3, 0x8007 */
	.word	0x8CE75464	/* lw          $a3, 0x5464($a3) */
	.word	0xAC26AE2C	/* sw          $a2, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0801176B	/* j           func_80045DAC */
	.word	0xAC27AE30	/* sw          $a3, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42545C	/* lw          $v0, 0x545C($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C635460	/* lw          $v1, 0x5460($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845464	/* lw          $a0, 0x5464($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.globl	func_80045DAC
func_80045DAC:
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0x00000000	/* nop */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278CC	/* sw          $v0, 0x78CC($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378D0	/* sw          $v1, 0x78D0($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x080117EB	/* j           func_80045FAC */
	.word	0xAC2478D4	/* sw          $a0, 0x78D4($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425480	/* lw          $v0, 0x5480($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C635484	/* lw          $v1, 0x5484($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845488	/* lw          $a0, 0x5488($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278F0	/* sw          $v0, 0x78F0($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378F4	/* sw          $v1, 0x78F4($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA55468	/* lw          $a1, 0x5468($a1) */
	.word	0xAC2478F8	/* sw          $a0, 0x78F8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x8CC6546C	/* lw          $a2, 0x546C($a2) */
	.word	0xAC25AE28	/* sw          $a1, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078007	/* lui         $a3, 0x8007 */
	.word	0x8CE75470	/* lw          $a3, 0x5470($a3) */
	.word	0xAC26AE2C	/* sw          $a2, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC27AE30	/* sw          $a3, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x24420400	/* addiu       $v0, $v0, 0x400 */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278D8	/* sw          $v0, 0x78D8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378DC	/* sw          $v1, 0x78DC($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA55474	/* lw          $a1, 0x5474($a1) */
	.word	0xAC2478E0	/* sw          $a0, 0x78E0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x8CC65478	/* lw          $a2, 0x5478($a2) */
	.word	0xAC25AE28	/* sw          $a1, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078007	/* lui         $a3, 0x8007 */
	.word	0x8CE7547C	/* lw          $a3, 0x547C($a3) */
	.word	0xAC26AE2C	/* sw          $a2, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC27AE30	/* sw          $a3, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x24420400	/* addiu       $v0, $v0, 0x400 */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278E4	/* sw          $v0, 0x78E4($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378E8	/* sw          $v1, 0x78E8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC2478EC	/* sw          $a0, 0x78EC($at) */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	func_80045FC4
func_80045FC4:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x27BDFFC0	/* addiu       $sp, $sp, -0x40 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0xAFB60030	/* sw          $s6, 0x30($sp) */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x0080B025	/* move        $s6, $a0 */
	.word	0x3C040001	/* lui         $a0, 0x1 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34849800	/* ori         $a0, $a0, 0x9800 */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFBE0038	/* sw          $fp, 0x38($sp) */
	.word	0xAFB70034	/* sw          $s7, 0x34($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0064A021	/* addu        $s4, $v1, $a0 */
	.word	0x3C178015	/* lui         $s7, 0x8015 */
	.word	0x3C1E00FF	/* lui         $fp, 0xFF */
	.word	0x3C12800B	/* lui         $s2, 0x800B */
	.word	0xAFB5002C	/* sw          $s5, 0x2C($sp) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x26900020	/* addiu       $s0, $s4, 0x20 */
	.word	0x0000A825	/* move        $s5, $zero */
	.word	0x265278A8	/* addiu       $s2, $s2, 0x78A8 */
	.word	0x37DEFFFF	/* ori         $fp, $fp, 0xFFFF */
	.word	0x26F7E2D0	/* addiu       $s7, $s7, -0x1D30 */
	.word	0xAFBF003C	/* sw          $ra, 0x3C($sp) */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0x3C08FF00	/* lui         $t0, 0xFF00 */
	.word	0x8EE20000	/* lw          $v0, 0x0($s7) */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00028983	/* sra         $s1, $v0, 6 */
	.word	0x02310018	/* mult        $s1, $s1 */
	.word	0x00151080	/* sll         $v0, $s5, 2 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C22EAD0	/* lw          $v0, -0x1530($at) */
	.word	0xAFA80010	/* sw          $t0, 0x10($sp) */
	.word	0x00029983	/* sra         $s3, $v0, 6 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x02730018	/* mult        $s3, $s3 */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C016683	/* jal         func_80059A0C */
	.word	0x00652021	/* addu        $a0, $v1, $a1 */
	.word	0x8FA80010	/* lw          $t0, 0x10($sp) */
	.word	0x00023283	/* sra         $a2, $v0, 10 */
	.word	0x14C00002	/* bnez        $a2, . + 4 + (0x2 << 2) */
	.word	0x24020008	/* addiu       $v0, $zero, 0x8 */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0xA202FFE3	/* sb          $v0, -0x1D($s0) */
	.word	0x24020038	/* addiu       $v0, $zero, 0x38 */
	.word	0xA202FFE7	/* sb          $v0, -0x19($s0) */
	.word	0x8E440004	/* lw          $a0, 0x4($s2) */
	.word	0x8E430008	/* lw          $v1, 0x8($s2) */
	.word	0x8E420000	/* lw          $v0, 0x0($s2) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x3C033A00	/* lui         $v1, 0x3A00 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAE02FFE4	/* sw          $v0, -0x1C($s0) */
	.word	0x8E440010	/* lw          $a0, 0x10($s2) */
	.word	0x8E420014	/* lw          $v0, 0x14($s2) */
	.word	0x8E43000C	/* lw          $v1, 0xC($s2) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE03FFEC	/* sw          $v1, -0x14($s0) */
	.word	0x8E440004	/* lw          $a0, 0x4($s2) */
	.word	0x8E420008	/* lw          $v0, 0x8($s2) */
	.word	0x8E430000	/* lw          $v1, 0x0($s2) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE03FFF4	/* sw          $v1, -0xC($s0) */
	.word	0x8E440010	/* lw          $a0, 0x10($s2) */
	.word	0x8E420014	/* lw          $v0, 0x14($s2) */
	.word	0x8E43000C	/* lw          $v1, 0xC($s2) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE03FFFC	/* sw          $v1, -0x4($s0) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84549C	/* lw          $a0, 0x549C($a0) */
	.word	0x24C5FEC0	/* addiu       $a1, $a2, -0x140 */
	.word	0x00932021	/* addu        $a0, $a0, $s3 */
	.word	0x00861823	/* subu        $v1, $a0, $a2 */
	.word	0x02252823	/* subu        $a1, $s1, $a1 */
	.word	0x30A5FFFF	/* andi        $a1, $a1, 0xFFFF */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x00A31025	/* or          $v0, $a1, $v1 */
	.word	0xAE02FFE8	/* sw          $v0, -0x18($s0) */
	.word	0x24C20140	/* addiu       $v0, $a2, 0x140 */
	.word	0x02221021	/* addu        $v0, $s1, $v0 */
	.word	0x00862021	/* addu        $a0, $a0, $a2 */
	.word	0x00042400	/* sll         $a0, $a0, 16 */
	.word	0x3042FFFF	/* andi        $v0, $v0, 0xFFFF */
	.word	0x00431825	/* or          $v1, $v0, $v1 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0x00A42825	/* or          $a1, $a1, $a0 */
	.word	0xAE05FFF8	/* sw          $a1, -0x8($s0) */
	.word	0xAE020000	/* sw          $v0, 0x0($s0) */
	.word	0xAE03FFF0	/* sw          $v1, -0x10($s0) */
	.word	0x8EC20000	/* lw          $v0, 0x0($s6) */
	.word	0x8E830000	/* lw          $v1, 0x0($s4) */
	.word	0x005E1024	/* and         $v0, $v0, $fp */
	.word	0x00681824	/* and         $v1, $v1, $t0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE830000	/* sw          $v1, 0x0($s4) */
	.word	0x8EC70000	/* lw          $a3, 0x0($s6) */
	.word	0x029E1024	/* and         $v0, $s4, $fp */
	.word	0x00E83824	/* and         $a3, $a3, $t0 */
	.word	0x00E23825	/* or          $a3, $a3, $v0 */
	.word	0x26B50001	/* addiu       $s5, $s5, 0x1 */
	.word	0x2AA20200	/* slti        $v0, $s5, 0x200 */
	.word	0x26940024	/* addiu       $s4, $s4, 0x24 */
	.word	0x26F70004	/* addiu       $s7, $s7, 0x4 */
	.word	0x26100024	/* addiu       $s0, $s0, 0x24 */
	.word	0x1440FF9F	/* bnez        $v0, . + 4 + (-0x61 << 2) */
	.word	0xAEC70000	/* sw          $a3, 0x0($s6) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.globl	func_8004627C
func_8004627C:
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42E2D0	/* lw          $v0, -0x1D30($v0) */
	.word	0x27BDFF98	/* addiu       $sp, $sp, -0x68 */
	.word	0xAFB20048	/* sw          $s2, 0x48($sp) */
	.word	0xAFB60058	/* sw          $s6, 0x58($sp) */
	.word	0x00029183	/* sra         $s2, $v0, 6 */
	.word	0x2A42FEDE	/* slti        $v0, $s2, -0x122 */
	.word	0x0080B025	/* move        $s6, $a0 */
	.word	0xAFBF0064	/* sw          $ra, 0x64($sp) */
	.word	0xAFBE0060	/* sw          $fp, 0x60($sp) */
	.word	0xAFB7005C	/* sw          $s7, 0x5C($sp) */
	.word	0xAFB50054	/* sw          $s5, 0x54($sp) */
	.word	0xAFB40050	/* sw          $s4, 0x50($sp) */
	.word	0xAFB3004C	/* sw          $s3, 0x4C($sp) */
	.word	0xAFB10044	/* sw          $s1, 0x44($sp) */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0xAFB00040	/* sw          $s0, 0x40($sp) */
	.word	0x080118B6	/* j           func_800462D8 */
	.word	0x2412FEDE	/* addiu       $s2, $zero, -0x122 */
	.word	0x2A420123	/* slti        $v0, $s2, 0x123 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24120122	/* addiu       $s2, $zero, 0x122 */
	.globl	func_800462D8
func_800462D8:
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42EAD0	/* lw          $v0, -0x1530($v0) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84549C	/* lw          $a0, 0x549C($a0) */
	.word	0x00028983	/* sra         $s1, $v0, 6 */
	.word	0x2402001E	/* addiu       $v0, $zero, 0x1E */
	.word	0x00441823	/* subu        $v1, $v0, $a0 */
	.word	0x0223102A	/* slt         $v0, $s1, $v1 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2483FFE2	/* addiu       $v1, $a0, -0x1E */
	.word	0x0071102A	/* slt         $v0, $v1, $s1 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x24070001	/* addiu       $a3, $zero, 0x1 */
	.word	0x00608825	/* move        $s1, $v1 */
	.word	0x24070001	/* addiu       $a3, $zero, 0x1 */
	.word	0x02520018	/* mult        $s2, $s2 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0x26430140	/* addiu       $v1, $s2, 0x140 */
	.word	0x00511021	/* addu        $v0, $v0, $s1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x0062B825	/* or          $s7, $v1, $v0 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x8CA578AC	/* lw          $a1, 0x78AC($a1) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x8C6378A8	/* lw          $v1, 0x78A8($v1) */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
	.word	0x02310018	/* mult        $s1, $s1 */
	.word	0x00052A00	/* sll         $a1, $a1, 8 */
	.word	0x00651825	/* or          $v1, $v1, $a1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x3C023200	/* lui         $v0, 0x3200 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAFA30028	/* sw          $v1, 0x28($sp) */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x8CA578B8	/* lw          $a1, 0x78B8($a1) */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278BC	/* lw          $v0, 0x78BC($v0) */
	.word	0x8C6378B4	/* lw          $v1, 0x78B4($v1) */
	.word	0xAFA70010	/* sw          $a3, 0x10($sp) */
	.word	0x00052A00	/* sll         $a1, $a1, 8 */
	.word	0x3C0700FF	/* lui         $a3, 0xFF */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00651825	/* or          $v1, $v1, $a1 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x34E7FFFF	/* ori         $a3, $a3, 0xFFFF */
	.word	0xAFA70038	/* sw          $a3, 0x38($sp) */
	.word	0xAFA30030	/* sw          $v1, 0x30($sp) */
	.word	0x241E001C	/* addiu       $fp, $zero, 0x1C */
	.word	0x24150004	/* addiu       $s5, $zero, 0x4 */
	.word	0xAFA00018	/* sw          $zero, 0x18($sp) */
	.word	0x0C016683	/* jal         func_80059A0C */
	.word	0x00862021	/* addu        $a0, $a0, $a2 */
	.word	0x00021183	/* sra         $v0, $v0, 6 */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x02402825	/* move        $a1, $s2 */
	.word	0x0C016A80	/* jal         func_8005AA00 */
	.word	0xAFA20020	/* sw          $v0, 0x20($sp) */
	.word	0x00029B03	/* sra         $s3, $v0, 12 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x00551021	/* addu        $v0, $v0, $s5 */
	.word	0x8C42E2D0	/* lw          $v0, -0x1D30($v0) */
	.word	0x00000000	/* nop */
	.word	0x00029183	/* sra         $s2, $v0, 6 */
	.word	0x2A42FEDE	/* slti        $v0, $s2, -0x122 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x2A420123	/* slti        $v0, $s2, 0x123 */
	.word	0x08011905	/* j           func_80046414 */
	.word	0x2412FEDE	/* addiu       $s2, $zero, -0x122 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24120122	/* addiu       $s2, $zero, 0x122 */
	.globl	func_80046414
func_80046414:
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x00551021	/* addu        $v0, $v0, $s5 */
	.word	0x8C42EAD0	/* lw          $v0, -0x1530($v0) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84549C	/* lw          $a0, 0x549C($a0) */
	.word	0x00028983	/* sra         $s1, $v0, 6 */
	.word	0x2402001E	/* addiu       $v0, $zero, 0x1E */
	.word	0x00441823	/* subu        $v1, $v0, $a0 */
	.word	0x0223102A	/* slt         $v0, $s1, $v1 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2483FFE2	/* addiu       $v1, $a0, -0x1E */
	.word	0x0071102A	/* slt         $v0, $v1, $s1 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x02520018	/* mult        $s2, $s2 */
	.word	0x00608825	/* move        $s1, $v1 */
	.word	0x02520018	/* mult        $s2, $s2 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x02310018	/* mult        $s1, $s1 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C016683	/* jal         func_80059A0C */
	.word	0x00432021	/* addu        $a0, $v0, $v1 */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x02402825	/* move        $a1, $s2 */
	.word	0x0C016A80	/* jal         func_8005AA00 */
	.word	0x0002A183	/* sra         $s4, $v0, 6 */
	.word	0x00028303	/* sra         $s0, $v0, 12 */
	.word	0x0270102A	/* slt         $v0, $s3, $s0 */
	.word	0x10400008	/* beqz        $v0, . + 4 + (0x8 << 2) */
	.word	0x26620800	/* addiu       $v0, $s3, 0x800 */
	.word	0x0050102A	/* slt         $v0, $v0, $s0 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x02701023	/* subu        $v0, $s3, $s0 */
	.word	0x08011935	/* j           func_800464D4 */
	.word	0x24501000	/* addiu       $s0, $v0, 0x1000 */
	.word	0x08011935	/* j           func_800464D4 */
	.word	0x02138023	/* subu        $s0, $s0, $s3 */
	.word	0x26020800	/* addiu       $v0, $s0, 0x800 */
	.word	0x0053102A	/* slt         $v0, $v0, $s3 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x02131023	/* subu        $v0, $s0, $s3 */
	.word	0x08011935	/* j           func_800464D4 */
	.word	0x24501000	/* addiu       $s0, $v0, 0x1000 */
	.word	0x02708023	/* subu        $s0, $s3, $s0 */
	.globl	func_800464D4
func_800464D4:
	.word	0x0C0165C8	/* jal         func_80059720 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x8FA70020	/* lw          $a3, 0x20($sp) */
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
	.word	0x8FA70018	/* lw          $a3, 0x18($sp) */
	.word	0x00000000	/* nop */
	.word	0x00E23821	/* addu        $a3, $a3, $v0 */
	.word	0x3C021117	/* lui         $v0, 0x1117 */
	.word	0x0047102A	/* slt         $v0, $v0, $a3 */
	.word	0x14400040	/* bnez        $v0, . + 4 + (0x40 << 2) */
	.word	0xAFA70018	/* sw          $a3, 0x18($sp) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x3C050001	/* lui         $a1, 0x1 */
	.word	0x34A56000	/* ori         $a1, $a1, 0x6000 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x03C52821	/* addu        $a1, $fp, $a1 */
	.word	0x00852021	/* addu        $a0, $a0, $a1 */
	.word	0x24020006	/* addiu       $v0, $zero, 0x6 */
	.word	0xAFB40020	/* sw          $s4, 0x20($sp) */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020032	/* addiu       $v0, $zero, 0x32 */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA5549C	/* lw          $a1, 0x549C($a1) */
	.word	0xAC970010	/* sw          $s7, 0x10($a0) */
	.word	0x8FA70028	/* lw          $a3, 0x28($sp) */
	.word	0x00B11021	/* addu        $v0, $a1, $s1 */
	.word	0xAC870004	/* sw          $a3, 0x4($a0) */
	.word	0x8FA70030	/* lw          $a3, 0x30($sp) */
	.word	0x26430140	/* addiu       $v1, $s2, 0x140 */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00052C00	/* sll         $a1, $a1, 16 */
	.word	0x8C860000	/* lw          $a2, 0x0($a0) */
	.word	0x34A50140	/* ori         $a1, $a1, 0x140 */
	.word	0x0062B825	/* or          $s7, $v1, $v0 */
	.word	0xAC870014	/* sw          $a3, 0x14($a0) */
	.word	0xAC87000C	/* sw          $a3, 0xC($a0) */
	.word	0x3C07FF00	/* lui         $a3, 0xFF00 */
	.word	0xAC970018	/* sw          $s7, 0x18($a0) */
	.word	0xAC850008	/* sw          $a1, 0x8($a0) */
	.word	0x00C73024	/* and         $a2, $a2, $a3 */
	.word	0x8FA70038	/* lw          $a3, 0x38($sp) */
	.word	0x8EC20000	/* lw          $v0, 0x0($s6) */
	.word	0x27DE001C	/* addiu       $fp, $fp, 0x1C */
	.word	0x00471024	/* and         $v0, $v0, $a3 */
	.word	0x00C23025	/* or          $a2, $a2, $v0 */
	.word	0xAC860000	/* sw          $a2, 0x0($a0) */
	.word	0x8FA70010	/* lw          $a3, 0x10($sp) */
	.word	0x8EC20000	/* lw          $v0, 0x0($s6) */
	.word	0x24E70001	/* addiu       $a3, $a3, 0x1 */
	.word	0xAFA70010	/* sw          $a3, 0x10($sp) */
	.word	0x3C07FF00	/* lui         $a3, 0xFF00 */
	.word	0x00471024	/* and         $v0, $v0, $a3 */
	.word	0x8FA70038	/* lw          $a3, 0x38($sp) */
	.word	0x02009825	/* move        $s3, $s0 */
	.word	0x00872024	/* and         $a0, $a0, $a3 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0xAEC20000	/* sw          $v0, 0x0($s6) */
	.word	0x8FA70010	/* lw          $a3, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x28E200AA	/* slti        $v0, $a3, 0xAA */
	.word	0x1440FF6F	/* bnez        $v0, . + 4 + (-0x91 << 2) */
	.word	0x26B50004	/* addiu       $s5, $s5, 0x4 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B10	/* ori         $a0, $a0, 0x8B10 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8EC30000	/* lw          $v1, 0x0($s6) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00852024	/* and         $a0, $a0, $a1 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8EC30000	/* lw          $v1, 0x0($s6) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAEC30000	/* sw          $v1, 0x0($s6) */
	.word	0x8FBF0064	/* lw          $ra, 0x64($sp) */
	.word	0x8FB00040	/* lw          $s0, 0x40($sp) */
	.word	0x8FB10044	/* lw          $s1, 0x44($sp) */
	.word	0x8FB20048	/* lw          $s2, 0x48($sp) */
	.word	0x8FB3004C	/* lw          $s3, 0x4C($sp) */
	.word	0x8FB40050	/* lw          $s4, 0x50($sp) */
	.word	0x8FB50054	/* lw          $s5, 0x54($sp) */
	.word	0x8FB60058	/* lw          $s6, 0x58($sp) */
	.word	0x8FB7005C	/* lw          $s7, 0x5C($sp) */
	.word	0x8FBE0060	/* lw          $fp, 0x60($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0068	/* addiu       $sp, $sp, 0x68 */
	.globl	func_800466CC
func_800466CC:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x27BDFFF0	/* addiu       $sp, $sp, -0x10 */
	.word	0x8C425498	/* lw          $v0, 0x5498($v0) */
	.word	0xAFB1000C	/* sw          $s1, 0xC($sp) */
	.word	0x00805825	/* move        $t3, $a0 */
	.word	0x00006025	/* move        $t4, $zero */
	.word	0x18400089	/* blez        $v0, . + 4 + (0x89 << 2) */
	.word	0xAFB00008	/* sw          $s0, 0x8($sp) */
	.word	0x3C18800B	/* lui         $t8, 0x800B */
	.word	0x3C0A00FF	/* lui         $t2, 0xFF */
	.word	0x3C0E8015	/* lui         $t6, 0x8015 */
	.word	0x25CEE2D0	/* addiu       $t6, $t6, -0x1D30 */
	.word	0x354AFFFF	/* ori         $t2, $t2, 0xFFFF */
	.word	0x271878B4	/* addiu       $t8, $t8, 0x78B4 */
	.word	0x24110004	/* addiu       $s1, $zero, 0x4 */
	.word	0x24100050	/* addiu       $s0, $zero, 0x50 */
	.word	0x241900FF	/* addiu       $t9, $zero, 0xFF */
	.word	0x3C0FFF00	/* lui         $t7, 0xFF00 */
	.word	0x00006825	/* move        $t5, $zero */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x2442EAD0	/* addiu       $v0, $v0, -0x1530 */
	.word	0x000C4080	/* sll         $t0, $t4, 2 */
	.word	0x01024021	/* addu        $t0, $t0, $v0 */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x8DC70000	/* lw          $a3, 0x0($t6) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x00E23821	/* addu        $a3, $a3, $v0 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA5530C	/* lw          $a1, 0x530C($a1) */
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
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635498	/* lw          $v1, 0x5498($v1) */
	.word	0x00CA3024	/* and         $a2, $a2, $t2 */
	.word	0x004F1024	/* and         $v0, $v0, $t7 */
	.word	0x00461025	/* or          $v0, $v0, $a2 */
	.word	0x0183182A	/* slt         $v1, $t4, $v1 */
	.word	0x1460FF84	/* bnez        $v1, . + 4 + (-0x7C << 2) */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00852024	/* and         $a0, $a0, $a1 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x8FB00008	/* lw          $s0, 0x8($sp) */
	.word	0x8FB1000C	/* lw          $s1, 0xC($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0010	/* addiu       $sp, $sp, 0x10 */
	.globl	func_80046990
func_80046990:
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x8CC65498	/* lw          $a2, 0x5498($a2) */
	.word	0x27BDFFF0	/* addiu       $sp, $sp, -0x10 */
	.word	0x00805825	/* move        $t3, $a0 */
	.word	0x00006825	/* move        $t5, $zero */
	.word	0x18C00013	/* blez        $a2, . + 4 + (0x13 << 2) */
	.word	0x00005025	/* move        $t2, $zero */
	.word	0x3C058015	/* lui         $a1, 0x8015 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x2484E2D0	/* addiu       $a0, $a0, -0x1D30 */
	.word	0x24A5EAD0	/* addiu       $a1, $a1, -0x1530 */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x24A50004	/* addiu       $a1, $a1, 0x4 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x254A0001	/* addiu       $t2, $t2, 0x1 */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x04610002	/* bgez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x00031823	/* negu        $v1, $v1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x01A26821	/* addu        $t5, $t5, $v0 */
	.word	0x0146102A	/* slt         $v0, $t2, $a2 */
	.word	0x1440FFF3	/* bnez        $v0, . + 4 + (-0xD << 2) */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425498	/* lw          $v0, 0x5498($v0) */
	.word	0x000D6B83	/* sra         $t5, $t5, 14 */
	.word	0x184000D8	/* blez        $v0, . + 4 + (0xD8 << 2) */
	.word	0x00005025	/* move        $t2, $zero */
	.word	0x3C0E800B	/* lui         $t6, 0x800B */
	.word	0x3C0900FF	/* lui         $t1, 0xFF */
	.word	0x3529FFFF	/* ori         $t1, $t1, 0xFFFF */
	.word	0x25CE78B4	/* addiu       $t6, $t6, 0x78B4 */
	.word	0x24190004	/* addiu       $t9, $zero, 0x4 */
	.word	0x24180050	/* addiu       $t8, $zero, 0x50 */
	.word	0x3C0CFF00	/* lui         $t4, 0xFF00 */
	.word	0x00007825	/* move        $t7, $zero */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x00000000	/* nop */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x000A1880	/* sll         $v1, $t2, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0xA0F80007	/* sb          $t8, 0x7($a3) */
	.word	0xA0F90003	/* sb          $t9, 0x3($a3) */
	.word	0x8C42E2D0	/* lw          $v0, -0x1D30($v0) */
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
	.word	0xA4CA0012	/* sh          $t2, 0x12($a2) */
	.word	0xA4CA000A	/* sh          $t2, 0xA($a2) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0C2000C	/* sb          $v0, 0xC($a2) */
	.word	0x8DC20004	/* lw          $v0, 0x4($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0C2000D	/* sb          $v0, 0xD($a2) */
	.word	0x8DC20008	/* lw          $v0, 0x8($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0C2000E	/* sb          $v0, 0xE($a2) */
	.word	0xA50A0012	/* sh          $t2, 0x12($t0) */
	.word	0xA50A000A	/* sh          $t2, 0xA($t0) */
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
	.word	0x8C42EAD0	/* lw          $v0, -0x1530($v0) */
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
	.word	0xA4AA0012	/* sh          $t2, 0x12($a1) */
	.word	0xA4AA000A	/* sh          $t2, 0xA($a1) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0A2000C	/* sb          $v0, 0xC($a1) */
	.word	0x8DC20004	/* lw          $v0, 0x4($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0A2000D	/* sb          $v0, 0xD($a1) */
	.word	0x8DC20008	/* lw          $v0, 0x8($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0A2000E	/* sb          $v0, 0xE($a1) */
	.word	0xA4EA0012	/* sh          $t2, 0x12($a3) */
	.word	0xA4EA000A	/* sh          $t2, 0xA($a3) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0E20004	/* sb          $v0, 0x4($a3) */
	.word	0x8DC20004	/* lw          $v0, 0x4($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0E20005	/* sb          $v0, 0x5($a3) */
	.word	0x8DC20008	/* lw          $v0, 0x8($t6) */
	.word	0xA0E0000E	/* sb          $zero, 0xE($a3) */
	.word	0xA0E20006	/* sb          $v0, 0x6($a3) */
	.word	0x31420001	/* andi        $v0, $t2, 0x1 */
	.word	0xA0E0000D	/* sb          $zero, 0xD($a3) */
	.word	0x10400029	/* beqz        $v0, . + 4 + (0x29 << 2) */
	.word	0xA0E0000C	/* sb          $zero, 0xC($a3) */
	.word	0x8CC30000	/* lw          $v1, 0x0($a2) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACC30000	/* sw          $v1, 0x0($a2) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x00C91824	/* and         $v1, $a2, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x8D030000	/* lw          $v1, 0x0($t0) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD030000	/* sw          $v1, 0x0($t0) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x01091824	/* and         $v1, $t0, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x00A91824	/* and         $v1, $a1, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x8CE30000	/* lw          $v1, 0x0($a3) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACE30000	/* sw          $v1, 0x0($a3) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x00000000	/* nop */
	.word	0x08011B50	/* j           func_80046D40 */
	.word	0x00E91824	/* and         $v1, $a3, $t1 */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x00A91824	/* and         $v1, $a1, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x8CE30000	/* lw          $v1, 0x0($a3) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACE30000	/* sw          $v1, 0x0($a3) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x00E91824	/* and         $v1, $a3, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x8CC30000	/* lw          $v1, 0x0($a2) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACC30000	/* sw          $v1, 0x0($a2) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x00C91824	/* and         $v1, $a2, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x8D030000	/* lw          $v1, 0x0($t0) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD030000	/* sw          $v1, 0x0($t0) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x01091824	/* and         $v1, $t0, $t1 */
	.globl	func_80046D40
func_80046D40:
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425498	/* lw          $v0, 0x5498($v0) */
	.word	0x254A0001	/* addiu       $t2, $t2, 0x1 */
	.word	0x0142102A	/* slt         $v0, $t2, $v0 */
	.word	0x1440FF32	/* bnez        $v0, . + 4 + (-0xCE << 2) */
	.word	0x25EF0050	/* addiu       $t7, $t7, 0x50 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B10	/* ori         $a0, $a0, 0x8B10 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00852024	/* and         $a0, $a0, $a1 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0010	/* addiu       $sp, $sp, 0x10 */
	.globl	func_80046DE0
func_80046DE0:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635498	/* lw          $v1, 0x5498($v1) */
	.word	0x3C028888	/* lui         $v0, 0x8888 */
	.word	0x34428889	/* ori         $v0, $v0, 0x8889 */
	.word	0x2463000E	/* addiu       $v1, $v1, 0xE */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x27BDFF98	/* addiu       $sp, $sp, -0x68 */
	.word	0xAFB60060	/* sw          $s6, 0x60($sp) */
	.word	0xAFB20050	/* sw          $s2, 0x50($sp) */
	.word	0xAFB1004C	/* sw          $s1, 0x4C($sp) */
	.word	0xAFB00048	/* sw          $s0, 0x48($sp) */
	.word	0x3C0E800B	/* lui         $t6, 0x800B */
	.word	0x3C0D00FF	/* lui         $t5, 0xFF */
	.word	0x3C0B8015	/* lui         $t3, 0x8015 */
	.word	0x3C0A8015	/* lui         $t2, 0x8015 */
	.word	0x3C080001	/* lui         $t0, 0x1 */
	.word	0x3508E000	/* ori         $t0, $t0, 0xE000 */
	.word	0x0000B010	/* mfhi        $s6 */
	.word	0x02C31021	/* addu        $v0, $s6, $v1 */
	.word	0x000210C3	/* sra         $v0, $v0, 3 */
	.word	0x00031FC3	/* sra         $v1, $v1, 31 */
	.word	0x0043C023	/* subu        $t8, $v0, $v1 */
	.word	0x254AE2D0	/* addiu       $t2, $t2, -0x1D30 */
	.word	0x256BEAD0	/* addiu       $t3, $t3, -0x1530 */
	.word	0x35ADFFFF	/* ori         $t5, $t5, 0xFFFF */
	.word	0x25CE78B4	/* addiu       $t6, $t6, 0x78B4 */
	.word	0x3C10FF00	/* lui         $s0, 0xFF00 */
	.word	0x2411002A	/* addiu       $s1, $zero, 0x2A */
	.word	0x24120005	/* addiu       $s2, $zero, 0x5 */
	.word	0xAFB70064	/* sw          $s7, 0x64($sp) */
	.word	0xAFB5005C	/* sw          $s5, 0x5C($sp) */
	.word	0xAFB40058	/* sw          $s4, 0x58($sp) */
	.word	0xAFB30054	/* sw          $s3, 0x54($sp) */
	.word	0x00806025	/* move        $t4, $a0 */
	.word	0x00007825	/* move        $t7, $zero */
	.word	0x00004825	/* move        $t1, $zero */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x8D640000	/* lw          $a0, 0x0($t3) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA5549C	/* lw          $a1, 0x549C($a1) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x00683821	/* addu        $a3, $v1, $t0 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x000211C3	/* sra         $v0, $v0, 7 */
	.word	0x00452821	/* addu        $a1, $v0, $a1 */
	.word	0x24A2FFF8	/* addiu       $v0, $a1, -0x8 */
	.word	0xA4E2000A	/* sh          $v0, 0xA($a3) */
	.word	0xA4E2000E	/* sh          $v0, 0xE($a3) */
	.word	0x24A20008	/* addiu       $v0, $a1, 0x8 */
	.word	0x25240038	/* addiu       $a0, $t1, 0x38 */
	.word	0x25230048	/* addiu       $v1, $t1, 0x48 */
	.word	0xA4E3000C	/* sh          $v1, 0xC($a3) */
	.word	0xA4E30014	/* sh          $v1, 0x14($a3) */
	.word	0xA4E40008	/* sh          $a0, 0x8($a3) */
	.word	0xA4E40010	/* sh          $a0, 0x10($a3) */
	.word	0xA4E20012	/* sh          $v0, 0x12($a3) */
	.word	0xA4E20016	/* sh          $v0, 0x16($a3) */
	.word	0xA0F20003	/* sb          $s2, 0x3($a3) */
	.word	0xA0F10007	/* sb          $s1, 0x7($a3) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x8CE60000	/* lw          $a2, 0x0($a3) */
	.word	0xA0E20004	/* sb          $v0, 0x4($a3) */
	.word	0x8DC20004	/* lw          $v0, 0x4($t6) */
	.word	0x00D03024	/* and         $a2, $a2, $s0 */
	.word	0xA0E20005	/* sb          $v0, 0x5($a3) */
	.word	0x8DC20008	/* lw          $v0, 0x8($t6) */
	.word	0x25290001	/* addiu       $t1, $t1, 0x1 */
	.word	0xA0E20006	/* sb          $v0, 0x6($a3) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x25080018	/* addiu       $t0, $t0, 0x18 */
	.word	0x004D1024	/* and         $v0, $v0, $t5 */
	.word	0x00C23025	/* or          $a2, $a2, $v0 */
	.word	0xACE60000	/* sw          $a2, 0x0($a3) */
	.word	0x8D830000	/* lw          $v1, 0x0($t4) */
	.word	0x00ED1024	/* and         $v0, $a3, $t5 */
	.word	0x00701824	/* and         $v1, $v1, $s0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x29220200	/* slti        $v0, $t1, 0x200 */
	.word	0x25EF0001	/* addiu       $t7, $t7, 0x1 */
	.word	0x256B0004	/* addiu       $t3, $t3, 0x4 */
	.word	0x254A0004	/* addiu       $t2, $t2, 0x4 */
	.word	0x1440FFC7	/* bnez        $v0, . + 4 + (-0x39 << 2) */
	.word	0xAD830000	/* sw          $v1, 0x0($t4) */
	.word	0x240E0040	/* addiu       $t6, $zero, 0x40 */
	.word	0x2406000E	/* addiu       $a2, $zero, 0xE */
	.word	0x27A20038	/* addiu       $v0, $sp, 0x38 */
	.word	0xAC400000	/* sw          $zero, 0x0($v0) */
	.word	0x24C6FFFF	/* addiu       $a2, $a2, -0x1 */
	.word	0x04C1FFFD	/* bgez        $a2, . + 4 + (-0x3 << 2) */
	.word	0x2442FFFC	/* addiu       $v0, $v0, -0x4 */
	.word	0x3C170001	/* lui         $s7, 0x1 */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0x0018B7C2	/* srl         $s6, $t8, 31 */
	.word	0x3C118015	/* lui         $s1, 0x8015 */
	.word	0x2631E2D0	/* addiu       $s1, $s1, -0x1D30 */
	.word	0xAFB60040	/* sw          $s6, 0x40($sp) */
	.word	0x261078A8	/* addiu       $s0, $s0, 0x78A8 */
	.word	0x36F7E000	/* ori         $s7, $s7, 0xE000 */
	.word	0x00004825	/* move        $t1, $zero */
	.word	0x24150005	/* addiu       $s5, $zero, 0x5 */
	.word	0x24140028	/* addiu       $s4, $zero, 0x28 */
	.word	0x00091080	/* sll         $v0, $t1, 2 */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C22EAD0	/* lw          $v0, -0x1530($at) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x00000000	/* nop */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031023	/* negu        $v0, $v1 */
	.word	0x04410003	/* bgez        $v0, . + 4 + (0x3 << 2) */
	.word	0x00022B03	/* sra         $a1, $v0, 12 */
	.word	0x24420FFF	/* addiu       $v0, $v0, 0xFFF */
	.word	0x00022B03	/* sra         $a1, $v0, 12 */
	.word	0x24A20007	/* addiu       $v0, $a1, 0x7 */
	.word	0x2C42000E	/* sltiu       $v0, $v0, 0xE */
	.word	0x10400006	/* beqz        $v0, . + 4 + (0x6 << 2) */
	.word	0x00051880	/* sll         $v1, $a1, 2 */
	.word	0x007D1821	/* addu        $v1, $v1, $sp */
	.word	0x8C62001C	/* lw          $v0, 0x1C($v1) */
	.word	0x00000000	/* nop */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0xAC62001C	/* sw          $v0, 0x1C($v1) */
	.word	0x25220001	/* addiu       $v0, $t1, 0x1 */
	.word	0x3042001F	/* andi        $v0, $v0, 0x1F */
	.word	0x14400069	/* bnez        $v0, . + 4 + (0x69 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FB60040	/* lw          $s6, 0x40($sp) */
	.word	0x3C0B00FF	/* lui         $t3, 0xFF */
	.word	0x03161021	/* addu        $v0, $t8, $s6 */
	.word	0x00029843	/* sra         $s3, $v0, 1 */
	.word	0x000F1040	/* sll         $v0, $t7, 1 */
	.word	0x004F1021	/* addu        $v0, $v0, $t7 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00575021	/* addu        $t2, $v0, $s7 */
	.word	0x356BFFFF	/* ori         $t3, $t3, 0xFFFF */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x01C09025	/* move        $s2, $t6 */
	.word	0x25CD0020	/* addiu       $t5, $t6, 0x20 */
	.word	0x3C19FF00	/* lui         $t9, 0xFF00 */
	.word	0x03A04025	/* move        $t0, $sp */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x00000000	/* nop */
	.word	0x10400052	/* beqz        $v0, . + 4 + (0x52 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x25EF0001	/* addiu       $t7, $t7, 0x1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x006A3821	/* addu        $a3, $v1, $t2 */
	.word	0xA0F50003	/* sb          $s5, 0x3($a3) */
	.word	0xA0F40007	/* sb          $s4, 0x7($a3) */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x00000000	/* nop */
	.word	0x00022880	/* sll         $a1, $v0, 2 */
	.word	0x28A20021	/* slti        $v0, $a1, 0x21 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x254A0018	/* addiu       $t2, $t2, 0x18 */
	.word	0x24050020	/* addiu       $a1, $zero, 0x20 */
	.word	0x8E020000	/* lw          $v0, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x00450018	/* mult        $v0, $a1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2442001F	/* addiu       $v0, $v0, 0x1F */
	.word	0x00021143	/* sra         $v0, $v0, 5 */
	.word	0xA0E20004	/* sb          $v0, 0x4($a3) */
	.word	0x8E020004	/* lw          $v0, 0x4($s0) */
	.word	0x00000000	/* nop */
	.word	0x00450018	/* mult        $v0, $a1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2442001F	/* addiu       $v0, $v0, 0x1F */
	.word	0x00021143	/* sra         $v0, $v0, 5 */
	.word	0xA0E20005	/* sb          $v0, 0x5($a3) */
	.word	0x8E020008	/* lw          $v0, 0x8($s0) */
	.word	0x00000000	/* nop */
	.word	0x00450018	/* mult        $v0, $a1 */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x04810002	/* bgez        $a0, . + 4 + (0x2 << 2) */
	.word	0x24C2FFF9	/* addiu       $v0, $a2, -0x7 */
	.word	0x2484001F	/* addiu       $a0, $a0, 0x1F */
	.word	0x00580018	/* mult        $v0, $t8 */
	.word	0x00041143	/* sra         $v0, $a0, 5 */
	.word	0xA0E20006	/* sb          $v0, 0x6($a3) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0xA4ED0014	/* sh          $t5, 0x14($a3) */
	.word	0xA4F20010	/* sh          $s2, 0x10($a3) */
	.word	0xA4ED000C	/* sh          $t5, 0xC($a3) */
	.word	0xA4EE0008	/* sh          $t6, 0x8($a3) */
	.word	0x8CE30000	/* lw          $v1, 0x0($a3) */
	.word	0x00000000	/* nop */
	.word	0x00791824	/* and         $v1, $v1, $t9 */
	.word	0x0000B012	/* mflo        $s6 */
	.word	0x00561023	/* subu        $v0, $v0, $s6 */
	.word	0x00531023	/* subu        $v0, $v0, $s3 */
	.word	0xA4E2000A	/* sh          $v0, 0xA($a3) */
	.word	0xA4E2000E	/* sh          $v0, 0xE($a3) */
	.word	0x00581021	/* addu        $v0, $v0, $t8 */
	.word	0xA4E20012	/* sh          $v0, 0x12($a3) */
	.word	0xA4E20016	/* sh          $v0, 0x16($a3) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x00000000	/* nop */
	.word	0x004B1024	/* and         $v0, $v0, $t3 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACE30000	/* sw          $v1, 0x0($a3) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x00EB1824	/* and         $v1, $a3, $t3 */
	.word	0x00591024	/* and         $v0, $v0, $t9 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD820000	/* sw          $v0, 0x0($t4) */
	.word	0xAD000000	/* sw          $zero, 0x0($t0) */
	.word	0x24C60001	/* addiu       $a2, $a2, 0x1 */
	.word	0x28C2000F	/* slti        $v0, $a2, 0xF */
	.word	0x1440FFA8	/* bnez        $v0, . + 4 + (-0x58 << 2) */
	.word	0x25080004	/* addiu       $t0, $t0, 0x4 */
	.word	0x25CE0020	/* addiu       $t6, $t6, 0x20 */
	.word	0x25290001	/* addiu       $t1, $t1, 0x1 */
	.word	0x29220200	/* slti        $v0, $t1, 0x200 */
	.word	0x1440FF7C	/* bnez        $v0, . + 4 + (-0x84 << 2) */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8D830000	/* lw          $v1, 0x0($t4) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00852024	/* and         $a0, $a0, $a1 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8D830000	/* lw          $v1, 0x0($t4) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD830000	/* sw          $v1, 0x0($t4) */
	.word	0x8FB00048	/* lw          $s0, 0x48($sp) */
	.word	0x8FB1004C	/* lw          $s1, 0x4C($sp) */
	.word	0x8FB20050	/* lw          $s2, 0x50($sp) */
	.word	0x8FB30054	/* lw          $s3, 0x54($sp) */
	.word	0x8FB40058	/* lw          $s4, 0x58($sp) */
	.word	0x8FB5005C	/* lw          $s5, 0x5C($sp) */
	.word	0x8FB60060	/* lw          $s6, 0x60($sp) */
	.word	0x8FB70064	/* lw          $s7, 0x64($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0068	/* addiu       $sp, $sp, 0x68 */
	.globl	func_80047250
func_80047250:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0x3C068015	/* lui         $a2, 0x8015 */
	.word	0x24C6E2D0	/* addiu       $a2, $a2, -0x1D30 */
	.word	0xAFB40010	/* sw          $s4, 0x10($sp) */
	.word	0xAFB3000C	/* sw          $s3, 0xC($sp) */
	.word	0xAFB20008	/* sw          $s2, 0x8($sp) */
	.word	0xAFB10004	/* sw          $s1, 0x4($sp) */
	.word	0xAFB00000	/* sw          $s0, 0x0($sp) */
	.word	0x3C058015	/* lui         $a1, 0x8015 */
	.word	0x8CC30000	/* lw          $v1, 0x0($a2) */
	.word	0x24A5EAD0	/* addiu       $a1, $a1, -0x1530 */
	.word	0x8CA20000	/* lw          $v0, 0x0($a1) */
	.word	0x00033983	/* sra         $a3, $v1, 6 */
	.word	0x000718C0	/* sll         $v1, $a3, 3 */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x00024183	/* sra         $t0, $v0, 6 */
	.word	0x00671823	/* subu        $v1, $v1, $a3 */
	.word	0x00805825	/* move        $t3, $a0 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x00031100	/* sll         $v0, $v1, 4 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x8C84549C	/* lw          $a0, 0x549C($a0) */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x24F10140	/* addiu       $s1, $a3, 0x140 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x0088C021	/* addu        $t8, $a0, $t0 */
	.word	0x244200FF	/* addiu       $v0, $v0, 0xFF */
	.word	0x00021203	/* sra         $v0, $v0, 8 */
	.word	0x000818C0	/* sll         $v1, $t0, 3 */
	.word	0x00681823	/* subu        $v1, $v1, $t0 */
	.word	0x24500140	/* addiu       $s0, $v0, 0x140 */
	.word	0x00031100	/* sll         $v0, $v1, 4 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x244200FF	/* addiu       $v0, $v0, 0xFF */
	.word	0x00021203	/* sra         $v0, $v0, 8 */
	.word	0x3C09800B	/* lui         $t1, 0x800B */
	.word	0x3C0F00FF	/* lui         $t7, 0xFF */
	.word	0x3C0E0001	/* lui         $t6, 0x1 */
	.word	0x35CE9824	/* ori         $t6, $t6, 0x9824 */
	.word	0x35EFFFFF	/* ori         $t7, $t7, 0xFFFF */
	.word	0x252978A8	/* addiu       $t1, $t1, 0x78A8 */
	.word	0x00825021	/* addu        $t2, $a0, $v0 */
	.word	0x24190001	/* addiu       $t9, $zero, 0x1 */
	.word	0x24140008	/* addiu       $s4, $zero, 0x8 */
	.word	0x2413003A	/* addiu       $s3, $zero, 0x3A */
	.word	0x3C12FF00	/* lui         $s2, 0xFF00 */
	.word	0x24AD0004	/* addiu       $t5, $a1, 0x4 */
	.word	0x24CC0004	/* addiu       $t4, $a2, 0x4 */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x8D830000	/* lw          $v1, 0x0($t4) */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x00024183	/* sra         $t0, $v0, 6 */
	.word	0x00033983	/* sra         $a3, $v1, 6 */
	.word	0x000710C0	/* sll         $v0, $a3, 3 */
	.word	0x00471023	/* subu        $v0, $v0, $a3 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845310	/* lw          $a0, 0x5310($a0) */
	.word	0x00021900	/* sll         $v1, $v0, 4 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x00041180	/* sll         $v0, $a0, 6 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00033040	/* sll         $a2, $v1, 1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x006E2821	/* addu        $a1, $v1, $t6 */
	.word	0xA0B40003	/* sb          $s4, 0x3($a1) */
	.word	0xA0B30007	/* sb          $s3, 0x7($a1) */
	.word	0xA4B00008	/* sh          $s0, 0x8($a1) */
	.word	0xA4AA000A	/* sh          $t2, 0xA($a1) */
	.word	0xA4B10010	/* sh          $s1, 0x10($a1) */
	.word	0x04C10002	/* bgez        $a2, . + 4 + (0x2 << 2) */
	.word	0xA4B80012	/* sh          $t8, 0x12($a1) */
	.word	0x24C600FF	/* addiu       $a2, $a2, 0xFF */
	.word	0x00061203	/* sra         $v0, $a2, 8 */
	.word	0x000818C0	/* sll         $v1, $t0, 3 */
	.word	0x00681823	/* subu        $v1, $v1, $t0 */
	.word	0x24500140	/* addiu       $s0, $v0, 0x140 */
	.word	0x00031100	/* sll         $v0, $v1, 4 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0xA4B00018	/* sh          $s0, 0x18($a1) */
	.word	0x244200FF	/* addiu       $v0, $v0, 0xFF */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x00021203	/* sra         $v0, $v0, 8 */
	.word	0x24F10140	/* addiu       $s1, $a3, 0x140 */
	.word	0x00625021	/* addu        $t2, $v1, $v0 */
	.word	0x0068C021	/* addu        $t8, $v1, $t0 */
	.word	0xA4B80022	/* sh          $t8, 0x22($a1) */
	.word	0xA4AA001A	/* sh          $t2, 0x1A($a1) */
	.word	0xA4B10020	/* sh          $s1, 0x20($a1) */
	.word	0xA0A00006	/* sb          $zero, 0x6($a1) */
	.word	0xA0A00005	/* sb          $zero, 0x5($a1) */
	.word	0xA0A00004	/* sb          $zero, 0x4($a1) */
	.word	0x8D220000	/* lw          $v0, 0x0($t1) */
	.word	0x8CA40000	/* lw          $a0, 0x0($a1) */
	.word	0xA0A2000C	/* sb          $v0, 0xC($a1) */
	.word	0x8D220004	/* lw          $v0, 0x4($t1) */
	.word	0x00922024	/* and         $a0, $a0, $s2 */
	.word	0xA0A2000D	/* sb          $v0, 0xD($a1) */
	.word	0x8D220008	/* lw          $v0, 0x8($t1) */
	.word	0xA0A00016	/* sb          $zero, 0x16($a1) */
	.word	0xA0A00015	/* sb          $zero, 0x15($a1) */
	.word	0xA0A00014	/* sb          $zero, 0x14($a1) */
	.word	0xA0A2000E	/* sb          $v0, 0xE($a1) */
	.word	0x8D220000	/* lw          $v0, 0x0($t1) */
	.word	0x27390001	/* addiu       $t9, $t9, 0x1 */
	.word	0xA0A2001C	/* sb          $v0, 0x1C($a1) */
	.word	0x8D220004	/* lw          $v0, 0x4($t1) */
	.word	0x25CE0024	/* addiu       $t6, $t6, 0x24 */
	.word	0xA0A2001D	/* sb          $v0, 0x1D($a1) */
	.word	0x8D220008	/* lw          $v0, 0x8($t1) */
	.word	0x25AD0004	/* addiu       $t5, $t5, 0x4 */
	.word	0xA0A2001E	/* sb          $v0, 0x1E($a1) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x258C0004	/* addiu       $t4, $t4, 0x4 */
	.word	0x004F1024	/* and         $v0, $v0, $t7 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0xACA40000	/* sw          $a0, 0x0($a1) */
	.word	0x8D670000	/* lw          $a3, 0x0($t3) */
	.word	0x00AF1024	/* and         $v0, $a1, $t7 */
	.word	0x00F23824	/* and         $a3, $a3, $s2 */
	.word	0x00E23825	/* or          $a3, $a3, $v0 */
	.word	0x2B220100	/* slti        $v0, $t9, 0x100 */
	.word	0x1440FFAC	/* bnez        $v0, . + 4 + (-0x54 << 2) */
	.word	0xAD670000	/* sw          $a3, 0x0($t3) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x8FB20008	/* lw          $s2, 0x8($sp) */
	.word	0x8FB3000C	/* lw          $s3, 0xC($sp) */
	.word	0x8FB40010	/* lw          $s4, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	func_800474FC
func_800474FC:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4254D4	/* lw          $v0, 0x54D4($v0) */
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E77920	/* addiu       $a3, $a3, 0x7920 */
	.word	0x24A554E8	/* addiu       $a1, $a1, 0x54E8 */
	.word	0x248454E4	/* addiu       $a0, $a0, 0x54E4 */
	.word	0xAC2054D4	/* sw          $zero, 0x54D4($at) */
	.word	0x0C011E8F	/* jal         func_80047A3C */
	.word	0x24060010	/* addiu       $a2, $zero, 0x10 */
	.word	0x3C098007	/* lui         $t1, 0x8007 */
	.word	0x3C078007	/* lui         $a3, 0x8007 */
	.word	0x3C08800B	/* lui         $t0, 0x800B */
	.word	0x00005825	/* move        $t3, $zero */
	.word	0x3C1E8015	/* lui         $fp, 0x8015 */
	.word	0x3C19800B	/* lui         $t9, 0x800B */
	.word	0x3C0F00FF	/* lui         $t7, 0xFF */
	.word	0x8D087920	/* lw          $t0, 0x7920($t0) */
	.word	0x8CE754E8	/* lw          $a3, 0x54E8($a3) */
	.word	0x8D2954E4	/* lw          $t1, 0x54E4($t1) */
	.word	0x35EFFFFF	/* ori         $t7, $t7, 0xFFFF */
	.word	0x273978A8	/* addiu       $t9, $t9, 0x78A8 */
	.word	0x27DEEAD0	/* addiu       $fp, $fp, -0x1530 */
	.word	0x000B1040	/* sll         $v0, $t3, 1 */
	.word	0x00005025	/* move        $t2, $zero */
	.word	0x0000C025	/* move        $t8, $zero */
	.word	0x3C17FF00	/* lui         $s7, 0xFF00 */
	.word	0x00006825	/* move        $t5, $zero */
	.word	0x00007025	/* move        $t6, $zero */
	.word	0x3C158015	/* lui         $s5, 0x8015 */
	.word	0x26B5FAD0	/* addiu       $s5, $s5, -0x530 */
	.word	0x00551821	/* addu        $v1, $v0, $s5 */
	.word	0x3C158015	/* lui         $s5, 0x8015 */
	.word	0x26B5FED0	/* addiu       $s5, $s5, -0x130 */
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
	.word	0x26B5E2D0	/* addiu       $s5, $s5, -0x1D30 */
	.word	0x00551821	/* addu        $v1, $v0, $s5 */
	.word	0xAFA40010	/* sw          $a0, 0x10($sp) */
	.word	0x005E1021	/* addu        $v0, $v0, $fp */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x8C630000	/* lw          $v1, 0x0($v1) */
	.word	0x00006025	/* move        $t4, $zero */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x2522000B	/* addiu       $v0, $t1, 0xB */
	.word	0x2C420296	/* sltiu       $v0, $v0, 0x296 */
	.word	0x10400027	/* beqz        $v0, . + 4 + (0x27 << 2) */
	.word	0x00033283	/* sra         $a2, $v1, 10 */
	.word	0x28E2FFF5	/* slti        $v0, $a3, -0xB */
	.word	0x14400024	/* bnez        $v0, . + 4 + (0x24 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425498	/* lw          $v0, 0x5498($v0) */
	.word	0x00000000	/* nop */
	.word	0x2442000B	/* addiu       $v0, $v0, 0xB */
	.word	0x00E2102A	/* slt         $v0, $a3, $v0 */
	.word	0x1040001D	/* beqz        $v0, . + 4 + (0x1D << 2) */
	.word	0x3C040001	/* lui         $a0, 0x1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3484E000	/* ori         $a0, $a0, 0xE000 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x08011DDB	/* j           func_8004776C */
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
	.word	0x08011DD8	/* j           func_80047760 */
	.word	0x00000000	/* nop */
	.word	0x08011DD7	/* j           func_8004775C */
	.word	0x24E70004	/* addiu       $a3, $a3, 0x4 */
	.word	0x24E7FFFC	/* addiu       $a3, $a3, -0x4 */
	.globl	func_8004775C
func_8004775C:
	.word	0x01269021	/* addu        $s2, $t1, $a2 */
	.globl	func_80047760
func_80047760:
	.word	0x00E08825	/* move        $s1, $a3 */
	.word	0x08011DFA	/* j           func_800477E8 */
	.word	0x254A0003	/* addiu       $t2, $t2, 0x3 */
	.globl	func_8004776C
func_8004776C:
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
	.word	0x08011DF8	/* j           func_800477E0 */
	.word	0x00000000	/* nop */
	.word	0x08011DF7	/* j           func_800477DC */
	.word	0x25290004	/* addiu       $t1, $t1, 0x4 */
	.word	0x2529FFFC	/* addiu       $t1, $t1, -0x4 */
	.globl	func_800477DC
func_800477DC:
	.word	0x01209025	/* move        $s2, $t1 */
	.globl	func_800477E0
func_800477E0:
	.word	0x00E68821	/* addu        $s1, $a3, $a2 */
	.word	0x254A0004	/* addiu       $t2, $t2, 0x4 */
	.globl	func_800477E8
func_800477E8:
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
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x004D1021	/* addu        $v0, $v0, $t5 */
	.word	0x8C427924	/* lw          $v0, 0x7924($v0) */
	.word	0x000B1A40	/* sll         $v1, $t3, 9 */
	.word	0x0142102A	/* slt         $v0, $t2, $v0 */
	.word	0x1440001F	/* bnez        $v0, . + 4 + (0x1F << 2) */
	.word	0x00835823	/* subu        $t3, $a0, $v1 */
	.word	0x25AD0008	/* addiu       $t5, $t5, 0x8 */
	.word	0x3C08800B	/* lui         $t0, 0x800B */
	.word	0x010D4021	/* addu        $t0, $t0, $t5 */
	.word	0x8D087920	/* lw          $t0, 0x7920($t0) */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x15020003	/* bne         $t0, $v0, . + 4 + (0x3 << 2) */
	.word	0x000B1880	/* sll         $v1, $t3, 2 */
	.word	0x08011E32	/* j           func_800478C8 */
	.word	0x0000B025	/* move        $s6, $zero */
	.word	0x3C158015	/* lui         $s5, 0x8015 */
	.word	0x26B5E2D0	/* addiu       $s5, $s5, -0x1D30 */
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
	.word	0x08011E32	/* j           func_800478C8 */
	.word	0x02203825	/* move        $a3, $s1 */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x00005025	/* move        $t2, $zero */
	.word	0x02404825	/* move        $t1, $s2 */
	.word	0x02263823	/* subu        $a3, $s1, $a2 */
	.globl	func_800478C8
func_800478C8:
	.word	0x00005025	/* move        $t2, $zero */
	.word	0x16C0FF3B	/* bnez        $s6, . + 4 + (-0xC5 << 2) */
	.word	0x000B1040	/* sll         $v0, $t3, 1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x8CA554D8	/* lw          $a1, 0x54D8($a1) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C088888	/* lui         $t0, 0x8888 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x35088889	/* ori         $t0, $t0, 0x8889 */
	.word	0x24A50001	/* addiu       $a1, $a1, 0x1 */
	.word	0x00A80018	/* mult        $a1, $t0 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2554D8	/* sw          $a1, 0x54D8($at) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6354DC	/* lw          $v1, 0x54DC($v1) */
	.word	0x8C4254E0	/* lw          $v0, 0x54E0($v0) */
	.word	0x00000000	/* nop */
	.word	0x0043102A	/* slt         $v0, $v0, $v1 */
	.word	0x10400010	/* beqz        $v0, . + 4 + (0x10 << 2) */
	.word	0x2862003D	/* slti        $v0, $v1, 0x3D */
	.word	0x1440000E	/* bnez        $v0, . + 4 + (0xE << 2) */
	.word	0x00031043	/* sra         $v0, $v1, 1 */
	.word	0x0282102A	/* slt         $v0, $s4, $v0 */
	.word	0x1040000B	/* beqz        $v0, . + 4 + (0xB << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E77920	/* addiu       $a3, $a3, 0x7920 */
	.word	0x24A554E8	/* addiu       $a1, $a1, 0x54E8 */
	.word	0x248454E4	/* addiu       $a0, $a0, 0x54E4 */
	.word	0xAC2054D8	/* sw          $zero, 0x54D8($at) */
	.word	0x0C011E8F	/* jal         func_80047A3C */
	.word	0x24060010	/* addiu       $a2, $zero, 0x10 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4254E0	/* lw          $v0, 0x54E0($v0) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC3454E0	/* sw          $s4, 0x54E0($at) */
	.word	0x8FBF003C	/* lw          $ra, 0x3C($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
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
	.word	0xAC2254DC	/* sw          $v0, 0x54DC($at) */
	.globl	func_80047A3C
func_80047A3C:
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
	.word	0x27DE8990	/* addiu       $fp, $fp, -0x7670 */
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
	.word	0x0C01A120	/* jal         func_80068480 */
	.word	0x00000000	/* nop */
	.word	0x00402025	/* move        $a0, $v0 */
	.word	0x04810002	/* bgez        $a0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24820003	/* addiu       $v0, $a0, 0x3 */
	.word	0x00028083	/* sra         $s0, $v0, 2 */
	.word	0x00101080	/* sll         $v0, $s0, 2 */
	.word	0x08011ECB	/* j           func_80047B2C */
	.word	0x00828023	/* subu        $s0, $a0, $v0 */
	.word	0x0C01A120	/* jal         func_80068480 */
	.word	0x00000000	/* nop */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431821	/* addu        $v1, $v0, $v1 */
	.word	0x00031843	/* sra         $v1, $v1, 1 */
	.word	0x00031840	/* sll         $v1, $v1, 1 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x08011ECB	/* j           func_80047B2C */
	.word	0x24500002	/* addiu       $s0, $v0, 0x2 */
	.word	0x0C01A120	/* jal         func_80068480 */
	.word	0x00000000	/* nop */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431821	/* addu        $v1, $v0, $v1 */
	.word	0x00038043	/* sra         $s0, $v1, 1 */
	.word	0x00101840	/* sll         $v1, $s0, 1 */
	.word	0x00438023	/* subu        $s0, $v0, $v1 */
	.globl	func_80047B2C
func_80047B2C:
	.word	0x0C01A120	/* jal         func_80068480 */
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
	.word	0x0460002D	/* bltz        $v1, . + 4 + (0x2D << 2) */
	.word	0x28620002	/* slti        $v0, $v1, 0x2 */
	.word	0x10400013	/* beqz        $v0, . + 4 + (0x13 << 2) */
	.word	0x28620004	/* slti        $v0, $v1, 0x4 */
	.word	0x0C01A120	/* jal         func_80068480 */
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
	.word	0x08011F11	/* j           func_80047C44 */
	.word	0xAEE20000	/* sw          $v0, 0x0($s7) */
	.word	0x10400017	/* beqz        $v0, . + 4 + (0x17 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C01A120	/* jal         func_80068480 */
	.word	0x00000000	/* nop */
	.word	0x3C036666	/* lui         $v1, 0x6666 */
	.word	0x34636667	/* ori         $v1, $v1, 0x6667 */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA55498	/* lw          $a1, 0x5498($a1) */
	.word	0x00000000	/* nop */
	.word	0x00051FC2	/* srl         $v1, $a1, 31 */
	.word	0x00A32821	/* addu        $a1, $a1, $v1 */
	.word	0x00021FC3	/* sra         $v1, $v0, 31 */
	.word	0x00052843	/* sra         $a1, $a1, 1 */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x00082103	/* sra         $a0, $t0, 4 */
	.word	0x00832023	/* subu        $a0, $a0, $v1 */
	.word	0x00041880	/* sll         $v1, $a0, 2 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x000318C0	/* sll         $v1, $v1, 3 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x2442FFEC	/* addiu       $v0, $v0, -0x14 */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0xAEC50000	/* sw          $a1, 0x0($s6) */
	.globl	func_80047C44
func_80047C44:
	.word	0x8EA70000	/* lw          $a3, 0x0($s5) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x10E20010	/* beq         $a3, $v0, . + 4 + (0x10 << 2) */
	.word	0x28E20002	/* slti        $v0, $a3, 0x2 */
	.word	0x10400005	/* beqz        $v0, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x10E0000A	/* beqz        $a3, . + 4 + (0xA << 2) */
	.word	0x00000000	/* nop */
	.word	0x08011F2C	/* j           func_80047CB0 */
	.word	0x00000000	/* nop */
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0x10E2000C	/* beq         $a3, $v0, . + 4 + (0xC << 2) */
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.word	0x10E2000C	/* beq         $a3, $v0, . + 4 + (0xC << 2) */
	.word	0x2402027F	/* addiu       $v0, $zero, 0x27F */
	.word	0x08011F2C	/* j           func_80047CB0 */
	.word	0x00000000	/* nop */
	.word	0x08011F2C	/* j           func_80047CB0 */
	.word	0xAEC00000	/* sw          $zero, 0x0($s6) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425498	/* lw          $v0, 0x5498($v0) */
	.word	0x00000000	/* nop */
	.word	0x08011F2C	/* j           func_80047CB0 */
	.word	0xAEC20000	/* sw          $v0, 0x0($s6) */
	.word	0x08011F2C	/* j           func_80047CB0 */
	.word	0xAEE00000	/* sw          $zero, 0x0($s7) */
	.word	0xAEE20000	/* sw          $v0, 0x0($s7) */
	.globl	func_80047CB0
func_80047CB0:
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
	.globl	func_80047CE0
func_80047CE0:
	.word	0x27BDFF90	/* addiu       $sp, $sp, -0x70 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0xAFB5005C	/* sw          $s5, 0x5C($sp) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0x0080A825	/* move        $s5, $a0 */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAFB70064	/* sw          $s7, 0x64($sp) */
	.word	0xAFBF006C	/* sw          $ra, 0x6C($sp) */
	.word	0xAFBE0068	/* sw          $fp, 0x68($sp) */
	.word	0xAFB60060	/* sw          $s6, 0x60($sp) */
	.word	0xAFB40058	/* sw          $s4, 0x58($sp) */
	.word	0xAFB30054	/* sw          $s3, 0x54($sp) */
	.word	0xAFB20050	/* sw          $s2, 0x50($sp) */
	.word	0xAFB1004C	/* sw          $s1, 0x4C($sp) */
	.word	0xAFB00048	/* sw          $s0, 0x48($sp) */
	.word	0xAFA80024	/* sw          $t0, 0x24($sp) */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0x0000B825	/* move        $s7, $zero */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C8452F8	/* lw          $a0, 0x52F8($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x00042202	/* srl         $a0, $a0, 8 */
	.word	0x8C635498	/* lw          $v1, 0x5498($v1) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.word	0x000317C2	/* srl         $v0, $v1, 31 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8FA80024	/* lw          $t0, 0x24($sp) */
	.word	0x00031843	/* sra         $v1, $v1, 1 */
	.word	0x18600011	/* blez        $v1, . + 4 + (0x11 << 2) */
	.word	0x00009025	/* move        $s2, $zero */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x2442FAD0	/* addiu       $v0, $v0, -0x530 */
	.word	0x24450400	/* addiu       $a1, $v0, 0x400 */
	.word	0x00402025	/* move        $a0, $v0 */
	.word	0x00603025	/* move        $a2, $v1 */
	.word	0x84A30000	/* lh          $v1, 0x0($a1) */
	.word	0x84820000	/* lh          $v0, 0x0($a0) */
	.word	0x24A50002	/* addiu       $a1, $a1, 0x2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x26520001	/* addiu       $s2, $s2, 0x1 */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x02E2B821	/* addu        $s7, $s7, $v0 */
	.word	0x0246102A	/* slt         $v0, $s2, $a2 */
	.word	0x1440FFF6	/* bnez        $v0, . + 4 + (-0xA << 2) */
	.word	0x24840002	/* addiu       $a0, $a0, 0x2 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6354EC	/* lw          $v1, 0x54EC($v1) */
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2254EC	/* sw          $v0, 0x54EC($at) */
	.word	0x08011F86	/* j           func_80047E18 */
	.word	0x0017BB83	/* sra         $s7, $s7, 14 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC3754EC	/* sw          $s7, 0x54EC($at) */
	.word	0x0017BB83	/* sra         $s7, $s7, 14 */
	.globl	func_80047E18
func_80047E18:
	.word	0x2AE200C9	/* slti        $v0, $s7, 0xC9 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x240A0001	/* addiu       $t2, $zero, 0x1 */
	.word	0x241700C8	/* addiu       $s7, $zero, 0xC8 */
	.word	0x3C038015	/* lui         $v1, 0x8015 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42EAD0	/* lw          $v0, -0x1530($v0) */
	.word	0x8C63E2D0	/* lw          $v1, -0x1D30($v1) */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8C84EAD4	/* lw          $a0, -0x152C($a0) */
	.word	0x00031A03	/* sra         $v1, $v1, 8 */
	.word	0x00009025	/* move        $s2, $zero */
	.word	0x04610002	/* bgez        $v1, . + 4 + (0x2 << 2) */
	.word	0x0060B025	/* move        $s6, $v1 */
	.word	0x0016B023	/* negu        $s6, $s6 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42E2D4	/* lw          $v0, -0x1D2C($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x00021203	/* sra         $v0, $v0, 8 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00404825	/* move        $t1, $v0 */
	.word	0x00094823	/* negu        $t1, $t1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635498	/* lw          $v1, 0x5498($v1) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x24630008	/* addiu       $v1, $v1, 0x8 */
	.word	0x186000D7	/* blez        $v1, . + 4 + (0xD7 << 2) */
	.word	0x00828821	/* addu        $s1, $a0, $v0 */
	.word	0x3C0B40FF	/* lui         $t3, 0x40FF */
	.word	0x3C1300FF	/* lui         $s3, 0xFF */
	.word	0x3673FFFF	/* ori         $s3, $s3, 0xFFFF */
	.word	0x356BFFFF	/* ori         $t3, $t3, 0xFFFF */
	.word	0x240E0003	/* addiu       $t6, $zero, 0x3 */
	.word	0x240D0040	/* addiu       $t5, $zero, 0x40 */
	.word	0x240C0140	/* addiu       $t4, $zero, 0x140 */
	.word	0x3C1EFF00	/* lui         $fp, 0xFF00 */
	.word	0x3C0F5200	/* lui         $t7, 0x5200 */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0x26300004	/* addiu       $s0, $s1, 0x4 */
	.word	0x3242000F	/* andi        $v0, $s2, 0xF */
	.word	0x14400010	/* bnez        $v0, . + 4 + (0x10 << 2) */
	.word	0x02401025	/* move        $v0, $s2 */
	.word	0x000A1080	/* sll         $v0, $t2, 2 */
	.word	0x3C038015	/* lui         $v1, 0x8015 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C22EAD0	/* lw          $v0, -0x1530($at) */
	.word	0x8C63E2D0	/* lw          $v1, -0x1D30($v1) */
	.word	0x254A0001	/* addiu       $t2, $t2, 0x1 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031A03	/* sra         $v1, $v1, 8 */
	.word	0x0120B025	/* move        $s6, $t1 */
	.word	0x04610002	/* bgez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00604825	/* move        $t1, $v1 */
	.word	0x00094823	/* negu        $t1, $t1 */
	.word	0x02401025	/* move        $v0, $s2 */
	.word	0x01362023	/* subu        $a0, $t1, $s6 */
	.word	0xA20EFFFF	/* sb          $t6, -0x1($s0) */
	.word	0x06410002	/* bgez        $s2, . + 4 + (0x2 << 2) */
	.word	0xA20D0003	/* sb          $t5, 0x3($s0) */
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
	.word	0x01841023	/* subu        $v0, $t4, $a0 */
	.word	0xA6020004	/* sh          $v0, 0x4($s0) */
	.word	0xA6020008	/* sh          $v0, 0x8($s0) */
	.word	0xA6120006	/* sh          $s2, 0x6($s0) */
	.word	0xA612000A	/* sh          $s2, 0xA($s0) */
	.word	0xAE0B0000	/* sw          $t3, 0x0($s0) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x00531024	/* and         $v0, $v0, $s3 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x02331824	/* and         $v1, $s1, $s3 */
	.word	0x005E1024	/* and         $v0, $v0, $fp */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAEA20000	/* sw          $v0, 0x0($s5) */
	.word	0x24840140	/* addiu       $a0, $a0, 0x140 */
	.word	0xA20D0013	/* sb          $t5, 0x13($s0) */
	.word	0xAE0B0010	/* sw          $t3, 0x10($s0) */
	.word	0xA6040014	/* sh          $a0, 0x14($s0) */
	.word	0xA6040018	/* sh          $a0, 0x18($s0) */
	.word	0xA612001A	/* sh          $s2, 0x1A($s0) */
	.word	0xA6120016	/* sh          $s2, 0x16($s0) */
	.word	0xA20E000F	/* sb          $t6, 0xF($s0) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x8E230010	/* lw          $v1, 0x10($s1) */
	.word	0x00531024	/* and         $v0, $v0, $s3 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE230010	/* sw          $v1, 0x10($s1) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x26310010	/* addiu       $s1, $s1, 0x10 */
	.word	0x02331824	/* and         $v1, $s1, $s3 */
	.word	0x005E1024	/* and         $v0, $v0, $fp */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAEA20000	/* sw          $v0, 0x0($s5) */
	.word	0x26100010	/* addiu       $s0, $s0, 0x10 */
	.word	0x26100010	/* addiu       $s0, $s0, 0x10 */
	.word	0x32420007	/* andi        $v0, $s2, 0x7 */
	.word	0x2654FFF8	/* addiu       $s4, $s2, -0x8 */
	.word	0x14400021	/* bnez        $v0, . + 4 + (0x21 << 2) */
	.word	0x26310010	/* addiu       $s1, $s1, 0x10 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.word	0xAFA70020	/* sw          $a3, 0x20($sp) */
	.word	0xAFA90028	/* sw          $t1, 0x28($sp) */
	.word	0xAFAA002C	/* sw          $t2, 0x2C($sp) */
	.word	0xAFAB0030	/* sw          $t3, 0x30($sp) */
	.word	0xAFAC0034	/* sw          $t4, 0x34($sp) */
	.word	0xAFAD0038	/* sw          $t5, 0x38($sp) */
	.word	0xAFAE003C	/* sw          $t6, 0x3C($sp) */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAFAF0040	/* sw          $t7, 0x40($sp) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE30	/* lw          $v0, -0x51D0($v0) */
	.word	0x8C84AE28	/* lw          $a0, -0x51D8($a0) */
	.word	0x00031A00	/* sll         $v1, $v1, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0x8FAF0040	/* lw          $t7, 0x40($sp) */
	.word	0x8FAE003C	/* lw          $t6, 0x3C($sp) */
	.word	0x8FAD0038	/* lw          $t5, 0x38($sp) */
	.word	0x8FAC0034	/* lw          $t4, 0x34($sp) */
	.word	0x8FAB0030	/* lw          $t3, 0x30($sp) */
	.word	0x8FAA002C	/* lw          $t2, 0x2C($sp) */
	.word	0x8FA90028	/* lw          $t1, 0x28($sp) */
	.word	0x8FA70020	/* lw          $a3, 0x20($sp) */
	.word	0x00824025	/* or          $t0, $a0, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x8CA5530C	/* lw          $a1, 0x530C($a1) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x3404C000	/* ori         $a0, $zero, 0xC000 */
	.word	0x00E42021	/* addu        $a0, $a3, $a0 */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0x00A42021	/* addu        $a0, $a1, $a0 */
	.word	0x3402C014	/* ori         $v0, $zero, 0xC014 */
	.word	0x00E21021	/* addu        $v0, $a3, $v0 */
	.word	0x24030050	/* addiu       $v1, $zero, 0x50 */
	.word	0x24060004	/* addiu       $a2, $zero, 0x4 */
	.word	0xA0860003	/* sb          $a2, 0x3($a0) */
	.word	0xA0830007	/* sb          $v1, 0x7($a0) */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0xA0A60003	/* sb          $a2, 0x3($a1) */
	.word	0xA0A30007	/* sb          $v1, 0x7($a1) */
	.word	0xA20D0003	/* sb          $t5, 0x3($s0) */
	.word	0xA20EFFFF	/* sb          $t6, -0x1($s0) */
	.word	0x01971023	/* subu        $v0, $t4, $s7 */
	.word	0x00561023	/* subu        $v0, $v0, $s6 */
	.word	0xA4820008	/* sh          $v0, 0x8($a0) */
	.word	0x01961023	/* subu        $v0, $t4, $s6 */
	.word	0xA4820010	/* sh          $v0, 0x10($a0) */
	.word	0x26C20140	/* addiu       $v0, $s6, 0x140 */
	.word	0xAC88000C	/* sw          $t0, 0xC($a0) */
	.word	0xAC8F0004	/* sw          $t7, 0x4($a0) */
	.word	0xA4940012	/* sh          $s4, 0x12($a0) */
	.word	0xA494000A	/* sh          $s4, 0xA($a0) */
	.word	0xA4A20008	/* sh          $v0, 0x8($a1) */
	.word	0x26E20140	/* addiu       $v0, $s7, 0x140 */
	.word	0x02C21021	/* addu        $v0, $s6, $v0 */
	.word	0xA4A20010	/* sh          $v0, 0x10($a1) */
	.word	0x010F1025	/* or          $v0, $t0, $t7 */
	.word	0xACA20004	/* sw          $v0, 0x4($a1) */
	.word	0x24020141	/* addiu       $v0, $zero, 0x141 */
	.word	0x00561023	/* subu        $v0, $v0, $s6 */
	.word	0xACA0000C	/* sw          $zero, 0xC($a1) */
	.word	0xA4B40012	/* sh          $s4, 0x12($a1) */
	.word	0xA4B4000A	/* sh          $s4, 0xA($a1) */
	.word	0xA6020004	/* sh          $v0, 0x4($s0) */
	.word	0x26C2013F	/* addiu       $v0, $s6, 0x13F */
	.word	0xA6020008	/* sh          $v0, 0x8($s0) */
	.word	0x3C024200	/* lui         $v0, 0x4200 */
	.word	0x01021025	/* or          $v0, $t0, $v0 */
	.word	0xAE020000	/* sw          $v0, 0x0($s0) */
	.word	0xA614000A	/* sh          $s4, 0xA($s0) */
	.word	0xA6140006	/* sh          $s4, 0x6($s0) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x8C830000	/* lw          $v1, 0x0($a0) */
	.word	0x00531024	/* and         $v0, $v0, $s3 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAC830000	/* sw          $v1, 0x0($a0) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x00932024	/* and         $a0, $a0, $s3 */
	.word	0x005E1024	/* and         $v0, $v0, $fp */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0xAEA20000	/* sw          $v0, 0x0($s5) */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x00531024	/* and         $v0, $v0, $s3 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x00B32824	/* and         $a1, $a1, $s3 */
	.word	0x005E1024	/* and         $v0, $v0, $fp */
	.word	0x00451025	/* or          $v0, $v0, $a1 */
	.word	0xAEA20000	/* sw          $v0, 0x0($s5) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x00531024	/* and         $v0, $v0, $s3 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425498	/* lw          $v0, 0x5498($v0) */
	.word	0x8EA30000	/* lw          $v1, 0x0($s5) */
	.word	0x02332024	/* and         $a0, $s1, $s3 */
	.word	0x26520001	/* addiu       $s2, $s2, 0x1 */
	.word	0x24420008	/* addiu       $v0, $v0, 0x8 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x0242102A	/* slt         $v0, $s2, $v0 */
	.word	0x26310010	/* addiu       $s1, $s1, 0x10 */
	.word	0x24E70028	/* addiu       $a3, $a3, 0x28 */
	.word	0x26100010	/* addiu       $s0, $s0, 0x10 */
	.word	0x1440FF36	/* bnez        $v0, . + 4 + (-0xCA << 2) */
	.word	0xAEA30000	/* sw          $v1, 0x0($s5) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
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
	.globl	func_800482B0
func_800482B0:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635498	/* lw          $v1, 0x5498($v1) */
	.word	0x3C028888	/* lui         $v0, 0x8888 */
	.word	0x34428889	/* ori         $v0, $v0, 0x8889 */
	.word	0x2463001D	/* addiu       $v1, $v1, 0x1D */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x27BDFF60	/* addiu       $sp, $sp, -0xA0 */
	.word	0xAFB60098	/* sw          $s6, 0x98($sp) */
	.word	0xAFB3008C	/* sw          $s3, 0x8C($sp) */
	.word	0x0080C025	/* move        $t8, $a0 */
	.word	0x27A40074	/* addiu       $a0, $sp, 0x74 */
	.word	0xAFB7009C	/* sw          $s7, 0x9C($sp) */
	.word	0xAFB50094	/* sw          $s5, 0x94($sp) */
	.word	0xAFB40090	/* sw          $s4, 0x90($sp) */
	.word	0xAFB20088	/* sw          $s2, 0x88($sp) */
	.word	0xAFB10084	/* sw          $s1, 0x84($sp) */
	.word	0xAFB00080	/* sw          $s0, 0x80($sp) */
	.word	0x0000B010	/* mfhi        $s6 */
	.word	0x02C31021	/* addu        $v0, $s6, $v1 */
	.word	0x00021103	/* sra         $v0, $v0, 4 */
	.word	0x00031FC3	/* sra         $v1, $v1, 31 */
	.word	0x00439823	/* subu        $s3, $v0, $v1 */
	.word	0x00007825	/* move        $t7, $zero */
	.word	0x24190040	/* addiu       $t9, $zero, 0x40 */
	.word	0x2407001D	/* addiu       $a3, $zero, 0x1D */
	.word	0xAC800000	/* sw          $zero, 0x0($a0) */
	.word	0x24E7FFFF	/* addiu       $a3, $a3, -0x1 */
	.word	0x04E1FFFD	/* bgez        $a3, . + 4 + (-0x3 << 2) */
	.word	0x2484FFFC	/* addiu       $a0, $a0, -0x4 */
	.word	0x3C170001	/* lui         $s7, 0x1 */
	.word	0x3C11800B	/* lui         $s1, 0x800B */
	.word	0x0013B7C2	/* srl         $s6, $s3, 31 */
	.word	0x3C128015	/* lui         $s2, 0x8015 */
	.word	0x2652E2D0	/* addiu       $s2, $s2, -0x1D30 */
	.word	0xAFB60078	/* sw          $s6, 0x78($sp) */
	.word	0x263178A8	/* addiu       $s1, $s1, 0x78A8 */
	.word	0x36F7E000	/* ori         $s7, $s7, 0xE000 */
	.word	0x00007025	/* move        $t6, $zero */
	.word	0x24150005	/* addiu       $s5, $zero, 0x5 */
	.word	0x24140028	/* addiu       $s4, $zero, 0x28 */
	.word	0x000E1080	/* sll         $v0, $t6, 2 */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C22EAD0	/* lw          $v0, -0x1530($at) */
	.word	0x8E430000	/* lw          $v1, 0x0($s2) */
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
	.word	0x25C20001	/* addiu       $v0, $t6, 0x1 */
	.word	0x3042000F	/* andi        $v0, $v0, 0xF */
	.word	0x1440006C	/* bnez        $v0, . + 4 + (0x6C << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FB60078	/* lw          $s6, 0x78($sp) */
	.word	0x3C0A00FF	/* lui         $t2, 0xFF */
	.word	0x02761021	/* addu        $v0, $s3, $s6 */
	.word	0x00026043	/* sra         $t4, $v0, 1 */
	.word	0x000F1040	/* sll         $v0, $t7, 1 */
	.word	0x004F1021	/* addu        $v0, $v0, $t7 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00574821	/* addu        $t1, $v0, $s7 */
	.word	0x354AFFFF	/* ori         $t2, $t2, 0xFFFF */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0x272DFFF6	/* addiu       $t5, $t9, -0xA */
	.word	0x272B001A	/* addiu       $t3, $t9, 0x1A */
	.word	0x3C10FF00	/* lui         $s0, 0xFF00 */
	.word	0x03A04025	/* move        $t0, $sp */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x00000000	/* nop */
	.word	0x10400055	/* beqz        $v0, . + 4 + (0x55 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x25EF0001	/* addiu       $t7, $t7, 0x1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00693021	/* addu        $a2, $v1, $t1 */
	.word	0xA0D50003	/* sb          $s5, 0x3($a2) */
	.word	0xA0D40007	/* sb          $s4, 0x7($a2) */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x00000000	/* nop */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x28620011	/* slti        $v0, $v1, 0x11 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x25290018	/* addiu       $t1, $t1, 0x18 */
	.word	0x24030010	/* addiu       $v1, $zero, 0x10 */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x00000000	/* nop */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2442000F	/* addiu       $v0, $v0, 0xF */
	.word	0x00021103	/* sra         $v0, $v0, 4 */
	.word	0xA0C20004	/* sb          $v0, 0x4($a2) */
	.word	0x8E220004	/* lw          $v0, 0x4($s1) */
	.word	0x00000000	/* nop */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2442000F	/* addiu       $v0, $v0, 0xF */
	.word	0x00021103	/* sra         $v0, $v0, 4 */
	.word	0xA0C20005	/* sb          $v0, 0x5($a2) */
	.word	0x8E220008	/* lw          $v0, 0x8($s1) */
	.word	0x00000000	/* nop */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x04A10002	/* bgez        $a1, . + 4 + (0x2 << 2) */
	.word	0x24E2FFF1	/* addiu       $v0, $a3, -0xF */
	.word	0x24A5000F	/* addiu       $a1, $a1, 0xF */
	.word	0x00530018	/* mult        $v0, $s3 */
	.word	0x90C30007	/* lbu         $v1, 0x7($a2) */
	.word	0x00051103	/* sra         $v0, $a1, 4 */
	.word	0x34630002	/* ori         $v1, $v1, 0x2 */
	.word	0xA0C30007	/* sb          $v1, 0x7($a2) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0xA0C20006	/* sb          $v0, 0x6($a2) */
	.word	0xA4CD0008	/* sh          $t5, 0x8($a2) */
	.word	0xA4CB000C	/* sh          $t3, 0xC($a2) */
	.word	0xA4CD0010	/* sh          $t5, 0x10($a2) */
	.word	0xA4CB0014	/* sh          $t3, 0x14($a2) */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x0000B012	/* mflo        $s6 */
	.word	0x00761823	/* subu        $v1, $v1, $s6 */
	.word	0x2462FFF6	/* addiu       $v0, $v1, -0xA */
	.word	0x2463000A	/* addiu       $v1, $v1, 0xA */
	.word	0x006C1821	/* addu        $v1, $v1, $t4 */
	.word	0x004C1023	/* subu        $v0, $v0, $t4 */
	.word	0xA4C2000A	/* sh          $v0, 0xA($a2) */
	.word	0xA4C2000E	/* sh          $v0, 0xE($a2) */
	.word	0xA4C30012	/* sh          $v1, 0x12($a2) */
	.word	0xA4C30016	/* sh          $v1, 0x16($a2) */
	.word	0x8F020000	/* lw          $v0, 0x0($t8) */
	.word	0x8CC40000	/* lw          $a0, 0x0($a2) */
	.word	0x004A1024	/* and         $v0, $v0, $t2 */
	.word	0x00902024	/* and         $a0, $a0, $s0 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0xACC40000	/* sw          $a0, 0x0($a2) */
	.word	0x8F020000	/* lw          $v0, 0x0($t8) */
	.word	0x00CA1824	/* and         $v1, $a2, $t2 */
	.word	0x00501024	/* and         $v0, $v0, $s0 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAF020000	/* sw          $v0, 0x0($t8) */
	.word	0xAD000000	/* sw          $zero, 0x0($t0) */
	.word	0x24E70001	/* addiu       $a3, $a3, 0x1 */
	.word	0x28E2001E	/* slti        $v0, $a3, 0x1E */
	.word	0x1440FFA5	/* bnez        $v0, . + 4 + (-0x5B << 2) */
	.word	0x25080004	/* addiu       $t0, $t0, 0x4 */
	.word	0x27390010	/* addiu       $t9, $t9, 0x10 */
	.word	0x25CE0001	/* addiu       $t6, $t6, 0x1 */
	.word	0x29C20200	/* slti        $v0, $t6, 0x200 */
	.word	0x1440FF79	/* bnez        $v0, . + 4 + (-0x87 << 2) */
	.word	0x26520004	/* addiu       $s2, $s2, 0x4 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B28	/* ori         $a0, $a0, 0x8B28 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8F030000	/* lw          $v1, 0x0($t8) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00852024	/* and         $a0, $a0, $a1 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8F030000	/* lw          $v1, 0x0($t8) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAF030000	/* sw          $v1, 0x0($t8) */
	.word	0x8FB00080	/* lw          $s0, 0x80($sp) */
	.word	0x8FB10084	/* lw          $s1, 0x84($sp) */
	.word	0x8FB20088	/* lw          $s2, 0x88($sp) */
	.word	0x8FB3008C	/* lw          $s3, 0x8C($sp) */
	.word	0x8FB40090	/* lw          $s4, 0x90($sp) */
	.word	0x8FB50094	/* lw          $s5, 0x94($sp) */
	.word	0x8FB60098	/* lw          $s6, 0x98($sp) */
	.word	0x8FB7009C	/* lw          $s7, 0x9C($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD00A0	/* addiu       $sp, $sp, 0xA0 */
	.globl	func_8004860C
func_8004860C:
	.word	0x3C08800B	/* lui         $t0, 0x800B */
	.word	0x3C0C00FF	/* lui         $t4, 0xFF */
	.word	0x3C0A8015	/* lui         $t2, 0x8015 */
	.word	0x3C098015	/* lui         $t1, 0x8015 */
	.word	0x2529E2D0	/* addiu       $t1, $t1, -0x1D30 */
	.word	0x254AEAD0	/* addiu       $t2, $t2, -0x1530 */
	.word	0x358CFFFF	/* ori         $t4, $t4, 0xFFFF */
	.word	0x250878A8	/* addiu       $t0, $t0, 0x78A8 */
	.word	0x00806825	/* move        $t5, $a0 */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0x24180004	/* addiu       $t8, $zero, 0x4 */
	.word	0x240F0050	/* addiu       $t7, $zero, 0x50 */
	.word	0x3C0EFF00	/* lui         $t6, 0xFF00 */
	.word	0x340BC000	/* ori         $t3, $zero, 0xC000 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x8D240000	/* lw          $a0, 0x0($t1) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8D450000	/* lw          $a1, 0x0($t2) */
	.word	0x006B3021	/* addu        $a2, $v1, $t3 */
	.word	0xA0D80003	/* sb          $t8, 0x3($a2) */
	.word	0xA0CF0007	/* sb          $t7, 0x7($a2) */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x00852021	/* addu        $a0, $a0, $a1 */
	.word	0xA0C20004	/* sb          $v0, 0x4($a2) */
	.word	0x8D020004	/* lw          $v0, 0x4($t0) */
	.word	0x000429C3	/* sra         $a1, $a0, 7 */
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
	.word	0x28A2FF01	/* slti        $v0, $a1, -0xFF */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x28A20100	/* slti        $v0, $a1, 0x100 */
	.word	0x080121BC	/* j           func_800486F0 */
	.word	0x2405FF01	/* addiu       $a1, $zero, -0xFF */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240500FF	/* addiu       $a1, $zero, 0xFF */
	.globl	func_800486F0
func_800486F0:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x24E20040	/* addiu       $v0, $a3, 0x40 */
	.word	0xA4C3000A	/* sh          $v1, 0xA($a2) */
	.word	0x00651821	/* addu        $v1, $v1, $a1 */
	.word	0xA4C30012	/* sh          $v1, 0x12($a2) */
	.word	0xA4C20008	/* sh          $v0, 0x8($a2) */
	.word	0xA4C20010	/* sh          $v0, 0x10($a2) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x8CC40000	/* lw          $a0, 0x0($a2) */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x008E2024	/* and         $a0, $a0, $t6 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0xACC40000	/* sw          $a0, 0x0($a2) */
	.word	0x8DA30000	/* lw          $v1, 0x0($t5) */
	.word	0x00CC1024	/* and         $v0, $a2, $t4 */
	.word	0x006E1824	/* and         $v1, $v1, $t6 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x24E70001	/* addiu       $a3, $a3, 0x1 */
	.word	0x28E20200	/* slti        $v0, $a3, 0x200 */
	.word	0x256B0014	/* addiu       $t3, $t3, 0x14 */
	.word	0x254A0004	/* addiu       $t2, $t2, 0x4 */
	.word	0x25290004	/* addiu       $t1, $t1, 0x4 */
	.word	0x1440FFBD	/* bnez        $v0, . + 4 + (-0x43 << 2) */
	.word	0xADA30000	/* sw          $v1, 0x0($t5) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_8004875C
func_8004875C:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635434	/* lw          $v1, 0x5434($v1) */
	.word	0x27BDFFF8	/* addiu       $sp, $sp, -0x8 */
	.word	0x00807025	/* move        $t6, $a0 */
	.word	0x1060000D	/* beqz        $v1, . + 4 + (0xD << 2) */
	.word	0xAFB00000	/* sw          $s0, 0x0($sp) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x14620017	/* bne         $v1, $v0, . + 4 + (0x17 << 2) */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635490	/* lw          $v1, 0x5490($v1) */
	.word	0x3C0451EB	/* lui         $a0, 0x51EB */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021100	/* sll         $v0, $v0, 4 */
	.word	0x3484851F	/* ori         $a0, $a0, 0x851F */
	.word	0x080121F0	/* j           func_800487C0 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635490	/* lw          $v1, 0x5490($v1) */
	.word	0x3C0451EB	/* lui         $a0, 0x51EB */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x3484851F	/* ori         $a0, $a0, 0x851F */
	.globl	func_800487C0
func_800487C0:
	.word	0x00440018	/* mult        $v0, $a0 */
	.word	0x000217C3	/* sra         $v0, $v0, 31 */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0x00008010	/* mfhi        $s0 */
	.word	0x00101943	/* sra         $v1, $s0, 5 */
	.word	0x00626823	/* subu        $t5, $v1, $v0 */
	.word	0x3C0C800B	/* lui         $t4, 0x800B */
	.word	0x3C0B00FF	/* lui         $t3, 0xFF */
	.word	0x3C098015	/* lui         $t1, 0x8015 */
	.word	0x3C088015	/* lui         $t0, 0x8015 */
	.word	0x2508E2D0	/* addiu       $t0, $t0, -0x1D30 */
	.word	0x2529EAD0	/* addiu       $t1, $t1, -0x1530 */
	.word	0x356BFFFF	/* ori         $t3, $t3, 0xFFFF */
	.word	0x258C78A8	/* addiu       $t4, $t4, 0x78A8 */
	.word	0x24190004	/* addiu       $t9, $zero, 0x4 */
	.word	0x24180050	/* addiu       $t8, $zero, 0x50 */
	.word	0x3C0FFF00	/* lui         $t7, 0xFF00 */
	.word	0x340AC000	/* ori         $t2, $zero, 0xC000 */
	.word	0x8D030000	/* lw          $v1, 0x0($t0) */
	.word	0x8D220000	/* lw          $v0, 0x0($t1) */
	.word	0x00000000	/* nop */
	.word	0x00623021	/* addu        $a2, $v1, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x000611C3	/* sra         $v0, $a2, 7 */
	.word	0x24460080	/* addiu       $a2, $v0, 0x80 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x006A2821	/* addu        $a1, $v1, $t2 */
	.word	0xA0B90003	/* sb          $t9, 0x3($a1) */
	.word	0x04C10003	/* bgez        $a2, . + 4 + (0x3 << 2) */
	.word	0xA0B80007	/* sb          $t8, 0x7($a1) */
	.word	0x0801221E	/* j           func_80048878 */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x28C20100	/* slti        $v0, $a2, 0x100 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240600FF	/* addiu       $a2, $zero, 0xFF */
	.globl	func_80048878
func_80048878:
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0xA0A60005	/* sb          $a2, 0x5($a1) */
	.word	0xA0A20004	/* sb          $v0, 0x4($a1) */
	.word	0x8D820008	/* lw          $v0, 0x8($t4) */
	.word	0xA0A6000C	/* sb          $a2, 0xC($a1) */
	.word	0xA0A20006	/* sb          $v0, 0x6($a1) */
	.word	0x8D82001C	/* lw          $v0, 0x1C($t4) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0xA0A2000D	/* sb          $v0, 0xD($a1) */
	.word	0x8D820020	/* lw          $v0, 0x20($t4) */
	.word	0x8CA40000	/* lw          $a0, 0x0($a1) */
	.word	0xA0A2000E	/* sb          $v0, 0xE($a1) */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x24E20040	/* addiu       $v0, $a3, 0x40 */
	.word	0xA4A20008	/* sh          $v0, 0x8($a1) */
	.word	0xA4A20010	/* sh          $v0, 0x10($a1) */
	.word	0x006D1023	/* subu        $v0, $v1, $t5 */
	.word	0x006D1821	/* addu        $v1, $v1, $t5 */
	.word	0xA4A30012	/* sh          $v1, 0x12($a1) */
	.word	0xA4A2000A	/* sh          $v0, 0xA($a1) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x008F2024	/* and         $a0, $a0, $t7 */
	.word	0x004B1024	/* and         $v0, $v0, $t3 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0xACA40000	/* sw          $a0, 0x0($a1) */
	.word	0x8DC30000	/* lw          $v1, 0x0($t6) */
	.word	0x00AB1024	/* and         $v0, $a1, $t3 */
	.word	0x006F1824	/* and         $v1, $v1, $t7 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x24E70001	/* addiu       $a3, $a3, 0x1 */
	.word	0x28E20200	/* slti        $v0, $a3, 0x200 */
	.word	0x254A0014	/* addiu       $t2, $t2, 0x14 */
	.word	0x25290004	/* addiu       $t1, $t1, 0x4 */
	.word	0x25080004	/* addiu       $t0, $t0, 0x4 */
	.word	0x1440FFC1	/* bnez        $v0, . + 4 + (-0x3F << 2) */
	.word	0xADC30000	/* sw          $v1, 0x0($t6) */
	.word	0x8FB00000	/* lw          $s0, 0x0($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0008	/* addiu       $sp, $sp, 0x8 */
	.globl	func_80048914
func_80048914:
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x3C0B00FF	/* lui         $t3, 0xFF */
	.word	0x3C098015	/* lui         $t1, 0x8015 */
	.word	0x3C088015	/* lui         $t0, 0x8015 */
	.word	0x2508E2D0	/* addiu       $t0, $t0, -0x1D30 */
	.word	0x2529EAD0	/* addiu       $t1, $t1, -0x1530 */
	.word	0x356BFFFF	/* ori         $t3, $t3, 0xFFFF */
	.word	0x24E778A8	/* addiu       $a3, $a3, 0x78A8 */
	.word	0x00806025	/* move        $t4, $a0 */
	.word	0x00006825	/* move        $t5, $zero */
	.word	0x24190004	/* addiu       $t9, $zero, 0x4 */
	.word	0x24180050	/* addiu       $t8, $zero, 0x50 */
	.word	0x240F0140	/* addiu       $t7, $zero, 0x140 */
	.word	0x3C0EFF00	/* lui         $t6, 0xFF00 */
	.word	0x340AC000	/* ori         $t2, $zero, 0xC000 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x8D040000	/* lw          $a0, 0x0($t0) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8D260000	/* lw          $a2, 0x0($t1) */
	.word	0x006A1821	/* addu        $v1, $v1, $t2 */
	.word	0xA0790003	/* sb          $t9, 0x3($v1) */
	.word	0xA0780007	/* sb          $t8, 0x7($v1) */
	.word	0x8CE20000	/* lw          $v0, 0x0($a3) */
	.word	0x00042183	/* sra         $a0, $a0, 6 */
	.word	0xA0620004	/* sb          $v0, 0x4($v1) */
	.word	0x8CE20004	/* lw          $v0, 0x4($a3) */
	.word	0x00063183	/* sra         $a2, $a2, 6 */
	.word	0xA0620005	/* sb          $v0, 0x5($v1) */
	.word	0x8CE20008	/* lw          $v0, 0x8($a3) */
	.word	0x24840140	/* addiu       $a0, $a0, 0x140 */
	.word	0xA0620006	/* sb          $v0, 0x6($v1) */
	.word	0x8CE20024	/* lw          $v0, 0x24($a3) */
	.word	0x8C650000	/* lw          $a1, 0x0($v1) */
	.word	0xA062000C	/* sb          $v0, 0xC($v1) */
	.word	0x8CE20028	/* lw          $v0, 0x28($a3) */
	.word	0x00AE2824	/* and         $a1, $a1, $t6 */
	.word	0xA062000D	/* sb          $v0, 0xD($v1) */
	.word	0x8CE2002C	/* lw          $v0, 0x2C($a3) */
	.word	0x25AD0001	/* addiu       $t5, $t5, 0x1 */
	.word	0xA062000E	/* sb          $v0, 0xE($v1) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0xA4640010	/* sh          $a0, 0x10($v1) */
	.word	0xA462000A	/* sh          $v0, 0xA($v1) */
	.word	0x00461021	/* addu        $v0, $v0, $a2 */
	.word	0xA4620012	/* sh          $v0, 0x12($v1) */
	.word	0xA46F0008	/* sh          $t7, 0x8($v1) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x25290004	/* addiu       $t1, $t1, 0x4 */
	.word	0x004B1024	/* and         $v0, $v0, $t3 */
	.word	0x00A22825	/* or          $a1, $a1, $v0 */
	.word	0xAC650000	/* sw          $a1, 0x0($v1) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x006B1824	/* and         $v1, $v1, $t3 */
	.word	0x004E1024	/* and         $v0, $v0, $t6 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD820000	/* sw          $v0, 0x0($t4) */
	.word	0x29A20200	/* slti        $v0, $t5, 0x200 */
	.word	0x25080004	/* addiu       $t0, $t0, 0x4 */
	.word	0x1440FFC9	/* bnez        $v0, . + 4 + (-0x37 << 2) */
	.word	0x254A0014	/* addiu       $t2, $t2, 0x14 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_80048A38
func_80048A38:
	.word	0x27BDFFA0	/* addiu       $sp, $sp, -0x60 */
	.word	0xAFB00038	/* sw          $s0, 0x38($sp) */
	.word	0x3C108015	/* lui         $s0, 0x8015 */
	.word	0x2610E2D0	/* addiu       $s0, $s0, -0x1D30 */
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
	.word	0x8C42EAD0	/* lw          $v0, -0x1530($v0) */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x0080B025	/* move        $s6, $a0 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425490	/* lw          $v0, 0x5490($v0) */
	.word	0x00038A43	/* sra         $s1, $v1, 9 */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0x02228821	/* addu        $s1, $s1, $v0 */
	.word	0x2404FC00	/* addiu       $a0, $zero, -0x400 */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0xAFA20020	/* sw          $v0, 0x20($sp) */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x2404FC00	/* addiu       $a0, $zero, -0x400 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x000612C3	/* sra         $v0, $a2, 11 */
	.word	0x24420140	/* addiu       $v0, $v0, 0x140 */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0xAFA60030	/* sw          $a2, 0x30($sp) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x3C12800B	/* lui         $s2, 0x800B */
	.word	0x8FB50010	/* lw          $s5, 0x10($sp) */
	.word	0x265278A8	/* addiu       $s2, $s2, 0x78A8 */
	.word	0x24140001	/* addiu       $s4, $zero, 0x1 */
	.word	0x2413FC08	/* addiu       $s3, $zero, -0x3F8 */
	.word	0x261E0004	/* addiu       $fp, $s0, 0x4 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x000612C3	/* sra         $v0, $a2, 11 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0xAFA20018	/* sw          $v0, 0x18($sp) */
	.word	0x8FA50018	/* lw          $a1, 0x18($sp) */
	.word	0x2417001C	/* addiu       $s7, $zero, 0x1C */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C060001	/* lui         $a2, 0x1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0x24060140	/* addiu       $a2, $zero, 0x140 */
	.word	0xA6060008	/* sh          $a2, 0x8($s0) */
	.word	0xA6050012	/* sh          $a1, 0x12($s0) */
	.word	0xA6150010	/* sh          $s5, 0x10($s0) */
	.word	0x00141880	/* sll         $v1, $s4, 2 */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0xA602000A	/* sh          $v0, 0xA($s0) */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x8C23EAD0	/* lw          $v1, -0x1530($at) */
	.word	0x8FC20000	/* lw          $v0, 0x0($fp) */
	.word	0x8FA60020	/* lw          $a2, 0x20($sp) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00028A43	/* sra         $s1, $v0, 9 */
	.word	0x02602025	/* move        $a0, $s3 */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0x02268821	/* addu        $s1, $s1, $a2 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x02602025	/* move        $a0, $s3 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x000612C3	/* sra         $v0, $a2, 11 */
	.word	0x00000000	/* nop */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x24550140	/* addiu       $s5, $v0, 0x140 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0xA6150018	/* sh          $s5, 0x18($s0) */
	.word	0x8E040000	/* lw          $a0, 0x0($s0) */
	.word	0x26940001	/* addiu       $s4, $s4, 0x1 */
	.word	0x26F7001C	/* addiu       $s7, $s7, 0x1C */
	.word	0x27DE0004	/* addiu       $fp, $fp, 0x4 */
	.word	0x26730008	/* addiu       $s3, $s3, 0x8 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x000612C3	/* sra         $v0, $a2, 11 */
	.word	0x00432821	/* addu        $a1, $v0, $v1 */
	.word	0xA605001A	/* sh          $a1, 0x1A($s0) */
	.word	0x8E420000	/* lw          $v0, 0x0($s2) */
	.word	0x3C06FF00	/* lui         $a2, 0xFF00 */
	.word	0xA2020004	/* sb          $v0, 0x4($s0) */
	.word	0x8E420004	/* lw          $v0, 0x4($s2) */
	.word	0x00862024	/* and         $a0, $a0, $a2 */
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
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0xAE040000	/* sw          $a0, 0x0($s0) */
	.word	0x8EC30000	/* lw          $v1, 0x0($s6) */
	.word	0x3C06FF00	/* lui         $a2, 0xFF00 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x8FA60030	/* lw          $a2, 0x30($sp) */
	.word	0x00000000	/* nop */
	.word	0x02061024	/* and         $v0, $s0, $a2 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x2A820200	/* slti        $v0, $s4, 0x200 */
	.word	0x1440FF9B	/* bnez        $v0, . + 4 + (-0x65 << 2) */
	.word	0xAEC30000	/* sw          $v1, 0x0($s6) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x24060140	/* addiu       $a2, $zero, 0x140 */
	.word	0xA4266008	/* sh          $a2, 0x6008($at) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA4356010	/* sh          $s5, 0x6010($at) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA4256012	/* sh          $a1, 0x6012($at) */
	.word	0x97A60010	/* lhu         $a2, 0x10($sp) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA4266018	/* sh          $a2, 0x6018($at) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x97A60018	/* lhu         $a2, 0x18($sp) */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA422600A	/* sh          $v0, 0x600A($at) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA426601A	/* sh          $a2, 0x601A($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278A8	/* lw          $v0, 0x78A8($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA0226004	/* sb          $v0, 0x6004($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278AC	/* lw          $v0, 0x78AC($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA0226005	/* sb          $v0, 0x6005($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA0226006	/* sb          $v0, 0x6006($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278CC	/* lw          $v0, 0x78CC($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA022600C	/* sb          $v0, 0x600C($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278D0	/* lw          $v0, 0x78D0($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA022600D	/* sb          $v0, 0x600D($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278D4	/* lw          $v0, 0x78D4($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA022600E	/* sb          $v0, 0x600E($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278CC	/* lw          $v0, 0x78CC($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA0226014	/* sb          $v0, 0x6014($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278D0	/* lw          $v0, 0x78D0($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA0226015	/* sb          $v0, 0x6015($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278D4	/* lw          $v0, 0x78D4($v0) */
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
	.globl	func_80048E74
func_80048E74:
	.word	0x3C09800B	/* lui         $t1, 0x800B */
	.word	0x3C0D00FF	/* lui         $t5, 0xFF */
	.word	0x3C0B8015	/* lui         $t3, 0x8015 */
	.word	0x3C0A8015	/* lui         $t2, 0x8015 */
	.word	0x254AE2D0	/* addiu       $t2, $t2, -0x1D30 */
	.word	0x256BEAD0	/* addiu       $t3, $t3, -0x1530 */
	.word	0x35ADFFFF	/* ori         $t5, $t5, 0xFFFF */
	.word	0x252978A8	/* addiu       $t1, $t1, 0x78A8 */
	.word	0x00807025	/* move        $t6, $a0 */
	.word	0x00004025	/* move        $t0, $zero */
	.word	0x24190004	/* addiu       $t9, $zero, 0x4 */
	.word	0x24180050	/* addiu       $t8, $zero, 0x50 */
	.word	0x3C0FFF00	/* lui         $t7, 0xFF00 */
	.word	0x340CC000	/* ori         $t4, $zero, 0xC000 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x8D450000	/* lw          $a1, 0x0($t2) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8D670000	/* lw          $a3, 0x0($t3) */
	.word	0x006C1821	/* addu        $v1, $v1, $t4 */
	.word	0xA0790003	/* sb          $t9, 0x3($v1) */
	.word	0xA0780007	/* sb          $t8, 0x7($v1) */
	.word	0x8D220000	/* lw          $v0, 0x0($t1) */
	.word	0x000529C3	/* sra         $a1, $a1, 7 */
	.word	0xA0620004	/* sb          $v0, 0x4($v1) */
	.word	0x8D220004	/* lw          $v0, 0x4($t1) */
	.word	0x000739C3	/* sra         $a3, $a3, 7 */
	.word	0xA0620005	/* sb          $v0, 0x5($v1) */
	.word	0x8D220008	/* lw          $v0, 0x8($t1) */
	.word	0x8C660000	/* lw          $a2, 0x0($v1) */
	.word	0xA0620006	/* sb          $v0, 0x6($v1) */
	.word	0x8D220024	/* lw          $v0, 0x24($t1) */
	.word	0x00CF3024	/* and         $a2, $a2, $t7 */
	.word	0xA062000C	/* sb          $v0, 0xC($v1) */
	.word	0x8D220028	/* lw          $v0, 0x28($t1) */
	.word	0x256B0004	/* addiu       $t3, $t3, 0x4 */
	.word	0xA062000D	/* sb          $v0, 0xD($v1) */
	.word	0x8D24002C	/* lw          $a0, 0x2C($t1) */
	.word	0x25020040	/* addiu       $v0, $t0, 0x40 */
	.word	0xA4620008	/* sh          $v0, 0x8($v1) */
	.word	0xA4620010	/* sh          $v0, 0x10($v1) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0xA064000E	/* sb          $a0, 0xE($v1) */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0x00452821	/* addu        $a1, $v0, $a1 */
	.word	0x00471021	/* addu        $v0, $v0, $a3 */
	.word	0xA4620012	/* sh          $v0, 0x12($v1) */
	.word	0xA465000A	/* sh          $a1, 0xA($v1) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x254A0004	/* addiu       $t2, $t2, 0x4 */
	.word	0x004D1024	/* and         $v0, $v0, $t5 */
	.word	0x00C23025	/* or          $a2, $a2, $v0 */
	.word	0xAC660000	/* sw          $a2, 0x0($v1) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x006D1824	/* and         $v1, $v1, $t5 */
	.word	0x004F1024	/* and         $v0, $v0, $t7 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xADC20000	/* sw          $v0, 0x0($t6) */
	.word	0x29020200	/* slti        $v0, $t0, 0x200 */
	.word	0x1440FFC8	/* bnez        $v0, . + 4 + (-0x38 << 2) */
	.word	0x258C0014	/* addiu       $t4, $t4, 0x14 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_80048F98
func_80048F98:
	.word	0x27BDFFF8	/* addiu       $sp, $sp, -0x8 */
	.word	0xAFB00000	/* sw          $s0, 0x0($sp) */
	.word	0x3C0A800B	/* lui         $t2, 0x800B */
	.word	0x3C0E00FF	/* lui         $t6, 0xFF */
	.word	0x3C0C8015	/* lui         $t4, 0x8015 */
	.word	0x3C0B8015	/* lui         $t3, 0x8015 */
	.word	0x256BE2D0	/* addiu       $t3, $t3, -0x1D30 */
	.word	0x258CEAD0	/* addiu       $t4, $t4, -0x1530 */
	.word	0x35CEFFFF	/* ori         $t6, $t6, 0xFFFF */
	.word	0x254A78CC	/* addiu       $t2, $t2, 0x78CC */
	.word	0x24100004	/* addiu       $s0, $zero, 0x4 */
	.word	0x00807825	/* move        $t7, $a0 */
	.word	0x00004825	/* move        $t1, $zero */
	.word	0x24190050	/* addiu       $t9, $zero, 0x50 */
	.word	0x3C18FF00	/* lui         $t8, 0xFF00 */
	.word	0x340DC000	/* ori         $t5, $zero, 0xC000 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x8D660000	/* lw          $a2, 0x0($t3) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8D880000	/* lw          $t0, 0x0($t4) */
	.word	0x006D1821	/* addu        $v1, $v1, $t5 */
	.word	0xA0700003	/* sb          $s0, 0x3($v1) */
	.word	0xA0790007	/* sb          $t9, 0x7($v1) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x00C83021	/* addu        $a2, $a2, $t0 */
	.word	0xA0620004	/* sb          $v0, 0x4($v1) */
	.word	0x8D420004	/* lw          $v0, 0x4($t2) */
	.word	0x000631C3	/* sra         $a2, $a2, 7 */
	.word	0xA0620005	/* sb          $v0, 0x5($v1) */
	.word	0x8D420008	/* lw          $v0, 0x8($t2) */
	.word	0x25240044	/* addiu       $a0, $t1, 0x44 */
	.word	0xA0620006	/* sb          $v0, 0x6($v1) */
	.word	0x8D42FFDC	/* lw          $v0, -0x24($t2) */
	.word	0x8C670000	/* lw          $a3, 0x0($v1) */
	.word	0xA062000C	/* sb          $v0, 0xC($v1) */
	.word	0x8D42FFE0	/* lw          $v0, -0x20($t2) */
	.word	0x00F83824	/* and         $a3, $a3, $t8 */
	.word	0xA062000D	/* sb          $v0, 0xD($v1) */
	.word	0x8D45FFE4	/* lw          $a1, -0x1C($t2) */
	.word	0x2522003C	/* addiu       $v0, $t1, 0x3C */
	.word	0xA4620008	/* sh          $v0, 0x8($v1) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0xA065000E	/* sb          $a1, 0xE($v1) */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0xA4640010	/* sh          $a0, 0x10($v1) */
	.word	0x00461021	/* addu        $v0, $v0, $a2 */
	.word	0xA462000A	/* sh          $v0, 0xA($v1) */
	.word	0x24420008	/* addiu       $v0, $v0, 0x8 */
	.word	0xA4620012	/* sh          $v0, 0x12($v1) */
	.word	0x8DE20000	/* lw          $v0, 0x0($t7) */
	.word	0x25290001	/* addiu       $t1, $t1, 0x1 */
	.word	0x004E1024	/* and         $v0, $v0, $t6 */
	.word	0x00E23825	/* or          $a3, $a3, $v0 */
	.word	0xAC670000	/* sw          $a3, 0x0($v1) */
	.word	0x8DE20000	/* lw          $v0, 0x0($t7) */
	.word	0x006E1824	/* and         $v1, $v1, $t6 */
	.word	0x00581024	/* and         $v0, $v0, $t8 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xADE20000	/* sw          $v0, 0x0($t7) */
	.word	0x29220200	/* slti        $v0, $t1, 0x200 */
	.word	0x258C0004	/* addiu       $t4, $t4, 0x4 */
	.word	0x256B0004	/* addiu       $t3, $t3, 0x4 */
	.word	0x1440FFC7	/* bnez        $v0, . + 4 + (-0x39 << 2) */
	.word	0x25AD0014	/* addiu       $t5, $t5, 0x14 */
	.word	0x8FB00000	/* lw          $s0, 0x0($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0008	/* addiu       $sp, $sp, 0x8 */
	.globl	func_800490CC
func_800490CC:
	.word	0x3C038015	/* lui         $v1, 0x8015 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x2442E2D0	/* addiu       $v0, $v0, -0x1D30 */
	.word	0x2463EAD0	/* addiu       $v1, $v1, -0x1530 */
	.word	0x246A0004	/* addiu       $t2, $v1, 0x4 */
	.word	0x24490004	/* addiu       $t1, $v0, 0x4 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x8C630000	/* lw          $v1, 0x0($v1) */
	.word	0x00806025	/* move        $t4, $a0 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x000211C3	/* sra         $v0, $v0, 7 */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x3C0B00FF	/* lui         $t3, 0xFF */
	.word	0x356BFFFF	/* ori         $t3, $t3, 0xFFFF */
	.word	0x24E778CC	/* addiu       $a3, $a3, 0x78CC */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x240F0004	/* addiu       $t7, $zero, 0x4 */
	.word	0x240E0050	/* addiu       $t6, $zero, 0x50 */
	.word	0x3C0DFF00	/* lui         $t5, 0xFF00 */
	.word	0x3408C000	/* ori         $t0, $zero, 0xC000 */
	.word	0x00432021	/* addu        $a0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x254A0004	/* addiu       $t2, $t2, 0x4 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84549C	/* lw          $a0, 0x549C($a0) */
	.word	0x000211C3	/* sra         $v0, $v0, 7 */
	.word	0x00442021	/* addu        $a0, $v0, $a0 */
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
	.word	0x1440FFC5	/* bnez        $v0, . + 4 + (-0x3B << 2) */
	.word	0x25080014	/* addiu       $t0, $t0, 0x14 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_80049220
func_80049220:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24425FA0	/* addiu       $v0, $v0, 0x5FA0 */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0x00808825	/* move        $s1, $a0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x26105DA0	/* addiu       $s0, $s0, 0x5DA0 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E75EA0	/* addiu       $a3, $a3, 0x5EA0 */
	.word	0x24A55CA0	/* addiu       $a1, $a1, 0x5CA0 */
	.word	0x02003025	/* move        $a2, $s0 */
	.word	0x244254F0	/* addiu       $v0, $v0, 0x54F0 */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0xAFBF0024	/* sw          $ra, 0x24($sp) */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0x0C0107FE	/* jal         func_80041FF8 */
	.word	0xAFA20014	/* sw          $v0, 0x14($sp) */
	.word	0x3C04800B	/* lui         $a0, 0x800B */
	.word	0x8C8478E8	/* lw          $a0, 0x78E8($a0) */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278EC	/* lw          $v0, 0x78EC($v0) */
	.word	0x8C6378E4	/* lw          $v1, 0x78E4($v1) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x3C023800	/* lui         $v0, 0x3800 */
	.word	0x00627825	/* or          $t7, $v1, $v0 */
	.word	0x3C04800B	/* lui         $a0, 0x800B */
	.word	0x8C8478F4	/* lw          $a0, 0x78F4($a0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6378F0	/* lw          $v1, 0x78F0($v1) */
	.word	0x8C4278F8	/* lw          $v0, 0x78F8($v0) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00626025	/* or          $t4, $v1, $v0 */
	.word	0x3C04800B	/* lui         $a0, 0x800B */
	.word	0x8C8478DC	/* lw          $a0, 0x78DC($a0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6378D8	/* lw          $v1, 0x78D8($v1) */
	.word	0x8C4278E0	/* lw          $v0, 0x78E0($v0) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x3C180001	/* lui         $t8, 0x1 */
	.word	0x02009025	/* move        $s2, $s0 */
	.word	0x3C0B00FF	/* lui         $t3, 0xFF */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00627025	/* or          $t6, $v1, $v0 */
	.word	0x356BFFFF	/* ori         $t3, $t3, 0xFFFF */
	.word	0x2410FF00	/* addiu       $s0, $zero, -0x100 */
	.word	0x37189800	/* ori         $t8, $t8, 0x9800 */
	.word	0x00004025	/* move        $t0, $zero */
	.word	0x24190008	/* addiu       $t9, $zero, 0x8 */
	.word	0x3C0DFF00	/* lui         $t5, 0xFF00 */
	.word	0x00081080	/* sll         $v0, $t0, 2 */
	.word	0x00521021	/* addu        $v0, $v0, $s2 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x00025040	/* sll         $t2, $v0, 1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x000810C0	/* sll         $v0, $t0, 3 */
	.word	0x00481021	/* addu        $v0, $v0, $t0 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00581021	/* addu        $v0, $v0, $t8 */
	.word	0x00624821	/* addu        $t1, $v1, $v0 */
	.word	0x01501024	/* and         $v0, $t2, $s0 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240A00FF	/* addiu       $t2, $zero, 0xFF */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA5549C	/* lw          $a1, 0x549C($a1) */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0x000818C0	/* sll         $v1, $t0, 3 */
	.word	0x00AA1021	/* addu        $v0, $a1, $t2 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x24660040	/* addiu       $a2, $v1, 0x40 */
	.word	0x00C21025	/* or          $v0, $a2, $v0 */
	.word	0xAD220008	/* sw          $v0, 0x8($t1) */
	.word	0x2462002E	/* addiu       $v0, $v1, 0x2E */
	.word	0x00052400	/* sll         $a0, $a1, 16 */
	.word	0x00AA2823	/* subu        $a1, $a1, $t2 */
	.word	0x00052C00	/* sll         $a1, $a1, 16 */
	.word	0x3042FFFF	/* andi        $v0, $v0, 0xFFFF */
	.word	0x24630052	/* addiu       $v1, $v1, 0x52 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0x00C53025	/* or          $a2, $a2, $a1 */
	.word	0xA1390003	/* sb          $t9, 0x3($t1) */
	.word	0xAD260020	/* sw          $a2, 0x20($t1) */
	.word	0xAD220010	/* sw          $v0, 0x10($t1) */
	.word	0xAD230018	/* sw          $v1, 0x18($t1) */
	.word	0xAD2E001C	/* sw          $t6, 0x1C($t1) */
	.word	0xAD2C0014	/* sw          $t4, 0x14($t1) */
	.word	0xAD2C000C	/* sw          $t4, 0xC($t1) */
	.word	0xAD2F0004	/* sw          $t7, 0x4($t1) */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x8D270000	/* lw          $a3, 0x0($t1) */
	.word	0x004B1024	/* and         $v0, $v0, $t3 */
	.word	0x00ED3824	/* and         $a3, $a3, $t5 */
	.word	0x00E23825	/* or          $a3, $a3, $v0 */
	.word	0xAD270000	/* sw          $a3, 0x0($t1) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x012B1024	/* and         $v0, $t1, $t3 */
	.word	0x006D1824	/* and         $v1, $v1, $t5 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x29020040	/* slti        $v0, $t0, 0x40 */
	.word	0x1440FFC1	/* bnez        $v0, . + 4 + (-0x3F << 2) */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.word	0x8FBF0024	/* lw          $ra, 0x24($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.globl	func_80049430
func_80049430:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24425FA0	/* addiu       $v0, $v0, 0x5FA0 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x00808025	/* move        $s0, $a0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C06800B	/* lui         $a2, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E75EA0	/* addiu       $a3, $a3, 0x5EA0 */
	.word	0x24C65DA0	/* addiu       $a2, $a2, 0x5DA0 */
	.word	0x24A55CA0	/* addiu       $a1, $a1, 0x5CA0 */
	.word	0x244254F0	/* addiu       $v0, $v0, 0x54F0 */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0xAFBF002C	/* sw          $ra, 0x2C($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0x0C0107FE	/* jal         func_80041FF8 */
	.word	0xAFA20014	/* sw          $v0, 0x14($sp) */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6378AC	/* lw          $v1, 0x78AC($v1) */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
	.word	0x8CA578A8	/* lw          $a1, 0x78A8($a1) */
	.word	0x00031A00	/* sll         $v1, $v1, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00A32825	/* or          $a1, $a1, $v1 */
	.word	0x00A22825	/* or          $a1, $a1, $v0 */
	.word	0x3C023800	/* lui         $v0, 0x3800 */
	.word	0x00A29025	/* or          $s2, $a1, $v0 */
	.word	0x3C04800B	/* lui         $a0, 0x800B */
	.word	0x8C8478D0	/* lw          $a0, 0x78D0($a0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6378CC	/* lw          $v1, 0x78CC($v1) */
	.word	0x8C4278D4	/* lw          $v0, 0x78D4($v0) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00626825	/* or          $t5, $v1, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635434	/* lw          $v1, 0x5434($v1) */
	.word	0x00000000	/* nop */
	.word	0x10600006	/* beqz        $v1, . + 4 + (0x6 << 2) */
	.word	0x00A0C825	/* move        $t9, $a1 */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x14620005	/* bne         $v1, $v0, . + 4 + (0x5 << 2) */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x08012544	/* j           func_80049510 */
	.word	0x24110047	/* addiu       $s1, $zero, 0x47 */
	.word	0x2411003C	/* addiu       $s1, $zero, 0x3C */
	.word	0x00003025	/* move        $a2, $zero */
	.globl	func_80049510
func_80049510:
	.word	0x3C0F800B	/* lui         $t7, 0x800B */
	.word	0x25EF5DA0	/* addiu       $t7, $t7, 0x5DA0 */
	.word	0x3C180001	/* lui         $t8, 0x1 */
	.word	0x3C0C00FF	/* lui         $t4, 0xFF */
	.word	0x358CFFFF	/* ori         $t4, $t4, 0xFFFF */
	.word	0x37189800	/* ori         $t8, $t8, 0x9800 */
	.word	0x25F40004	/* addiu       $s4, $t7, 0x4 */
	.word	0x24130008	/* addiu       $s3, $zero, 0x8 */
	.word	0x3C0EFF00	/* lui         $t6, 0xFF00 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x000658C0	/* sll         $t3, $a2, 3 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x01661021	/* addu        $v0, $t3, $a2 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00581021	/* addu        $v0, $v0, $t8 */
	.word	0x00624021	/* addu        $t0, $v1, $v0 */
	.word	0x00062080	/* sll         $a0, $a2, 2 */
	.word	0x008F1021	/* addu        $v0, $a0, $t7 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00713821	/* addu        $a3, $v1, $s1 */
	.word	0x00024840	/* sll         $t1, $v0, 1 */
	.word	0x00E9102A	/* slt         $v0, $a3, $t1 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00941021	/* addu        $v0, $a0, $s4 */
	.word	0x00E04825	/* move        $t1, $a3 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00025040	/* sll         $t2, $v0, 1 */
	.word	0x00EA102A	/* slt         $v0, $a3, $t2 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x25630044	/* addiu       $v1, $t3, 0x44 */
	.word	0x00E05025	/* move        $t2, $a3 */
	.word	0x00072400	/* sll         $a0, $a3, 16 */
	.word	0x00641025	/* or          $v0, $v1, $a0 */
	.word	0xAD020008	/* sw          $v0, 0x8($t0) */
	.word	0x00E91023	/* subu        $v0, $a3, $t1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x24C60001	/* addiu       $a2, $a2, 0x1 */
	.word	0x000648C0	/* sll         $t1, $a2, 3 */
	.word	0xAD030010	/* sw          $v1, 0x10($t0) */
	.word	0x25230044	/* addiu       $v1, $t1, 0x44 */
	.word	0x00EA1023	/* subu        $v0, $a3, $t2 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00642025	/* or          $a0, $v1, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xA1130003	/* sb          $s3, 0x3($t0) */
	.word	0xAD030020	/* sw          $v1, 0x20($t0) */
	.word	0xAD040018	/* sw          $a0, 0x18($t0) */
	.word	0xAD120004	/* sw          $s2, 0x4($t0) */
	.word	0xAD0D000C	/* sw          $t5, 0xC($t0) */
	.word	0xAD190014	/* sw          $t9, 0x14($t0) */
	.word	0xAD0D001C	/* sw          $t5, 0x1C($t0) */
	.word	0x8E020000	/* lw          $v0, 0x0($s0) */
	.word	0x8D050000	/* lw          $a1, 0x0($t0) */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00AE2824	/* and         $a1, $a1, $t6 */
	.word	0x00A22825	/* or          $a1, $a1, $v0 */
	.word	0xAD050000	/* sw          $a1, 0x0($t0) */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x010C1024	/* and         $v0, $t0, $t4 */
	.word	0x006E1824	/* and         $v1, $v1, $t6 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x28C2003F	/* slti        $v0, $a2, 0x3F */
	.word	0x1440FFBC	/* bnez        $v0, . + 4 + (-0x44 << 2) */
	.word	0xAE030000	/* sw          $v1, 0x0($s0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040001	/* lui         $a0, 0x1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x01261021	/* addu        $v0, $t1, $a2 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x34849800	/* ori         $a0, $a0, 0x9800 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x00624021	/* addu        $t0, $v1, $v0 */
	.word	0x24020038	/* addiu       $v0, $zero, 0x38 */
	.word	0xA1020007	/* sb          $v0, 0x7($t0) */
	.word	0x24030008	/* addiu       $v1, $zero, 0x8 */
	.word	0xA1030003	/* sb          $v1, 0x3($t0) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0xA1030003	/* sb          $v1, 0x3($t0) */
	.word	0x00511021	/* addu        $v0, $v0, $s1 */
	.word	0x00021C00	/* sll         $v1, $v0, 16 */
	.word	0x34640040	/* ori         $a0, $v1, 0x40 */
	.word	0x34630240	/* ori         $v1, $v1, 0x240 */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0xAD030010	/* sw          $v1, 0x10($t0) */
	.word	0x34430040	/* ori         $v1, $v0, 0x40 */
	.word	0xAD030018	/* sw          $v1, 0x18($t0) */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x34420240	/* ori         $v0, $v0, 0x240 */
	.word	0xAD020020	/* sw          $v0, 0x20($t0) */
	.word	0x246378A8	/* addiu       $v1, $v1, 0x78A8 */
	.word	0xAD040008	/* sw          $a0, 0x8($t0) */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x3C0400FF	/* lui         $a0, 0xFF */
	.word	0xA1020004	/* sb          $v0, 0x4($t0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278AC	/* lw          $v0, 0x78AC($v0) */
	.word	0x3484FFFF	/* ori         $a0, $a0, 0xFFFF */
	.word	0xA1020005	/* sb          $v0, 0x5($t0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0xA1020006	/* sb          $v0, 0x6($t0) */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0xA102000C	/* sb          $v0, 0xC($t0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278AC	/* lw          $v0, 0x78AC($v0) */
	.word	0x00000000	/* nop */
	.word	0xA102000D	/* sb          $v0, 0xD($t0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
	.word	0x00000000	/* nop */
	.word	0xA102000E	/* sb          $v0, 0xE($t0) */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0xA1020014	/* sb          $v0, 0x14($t0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278AC	/* lw          $v0, 0x78AC($v0) */
	.word	0x00000000	/* nop */
	.word	0xA1020015	/* sb          $v0, 0x15($t0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
	.word	0x00000000	/* nop */
	.word	0xA1020016	/* sb          $v0, 0x16($t0) */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x8D030000	/* lw          $v1, 0x0($t0) */
	.word	0xA102001C	/* sb          $v0, 0x1C($t0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278AC	/* lw          $v0, 0x78AC($v0) */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0xA102001D	/* sb          $v0, 0x1D($t0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
	.word	0x00000000	/* nop */
	.word	0xA102001E	/* sb          $v0, 0x1E($t0) */
	.word	0x8E020000	/* lw          $v0, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x00441024	/* and         $v0, $v0, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD030000	/* sw          $v1, 0x0($t0) */
	.word	0x8E020000	/* lw          $v0, 0x0($s0) */
	.word	0x01042024	/* and         $a0, $t0, $a0 */
	.word	0x00451024	/* and         $v0, $v0, $a1 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0xAE020000	/* sw          $v0, 0x0($s0) */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_800497DC
func_800497DC:
	.word	0x27BDFFC0	/* addiu       $sp, $sp, -0x40 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24425FA0	/* addiu       $v0, $v0, 0x5FA0 */
	.word	0xAFB00030	/* sw          $s0, 0x30($sp) */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0xAFB10034	/* sw          $s1, 0x34($sp) */
	.word	0x00808825	/* move        $s1, $a0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x26105DA0	/* addiu       $s0, $s0, 0x5DA0 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E75EA0	/* addiu       $a3, $a3, 0x5EA0 */
	.word	0x24A55CA0	/* addiu       $a1, $a1, 0x5CA0 */
	.word	0x02003025	/* move        $a2, $s0 */
	.word	0x244254F0	/* addiu       $v0, $v0, 0x54F0 */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0xAFBF0038	/* sw          $ra, 0x38($sp) */
	.word	0x0C010862	/* jal         func_80042188 */
	.word	0xAFA20014	/* sw          $v0, 0x14($sp) */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x24A555F0	/* addiu       $a1, $a1, 0x55F0 */
	.word	0x24C65608	/* addiu       $a2, $a2, 0x5608 */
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
	.word	0x15A0000A	/* bnez        $t5, . + 4 + (0xA << 2) */
	.word	0x000D1943	/* sra         $v1, $t5, 5 */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x240D0006	/* addiu       $t5, $zero, 0x6 */
	.word	0x000D1943	/* sra         $v1, $t5, 5 */
	.word	0xAFA2002C	/* sw          $v0, 0x2C($sp) */
	.word	0xAFA20028	/* sw          $v0, 0x28($sp) */
	.word	0xAFA20024	/* sw          $v0, 0x24($sp) */
	.word	0xAFA20020	/* sw          $v0, 0x20($sp) */
	.word	0xAFA2001C	/* sw          $v0, 0x1C($sp) */
	.word	0xAFA20018	/* sw          $v0, 0x18($sp) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84549C	/* lw          $a0, 0x549C($a0) */
	.word	0x286200F1	/* slti        $v0, $v1, 0xF1 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x24090040	/* addiu       $t1, $zero, 0x40 */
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
	.word	0x00835821	/* addu        $t3, $a0, $v1 */
	.word	0x3C10FF00	/* lui         $s0, 0xFF00 */
	.word	0x00005025	/* move        $t2, $zero */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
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
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x004A1021	/* addu        $v0, $v0, $t2 */
	.word	0xA0990003	/* sb          $t9, 0x3($a0) */
	.word	0xA0980007	/* sb          $t8, 0x7($a0) */
	.word	0x00063240	/* sll         $a2, $a2, 9 */
	.word	0x00CD001A	/* div         $zero, $a2, $t5 */
	.word	0x904278A8	/* lbu         $v0, 0x78A8($v0) */
	.word	0x24E70001	/* addiu       $a3, $a3, 0x1 */
	.word	0xA0820014	/* sb          $v0, 0x14($a0) */
	.word	0xA0820004	/* sb          $v0, 0x4($a0) */
	.word	0xA0A2000C	/* sb          $v0, 0xC($a1) */
	.word	0xA0A2001C	/* sb          $v0, 0x1C($a1) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x004A1021	/* addu        $v0, $v0, $t2 */
	.word	0x904278AC	/* lbu         $v0, 0x78AC($v0) */
	.word	0x25EF0048	/* addiu       $t7, $t7, 0x48 */
	.word	0xA0820015	/* sb          $v0, 0x15($a0) */
	.word	0xA0820005	/* sb          $v0, 0x5($a0) */
	.word	0xA0A2000D	/* sb          $v0, 0xD($a1) */
	.word	0xA0A2001D	/* sb          $v0, 0x1D($a1) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x004A1021	/* addu        $v0, $v0, $t2 */
	.word	0x904278B0	/* lbu         $v0, 0x78B0($v0) */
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
	.globl	func_80049B0C
func_80049B0C:
	.word	0x27BDFFA8	/* addiu       $sp, $sp, -0x58 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24425FA0	/* addiu       $v0, $v0, 0x5FA0 */
	.word	0xAFB00038	/* sw          $s0, 0x38($sp) */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0xAFB1003C	/* sw          $s1, 0x3C($sp) */
	.word	0x00808825	/* move        $s1, $a0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x26105DA0	/* addiu       $s0, $s0, 0x5DA0 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E75EA0	/* addiu       $a3, $a3, 0x5EA0 */
	.word	0x24A55CA0	/* addiu       $a1, $a1, 0x5CA0 */
	.word	0x02003025	/* move        $a2, $s0 */
	.word	0x244254F0	/* addiu       $v0, $v0, 0x54F0 */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0xAFBF0054	/* sw          $ra, 0x54($sp) */
	.word	0xAFB60050	/* sw          $s6, 0x50($sp) */
	.word	0xAFB5004C	/* sw          $s5, 0x4C($sp) */
	.word	0xAFB40048	/* sw          $s4, 0x48($sp) */
	.word	0xAFB30044	/* sw          $s3, 0x44($sp) */
	.word	0xAFB20040	/* sw          $s2, 0x40($sp) */
	.word	0x0C010862	/* jal         func_80042188 */
	.word	0xAFA20014	/* sw          $v0, 0x14($sp) */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x24A55620	/* addiu       $a1, $a1, 0x5620 */
	.word	0x24C65638	/* addiu       $a2, $a2, 0x5638 */
	.word	0x00007025	/* move        $t6, $zero */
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
	.word	0x15C20009	/* bne         $t6, $v0, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x24C60004	/* addiu       $a2, $a2, 0x4 */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x24A50004	/* addiu       $a1, $a1, 0x4 */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x0000B012	/* mflo        $s6 */
	.word	0xAC96FFFC	/* sw          $s6, -0x4($a0) */
	.word	0x00000000	/* nop */
	.word	0x25CE0001	/* addiu       $t6, $t6, 0x1 */
	.word	0x29C20040	/* slti        $v0, $t6, 0x40 */
	.word	0x1440FFEC	/* bnez        $v0, . + 4 + (-0x14 << 2) */
	.word	0x26100004	/* addiu       $s0, $s0, 0x4 */
	.word	0x3C150001	/* lui         $s5, 0x1 */
	.word	0x3C0A00FF	/* lui         $t2, 0xFF */
	.word	0x3C188007	/* lui         $t8, 0x8007 */
	.word	0x3C0C8007	/* lui         $t4, 0x8007 */
	.word	0x258C5664	/* addiu       $t4, $t4, 0x5664 */
	.word	0x2718567C	/* addiu       $t8, $t8, 0x567C */
	.word	0x354AFFFF	/* ori         $t2, $t2, 0xFFFF */
	.word	0x36B56000	/* ori         $s5, $s5, 0x6000 */
	.word	0x00006825	/* move        $t5, $zero */
	.word	0x240E0005	/* addiu       $t6, $zero, 0x5 */
	.word	0x24120280	/* addiu       $s2, $zero, 0x280 */
	.word	0x3C19FF00	/* lui         $t9, 0xFF00 */
	.word	0x24140014	/* addiu       $s4, $zero, 0x14 */
	.word	0x2413003C	/* addiu       $s3, $zero, 0x3C */
	.word	0x03B41021	/* addu        $v0, $sp, $s4 */
	.word	0x8C420018	/* lw          $v0, 0x18($v0) */
	.word	0x8F030000	/* lw          $v1, 0x0($t8) */
	.word	0x000258C3	/* sra         $t3, $v0, 3 */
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
	.word	0x296200F1	/* slti        $v0, $t3, 0xF1 */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x08012723	/* j           func_80049C8C */
	.word	0x240B00F0	/* addiu       $t3, $zero, 0xF0 */
	.word	0x1D600002	/* bgtz        $t3, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240B0001	/* addiu       $t3, $zero, 0x1 */
	.globl	func_80049C8C
func_80049C8C:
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
	.word	0x18800084	/* blez        $a0, . + 4 + (0x84 << 2) */
	.word	0x00007825	/* move        $t7, $zero */
	.word	0x000D10C0	/* sll         $v0, $t5, 3 */
	.word	0x004D1023	/* subu        $v0, $v0, $t5 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00554821	/* addu        $t1, $v0, $s5 */
	.word	0x02608025	/* move        $s0, $s3 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x8CA5530C	/* lw          $a1, 0x530C($a1) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0x00A92021	/* addu        $a0, $a1, $t1 */
	.word	0x24020006	/* addiu       $v0, $zero, 0x6 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020032	/* addiu       $v0, $zero, 0x32 */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x00501021	/* addu        $v0, $v0, $s0 */
	.word	0xA080000C	/* sb          $zero, 0xC($a0) */
	.word	0xA0800004	/* sb          $zero, 0x4($a0) */
	.word	0xA080000D	/* sb          $zero, 0xD($a0) */
	.word	0xA0800005	/* sb          $zero, 0x5($a0) */
	.word	0xA080000E	/* sb          $zero, 0xE($a0) */
	.word	0xA0800006	/* sb          $zero, 0x6($a0) */
	.word	0x8C4278A8	/* lw          $v0, 0x78A8($v0) */
	.word	0x2529001C	/* addiu       $t1, $t1, 0x1C */
	.word	0xA0820014	/* sb          $v0, 0x14($a0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x00501021	/* addu        $v0, $v0, $s0 */
	.word	0x8C4278AC	/* lw          $v0, 0x78AC($v0) */
	.word	0x8C830004	/* lw          $v1, 0x4($a0) */
	.word	0xA0820015	/* sb          $v0, 0x15($a0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x00501021	/* addu        $v0, $v0, $s0 */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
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
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0xACA30014	/* sw          $v1, 0x14($a1) */
	.word	0xACA20010	/* sw          $v0, 0x10($a1) */
	.word	0x8CC6549C	/* lw          $a2, 0x549C($a2) */
	.word	0xA4880008	/* sh          $t0, 0x8($a0) */
	.word	0xA486000A	/* sh          $a2, 0xA($a0) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0xA4860012	/* sh          $a2, 0x12($a0) */
	.word	0x01021021	/* addu        $v0, $t0, $v0 */
	.word	0xA4820010	/* sh          $v0, 0x10($a0) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x00CB1823	/* subu        $v1, $a2, $t3 */
	.word	0xA483001A	/* sh          $v1, 0x1A($a0) */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0x01021021	/* addu        $v0, $t0, $v0 */
	.word	0xA4820018	/* sh          $v0, 0x18($a0) */
	.word	0x02481023	/* subu        $v0, $s2, $t0 */
	.word	0x00C01825	/* move        $v1, $a2 */
	.word	0xA4A3000A	/* sh          $v1, 0xA($a1) */
	.word	0xA4A20008	/* sh          $v0, 0x8($a1) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0xA4A30012	/* sh          $v1, 0x12($a1) */
	.word	0x01021021	/* addu        $v0, $t0, $v0 */
	.word	0x02421023	/* subu        $v0, $s2, $v0 */
	.word	0xA4A20010	/* sh          $v0, 0x10($a1) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x00CB3021	/* addu        $a2, $a2, $t3 */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0x01021021	/* addu        $v0, $t0, $v0 */
	.word	0x02421023	/* subu        $v0, $s2, $v0 */
	.word	0xA4A20018	/* sh          $v0, 0x18($a1) */
	.word	0xA4A6001A	/* sh          $a2, 0x1A($a1) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x006A1824	/* and         $v1, $v1, $t2 */
	.word	0x00591024	/* and         $v0, $v0, $t9 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x008A2024	/* and         $a0, $a0, $t2 */
	.word	0x00791824	/* and         $v1, $v1, $t9 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.word	0x8CA20000	/* lw          $v0, 0x0($a1) */
	.word	0x006A1824	/* and         $v1, $v1, $t2 */
	.word	0x00591024	/* and         $v0, $v0, $t9 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xACA20000	/* sw          $v0, 0x0($a1) */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x00AA2824	/* and         $a1, $a1, $t2 */
	.word	0x00591024	/* and         $v0, $v0, $t9 */
	.word	0x00451025	/* or          $v0, $v0, $a1 */
	.word	0xAE220000	/* sw          $v0, 0x0($s1) */
	.word	0x8F030000	/* lw          $v1, 0x0($t8) */
	.word	0x25EF0001	/* addiu       $t7, $t7, 0x1 */
	.word	0x246201FF	/* addiu       $v0, $v1, 0x1FF */
	.word	0x0043001A	/* div         $zero, $v0, $v1 */
	.word	0x2529001C	/* addiu       $t1, $t1, 0x1C */
	.word	0x14600002	/* bnez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x14610004	/* bne         $v1, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14410002	/* bne         $v0, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x25AD0002	/* addiu       $t5, $t5, 0x2 */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x01E4102A	/* slt         $v0, $t7, $a0 */
	.word	0x00000000	/* nop */
	.word	0x1440FF83	/* bnez        $v0, . + 4 + (-0x7D << 2) */
	.word	0x01034021	/* addu        $t0, $t0, $v1 */
	.word	0x2718FFFC	/* addiu       $t8, $t8, -0x4 */
	.word	0x258CFFFC	/* addiu       $t4, $t4, -0x4 */
	.word	0x2694FFFC	/* addiu       $s4, $s4, -0x4 */
	.word	0x25CEFFFF	/* addiu       $t6, $t6, -0x1 */
	.word	0x05C1FF4E	/* bgez        $t6, . + 4 + (-0xB2 << 2) */
	.word	0x2673FFF4	/* addiu       $s3, $s3, -0xC */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x8FBF0054	/* lw          $ra, 0x54($sp) */
	.word	0x8FB00038	/* lw          $s0, 0x38($sp) */
	.word	0x8FB1003C	/* lw          $s1, 0x3C($sp) */
	.word	0x8FB20040	/* lw          $s2, 0x40($sp) */
	.word	0x8FB30044	/* lw          $s3, 0x44($sp) */
	.word	0x8FB40048	/* lw          $s4, 0x48($sp) */
	.word	0x8FB5004C	/* lw          $s5, 0x4C($sp) */
	.word	0x8FB60050	/* lw          $s6, 0x50($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0058	/* addiu       $sp, $sp, 0x58 */
	.globl	func_80049F94
func_80049F94:
	.word	0x27BDFF40	/* addiu       $sp, $sp, -0xC0 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24425FA0	/* addiu       $v0, $v0, 0x5FA0 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4260A4	/* lw          $v0, 0x60A4($v0) */
	.word	0xAFB00098	/* sw          $s0, 0x98($sp) */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x246354F0	/* addiu       $v1, $v1, 0x54F0 */
	.word	0x26105DA0	/* addiu       $s0, $s0, 0x5DA0 */
	.word	0xAFA40030	/* sw          $a0, 0x30($sp) */
	.word	0x24080001	/* addiu       $t0, $zero, 0x1 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x3842FF00	/* xori        $v0, $v0, 0xFF00 */
	.word	0x0002102B	/* sltu        $v0, $zero, $v0 */
	.word	0x24E75EA0	/* addiu       $a3, $a3, 0x5EA0 */
	.word	0x24A55CA0	/* addiu       $a1, $a1, 0x5CA0 */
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
	.word	0x0C010862	/* jal         func_80042188 */
	.word	0xAFA20038	/* sw          $v0, 0x38($sp) */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x24A556AC	/* addiu       $a1, $a1, 0x56AC */
	.word	0x24C656C4	/* addiu       $a2, $a2, 0x56C4 */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x8FA80090	/* lw          $t0, 0x90($sp) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x00481021	/* addu        $v0, $v0, $t0 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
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
	.word	0x8D08AE34	/* lw          $t0, -0x51CC($t0) */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00029843	/* sra         $s3, $v0, 1 */
	.word	0x00000000	/* nop */
	.word	0x126000C5	/* beqz        $s3, . + 4 + (0xC5 << 2) */
	.word	0xAFA80060	/* sw          $t0, 0x60($sp) */
	.word	0x8FA80078	/* lw          $t0, 0x78($sp) */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x00081140	/* sll         $v0, $t0, 5 */
	.word	0x00481023	/* subu        $v0, $v0, $t0 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00481021	/* addu        $v0, $v0, $t0 */
	.word	0x00021100	/* sll         $v0, $v0, 4 */
	.word	0x0053001A	/* div         $zero, $v0, $s3 */
	.word	0x24A556DC	/* addiu       $a1, $a1, 0x56DC */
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
	.word	0x3C118007	/* lui         $s1, 0x8007 */
	.word	0x8E3156F4	/* lw          $s1, 0x56F4($s1) */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00718821	/* addu        $s1, $v1, $s1 */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.word	0x02620018	/* mult        $s3, $v0 */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00084303	/* sra         $t0, $t0, 12 */
	.word	0x00000000	/* nop */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0xAFA80068	/* sw          $t0, 0x68($sp) */
	.word	0x02620018	/* mult        $s3, $v0 */
	.word	0x8FA80050	/* lw          $t0, 0x50($sp) */
	.word	0x00000000	/* nop */
	.word	0x01134021	/* addu        $t0, $t0, $s3 */
	.word	0xAFA80050	/* sw          $t0, 0x50($sp) */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00084303	/* sra         $t0, $t0, 12 */
	.word	0x00000000	/* nop */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAFA80070	/* sw          $t0, 0x70($sp) */
	.word	0x3C058009	/* lui         $a1, 0x8009 */
	.word	0x8CA5AE2C	/* lw          $a1, -0x51D4($a1) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE30	/* lw          $v0, -0x51D0($v0) */
	.word	0x8C63AE28	/* lw          $v1, -0x51D8($v1) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x00052A00	/* sll         $a1, $a1, 8 */
	.word	0x8C8456F4	/* lw          $a0, 0x56F4($a0) */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00651825	/* or          $v1, $v1, $a1 */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x00629025	/* or          $s2, $v1, $v0 */
	.word	0x8FA80050	/* lw          $t0, 0x50($sp) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x2510FEC0	/* addiu       $s0, $t0, -0x140 */
	.word	0x02020018	/* mult        $s0, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x8C8456F4	/* lw          $a0, 0x56F4($a0) */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00081303	/* sra         $v0, $t0, 12 */
	.word	0x00000000	/* nop */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0x0062F021	/* addu        $fp, $v1, $v0 */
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
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x01020018	/* mult        $t0, $v0 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC22AE34	/* sw          $v0, -0x51CC($at) */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE2C	/* lw          $a0, -0x51D4($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE30	/* lw          $v1, -0x51D0($v1) */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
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
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0xAE320014	/* sw          $s2, 0x14($s1) */
	.word	0x02620018	/* mult        $s3, $v0 */
	.word	0x02802025	/* move        $a0, $s4 */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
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
	.word	0x1440FEFE	/* bnez        $v0, . + 4 + (-0x102 << 2) */
	.word	0xAFA80040	/* sw          $t0, 0x40($sp) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4256F4	/* lw          $v0, 0x56F4($v0) */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6360A4	/* lw          $v1, 0x60A4($v1) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x24420008	/* addiu       $v0, $v0, 0x8 */
	.word	0xAC2256F4	/* sw          $v0, 0x56F4($at) */
	.word	0x28632000	/* slti        $v1, $v1, 0x2000 */
	.word	0x10600003	/* beqz        $v1, . + 4 + (0x3 << 2) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x08012960	/* j           func_8004A580 */
	.word	0x34848B28	/* ori         $a0, $a0, 0x8B28 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.globl	func_8004A580
func_8004A580:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x8FA80030	/* lw          $t0, 0x30($sp) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.globl	func_8004A620
func_8004A620:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x0C01A120	/* jal         func_80068480 */
	.word	0x00000000	/* nop */
	.word	0x3C03B216	/* lui         $v1, 0xB216 */
	.word	0x346342C9	/* ori         $v1, $v1, 0x42C9 */
	.word	0x00430019	/* multu       $v0, $v1 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C8452F0	/* lw          $a0, 0x52F0($a0) */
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x080129A0	/* j           func_8004A680 */
	.word	0xAC2252F0	/* sw          $v0, 0x52F0($at) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2552F0	/* sw          $a1, 0x52F0($at) */
	.globl	func_8004A680
func_8004A680:
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
#else
	.globl	func_80041840
func_80041840:
	.word	0x3C058009	/* lui         $a1, 0x8009 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE2C	/* lw          $a0, -0x51D4($a0) */
	.word	0x8CA5AE28	/* lw          $a1, -0x51D8($a1) */
	.word	0x00000000	/* nop */
	.word	0x00A4102A	/* slt         $v0, $a1, $a0 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x00802825	/* move        $a1, $a0 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE30	/* lw          $v1, -0x51D0($v1) */
	.word	0x00000000	/* nop */
	.word	0x00A3102A	/* slt         $v0, $a1, $v1 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x00602825	/* move        $a1, $v1 */
	.word	0x3C068009	/* lui         $a2, 0x8009 */
	.word	0x8CC6AE28	/* lw          $a2, -0x51D8($a2) */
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
	.word	0xAC25AE34	/* sw          $a1, -0x51CC($at) */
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
	.word	0xAC22AE38	/* sw          $v0, -0x51C8($at) */
	.word	0x28420100	/* slti        $v0, $v0, 0x100 */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x08010645	/* j           func_80041914 */
	.word	0xAC22AE38	/* sw          $v0, -0x51C8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC20AE38	/* sw          $zero, -0x51C8($at) */
	.globl	func_80041914
func_80041914:
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE38	/* lw          $v0, -0x51C8($v0) */
	.word	0x00000000	/* nop */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x080106EE	/* j           func_80041BB8 */
	.word	0xAC20AE3C	/* sw          $zero, -0x51C4($at) */
	.word	0x3C088009	/* lui         $t0, 0x8009 */
	.word	0x8D08AE28	/* lw          $t0, -0x51D8($t0) */
	.word	0x00000000	/* nop */
	.word	0x15050032	/* bne         $t0, $a1, . + 4 + (0x32 << 2) */
	.word	0x3C042AAA	/* lui         $a0, 0x2AAA */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE2C	/* lw          $v0, -0x51D4($v0) */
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
	.word	0x8C42AE30	/* lw          $v0, -0x51D0($v0) */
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
	.word	0x080106E5	/* j           func_80041B94 */
	.word	0x00A71023	/* subu        $v0, $a1, $a3 */
	.word	0x3C078009	/* lui         $a3, 0x8009 */
	.word	0x8CE7AE2C	/* lw          $a3, -0x51D4($a3) */
	.word	0x00000000	/* nop */
	.word	0x14E5002F	/* bne         $a3, $a1, . + 4 + (0x2F << 2) */
	.word	0x3484AAAB	/* ori         $a0, $a0, 0xAAAB */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE30	/* lw          $v0, -0x51D0($v0) */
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
	.word	0x080106E5	/* j           func_80041B94 */
	.word	0x00C21023	/* subu        $v0, $a2, $v0 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE30	/* lw          $v0, -0x51D0($v0) */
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
	.globl	func_80041B94
func_80041B94:
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x00000000	/* nop */
	.word	0x04410003	/* bgez        $v0, . + 4 + (0x3 << 2) */
	.word	0x24420100	/* addiu       $v0, $v0, 0x100 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.globl	func_80041BB8
func_80041BB8:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_80041BC0
func_80041BC0:
	.word	0x3C078009	/* lui         $a3, 0x8009 */
	.word	0x8CE7AE38	/* lw          $a3, -0x51C8($a3) */
	.word	0x00000000	/* nop */
	.word	0x14E0000A	/* bnez        $a3, . + 4 + (0xA << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE34	/* lw          $v0, -0x51CC($v0) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE30	/* sw          $v0, -0x51D0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE2C	/* sw          $v0, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x080107B9	/* j           func_80041EE4 */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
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
	.word	0x8D29AE34	/* lw          $t1, -0x51CC($t1) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00092C00	/* sll         $a1, $t1, 16 */
	.word	0xAC26AE3C	/* sw          $a2, -0x51C4($at) */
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
	.word	0x08010777	/* j           func_80041DDC */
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
	.word	0x08010777	/* j           func_80041DDC */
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
	.word	0x08010774	/* j           func_80041DD0 */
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
	.word	0x08010777	/* j           func_80041DDC */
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
	.word	0x08010777	/* j           func_80041DDC */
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
	.globl	func_80041DD0
func_80041DD0:
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.globl	func_80041DDC
func_80041DDC:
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
	.word	0xAC26AE28	/* sw          $a2, -0x51D8($at) */
	.word	0x00021840	/* sll         $v1, $v0, 1 */
	.word	0x04610004	/* bgez        $v1, . + 4 + (0x4 << 2) */
	.word	0x00031403	/* sra         $v0, $v1, 16 */
	.word	0x3402FFFF	/* ori         $v0, $zero, 0xFFFF */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031403	/* sra         $v0, $v1, 16 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE2C	/* sw          $v0, -0x51D4($at) */
	.word	0x00051040	/* sll         $v0, $a1, 1 */
	.word	0x00451021	/* addu        $v0, $v0, $a1 */
	.word	0x00021840	/* sll         $v1, $v0, 1 */
	.word	0x04610004	/* bgez        $v1, . + 4 + (0x4 << 2) */
	.word	0x00031403	/* sra         $v0, $v1, 16 */
	.word	0x3402FFFF	/* ori         $v0, $zero, 0xFFFF */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031403	/* sra         $v0, $v1, 16 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE30	/* sw          $v0, -0x51D0($at) */
	.word	0x28C20100	/* slti        $v0, $a2, 0x100 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0801079F	/* j           func_80041E7C */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x04C10003	/* bgez        $a2, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC20AE28	/* sw          $zero, -0x51D8($at) */
	.globl	func_80041E7C
func_80041E7C:
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0x00000000	/* nop */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x080107AC	/* j           func_80041EB0 */
	.word	0xAC22AE2C	/* sw          $v0, -0x51D4($at) */
	.word	0x04610003	/* bgez        $v1, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC20AE2C	/* sw          $zero, -0x51D4($at) */
	.globl	func_80041EB0
func_80041EB0:
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE30	/* lw          $v1, -0x51D0($v1) */
	.word	0x00000000	/* nop */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x080107B9	/* j           func_80041EE4 */
	.word	0xAC22AE30	/* sw          $v0, -0x51D0($at) */
	.word	0x04610003	/* bgez        $v1, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC20AE30	/* sw          $zero, -0x51D0($at) */
	.globl	func_80041EE4
func_80041EE4:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.globl	func_80041EF0
func_80041EF0:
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
	.word	0x0C010B21	/* jal         func_80042C84 */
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
	.word	0x2442508E	/* addiu       $v0, $v0, 0x508E */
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
	.word	0xAC355090	/* sw          $s5, 0x5090($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0xAC365094	/* sw          $s6, 0x5094($at) */
	.word	0x8FB60028	/* lw          $s6, 0x28($sp) */
	.word	0x8FB50024	/* lw          $s5, 0x24($sp) */
	.word	0x8FB40020	/* lw          $s4, 0x20($sp) */
	.word	0x8FB3001C	/* lw          $s3, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_80041FF8
func_80041FF8:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0x00C09825	/* move        $s3, $a2 */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0x00A09025	/* move        $s2, $a1 */
	.word	0x3C068015	/* lui         $a2, 0x8015 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x8FB40044	/* lw          $s4, 0x44($sp) */
	.word	0x2484E2D0	/* addiu       $a0, $a0, -0x1D30 */
	.word	0x24C6EAD0	/* addiu       $a2, $a2, -0x1530 */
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
	.word	0x2631F2D0	/* addiu       $s1, $s1, -0xD30 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C108015	/* lui         $s0, 0x8015 */
	.word	0x2610F6D0	/* addiu       $s0, $s0, -0x930 */
	.word	0x24A54E90	/* addiu       $a1, $a1, 0x4E90 */
	.word	0x2484E2D0	/* addiu       $a0, $a0, -0x1D30 */
	.word	0x02203025	/* move        $a2, $s1 */
	.word	0x0C010894	/* jal         func_80042250 */
	.word	0x02003825	/* move        $a3, $s0 */
	.word	0xAFB40010	/* sw          $s4, 0x10($sp) */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x02002825	/* move        $a1, $s0 */
	.word	0x02403025	/* move        $a2, $s2 */
	.word	0x0C0109AC	/* jal         func_800426B0 */
	.word	0x02603825	/* move        $a3, $s3 */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_800420C0
func_800420C0:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0x00C09825	/* move        $s3, $a2 */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0x00A09025	/* move        $s2, $a1 */
	.word	0x3C068015	/* lui         $a2, 0x8015 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x8FB40044	/* lw          $s4, 0x44($sp) */
	.word	0x2484E2D0	/* addiu       $a0, $a0, -0x1D30 */
	.word	0x24C6EAD0	/* addiu       $a2, $a2, -0x1530 */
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
	.word	0x2631F2D0	/* addiu       $s1, $s1, -0xD30 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C108015	/* lui         $s0, 0x8015 */
	.word	0x2610F6D0	/* addiu       $s0, $s0, -0x930 */
	.word	0x24A54E90	/* addiu       $a1, $a1, 0x4E90 */
	.word	0x2484E2D0	/* addiu       $a0, $a0, -0x1D30 */
	.word	0x02203025	/* move        $a2, $s1 */
	.word	0x0C010894	/* jal         func_80042250 */
	.word	0x02003825	/* move        $a3, $s0 */
	.word	0xAFB40010	/* sw          $s4, 0x10($sp) */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x02002825	/* move        $a1, $s0 */
	.word	0x02403025	/* move        $a2, $s2 */
	.word	0x0C010912	/* jal         func_80042448 */
	.word	0x02603825	/* move        $a3, $s3 */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_80042188
func_80042188:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0x00C09825	/* move        $s3, $a2 */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0x00A09025	/* move        $s2, $a1 */
	.word	0x3C068015	/* lui         $a2, 0x8015 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x8FB40044	/* lw          $s4, 0x44($sp) */
	.word	0x2484E2D0	/* addiu       $a0, $a0, -0x1D30 */
	.word	0x24C6EAD0	/* addiu       $a2, $a2, -0x1530 */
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
	.word	0x2631F2D0	/* addiu       $s1, $s1, -0xD30 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C108015	/* lui         $s0, 0x8015 */
	.word	0x2610F6D0	/* addiu       $s0, $s0, -0x930 */
	.word	0x24A54E90	/* addiu       $a1, $a1, 0x4E90 */
	.word	0x2484E2D0	/* addiu       $a0, $a0, -0x1D30 */
	.word	0x02203025	/* move        $a2, $s1 */
	.word	0x0C010894	/* jal         func_80042250 */
	.word	0x02003825	/* move        $a3, $s0 */
	.word	0xAFB40010	/* sw          $s4, 0x10($sp) */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x02002825	/* move        $a1, $s0 */
	.word	0x02403025	/* move        $a2, $s2 */
	.word	0x0C01095E	/* jal         func_80042578 */
	.word	0x02603825	/* move        $a3, $s3 */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_80042250
func_80042250:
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
	.word	0x26735498	/* addiu       $s3, $s3, 0x5498 */
	.word	0x26945098	/* addiu       $s4, $s4, 0x5098 */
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
	.word	0x0C010B63	/* jal         func_80042D8C */
	.word	0x24050100	/* addiu       $a1, $zero, 0x100 */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x0C010B63	/* jal         func_80042D8C */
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
	.globl	func_80042448
func_80042448:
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0801094C	/* j           func_80042530 */
	.word	0xAE240000	/* sw          $a0, 0x0($s1) */
	.word	0xAE030000	/* sw          $v1, 0x0($s0) */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.globl	func_80042530
func_80042530:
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
	.globl	func_80042578
func_80042578:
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021900	/* sll         $v1, $v0, 4 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00560018	/* mult        $v0, $s6 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0x90244E60	/* lbu         $a0, 0x4E60($at) */
	.word	0x000217C3	/* sra         $v0, $v0, 31 */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x00081943	/* sra         $v1, $t0, 5 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x0064102B	/* sltu        $v0, $v1, $a0 */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0xAE040000	/* sw          $a0, 0x0($s0) */
	.word	0x0801099A	/* j           func_80042668 */
	.word	0xAE240000	/* sw          $a0, 0x0($s1) */
	.word	0xAE030000	/* sw          $v1, 0x0($s0) */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.globl	func_80042668
func_80042668:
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
	.globl	func_800426B0
func_800426B0:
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
	.word	0x3C088007	/* lui         $t0, 0x8007 */
	.word	0x85085260	/* lh          $t0, 0x5260($t0) */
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
	.word	0x0C016683	/* jal         func_80059A0C */
	.word	0x00692021	/* addu        $a0, $v1, $t1 */
	.word	0x00409825	/* move        $s3, $v0 */
	.word	0x8FA80030	/* lw          $t0, 0x30($sp) */
	.word	0x3C168007	/* lui         $s6, 0x8007 */
	.word	0x00081040	/* sll         $v0, $t0, 1 */
	.word	0x02C2B021	/* addu        $s6, $s6, $v0 */
	.word	0x86D65260	/* lh          $s6, 0x5260($s6) */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x08010AD6	/* j           func_80042B58 */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.globl	func_80042B58
func_80042B58:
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00C82821	/* addu        $a1, $a2, $t0 */
	.word	0x8CA3FFFC	/* lw          $v1, -0x4($a1) */
	.word	0x8FA80050	/* lw          $t0, 0x50($sp) */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021900	/* sll         $v1, $v0, 4 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00480018	/* mult        $v0, $t0 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0x90244E60	/* lbu         $a0, 0x4E60($at) */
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
	.word	0x08010B0F	/* j           func_80042C3C */
	.word	0xAC44FFFC	/* sw          $a0, -0x4($v0) */
	.word	0xACA3FFFC	/* sw          $v1, -0x4($a1) */
	.word	0x8FA80020	/* lw          $t0, 0x20($sp) */
	.word	0x00000000	/* nop */
	.word	0x00C81021	/* addu        $v0, $a2, $t0 */
	.word	0xAC43FFFC	/* sw          $v1, -0x4($v0) */
	.globl	func_80042C3C
func_80042C3C:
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
	.globl	func_80042C84
func_80042C84:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0x3C06800B	/* lui         $a2, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E75098	/* addiu       $a3, $a3, 0x5098 */
	.word	0x24C65498	/* addiu       $a2, $a2, 0x5498 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x00802825	/* move        $a1, $a0 */
	.word	0x0C010B2E	/* jal         func_80042CB8 */
	.word	0x24040100	/* addiu       $a0, $zero, 0x100 */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_80042CB8
func_80042CB8:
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
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x0C016906	/* jal         func_8005A418 */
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
	.globl	func_80042D8C
func_80042D8C:
	.word	0x27BDFFF8	/* addiu       $sp, $sp, -0x8 */
	.word	0x18A00015	/* blez        $a1, . + 4 + (0x15 << 2) */
	.word	0x00004025	/* move        $t0, $zero */
	.word	0x3C09800B	/* lui         $t1, 0x800B */
	.word	0x25295898	/* addiu       $t1, $t1, 0x5898 */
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
	.word	0x24E75898	/* addiu       $a3, $a3, 0x5898 */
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC245434	/* sw          $a0, 0x5434($at) */
	.word	0xAFBF0028	/* sw          $ra, 0x28($sp) */
	.word	0xAFB10024	/* sw          $s1, 0x24($sp) */
	.word	0xAFB00020	/* sw          $s0, 0x20($sp) */
	.word	0x10800008	/* beqz        $a0, . + 4 + (0x8 << 2) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x14820010	/* bne         $a0, $v0, . + 4 + (0x10 << 2) */
	.word	0x24020200	/* addiu       $v0, $zero, 0x200 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC225498	/* sw          $v0, 0x5498($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x08010C10	/* j           func_80043040 */
	.word	0x244253E4	/* addiu       $v0, $v0, 0x53E4 */
	.word	0x240201E0	/* addiu       $v0, $zero, 0x1E0 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC225498	/* sw          $v0, 0x5498($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x24425408	/* addiu       $v0, $v0, 0x5408 */
	.globl	func_80043040
func_80043040:
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC225430	/* sw          $v0, 0x5430($at) */
	.word	0x24020009	/* addiu       $v0, $zero, 0x9 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC22542C	/* sw          $v0, 0x542C($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24425EA0	/* addiu       $v0, $v0, 0x5EA0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635498	/* lw          $v1, 0x5498($v1) */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24425FA0	/* addiu       $v0, $v0, 0x5FA0 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x3C06800B	/* lui         $a2, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00031843	/* sra         $v1, $v1, 1 */
	.word	0xAC23549C	/* sw          $v1, 0x549C($at) */
	.word	0x24E75DA0	/* addiu       $a3, $a3, 0x5DA0 */
	.word	0x24C65CA0	/* addiu       $a2, $a2, 0x5CA0 */
	.word	0x2484FAD0	/* addiu       $a0, $a0, -0x530 */
	.word	0xAFA20014	/* sw          $v0, 0x14($sp) */
	.word	0xAFA00018	/* sw          $zero, 0x18($sp) */
	.word	0x0C0107BC	/* jal         func_80041EF0 */
	.word	0x24850400	/* addiu       $a1, $a0, 0x400 */
	.word	0x0C01115F	/* jal         func_8004457C */
	.word	0x00000000	/* nop */
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0x00000000	/* nop */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0x10430007	/* beq         $v0, $v1, . + 4 + (0x7 << 2) */
	.word	0x24070180	/* addiu       $a3, $zero, 0x180 */
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0x00000000	/* nop */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x14430002	/* bne         $v0, $v1, . + 4 + (0x2 << 2) */
	.word	0x24070060	/* addiu       $a3, $zero, 0x60 */
	.word	0x24070180	/* addiu       $a3, $zero, 0x180 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x3C100002	/* lui         $s0, 0x2 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
	.word	0x36108B34	/* ori         $s0, $s0, 0x8B34 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0xAFA00010	/* sw          $zero, 0x10($sp) */
	.word	0x0C01756F	/* jal         func_8005D5BC */
	.word	0x00902021	/* addu        $a0, $a0, $s0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42530C	/* lw          $v0, 0x530C($v0) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42530C	/* lw          $v0, 0x530C($v0) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x3C030002	/* lui         $v1, 0x2 */
	.word	0x34638680	/* ori         $v1, $v1, 0x8680 */
	.word	0xAC205318	/* sw          $zero, 0x5318($at) */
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
	.word	0x3C0B8007	/* lui         $t3, 0x8007 */
	.word	0x8D6B530C	/* lw          $t3, 0x530C($t3) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42530C	/* lw          $v0, 0x530C($v0) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42530C	/* lw          $v0, 0x530C($v0) */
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
	.word	0x3C0A8007	/* lui         $t2, 0x8007 */
	.word	0x8D4A530C	/* lw          $t2, 0x530C($t2) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42530C	/* lw          $v0, 0x530C($v0) */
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
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA0228B03	/* sb          $v0, -0x74FD($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x24020040	/* addiu       $v0, $zero, 0x40 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA0228B07	/* sb          $v0, -0x74F9($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x94A5549C	/* lhu         $a1, 0x549C($a1) */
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
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x24020280	/* addiu       $v0, $zero, 0x280 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA4228B0C	/* sh          $v0, -0x74F4($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA4258B0E	/* sh          $a1, -0x74F2($at) */
	.word	0x3C010003	/* lui         $at, 0x3 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0xA4258B0A	/* sh          $a1, -0x74F6($at) */
	.word	0x3C020003	/* lui         $v0, 0x3 */
	.word	0x3C050003	/* lui         $a1, 0x3 */
	.word	0x3C040003	/* lui         $a0, 0x3 */
	.word	0x3C060003	/* lui         $a2, 0x3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x8C428B00	/* lw          $v0, -0x7500($v0) */
	.word	0x3C010005	/* lui         $at, 0x5 */
	.word	0x00C33021	/* addu        $a2, $a2, $v1 */
	.word	0x00832021	/* addu        $a0, $a0, $v1 */
	.word	0x00A32821	/* addu        $a1, $a1, $v1 */
	.word	0x8CA58B08	/* lw          $a1, -0x74F8($a1) */
	.word	0x8C848B04	/* lw          $a0, -0x74FC($a0) */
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x24020017	/* addiu       $v0, $zero, 0x17 */
	.word	0xAC2252F0	/* sw          $v0, 0x52F0($at) */
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0x24110001	/* addiu       $s1, $zero, 0x1 */
	.word	0x10510003	/* beq         $v0, $s1, . + 4 + (0x3 << 2) */
	.word	0x3C100002	/* lui         $s0, 0x2 */
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0x00000000	/* nop */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
	.word	0x36108B10	/* ori         $s0, $s0, 0x8B10 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0xAFA00010	/* sw          $zero, 0x10($sp) */
	.word	0x0C01756F	/* jal         func_8005D5BC */
	.word	0x00902021	/* addu        $a0, $a0, $s0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42530C	/* lw          $v0, 0x530C($v0) */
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
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0xAC251658	/* sw          $a1, 0x1658($at) */
	.word	0x10510007	/* beq         $v0, $s1, . + 4 + (0x7 << 2) */
	.word	0x24070080	/* addiu       $a3, $zero, 0x80 */
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0x00000000	/* nop */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x14430002	/* bne         $v0, $v1, . + 4 + (0x2 << 2) */
	.word	0x24070020	/* addiu       $a3, $zero, 0x20 */
	.word	0x24070080	/* addiu       $a3, $zero, 0x80 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x3C100002	/* lui         $s0, 0x2 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
	.word	0x36108B1C	/* ori         $s0, $s0, 0x8B1C */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0xAFA00010	/* sw          $zero, 0x10($sp) */
	.word	0x0C01756F	/* jal         func_8005D5BC */
	.word	0x00902021	/* addu        $a0, $a0, $s0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42530C	/* lw          $v0, 0x530C($v0) */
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
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0xAC251664	/* sw          $a1, 0x1664($at) */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0x10430007	/* beq         $v0, $v1, . + 4 + (0x7 << 2) */
	.word	0x24070180	/* addiu       $a3, $zero, 0x180 */
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0x00000000	/* nop */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x14430002	/* bne         $v0, $v1, . + 4 + (0x2 << 2) */
	.word	0x24070060	/* addiu       $a3, $zero, 0x60 */
	.word	0x24070180	/* addiu       $a3, $zero, 0x180 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x3C100002	/* lui         $s0, 0x2 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
	.word	0x36108B28	/* ori         $s0, $s0, 0x8B28 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0xAFA00010	/* sw          $zero, 0x10($sp) */
	.word	0x0C01756F	/* jal         func_8005D5BC */
	.word	0x00902021	/* addu        $a0, $a0, $s0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42530C	/* lw          $v0, 0x530C($v0) */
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
	.word	0xAC2060A0	/* sw          $zero, 0x60A0($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	sgfx_set_work_area
sgfx_set_work_area:
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC24530C	/* sw          $a0, 0x530C($at) */
	.globl	func_80043B00
func_80043B00:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_draw
sgfx_draw:
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6360A0	/* lw          $v1, 0x60A0($v1) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808025	/* move        $s0, $a0 */
	.word	0x1060000D	/* beqz        $v1, . + 4 + (0xD << 2) */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x3402FF00	/* ori         $v0, $zero, 0xFF00 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC2260A4	/* sw          $v0, 0x60A4($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42548C	/* lw          $v0, 0x548C($v0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x2463FFFF	/* addiu       $v1, $v1, -0x1 */
	.word	0x30420001	/* andi        $v0, $v0, 0x1 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0xAC2360A0	/* sw          $v1, 0x60A0($at) */
	.word	0x0C012988	/* jal         func_8004A620 */
	.word	0x00000000	/* nop */
	.word	0x0C0114E6	/* jal         func_80045398 */
	.word	0x00000000	/* nop */
	.word	0x0C011512	/* jal         func_80045448 */
	.word	0x00000000	/* nop */
	.word	0x0C011414	/* jal         func_80045050 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F0	/* lw          $v0, 0x52F0($v0) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C225324	/* lw          $v0, 0x5324($at) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C225384	/* lw          $v0, 0x5384($at) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x0C0114CB	/* jal         func_8004532C */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6360A4	/* lw          $v1, 0x60A4($v1) */
	.word	0x3402FF00	/* ori         $v0, $zero, 0xFF00 */
	.word	0x14620005	/* bne         $v1, $v0, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6352F4	/* lw          $v1, 0x52F4($v1) */
	.word	0x08010EF9	/* j           func_80043BE4 */
	.word	0x00000000	/* nop */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6352F4	/* lw          $v1, 0x52F4($v1) */
	.word	0x00000000	/* nop */
	.word	0x14600002	/* bnez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.globl	func_80043BE4
func_80043BE4:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425494	/* lw          $v0, 0x5494($v0) */
	.word	0x00000000	/* nop */
	.word	0x14400019	/* bnez        $v0, . + 4 + (0x19 << 2) */
	.word	0x00031880	/* sll         $v1, $v1, 2 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425430	/* lw          $v0, 0x5430($v0) */
	.word	0x00000000	/* nop */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42548C	/* lw          $v0, 0x548C($v0) */
	.word	0x8C630000	/* lw          $v1, 0x0($v1) */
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x0C0129A4	/* jal         func_8004A690 */
	.word	0xAC205304	/* sw          $zero, 0x5304($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425310	/* lw          $v0, 0x5310($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63548C	/* lw          $v1, 0x548C($v1) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x38420001	/* xori        $v0, $v0, 0x1 */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0xAC225310	/* sw          $v0, 0x5310($at) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x24630001	/* addiu       $v1, $v1, 0x1 */
	.word	0xAC23548C	/* sw          $v1, 0x548C($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	func_80043C90
func_80043C90:
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA554BC	/* lw          $a1, 0x54BC($a1) */
	.word	0x3C025555	/* lui         $v0, 0x5555 */
	.word	0x34425556	/* ori         $v0, $v0, 0x5556 */
	.word	0x00A20018	/* mult        $a1, $v0 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x00806825	/* move        $t5, $a0 */
	.word	0x8C4278AC	/* lw          $v0, 0x78AC($v0) */
	.word	0x3C04800B	/* lui         $a0, 0x800B */
	.word	0x8C8478A8	/* lw          $a0, 0x78A8($a0) */
	.word	0x00021200	/* sll         $v0, $v0, 8 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x8CC65490	/* lw          $a2, 0x5490($a2) */
	.word	0x8C4254B0	/* lw          $v0, 0x54B0($v0) */
	.word	0x00004810	/* mfhi        $t1 */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6378B0	/* lw          $v1, 0x78B0($v1) */
	.word	0x00C20018	/* mult        $a2, $v0 */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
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
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x244260A8	/* addiu       $v0, $v0, 0x60A8 */
	.word	0x00052AC0	/* sll         $a1, $a1, 11 */
	.word	0xAFB50054	/* sw          $s5, 0x54($sp) */
	.word	0x00A2A821	/* addu        $s5, $a1, $v0 */
	.word	0xAFB60058	/* sw          $s6, 0x58($sp) */
	.word	0x00003810	/* mfhi        $a3 */
	.word	0x00071143	/* sra         $v0, $a3, 5 */
	.word	0x3C168007	/* lui         $s6, 0x8007 */
	.word	0xAFBE0060	/* sw          $fp, 0x60($sp) */
	.word	0x000637C3	/* sra         $a2, $a2, 31 */
	.word	0x3C0E00FF	/* lui         $t6, 0xFF */
	.word	0x35CEFFFF	/* ori         $t6, $t6, 0xFFFF */
	.word	0x00461023	/* subu        $v0, $v0, $a2 */
	.word	0x3C1E8015	/* lui         $fp, 0x8015 */
	.word	0xAFB7005C	/* sw          $s7, 0x5C($sp) */
	.word	0xAFB3004C	/* sw          $s3, 0x4C($sp) */
	.word	0x8ED654C0	/* lw          $s6, 0x54C0($s6) */
	.word	0x26930004	/* addiu       $s3, $s4, 0x4 */
	.word	0x0000B825	/* move        $s7, $zero */
	.word	0x27DEE2D0	/* addiu       $fp, $fp, -0x1D30 */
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
	.word	0x8C23EAD0	/* lw          $v1, -0x1530($at) */
	.word	0x8FC20000	/* lw          $v0, 0x0($fp) */
	.word	0x001780C0	/* sll         $s0, $s7, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00028A43	/* sra         $s1, $v0, 9 */
	.word	0xAEB10000	/* sw          $s1, 0x0($s5) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4254A0	/* lw          $v0, 0x54A0($v0) */
	.word	0x8FAE0010	/* lw          $t6, 0x10($sp) */
	.word	0xAFAD0038	/* sw          $t5, 0x38($sp) */
	.word	0x02028021	/* addu        $s0, $s0, $v0 */
	.word	0x022E8821	/* addu        $s1, $s1, $t6 */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x00007012	/* mflo        $t6 */
	.word	0x000E12C3	/* sra         $v0, $t6, 11 */
	.word	0x00000000	/* nop */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x24520140	/* addiu       $s2, $v0, 0x140 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x24020005	/* addiu       $v0, $zero, 0x5 */
	.word	0xA262FFFF	/* sb          $v0, -0x1($s3) */
	.word	0x24020028	/* addiu       $v0, $zero, 0x28 */
	.word	0xA2620003	/* sb          $v0, 0x3($s3) */
	.word	0x8FAE0018	/* lw          $t6, 0x18($sp) */
	.word	0x02562823	/* subu        $a1, $s2, $s6 */
	.word	0xAE6E0000	/* sw          $t6, 0x0($s3) */
	.word	0x30A5FFFF	/* andi        $a1, $a1, 0xFFFF */
	.word	0x02562021	/* addu        $a0, $s2, $s6 */
	.word	0x00007012	/* mflo        $t6 */
	.word	0x000E12C3	/* sra         $v0, $t6, 11 */
	.word	0x00433021	/* addu        $a2, $v0, $v1 */
	.word	0x00D61823	/* subu        $v1, $a2, $s6 */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x00A31025	/* or          $v0, $a1, $v1 */
	.word	0xAE620004	/* sw          $v0, 0x4($s3) */
	.word	0x00D61021	/* addu        $v0, $a2, $s6 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3084FFFF	/* andi        $a0, $a0, 0xFFFF */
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
	.word	0x26F70001	/* addiu       $s7, $s7, 0x1 */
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
	.word	0x27DE0004	/* addiu       $fp, $fp, 0x4 */
	.word	0x26B50004	/* addiu       $s5, $s5, 0x4 */
	.word	0x26730018	/* addiu       $s3, $s3, 0x18 */
	.word	0x1440FFB7	/* bnez        $v0, . + 4 + (-0x49 << 2) */
	.word	0x26940018	/* addiu       $s4, $s4, 0x18 */
	.word	0x3C0E8007	/* lui         $t6, 0x8007 */
	.word	0x25CE54B4	/* addiu       $t6, $t6, 0x54B4 */
	.word	0x3C0C00FF	/* lui         $t4, 0xFF */
	.word	0x358CFFFF	/* ori         $t4, $t4, 0xFFFF */
	.word	0xAFAE0028	/* sw          $t6, 0x28($sp) */
	.word	0x240A0001	/* addiu       $t2, $zero, 0x1 */
	.word	0x241E000C	/* addiu       $fp, $zero, 0xC */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA554BC	/* lw          $a1, 0x54BC($a1) */
	.word	0x3C025555	/* lui         $v0, 0x5555 */
	.word	0x34425556	/* ori         $v0, $v0, 0x5556 */
	.word	0x00AA2821	/* addu        $a1, $a1, $t2 */
	.word	0x00A20018	/* mult        $a1, $v0 */
	.word	0x8FAE0028	/* lw          $t6, 0x28($sp) */
	.word	0x3C078007	/* lui         $a3, 0x8007 */
	.word	0x8CE75490	/* lw          $a3, 0x5490($a3) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x007E1821	/* addu        $v1, $v1, $fp */
	.word	0x3C04800B	/* lui         $a0, 0x800B */
	.word	0x8C6378AC	/* lw          $v1, 0x78AC($v1) */
	.word	0x009E2021	/* addu        $a0, $a0, $fp */
	.word	0x8C8478A8	/* lw          $a0, 0x78A8($a0) */
	.word	0x00031A00	/* sll         $v1, $v1, 8 */
	.word	0x00005810	/* mfhi        $t3 */
	.word	0x3C0951EB	/* lui         $t1, 0x51EB */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0x00E20018	/* mult        $a3, $v0 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x005E1021	/* addu        $v0, $v0, $fp */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
	.word	0x3529851F	/* ori         $t1, $t1, 0x851F */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x000A4080	/* sll         $t0, $t2, 2 */
	.word	0x00481021	/* addu        $v0, $v0, $t0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6354A0	/* lw          $v1, 0x54A0($v1) */
	.word	0x00003812	/* mflo        $a3 */
	.word	0x8C4254A4	/* lw          $v0, 0x54A4($v0) */
	.word	0x3C168007	/* lui         $s6, 0x8007 */
	.word	0x00E90018	/* mult        $a3, $t1 */
	.word	0x00629821	/* addu        $s3, $v1, $v0 */
	.word	0x00051FC3	/* sra         $v1, $a1, 31 */
	.word	0x01631823	/* subu        $v1, $t3, $v1 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00A22823	/* subu        $a1, $a1, $v0 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x244260A8	/* addiu       $v0, $v0, 0x60A8 */
	.word	0x00052AC0	/* sll         $a1, $a1, 11 */
	.word	0x00A2A821	/* addu        $s5, $a1, $v0 */
	.word	0x00073FC3	/* sra         $a3, $a3, 31 */
	.word	0x00004810	/* mfhi        $t1 */
	.word	0x00091143	/* sra         $v0, $t1, 5 */
	.word	0x02C8B021	/* addu        $s6, $s6, $t0 */
	.word	0x3C062A00	/* lui         $a2, 0x2A00 */
	.word	0x00862025	/* or          $a0, $a0, $a2 */
	.word	0x00471023	/* subu        $v0, $v0, $a3 */
	.word	0x8ED654C0	/* lw          $s6, 0x54C0($s6) */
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
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0x004E8821	/* addu        $s1, $v0, $t6 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x02602025	/* move        $a0, $s3 */
	.word	0x00007012	/* mflo        $t6 */
	.word	0x000E12C3	/* sra         $v0, $t6, 11 */
	.word	0x00000000	/* nop */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x24520140	/* addiu       $s2, $v0, 0x140 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x240E0005	/* addiu       $t6, $zero, 0x5 */
	.word	0xA20EFFFF	/* sb          $t6, -0x1($s0) */
	.word	0x240E0028	/* addiu       $t6, $zero, 0x28 */
	.word	0xA20E0003	/* sb          $t6, 0x3($s0) */
	.word	0x8FAE0018	/* lw          $t6, 0x18($sp) */
	.word	0x02562023	/* subu        $a0, $s2, $s6 */
	.word	0xAE0E0000	/* sw          $t6, 0x0($s0) */
	.word	0x3084FFFF	/* andi        $a0, $a0, 0xFFFF */
	.word	0x26F70001	/* addiu       $s7, $s7, 0x1 */
	.word	0x00007012	/* mflo        $t6 */
	.word	0x000E12C3	/* sra         $v0, $t6, 11 */
	.word	0x00433021	/* addu        $a2, $v0, $v1 */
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
	.word	0x26B50004	/* addiu       $s5, $s5, 0x4 */
	.word	0x26730008	/* addiu       $s3, $s3, 0x8 */
	.word	0x26100018	/* addiu       $s0, $s0, 0x18 */
	.word	0x1440FFC0	/* bnez        $v0, . + 4 + (-0x40 << 2) */
	.word	0x26940018	/* addiu       $s4, $s4, 0x18 */
	.word	0x8FAE0028	/* lw          $t6, 0x28($sp) */
	.word	0x254A0001	/* addiu       $t2, $t2, 0x1 */
	.word	0x2D420003	/* sltiu       $v0, $t2, 0x3 */
	.word	0x27DE000C	/* addiu       $fp, $fp, 0xC */
	.word	0x25CE0004	/* addiu       $t6, $t6, 0x4 */
	.word	0x1440FF7F	/* bnez        $v0, . + 4 + (-0x81 << 2) */
	.word	0xAFAE0028	/* sw          $t6, 0x28($sp) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0xADA30000	/* sw          $v1, 0x0($t5) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6352F4	/* lw          $v1, 0x52F4($v1) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425430	/* lw          $v0, 0x5430($v0) */
	.word	0x00031880	/* sll         $v1, $v1, 2 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42548C	/* lw          $v0, 0x548C($v0) */
	.word	0x8C630000	/* lw          $v1, 0x0($v1) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4254A0	/* lw          $v0, 0x54A0($v0) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x24420008	/* addiu       $v0, $v0, 0x8 */
	.word	0xAC2254A0	/* sw          $v0, 0x54A0($at) */
	.word	0x00001810	/* mfhi        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x1460000E	/* bnez        $v1, . + 4 + (0xE << 2) */
	.word	0x3C025555	/* lui         $v0, 0x5555 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C8454BC	/* lw          $a0, 0x54BC($a0) */
	.word	0x34425556	/* ori         $v0, $v0, 0x5556 */
	.word	0x24840002	/* addiu       $a0, $a0, 0x2 */
	.word	0x00820018	/* mult        $a0, $v0 */
	.word	0x00041FC3	/* sra         $v1, $a0, 31 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00007010	/* mfhi        $t6 */
	.word	0x01C31823	/* subu        $v1, $t6, $v1 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00822023	/* subu        $a0, $a0, $v0 */
	.word	0xAC2454BC	/* sw          $a0, 0x54BC($at) */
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
	.globl	sgfx_step
sgfx_step:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425494	/* lw          $v0, 0x5494($v0) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x38420001	/* xori        $v0, $v0, 0x1 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC225494	/* sw          $v0, 0x5494($at) */
	.globl	sgfx_pattern_count
sgfx_pattern_count:
	.word	0x03E00008	/* jr          $ra */
	.word	0x24020018	/* addiu       $v0, $zero, 0x18 */
	.globl	sgfx_get_pattern
sgfx_get_pattern:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F0	/* lw          $v0, 0x52F0($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_set_pattern
sgfx_set_pattern:
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2452F0	/* sw          $a0, 0x52F0($at) */
	.word	0x2C820018	/* sltiu       $v0, $a0, 0x18 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x24020017	/* addiu       $v0, $zero, 0x17 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x080110B0	/* j           func_800442C0 */
	.word	0xAC2252F0	/* sw          $v0, 0x52F0($at) */
	.word	0x04810003	/* bgez        $a0, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2052F0	/* sw          $zero, 0x52F0($at) */
	.globl	func_800442C0
func_800442C0:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_key_right
sgfx_key_right:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6352F0	/* lw          $v1, 0x52F0($v1) */
	.word	0x3C02AAAA	/* lui         $v0, 0xAAAA */
	.word	0x3442AAAB	/* ori         $v0, $v0, 0xAAAB */
	.word	0x24630001	/* addiu       $v1, $v1, 0x1 */
	.word	0x00620019	/* multu       $v1, $v0 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00002810	/* mfhi        $a1 */
	.word	0x00052102	/* srl         $a0, $a1, 4 */
	.word	0x00041040	/* sll         $v0, $a0, 1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC2352F0	/* sw          $v1, 0x52F0($at) */
	.globl	sgfx_key_left
sgfx_key_left:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6352F0	/* lw          $v1, 0x52F0($v1) */
	.word	0x3C02AAAA	/* lui         $v0, 0xAAAA */
	.word	0x3442AAAB	/* ori         $v0, $v0, 0xAAAB */
	.word	0x24630017	/* addiu       $v1, $v1, 0x17 */
	.word	0x00620019	/* multu       $v1, $v0 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00002810	/* mfhi        $a1 */
	.word	0x00052102	/* srl         $a0, $a1, 4 */
	.word	0x00041040	/* sll         $v0, $a0, 1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC2352F0	/* sw          $v1, 0x52F0($at) */
	.globl	func_80044340
func_80044340:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42542C	/* lw          $v0, 0x542C($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_set_param_b
sgfx_set_param_b:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63542C	/* lw          $v1, 0x542C($v1) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2452F4	/* sw          $a0, 0x52F4($at) */
	.word	0x0083102A	/* slt         $v0, $a0, $v1 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x2462FFFF	/* addiu       $v0, $v1, -0x1 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x080110E2	/* j           func_80044388 */
	.word	0xAC2252F4	/* sw          $v0, 0x52F4($at) */
	.word	0x04810003	/* bgez        $a0, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2052F4	/* sw          $zero, 0x52F4($at) */
	.globl	func_80044388
func_80044388:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_get_param_b
sgfx_get_param_b:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F4	/* lw          $v0, 0x52F4($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_key_down
sgfx_key_down:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F4	/* lw          $v0, 0x52F4($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63542C	/* lw          $v1, 0x542C($v1) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0xAC2252F4	/* sw          $v0, 0x52F4($at) */
	.word	0x0043102A	/* slt         $v0, $v0, $v1 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x2462FFFF	/* addiu       $v0, $v1, -0x1 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2252F4	/* sw          $v0, 0x52F4($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_key_up
sgfx_key_up:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F4	/* lw          $v0, 0x52F4($v0) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0x04410003	/* bgez        $v0, . + 4 + (0x3 << 2) */
	.word	0xAC2252F4	/* sw          $v0, 0x52F4($at) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2052F4	/* sw          $zero, 0x52F4($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_set_hold
sgfx_set_hold:
	.word	0x14800008	/* bnez        $a0, . + 4 + (0x8 << 2) */
	.word	0x24020800	/* addiu       $v0, $zero, 0x800 */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6360A4	/* lw          $v1, 0x60A4($v1) */
	.word	0x24027FFF	/* addiu       $v0, $zero, 0x7FFF */
	.word	0x0043102A	/* slt         $v0, $v0, $v1 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x3402FF00	/* ori         $v0, $zero, 0xFF00 */
	.word	0x24620064	/* addiu       $v0, $v1, 0x64 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC2260A4	/* sw          $v0, 0x60A4($at) */
	.globl	sgfx_set_level
sgfx_set_level:
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC2452F8	/* sw          $a0, 0x52F8($at) */
	.globl	sgfx_key_square
sgfx_key_square:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x24420400	/* addiu       $v0, $v0, 0x400 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC2252F8	/* sw          $v0, 0x52F8($at) */
	.globl	sgfx_set_param_a
sgfx_set_param_a:
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2452FC	/* sw          $a0, 0x52FC($at) */
	.word	0x28820301	/* slti        $v0, $a0, 0x301 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x28820010	/* slti        $v0, $a0, 0x10 */
	.word	0x0801111E	/* j           func_80044478 */
	.word	0x24020300	/* addiu       $v0, $zero, 0x300 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x24020010	/* addiu       $v0, $zero, 0x10 */
	.globl	func_80044478
func_80044478:
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2252FC	/* sw          $v0, 0x52FC($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_get_param_a
sgfx_get_param_a:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252FC	/* lw          $v0, 0x52FC($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_key_up_cross
sgfx_key_up_cross:
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC225314	/* sw          $v0, 0x5314($at) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6352FC	/* lw          $v1, 0x52FC($v1) */
	.word	0x2402003C	/* addiu       $v0, $zero, 0x3C */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC225318	/* sw          $v0, 0x5318($at) */
	.word	0x24620001	/* addiu       $v0, $v1, 0x1 */
	.word	0x00031943	/* sra         $v1, $v1, 5 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2252FC	/* sw          $v0, 0x52FC($at) */
	.word	0x28420301	/* slti        $v0, $v0, 0x301 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x24020300	/* addiu       $v0, $zero, 0x300 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2252FC	/* sw          $v0, 0x52FC($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_key_down_cross
sgfx_key_down_cross:
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC225314	/* sw          $v0, 0x5314($at) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6352FC	/* lw          $v1, 0x52FC($v1) */
	.word	0x2402003C	/* addiu       $v0, $zero, 0x3C */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC225318	/* sw          $v0, 0x5318($at) */
	.word	0x2462FFFF	/* addiu       $v0, $v1, -0x1 */
	.word	0x00031943	/* sra         $v1, $v1, 5 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2252FC	/* sw          $v0, 0x52FC($at) */
	.word	0x28420010	/* slti        $v0, $v0, 0x10 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x24020010	/* addiu       $v0, $zero, 0x10 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2252FC	/* sw          $v0, 0x52FC($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_set_auto
sgfx_set_auto:
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC245320	/* sw          $a0, 0x5320($at) */
	.globl	func_80044544
func_80044544:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425320	/* lw          $v0, 0x5320($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	sgfx_get_blend
sgfx_get_blend:
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4260A4	/* lw          $v0, 0x60A4($v0) */
	.word	0x00000000	/* nop */
	.word	0x3842FF00	/* xori        $v0, $v0, 0xFF00 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x0002102B	/* sltu        $v0, $zero, $v0 */
	.globl	sgfx_key_circle
sgfx_key_circle:
	.word	0x24020023	/* addiu       $v0, $zero, 0x23 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC2260A0	/* sw          $v0, 0x60A0($at) */
	.globl	func_8004457C
func_8004457C:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0x3C04800B	/* lui         $a0, 0x800B */
	.word	0x2484790C	/* addiu       $a0, $a0, 0x790C */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0x0C017D33	/* jal         func_8005F4CC */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x34028000	/* ori         $v0, $zero, 0x8000 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC2260A4	/* sw          $v0, 0x60A4($at) */
	.word	0x24020080	/* addiu       $v0, $zero, 0x80 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA0227910	/* sb          $v0, 0x7910($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA0227911	/* sb          $v0, 0x7911($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA0227912	/* sb          $v0, 0x7912($at) */
	.word	0x24020280	/* addiu       $v0, $zero, 0x280 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA4227918	/* sh          $v0, 0x7918($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x90427913	/* lbu         $v0, 0x7913($v0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA4207914	/* sh          $zero, 0x7914($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA4207916	/* sh          $zero, 0x7916($at) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x34420002	/* ori         $v0, $v0, 0x2 */
	.word	0x8C635434	/* lw          $v1, 0x5434($v1) */
	.word	0xA0227913	/* sb          $v0, 0x7913($at) */
	.word	0x10600005	/* beqz        $v1, . + 4 + (0x5 << 2) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x14620006	/* bne         $v1, $v0, . + 4 + (0x6 << 2) */
	.word	0x240201FF	/* addiu       $v0, $zero, 0x1FF */
	.word	0x08011184	/* j           func_80044610 */
	.word	0x00000000	/* nop */
	.word	0x240201E0	/* addiu       $v0, $zero, 0x1E0 */
	.globl	func_80044610
func_80044610:
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA422791A	/* sh          $v0, 0x791A($at) */
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0x00000000	/* nop */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0x10430007	/* beq         $v0, $v1, . + 4 + (0x7 << 2) */
	.word	0x24070100	/* addiu       $a3, $zero, 0x100 */
	.word	0x0C0172D8	/* jal         func_8005CB60 */
	.word	0x00000000	/* nop */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x14430002	/* bne         $v0, $v1, . + 4 + (0x2 << 2) */
	.word	0x24070040	/* addiu       $a3, $zero, 0x40 */
	.word	0x24070100	/* addiu       $a3, $zero, 0x100 */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0x26107900	/* addiu       $s0, $s0, 0x7900 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0xAFA00010	/* sw          $zero, 0x10($sp) */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x0C01756F	/* jal         func_8005D5BC */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x0C017D8C	/* jal         func_8005F630 */
	.word	0x2485000C	/* addiu       $a1, $a0, 0xC */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	func_8004467C
func_8004467C:
	.word	0x27BDFFA0	/* addiu       $sp, $sp, -0x60 */
	.word	0xAFB70054	/* sw          $s7, 0x54($sp) */
	.word	0x0080B825	/* move        $s7, $a0 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0xAFB40048	/* sw          $s4, 0x48($sp) */
	.word	0x3C07FFFE	/* lui         $a3, 0xFFFE */
	.word	0x3C060001	/* lui         $a2, 0x1 */
	.word	0x3C058015	/* lui         $a1, 0x8015 */
	.word	0x24A5EAD0	/* addiu       $a1, $a1, -0x1530 */
	.word	0x34C6FFFE	/* ori         $a2, $a2, 0xFFFE */
	.word	0x34E70002	/* ori         $a3, $a3, 0x2 */
	.word	0x0000A025	/* move        $s4, $zero */
	.word	0x2484E2D0	/* addiu       $a0, $a0, -0x1D30 */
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
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6354D0	/* lw          $v1, 0x54D0($v1) */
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
	.word	0x080111DA	/* j           func_80044768 */
	.word	0xAFA20028	/* sw          $v0, 0x28($sp) */
	.word	0x8FA80028	/* lw          $t0, 0x28($sp) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2854D0	/* sw          $t0, 0x54D0($at) */
	.globl	func_80044768
func_80044768:
	.word	0x8FA80028	/* lw          $t0, 0x28($sp) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2854D0	/* sw          $t0, 0x54D0($at) */
	.word	0x25080004	/* addiu       $t0, $t0, 0x4 */
	.word	0x290200C9	/* slti        $v0, $t0, 0xC9 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0xAFA80028	/* sw          $t0, 0x28($sp) */
	.word	0x240800C8	/* addiu       $t0, $zero, 0xC8 */
	.word	0xAFA80028	/* sw          $t0, 0x28($sp) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x8CA578AC	/* lw          $a1, 0x78AC($a1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x3C04800B	/* lui         $a0, 0x800B */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C8478B0	/* lw          $a0, 0x78B0($a0) */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0xAC25AE2C	/* sw          $a1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278A8	/* lw          $v0, 0x78A8($v0) */
	.word	0x3C0800FF	/* lui         $t0, 0xFF */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3508FFFF	/* ori         $t0, $t0, 0xFFFF */
	.word	0x3C060001	/* lui         $a2, 0x1 */
	.word	0x3C168015	/* lui         $s6, 0x8015 */
	.word	0x26D6E2D0	/* addiu       $s6, $s6, -0x1D30 */
	.word	0x34C6E000	/* ori         $a2, $a2, 0xE000 */
	.word	0xAFA80030	/* sw          $t0, 0x30($sp) */
	.word	0x0000A025	/* move        $s4, $zero */
	.word	0x0000F025	/* move        $fp, $zero */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0x0066A821	/* addu        $s5, $v1, $a2 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC20AE34	/* sw          $zero, -0x51CC($at) */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0x26B30004	/* addiu       $s3, $s5, 0x4 */
	.word	0x00141880	/* sll         $v1, $s4, 2 */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x8C23EAD0	/* lw          $v1, -0x1530($at) */
	.word	0x8EC20000	/* lw          $v0, 0x0($s6) */
	.word	0x001490C0	/* sll         $s2, $s4, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x8FA80020	/* lw          $t0, 0x20($sp) */
	.word	0x00028A43	/* sra         $s1, $v0, 9 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0x02288821	/* addu        $s1, $s1, $t0 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x000882C3	/* sra         $s0, $t0, 11 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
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
	.word	0x00832021	/* addu        $a0, $a0, $v1 */
	.word	0x2483FFFC	/* addiu       $v1, $a0, -0x4 */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x00A31025	/* or          $v0, $a1, $v1 */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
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
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x00061243	/* sra         $v0, $a2, 9 */
	.word	0x8C8454CC	/* lw          $a0, 0x54CC($a0) */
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
	.word	0xAC24AE34	/* sw          $a0, -0x51CC($at) */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0x26D60004	/* addiu       $s6, $s6, 0x4 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE2C	/* lw          $a0, -0x51D4($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE30	/* lw          $v1, -0x51D0($v1) */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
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
	.word	0x1440FF8C	/* bnez        $v0, . + 4 + (-0x74 << 2) */
	.word	0x26B50018	/* addiu       $s5, $s5, 0x18 */
	.word	0x3C128007	/* lui         $s2, 0x8007 */
	.word	0x8E5254CC	/* lw          $s2, 0x54CC($s2) */
	.word	0x00000000	/* nop */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x00408025	/* move        $s0, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x00108100	/* sll         $s0, $s0, 4 */
	.word	0x00021100	/* sll         $v0, $v0, 4 */
	.word	0x000212C3	/* sra         $v0, $v0, 11 */
	.word	0x001082C3	/* sra         $s0, $s0, 11 */
	.word	0x26100140	/* addiu       $s0, $s0, 0x140 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3210FFFF	/* andi        $s0, $s0, 0xFFFF */
	.word	0x02028025	/* or          $s0, $s0, $v0 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x00408025	/* move        $s0, $v0 */
	.word	0x8FA80028	/* lw          $t0, 0x28($sp) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x01100018	/* mult        $t0, $s0 */
	.word	0x8C845310	/* lw          $a0, 0x5310($a0) */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x00041980	/* sll         $v1, $a0, 6 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x000318C0	/* sll         $v1, $v1, 3 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x00032080	/* sll         $a0, $v1, 2 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
	.word	0x00031980	/* sll         $v1, $v1, 6 */
	.word	0x00003812	/* mflo        $a3 */
	.word	0x8CA578B0	/* lw          $a1, 0x78B0($a1) */
	.word	0x00832021	/* addu        $a0, $a0, $v1 */
	.word	0x01020018	/* mult        $t0, $v0 */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C6378AC	/* lw          $v1, 0x78AC($v1) */
	.word	0x3C060001	/* lui         $a2, 0x1 */
	.word	0xAC25AE30	/* sw          $a1, -0x51D0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x34C69800	/* ori         $a2, $a2, 0x9800 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278A8	/* lw          $v0, 0x78A8($v0) */
	.word	0x0086B021	/* addu        $s6, $a0, $a2 */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84549C	/* lw          $a0, 0x549C($a0) */
	.word	0x00004812	/* mflo        $t1 */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x000912C3	/* sra         $v0, $t1, 11 */
	.word	0x00071AC3	/* sra         $v1, $a3, 11 */
	.word	0x24630140	/* addiu       $v1, $v1, 0x140 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0x00628025	/* or          $s0, $v1, $v0 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC20AE34	/* sw          $zero, -0x51CC($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE2C	/* lw          $v0, -0x51D4($v0) */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE28	/* lw          $a0, -0x51D8($a0) */
	.word	0x00021200	/* sll         $v0, $v0, 8 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE30	/* lw          $v1, -0x51D0($v1) */
	.word	0x8C4260A4	/* lw          $v0, 0x60A4($v0) */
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
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0xAE28FFEC	/* sw          $t0, -0x14($s1) */
	.word	0x8C6354CC	/* lw          $v1, 0x54CC($v1) */
	.word	0x001411C0	/* sll         $v0, $s4, 7 */
	.word	0x00629021	/* addu        $s2, $v1, $v0 */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x00408025	/* move        $s0, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x00108100	/* sll         $s0, $s0, 4 */
	.word	0x00021100	/* sll         $v0, $v0, 4 */
	.word	0x000212C3	/* sra         $v0, $v0, 11 */
	.word	0x001082C3	/* sra         $s0, $s0, 11 */
	.word	0x26100140	/* addiu       $s0, $s0, 0x140 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3210FFFF	/* andi        $s0, $s0, 0xFFFF */
	.word	0x02028025	/* or          $s0, $s0, $v0 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0xAE30FFFC	/* sw          $s0, -0x4($s1) */
	.word	0x02402025	/* move        $a0, $s2 */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x00408025	/* move        $s0, $v0 */
	.word	0x8FA80028	/* lw          $t0, 0x28($sp) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x01100018	/* mult        $t0, $s0 */
	.word	0x8C84549C	/* lw          $a0, 0x549C($a0) */
	.word	0xAE33FFF0	/* sw          $s3, -0x10($s1) */
	.word	0x02A03025	/* move        $a2, $s5 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00031AC3	/* sra         $v1, $v1, 11 */
	.word	0x24630140	/* addiu       $v1, $v1, 0x140 */
	.word	0x01020018	/* mult        $t0, $v0 */
	.word	0x3C023A00	/* lui         $v0, 0x3A00 */
	.word	0x02621025	/* or          $v0, $s3, $v0 */
	.word	0xAE22FFE8	/* sw          $v0, -0x18($s1) */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x000512C3	/* sra         $v0, $a1, 11 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00628025	/* or          $s0, $v1, $v0 */
	.word	0x06A10002	/* bgez        $s5, . + 4 + (0x2 << 2) */
	.word	0xAE300004	/* sw          $s0, 0x4($s1) */
	.word	0x26A6001F	/* addiu       $a2, $s5, 0x1F */
	.word	0x00061143	/* sra         $v0, $a2, 5 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE34	/* sw          $v0, -0x51CC($at) */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0x26940001	/* addiu       $s4, $s4, 0x1 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE2C	/* lw          $a0, -0x51D4($a0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE30	/* lw          $v0, -0x51D0($v0) */
	.word	0x8C63AE28	/* lw          $v1, -0x51D8($v1) */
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
	.word	0x1440FFA6	/* bnez        $v0, . + 4 + (-0x5A << 2) */
	.word	0xAEE70000	/* sw          $a3, 0x0($s7) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4260A4	/* lw          $v0, 0x60A4($v0) */
	.word	0x00000000	/* nop */
	.word	0x28422000	/* slti        $v0, $v0, 0x2000 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x08011340	/* j           func_80044D00 */
	.word	0x34848B28	/* ori         $a0, $a0, 0x8B28 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.globl	func_80044D00
func_80044D00:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4254CC	/* lw          $v0, 0x54CC($v0) */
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x24420032	/* addiu       $v0, $v0, 0x32 */
	.word	0xAC2254CC	/* sw          $v0, 0x54CC($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0060	/* addiu       $sp, $sp, 0x60 */
	.globl	func_80044DAC
func_80044DAC:
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42E2D0	/* lw          $v0, -0x1D30($v0) */
	.word	0x27BDFFC8	/* addiu       $sp, $sp, -0x38 */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0x00029183	/* sra         $s2, $v0, 6 */
	.word	0x02520018	/* mult        $s2, $s2 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42EAD0	/* lw          $v0, -0x1530($v0) */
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
	.word	0x0C016683	/* jal         func_80059A0C */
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
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x04610003	/* bgez        $v1, . + 4 + (0x3 << 2) */
	.word	0x286200C1	/* slti        $v0, $v1, 0xC1 */
	.word	0x0801139A	/* j           func_80044E68 */
	.word	0x00001825	/* move        $v1, $zero */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x24130001	/* addiu       $s3, $zero, 0x1 */
	.word	0x240300C0	/* addiu       $v1, $zero, 0xC0 */
	.globl	func_80044E68
func_80044E68:
	.word	0x24130001	/* addiu       $s3, $zero, 0x1 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x244278CC	/* addiu       $v0, $v0, 0x78CC */
	.word	0x0040B825	/* move        $s7, $v0 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x00032200	/* sll         $a0, $v1, 8 */
	.word	0x8EE30000	/* lw          $v1, 0x0($s7) */
	.word	0x8C4278D4	/* lw          $v0, 0x78D4($v0) */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x3C025000	/* lui         $v0, 0x5000 */
	.word	0x00622025	/* or          $a0, $v1, $v0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0x26430140	/* addiu       $v1, $s2, 0x140 */
	.word	0x00511021	/* addu        $v0, $v0, $s1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x3C1500FF	/* lui         $s5, 0xFF */
	.word	0x36B5FFFF	/* ori         $s5, $s5, 0xFFFF */
	.word	0x00628825	/* or          $s1, $v1, $v0 */
	.word	0x3C1EFF00	/* lui         $fp, 0xFF00 */
	.word	0x24140014	/* addiu       $s4, $zero, 0x14 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x00000000	/* nop */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x8C42E2D0	/* lw          $v0, -0x1D30($v0) */
	.word	0x00000000	/* nop */
	.word	0x00029183	/* sra         $s2, $v0, 6 */
	.word	0x02520018	/* mult        $s2, $s2 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x8C42EAD0	/* lw          $v0, -0x1530($v0) */
	.word	0x26430140	/* addiu       $v1, $s2, 0x140 */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x00028983	/* sra         $s1, $v0, 6 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x00511021	/* addu        $v0, $v0, $s1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x02310018	/* mult        $s1, $s1 */
	.word	0x00628825	/* or          $s1, $v1, $v0 */
	.word	0xAE110010	/* sw          $s1, 0x10($s0) */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00852021	/* addu        $a0, $a0, $a1 */
	.word	0x00000000	/* nop */
	.word	0x0C016683	/* jal         func_80059A0C */
	.word	0x00042300	/* sll         $a0, $a0, 12 */
	.word	0x00021303	/* sra         $v0, $v0, 12 */
	.word	0x24030100	/* addiu       $v1, $zero, 0x100 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021883	/* sra         $v1, $v0, 2 */
	.word	0x04610003	/* bgez        $v1, . + 4 + (0x3 << 2) */
	.word	0x286200C1	/* slti        $v0, $v1, 0xC1 */
	.word	0x080113F0	/* j           func_80044FC0 */
	.word	0x00001825	/* move        $v1, $zero */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240300C0	/* addiu       $v1, $zero, 0xC0 */
	.globl	func_80044FC0
func_80044FC0:
	.word	0x00032200	/* sll         $a0, $v1, 8 */
	.word	0x8EE30000	/* lw          $v1, 0x0($s7) */
	.word	0x8EE20008	/* lw          $v0, 0x8($s7) */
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
	.word	0x1440FFAB	/* bnez        $v0, . + 4 + (-0x55 << 2) */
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
	.globl	func_80045050
func_80045050:
	.word	0x27BDFFF0	/* addiu       $sp, $sp, -0x10 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425318	/* lw          $v0, 0x5318($v0) */
	.word	0xAFB20008	/* sw          $s2, 0x8($sp) */
	.word	0xAFB10004	/* sw          $s1, 0x4($sp) */
	.word	0x00806825	/* move        $t5, $a0 */
	.word	0x104000AB	/* beqz        $v0, . + 4 + (0xAB << 2) */
	.word	0xAFB00000	/* sw          $s0, 0x0($sp) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635320	/* lw          $v1, 0x5320($v1) */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x106000A5	/* beqz        $v1, . + 4 + (0xA5 << 2) */
	.word	0xAC225318	/* sw          $v0, 0x5318($at) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6352FC	/* lw          $v1, 0x52FC($v1) */
	.word	0x00000000	/* nop */
	.word	0x28620020	/* slti        $v0, $v1, 0x20 */
	.word	0x1440000E	/* bnez        $v0, . + 4 + (0xE << 2) */
	.word	0x00608025	/* move        $s0, $v1 */
	.word	0x28620040	/* slti        $v0, $v1, 0x40 */
	.word	0x1440000B	/* bnez        $v0, . + 4 + (0xB << 2) */
	.word	0x00038043	/* sra         $s0, $v1, 1 */
	.word	0x28620080	/* slti        $v0, $v1, 0x80 */
	.word	0x14400008	/* bnez        $v0, . + 4 + (0x8 << 2) */
	.word	0x00038083	/* sra         $s0, $v1, 2 */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x000380C3	/* sra         $s0, $v1, 3 */
	.word	0x28620200	/* slti        $v0, $v1, 0x200 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00038103	/* sra         $s0, $v1, 4 */
	.word	0x00038143	/* sra         $s0, $v1, 5 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C050002	/* lui         $a1, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34A58B00	/* ori         $a1, $a1, 0x8B00 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00452821	/* addu        $a1, $v0, $a1 */
	.word	0x8CA40000	/* lw          $a0, 0x0($a1) */
	.word	0x8DA30000	/* lw          $v1, 0x0($t5) */
	.word	0x3C0700FF	/* lui         $a3, 0xFF */
	.word	0x34E7FFFF	/* ori         $a3, $a3, 0xFFFF */
	.word	0x3C06FF00	/* lui         $a2, 0xFF00 */
	.word	0x3C0F8007	/* lui         $t7, 0x8007 */
	.word	0x00862024	/* and         $a0, $a0, $a2 */
	.word	0x00671824	/* and         $v1, $v1, $a3 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0x8DEF549C	/* lw          $t7, 0x549C($t7) */
	.word	0xACA40000	/* sw          $a0, 0x0($a1) */
	.word	0x8DA30000	/* lw          $v1, 0x0($t5) */
	.word	0x00A72824	/* and         $a1, $a1, $a3 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00651825	/* or          $v1, $v1, $a1 */
	.word	0x3C0C00FF	/* lui         $t4, 0xFF */
	.word	0x358CFFFF	/* ori         $t4, $t4, 0xFFFF */
	.word	0xADA30000	/* sw          $v1, 0x0($t5) */
	.word	0x0040C825	/* move        $t9, $v0 */
	.word	0x00009025	/* move        $s2, $zero */
	.word	0x3C18FF00	/* lui         $t8, 0xFF00 */
	.word	0x00007025	/* move        $t6, $zero */
	.word	0x24110010	/* addiu       $s1, $zero, 0x10 */
	.word	0x02110018	/* mult        $s0, $s1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x04410003	/* bgez        $v0, . + 4 + (0x3 << 2) */
	.word	0x000218C3	/* sra         $v1, $v0, 3 */
	.word	0x24420007	/* addiu       $v0, $v0, 0x7 */
	.word	0x000218C3	/* sra         $v1, $v0, 3 */
	.word	0x006F102A	/* slt         $v0, $v1, $t7 */
	.word	0x10400061	/* beqz        $v0, . + 4 + (0x61 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425314	/* lw          $v0, 0x5314($v0) */
	.word	0x00000000	/* nop */
	.word	0x04410004	/* bgez        $v0, . + 4 + (0x4 << 2) */
	.word	0x24640004	/* addiu       $a0, $v1, 0x4 */
	.word	0x2464FFFC	/* addiu       $a0, $v1, -0x4 */
	.word	0x0801146F	/* j           func_800451BC */
	.word	0x24630004	/* addiu       $v1, $v1, 0x4 */
	.word	0x2463FFFC	/* addiu       $v1, $v1, -0x4 */
	.globl	func_800451BC
func_800451BC:
	.word	0x3C020002	/* lui         $v0, 0x2 */
	.word	0x34428680	/* ori         $v0, $v0, 0x8680 */
	.word	0x01C21021	/* addu        $v0, $t6, $v0 */
	.word	0x03225821	/* addu        $t3, $t9, $v0 */
	.word	0x01E42821	/* addu        $a1, $t7, $a0 */
	.word	0x01E33021	/* addu        $a2, $t7, $v1 */
	.word	0xA5660022	/* sh          $a2, 0x22($t3) */
	.word	0xA566001A	/* sh          $a2, 0x1A($t3) */
	.word	0xA5650012	/* sh          $a1, 0x12($t3) */
	.word	0xA565000A	/* sh          $a1, 0xA($t3) */
	.word	0x00604825	/* move        $t1, $v1 */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x00781824	/* and         $v1, $v1, $t8 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x00804025	/* move        $t0, $a0 */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x016C1824	/* and         $v1, $t3, $t4 */
	.word	0x00581024	/* and         $v0, $v0, $t8 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x348486A4	/* ori         $a0, $a0, 0x86A4 */
	.word	0x01C42021	/* addu        $a0, $t6, $a0 */
	.word	0xADA20000	/* sw          $v0, 0x0($t5) */
	.word	0x03245821	/* addu        $t3, $t9, $a0 */
	.word	0xA5650012	/* sh          $a1, 0x12($t3) */
	.word	0xA565000A	/* sh          $a1, 0xA($t3) */
	.word	0xA5660022	/* sh          $a2, 0x22($t3) */
	.word	0xA566001A	/* sh          $a2, 0x1A($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00781824	/* and         $v1, $v1, $t8 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x016C1824	/* and         $v1, $t3, $t4 */
	.word	0x3C070002	/* lui         $a3, 0x2 */
	.word	0x00581024	/* and         $v0, $v0, $t8 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x34E788C0	/* ori         $a3, $a3, 0x88C0 */
	.word	0x01C73821	/* addu        $a3, $t6, $a3 */
	.word	0xADA20000	/* sw          $v0, 0x0($t5) */
	.word	0x03275821	/* addu        $t3, $t9, $a3 */
	.word	0x01E84023	/* subu        $t0, $t7, $t0 */
	.word	0x01E94823	/* subu        $t1, $t7, $t1 */
	.word	0xA5690022	/* sh          $t1, 0x22($t3) */
	.word	0xA569001A	/* sh          $t1, 0x1A($t3) */
	.word	0xA5680012	/* sh          $t0, 0x12($t3) */
	.word	0xA568000A	/* sh          $t0, 0xA($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00781824	/* and         $v1, $v1, $t8 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x016C1824	/* and         $v1, $t3, $t4 */
	.word	0x3C0A0002	/* lui         $t2, 0x2 */
	.word	0x00581024	/* and         $v0, $v0, $t8 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x354A88E4	/* ori         $t2, $t2, 0x88E4 */
	.word	0x01CA5021	/* addu        $t2, $t6, $t2 */
	.word	0xADA20000	/* sw          $v0, 0x0($t5) */
	.word	0x032A5821	/* addu        $t3, $t9, $t2 */
	.word	0xA5680012	/* sh          $t0, 0x12($t3) */
	.word	0xA568000A	/* sh          $t0, 0xA($t3) */
	.word	0xA5690022	/* sh          $t1, 0x22($t3) */
	.word	0xA569001A	/* sh          $t1, 0x1A($t3) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00781824	/* and         $v1, $v1, $t8 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x8DA30000	/* lw          $v1, 0x0($t5) */
	.word	0x016C1024	/* and         $v0, $t3, $t4 */
	.word	0x00781824	/* and         $v1, $v1, $t8 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x26520001	/* addiu       $s2, $s2, 0x1 */
	.word	0x2A420008	/* slti        $v0, $s2, 0x8 */
	.word	0x25CE0048	/* addiu       $t6, $t6, 0x48 */
	.word	0x26310010	/* addiu       $s1, $s1, 0x10 */
	.word	0x1440FF96	/* bnez        $v0, . + 4 + (-0x6A << 2) */
	.word	0xADA30000	/* sw          $v1, 0x0($t5) */
	.word	0x8FB20008	/* lw          $s2, 0x8($sp) */
	.word	0x8FB10004	/* lw          $s1, 0x4($sp) */
	.word	0x8FB00000	/* lw          $s0, 0x0($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0010	/* addiu       $sp, $sp, 0x10 */
	.globl	func_8004532C
func_8004532C:
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4260A4	/* lw          $v0, 0x60A4($v0) */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x2463790C	/* addiu       $v1, $v1, 0x790C */
	.word	0x8C65FFF4	/* lw          $a1, -0xC($v1) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0xA0227910	/* sb          $v0, 0x7910($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA0227911	/* sb          $v0, 0x7911($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xA0227912	/* sb          $v0, 0x7912($at) */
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
	.globl	func_80045398
func_80045398:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425490	/* lw          $v0, 0x5490($v0) */
	.word	0x8C6352FC	/* lw          $v1, 0x52FC($v1) */
	.word	0x3C078015	/* lui         $a3, 0x8015 */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x3C0251EB	/* lui         $v0, 0x51EB */
	.word	0x3442851F	/* ori         $v0, $v0, 0x851F */
	.word	0x3C058015	/* lui         $a1, 0x8015 */
	.word	0x24A5E2D0	/* addiu       $a1, $a1, -0x1D30 */
	.word	0x24E7EAD0	/* addiu       $a3, $a3, -0x1530 */
	.word	0x00004025	/* move        $t0, $zero */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x2442FAD0	/* addiu       $v0, $v0, -0x530 */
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
	.globl	func_80045448
func_80045448:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F0	/* lw          $v0, 0x52F0($v0) */
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8C635324	/* lw          $v1, 0x5324($v1) */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x2C620018	/* sltiu       $v0, $v1, 0x18 */
	.word	0x104002CC	/* beqz        $v0, . + 4 + (0x2CC << 2) */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C228930	/* lw          $v0, -0x76D0($at) */
	.word	0x00000000	/* nop */
	.word	0x00400008	/* jr          $v0 */
	.word	0x00000000	/* nop */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278A8	/* sw          $v0, 0x78A8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA55444	/* lw          $a1, 0x5444($a1) */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x8CC65448	/* lw          $a2, 0x5448($a2) */
	.word	0xAC25AE28	/* sw          $a1, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078007	/* lui         $a3, 0x8007 */
	.word	0x8CE7544C	/* lw          $a3, 0x544C($a3) */
	.word	0xAC26AE2C	/* sw          $a2, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC27AE30	/* sw          $a3, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278B4	/* sw          $v0, 0x78B4($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378B8	/* sw          $v1, 0x78B8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x080117EB	/* j           func_80045FAC */
	.word	0xAC2478BC	/* sw          $a0, 0x78BC($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE34	/* sw          $v0, -0x51CC($at) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C8452F8	/* lw          $a0, 0x52F8($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x00042202	/* srl         $a0, $a0, 8 */
	.word	0x8C63AE38	/* lw          $v1, -0x51C8($v1) */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x0801159E	/* j           func_80045678 */
	.word	0x2463FFE2	/* addiu       $v1, $v1, -0x1E */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE34	/* sw          $v0, -0x51CC($at) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C8452F8	/* lw          $a0, 0x52F8($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE38	/* lw          $v1, -0x51C8($v1) */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x00042202	/* srl         $a0, $a0, 8 */
	.word	0x2463FFEC	/* addiu       $v1, $v1, -0x14 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.globl	func_80045678
func_80045678:
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE38	/* sw          $v1, -0x51C8($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278A8	/* sw          $v0, 0x78A8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x080117EB	/* j           func_80045FAC */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278A8	/* sw          $v0, 0x78A8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA55444	/* lw          $a1, 0x5444($a1) */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x8CC65448	/* lw          $a2, 0x5448($a2) */
	.word	0xAC25AE28	/* sw          $a1, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078007	/* lui         $a3, 0x8007 */
	.word	0x8CE7544C	/* lw          $a3, 0x544C($a3) */
	.word	0xAC26AE2C	/* sw          $a2, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x080116BF	/* j           func_80045AFC */
	.word	0xAC27AE30	/* sw          $a3, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x24120014	/* addiu       $s2, $zero, 0x14 */
	.word	0x00008825	/* move        $s1, $zero */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0x00008025	/* move        $s0, $zero */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0x26310001	/* addiu       $s1, $s1, 0x1 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0xAC2278A8	/* sw          $v0, 0x78A8($at) */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00521021	/* addu        $v0, $v0, $s2 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.word	0x2A220006	/* slti        $v0, $s1, 0x6 */
	.word	0x1440FFE8	/* bnez        $v0, . + 4 + (-0x18 << 2) */
	.word	0x2610000C	/* addiu       $s0, $s0, 0xC */
	.word	0x080117EB	/* j           func_80045FAC */
	.word	0x00000000	/* nop */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x24120014	/* addiu       $s2, $zero, 0x14 */
	.word	0x00008825	/* move        $s1, $zero */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0x00008025	/* move        $s0, $zero */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0x26310001	/* addiu       $s1, $s1, 0x1 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0xAC2278A8	/* sw          $v0, 0x78A8($at) */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00521021	/* addu        $v0, $v0, $s2 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.word	0x2A220006	/* slti        $v0, $s1, 0x6 */
	.word	0x1440FFE8	/* bnez        $v0, . + 4 + (-0x18 << 2) */
	.word	0x2610000C	/* addiu       $s0, $s0, 0xC */
	.word	0x080117EB	/* j           func_80045FAC */
	.word	0x00000000	/* nop */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x2412000A	/* addiu       $s2, $zero, 0xA */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0x00008825	/* move        $s1, $zero */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C8452F8	/* lw          $a0, 0x52F8($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x00042202	/* srl         $a0, $a0, 8 */
	.word	0x8C63AE38	/* lw          $v1, -0x51C8($v1) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x2463FFEC	/* addiu       $v1, $v1, -0x14 */
	.word	0xAC23AE38	/* sw          $v1, -0x51C8($at) */
	.word	0x00008025	/* move        $s0, $zero */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0x26310001	/* addiu       $s1, $s1, 0x1 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0xAC2278A8	/* sw          $v0, 0x78A8($at) */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x00300821	/* addu        $at, $at, $s0 */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00521021	/* addu        $v0, $v0, $s2 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.word	0x2A220003	/* slti        $v0, $s1, 0x3 */
	.word	0x1440FFE8	/* bnez        $v0, . + 4 + (-0x18 << 2) */
	.word	0x2610000C	/* addiu       $s0, $s0, 0xC */
	.word	0x080117EB	/* j           func_80045FAC */
	.word	0x00000000	/* nop */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0x24A578A8	/* addiu       $a1, $a1, 0x78A8 */
	.word	0x24420014	/* addiu       $v0, $v0, 0x14 */
	.word	0xACA20000	/* sw          $v0, 0x0($a1) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x24630014	/* addiu       $v1, $v1, 0x14 */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x24840014	/* addiu       $a0, $a0, 0x14 */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x28420100	/* slti        $v0, $v0, 0x100 */
	.word	0x14400004	/* bnez        $v0, . + 4 + (0x4 << 2) */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0xACA20000	/* sw          $v0, 0x0($a1) */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x28820100	/* slti        $v0, $a0, 0x100 */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC2278AC	/* sw          $v0, 0x78AC($at) */
	.word	0x28820100	/* slti        $v0, $a0, 0x100 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC2278B0	/* sw          $v0, 0x78B0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425444	/* lw          $v0, 0x5444($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C635448	/* lw          $v1, 0x5448($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84544C	/* lw          $a0, 0x544C($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.globl	func_80045AFC
func_80045AFC:
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0x00000000	/* nop */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x24420014	/* addiu       $v0, $v0, 0x14 */
	.word	0xAC2278B4	/* sw          $v0, 0x78B4($at) */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x24630014	/* addiu       $v1, $v1, 0x14 */
	.word	0xAC2378B8	/* sw          $v1, 0x78B8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x24840014	/* addiu       $a0, $a0, 0x14 */
	.word	0xAC2478BC	/* sw          $a0, 0x78BC($at) */
	.word	0x28420100	/* slti        $v0, $v0, 0x100 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC2278B4	/* sw          $v0, 0x78B4($at) */
	.word	0x28620100	/* slti        $v0, $v1, 0x100 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x28820100	/* slti        $v0, $a0, 0x100 */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC2278B8	/* sw          $v0, 0x78B8($at) */
	.word	0x28820100	/* slti        $v0, $a0, 0x100 */
	.word	0x14400104	/* bnez        $v0, . + 4 + (0x104 << 2) */
	.word	0x240200FF	/* addiu       $v0, $zero, 0xFF */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x080117EB	/* j           func_80045FAC */
	.word	0xAC2278BC	/* sw          $v0, 0x78BC($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278A8	/* sw          $v0, 0x78A8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA55450	/* lw          $a1, 0x5450($a1) */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x8CC65454	/* lw          $a2, 0x5454($a2) */
	.word	0xAC25AE28	/* sw          $a1, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078007	/* lui         $a3, 0x8007 */
	.word	0x8CE75458	/* lw          $a3, 0x5458($a3) */
	.word	0xAC26AE2C	/* sw          $a2, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC27AE30	/* sw          $a3, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278C0	/* sw          $v0, 0x78C0($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378C4	/* sw          $v1, 0x78C4($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x080117EB	/* j           func_80045FAC */
	.word	0xAC2478C8	/* sw          $a0, 0x78C8($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278A8	/* sw          $v0, 0x78A8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378AC	/* sw          $v1, 0x78AC($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA5545C	/* lw          $a1, 0x545C($a1) */
	.word	0xAC2478B0	/* sw          $a0, 0x78B0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x8CC65460	/* lw          $a2, 0x5460($a2) */
	.word	0xAC25AE28	/* sw          $a1, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078007	/* lui         $a3, 0x8007 */
	.word	0x8CE75464	/* lw          $a3, 0x5464($a3) */
	.word	0xAC26AE2C	/* sw          $a2, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0801176B	/* j           func_80045DAC */
	.word	0xAC27AE30	/* sw          $a3, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42545C	/* lw          $v0, 0x545C($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C635460	/* lw          $v1, 0x5460($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845464	/* lw          $a0, 0x5464($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.globl	func_80045DAC
func_80045DAC:
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0x00000000	/* nop */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278CC	/* sw          $v0, 0x78CC($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378D0	/* sw          $v1, 0x78D0($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x080117EB	/* j           func_80045FAC */
	.word	0xAC2478D4	/* sw          $a0, 0x78D4($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425480	/* lw          $v0, 0x5480($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C635484	/* lw          $v1, 0x5484($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845488	/* lw          $a0, 0x5488($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278F0	/* sw          $v0, 0x78F0($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378F4	/* sw          $v1, 0x78F4($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA55468	/* lw          $a1, 0x5468($a1) */
	.word	0xAC2478F8	/* sw          $a0, 0x78F8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x8CC6546C	/* lw          $a2, 0x546C($a2) */
	.word	0xAC25AE28	/* sw          $a1, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078007	/* lui         $a3, 0x8007 */
	.word	0x8CE75470	/* lw          $a3, 0x5470($a3) */
	.word	0xAC26AE2C	/* sw          $a2, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC27AE30	/* sw          $a3, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x24420400	/* addiu       $v0, $v0, 0x400 */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278D8	/* sw          $v0, 0x78D8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378DC	/* sw          $v1, 0x78DC($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA55474	/* lw          $a1, 0x5474($a1) */
	.word	0xAC2478E0	/* sw          $a0, 0x78E0($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x8CC65478	/* lw          $a2, 0x5478($a2) */
	.word	0xAC25AE28	/* sw          $a1, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C078007	/* lui         $a3, 0x8007 */
	.word	0x8CE7547C	/* lw          $a3, 0x547C($a3) */
	.word	0xAC26AE2C	/* sw          $a2, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC27AE30	/* sw          $a3, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x24420400	/* addiu       $v0, $v0, 0x400 */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0xAC2278E4	/* sw          $v0, 0x78E4($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE30	/* lw          $a0, -0x51D0($a0) */
	.word	0xAC2378E8	/* sw          $v1, 0x78E8($at) */
	.word	0x3C01800B	/* lui         $at, 0x800B */
	.word	0xAC2478EC	/* sw          $a0, 0x78EC($at) */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	func_80045FC4
func_80045FC4:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x27BDFFC0	/* addiu       $sp, $sp, -0x40 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0xAFB60030	/* sw          $s6, 0x30($sp) */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x0080B025	/* move        $s6, $a0 */
	.word	0x3C040001	/* lui         $a0, 0x1 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34849800	/* ori         $a0, $a0, 0x9800 */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFBE0038	/* sw          $fp, 0x38($sp) */
	.word	0xAFB70034	/* sw          $s7, 0x34($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0064A021	/* addu        $s4, $v1, $a0 */
	.word	0x3C178015	/* lui         $s7, 0x8015 */
	.word	0x3C1E00FF	/* lui         $fp, 0xFF */
	.word	0x3C12800B	/* lui         $s2, 0x800B */
	.word	0xAFB5002C	/* sw          $s5, 0x2C($sp) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x26900020	/* addiu       $s0, $s4, 0x20 */
	.word	0x0000A825	/* move        $s5, $zero */
	.word	0x265278A8	/* addiu       $s2, $s2, 0x78A8 */
	.word	0x37DEFFFF	/* ori         $fp, $fp, 0xFFFF */
	.word	0x26F7E2D0	/* addiu       $s7, $s7, -0x1D30 */
	.word	0xAFBF003C	/* sw          $ra, 0x3C($sp) */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0x3C08FF00	/* lui         $t0, 0xFF00 */
	.word	0x8EE20000	/* lw          $v0, 0x0($s7) */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00028983	/* sra         $s1, $v0, 6 */
	.word	0x02310018	/* mult        $s1, $s1 */
	.word	0x00151080	/* sll         $v0, $s5, 2 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C22EAD0	/* lw          $v0, -0x1530($at) */
	.word	0xAFA80010	/* sw          $t0, 0x10($sp) */
	.word	0x00029983	/* sra         $s3, $v0, 6 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x02730018	/* mult        $s3, $s3 */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C016683	/* jal         func_80059A0C */
	.word	0x00652021	/* addu        $a0, $v1, $a1 */
	.word	0x8FA80010	/* lw          $t0, 0x10($sp) */
	.word	0x00023283	/* sra         $a2, $v0, 10 */
	.word	0x14C00002	/* bnez        $a2, . + 4 + (0x2 << 2) */
	.word	0x24020008	/* addiu       $v0, $zero, 0x8 */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0xA202FFE3	/* sb          $v0, -0x1D($s0) */
	.word	0x24020038	/* addiu       $v0, $zero, 0x38 */
	.word	0xA202FFE7	/* sb          $v0, -0x19($s0) */
	.word	0x8E440004	/* lw          $a0, 0x4($s2) */
	.word	0x8E430008	/* lw          $v1, 0x8($s2) */
	.word	0x8E420000	/* lw          $v0, 0x0($s2) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x3C033A00	/* lui         $v1, 0x3A00 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAE02FFE4	/* sw          $v0, -0x1C($s0) */
	.word	0x8E440010	/* lw          $a0, 0x10($s2) */
	.word	0x8E420014	/* lw          $v0, 0x14($s2) */
	.word	0x8E43000C	/* lw          $v1, 0xC($s2) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE03FFEC	/* sw          $v1, -0x14($s0) */
	.word	0x8E440004	/* lw          $a0, 0x4($s2) */
	.word	0x8E420008	/* lw          $v0, 0x8($s2) */
	.word	0x8E430000	/* lw          $v1, 0x0($s2) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE03FFF4	/* sw          $v1, -0xC($s0) */
	.word	0x8E440010	/* lw          $a0, 0x10($s2) */
	.word	0x8E420014	/* lw          $v0, 0x14($s2) */
	.word	0x8E43000C	/* lw          $v1, 0xC($s2) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE03FFFC	/* sw          $v1, -0x4($s0) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84549C	/* lw          $a0, 0x549C($a0) */
	.word	0x24C5FEC0	/* addiu       $a1, $a2, -0x140 */
	.word	0x00932021	/* addu        $a0, $a0, $s3 */
	.word	0x00861823	/* subu        $v1, $a0, $a2 */
	.word	0x02252823	/* subu        $a1, $s1, $a1 */
	.word	0x30A5FFFF	/* andi        $a1, $a1, 0xFFFF */
	.word	0x00031C00	/* sll         $v1, $v1, 16 */
	.word	0x00A31025	/* or          $v0, $a1, $v1 */
	.word	0xAE02FFE8	/* sw          $v0, -0x18($s0) */
	.word	0x24C20140	/* addiu       $v0, $a2, 0x140 */
	.word	0x02221021	/* addu        $v0, $s1, $v0 */
	.word	0x00862021	/* addu        $a0, $a0, $a2 */
	.word	0x00042400	/* sll         $a0, $a0, 16 */
	.word	0x3042FFFF	/* andi        $v0, $v0, 0xFFFF */
	.word	0x00431825	/* or          $v1, $v0, $v1 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0x00A42825	/* or          $a1, $a1, $a0 */
	.word	0xAE05FFF8	/* sw          $a1, -0x8($s0) */
	.word	0xAE020000	/* sw          $v0, 0x0($s0) */
	.word	0xAE03FFF0	/* sw          $v1, -0x10($s0) */
	.word	0x8EC20000	/* lw          $v0, 0x0($s6) */
	.word	0x8E830000	/* lw          $v1, 0x0($s4) */
	.word	0x005E1024	/* and         $v0, $v0, $fp */
	.word	0x00681824	/* and         $v1, $v1, $t0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE830000	/* sw          $v1, 0x0($s4) */
	.word	0x8EC70000	/* lw          $a3, 0x0($s6) */
	.word	0x029E1024	/* and         $v0, $s4, $fp */
	.word	0x00E83824	/* and         $a3, $a3, $t0 */
	.word	0x00E23825	/* or          $a3, $a3, $v0 */
	.word	0x26B50001	/* addiu       $s5, $s5, 0x1 */
	.word	0x2AA20200	/* slti        $v0, $s5, 0x200 */
	.word	0x26940024	/* addiu       $s4, $s4, 0x24 */
	.word	0x26F70004	/* addiu       $s7, $s7, 0x4 */
	.word	0x26100024	/* addiu       $s0, $s0, 0x24 */
	.word	0x1440FF9F	/* bnez        $v0, . + 4 + (-0x61 << 2) */
	.word	0xAEC70000	/* sw          $a3, 0x0($s6) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.globl	func_8004627C
func_8004627C:
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42E2D0	/* lw          $v0, -0x1D30($v0) */
	.word	0x27BDFF98	/* addiu       $sp, $sp, -0x68 */
	.word	0xAFB20048	/* sw          $s2, 0x48($sp) */
	.word	0xAFB60058	/* sw          $s6, 0x58($sp) */
	.word	0x00029183	/* sra         $s2, $v0, 6 */
	.word	0x2A42FEDE	/* slti        $v0, $s2, -0x122 */
	.word	0x0080B025	/* move        $s6, $a0 */
	.word	0xAFBF0064	/* sw          $ra, 0x64($sp) */
	.word	0xAFBE0060	/* sw          $fp, 0x60($sp) */
	.word	0xAFB7005C	/* sw          $s7, 0x5C($sp) */
	.word	0xAFB50054	/* sw          $s5, 0x54($sp) */
	.word	0xAFB40050	/* sw          $s4, 0x50($sp) */
	.word	0xAFB3004C	/* sw          $s3, 0x4C($sp) */
	.word	0xAFB10044	/* sw          $s1, 0x44($sp) */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0xAFB00040	/* sw          $s0, 0x40($sp) */
	.word	0x080118B6	/* j           func_800462D8 */
	.word	0x2412FEDE	/* addiu       $s2, $zero, -0x122 */
	.word	0x2A420123	/* slti        $v0, $s2, 0x123 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24120122	/* addiu       $s2, $zero, 0x122 */
	.globl	func_800462D8
func_800462D8:
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42EAD0	/* lw          $v0, -0x1530($v0) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84549C	/* lw          $a0, 0x549C($a0) */
	.word	0x00028983	/* sra         $s1, $v0, 6 */
	.word	0x2402001E	/* addiu       $v0, $zero, 0x1E */
	.word	0x00441823	/* subu        $v1, $v0, $a0 */
	.word	0x0223102A	/* slt         $v0, $s1, $v1 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2483FFE2	/* addiu       $v1, $a0, -0x1E */
	.word	0x0071102A	/* slt         $v0, $v1, $s1 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x24070001	/* addiu       $a3, $zero, 0x1 */
	.word	0x00608825	/* move        $s1, $v1 */
	.word	0x24070001	/* addiu       $a3, $zero, 0x1 */
	.word	0x02520018	/* mult        $s2, $s2 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0x26430140	/* addiu       $v1, $s2, 0x140 */
	.word	0x00511021	/* addu        $v0, $v0, $s1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x0062B825	/* or          $s7, $v1, $v0 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x8CA578AC	/* lw          $a1, 0x78AC($a1) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x8C6378A8	/* lw          $v1, 0x78A8($v1) */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
	.word	0x02310018	/* mult        $s1, $s1 */
	.word	0x00052A00	/* sll         $a1, $a1, 8 */
	.word	0x00651825	/* or          $v1, $v1, $a1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x3C023200	/* lui         $v0, 0x3200 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAFA30028	/* sw          $v1, 0x28($sp) */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x8CA578B8	/* lw          $a1, 0x78B8($a1) */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278BC	/* lw          $v0, 0x78BC($v0) */
	.word	0x8C6378B4	/* lw          $v1, 0x78B4($v1) */
	.word	0xAFA70010	/* sw          $a3, 0x10($sp) */
	.word	0x00052A00	/* sll         $a1, $a1, 8 */
	.word	0x3C0700FF	/* lui         $a3, 0xFF */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00651825	/* or          $v1, $v1, $a1 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x34E7FFFF	/* ori         $a3, $a3, 0xFFFF */
	.word	0xAFA70038	/* sw          $a3, 0x38($sp) */
	.word	0xAFA30030	/* sw          $v1, 0x30($sp) */
	.word	0x241E001C	/* addiu       $fp, $zero, 0x1C */
	.word	0x24150004	/* addiu       $s5, $zero, 0x4 */
	.word	0xAFA00018	/* sw          $zero, 0x18($sp) */
	.word	0x0C016683	/* jal         func_80059A0C */
	.word	0x00862021	/* addu        $a0, $a0, $a2 */
	.word	0x00021183	/* sra         $v0, $v0, 6 */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x02402825	/* move        $a1, $s2 */
	.word	0x0C016A80	/* jal         func_8005AA00 */
	.word	0xAFA20020	/* sw          $v0, 0x20($sp) */
	.word	0x00029B03	/* sra         $s3, $v0, 12 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x00551021	/* addu        $v0, $v0, $s5 */
	.word	0x8C42E2D0	/* lw          $v0, -0x1D30($v0) */
	.word	0x00000000	/* nop */
	.word	0x00029183	/* sra         $s2, $v0, 6 */
	.word	0x2A42FEDE	/* slti        $v0, $s2, -0x122 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x2A420123	/* slti        $v0, $s2, 0x123 */
	.word	0x08011905	/* j           func_80046414 */
	.word	0x2412FEDE	/* addiu       $s2, $zero, -0x122 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24120122	/* addiu       $s2, $zero, 0x122 */
	.globl	func_80046414
func_80046414:
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x00551021	/* addu        $v0, $v0, $s5 */
	.word	0x8C42EAD0	/* lw          $v0, -0x1530($v0) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84549C	/* lw          $a0, 0x549C($a0) */
	.word	0x00028983	/* sra         $s1, $v0, 6 */
	.word	0x2402001E	/* addiu       $v0, $zero, 0x1E */
	.word	0x00441823	/* subu        $v1, $v0, $a0 */
	.word	0x0223102A	/* slt         $v0, $s1, $v1 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2483FFE2	/* addiu       $v1, $a0, -0x1E */
	.word	0x0071102A	/* slt         $v0, $v1, $s1 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x02520018	/* mult        $s2, $s2 */
	.word	0x00608825	/* move        $s1, $v1 */
	.word	0x02520018	/* mult        $s2, $s2 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x02310018	/* mult        $s1, $s1 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C016683	/* jal         func_80059A0C */
	.word	0x00432021	/* addu        $a0, $v0, $v1 */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x02402825	/* move        $a1, $s2 */
	.word	0x0C016A80	/* jal         func_8005AA00 */
	.word	0x0002A183	/* sra         $s4, $v0, 6 */
	.word	0x00028303	/* sra         $s0, $v0, 12 */
	.word	0x0270102A	/* slt         $v0, $s3, $s0 */
	.word	0x10400008	/* beqz        $v0, . + 4 + (0x8 << 2) */
	.word	0x26620800	/* addiu       $v0, $s3, 0x800 */
	.word	0x0050102A	/* slt         $v0, $v0, $s0 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x02701023	/* subu        $v0, $s3, $s0 */
	.word	0x08011935	/* j           func_800464D4 */
	.word	0x24501000	/* addiu       $s0, $v0, 0x1000 */
	.word	0x08011935	/* j           func_800464D4 */
	.word	0x02138023	/* subu        $s0, $s0, $s3 */
	.word	0x26020800	/* addiu       $v0, $s0, 0x800 */
	.word	0x0053102A	/* slt         $v0, $v0, $s3 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x02131023	/* subu        $v0, $s0, $s3 */
	.word	0x08011935	/* j           func_800464D4 */
	.word	0x24501000	/* addiu       $s0, $v0, 0x1000 */
	.word	0x02708023	/* subu        $s0, $s3, $s0 */
	.globl	func_800464D4
func_800464D4:
	.word	0x0C0165C8	/* jal         func_80059720 */
	.word	0x02002025	/* move        $a0, $s0 */
	.word	0x8FA70020	/* lw          $a3, 0x20($sp) */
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
	.word	0x8FA70018	/* lw          $a3, 0x18($sp) */
	.word	0x00000000	/* nop */
	.word	0x00E23821	/* addu        $a3, $a3, $v0 */
	.word	0x3C021117	/* lui         $v0, 0x1117 */
	.word	0x0047102A	/* slt         $v0, $v0, $a3 */
	.word	0x14400040	/* bnez        $v0, . + 4 + (0x40 << 2) */
	.word	0xAFA70018	/* sw          $a3, 0x18($sp) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x3C050001	/* lui         $a1, 0x1 */
	.word	0x34A56000	/* ori         $a1, $a1, 0x6000 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x03C52821	/* addu        $a1, $fp, $a1 */
	.word	0x00852021	/* addu        $a0, $a0, $a1 */
	.word	0x24020006	/* addiu       $v0, $zero, 0x6 */
	.word	0xAFB40020	/* sw          $s4, 0x20($sp) */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020032	/* addiu       $v0, $zero, 0x32 */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA5549C	/* lw          $a1, 0x549C($a1) */
	.word	0xAC970010	/* sw          $s7, 0x10($a0) */
	.word	0x8FA70028	/* lw          $a3, 0x28($sp) */
	.word	0x00B11021	/* addu        $v0, $a1, $s1 */
	.word	0xAC870004	/* sw          $a3, 0x4($a0) */
	.word	0x8FA70030	/* lw          $a3, 0x30($sp) */
	.word	0x26430140	/* addiu       $v1, $s2, 0x140 */
	.word	0x3063FFFF	/* andi        $v1, $v1, 0xFFFF */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00052C00	/* sll         $a1, $a1, 16 */
	.word	0x8C860000	/* lw          $a2, 0x0($a0) */
	.word	0x34A50140	/* ori         $a1, $a1, 0x140 */
	.word	0x0062B825	/* or          $s7, $v1, $v0 */
	.word	0xAC870014	/* sw          $a3, 0x14($a0) */
	.word	0xAC87000C	/* sw          $a3, 0xC($a0) */
	.word	0x3C07FF00	/* lui         $a3, 0xFF00 */
	.word	0xAC970018	/* sw          $s7, 0x18($a0) */
	.word	0xAC850008	/* sw          $a1, 0x8($a0) */
	.word	0x00C73024	/* and         $a2, $a2, $a3 */
	.word	0x8FA70038	/* lw          $a3, 0x38($sp) */
	.word	0x8EC20000	/* lw          $v0, 0x0($s6) */
	.word	0x27DE001C	/* addiu       $fp, $fp, 0x1C */
	.word	0x00471024	/* and         $v0, $v0, $a3 */
	.word	0x00C23025	/* or          $a2, $a2, $v0 */
	.word	0xAC860000	/* sw          $a2, 0x0($a0) */
	.word	0x8FA70010	/* lw          $a3, 0x10($sp) */
	.word	0x8EC20000	/* lw          $v0, 0x0($s6) */
	.word	0x24E70001	/* addiu       $a3, $a3, 0x1 */
	.word	0xAFA70010	/* sw          $a3, 0x10($sp) */
	.word	0x3C07FF00	/* lui         $a3, 0xFF00 */
	.word	0x00471024	/* and         $v0, $v0, $a3 */
	.word	0x8FA70038	/* lw          $a3, 0x38($sp) */
	.word	0x02009825	/* move        $s3, $s0 */
	.word	0x00872024	/* and         $a0, $a0, $a3 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0xAEC20000	/* sw          $v0, 0x0($s6) */
	.word	0x8FA70010	/* lw          $a3, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x28E200AA	/* slti        $v0, $a3, 0xAA */
	.word	0x1440FF6F	/* bnez        $v0, . + 4 + (-0x91 << 2) */
	.word	0x26B50004	/* addiu       $s5, $s5, 0x4 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B10	/* ori         $a0, $a0, 0x8B10 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8EC30000	/* lw          $v1, 0x0($s6) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00852024	/* and         $a0, $a0, $a1 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8EC30000	/* lw          $v1, 0x0($s6) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAEC30000	/* sw          $v1, 0x0($s6) */
	.word	0x8FBF0064	/* lw          $ra, 0x64($sp) */
	.word	0x8FB00040	/* lw          $s0, 0x40($sp) */
	.word	0x8FB10044	/* lw          $s1, 0x44($sp) */
	.word	0x8FB20048	/* lw          $s2, 0x48($sp) */
	.word	0x8FB3004C	/* lw          $s3, 0x4C($sp) */
	.word	0x8FB40050	/* lw          $s4, 0x50($sp) */
	.word	0x8FB50054	/* lw          $s5, 0x54($sp) */
	.word	0x8FB60058	/* lw          $s6, 0x58($sp) */
	.word	0x8FB7005C	/* lw          $s7, 0x5C($sp) */
	.word	0x8FBE0060	/* lw          $fp, 0x60($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0068	/* addiu       $sp, $sp, 0x68 */
	.globl	func_800466CC
func_800466CC:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x27BDFFF0	/* addiu       $sp, $sp, -0x10 */
	.word	0x8C425498	/* lw          $v0, 0x5498($v0) */
	.word	0xAFB1000C	/* sw          $s1, 0xC($sp) */
	.word	0x00805825	/* move        $t3, $a0 */
	.word	0x00006025	/* move        $t4, $zero */
	.word	0x18400089	/* blez        $v0, . + 4 + (0x89 << 2) */
	.word	0xAFB00008	/* sw          $s0, 0x8($sp) */
	.word	0x3C18800B	/* lui         $t8, 0x800B */
	.word	0x3C0A00FF	/* lui         $t2, 0xFF */
	.word	0x3C0E8015	/* lui         $t6, 0x8015 */
	.word	0x25CEE2D0	/* addiu       $t6, $t6, -0x1D30 */
	.word	0x354AFFFF	/* ori         $t2, $t2, 0xFFFF */
	.word	0x271878B4	/* addiu       $t8, $t8, 0x78B4 */
	.word	0x24110004	/* addiu       $s1, $zero, 0x4 */
	.word	0x24100050	/* addiu       $s0, $zero, 0x50 */
	.word	0x241900FF	/* addiu       $t9, $zero, 0xFF */
	.word	0x3C0FFF00	/* lui         $t7, 0xFF00 */
	.word	0x00006825	/* move        $t5, $zero */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x2442EAD0	/* addiu       $v0, $v0, -0x1530 */
	.word	0x000C4080	/* sll         $t0, $t4, 2 */
	.word	0x01024021	/* addu        $t0, $t0, $v0 */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x8DC70000	/* lw          $a3, 0x0($t6) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x00E23821	/* addu        $a3, $a3, $v0 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA5530C	/* lw          $a1, 0x530C($a1) */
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
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635498	/* lw          $v1, 0x5498($v1) */
	.word	0x00CA3024	/* and         $a2, $a2, $t2 */
	.word	0x004F1024	/* and         $v0, $v0, $t7 */
	.word	0x00461025	/* or          $v0, $v0, $a2 */
	.word	0x0183182A	/* slt         $v1, $t4, $v1 */
	.word	0x1460FF84	/* bnez        $v1, . + 4 + (-0x7C << 2) */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00852024	/* and         $a0, $a0, $a1 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x8FB00008	/* lw          $s0, 0x8($sp) */
	.word	0x8FB1000C	/* lw          $s1, 0xC($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0010	/* addiu       $sp, $sp, 0x10 */
	.globl	func_80046990
func_80046990:
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x8CC65498	/* lw          $a2, 0x5498($a2) */
	.word	0x27BDFFF0	/* addiu       $sp, $sp, -0x10 */
	.word	0x00805825	/* move        $t3, $a0 */
	.word	0x00006825	/* move        $t5, $zero */
	.word	0x18C00013	/* blez        $a2, . + 4 + (0x13 << 2) */
	.word	0x00005025	/* move        $t2, $zero */
	.word	0x3C058015	/* lui         $a1, 0x8015 */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x2484E2D0	/* addiu       $a0, $a0, -0x1D30 */
	.word	0x24A5EAD0	/* addiu       $a1, $a1, -0x1530 */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x24A50004	/* addiu       $a1, $a1, 0x4 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x254A0001	/* addiu       $t2, $t2, 0x1 */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x04610002	/* bgez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x00031823	/* negu        $v1, $v1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x01A26821	/* addu        $t5, $t5, $v0 */
	.word	0x0146102A	/* slt         $v0, $t2, $a2 */
	.word	0x1440FFF3	/* bnez        $v0, . + 4 + (-0xD << 2) */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425498	/* lw          $v0, 0x5498($v0) */
	.word	0x000D6B83	/* sra         $t5, $t5, 14 */
	.word	0x184000D8	/* blez        $v0, . + 4 + (0xD8 << 2) */
	.word	0x00005025	/* move        $t2, $zero */
	.word	0x3C0E800B	/* lui         $t6, 0x800B */
	.word	0x3C0900FF	/* lui         $t1, 0xFF */
	.word	0x3529FFFF	/* ori         $t1, $t1, 0xFFFF */
	.word	0x25CE78B4	/* addiu       $t6, $t6, 0x78B4 */
	.word	0x24190004	/* addiu       $t9, $zero, 0x4 */
	.word	0x24180050	/* addiu       $t8, $zero, 0x50 */
	.word	0x3C0CFF00	/* lui         $t4, 0xFF00 */
	.word	0x00007825	/* move        $t7, $zero */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x00000000	/* nop */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x000A1880	/* sll         $v1, $t2, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0xA0F80007	/* sb          $t8, 0x7($a3) */
	.word	0xA0F90003	/* sb          $t9, 0x3($a3) */
	.word	0x8C42E2D0	/* lw          $v0, -0x1D30($v0) */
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
	.word	0xA4CA0012	/* sh          $t2, 0x12($a2) */
	.word	0xA4CA000A	/* sh          $t2, 0xA($a2) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0C2000C	/* sb          $v0, 0xC($a2) */
	.word	0x8DC20004	/* lw          $v0, 0x4($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0C2000D	/* sb          $v0, 0xD($a2) */
	.word	0x8DC20008	/* lw          $v0, 0x8($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0C2000E	/* sb          $v0, 0xE($a2) */
	.word	0xA50A0012	/* sh          $t2, 0x12($t0) */
	.word	0xA50A000A	/* sh          $t2, 0xA($t0) */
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
	.word	0x8C42EAD0	/* lw          $v0, -0x1530($v0) */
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
	.word	0xA4AA0012	/* sh          $t2, 0x12($a1) */
	.word	0xA4AA000A	/* sh          $t2, 0xA($a1) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0A2000C	/* sb          $v0, 0xC($a1) */
	.word	0x8DC20004	/* lw          $v0, 0x4($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0A2000D	/* sb          $v0, 0xD($a1) */
	.word	0x8DC20008	/* lw          $v0, 0x8($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0A2000E	/* sb          $v0, 0xE($a1) */
	.word	0xA4EA0012	/* sh          $t2, 0x12($a3) */
	.word	0xA4EA000A	/* sh          $t2, 0xA($a3) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0E20004	/* sb          $v0, 0x4($a3) */
	.word	0x8DC20004	/* lw          $v0, 0x4($t6) */
	.word	0x00000000	/* nop */
	.word	0xA0E20005	/* sb          $v0, 0x5($a3) */
	.word	0x8DC20008	/* lw          $v0, 0x8($t6) */
	.word	0xA0E0000E	/* sb          $zero, 0xE($a3) */
	.word	0xA0E20006	/* sb          $v0, 0x6($a3) */
	.word	0x31420001	/* andi        $v0, $t2, 0x1 */
	.word	0xA0E0000D	/* sb          $zero, 0xD($a3) */
	.word	0x10400029	/* beqz        $v0, . + 4 + (0x29 << 2) */
	.word	0xA0E0000C	/* sb          $zero, 0xC($a3) */
	.word	0x8CC30000	/* lw          $v1, 0x0($a2) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACC30000	/* sw          $v1, 0x0($a2) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x00C91824	/* and         $v1, $a2, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x8D030000	/* lw          $v1, 0x0($t0) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD030000	/* sw          $v1, 0x0($t0) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x01091824	/* and         $v1, $t0, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x00A91824	/* and         $v1, $a1, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x8CE30000	/* lw          $v1, 0x0($a3) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACE30000	/* sw          $v1, 0x0($a3) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x00000000	/* nop */
	.word	0x08011B50	/* j           func_80046D40 */
	.word	0x00E91824	/* and         $v1, $a3, $t1 */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x00A91824	/* and         $v1, $a1, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x8CE30000	/* lw          $v1, 0x0($a3) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACE30000	/* sw          $v1, 0x0($a3) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x00E91824	/* and         $v1, $a3, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x8CC30000	/* lw          $v1, 0x0($a2) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACC30000	/* sw          $v1, 0x0($a2) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x00C91824	/* and         $v1, $a2, $t1 */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x8D030000	/* lw          $v1, 0x0($t0) */
	.word	0x00491024	/* and         $v0, $v0, $t1 */
	.word	0x006C1824	/* and         $v1, $v1, $t4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD030000	/* sw          $v1, 0x0($t0) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x01091824	/* and         $v1, $t0, $t1 */
	.globl	func_80046D40
func_80046D40:
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD620000	/* sw          $v0, 0x0($t3) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425498	/* lw          $v0, 0x5498($v0) */
	.word	0x254A0001	/* addiu       $t2, $t2, 0x1 */
	.word	0x0142102A	/* slt         $v0, $t2, $v0 */
	.word	0x1440FF32	/* bnez        $v0, . + 4 + (-0xCE << 2) */
	.word	0x25EF0050	/* addiu       $t7, $t7, 0x50 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B10	/* ori         $a0, $a0, 0x8B10 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00852024	/* and         $a0, $a0, $a1 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8D630000	/* lw          $v1, 0x0($t3) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD630000	/* sw          $v1, 0x0($t3) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0010	/* addiu       $sp, $sp, 0x10 */
	.globl	func_80046DE0
func_80046DE0:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635498	/* lw          $v1, 0x5498($v1) */
	.word	0x3C028888	/* lui         $v0, 0x8888 */
	.word	0x34428889	/* ori         $v0, $v0, 0x8889 */
	.word	0x2463000E	/* addiu       $v1, $v1, 0xE */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x27BDFF98	/* addiu       $sp, $sp, -0x68 */
	.word	0xAFB60060	/* sw          $s6, 0x60($sp) */
	.word	0xAFB20050	/* sw          $s2, 0x50($sp) */
	.word	0xAFB1004C	/* sw          $s1, 0x4C($sp) */
	.word	0xAFB00048	/* sw          $s0, 0x48($sp) */
	.word	0x3C0E800B	/* lui         $t6, 0x800B */
	.word	0x3C0D00FF	/* lui         $t5, 0xFF */
	.word	0x3C0B8015	/* lui         $t3, 0x8015 */
	.word	0x3C0A8015	/* lui         $t2, 0x8015 */
	.word	0x3C080001	/* lui         $t0, 0x1 */
	.word	0x3508E000	/* ori         $t0, $t0, 0xE000 */
	.word	0x0000B010	/* mfhi        $s6 */
	.word	0x02C31021	/* addu        $v0, $s6, $v1 */
	.word	0x000210C3	/* sra         $v0, $v0, 3 */
	.word	0x00031FC3	/* sra         $v1, $v1, 31 */
	.word	0x0043C023	/* subu        $t8, $v0, $v1 */
	.word	0x254AE2D0	/* addiu       $t2, $t2, -0x1D30 */
	.word	0x256BEAD0	/* addiu       $t3, $t3, -0x1530 */
	.word	0x35ADFFFF	/* ori         $t5, $t5, 0xFFFF */
	.word	0x25CE78B4	/* addiu       $t6, $t6, 0x78B4 */
	.word	0x3C10FF00	/* lui         $s0, 0xFF00 */
	.word	0x2411002A	/* addiu       $s1, $zero, 0x2A */
	.word	0x24120005	/* addiu       $s2, $zero, 0x5 */
	.word	0xAFB70064	/* sw          $s7, 0x64($sp) */
	.word	0xAFB5005C	/* sw          $s5, 0x5C($sp) */
	.word	0xAFB40058	/* sw          $s4, 0x58($sp) */
	.word	0xAFB30054	/* sw          $s3, 0x54($sp) */
	.word	0x00806025	/* move        $t4, $a0 */
	.word	0x00007825	/* move        $t7, $zero */
	.word	0x00004825	/* move        $t1, $zero */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x8D640000	/* lw          $a0, 0x0($t3) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA5549C	/* lw          $a1, 0x549C($a1) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x00683821	/* addu        $a3, $v1, $t0 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x000211C3	/* sra         $v0, $v0, 7 */
	.word	0x00452821	/* addu        $a1, $v0, $a1 */
	.word	0x24A2FFF8	/* addiu       $v0, $a1, -0x8 */
	.word	0xA4E2000A	/* sh          $v0, 0xA($a3) */
	.word	0xA4E2000E	/* sh          $v0, 0xE($a3) */
	.word	0x24A20008	/* addiu       $v0, $a1, 0x8 */
	.word	0x25240038	/* addiu       $a0, $t1, 0x38 */
	.word	0x25230048	/* addiu       $v1, $t1, 0x48 */
	.word	0xA4E3000C	/* sh          $v1, 0xC($a3) */
	.word	0xA4E30014	/* sh          $v1, 0x14($a3) */
	.word	0xA4E40008	/* sh          $a0, 0x8($a3) */
	.word	0xA4E40010	/* sh          $a0, 0x10($a3) */
	.word	0xA4E20012	/* sh          $v0, 0x12($a3) */
	.word	0xA4E20016	/* sh          $v0, 0x16($a3) */
	.word	0xA0F20003	/* sb          $s2, 0x3($a3) */
	.word	0xA0F10007	/* sb          $s1, 0x7($a3) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x8CE60000	/* lw          $a2, 0x0($a3) */
	.word	0xA0E20004	/* sb          $v0, 0x4($a3) */
	.word	0x8DC20004	/* lw          $v0, 0x4($t6) */
	.word	0x00D03024	/* and         $a2, $a2, $s0 */
	.word	0xA0E20005	/* sb          $v0, 0x5($a3) */
	.word	0x8DC20008	/* lw          $v0, 0x8($t6) */
	.word	0x25290001	/* addiu       $t1, $t1, 0x1 */
	.word	0xA0E20006	/* sb          $v0, 0x6($a3) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x25080018	/* addiu       $t0, $t0, 0x18 */
	.word	0x004D1024	/* and         $v0, $v0, $t5 */
	.word	0x00C23025	/* or          $a2, $a2, $v0 */
	.word	0xACE60000	/* sw          $a2, 0x0($a3) */
	.word	0x8D830000	/* lw          $v1, 0x0($t4) */
	.word	0x00ED1024	/* and         $v0, $a3, $t5 */
	.word	0x00701824	/* and         $v1, $v1, $s0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x29220200	/* slti        $v0, $t1, 0x200 */
	.word	0x25EF0001	/* addiu       $t7, $t7, 0x1 */
	.word	0x256B0004	/* addiu       $t3, $t3, 0x4 */
	.word	0x254A0004	/* addiu       $t2, $t2, 0x4 */
	.word	0x1440FFC7	/* bnez        $v0, . + 4 + (-0x39 << 2) */
	.word	0xAD830000	/* sw          $v1, 0x0($t4) */
	.word	0x240E0040	/* addiu       $t6, $zero, 0x40 */
	.word	0x2406000E	/* addiu       $a2, $zero, 0xE */
	.word	0x27A20038	/* addiu       $v0, $sp, 0x38 */
	.word	0xAC400000	/* sw          $zero, 0x0($v0) */
	.word	0x24C6FFFF	/* addiu       $a2, $a2, -0x1 */
	.word	0x04C1FFFD	/* bgez        $a2, . + 4 + (-0x3 << 2) */
	.word	0x2442FFFC	/* addiu       $v0, $v0, -0x4 */
	.word	0x3C170001	/* lui         $s7, 0x1 */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0x0018B7C2	/* srl         $s6, $t8, 31 */
	.word	0x3C118015	/* lui         $s1, 0x8015 */
	.word	0x2631E2D0	/* addiu       $s1, $s1, -0x1D30 */
	.word	0xAFB60040	/* sw          $s6, 0x40($sp) */
	.word	0x261078A8	/* addiu       $s0, $s0, 0x78A8 */
	.word	0x36F7E000	/* ori         $s7, $s7, 0xE000 */
	.word	0x00004825	/* move        $t1, $zero */
	.word	0x24150005	/* addiu       $s5, $zero, 0x5 */
	.word	0x24140028	/* addiu       $s4, $zero, 0x28 */
	.word	0x00091080	/* sll         $v0, $t1, 2 */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C22EAD0	/* lw          $v0, -0x1530($at) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x00000000	/* nop */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031023	/* negu        $v0, $v1 */
	.word	0x04410003	/* bgez        $v0, . + 4 + (0x3 << 2) */
	.word	0x00022B03	/* sra         $a1, $v0, 12 */
	.word	0x24420FFF	/* addiu       $v0, $v0, 0xFFF */
	.word	0x00022B03	/* sra         $a1, $v0, 12 */
	.word	0x24A20007	/* addiu       $v0, $a1, 0x7 */
	.word	0x2C42000E	/* sltiu       $v0, $v0, 0xE */
	.word	0x10400006	/* beqz        $v0, . + 4 + (0x6 << 2) */
	.word	0x00051880	/* sll         $v1, $a1, 2 */
	.word	0x007D1821	/* addu        $v1, $v1, $sp */
	.word	0x8C62001C	/* lw          $v0, 0x1C($v1) */
	.word	0x00000000	/* nop */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0xAC62001C	/* sw          $v0, 0x1C($v1) */
	.word	0x25220001	/* addiu       $v0, $t1, 0x1 */
	.word	0x3042001F	/* andi        $v0, $v0, 0x1F */
	.word	0x14400069	/* bnez        $v0, . + 4 + (0x69 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FB60040	/* lw          $s6, 0x40($sp) */
	.word	0x3C0B00FF	/* lui         $t3, 0xFF */
	.word	0x03161021	/* addu        $v0, $t8, $s6 */
	.word	0x00029843	/* sra         $s3, $v0, 1 */
	.word	0x000F1040	/* sll         $v0, $t7, 1 */
	.word	0x004F1021	/* addu        $v0, $v0, $t7 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00575021	/* addu        $t2, $v0, $s7 */
	.word	0x356BFFFF	/* ori         $t3, $t3, 0xFFFF */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x01C09025	/* move        $s2, $t6 */
	.word	0x25CD0020	/* addiu       $t5, $t6, 0x20 */
	.word	0x3C19FF00	/* lui         $t9, 0xFF00 */
	.word	0x03A04025	/* move        $t0, $sp */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x00000000	/* nop */
	.word	0x10400052	/* beqz        $v0, . + 4 + (0x52 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x25EF0001	/* addiu       $t7, $t7, 0x1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x006A3821	/* addu        $a3, $v1, $t2 */
	.word	0xA0F50003	/* sb          $s5, 0x3($a3) */
	.word	0xA0F40007	/* sb          $s4, 0x7($a3) */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x00000000	/* nop */
	.word	0x00022880	/* sll         $a1, $v0, 2 */
	.word	0x28A20021	/* slti        $v0, $a1, 0x21 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x254A0018	/* addiu       $t2, $t2, 0x18 */
	.word	0x24050020	/* addiu       $a1, $zero, 0x20 */
	.word	0x8E020000	/* lw          $v0, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x00450018	/* mult        $v0, $a1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2442001F	/* addiu       $v0, $v0, 0x1F */
	.word	0x00021143	/* sra         $v0, $v0, 5 */
	.word	0xA0E20004	/* sb          $v0, 0x4($a3) */
	.word	0x8E020004	/* lw          $v0, 0x4($s0) */
	.word	0x00000000	/* nop */
	.word	0x00450018	/* mult        $v0, $a1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2442001F	/* addiu       $v0, $v0, 0x1F */
	.word	0x00021143	/* sra         $v0, $v0, 5 */
	.word	0xA0E20005	/* sb          $v0, 0x5($a3) */
	.word	0x8E020008	/* lw          $v0, 0x8($s0) */
	.word	0x00000000	/* nop */
	.word	0x00450018	/* mult        $v0, $a1 */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x04810002	/* bgez        $a0, . + 4 + (0x2 << 2) */
	.word	0x24C2FFF9	/* addiu       $v0, $a2, -0x7 */
	.word	0x2484001F	/* addiu       $a0, $a0, 0x1F */
	.word	0x00580018	/* mult        $v0, $t8 */
	.word	0x00041143	/* sra         $v0, $a0, 5 */
	.word	0xA0E20006	/* sb          $v0, 0x6($a3) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0xA4ED0014	/* sh          $t5, 0x14($a3) */
	.word	0xA4F20010	/* sh          $s2, 0x10($a3) */
	.word	0xA4ED000C	/* sh          $t5, 0xC($a3) */
	.word	0xA4EE0008	/* sh          $t6, 0x8($a3) */
	.word	0x8CE30000	/* lw          $v1, 0x0($a3) */
	.word	0x00000000	/* nop */
	.word	0x00791824	/* and         $v1, $v1, $t9 */
	.word	0x0000B012	/* mflo        $s6 */
	.word	0x00561023	/* subu        $v0, $v0, $s6 */
	.word	0x00531023	/* subu        $v0, $v0, $s3 */
	.word	0xA4E2000A	/* sh          $v0, 0xA($a3) */
	.word	0xA4E2000E	/* sh          $v0, 0xE($a3) */
	.word	0x00581021	/* addu        $v0, $v0, $t8 */
	.word	0xA4E20012	/* sh          $v0, 0x12($a3) */
	.word	0xA4E20016	/* sh          $v0, 0x16($a3) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x00000000	/* nop */
	.word	0x004B1024	/* and         $v0, $v0, $t3 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACE30000	/* sw          $v1, 0x0($a3) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x00EB1824	/* and         $v1, $a3, $t3 */
	.word	0x00591024	/* and         $v0, $v0, $t9 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD820000	/* sw          $v0, 0x0($t4) */
	.word	0xAD000000	/* sw          $zero, 0x0($t0) */
	.word	0x24C60001	/* addiu       $a2, $a2, 0x1 */
	.word	0x28C2000F	/* slti        $v0, $a2, 0xF */
	.word	0x1440FFA8	/* bnez        $v0, . + 4 + (-0x58 << 2) */
	.word	0x25080004	/* addiu       $t0, $t0, 0x4 */
	.word	0x25CE0020	/* addiu       $t6, $t6, 0x20 */
	.word	0x25290001	/* addiu       $t1, $t1, 0x1 */
	.word	0x29220200	/* slti        $v0, $t1, 0x200 */
	.word	0x1440FF7C	/* bnez        $v0, . + 4 + (-0x84 << 2) */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8D830000	/* lw          $v1, 0x0($t4) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00852024	/* and         $a0, $a0, $a1 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8D830000	/* lw          $v1, 0x0($t4) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD830000	/* sw          $v1, 0x0($t4) */
	.word	0x8FB00048	/* lw          $s0, 0x48($sp) */
	.word	0x8FB1004C	/* lw          $s1, 0x4C($sp) */
	.word	0x8FB20050	/* lw          $s2, 0x50($sp) */
	.word	0x8FB30054	/* lw          $s3, 0x54($sp) */
	.word	0x8FB40058	/* lw          $s4, 0x58($sp) */
	.word	0x8FB5005C	/* lw          $s5, 0x5C($sp) */
	.word	0x8FB60060	/* lw          $s6, 0x60($sp) */
	.word	0x8FB70064	/* lw          $s7, 0x64($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0068	/* addiu       $sp, $sp, 0x68 */
	.globl	func_80047250
func_80047250:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0x3C068015	/* lui         $a2, 0x8015 */
	.word	0x24C6E2D0	/* addiu       $a2, $a2, -0x1D30 */
	.word	0xAFB40010	/* sw          $s4, 0x10($sp) */
	.word	0xAFB3000C	/* sw          $s3, 0xC($sp) */
	.word	0xAFB20008	/* sw          $s2, 0x8($sp) */
	.word	0xAFB10004	/* sw          $s1, 0x4($sp) */
	.word	0xAFB00000	/* sw          $s0, 0x0($sp) */
	.word	0x3C058015	/* lui         $a1, 0x8015 */
	.word	0x8CC30000	/* lw          $v1, 0x0($a2) */
	.word	0x24A5EAD0	/* addiu       $a1, $a1, -0x1530 */
	.word	0x8CA20000	/* lw          $v0, 0x0($a1) */
	.word	0x00033983	/* sra         $a3, $v1, 6 */
	.word	0x000718C0	/* sll         $v1, $a3, 3 */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x00024183	/* sra         $t0, $v0, 6 */
	.word	0x00671823	/* subu        $v1, $v1, $a3 */
	.word	0x00805825	/* move        $t3, $a0 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x00031100	/* sll         $v0, $v1, 4 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x8C84549C	/* lw          $a0, 0x549C($a0) */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x24F10140	/* addiu       $s1, $a3, 0x140 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x0088C021	/* addu        $t8, $a0, $t0 */
	.word	0x244200FF	/* addiu       $v0, $v0, 0xFF */
	.word	0x00021203	/* sra         $v0, $v0, 8 */
	.word	0x000818C0	/* sll         $v1, $t0, 3 */
	.word	0x00681823	/* subu        $v1, $v1, $t0 */
	.word	0x24500140	/* addiu       $s0, $v0, 0x140 */
	.word	0x00031100	/* sll         $v0, $v1, 4 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x244200FF	/* addiu       $v0, $v0, 0xFF */
	.word	0x00021203	/* sra         $v0, $v0, 8 */
	.word	0x3C09800B	/* lui         $t1, 0x800B */
	.word	0x3C0F00FF	/* lui         $t7, 0xFF */
	.word	0x3C0E0001	/* lui         $t6, 0x1 */
	.word	0x35CE9824	/* ori         $t6, $t6, 0x9824 */
	.word	0x35EFFFFF	/* ori         $t7, $t7, 0xFFFF */
	.word	0x252978A8	/* addiu       $t1, $t1, 0x78A8 */
	.word	0x00825021	/* addu        $t2, $a0, $v0 */
	.word	0x24190001	/* addiu       $t9, $zero, 0x1 */
	.word	0x24140008	/* addiu       $s4, $zero, 0x8 */
	.word	0x2413003A	/* addiu       $s3, $zero, 0x3A */
	.word	0x3C12FF00	/* lui         $s2, 0xFF00 */
	.word	0x24AD0004	/* addiu       $t5, $a1, 0x4 */
	.word	0x24CC0004	/* addiu       $t4, $a2, 0x4 */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x8D830000	/* lw          $v1, 0x0($t4) */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x00024183	/* sra         $t0, $v0, 6 */
	.word	0x00033983	/* sra         $a3, $v1, 6 */
	.word	0x000710C0	/* sll         $v0, $a3, 3 */
	.word	0x00471023	/* subu        $v0, $v0, $a3 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845310	/* lw          $a0, 0x5310($a0) */
	.word	0x00021900	/* sll         $v1, $v0, 4 */
	.word	0x00621823	/* subu        $v1, $v1, $v0 */
	.word	0x00041180	/* sll         $v0, $a0, 6 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00033040	/* sll         $a2, $v1, 1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x006E2821	/* addu        $a1, $v1, $t6 */
	.word	0xA0B40003	/* sb          $s4, 0x3($a1) */
	.word	0xA0B30007	/* sb          $s3, 0x7($a1) */
	.word	0xA4B00008	/* sh          $s0, 0x8($a1) */
	.word	0xA4AA000A	/* sh          $t2, 0xA($a1) */
	.word	0xA4B10010	/* sh          $s1, 0x10($a1) */
	.word	0x04C10002	/* bgez        $a2, . + 4 + (0x2 << 2) */
	.word	0xA4B80012	/* sh          $t8, 0x12($a1) */
	.word	0x24C600FF	/* addiu       $a2, $a2, 0xFF */
	.word	0x00061203	/* sra         $v0, $a2, 8 */
	.word	0x000818C0	/* sll         $v1, $t0, 3 */
	.word	0x00681823	/* subu        $v1, $v1, $t0 */
	.word	0x24500140	/* addiu       $s0, $v0, 0x140 */
	.word	0x00031100	/* sll         $v0, $v1, 4 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0xA4B00018	/* sh          $s0, 0x18($a1) */
	.word	0x244200FF	/* addiu       $v0, $v0, 0xFF */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x00021203	/* sra         $v0, $v0, 8 */
	.word	0x24F10140	/* addiu       $s1, $a3, 0x140 */
	.word	0x00625021	/* addu        $t2, $v1, $v0 */
	.word	0x0068C021	/* addu        $t8, $v1, $t0 */
	.word	0xA4B80022	/* sh          $t8, 0x22($a1) */
	.word	0xA4AA001A	/* sh          $t2, 0x1A($a1) */
	.word	0xA4B10020	/* sh          $s1, 0x20($a1) */
	.word	0xA0A00006	/* sb          $zero, 0x6($a1) */
	.word	0xA0A00005	/* sb          $zero, 0x5($a1) */
	.word	0xA0A00004	/* sb          $zero, 0x4($a1) */
	.word	0x8D220000	/* lw          $v0, 0x0($t1) */
	.word	0x8CA40000	/* lw          $a0, 0x0($a1) */
	.word	0xA0A2000C	/* sb          $v0, 0xC($a1) */
	.word	0x8D220004	/* lw          $v0, 0x4($t1) */
	.word	0x00922024	/* and         $a0, $a0, $s2 */
	.word	0xA0A2000D	/* sb          $v0, 0xD($a1) */
	.word	0x8D220008	/* lw          $v0, 0x8($t1) */
	.word	0xA0A00016	/* sb          $zero, 0x16($a1) */
	.word	0xA0A00015	/* sb          $zero, 0x15($a1) */
	.word	0xA0A00014	/* sb          $zero, 0x14($a1) */
	.word	0xA0A2000E	/* sb          $v0, 0xE($a1) */
	.word	0x8D220000	/* lw          $v0, 0x0($t1) */
	.word	0x27390001	/* addiu       $t9, $t9, 0x1 */
	.word	0xA0A2001C	/* sb          $v0, 0x1C($a1) */
	.word	0x8D220004	/* lw          $v0, 0x4($t1) */
	.word	0x25CE0024	/* addiu       $t6, $t6, 0x24 */
	.word	0xA0A2001D	/* sb          $v0, 0x1D($a1) */
	.word	0x8D220008	/* lw          $v0, 0x8($t1) */
	.word	0x25AD0004	/* addiu       $t5, $t5, 0x4 */
	.word	0xA0A2001E	/* sb          $v0, 0x1E($a1) */
	.word	0x8D620000	/* lw          $v0, 0x0($t3) */
	.word	0x258C0004	/* addiu       $t4, $t4, 0x4 */
	.word	0x004F1024	/* and         $v0, $v0, $t7 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0xACA40000	/* sw          $a0, 0x0($a1) */
	.word	0x8D670000	/* lw          $a3, 0x0($t3) */
	.word	0x00AF1024	/* and         $v0, $a1, $t7 */
	.word	0x00F23824	/* and         $a3, $a3, $s2 */
	.word	0x00E23825	/* or          $a3, $a3, $v0 */
	.word	0x2B220100	/* slti        $v0, $t9, 0x100 */
	.word	0x1440FFAC	/* bnez        $v0, . + 4 + (-0x54 << 2) */
	.word	0xAD670000	/* sw          $a3, 0x0($t3) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x8FB20008	/* lw          $s2, 0x8($sp) */
	.word	0x8FB3000C	/* lw          $s3, 0xC($sp) */
	.word	0x8FB40010	/* lw          $s4, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	func_800474FC
func_800474FC:
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4254D4	/* lw          $v0, 0x54D4($v0) */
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E77920	/* addiu       $a3, $a3, 0x7920 */
	.word	0x24A554E8	/* addiu       $a1, $a1, 0x54E8 */
	.word	0x248454E4	/* addiu       $a0, $a0, 0x54E4 */
	.word	0xAC2054D4	/* sw          $zero, 0x54D4($at) */
	.word	0x0C011E8F	/* jal         func_80047A3C */
	.word	0x24060010	/* addiu       $a2, $zero, 0x10 */
	.word	0x3C098007	/* lui         $t1, 0x8007 */
	.word	0x3C078007	/* lui         $a3, 0x8007 */
	.word	0x3C08800B	/* lui         $t0, 0x800B */
	.word	0x00005825	/* move        $t3, $zero */
	.word	0x3C1E8015	/* lui         $fp, 0x8015 */
	.word	0x3C19800B	/* lui         $t9, 0x800B */
	.word	0x3C0F00FF	/* lui         $t7, 0xFF */
	.word	0x8D087920	/* lw          $t0, 0x7920($t0) */
	.word	0x8CE754E8	/* lw          $a3, 0x54E8($a3) */
	.word	0x8D2954E4	/* lw          $t1, 0x54E4($t1) */
	.word	0x35EFFFFF	/* ori         $t7, $t7, 0xFFFF */
	.word	0x273978A8	/* addiu       $t9, $t9, 0x78A8 */
	.word	0x27DEEAD0	/* addiu       $fp, $fp, -0x1530 */
	.word	0x000B1040	/* sll         $v0, $t3, 1 */
	.word	0x00005025	/* move        $t2, $zero */
	.word	0x0000C025	/* move        $t8, $zero */
	.word	0x3C17FF00	/* lui         $s7, 0xFF00 */
	.word	0x00006825	/* move        $t5, $zero */
	.word	0x00007025	/* move        $t6, $zero */
	.word	0x3C158015	/* lui         $s5, 0x8015 */
	.word	0x26B5FAD0	/* addiu       $s5, $s5, -0x530 */
	.word	0x00551821	/* addu        $v1, $v0, $s5 */
	.word	0x3C158015	/* lui         $s5, 0x8015 */
	.word	0x26B5FED0	/* addiu       $s5, $s5, -0x130 */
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
	.word	0x26B5E2D0	/* addiu       $s5, $s5, -0x1D30 */
	.word	0x00551821	/* addu        $v1, $v0, $s5 */
	.word	0xAFA40010	/* sw          $a0, 0x10($sp) */
	.word	0x005E1021	/* addu        $v0, $v0, $fp */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x8C630000	/* lw          $v1, 0x0($v1) */
	.word	0x00006025	/* move        $t4, $zero */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x2522000B	/* addiu       $v0, $t1, 0xB */
	.word	0x2C420296	/* sltiu       $v0, $v0, 0x296 */
	.word	0x10400027	/* beqz        $v0, . + 4 + (0x27 << 2) */
	.word	0x00033283	/* sra         $a2, $v1, 10 */
	.word	0x28E2FFF5	/* slti        $v0, $a3, -0xB */
	.word	0x14400024	/* bnez        $v0, . + 4 + (0x24 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425498	/* lw          $v0, 0x5498($v0) */
	.word	0x00000000	/* nop */
	.word	0x2442000B	/* addiu       $v0, $v0, 0xB */
	.word	0x00E2102A	/* slt         $v0, $a3, $v0 */
	.word	0x1040001D	/* beqz        $v0, . + 4 + (0x1D << 2) */
	.word	0x3C040001	/* lui         $a0, 0x1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3484E000	/* ori         $a0, $a0, 0xE000 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x08011DDB	/* j           func_8004776C */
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
	.word	0x08011DD8	/* j           func_80047760 */
	.word	0x00000000	/* nop */
	.word	0x08011DD7	/* j           func_8004775C */
	.word	0x24E70004	/* addiu       $a3, $a3, 0x4 */
	.word	0x24E7FFFC	/* addiu       $a3, $a3, -0x4 */
	.globl	func_8004775C
func_8004775C:
	.word	0x01269021	/* addu        $s2, $t1, $a2 */
	.globl	func_80047760
func_80047760:
	.word	0x00E08825	/* move        $s1, $a3 */
	.word	0x08011DFA	/* j           func_800477E8 */
	.word	0x254A0003	/* addiu       $t2, $t2, 0x3 */
	.globl	func_8004776C
func_8004776C:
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
	.word	0x08011DF8	/* j           func_800477E0 */
	.word	0x00000000	/* nop */
	.word	0x08011DF7	/* j           func_800477DC */
	.word	0x25290004	/* addiu       $t1, $t1, 0x4 */
	.word	0x2529FFFC	/* addiu       $t1, $t1, -0x4 */
	.globl	func_800477DC
func_800477DC:
	.word	0x01209025	/* move        $s2, $t1 */
	.globl	func_800477E0
func_800477E0:
	.word	0x00E68821	/* addu        $s1, $a3, $a2 */
	.word	0x254A0004	/* addiu       $t2, $t2, 0x4 */
	.globl	func_800477E8
func_800477E8:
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
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x004D1021	/* addu        $v0, $v0, $t5 */
	.word	0x8C427924	/* lw          $v0, 0x7924($v0) */
	.word	0x000B1A40	/* sll         $v1, $t3, 9 */
	.word	0x0142102A	/* slt         $v0, $t2, $v0 */
	.word	0x1440001F	/* bnez        $v0, . + 4 + (0x1F << 2) */
	.word	0x00835823	/* subu        $t3, $a0, $v1 */
	.word	0x25AD0008	/* addiu       $t5, $t5, 0x8 */
	.word	0x3C08800B	/* lui         $t0, 0x800B */
	.word	0x010D4021	/* addu        $t0, $t0, $t5 */
	.word	0x8D087920	/* lw          $t0, 0x7920($t0) */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x15020003	/* bne         $t0, $v0, . + 4 + (0x3 << 2) */
	.word	0x000B1880	/* sll         $v1, $t3, 2 */
	.word	0x08011E32	/* j           func_800478C8 */
	.word	0x0000B025	/* move        $s6, $zero */
	.word	0x3C158015	/* lui         $s5, 0x8015 */
	.word	0x26B5E2D0	/* addiu       $s5, $s5, -0x1D30 */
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
	.word	0x08011E32	/* j           func_800478C8 */
	.word	0x02203825	/* move        $a3, $s1 */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x00005025	/* move        $t2, $zero */
	.word	0x02404825	/* move        $t1, $s2 */
	.word	0x02263823	/* subu        $a3, $s1, $a2 */
	.globl	func_800478C8
func_800478C8:
	.word	0x00005025	/* move        $t2, $zero */
	.word	0x16C0FF3B	/* bnez        $s6, . + 4 + (-0xC5 << 2) */
	.word	0x000B1040	/* sll         $v0, $t3, 1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x8CA554D8	/* lw          $a1, 0x54D8($a1) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C088888	/* lui         $t0, 0x8888 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x35088889	/* ori         $t0, $t0, 0x8889 */
	.word	0x24A50001	/* addiu       $a1, $a1, 0x1 */
	.word	0x00A80018	/* mult        $a1, $t0 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2554D8	/* sw          $a1, 0x54D8($at) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6354DC	/* lw          $v1, 0x54DC($v1) */
	.word	0x8C4254E0	/* lw          $v0, 0x54E0($v0) */
	.word	0x00000000	/* nop */
	.word	0x0043102A	/* slt         $v0, $v0, $v1 */
	.word	0x10400010	/* beqz        $v0, . + 4 + (0x10 << 2) */
	.word	0x2862003D	/* slti        $v0, $v1, 0x3D */
	.word	0x1440000E	/* bnez        $v0, . + 4 + (0xE << 2) */
	.word	0x00031043	/* sra         $v0, $v1, 1 */
	.word	0x0282102A	/* slt         $v0, $s4, $v0 */
	.word	0x1040000B	/* beqz        $v0, . + 4 + (0xB << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E77920	/* addiu       $a3, $a3, 0x7920 */
	.word	0x24A554E8	/* addiu       $a1, $a1, 0x54E8 */
	.word	0x248454E4	/* addiu       $a0, $a0, 0x54E4 */
	.word	0xAC2054D8	/* sw          $zero, 0x54D8($at) */
	.word	0x0C011E8F	/* jal         func_80047A3C */
	.word	0x24060010	/* addiu       $a2, $zero, 0x10 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4254E0	/* lw          $v0, 0x54E0($v0) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC3454E0	/* sw          $s4, 0x54E0($at) */
	.word	0x8FBF003C	/* lw          $ra, 0x3C($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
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
	.word	0xAC2254DC	/* sw          $v0, 0x54DC($at) */
	.globl	func_80047A3C
func_80047A3C:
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
	.word	0x27DE8990	/* addiu       $fp, $fp, -0x7670 */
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
	.word	0x0C01A120	/* jal         func_80068480 */
	.word	0x00000000	/* nop */
	.word	0x00402025	/* move        $a0, $v0 */
	.word	0x04810002	/* bgez        $a0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24820003	/* addiu       $v0, $a0, 0x3 */
	.word	0x00028083	/* sra         $s0, $v0, 2 */
	.word	0x00101080	/* sll         $v0, $s0, 2 */
	.word	0x08011ECB	/* j           func_80047B2C */
	.word	0x00828023	/* subu        $s0, $a0, $v0 */
	.word	0x0C01A120	/* jal         func_80068480 */
	.word	0x00000000	/* nop */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431821	/* addu        $v1, $v0, $v1 */
	.word	0x00031843	/* sra         $v1, $v1, 1 */
	.word	0x00031840	/* sll         $v1, $v1, 1 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x08011ECB	/* j           func_80047B2C */
	.word	0x24500002	/* addiu       $s0, $v0, 0x2 */
	.word	0x0C01A120	/* jal         func_80068480 */
	.word	0x00000000	/* nop */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431821	/* addu        $v1, $v0, $v1 */
	.word	0x00038043	/* sra         $s0, $v1, 1 */
	.word	0x00101840	/* sll         $v1, $s0, 1 */
	.word	0x00438023	/* subu        $s0, $v0, $v1 */
	.globl	func_80047B2C
func_80047B2C:
	.word	0x0C01A120	/* jal         func_80068480 */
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
	.word	0x0460002D	/* bltz        $v1, . + 4 + (0x2D << 2) */
	.word	0x28620002	/* slti        $v0, $v1, 0x2 */
	.word	0x10400013	/* beqz        $v0, . + 4 + (0x13 << 2) */
	.word	0x28620004	/* slti        $v0, $v1, 0x4 */
	.word	0x0C01A120	/* jal         func_80068480 */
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
	.word	0x08011F11	/* j           func_80047C44 */
	.word	0xAEE20000	/* sw          $v0, 0x0($s7) */
	.word	0x10400017	/* beqz        $v0, . + 4 + (0x17 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C01A120	/* jal         func_80068480 */
	.word	0x00000000	/* nop */
	.word	0x3C036666	/* lui         $v1, 0x6666 */
	.word	0x34636667	/* ori         $v1, $v1, 0x6667 */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA55498	/* lw          $a1, 0x5498($a1) */
	.word	0x00000000	/* nop */
	.word	0x00051FC2	/* srl         $v1, $a1, 31 */
	.word	0x00A32821	/* addu        $a1, $a1, $v1 */
	.word	0x00021FC3	/* sra         $v1, $v0, 31 */
	.word	0x00052843	/* sra         $a1, $a1, 1 */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x00082103	/* sra         $a0, $t0, 4 */
	.word	0x00832023	/* subu        $a0, $a0, $v1 */
	.word	0x00041880	/* sll         $v1, $a0, 2 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x000318C0	/* sll         $v1, $v1, 3 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x2442FFEC	/* addiu       $v0, $v0, -0x14 */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0xAEC50000	/* sw          $a1, 0x0($s6) */
	.globl	func_80047C44
func_80047C44:
	.word	0x8EA70000	/* lw          $a3, 0x0($s5) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x10E20010	/* beq         $a3, $v0, . + 4 + (0x10 << 2) */
	.word	0x28E20002	/* slti        $v0, $a3, 0x2 */
	.word	0x10400005	/* beqz        $v0, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x10E0000A	/* beqz        $a3, . + 4 + (0xA << 2) */
	.word	0x00000000	/* nop */
	.word	0x08011F2C	/* j           func_80047CB0 */
	.word	0x00000000	/* nop */
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0x10E2000C	/* beq         $a3, $v0, . + 4 + (0xC << 2) */
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.word	0x10E2000C	/* beq         $a3, $v0, . + 4 + (0xC << 2) */
	.word	0x2402027F	/* addiu       $v0, $zero, 0x27F */
	.word	0x08011F2C	/* j           func_80047CB0 */
	.word	0x00000000	/* nop */
	.word	0x08011F2C	/* j           func_80047CB0 */
	.word	0xAEC00000	/* sw          $zero, 0x0($s6) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425498	/* lw          $v0, 0x5498($v0) */
	.word	0x00000000	/* nop */
	.word	0x08011F2C	/* j           func_80047CB0 */
	.word	0xAEC20000	/* sw          $v0, 0x0($s6) */
	.word	0x08011F2C	/* j           func_80047CB0 */
	.word	0xAEE00000	/* sw          $zero, 0x0($s7) */
	.word	0xAEE20000	/* sw          $v0, 0x0($s7) */
	.globl	func_80047CB0
func_80047CB0:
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
	.globl	func_80047CE0
func_80047CE0:
	.word	0x27BDFF90	/* addiu       $sp, $sp, -0x70 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0xAFB5005C	/* sw          $s5, 0x5C($sp) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0x0080A825	/* move        $s5, $a0 */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0xAFB70064	/* sw          $s7, 0x64($sp) */
	.word	0xAFBF006C	/* sw          $ra, 0x6C($sp) */
	.word	0xAFBE0068	/* sw          $fp, 0x68($sp) */
	.word	0xAFB60060	/* sw          $s6, 0x60($sp) */
	.word	0xAFB40058	/* sw          $s4, 0x58($sp) */
	.word	0xAFB30054	/* sw          $s3, 0x54($sp) */
	.word	0xAFB20050	/* sw          $s2, 0x50($sp) */
	.word	0xAFB1004C	/* sw          $s1, 0x4C($sp) */
	.word	0xAFB00048	/* sw          $s0, 0x48($sp) */
	.word	0xAFA80024	/* sw          $t0, 0x24($sp) */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0x0000B825	/* move        $s7, $zero */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C8452F8	/* lw          $a0, 0x52F8($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x00042202	/* srl         $a0, $a0, 8 */
	.word	0x8C635498	/* lw          $v1, 0x5498($v1) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.word	0x000317C2	/* srl         $v0, $v1, 31 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8FA80024	/* lw          $t0, 0x24($sp) */
	.word	0x00031843	/* sra         $v1, $v1, 1 */
	.word	0x18600011	/* blez        $v1, . + 4 + (0x11 << 2) */
	.word	0x00009025	/* move        $s2, $zero */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x2442FAD0	/* addiu       $v0, $v0, -0x530 */
	.word	0x24450400	/* addiu       $a1, $v0, 0x400 */
	.word	0x00402025	/* move        $a0, $v0 */
	.word	0x00603025	/* move        $a2, $v1 */
	.word	0x84A30000	/* lh          $v1, 0x0($a1) */
	.word	0x84820000	/* lh          $v0, 0x0($a0) */
	.word	0x24A50002	/* addiu       $a1, $a1, 0x2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x26520001	/* addiu       $s2, $s2, 0x1 */
	.word	0x00021023	/* negu        $v0, $v0 */
	.word	0x02E2B821	/* addu        $s7, $s7, $v0 */
	.word	0x0246102A	/* slt         $v0, $s2, $a2 */
	.word	0x1440FFF6	/* bnez        $v0, . + 4 + (-0xA << 2) */
	.word	0x24840002	/* addiu       $a0, $a0, 0x2 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C6354EC	/* lw          $v1, 0x54EC($v1) */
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2254EC	/* sw          $v0, 0x54EC($at) */
	.word	0x08011F86	/* j           func_80047E18 */
	.word	0x0017BB83	/* sra         $s7, $s7, 14 */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC3754EC	/* sw          $s7, 0x54EC($at) */
	.word	0x0017BB83	/* sra         $s7, $s7, 14 */
	.globl	func_80047E18
func_80047E18:
	.word	0x2AE200C9	/* slti        $v0, $s7, 0xC9 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x240A0001	/* addiu       $t2, $zero, 0x1 */
	.word	0x241700C8	/* addiu       $s7, $zero, 0xC8 */
	.word	0x3C038015	/* lui         $v1, 0x8015 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42EAD0	/* lw          $v0, -0x1530($v0) */
	.word	0x8C63E2D0	/* lw          $v1, -0x1D30($v1) */
	.word	0x3C048015	/* lui         $a0, 0x8015 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8C84EAD4	/* lw          $a0, -0x152C($a0) */
	.word	0x00031A03	/* sra         $v1, $v1, 8 */
	.word	0x00009025	/* move        $s2, $zero */
	.word	0x04610002	/* bgez        $v1, . + 4 + (0x2 << 2) */
	.word	0x0060B025	/* move        $s6, $v1 */
	.word	0x0016B023	/* negu        $s6, $s6 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x8C42E2D4	/* lw          $v0, -0x1D2C($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x00021203	/* sra         $v0, $v0, 8 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00404825	/* move        $t1, $v0 */
	.word	0x00094823	/* negu        $t1, $t1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635498	/* lw          $v1, 0x5498($v1) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x24630008	/* addiu       $v1, $v1, 0x8 */
	.word	0x186000D7	/* blez        $v1, . + 4 + (0xD7 << 2) */
	.word	0x00828821	/* addu        $s1, $a0, $v0 */
	.word	0x3C0B40FF	/* lui         $t3, 0x40FF */
	.word	0x3C1300FF	/* lui         $s3, 0xFF */
	.word	0x3673FFFF	/* ori         $s3, $s3, 0xFFFF */
	.word	0x356BFFFF	/* ori         $t3, $t3, 0xFFFF */
	.word	0x240E0003	/* addiu       $t6, $zero, 0x3 */
	.word	0x240D0040	/* addiu       $t5, $zero, 0x40 */
	.word	0x240C0140	/* addiu       $t4, $zero, 0x140 */
	.word	0x3C1EFF00	/* lui         $fp, 0xFF00 */
	.word	0x3C0F5200	/* lui         $t7, 0x5200 */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0x26300004	/* addiu       $s0, $s1, 0x4 */
	.word	0x3242000F	/* andi        $v0, $s2, 0xF */
	.word	0x14400010	/* bnez        $v0, . + 4 + (0x10 << 2) */
	.word	0x02401025	/* move        $v0, $s2 */
	.word	0x000A1080	/* sll         $v0, $t2, 2 */
	.word	0x3C038015	/* lui         $v1, 0x8015 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C22EAD0	/* lw          $v0, -0x1530($at) */
	.word	0x8C63E2D0	/* lw          $v1, -0x1D30($v1) */
	.word	0x254A0001	/* addiu       $t2, $t2, 0x1 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031A03	/* sra         $v1, $v1, 8 */
	.word	0x0120B025	/* move        $s6, $t1 */
	.word	0x04610002	/* bgez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00604825	/* move        $t1, $v1 */
	.word	0x00094823	/* negu        $t1, $t1 */
	.word	0x02401025	/* move        $v0, $s2 */
	.word	0x01362023	/* subu        $a0, $t1, $s6 */
	.word	0xA20EFFFF	/* sb          $t6, -0x1($s0) */
	.word	0x06410002	/* bgez        $s2, . + 4 + (0x2 << 2) */
	.word	0xA20D0003	/* sb          $t5, 0x3($s0) */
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
	.word	0x01841023	/* subu        $v0, $t4, $a0 */
	.word	0xA6020004	/* sh          $v0, 0x4($s0) */
	.word	0xA6020008	/* sh          $v0, 0x8($s0) */
	.word	0xA6120006	/* sh          $s2, 0x6($s0) */
	.word	0xA612000A	/* sh          $s2, 0xA($s0) */
	.word	0xAE0B0000	/* sw          $t3, 0x0($s0) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x00531024	/* and         $v0, $v0, $s3 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x02331824	/* and         $v1, $s1, $s3 */
	.word	0x005E1024	/* and         $v0, $v0, $fp */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAEA20000	/* sw          $v0, 0x0($s5) */
	.word	0x24840140	/* addiu       $a0, $a0, 0x140 */
	.word	0xA20D0013	/* sb          $t5, 0x13($s0) */
	.word	0xAE0B0010	/* sw          $t3, 0x10($s0) */
	.word	0xA6040014	/* sh          $a0, 0x14($s0) */
	.word	0xA6040018	/* sh          $a0, 0x18($s0) */
	.word	0xA612001A	/* sh          $s2, 0x1A($s0) */
	.word	0xA6120016	/* sh          $s2, 0x16($s0) */
	.word	0xA20E000F	/* sb          $t6, 0xF($s0) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x8E230010	/* lw          $v1, 0x10($s1) */
	.word	0x00531024	/* and         $v0, $v0, $s3 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE230010	/* sw          $v1, 0x10($s1) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x26310010	/* addiu       $s1, $s1, 0x10 */
	.word	0x02331824	/* and         $v1, $s1, $s3 */
	.word	0x005E1024	/* and         $v0, $v0, $fp */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAEA20000	/* sw          $v0, 0x0($s5) */
	.word	0x26100010	/* addiu       $s0, $s0, 0x10 */
	.word	0x26100010	/* addiu       $s0, $s0, 0x10 */
	.word	0x32420007	/* andi        $v0, $s2, 0x7 */
	.word	0x2654FFF8	/* addiu       $s4, $s2, -0x8 */
	.word	0x14400021	/* bnez        $v0, . + 4 + (0x21 << 2) */
	.word	0x26310010	/* addiu       $s1, $s1, 0x10 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE3C	/* lw          $v0, -0x51C4($v0) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0xAC22AE3C	/* sw          $v0, -0x51C4($at) */
	.word	0xAFA70020	/* sw          $a3, 0x20($sp) */
	.word	0xAFA90028	/* sw          $t1, 0x28($sp) */
	.word	0xAFAA002C	/* sw          $t2, 0x2C($sp) */
	.word	0xAFAB0030	/* sw          $t3, 0x30($sp) */
	.word	0xAFAC0034	/* sw          $t4, 0x34($sp) */
	.word	0xAFAD0038	/* sw          $t5, 0x38($sp) */
	.word	0xAFAE003C	/* sw          $t6, 0x3C($sp) */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAFAF0040	/* sw          $t7, 0x40($sp) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE2C	/* lw          $v1, -0x51D4($v1) */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE30	/* lw          $v0, -0x51D0($v0) */
	.word	0x8C84AE28	/* lw          $a0, -0x51D8($a0) */
	.word	0x00031A00	/* sll         $v1, $v1, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0x8FAF0040	/* lw          $t7, 0x40($sp) */
	.word	0x8FAE003C	/* lw          $t6, 0x3C($sp) */
	.word	0x8FAD0038	/* lw          $t5, 0x38($sp) */
	.word	0x8FAC0034	/* lw          $t4, 0x34($sp) */
	.word	0x8FAB0030	/* lw          $t3, 0x30($sp) */
	.word	0x8FAA002C	/* lw          $t2, 0x2C($sp) */
	.word	0x8FA90028	/* lw          $t1, 0x28($sp) */
	.word	0x8FA70020	/* lw          $a3, 0x20($sp) */
	.word	0x00824025	/* or          $t0, $a0, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x8CA5530C	/* lw          $a1, 0x530C($a1) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x3404C000	/* ori         $a0, $zero, 0xC000 */
	.word	0x00E42021	/* addu        $a0, $a3, $a0 */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0x00A42021	/* addu        $a0, $a1, $a0 */
	.word	0x3402C014	/* ori         $v0, $zero, 0xC014 */
	.word	0x00E21021	/* addu        $v0, $a3, $v0 */
	.word	0x24030050	/* addiu       $v1, $zero, 0x50 */
	.word	0x24060004	/* addiu       $a2, $zero, 0x4 */
	.word	0xA0860003	/* sb          $a2, 0x3($a0) */
	.word	0xA0830007	/* sb          $v1, 0x7($a0) */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0xA0A60003	/* sb          $a2, 0x3($a1) */
	.word	0xA0A30007	/* sb          $v1, 0x7($a1) */
	.word	0xA20D0003	/* sb          $t5, 0x3($s0) */
	.word	0xA20EFFFF	/* sb          $t6, -0x1($s0) */
	.word	0x01971023	/* subu        $v0, $t4, $s7 */
	.word	0x00561023	/* subu        $v0, $v0, $s6 */
	.word	0xA4820008	/* sh          $v0, 0x8($a0) */
	.word	0x01961023	/* subu        $v0, $t4, $s6 */
	.word	0xA4820010	/* sh          $v0, 0x10($a0) */
	.word	0x26C20140	/* addiu       $v0, $s6, 0x140 */
	.word	0xAC88000C	/* sw          $t0, 0xC($a0) */
	.word	0xAC8F0004	/* sw          $t7, 0x4($a0) */
	.word	0xA4940012	/* sh          $s4, 0x12($a0) */
	.word	0xA494000A	/* sh          $s4, 0xA($a0) */
	.word	0xA4A20008	/* sh          $v0, 0x8($a1) */
	.word	0x26E20140	/* addiu       $v0, $s7, 0x140 */
	.word	0x02C21021	/* addu        $v0, $s6, $v0 */
	.word	0xA4A20010	/* sh          $v0, 0x10($a1) */
	.word	0x010F1025	/* or          $v0, $t0, $t7 */
	.word	0xACA20004	/* sw          $v0, 0x4($a1) */
	.word	0x24020141	/* addiu       $v0, $zero, 0x141 */
	.word	0x00561023	/* subu        $v0, $v0, $s6 */
	.word	0xACA0000C	/* sw          $zero, 0xC($a1) */
	.word	0xA4B40012	/* sh          $s4, 0x12($a1) */
	.word	0xA4B4000A	/* sh          $s4, 0xA($a1) */
	.word	0xA6020004	/* sh          $v0, 0x4($s0) */
	.word	0x26C2013F	/* addiu       $v0, $s6, 0x13F */
	.word	0xA6020008	/* sh          $v0, 0x8($s0) */
	.word	0x3C024200	/* lui         $v0, 0x4200 */
	.word	0x01021025	/* or          $v0, $t0, $v0 */
	.word	0xAE020000	/* sw          $v0, 0x0($s0) */
	.word	0xA614000A	/* sh          $s4, 0xA($s0) */
	.word	0xA6140006	/* sh          $s4, 0x6($s0) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x8C830000	/* lw          $v1, 0x0($a0) */
	.word	0x00531024	/* and         $v0, $v0, $s3 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAC830000	/* sw          $v1, 0x0($a0) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x00932024	/* and         $a0, $a0, $s3 */
	.word	0x005E1024	/* and         $v0, $v0, $fp */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0xAEA20000	/* sw          $v0, 0x0($s5) */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x00531024	/* and         $v0, $v0, $s3 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.word	0x8EA20000	/* lw          $v0, 0x0($s5) */
	.word	0x00B32824	/* and         $a1, $a1, $s3 */
	.word	0x005E1024	/* and         $v0, $v0, $fp */
	.word	0x00451025	/* or          $v0, $v0, $a1 */
	.word	0xAEA20000	/* sw          $v0, 0x0($s5) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x00531024	/* and         $v0, $v0, $s3 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425498	/* lw          $v0, 0x5498($v0) */
	.word	0x8EA30000	/* lw          $v1, 0x0($s5) */
	.word	0x02332024	/* and         $a0, $s1, $s3 */
	.word	0x26520001	/* addiu       $s2, $s2, 0x1 */
	.word	0x24420008	/* addiu       $v0, $v0, 0x8 */
	.word	0x007E1824	/* and         $v1, $v1, $fp */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x0242102A	/* slt         $v0, $s2, $v0 */
	.word	0x26310010	/* addiu       $s1, $s1, 0x10 */
	.word	0x24E70028	/* addiu       $a3, $a3, 0x28 */
	.word	0x26100010	/* addiu       $s0, $s0, 0x10 */
	.word	0x1440FF36	/* bnez        $v0, . + 4 + (-0xCA << 2) */
	.word	0xAEA30000	/* sw          $v1, 0x0($s5) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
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
	.globl	func_800482B0
func_800482B0:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635498	/* lw          $v1, 0x5498($v1) */
	.word	0x3C028888	/* lui         $v0, 0x8888 */
	.word	0x34428889	/* ori         $v0, $v0, 0x8889 */
	.word	0x2463001D	/* addiu       $v1, $v1, 0x1D */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x27BDFF60	/* addiu       $sp, $sp, -0xA0 */
	.word	0xAFB60098	/* sw          $s6, 0x98($sp) */
	.word	0xAFB3008C	/* sw          $s3, 0x8C($sp) */
	.word	0x0080C025	/* move        $t8, $a0 */
	.word	0x27A40074	/* addiu       $a0, $sp, 0x74 */
	.word	0xAFB7009C	/* sw          $s7, 0x9C($sp) */
	.word	0xAFB50094	/* sw          $s5, 0x94($sp) */
	.word	0xAFB40090	/* sw          $s4, 0x90($sp) */
	.word	0xAFB20088	/* sw          $s2, 0x88($sp) */
	.word	0xAFB10084	/* sw          $s1, 0x84($sp) */
	.word	0xAFB00080	/* sw          $s0, 0x80($sp) */
	.word	0x0000B010	/* mfhi        $s6 */
	.word	0x02C31021	/* addu        $v0, $s6, $v1 */
	.word	0x00021103	/* sra         $v0, $v0, 4 */
	.word	0x00031FC3	/* sra         $v1, $v1, 31 */
	.word	0x00439823	/* subu        $s3, $v0, $v1 */
	.word	0x00007825	/* move        $t7, $zero */
	.word	0x24190040	/* addiu       $t9, $zero, 0x40 */
	.word	0x2407001D	/* addiu       $a3, $zero, 0x1D */
	.word	0xAC800000	/* sw          $zero, 0x0($a0) */
	.word	0x24E7FFFF	/* addiu       $a3, $a3, -0x1 */
	.word	0x04E1FFFD	/* bgez        $a3, . + 4 + (-0x3 << 2) */
	.word	0x2484FFFC	/* addiu       $a0, $a0, -0x4 */
	.word	0x3C170001	/* lui         $s7, 0x1 */
	.word	0x3C11800B	/* lui         $s1, 0x800B */
	.word	0x0013B7C2	/* srl         $s6, $s3, 31 */
	.word	0x3C128015	/* lui         $s2, 0x8015 */
	.word	0x2652E2D0	/* addiu       $s2, $s2, -0x1D30 */
	.word	0xAFB60078	/* sw          $s6, 0x78($sp) */
	.word	0x263178A8	/* addiu       $s1, $s1, 0x78A8 */
	.word	0x36F7E000	/* ori         $s7, $s7, 0xE000 */
	.word	0x00007025	/* move        $t6, $zero */
	.word	0x24150005	/* addiu       $s5, $zero, 0x5 */
	.word	0x24140028	/* addiu       $s4, $zero, 0x28 */
	.word	0x000E1080	/* sll         $v0, $t6, 2 */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C22EAD0	/* lw          $v0, -0x1530($at) */
	.word	0x8E430000	/* lw          $v1, 0x0($s2) */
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
	.word	0x25C20001	/* addiu       $v0, $t6, 0x1 */
	.word	0x3042000F	/* andi        $v0, $v0, 0xF */
	.word	0x1440006C	/* bnez        $v0, . + 4 + (0x6C << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FB60078	/* lw          $s6, 0x78($sp) */
	.word	0x3C0A00FF	/* lui         $t2, 0xFF */
	.word	0x02761021	/* addu        $v0, $s3, $s6 */
	.word	0x00026043	/* sra         $t4, $v0, 1 */
	.word	0x000F1040	/* sll         $v0, $t7, 1 */
	.word	0x004F1021	/* addu        $v0, $v0, $t7 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00574821	/* addu        $t1, $v0, $s7 */
	.word	0x354AFFFF	/* ori         $t2, $t2, 0xFFFF */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0x272DFFF6	/* addiu       $t5, $t9, -0xA */
	.word	0x272B001A	/* addiu       $t3, $t9, 0x1A */
	.word	0x3C10FF00	/* lui         $s0, 0xFF00 */
	.word	0x03A04025	/* move        $t0, $sp */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x00000000	/* nop */
	.word	0x10400055	/* beqz        $v0, . + 4 + (0x55 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x25EF0001	/* addiu       $t7, $t7, 0x1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00693021	/* addu        $a2, $v1, $t1 */
	.word	0xA0D50003	/* sb          $s5, 0x3($a2) */
	.word	0xA0D40007	/* sb          $s4, 0x7($a2) */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x00000000	/* nop */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x28620011	/* slti        $v0, $v1, 0x11 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x25290018	/* addiu       $t1, $t1, 0x18 */
	.word	0x24030010	/* addiu       $v1, $zero, 0x10 */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x00000000	/* nop */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2442000F	/* addiu       $v0, $v0, 0xF */
	.word	0x00021103	/* sra         $v0, $v0, 4 */
	.word	0xA0C20004	/* sb          $v0, 0x4($a2) */
	.word	0x8E220004	/* lw          $v0, 0x4($s1) */
	.word	0x00000000	/* nop */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2442000F	/* addiu       $v0, $v0, 0xF */
	.word	0x00021103	/* sra         $v0, $v0, 4 */
	.word	0xA0C20005	/* sb          $v0, 0x5($a2) */
	.word	0x8E220008	/* lw          $v0, 0x8($s1) */
	.word	0x00000000	/* nop */
	.word	0x00430018	/* mult        $v0, $v1 */
	.word	0x00002812	/* mflo        $a1 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x04A10002	/* bgez        $a1, . + 4 + (0x2 << 2) */
	.word	0x24E2FFF1	/* addiu       $v0, $a3, -0xF */
	.word	0x24A5000F	/* addiu       $a1, $a1, 0xF */
	.word	0x00530018	/* mult        $v0, $s3 */
	.word	0x90C30007	/* lbu         $v1, 0x7($a2) */
	.word	0x00051103	/* sra         $v0, $a1, 4 */
	.word	0x34630002	/* ori         $v1, $v1, 0x2 */
	.word	0xA0C30007	/* sb          $v1, 0x7($a2) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0xA0C20006	/* sb          $v0, 0x6($a2) */
	.word	0xA4CD0008	/* sh          $t5, 0x8($a2) */
	.word	0xA4CB000C	/* sh          $t3, 0xC($a2) */
	.word	0xA4CD0010	/* sh          $t5, 0x10($a2) */
	.word	0xA4CB0014	/* sh          $t3, 0x14($a2) */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x0000B012	/* mflo        $s6 */
	.word	0x00761823	/* subu        $v1, $v1, $s6 */
	.word	0x2462FFF6	/* addiu       $v0, $v1, -0xA */
	.word	0x2463000A	/* addiu       $v1, $v1, 0xA */
	.word	0x006C1821	/* addu        $v1, $v1, $t4 */
	.word	0x004C1023	/* subu        $v0, $v0, $t4 */
	.word	0xA4C2000A	/* sh          $v0, 0xA($a2) */
	.word	0xA4C2000E	/* sh          $v0, 0xE($a2) */
	.word	0xA4C30012	/* sh          $v1, 0x12($a2) */
	.word	0xA4C30016	/* sh          $v1, 0x16($a2) */
	.word	0x8F020000	/* lw          $v0, 0x0($t8) */
	.word	0x8CC40000	/* lw          $a0, 0x0($a2) */
	.word	0x004A1024	/* and         $v0, $v0, $t2 */
	.word	0x00902024	/* and         $a0, $a0, $s0 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0xACC40000	/* sw          $a0, 0x0($a2) */
	.word	0x8F020000	/* lw          $v0, 0x0($t8) */
	.word	0x00CA1824	/* and         $v1, $a2, $t2 */
	.word	0x00501024	/* and         $v0, $v0, $s0 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAF020000	/* sw          $v0, 0x0($t8) */
	.word	0xAD000000	/* sw          $zero, 0x0($t0) */
	.word	0x24E70001	/* addiu       $a3, $a3, 0x1 */
	.word	0x28E2001E	/* slti        $v0, $a3, 0x1E */
	.word	0x1440FFA5	/* bnez        $v0, . + 4 + (-0x5B << 2) */
	.word	0x25080004	/* addiu       $t0, $t0, 0x4 */
	.word	0x27390010	/* addiu       $t9, $t9, 0x10 */
	.word	0x25CE0001	/* addiu       $t6, $t6, 0x1 */
	.word	0x29C20200	/* slti        $v0, $t6, 0x200 */
	.word	0x1440FF79	/* bnez        $v0, . + 4 + (-0x87 << 2) */
	.word	0x26520004	/* addiu       $s2, $s2, 0x4 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x34848B28	/* ori         $a0, $a0, 0x8B28 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x8C440000	/* lw          $a0, 0x0($v0) */
	.word	0x8F030000	/* lw          $v1, 0x0($t8) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0x00852024	/* and         $a0, $a0, $a1 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x8F030000	/* lw          $v1, 0x0($t8) */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAF030000	/* sw          $v1, 0x0($t8) */
	.word	0x8FB00080	/* lw          $s0, 0x80($sp) */
	.word	0x8FB10084	/* lw          $s1, 0x84($sp) */
	.word	0x8FB20088	/* lw          $s2, 0x88($sp) */
	.word	0x8FB3008C	/* lw          $s3, 0x8C($sp) */
	.word	0x8FB40090	/* lw          $s4, 0x90($sp) */
	.word	0x8FB50094	/* lw          $s5, 0x94($sp) */
	.word	0x8FB60098	/* lw          $s6, 0x98($sp) */
	.word	0x8FB7009C	/* lw          $s7, 0x9C($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD00A0	/* addiu       $sp, $sp, 0xA0 */
	.globl	func_8004860C
func_8004860C:
	.word	0x3C08800B	/* lui         $t0, 0x800B */
	.word	0x3C0C00FF	/* lui         $t4, 0xFF */
	.word	0x3C0A8015	/* lui         $t2, 0x8015 */
	.word	0x3C098015	/* lui         $t1, 0x8015 */
	.word	0x2529E2D0	/* addiu       $t1, $t1, -0x1D30 */
	.word	0x254AEAD0	/* addiu       $t2, $t2, -0x1530 */
	.word	0x358CFFFF	/* ori         $t4, $t4, 0xFFFF */
	.word	0x250878A8	/* addiu       $t0, $t0, 0x78A8 */
	.word	0x00806825	/* move        $t5, $a0 */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0x24180004	/* addiu       $t8, $zero, 0x4 */
	.word	0x240F0050	/* addiu       $t7, $zero, 0x50 */
	.word	0x3C0EFF00	/* lui         $t6, 0xFF00 */
	.word	0x340BC000	/* ori         $t3, $zero, 0xC000 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x8D240000	/* lw          $a0, 0x0($t1) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8D450000	/* lw          $a1, 0x0($t2) */
	.word	0x006B3021	/* addu        $a2, $v1, $t3 */
	.word	0xA0D80003	/* sb          $t8, 0x3($a2) */
	.word	0xA0CF0007	/* sb          $t7, 0x7($a2) */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x00852021	/* addu        $a0, $a0, $a1 */
	.word	0xA0C20004	/* sb          $v0, 0x4($a2) */
	.word	0x8D020004	/* lw          $v0, 0x4($t0) */
	.word	0x000429C3	/* sra         $a1, $a0, 7 */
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
	.word	0x28A2FF01	/* slti        $v0, $a1, -0xFF */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x28A20100	/* slti        $v0, $a1, 0x100 */
	.word	0x080121BC	/* j           func_800486F0 */
	.word	0x2405FF01	/* addiu       $a1, $zero, -0xFF */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240500FF	/* addiu       $a1, $zero, 0xFF */
	.globl	func_800486F0
func_800486F0:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x24E20040	/* addiu       $v0, $a3, 0x40 */
	.word	0xA4C3000A	/* sh          $v1, 0xA($a2) */
	.word	0x00651821	/* addu        $v1, $v1, $a1 */
	.word	0xA4C30012	/* sh          $v1, 0x12($a2) */
	.word	0xA4C20008	/* sh          $v0, 0x8($a2) */
	.word	0xA4C20010	/* sh          $v0, 0x10($a2) */
	.word	0x8DA20000	/* lw          $v0, 0x0($t5) */
	.word	0x8CC40000	/* lw          $a0, 0x0($a2) */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x008E2024	/* and         $a0, $a0, $t6 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0xACC40000	/* sw          $a0, 0x0($a2) */
	.word	0x8DA30000	/* lw          $v1, 0x0($t5) */
	.word	0x00CC1024	/* and         $v0, $a2, $t4 */
	.word	0x006E1824	/* and         $v1, $v1, $t6 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x24E70001	/* addiu       $a3, $a3, 0x1 */
	.word	0x28E20200	/* slti        $v0, $a3, 0x200 */
	.word	0x256B0014	/* addiu       $t3, $t3, 0x14 */
	.word	0x254A0004	/* addiu       $t2, $t2, 0x4 */
	.word	0x25290004	/* addiu       $t1, $t1, 0x4 */
	.word	0x1440FFBD	/* bnez        $v0, . + 4 + (-0x43 << 2) */
	.word	0xADA30000	/* sw          $v1, 0x0($t5) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_8004875C
func_8004875C:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635434	/* lw          $v1, 0x5434($v1) */
	.word	0x27BDFFF8	/* addiu       $sp, $sp, -0x8 */
	.word	0x00807025	/* move        $t6, $a0 */
	.word	0x1060000D	/* beqz        $v1, . + 4 + (0xD << 2) */
	.word	0xAFB00000	/* sw          $s0, 0x0($sp) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x14620017	/* bne         $v1, $v0, . + 4 + (0x17 << 2) */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635490	/* lw          $v1, 0x5490($v1) */
	.word	0x3C0451EB	/* lui         $a0, 0x51EB */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021100	/* sll         $v0, $v0, 4 */
	.word	0x3484851F	/* ori         $a0, $a0, 0x851F */
	.word	0x080121F0	/* j           func_800487C0 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635490	/* lw          $v1, 0x5490($v1) */
	.word	0x3C0451EB	/* lui         $a0, 0x51EB */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x3484851F	/* ori         $a0, $a0, 0x851F */
	.globl	func_800487C0
func_800487C0:
	.word	0x00440018	/* mult        $v0, $a0 */
	.word	0x000217C3	/* sra         $v0, $v0, 31 */
	.word	0x00003825	/* move        $a3, $zero */
	.word	0x00008010	/* mfhi        $s0 */
	.word	0x00101943	/* sra         $v1, $s0, 5 */
	.word	0x00626823	/* subu        $t5, $v1, $v0 */
	.word	0x3C0C800B	/* lui         $t4, 0x800B */
	.word	0x3C0B00FF	/* lui         $t3, 0xFF */
	.word	0x3C098015	/* lui         $t1, 0x8015 */
	.word	0x3C088015	/* lui         $t0, 0x8015 */
	.word	0x2508E2D0	/* addiu       $t0, $t0, -0x1D30 */
	.word	0x2529EAD0	/* addiu       $t1, $t1, -0x1530 */
	.word	0x356BFFFF	/* ori         $t3, $t3, 0xFFFF */
	.word	0x258C78A8	/* addiu       $t4, $t4, 0x78A8 */
	.word	0x24190004	/* addiu       $t9, $zero, 0x4 */
	.word	0x24180050	/* addiu       $t8, $zero, 0x50 */
	.word	0x3C0FFF00	/* lui         $t7, 0xFF00 */
	.word	0x340AC000	/* ori         $t2, $zero, 0xC000 */
	.word	0x8D030000	/* lw          $v1, 0x0($t0) */
	.word	0x8D220000	/* lw          $v0, 0x0($t1) */
	.word	0x00000000	/* nop */
	.word	0x00623021	/* addu        $a2, $v1, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x000611C3	/* sra         $v0, $a2, 7 */
	.word	0x24460080	/* addiu       $a2, $v0, 0x80 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x006A2821	/* addu        $a1, $v1, $t2 */
	.word	0xA0B90003	/* sb          $t9, 0x3($a1) */
	.word	0x04C10003	/* bgez        $a2, . + 4 + (0x3 << 2) */
	.word	0xA0B80007	/* sb          $t8, 0x7($a1) */
	.word	0x0801221E	/* j           func_80048878 */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x28C20100	/* slti        $v0, $a2, 0x100 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240600FF	/* addiu       $a2, $zero, 0xFF */
	.globl	func_80048878
func_80048878:
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0xA0A60005	/* sb          $a2, 0x5($a1) */
	.word	0xA0A20004	/* sb          $v0, 0x4($a1) */
	.word	0x8D820008	/* lw          $v0, 0x8($t4) */
	.word	0xA0A6000C	/* sb          $a2, 0xC($a1) */
	.word	0xA0A20006	/* sb          $v0, 0x6($a1) */
	.word	0x8D82001C	/* lw          $v0, 0x1C($t4) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0xA0A2000D	/* sb          $v0, 0xD($a1) */
	.word	0x8D820020	/* lw          $v0, 0x20($t4) */
	.word	0x8CA40000	/* lw          $a0, 0x0($a1) */
	.word	0xA0A2000E	/* sb          $v0, 0xE($a1) */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x24E20040	/* addiu       $v0, $a3, 0x40 */
	.word	0xA4A20008	/* sh          $v0, 0x8($a1) */
	.word	0xA4A20010	/* sh          $v0, 0x10($a1) */
	.word	0x006D1023	/* subu        $v0, $v1, $t5 */
	.word	0x006D1821	/* addu        $v1, $v1, $t5 */
	.word	0xA4A30012	/* sh          $v1, 0x12($a1) */
	.word	0xA4A2000A	/* sh          $v0, 0xA($a1) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x008F2024	/* and         $a0, $a0, $t7 */
	.word	0x004B1024	/* and         $v0, $v0, $t3 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0xACA40000	/* sw          $a0, 0x0($a1) */
	.word	0x8DC30000	/* lw          $v1, 0x0($t6) */
	.word	0x00AB1024	/* and         $v0, $a1, $t3 */
	.word	0x006F1824	/* and         $v1, $v1, $t7 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x24E70001	/* addiu       $a3, $a3, 0x1 */
	.word	0x28E20200	/* slti        $v0, $a3, 0x200 */
	.word	0x254A0014	/* addiu       $t2, $t2, 0x14 */
	.word	0x25290004	/* addiu       $t1, $t1, 0x4 */
	.word	0x25080004	/* addiu       $t0, $t0, 0x4 */
	.word	0x1440FFC1	/* bnez        $v0, . + 4 + (-0x3F << 2) */
	.word	0xADC30000	/* sw          $v1, 0x0($t6) */
	.word	0x8FB00000	/* lw          $s0, 0x0($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0008	/* addiu       $sp, $sp, 0x8 */
	.globl	func_80048914
func_80048914:
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x3C0B00FF	/* lui         $t3, 0xFF */
	.word	0x3C098015	/* lui         $t1, 0x8015 */
	.word	0x3C088015	/* lui         $t0, 0x8015 */
	.word	0x2508E2D0	/* addiu       $t0, $t0, -0x1D30 */
	.word	0x2529EAD0	/* addiu       $t1, $t1, -0x1530 */
	.word	0x356BFFFF	/* ori         $t3, $t3, 0xFFFF */
	.word	0x24E778A8	/* addiu       $a3, $a3, 0x78A8 */
	.word	0x00806025	/* move        $t4, $a0 */
	.word	0x00006825	/* move        $t5, $zero */
	.word	0x24190004	/* addiu       $t9, $zero, 0x4 */
	.word	0x24180050	/* addiu       $t8, $zero, 0x50 */
	.word	0x240F0140	/* addiu       $t7, $zero, 0x140 */
	.word	0x3C0EFF00	/* lui         $t6, 0xFF00 */
	.word	0x340AC000	/* ori         $t2, $zero, 0xC000 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x8D040000	/* lw          $a0, 0x0($t0) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8D260000	/* lw          $a2, 0x0($t1) */
	.word	0x006A1821	/* addu        $v1, $v1, $t2 */
	.word	0xA0790003	/* sb          $t9, 0x3($v1) */
	.word	0xA0780007	/* sb          $t8, 0x7($v1) */
	.word	0x8CE20000	/* lw          $v0, 0x0($a3) */
	.word	0x00042183	/* sra         $a0, $a0, 6 */
	.word	0xA0620004	/* sb          $v0, 0x4($v1) */
	.word	0x8CE20004	/* lw          $v0, 0x4($a3) */
	.word	0x00063183	/* sra         $a2, $a2, 6 */
	.word	0xA0620005	/* sb          $v0, 0x5($v1) */
	.word	0x8CE20008	/* lw          $v0, 0x8($a3) */
	.word	0x24840140	/* addiu       $a0, $a0, 0x140 */
	.word	0xA0620006	/* sb          $v0, 0x6($v1) */
	.word	0x8CE20024	/* lw          $v0, 0x24($a3) */
	.word	0x8C650000	/* lw          $a1, 0x0($v1) */
	.word	0xA062000C	/* sb          $v0, 0xC($v1) */
	.word	0x8CE20028	/* lw          $v0, 0x28($a3) */
	.word	0x00AE2824	/* and         $a1, $a1, $t6 */
	.word	0xA062000D	/* sb          $v0, 0xD($v1) */
	.word	0x8CE2002C	/* lw          $v0, 0x2C($a3) */
	.word	0x25AD0001	/* addiu       $t5, $t5, 0x1 */
	.word	0xA062000E	/* sb          $v0, 0xE($v1) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0xA4640010	/* sh          $a0, 0x10($v1) */
	.word	0xA462000A	/* sh          $v0, 0xA($v1) */
	.word	0x00461021	/* addu        $v0, $v0, $a2 */
	.word	0xA4620012	/* sh          $v0, 0x12($v1) */
	.word	0xA46F0008	/* sh          $t7, 0x8($v1) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x25290004	/* addiu       $t1, $t1, 0x4 */
	.word	0x004B1024	/* and         $v0, $v0, $t3 */
	.word	0x00A22825	/* or          $a1, $a1, $v0 */
	.word	0xAC650000	/* sw          $a1, 0x0($v1) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x006B1824	/* and         $v1, $v1, $t3 */
	.word	0x004E1024	/* and         $v0, $v0, $t6 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAD820000	/* sw          $v0, 0x0($t4) */
	.word	0x29A20200	/* slti        $v0, $t5, 0x200 */
	.word	0x25080004	/* addiu       $t0, $t0, 0x4 */
	.word	0x1440FFC9	/* bnez        $v0, . + 4 + (-0x37 << 2) */
	.word	0x254A0014	/* addiu       $t2, $t2, 0x14 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_80048A38
func_80048A38:
	.word	0x27BDFFA0	/* addiu       $sp, $sp, -0x60 */
	.word	0xAFB00038	/* sw          $s0, 0x38($sp) */
	.word	0x3C108015	/* lui         $s0, 0x8015 */
	.word	0x2610E2D0	/* addiu       $s0, $s0, -0x1D30 */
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
	.word	0x8C42EAD0	/* lw          $v0, -0x1530($v0) */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x0080B025	/* move        $s6, $a0 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425490	/* lw          $v0, 0x5490($v0) */
	.word	0x00038A43	/* sra         $s1, $v1, 9 */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0x02228821	/* addu        $s1, $s1, $v0 */
	.word	0x2404FC00	/* addiu       $a0, $zero, -0x400 */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0xAFA20020	/* sw          $v0, 0x20($sp) */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x2404FC00	/* addiu       $a0, $zero, -0x400 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x000612C3	/* sra         $v0, $a2, 11 */
	.word	0x24420140	/* addiu       $v0, $v0, 0x140 */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0xAFA60030	/* sw          $a2, 0x30($sp) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x3C12800B	/* lui         $s2, 0x800B */
	.word	0x8FB50010	/* lw          $s5, 0x10($sp) */
	.word	0x265278A8	/* addiu       $s2, $s2, 0x78A8 */
	.word	0x24140001	/* addiu       $s4, $zero, 0x1 */
	.word	0x2413FC08	/* addiu       $s3, $zero, -0x3F8 */
	.word	0x261E0004	/* addiu       $fp, $s0, 0x4 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x000612C3	/* sra         $v0, $a2, 11 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0xAFA20018	/* sw          $v0, 0x18($sp) */
	.word	0x8FA50018	/* lw          $a1, 0x18($sp) */
	.word	0x2417001C	/* addiu       $s7, $zero, 0x1C */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C060001	/* lui         $a2, 0x1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0x24060140	/* addiu       $a2, $zero, 0x140 */
	.word	0xA6060008	/* sh          $a2, 0x8($s0) */
	.word	0xA6050012	/* sh          $a1, 0x12($s0) */
	.word	0xA6150010	/* sh          $s5, 0x10($s0) */
	.word	0x00141880	/* sll         $v1, $s4, 2 */
	.word	0x3C018015	/* lui         $at, 0x8015 */
	.word	0xA602000A	/* sh          $v0, 0xA($s0) */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x8C23EAD0	/* lw          $v1, -0x1530($at) */
	.word	0x8FC20000	/* lw          $v0, 0x0($fp) */
	.word	0x8FA60020	/* lw          $a2, 0x20($sp) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00028A43	/* sra         $s1, $v0, 9 */
	.word	0x02602025	/* move        $a0, $s3 */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0x02268821	/* addu        $s1, $s1, $a2 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x02602025	/* move        $a0, $s3 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x000612C3	/* sra         $v0, $a2, 11 */
	.word	0x00000000	/* nop */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x24550140	/* addiu       $s5, $v0, 0x140 */
	.word	0x02220018	/* mult        $s1, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0xA6150018	/* sh          $s5, 0x18($s0) */
	.word	0x8E040000	/* lw          $a0, 0x0($s0) */
	.word	0x26940001	/* addiu       $s4, $s4, 0x1 */
	.word	0x26F7001C	/* addiu       $s7, $s7, 0x1C */
	.word	0x27DE0004	/* addiu       $fp, $fp, 0x4 */
	.word	0x26730008	/* addiu       $s3, $s3, 0x8 */
	.word	0x00003012	/* mflo        $a2 */
	.word	0x000612C3	/* sra         $v0, $a2, 11 */
	.word	0x00432821	/* addu        $a1, $v0, $v1 */
	.word	0xA605001A	/* sh          $a1, 0x1A($s0) */
	.word	0x8E420000	/* lw          $v0, 0x0($s2) */
	.word	0x3C06FF00	/* lui         $a2, 0xFF00 */
	.word	0xA2020004	/* sb          $v0, 0x4($s0) */
	.word	0x8E420004	/* lw          $v0, 0x4($s2) */
	.word	0x00862024	/* and         $a0, $a0, $a2 */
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
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0xAE040000	/* sw          $a0, 0x0($s0) */
	.word	0x8EC30000	/* lw          $v1, 0x0($s6) */
	.word	0x3C06FF00	/* lui         $a2, 0xFF00 */
	.word	0x00661824	/* and         $v1, $v1, $a2 */
	.word	0x8FA60030	/* lw          $a2, 0x30($sp) */
	.word	0x00000000	/* nop */
	.word	0x02061024	/* and         $v0, $s0, $a2 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x2A820200	/* slti        $v0, $s4, 0x200 */
	.word	0x1440FF9B	/* bnez        $v0, . + 4 + (-0x65 << 2) */
	.word	0xAEC30000	/* sw          $v1, 0x0($s6) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x24060140	/* addiu       $a2, $zero, 0x140 */
	.word	0xA4266008	/* sh          $a2, 0x6008($at) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA4356010	/* sh          $s5, 0x6010($at) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA4256012	/* sh          $a1, 0x6012($at) */
	.word	0x97A60010	/* lhu         $a2, 0x10($sp) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA4266018	/* sh          $a2, 0x6018($at) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x97A60018	/* lhu         $a2, 0x18($sp) */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA422600A	/* sh          $v0, 0x600A($at) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA426601A	/* sh          $a2, 0x601A($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278A8	/* lw          $v0, 0x78A8($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA0226004	/* sb          $v0, 0x6004($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278AC	/* lw          $v0, 0x78AC($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA0226005	/* sb          $v0, 0x6005($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA0226006	/* sb          $v0, 0x6006($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278CC	/* lw          $v0, 0x78CC($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA022600C	/* sb          $v0, 0x600C($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278D0	/* lw          $v0, 0x78D0($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA022600D	/* sb          $v0, 0x600D($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278D4	/* lw          $v0, 0x78D4($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA022600E	/* sb          $v0, 0x600E($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278CC	/* lw          $v0, 0x78CC($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA0226014	/* sb          $v0, 0x6014($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278D0	/* lw          $v0, 0x78D0($v0) */
	.word	0x3C010001	/* lui         $at, 0x1 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xA0226015	/* sb          $v0, 0x6015($at) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278D4	/* lw          $v0, 0x78D4($v0) */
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
	.globl	func_80048E74
func_80048E74:
	.word	0x3C09800B	/* lui         $t1, 0x800B */
	.word	0x3C0D00FF	/* lui         $t5, 0xFF */
	.word	0x3C0B8015	/* lui         $t3, 0x8015 */
	.word	0x3C0A8015	/* lui         $t2, 0x8015 */
	.word	0x254AE2D0	/* addiu       $t2, $t2, -0x1D30 */
	.word	0x256BEAD0	/* addiu       $t3, $t3, -0x1530 */
	.word	0x35ADFFFF	/* ori         $t5, $t5, 0xFFFF */
	.word	0x252978A8	/* addiu       $t1, $t1, 0x78A8 */
	.word	0x00807025	/* move        $t6, $a0 */
	.word	0x00004025	/* move        $t0, $zero */
	.word	0x24190004	/* addiu       $t9, $zero, 0x4 */
	.word	0x24180050	/* addiu       $t8, $zero, 0x50 */
	.word	0x3C0FFF00	/* lui         $t7, 0xFF00 */
	.word	0x340CC000	/* ori         $t4, $zero, 0xC000 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x8D450000	/* lw          $a1, 0x0($t2) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8D670000	/* lw          $a3, 0x0($t3) */
	.word	0x006C1821	/* addu        $v1, $v1, $t4 */
	.word	0xA0790003	/* sb          $t9, 0x3($v1) */
	.word	0xA0780007	/* sb          $t8, 0x7($v1) */
	.word	0x8D220000	/* lw          $v0, 0x0($t1) */
	.word	0x000529C3	/* sra         $a1, $a1, 7 */
	.word	0xA0620004	/* sb          $v0, 0x4($v1) */
	.word	0x8D220004	/* lw          $v0, 0x4($t1) */
	.word	0x000739C3	/* sra         $a3, $a3, 7 */
	.word	0xA0620005	/* sb          $v0, 0x5($v1) */
	.word	0x8D220008	/* lw          $v0, 0x8($t1) */
	.word	0x8C660000	/* lw          $a2, 0x0($v1) */
	.word	0xA0620006	/* sb          $v0, 0x6($v1) */
	.word	0x8D220024	/* lw          $v0, 0x24($t1) */
	.word	0x00CF3024	/* and         $a2, $a2, $t7 */
	.word	0xA062000C	/* sb          $v0, 0xC($v1) */
	.word	0x8D220028	/* lw          $v0, 0x28($t1) */
	.word	0x256B0004	/* addiu       $t3, $t3, 0x4 */
	.word	0xA062000D	/* sb          $v0, 0xD($v1) */
	.word	0x8D24002C	/* lw          $a0, 0x2C($t1) */
	.word	0x25020040	/* addiu       $v0, $t0, 0x40 */
	.word	0xA4620008	/* sh          $v0, 0x8($v1) */
	.word	0xA4620010	/* sh          $v0, 0x10($v1) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0xA064000E	/* sb          $a0, 0xE($v1) */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0x00452821	/* addu        $a1, $v0, $a1 */
	.word	0x00471021	/* addu        $v0, $v0, $a3 */
	.word	0xA4620012	/* sh          $v0, 0x12($v1) */
	.word	0xA465000A	/* sh          $a1, 0xA($v1) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x254A0004	/* addiu       $t2, $t2, 0x4 */
	.word	0x004D1024	/* and         $v0, $v0, $t5 */
	.word	0x00C23025	/* or          $a2, $a2, $v0 */
	.word	0xAC660000	/* sw          $a2, 0x0($v1) */
	.word	0x8DC20000	/* lw          $v0, 0x0($t6) */
	.word	0x006D1824	/* and         $v1, $v1, $t5 */
	.word	0x004F1024	/* and         $v0, $v0, $t7 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xADC20000	/* sw          $v0, 0x0($t6) */
	.word	0x29020200	/* slti        $v0, $t0, 0x200 */
	.word	0x1440FFC8	/* bnez        $v0, . + 4 + (-0x38 << 2) */
	.word	0x258C0014	/* addiu       $t4, $t4, 0x14 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_80048F98
func_80048F98:
	.word	0x27BDFFF8	/* addiu       $sp, $sp, -0x8 */
	.word	0xAFB00000	/* sw          $s0, 0x0($sp) */
	.word	0x3C0A800B	/* lui         $t2, 0x800B */
	.word	0x3C0E00FF	/* lui         $t6, 0xFF */
	.word	0x3C0C8015	/* lui         $t4, 0x8015 */
	.word	0x3C0B8015	/* lui         $t3, 0x8015 */
	.word	0x256BE2D0	/* addiu       $t3, $t3, -0x1D30 */
	.word	0x258CEAD0	/* addiu       $t4, $t4, -0x1530 */
	.word	0x35CEFFFF	/* ori         $t6, $t6, 0xFFFF */
	.word	0x254A78CC	/* addiu       $t2, $t2, 0x78CC */
	.word	0x24100004	/* addiu       $s0, $zero, 0x4 */
	.word	0x00807825	/* move        $t7, $a0 */
	.word	0x00004825	/* move        $t1, $zero */
	.word	0x24190050	/* addiu       $t9, $zero, 0x50 */
	.word	0x3C18FF00	/* lui         $t8, 0xFF00 */
	.word	0x340DC000	/* ori         $t5, $zero, 0xC000 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x8D660000	/* lw          $a2, 0x0($t3) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x8D880000	/* lw          $t0, 0x0($t4) */
	.word	0x006D1821	/* addu        $v1, $v1, $t5 */
	.word	0xA0700003	/* sb          $s0, 0x3($v1) */
	.word	0xA0790007	/* sb          $t9, 0x7($v1) */
	.word	0x8D420000	/* lw          $v0, 0x0($t2) */
	.word	0x00C83021	/* addu        $a2, $a2, $t0 */
	.word	0xA0620004	/* sb          $v0, 0x4($v1) */
	.word	0x8D420004	/* lw          $v0, 0x4($t2) */
	.word	0x000631C3	/* sra         $a2, $a2, 7 */
	.word	0xA0620005	/* sb          $v0, 0x5($v1) */
	.word	0x8D420008	/* lw          $v0, 0x8($t2) */
	.word	0x25240044	/* addiu       $a0, $t1, 0x44 */
	.word	0xA0620006	/* sb          $v0, 0x6($v1) */
	.word	0x8D42FFDC	/* lw          $v0, -0x24($t2) */
	.word	0x8C670000	/* lw          $a3, 0x0($v1) */
	.word	0xA062000C	/* sb          $v0, 0xC($v1) */
	.word	0x8D42FFE0	/* lw          $v0, -0x20($t2) */
	.word	0x00F83824	/* and         $a3, $a3, $t8 */
	.word	0xA062000D	/* sb          $v0, 0xD($v1) */
	.word	0x8D45FFE4	/* lw          $a1, -0x1C($t2) */
	.word	0x2522003C	/* addiu       $v0, $t1, 0x3C */
	.word	0xA4620008	/* sh          $v0, 0x8($v1) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0xA065000E	/* sb          $a1, 0xE($v1) */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0xA4640010	/* sh          $a0, 0x10($v1) */
	.word	0x00461021	/* addu        $v0, $v0, $a2 */
	.word	0xA462000A	/* sh          $v0, 0xA($v1) */
	.word	0x24420008	/* addiu       $v0, $v0, 0x8 */
	.word	0xA4620012	/* sh          $v0, 0x12($v1) */
	.word	0x8DE20000	/* lw          $v0, 0x0($t7) */
	.word	0x25290001	/* addiu       $t1, $t1, 0x1 */
	.word	0x004E1024	/* and         $v0, $v0, $t6 */
	.word	0x00E23825	/* or          $a3, $a3, $v0 */
	.word	0xAC670000	/* sw          $a3, 0x0($v1) */
	.word	0x8DE20000	/* lw          $v0, 0x0($t7) */
	.word	0x006E1824	/* and         $v1, $v1, $t6 */
	.word	0x00581024	/* and         $v0, $v0, $t8 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xADE20000	/* sw          $v0, 0x0($t7) */
	.word	0x29220200	/* slti        $v0, $t1, 0x200 */
	.word	0x258C0004	/* addiu       $t4, $t4, 0x4 */
	.word	0x256B0004	/* addiu       $t3, $t3, 0x4 */
	.word	0x1440FFC7	/* bnez        $v0, . + 4 + (-0x39 << 2) */
	.word	0x25AD0014	/* addiu       $t5, $t5, 0x14 */
	.word	0x8FB00000	/* lw          $s0, 0x0($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0008	/* addiu       $sp, $sp, 0x8 */
	.globl	func_800490CC
func_800490CC:
	.word	0x3C038015	/* lui         $v1, 0x8015 */
	.word	0x3C028015	/* lui         $v0, 0x8015 */
	.word	0x2442E2D0	/* addiu       $v0, $v0, -0x1D30 */
	.word	0x2463EAD0	/* addiu       $v1, $v1, -0x1530 */
	.word	0x246A0004	/* addiu       $t2, $v1, 0x4 */
	.word	0x24490004	/* addiu       $t1, $v0, 0x4 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x8C630000	/* lw          $v1, 0x0($v1) */
	.word	0x00806025	/* move        $t4, $a0 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x000211C3	/* sra         $v0, $v0, 7 */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x3C0B00FF	/* lui         $t3, 0xFF */
	.word	0x356BFFFF	/* ori         $t3, $t3, 0xFFFF */
	.word	0x24E778CC	/* addiu       $a3, $a3, 0x78CC */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x240F0004	/* addiu       $t7, $zero, 0x4 */
	.word	0x240E0050	/* addiu       $t6, $zero, 0x50 */
	.word	0x3C0DFF00	/* lui         $t5, 0xFF00 */
	.word	0x3408C000	/* ori         $t0, $zero, 0xC000 */
	.word	0x00432021	/* addu        $a0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x254A0004	/* addiu       $t2, $t2, 0x4 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84549C	/* lw          $a0, 0x549C($a0) */
	.word	0x000211C3	/* sra         $v0, $v0, 7 */
	.word	0x00442021	/* addu        $a0, $v0, $a0 */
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
	.word	0x1440FFC5	/* bnez        $v0, . + 4 + (-0x3B << 2) */
	.word	0x25080014	/* addiu       $t0, $t0, 0x14 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	func_80049220
func_80049220:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24425FA0	/* addiu       $v0, $v0, 0x5FA0 */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0x00808825	/* move        $s1, $a0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x26105DA0	/* addiu       $s0, $s0, 0x5DA0 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E75EA0	/* addiu       $a3, $a3, 0x5EA0 */
	.word	0x24A55CA0	/* addiu       $a1, $a1, 0x5CA0 */
	.word	0x02003025	/* move        $a2, $s0 */
	.word	0x244254F0	/* addiu       $v0, $v0, 0x54F0 */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0xAFBF0024	/* sw          $ra, 0x24($sp) */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0x0C0107FE	/* jal         func_80041FF8 */
	.word	0xAFA20014	/* sw          $v0, 0x14($sp) */
	.word	0x3C04800B	/* lui         $a0, 0x800B */
	.word	0x8C8478E8	/* lw          $a0, 0x78E8($a0) */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278EC	/* lw          $v0, 0x78EC($v0) */
	.word	0x8C6378E4	/* lw          $v1, 0x78E4($v1) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x3C023800	/* lui         $v0, 0x3800 */
	.word	0x00627825	/* or          $t7, $v1, $v0 */
	.word	0x3C04800B	/* lui         $a0, 0x800B */
	.word	0x8C8478F4	/* lw          $a0, 0x78F4($a0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6378F0	/* lw          $v1, 0x78F0($v1) */
	.word	0x8C4278F8	/* lw          $v0, 0x78F8($v0) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00626025	/* or          $t4, $v1, $v0 */
	.word	0x3C04800B	/* lui         $a0, 0x800B */
	.word	0x8C8478DC	/* lw          $a0, 0x78DC($a0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6378D8	/* lw          $v1, 0x78D8($v1) */
	.word	0x8C4278E0	/* lw          $v0, 0x78E0($v0) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x3C180001	/* lui         $t8, 0x1 */
	.word	0x02009025	/* move        $s2, $s0 */
	.word	0x3C0B00FF	/* lui         $t3, 0xFF */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00627025	/* or          $t6, $v1, $v0 */
	.word	0x356BFFFF	/* ori         $t3, $t3, 0xFFFF */
	.word	0x2410FF00	/* addiu       $s0, $zero, -0x100 */
	.word	0x37189800	/* ori         $t8, $t8, 0x9800 */
	.word	0x00004025	/* move        $t0, $zero */
	.word	0x24190008	/* addiu       $t9, $zero, 0x8 */
	.word	0x3C0DFF00	/* lui         $t5, 0xFF00 */
	.word	0x00081080	/* sll         $v0, $t0, 2 */
	.word	0x00521021	/* addu        $v0, $v0, $s2 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x00025040	/* sll         $t2, $v0, 1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x000810C0	/* sll         $v0, $t0, 3 */
	.word	0x00481021	/* addu        $v0, $v0, $t0 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00581021	/* addu        $v0, $v0, $t8 */
	.word	0x00624821	/* addu        $t1, $v1, $v0 */
	.word	0x01501024	/* and         $v0, $t2, $s0 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240A00FF	/* addiu       $t2, $zero, 0xFF */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x8CA5549C	/* lw          $a1, 0x549C($a1) */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0x000818C0	/* sll         $v1, $t0, 3 */
	.word	0x00AA1021	/* addu        $v0, $a1, $t2 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x24660040	/* addiu       $a2, $v1, 0x40 */
	.word	0x00C21025	/* or          $v0, $a2, $v0 */
	.word	0xAD220008	/* sw          $v0, 0x8($t1) */
	.word	0x2462002E	/* addiu       $v0, $v1, 0x2E */
	.word	0x00052400	/* sll         $a0, $a1, 16 */
	.word	0x00AA2823	/* subu        $a1, $a1, $t2 */
	.word	0x00052C00	/* sll         $a1, $a1, 16 */
	.word	0x3042FFFF	/* andi        $v0, $v0, 0xFFFF */
	.word	0x24630052	/* addiu       $v1, $v1, 0x52 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0x00C53025	/* or          $a2, $a2, $a1 */
	.word	0xA1390003	/* sb          $t9, 0x3($t1) */
	.word	0xAD260020	/* sw          $a2, 0x20($t1) */
	.word	0xAD220010	/* sw          $v0, 0x10($t1) */
	.word	0xAD230018	/* sw          $v1, 0x18($t1) */
	.word	0xAD2E001C	/* sw          $t6, 0x1C($t1) */
	.word	0xAD2C0014	/* sw          $t4, 0x14($t1) */
	.word	0xAD2C000C	/* sw          $t4, 0xC($t1) */
	.word	0xAD2F0004	/* sw          $t7, 0x4($t1) */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x8D270000	/* lw          $a3, 0x0($t1) */
	.word	0x004B1024	/* and         $v0, $v0, $t3 */
	.word	0x00ED3824	/* and         $a3, $a3, $t5 */
	.word	0x00E23825	/* or          $a3, $a3, $v0 */
	.word	0xAD270000	/* sw          $a3, 0x0($t1) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x012B1024	/* and         $v0, $t1, $t3 */
	.word	0x006D1824	/* and         $v1, $v1, $t5 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x29020040	/* slti        $v0, $t0, 0x40 */
	.word	0x1440FFC1	/* bnez        $v0, . + 4 + (-0x3F << 2) */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.word	0x8FBF0024	/* lw          $ra, 0x24($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.globl	func_80049430
func_80049430:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24425FA0	/* addiu       $v0, $v0, 0x5FA0 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x00808025	/* move        $s0, $a0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C06800B	/* lui         $a2, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E75EA0	/* addiu       $a3, $a3, 0x5EA0 */
	.word	0x24C65DA0	/* addiu       $a2, $a2, 0x5DA0 */
	.word	0x24A55CA0	/* addiu       $a1, $a1, 0x5CA0 */
	.word	0x244254F0	/* addiu       $v0, $v0, 0x54F0 */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0xAFBF002C	/* sw          $ra, 0x2C($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0x0C0107FE	/* jal         func_80041FF8 */
	.word	0xAFA20014	/* sw          $v0, 0x14($sp) */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6378AC	/* lw          $v1, 0x78AC($v1) */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
	.word	0x8CA578A8	/* lw          $a1, 0x78A8($a1) */
	.word	0x00031A00	/* sll         $v1, $v1, 8 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00A32825	/* or          $a1, $a1, $v1 */
	.word	0x00A22825	/* or          $a1, $a1, $v0 */
	.word	0x3C023800	/* lui         $v0, 0x3800 */
	.word	0x00A29025	/* or          $s2, $a1, $v0 */
	.word	0x3C04800B	/* lui         $a0, 0x800B */
	.word	0x8C8478D0	/* lw          $a0, 0x78D0($a0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6378CC	/* lw          $v1, 0x78CC($v1) */
	.word	0x8C4278D4	/* lw          $v0, 0x78D4($v0) */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00626825	/* or          $t5, $v1, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635434	/* lw          $v1, 0x5434($v1) */
	.word	0x00000000	/* nop */
	.word	0x10600006	/* beqz        $v1, . + 4 + (0x6 << 2) */
	.word	0x00A0C825	/* move        $t9, $a1 */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x14620005	/* bne         $v1, $v0, . + 4 + (0x5 << 2) */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x08012544	/* j           func_80049510 */
	.word	0x24110047	/* addiu       $s1, $zero, 0x47 */
	.word	0x2411003C	/* addiu       $s1, $zero, 0x3C */
	.word	0x00003025	/* move        $a2, $zero */
	.globl	func_80049510
func_80049510:
	.word	0x3C0F800B	/* lui         $t7, 0x800B */
	.word	0x25EF5DA0	/* addiu       $t7, $t7, 0x5DA0 */
	.word	0x3C180001	/* lui         $t8, 0x1 */
	.word	0x3C0C00FF	/* lui         $t4, 0xFF */
	.word	0x358CFFFF	/* ori         $t4, $t4, 0xFFFF */
	.word	0x37189800	/* ori         $t8, $t8, 0x9800 */
	.word	0x25F40004	/* addiu       $s4, $t7, 0x4 */
	.word	0x24130008	/* addiu       $s3, $zero, 0x8 */
	.word	0x3C0EFF00	/* lui         $t6, 0xFF00 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x000658C0	/* sll         $t3, $a2, 3 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x01661021	/* addu        $v0, $t3, $a2 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00581021	/* addu        $v0, $v0, $t8 */
	.word	0x00624021	/* addu        $t0, $v1, $v0 */
	.word	0x00062080	/* sll         $a0, $a2, 2 */
	.word	0x008F1021	/* addu        $v0, $a0, $t7 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00713821	/* addu        $a3, $v1, $s1 */
	.word	0x00024840	/* sll         $t1, $v0, 1 */
	.word	0x00E9102A	/* slt         $v0, $a3, $t1 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00941021	/* addu        $v0, $a0, $s4 */
	.word	0x00E04825	/* move        $t1, $a3 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00025040	/* sll         $t2, $v0, 1 */
	.word	0x00EA102A	/* slt         $v0, $a3, $t2 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x25630044	/* addiu       $v1, $t3, 0x44 */
	.word	0x00E05025	/* move        $t2, $a3 */
	.word	0x00072400	/* sll         $a0, $a3, 16 */
	.word	0x00641025	/* or          $v0, $v1, $a0 */
	.word	0xAD020008	/* sw          $v0, 0x8($t0) */
	.word	0x00E91023	/* subu        $v0, $a3, $t1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x24C60001	/* addiu       $a2, $a2, 0x1 */
	.word	0x000648C0	/* sll         $t1, $a2, 3 */
	.word	0xAD030010	/* sw          $v1, 0x10($t0) */
	.word	0x25230044	/* addiu       $v1, $t1, 0x44 */
	.word	0x00EA1023	/* subu        $v0, $a3, $t2 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00642025	/* or          $a0, $v1, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xA1130003	/* sb          $s3, 0x3($t0) */
	.word	0xAD030020	/* sw          $v1, 0x20($t0) */
	.word	0xAD040018	/* sw          $a0, 0x18($t0) */
	.word	0xAD120004	/* sw          $s2, 0x4($t0) */
	.word	0xAD0D000C	/* sw          $t5, 0xC($t0) */
	.word	0xAD190014	/* sw          $t9, 0x14($t0) */
	.word	0xAD0D001C	/* sw          $t5, 0x1C($t0) */
	.word	0x8E020000	/* lw          $v0, 0x0($s0) */
	.word	0x8D050000	/* lw          $a1, 0x0($t0) */
	.word	0x004C1024	/* and         $v0, $v0, $t4 */
	.word	0x00AE2824	/* and         $a1, $a1, $t6 */
	.word	0x00A22825	/* or          $a1, $a1, $v0 */
	.word	0xAD050000	/* sw          $a1, 0x0($t0) */
	.word	0x8E030000	/* lw          $v1, 0x0($s0) */
	.word	0x010C1024	/* and         $v0, $t0, $t4 */
	.word	0x006E1824	/* and         $v1, $v1, $t6 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x28C2003F	/* slti        $v0, $a2, 0x3F */
	.word	0x1440FFBC	/* bnez        $v0, . + 4 + (-0x44 << 2) */
	.word	0xAE030000	/* sw          $v1, 0x0($s0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040001	/* lui         $a0, 0x1 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x01261021	/* addu        $v0, $t1, $a2 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x34849800	/* ori         $a0, $a0, 0x9800 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x00624021	/* addu        $t0, $v1, $v0 */
	.word	0x24020038	/* addiu       $v0, $zero, 0x38 */
	.word	0xA1020007	/* sb          $v0, 0x7($t0) */
	.word	0x24030008	/* addiu       $v1, $zero, 0x8 */
	.word	0xA1030003	/* sb          $v1, 0x3($t0) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C42549C	/* lw          $v0, 0x549C($v0) */
	.word	0xA1030003	/* sb          $v1, 0x3($t0) */
	.word	0x00511021	/* addu        $v0, $v0, $s1 */
	.word	0x00021C00	/* sll         $v1, $v0, 16 */
	.word	0x34640040	/* ori         $a0, $v1, 0x40 */
	.word	0x34630240	/* ori         $v1, $v1, 0x240 */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0xAD030010	/* sw          $v1, 0x10($t0) */
	.word	0x34430040	/* ori         $v1, $v0, 0x40 */
	.word	0xAD030018	/* sw          $v1, 0x18($t0) */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x34420240	/* ori         $v0, $v0, 0x240 */
	.word	0xAD020020	/* sw          $v0, 0x20($t0) */
	.word	0x246378A8	/* addiu       $v1, $v1, 0x78A8 */
	.word	0xAD040008	/* sw          $a0, 0x8($t0) */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x3C0400FF	/* lui         $a0, 0xFF */
	.word	0xA1020004	/* sb          $v0, 0x4($t0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278AC	/* lw          $v0, 0x78AC($v0) */
	.word	0x3484FFFF	/* ori         $a0, $a0, 0xFFFF */
	.word	0xA1020005	/* sb          $v0, 0x5($t0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
	.word	0x3C05FF00	/* lui         $a1, 0xFF00 */
	.word	0xA1020006	/* sb          $v0, 0x6($t0) */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0xA102000C	/* sb          $v0, 0xC($t0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278AC	/* lw          $v0, 0x78AC($v0) */
	.word	0x00000000	/* nop */
	.word	0xA102000D	/* sb          $v0, 0xD($t0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
	.word	0x00000000	/* nop */
	.word	0xA102000E	/* sb          $v0, 0xE($t0) */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0xA1020014	/* sb          $v0, 0x14($t0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278AC	/* lw          $v0, 0x78AC($v0) */
	.word	0x00000000	/* nop */
	.word	0xA1020015	/* sb          $v0, 0x15($t0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
	.word	0x00000000	/* nop */
	.word	0xA1020016	/* sb          $v0, 0x16($t0) */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x8D030000	/* lw          $v1, 0x0($t0) */
	.word	0xA102001C	/* sb          $v0, 0x1C($t0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278AC	/* lw          $v0, 0x78AC($v0) */
	.word	0x00651824	/* and         $v1, $v1, $a1 */
	.word	0xA102001D	/* sb          $v0, 0x1D($t0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
	.word	0x00000000	/* nop */
	.word	0xA102001E	/* sb          $v0, 0x1E($t0) */
	.word	0x8E020000	/* lw          $v0, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x00441024	/* and         $v0, $v0, $a0 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xAD030000	/* sw          $v1, 0x0($t0) */
	.word	0x8E020000	/* lw          $v0, 0x0($s0) */
	.word	0x01042024	/* and         $a0, $t0, $a0 */
	.word	0x00451024	/* and         $v0, $v0, $a1 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0xAE020000	/* sw          $v0, 0x0($s0) */
	.word	0x8FBF002C	/* lw          $ra, 0x2C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB40028	/* lw          $s4, 0x28($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	func_800497DC
func_800497DC:
	.word	0x27BDFFC0	/* addiu       $sp, $sp, -0x40 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24425FA0	/* addiu       $v0, $v0, 0x5FA0 */
	.word	0xAFB00030	/* sw          $s0, 0x30($sp) */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0xAFB10034	/* sw          $s1, 0x34($sp) */
	.word	0x00808825	/* move        $s1, $a0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x26105DA0	/* addiu       $s0, $s0, 0x5DA0 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E75EA0	/* addiu       $a3, $a3, 0x5EA0 */
	.word	0x24A55CA0	/* addiu       $a1, $a1, 0x5CA0 */
	.word	0x02003025	/* move        $a2, $s0 */
	.word	0x244254F0	/* addiu       $v0, $v0, 0x54F0 */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0xAFBF0038	/* sw          $ra, 0x38($sp) */
	.word	0x0C010862	/* jal         func_80042188 */
	.word	0xAFA20014	/* sw          $v0, 0x14($sp) */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x24A555F0	/* addiu       $a1, $a1, 0x55F0 */
	.word	0x24C65608	/* addiu       $a2, $a2, 0x5608 */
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
	.word	0x15A0000A	/* bnez        $t5, . + 4 + (0xA << 2) */
	.word	0x000D1943	/* sra         $v1, $t5, 5 */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x240D0006	/* addiu       $t5, $zero, 0x6 */
	.word	0x000D1943	/* sra         $v1, $t5, 5 */
	.word	0xAFA2002C	/* sw          $v0, 0x2C($sp) */
	.word	0xAFA20028	/* sw          $v0, 0x28($sp) */
	.word	0xAFA20024	/* sw          $v0, 0x24($sp) */
	.word	0xAFA20020	/* sw          $v0, 0x20($sp) */
	.word	0xAFA2001C	/* sw          $v0, 0x1C($sp) */
	.word	0xAFA20018	/* sw          $v0, 0x18($sp) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C84549C	/* lw          $a0, 0x549C($a0) */
	.word	0x286200F1	/* slti        $v0, $v1, 0xF1 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x24090040	/* addiu       $t1, $zero, 0x40 */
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
	.word	0x00835821	/* addu        $t3, $a0, $v1 */
	.word	0x3C10FF00	/* lui         $s0, 0xFF00 */
	.word	0x00005025	/* move        $t2, $zero */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x8C84530C	/* lw          $a0, 0x530C($a0) */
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
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x004A1021	/* addu        $v0, $v0, $t2 */
	.word	0xA0990003	/* sb          $t9, 0x3($a0) */
	.word	0xA0980007	/* sb          $t8, 0x7($a0) */
	.word	0x00063240	/* sll         $a2, $a2, 9 */
	.word	0x00CD001A	/* div         $zero, $a2, $t5 */
	.word	0x904278A8	/* lbu         $v0, 0x78A8($v0) */
	.word	0x24E70001	/* addiu       $a3, $a3, 0x1 */
	.word	0xA0820014	/* sb          $v0, 0x14($a0) */
	.word	0xA0820004	/* sb          $v0, 0x4($a0) */
	.word	0xA0A2000C	/* sb          $v0, 0xC($a1) */
	.word	0xA0A2001C	/* sb          $v0, 0x1C($a1) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x004A1021	/* addu        $v0, $v0, $t2 */
	.word	0x904278AC	/* lbu         $v0, 0x78AC($v0) */
	.word	0x25EF0048	/* addiu       $t7, $t7, 0x48 */
	.word	0xA0820015	/* sb          $v0, 0x15($a0) */
	.word	0xA0820005	/* sb          $v0, 0x5($a0) */
	.word	0xA0A2000D	/* sb          $v0, 0xD($a1) */
	.word	0xA0A2001D	/* sb          $v0, 0x1D($a1) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x004A1021	/* addu        $v0, $v0, $t2 */
	.word	0x904278B0	/* lbu         $v0, 0x78B0($v0) */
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
	.globl	func_80049B0C
func_80049B0C:
	.word	0x27BDFFA8	/* addiu       $sp, $sp, -0x58 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24425FA0	/* addiu       $v0, $v0, 0x5FA0 */
	.word	0xAFB00038	/* sw          $s0, 0x38($sp) */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0xAFB1003C	/* sw          $s1, 0x3C($sp) */
	.word	0x00808825	/* move        $s1, $a0 */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x26105DA0	/* addiu       $s0, $s0, 0x5DA0 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x24E75EA0	/* addiu       $a3, $a3, 0x5EA0 */
	.word	0x24A55CA0	/* addiu       $a1, $a1, 0x5CA0 */
	.word	0x02003025	/* move        $a2, $s0 */
	.word	0x244254F0	/* addiu       $v0, $v0, 0x54F0 */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0xAFBF0054	/* sw          $ra, 0x54($sp) */
	.word	0xAFB60050	/* sw          $s6, 0x50($sp) */
	.word	0xAFB5004C	/* sw          $s5, 0x4C($sp) */
	.word	0xAFB40048	/* sw          $s4, 0x48($sp) */
	.word	0xAFB30044	/* sw          $s3, 0x44($sp) */
	.word	0xAFB20040	/* sw          $s2, 0x40($sp) */
	.word	0x0C010862	/* jal         func_80042188 */
	.word	0xAFA20014	/* sw          $v0, 0x14($sp) */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x24A55620	/* addiu       $a1, $a1, 0x5620 */
	.word	0x24C65638	/* addiu       $a2, $a2, 0x5638 */
	.word	0x00007025	/* move        $t6, $zero */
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
	.word	0x15C20009	/* bne         $t6, $v0, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8CC20000	/* lw          $v0, 0x0($a2) */
	.word	0x24C60004	/* addiu       $a2, $a2, 0x4 */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x24A50004	/* addiu       $a1, $a1, 0x4 */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x0000B012	/* mflo        $s6 */
	.word	0xAC96FFFC	/* sw          $s6, -0x4($a0) */
	.word	0x00000000	/* nop */
	.word	0x25CE0001	/* addiu       $t6, $t6, 0x1 */
	.word	0x29C20040	/* slti        $v0, $t6, 0x40 */
	.word	0x1440FFEC	/* bnez        $v0, . + 4 + (-0x14 << 2) */
	.word	0x26100004	/* addiu       $s0, $s0, 0x4 */
	.word	0x3C150001	/* lui         $s5, 0x1 */
	.word	0x3C0A00FF	/* lui         $t2, 0xFF */
	.word	0x3C188007	/* lui         $t8, 0x8007 */
	.word	0x3C0C8007	/* lui         $t4, 0x8007 */
	.word	0x258C5664	/* addiu       $t4, $t4, 0x5664 */
	.word	0x2718567C	/* addiu       $t8, $t8, 0x567C */
	.word	0x354AFFFF	/* ori         $t2, $t2, 0xFFFF */
	.word	0x36B56000	/* ori         $s5, $s5, 0x6000 */
	.word	0x00006825	/* move        $t5, $zero */
	.word	0x240E0005	/* addiu       $t6, $zero, 0x5 */
	.word	0x24120280	/* addiu       $s2, $zero, 0x280 */
	.word	0x3C19FF00	/* lui         $t9, 0xFF00 */
	.word	0x24140014	/* addiu       $s4, $zero, 0x14 */
	.word	0x2413003C	/* addiu       $s3, $zero, 0x3C */
	.word	0x03B41021	/* addu        $v0, $sp, $s4 */
	.word	0x8C420018	/* lw          $v0, 0x18($v0) */
	.word	0x8F030000	/* lw          $v1, 0x0($t8) */
	.word	0x000258C3	/* sra         $t3, $v0, 3 */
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
	.word	0x296200F1	/* slti        $v0, $t3, 0xF1 */
	.word	0x00004010	/* mfhi        $t0 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x08012723	/* j           func_80049C8C */
	.word	0x240B00F0	/* addiu       $t3, $zero, 0xF0 */
	.word	0x1D600002	/* bgtz        $t3, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240B0001	/* addiu       $t3, $zero, 0x1 */
	.globl	func_80049C8C
func_80049C8C:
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
	.word	0x18800084	/* blez        $a0, . + 4 + (0x84 << 2) */
	.word	0x00007825	/* move        $t7, $zero */
	.word	0x000D10C0	/* sll         $v0, $t5, 3 */
	.word	0x004D1023	/* subu        $v0, $v0, $t5 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00554821	/* addu        $t1, $v0, $s5 */
	.word	0x02608025	/* move        $s0, $s3 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x8CA5530C	/* lw          $a1, 0x530C($a1) */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021180	/* sll         $v0, $v0, 6 */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0x00A92021	/* addu        $a0, $a1, $t1 */
	.word	0x24020006	/* addiu       $v0, $zero, 0x6 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020032	/* addiu       $v0, $zero, 0x32 */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x00501021	/* addu        $v0, $v0, $s0 */
	.word	0xA080000C	/* sb          $zero, 0xC($a0) */
	.word	0xA0800004	/* sb          $zero, 0x4($a0) */
	.word	0xA080000D	/* sb          $zero, 0xD($a0) */
	.word	0xA0800005	/* sb          $zero, 0x5($a0) */
	.word	0xA080000E	/* sb          $zero, 0xE($a0) */
	.word	0xA0800006	/* sb          $zero, 0x6($a0) */
	.word	0x8C4278A8	/* lw          $v0, 0x78A8($v0) */
	.word	0x2529001C	/* addiu       $t1, $t1, 0x1C */
	.word	0xA0820014	/* sb          $v0, 0x14($a0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x00501021	/* addu        $v0, $v0, $s0 */
	.word	0x8C4278AC	/* lw          $v0, 0x78AC($v0) */
	.word	0x8C830004	/* lw          $v1, 0x4($a0) */
	.word	0xA0820015	/* sb          $v0, 0x15($a0) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x00501021	/* addu        $v0, $v0, $s0 */
	.word	0x8C4278B0	/* lw          $v0, 0x78B0($v0) */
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
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0xACA30014	/* sw          $v1, 0x14($a1) */
	.word	0xACA20010	/* sw          $v0, 0x10($a1) */
	.word	0x8CC6549C	/* lw          $a2, 0x549C($a2) */
	.word	0xA4880008	/* sh          $t0, 0x8($a0) */
	.word	0xA486000A	/* sh          $a2, 0xA($a0) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0xA4860012	/* sh          $a2, 0x12($a0) */
	.word	0x01021021	/* addu        $v0, $t0, $v0 */
	.word	0xA4820010	/* sh          $v0, 0x10($a0) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x00CB1823	/* subu        $v1, $a2, $t3 */
	.word	0xA483001A	/* sh          $v1, 0x1A($a0) */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0x01021021	/* addu        $v0, $t0, $v0 */
	.word	0xA4820018	/* sh          $v0, 0x18($a0) */
	.word	0x02481023	/* subu        $v0, $s2, $t0 */
	.word	0x00C01825	/* move        $v1, $a2 */
	.word	0xA4A3000A	/* sh          $v1, 0xA($a1) */
	.word	0xA4A20008	/* sh          $v0, 0x8($a1) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0xA4A30012	/* sh          $v1, 0x12($a1) */
	.word	0x01021021	/* addu        $v0, $t0, $v0 */
	.word	0x02421023	/* subu        $v0, $s2, $v0 */
	.word	0xA4A20010	/* sh          $v0, 0x10($a1) */
	.word	0x8D820000	/* lw          $v0, 0x0($t4) */
	.word	0x00CB3021	/* addu        $a2, $a2, $t3 */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0x01021021	/* addu        $v0, $t0, $v0 */
	.word	0x02421023	/* subu        $v0, $s2, $v0 */
	.word	0xA4A20018	/* sh          $v0, 0x18($a1) */
	.word	0xA4A6001A	/* sh          $a2, 0x1A($a1) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x006A1824	/* and         $v1, $v1, $t2 */
	.word	0x00591024	/* and         $v0, $v0, $t9 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x008A2024	/* and         $a0, $a0, $t2 */
	.word	0x00791824	/* and         $v1, $v1, $t9 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0xAE230000	/* sw          $v1, 0x0($s1) */
	.word	0x8CA20000	/* lw          $v0, 0x0($a1) */
	.word	0x006A1824	/* and         $v1, $v1, $t2 */
	.word	0x00591024	/* and         $v0, $v0, $t9 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xACA20000	/* sw          $v0, 0x0($a1) */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x00AA2824	/* and         $a1, $a1, $t2 */
	.word	0x00591024	/* and         $v0, $v0, $t9 */
	.word	0x00451025	/* or          $v0, $v0, $a1 */
	.word	0xAE220000	/* sw          $v0, 0x0($s1) */
	.word	0x8F030000	/* lw          $v1, 0x0($t8) */
	.word	0x25EF0001	/* addiu       $t7, $t7, 0x1 */
	.word	0x246201FF	/* addiu       $v0, $v1, 0x1FF */
	.word	0x0043001A	/* div         $zero, $v0, $v1 */
	.word	0x2529001C	/* addiu       $t1, $t1, 0x1C */
	.word	0x14600002	/* bnez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x14610004	/* bne         $v1, $at, . + 4 + (0x4 << 2) */
	.word	0x3C018000	/* lui         $at, 0x8000 */
	.word	0x14410002	/* bne         $v0, $at, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0006000D	/* break       6 */
	.word	0x25AD0002	/* addiu       $t5, $t5, 0x2 */
	.word	0x00002012	/* mflo        $a0 */
	.word	0x01E4102A	/* slt         $v0, $t7, $a0 */
	.word	0x00000000	/* nop */
	.word	0x1440FF83	/* bnez        $v0, . + 4 + (-0x7D << 2) */
	.word	0x01034021	/* addu        $t0, $t0, $v1 */
	.word	0x2718FFFC	/* addiu       $t8, $t8, -0x4 */
	.word	0x258CFFFC	/* addiu       $t4, $t4, -0x4 */
	.word	0x2694FFFC	/* addiu       $s4, $s4, -0x4 */
	.word	0x25CEFFFF	/* addiu       $t6, $t6, -0x1 */
	.word	0x05C1FF4E	/* bgez        $t6, . + 4 + (-0xB2 << 2) */
	.word	0x2673FFF4	/* addiu       $s3, $s3, -0xC */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x8FBF0054	/* lw          $ra, 0x54($sp) */
	.word	0x8FB00038	/* lw          $s0, 0x38($sp) */
	.word	0x8FB1003C	/* lw          $s1, 0x3C($sp) */
	.word	0x8FB20040	/* lw          $s2, 0x40($sp) */
	.word	0x8FB30044	/* lw          $s3, 0x44($sp) */
	.word	0x8FB40048	/* lw          $s4, 0x48($sp) */
	.word	0x8FB5004C	/* lw          $s5, 0x4C($sp) */
	.word	0x8FB60050	/* lw          $s6, 0x50($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0058	/* addiu       $sp, $sp, 0x58 */
	.globl	func_80049F94
func_80049F94:
	.word	0x27BDFF40	/* addiu       $sp, $sp, -0xC0 */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x24425FA0	/* addiu       $v0, $v0, 0x5FA0 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x3C02800B	/* lui         $v0, 0x800B */
	.word	0x8C4260A4	/* lw          $v0, 0x60A4($v0) */
	.word	0xAFB00098	/* sw          $s0, 0x98($sp) */
	.word	0x3C10800B	/* lui         $s0, 0x800B */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x246354F0	/* addiu       $v1, $v1, 0x54F0 */
	.word	0x26105DA0	/* addiu       $s0, $s0, 0x5DA0 */
	.word	0xAFA40030	/* sw          $a0, 0x30($sp) */
	.word	0x24080001	/* addiu       $t0, $zero, 0x1 */
	.word	0x3C05800B	/* lui         $a1, 0x800B */
	.word	0x3C07800B	/* lui         $a3, 0x800B */
	.word	0x3842FF00	/* xori        $v0, $v0, 0xFF00 */
	.word	0x0002102B	/* sltu        $v0, $zero, $v0 */
	.word	0x24E75EA0	/* addiu       $a3, $a3, 0x5EA0 */
	.word	0x24A55CA0	/* addiu       $a1, $a1, 0x5CA0 */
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
	.word	0x0C010862	/* jal         func_80042188 */
	.word	0xAFA20038	/* sw          $v0, 0x38($sp) */
	.word	0x3C068007	/* lui         $a2, 0x8007 */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x24A556AC	/* addiu       $a1, $a1, 0x56AC */
	.word	0x24C656C4	/* addiu       $a2, $a2, 0x56C4 */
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
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C425438	/* lw          $v0, 0x5438($v0) */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x8C63543C	/* lw          $v1, 0x543C($v1) */
	.word	0xAC22AE28	/* sw          $v0, -0x51D8($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C845440	/* lw          $a0, 0x5440($a0) */
	.word	0xAC23AE2C	/* sw          $v1, -0x51D4($at) */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x0C010610	/* jal         func_80041840 */
	.word	0xAC24AE30	/* sw          $a0, -0x51D0($at) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4252F8	/* lw          $v0, 0x52F8($v0) */
	.word	0x8FA80090	/* lw          $t0, 0x90($sp) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE3C	/* lw          $v1, -0x51C4($v1) */
	.word	0x00021202	/* srl         $v0, $v0, 8 */
	.word	0x00481021	/* addu        $v0, $v0, $t0 */
	.word	0x3C018009	/* lui         $at, 0x8009 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC23AE3C	/* sw          $v1, -0x51C4($at) */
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
	.word	0x8D08AE34	/* lw          $t0, -0x51CC($t0) */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00029843	/* sra         $s3, $v0, 1 */
	.word	0x00000000	/* nop */
	.word	0x126000C5	/* beqz        $s3, . + 4 + (0xC5 << 2) */
	.word	0xAFA80060	/* sw          $t0, 0x60($sp) */
	.word	0x8FA80078	/* lw          $t0, 0x78($sp) */
	.word	0x3C058007	/* lui         $a1, 0x8007 */
	.word	0x00081140	/* sll         $v0, $t0, 5 */
	.word	0x00481023	/* subu        $v0, $v0, $t0 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00481021	/* addu        $v0, $v0, $t0 */
	.word	0x00021100	/* sll         $v0, $v0, 4 */
	.word	0x0053001A	/* div         $zero, $v0, $s3 */
	.word	0x24A556DC	/* addiu       $a1, $a1, 0x56DC */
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
	.word	0x3C118007	/* lui         $s1, 0x8007 */
	.word	0x8E3156F4	/* lw          $s1, 0x56F4($s1) */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00718821	/* addu        $s1, $v1, $s1 */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.word	0x02620018	/* mult        $s3, $v0 */
	.word	0x02202025	/* move        $a0, $s1 */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00084303	/* sra         $t0, $t0, 12 */
	.word	0x00000000	/* nop */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0xAFA80068	/* sw          $t0, 0x68($sp) */
	.word	0x02620018	/* mult        $s3, $v0 */
	.word	0x8FA80050	/* lw          $t0, 0x50($sp) */
	.word	0x00000000	/* nop */
	.word	0x01134021	/* addu        $t0, $t0, $s3 */
	.word	0xAFA80050	/* sw          $t0, 0x50($sp) */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00084303	/* sra         $t0, $t0, 12 */
	.word	0x00000000	/* nop */
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAFA80070	/* sw          $t0, 0x70($sp) */
	.word	0x3C058009	/* lui         $a1, 0x8009 */
	.word	0x8CA5AE2C	/* lw          $a1, -0x51D4($a1) */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x8C42AE30	/* lw          $v0, -0x51D0($v0) */
	.word	0x8C63AE28	/* lw          $v1, -0x51D8($v1) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x00052A00	/* sll         $a1, $a1, 8 */
	.word	0x8C8456F4	/* lw          $a0, 0x56F4($a0) */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00651825	/* or          $v1, $v1, $a1 */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
	.word	0x00629025	/* or          $s2, $v1, $v0 */
	.word	0x8FA80050	/* lw          $t0, 0x50($sp) */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x2510FEC0	/* addiu       $s0, $t0, -0x140 */
	.word	0x02020018	/* mult        $s0, $v0 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63549C	/* lw          $v1, 0x549C($v1) */
	.word	0x8C8456F4	/* lw          $a0, 0x56F4($a0) */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00081303	/* sra         $v0, $t0, 12 */
	.word	0x00000000	/* nop */
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0x0062F021	/* addu        $fp, $v1, $v0 */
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
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x01020018	/* mult        $t0, $v0 */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.word	0x0C0106F0	/* jal         func_80041BC0 */
	.word	0xAC22AE34	/* sw          $v0, -0x51CC($at) */
	.word	0x3C048009	/* lui         $a0, 0x8009 */
	.word	0x8C84AE2C	/* lw          $a0, -0x51D4($a0) */
	.word	0x3C028009	/* lui         $v0, 0x8009 */
	.word	0x3C038009	/* lui         $v1, 0x8009 */
	.word	0x8C63AE30	/* lw          $v1, -0x51D0($v1) */
	.word	0x8C42AE28	/* lw          $v0, -0x51D8($v0) */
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
	.word	0x0C016906	/* jal         func_8005A418 */
	.word	0xAE320014	/* sw          $s2, 0x14($s1) */
	.word	0x02620018	/* mult        $s3, $v0 */
	.word	0x02802025	/* move        $a0, $s4 */
	.word	0x00004012	/* mflo        $t0 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x0C0168BE	/* jal         func_8005A2F8 */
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
	.word	0x1440FEFE	/* bnez        $v0, . + 4 + (-0x102 << 2) */
	.word	0xAFA80040	/* sw          $t0, 0x40($sp) */
	.word	0x3C028007	/* lui         $v0, 0x8007 */
	.word	0x8C4256F4	/* lw          $v0, 0x56F4($v0) */
	.word	0x3C03800B	/* lui         $v1, 0x800B */
	.word	0x8C6360A4	/* lw          $v1, 0x60A4($v1) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x24420008	/* addiu       $v0, $v0, 0x8 */
	.word	0xAC2256F4	/* sw          $v0, 0x56F4($at) */
	.word	0x28632000	/* slti        $v1, $v1, 0x2000 */
	.word	0x10600003	/* beqz        $v1, . + 4 + (0x3 << 2) */
	.word	0x3C040002	/* lui         $a0, 0x2 */
	.word	0x08012960	/* j           func_8004A580 */
	.word	0x34848B28	/* ori         $a0, $a0, 0x8B28 */
	.word	0x34848B1C	/* ori         $a0, $a0, 0x8B1C */
	.globl	func_8004A580
func_8004A580:
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C635310	/* lw          $v1, 0x5310($v1) */
	.word	0x8FA80030	/* lw          $t0, 0x30($sp) */
	.word	0x00031180	/* sll         $v0, $v1, 6 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038007	/* lui         $v1, 0x8007 */
	.word	0x8C63530C	/* lw          $v1, 0x530C($v1) */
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
	.globl	func_8004A620
func_8004A620:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x0C01A120	/* jal         func_80068480 */
	.word	0x00000000	/* nop */
	.word	0x3C03B216	/* lui         $v1, 0xB216 */
	.word	0x346342C9	/* ori         $v1, $v1, 0x42C9 */
	.word	0x00430019	/* multu       $v0, $v1 */
	.word	0x3C048007	/* lui         $a0, 0x8007 */
	.word	0x8C8452F0	/* lw          $a0, 0x52F0($a0) */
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
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0x080129A0	/* j           func_8004A680 */
	.word	0xAC2252F0	/* sw          $v0, 0x52F0($at) */
	.word	0x3C018007	/* lui         $at, 0x8007 */
	.word	0xAC2552F0	/* sw          $a1, 0x52F0($at) */
	.globl	func_8004A680
func_8004A680:
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
#endif
