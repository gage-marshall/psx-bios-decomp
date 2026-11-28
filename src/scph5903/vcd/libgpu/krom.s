/*
 * scph5903/vcd/libgpu/krom: SCPH-5903's Video CD control module: the PsyQ SDK's libgpu/krom (1996 libgpu, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_krom_glyph_address
vcd_krom_glyph_address:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0x24827EC0	/* addiu       $v0, $a0, 0x7EC0 */
	.word	0x3042FFFF	/* andi        $v0, $v0, 0xFFFF */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x00808821	/* addu        $s1, $a0, $zero */
	.word	0x2C42037F	/* sltiu       $v0, $v0, 0x37F */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x08005AC0	/* j           func_80016B00 */
	.word	0x34048140	/* ori         $a0, $zero, 0x8140 */
	.word	0x24827AC0	/* addiu       $v0, $a0, 0x7AC0 */
	.word	0x3042FFFF	/* andi        $v0, $v0, 0xFFFF */
	.word	0x2C420257	/* sltiu       $v0, $v0, 0x257 */
	.word	0x10400005	/* beqz        $v0, . + 4 + (0x5 << 2) */
	.word	0x24827761	/* addiu       $v0, $a0, 0x7761 */
	.word	0x0C006218	/* jal         vcd_Krom2RawAdd */
	.word	0x34048140	/* ori         $a0, $zero, 0x8140 */
	.word	0x08005AC3	/* j           func_80016B0C */
	.word	0x2450E000	/* addiu       $s0, $v0, -0x2000 */
	.word	0x3042FFFF	/* andi        $v0, $v0, 0xFFFF */
	.word	0x2C420FD4	/* sltiu       $v0, $v0, 0xFD4 */
	.word	0x1040000D	/* beqz        $v0, . + 4 + (0xD << 2) */
	.word	0x3404889F	/* ori         $a0, $zero, 0x889F */
	.globl	func_80016B00
func_80016B00:
	.word	0x0C006218	/* jal         vcd_Krom2RawAdd */
	.word	0x00000000	/* nop */
	.word	0x00408021	/* addu        $s0, $v0, $zero */
	.globl	func_80016B0C
func_80016B0C:
	.word	0x0C005AD3	/* jal         vcd_krom_sjis_index */
	.word	0x3224FFFF	/* andi        $a0, $s1, 0xFFFF */
	.word	0x00401821	/* addu        $v1, $v0, $zero */
	.word	0x04600005	/* bltz        $v1, . + 4 + (0x5 << 2) */
	.word	0x00031100	/* sll         $v0, $v1, 4 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x08005ACE	/* j           func_80016B38 */
	.word	0x02021021	/* addu        $v0, $s0, $v0 */
	.word	0x0C006218	/* jal         vcd_Krom2RawAdd */
	.word	0x34048140	/* ori         $a0, $zero, 0x8140 */
	.globl	func_80016B38
func_80016B38:
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_krom_sjis_index
vcd_krom_sjis_index:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xA7A40018	/* sh          $a0, 0x18($sp) */
	.word	0x27A40018	/* addiu       $a0, $sp, 0x18 */
	.word	0x27A50010	/* addiu       $a1, $sp, 0x10 */
	.word	0xAFBF0020	/* sw          $ra, 0x20($sp) */
	.word	0x0C005FBC	/* jal         vcd_bcopy */
	.word	0x24060002	/* addiu       $a2, $zero, 0x2 */
	.word	0x93A40011	/* lbu         $a0, 0x11($sp) */
	.word	0x00000000	/* nop */
	.word	0x2483FF7F	/* addiu       $v1, $a0, -0x81 */
	.word	0x2C620007	/* sltiu       $v0, $v1, 0x7 */
	.word	0x10400114	/* beqz        $v0, . + 4 + (0x114 << 2) */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C228E90	/* lw          $v0, -0x7170($at) */
	.word	0x00000000	/* nop */
	.word	0x00400008	/* jr          $v0 */
	.word	0x00000000	/* nop */
	.word	0x93A30010	/* lbu         $v1, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x2462FFC0	/* addiu       $v0, $v1, -0x40 */
	.word	0x2C42003F	/* sltiu       $v0, $v0, 0x3F */
	.word	0x1440001F	/* bnez        $v0, . + 4 + (0x1F << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x2462FF80	/* addiu       $v0, $v1, -0x80 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C42002D	/* sltiu       $v0, $v0, 0x2D */
	.word	0x1440001A	/* bnez        $v0, . + 4 + (0x1A << 2) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x24620048	/* addiu       $v0, $v1, 0x48 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C420008	/* sltiu       $v0, $v0, 0x8 */
	.word	0x14400015	/* bnez        $v0, . + 4 + (0x15 << 2) */
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0x24620038	/* addiu       $v0, $v1, 0x38 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C420007	/* sltiu       $v0, $v0, 0x7 */
	.word	0x14400010	/* bnez        $v0, . + 4 + (0x10 << 2) */
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.word	0x24620026	/* addiu       $v0, $v1, 0x26 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C42000F	/* sltiu       $v0, $v0, 0xF */
	.word	0x1440000B	/* bnez        $v0, . + 4 + (0xB << 2) */
	.word	0x24020004	/* addiu       $v0, $zero, 0x4 */
	.word	0x24620010	/* addiu       $v0, $v1, 0x10 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C420008	/* sltiu       $v0, $v0, 0x8 */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x24020005	/* addiu       $v0, $zero, 0x5 */
	.word	0x93A30010	/* lbu         $v1, 0x10($sp) */
	.word	0x240200FC	/* addiu       $v0, $zero, 0xFC */
	.word	0x1462011A	/* bne         $v1, $v0, . + 4 + (0x11A << 2) */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x24020006	/* addiu       $v0, $zero, 0x6 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x9422A512	/* lhu         $v0, -0x5AEE($at) */
	.word	0x9484A510	/* lhu         $a0, -0x5AF0($a0) */
	.word	0x97A30018	/* lhu         $v1, 0x18($sp) */
	.word	0x00000000	/* nop */
	.word	0x08005C21	/* j           func_80017084 */
	.word	0x00641823	/* subu        $v1, $v1, $a0 */
	.word	0x93A30010	/* lbu         $v1, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x2462FFB1	/* addiu       $v0, $v1, -0x4F */
	.word	0x2C42000A	/* sltiu       $v0, $v0, 0xA */
	.word	0x1440000F	/* bnez        $v0, . + 4 + (0xF << 2) */
	.word	0x24020007	/* addiu       $v0, $zero, 0x7 */
	.word	0x2462FFA0	/* addiu       $v0, $v1, -0x60 */
	.word	0x2C42001A	/* sltiu       $v0, $v0, 0x1A */
	.word	0x1440000B	/* bnez        $v0, . + 4 + (0xB << 2) */
	.word	0x24020008	/* addiu       $v0, $zero, 0x8 */
	.word	0x2462007F	/* addiu       $v0, $v1, 0x7F */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C42001A	/* sltiu       $v0, $v0, 0x1A */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x24020009	/* addiu       $v0, $zero, 0x9 */
	.word	0x24620061	/* addiu       $v0, $v1, 0x61 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C420053	/* sltiu       $v0, $v0, 0x53 */
	.word	0x104000E9	/* beqz        $v0, . + 4 + (0xE9 << 2) */
	.word	0x2402000A	/* addiu       $v0, $zero, 0xA */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x9422A512	/* lhu         $v0, -0x5AEE($at) */
	.word	0x9484A510	/* lhu         $a0, -0x5AF0($a0) */
	.word	0x97A30018	/* lhu         $v1, 0x18($sp) */
	.word	0x00000000	/* nop */
	.word	0x08005C21	/* j           func_80017084 */
	.word	0x00641823	/* subu        $v1, $v1, $a0 */
	.word	0x93A30010	/* lbu         $v1, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x2462FFC0	/* addiu       $v0, $v1, -0x40 */
	.word	0x2C42003F	/* sltiu       $v0, $v0, 0x3F */
	.word	0x14400010	/* bnez        $v0, . + 4 + (0x10 << 2) */
	.word	0x2402000B	/* addiu       $v0, $zero, 0xB */
	.word	0x2462FF80	/* addiu       $v0, $v1, -0x80 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C420017	/* sltiu       $v0, $v0, 0x17 */
	.word	0x1440000B	/* bnez        $v0, . + 4 + (0xB << 2) */
	.word	0x2402000C	/* addiu       $v0, $zero, 0xC */
	.word	0x24620061	/* addiu       $v0, $v1, 0x61 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C420018	/* sltiu       $v0, $v0, 0x18 */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x2402000D	/* addiu       $v0, $zero, 0xD */
	.word	0x24620041	/* addiu       $v0, $v1, 0x41 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C420018	/* sltiu       $v0, $v0, 0x18 */
	.word	0x104000C8	/* beqz        $v0, . + 4 + (0xC8 << 2) */
	.word	0x2402000E	/* addiu       $v0, $zero, 0xE */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x9422A512	/* lhu         $v0, -0x5AEE($at) */
	.word	0x9484A510	/* lhu         $a0, -0x5AF0($a0) */
	.word	0x97A30018	/* lhu         $v1, 0x18($sp) */
	.word	0x00000000	/* nop */
	.word	0x08005C21	/* j           func_80017084 */
	.word	0x00641823	/* subu        $v1, $v1, $a0 */
	.word	0x93A30010	/* lbu         $v1, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x2462FFC0	/* addiu       $v0, $v1, -0x40 */
	.word	0x2C420021	/* sltiu       $v0, $v0, 0x21 */
	.word	0x1440000F	/* bnez        $v0, . + 4 + (0xF << 2) */
	.word	0x2402000F	/* addiu       $v0, $zero, 0xF */
	.word	0x2462FF90	/* addiu       $v0, $v1, -0x70 */
	.word	0x2C42000F	/* sltiu       $v0, $v0, 0xF */
	.word	0x1440000B	/* bnez        $v0, . + 4 + (0xB << 2) */
	.word	0x24020010	/* addiu       $v0, $zero, 0x10 */
	.word	0x2462FF80	/* addiu       $v0, $v1, -0x80 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C420012	/* sltiu       $v0, $v0, 0x12 */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x24020011	/* addiu       $v0, $zero, 0x11 */
	.word	0x24620061	/* addiu       $v0, $v1, 0x61 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C420020	/* sltiu       $v0, $v0, 0x20 */
	.word	0x104000A8	/* beqz        $v0, . + 4 + (0xA8 << 2) */
	.word	0x24020012	/* addiu       $v0, $zero, 0x12 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x9422A512	/* lhu         $v0, -0x5AEE($at) */
	.word	0x9484A510	/* lhu         $a0, -0x5AF0($a0) */
	.word	0x97A30018	/* lhu         $v1, 0x18($sp) */
	.word	0x00000000	/* nop */
	.word	0x08005C21	/* j           func_80017084 */
	.word	0x00641823	/* subu        $v1, $v1, $a0 */
	.word	0x93A30010	/* lbu         $v1, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x2462FFC0	/* addiu       $v0, $v1, -0x40 */
	.word	0x2C420005	/* sltiu       $v0, $v0, 0x5 */
	.word	0x1440001C	/* bnez        $v0, . + 4 + (0x1C << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x93A40010	/* lbu         $a0, 0x10($sp) */
	.word	0x24020046	/* addiu       $v0, $zero, 0x46 */
	.word	0x14820003	/* bne         $a0, $v0, . + 4 + (0x3 << 2) */
	.word	0x2462FFB8	/* addiu       $v0, $v1, -0x48 */
	.word	0x08005B98	/* j           func_80016E60 */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400013	/* bnez        $v0, . + 4 + (0x13 << 2) */
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0x2402004B	/* addiu       $v0, $zero, 0x4B */
	.word	0x14820003	/* bne         $a0, $v0, . + 4 + (0x3 << 2) */
	.word	0x2462FFB0	/* addiu       $v0, $v1, -0x50 */
	.word	0x08005B98	/* j           func_80016E60 */
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.word	0x2C42000C	/* sltiu       $v0, $v0, 0xC */
	.word	0x1440000B	/* bnez        $v0, . + 4 + (0xB << 2) */
	.word	0x24020004	/* addiu       $v0, $zero, 0x4 */
	.word	0x24620060	/* addiu       $v0, $v1, 0x60 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C42000D	/* sltiu       $v0, $v0, 0xD */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x24020005	/* addiu       $v0, $zero, 0x5 */
	.word	0x24620050	/* addiu       $v0, $v1, 0x50 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C42000D	/* sltiu       $v0, $v0, 0xD */
	.word	0x1040007B	/* beqz        $v0, . + 4 + (0x7B << 2) */
	.word	0x24020006	/* addiu       $v0, $zero, 0x6 */
	.globl	func_80016E60
func_80016E60:
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x9422A5DE	/* lhu         $v0, -0x5A22($at) */
	.word	0x9484A5DC	/* lhu         $a0, -0x5A24($a0) */
	.word	0x97A30018	/* lhu         $v1, 0x18($sp) */
	.word	0x00000000	/* nop */
	.word	0x08005C21	/* j           func_80017084 */
	.word	0x00641823	/* subu        $v1, $v1, $a0 */
	.word	0x93A30010	/* lbu         $v1, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x2462FFC0	/* addiu       $v0, $v1, -0x40 */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400024	/* bnez        $v0, . + 4 + (0x24 << 2) */
	.word	0x24020007	/* addiu       $v0, $zero, 0x7 */
	.word	0x93A40010	/* lbu         $a0, 0x10($sp) */
	.word	0x24020043	/* addiu       $v0, $zero, 0x43 */
	.word	0x14820003	/* bne         $a0, $v0, . + 4 + (0x3 << 2) */
	.word	0x24020045	/* addiu       $v0, $zero, 0x45 */
	.word	0x08005BCD	/* j           func_80016F34 */
	.word	0x24020008	/* addiu       $v0, $zero, 0x8 */
	.word	0x14820003	/* bne         $a0, $v0, . + 4 + (0x3 << 2) */
	.word	0x2462FFB9	/* addiu       $v0, $v1, -0x47 */
	.word	0x08005BCD	/* j           func_80016F34 */
	.word	0x24020009	/* addiu       $v0, $zero, 0x9 */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400017	/* bnez        $v0, . + 4 + (0x17 << 2) */
	.word	0x2402000A	/* addiu       $v0, $zero, 0xA */
	.word	0x2462FFB6	/* addiu       $v0, $v1, -0x4A */
	.word	0x2C420003	/* sltiu       $v0, $v0, 0x3 */
	.word	0x14400013	/* bnez        $v0, . + 4 + (0x13 << 2) */
	.word	0x2402000B	/* addiu       $v0, $zero, 0xB */
	.word	0x2462FFB2	/* addiu       $v0, $v1, -0x4E */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x1440000F	/* bnez        $v0, . + 4 + (0xF << 2) */
	.word	0x2402000C	/* addiu       $v0, $zero, 0xC */
	.word	0x2462FFA0	/* addiu       $v0, $v1, -0x60 */
	.word	0x2C420010	/* sltiu       $v0, $v0, 0x10 */
	.word	0x1440000B	/* bnez        $v0, . + 4 + (0xB << 2) */
	.word	0x2402000D	/* addiu       $v0, $zero, 0xD */
	.word	0x24620061	/* addiu       $v0, $v1, 0x61 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C420018	/* sltiu       $v0, $v0, 0x18 */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x2402000E	/* addiu       $v0, $zero, 0xE */
	.word	0x24620048	/* addiu       $v0, $v1, 0x48 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C42003E	/* sltiu       $v0, $v0, 0x3E */
	.word	0x10400046	/* beqz        $v0, . + 4 + (0x46 << 2) */
	.word	0x2402000F	/* addiu       $v0, $zero, 0xF */
	.globl	func_80016F34
func_80016F34:
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x9422A5DE	/* lhu         $v0, -0x5A22($at) */
	.word	0x9484A5DC	/* lhu         $a0, -0x5A24($a0) */
	.word	0x97A30018	/* lhu         $v1, 0x18($sp) */
	.word	0x00000000	/* nop */
	.word	0x08005C21	/* j           func_80017084 */
	.word	0x00641823	/* subu        $v1, $v1, $a0 */
	.word	0x93A30010	/* lbu         $v1, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x2462FFC0	/* addiu       $v0, $v1, -0x40 */
	.word	0x2C42001B	/* sltiu       $v0, $v0, 0x1B */
	.word	0x14400009	/* bnez        $v0, . + 4 + (0x9 << 2) */
	.word	0x24020010	/* addiu       $v0, $zero, 0x10 */
	.word	0x2462FFA4	/* addiu       $v0, $v1, -0x5C */
	.word	0x2C420007	/* sltiu       $v0, $v0, 0x7 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x24020011	/* addiu       $v0, $zero, 0x11 */
	.word	0x2462FF9C	/* addiu       $v0, $v1, -0x64 */
	.word	0x2C420033	/* sltiu       $v0, $v0, 0x33 */
	.word	0x1040002C	/* beqz        $v0, . + 4 + (0x2C << 2) */
	.word	0x24020012	/* addiu       $v0, $zero, 0x12 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x9422A5DE	/* lhu         $v0, -0x5A22($at) */
	.word	0x9484A5DC	/* lhu         $a0, -0x5A24($a0) */
	.word	0x97A30018	/* lhu         $v1, 0x18($sp) */
	.word	0x00000000	/* nop */
	.word	0x08005C21	/* j           func_80017084 */
	.word	0x00641823	/* subu        $v1, $v1, $a0 */
	.word	0x2C820099	/* sltiu       $v0, $a0, 0x99 */
	.word	0x1040001D	/* beqz        $v0, . + 4 + (0x1D << 2) */
	.word	0x24020098	/* addiu       $v0, $zero, 0x98 */
	.word	0x14820006	/* bne         $a0, $v0, . + 4 + (0x6 << 2) */
	.word	0x2C820088	/* sltiu       $v0, $a0, 0x88 */
	.word	0x93A20010	/* lbu         $v0, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x2C420073	/* sltiu       $v0, $v0, 0x73 */
	.word	0x10400016	/* beqz        $v0, . + 4 + (0x16 << 2) */
	.word	0x2C820088	/* sltiu       $v0, $a0, 0x88 */
	.word	0x14400024	/* bnez        $v0, . + 4 + (0x24 << 2) */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x24020088	/* addiu       $v0, $zero, 0x88 */
	.word	0x14820006	/* bne         $a0, $v0, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x93A20010	/* lbu         $v0, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x2C42009F	/* sltiu       $v0, $v0, 0x9F */
	.word	0x1440001C	/* bnez        $v0, . + 4 + (0x1C << 2) */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x93A20010	/* lbu         $v0, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x2442FFC0	/* addiu       $v0, $v0, -0x40 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C4200BD	/* sltiu       $v0, $v0, 0xBD */
	.word	0x10400005	/* beqz        $v0, . + 4 + (0x5 << 2) */
	.word	0x2402007F	/* addiu       $v0, $zero, 0x7F */
	.word	0x93A30010	/* lbu         $v1, 0x10($sp) */
	.word	0x00000000	/* nop */
	.word	0x14620003	/* bne         $v1, $v0, . + 4 + (0x3 << 2) */
	.word	0x2482FF78	/* addiu       $v0, $a0, -0x88 */
	.word	0x08005C22	/* j           func_80017088 */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x2C63007F	/* sltiu       $v1, $v1, 0x7F */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x9484A55C	/* lhu         $a0, -0x5AA4($a0) */
	.word	0x97A30018	/* lhu         $v1, 0x18($sp) */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x9422A55E	/* lhu         $v0, -0x5AA2($at) */
	.word	0x00641823	/* subu        $v1, $v1, $a0 */
	.globl	func_80017084
func_80017084:
	.word	0x00621021	/* addu        $v0, $v1, $v0 */
	.globl	func_80017088
func_80017088:
	.word	0x8FBF0020	/* lw          $ra, 0x20($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_krom_hankaku_to_sjis
vcd_krom_hankaku_to_sjis:
	.word	0x2482FFE0	/* addiu       $v0, $a0, -0x20 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x2C420010	/* sltiu       $v0, $v0, 0x10 */
	.word	0x00001821	/* addu        $v1, $zero, $zero */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x00802821	/* addu        $a1, $a0, $zero */
	.word	0x08005C59	/* j           func_80017164 */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0x2482FFD0	/* addiu       $v0, $a0, -0x30 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C42000A	/* sltiu       $v0, $v0, 0xA */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x2482FFC6	/* addiu       $v0, $a0, -0x3A */
	.word	0x08005C59	/* j           func_80017164 */
	.word	0x00003021	/* addu        $a2, $zero, $zero */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C420007	/* sltiu       $v0, $v0, 0x7 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x2482FFBF	/* addiu       $v0, $a0, -0x41 */
	.word	0x08005C59	/* j           func_80017164 */
	.word	0x2403000B	/* addiu       $v1, $zero, 0xB */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C42001A	/* sltiu       $v0, $v0, 0x1A */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x2482FFA5	/* addiu       $v0, $a0, -0x5B */
	.word	0x08005C59	/* j           func_80017164 */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C420006	/* sltiu       $v0, $v0, 0x6 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x2482FF9F	/* addiu       $v0, $a0, -0x61 */
	.word	0x08005C59	/* j           func_80017164 */
	.word	0x24030025	/* addiu       $v1, $zero, 0x25 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C42001A	/* sltiu       $v0, $v0, 0x1A */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x2482FF85	/* addiu       $v0, $a0, -0x7B */
	.word	0x08005C59	/* j           func_80017164 */
	.word	0x24060002	/* addiu       $a2, $zero, 0x2 */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C420004	/* sltiu       $v0, $v0, 0x4 */
	.word	0x14400007	/* bnez        $v0, . + 4 + (0x7 << 2) */
	.word	0x2403003F	/* addiu       $v1, $zero, 0x3F */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x24848EAC	/* addiu       $a0, $a0, -0x7154 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x30A500FF	/* andi        $a1, $a1, 0xFF */
	.word	0x08005C6F	/* j           func_800171BC */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.globl	func_80017164
func_80017164:
	.word	0x306300FF	/* andi        $v1, $v1, 0xFF */
	.word	0x10600009	/* beqz        $v1, . + 4 + (0x9 << 2) */
	.word	0x30A200FF	/* andi        $v0, $a1, 0xFF */
	.word	0x2463001F	/* addiu       $v1, $v1, 0x1F */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x9422A634	/* lhu         $v0, -0x59CC($at) */
	.word	0x08005C6F	/* j           func_800171BC */
	.word	0x00000000	/* nop */
	.word	0x30C300FF	/* andi        $v1, $a2, 0xFF */
	.word	0x00031880	/* sll         $v1, $v1, 2 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x9442A628	/* lhu         $v0, -0x59D8($v0) */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x9423A62A	/* lhu         $v1, -0x59D6($at) */
	.word	0x30A400FF	/* andi        $a0, $a1, 0xFF */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.globl	func_800171BC
func_800171BC:
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
