/*
 * scph5903/vcd/libgpu/kanjifnt: SCPH-5903's Video CD control module: the PsyQ SDK's libgpu/kanjifnt (1996 libgpu, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_kfnt_get_glyph
vcd_kfnt_get_glyph:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x90820000	/* lbu         $v0, 0x0($a0) */
	.word	0x00000000	/* nop */
	.word	0x2442007F	/* addiu       $v0, $v0, 0x7F */
	.word	0x304200FF	/* andi        $v0, $v0, 0xFF */
	.word	0x2C420018	/* sltiu       $v0, $v0, 0x18 */
	.word	0x1440000A	/* bnez        $v0, . + 4 + (0xA << 2) */
	.word	0x00000000	/* nop */
	.word	0x90840000	/* lbu         $a0, 0x0($a0) */
	.word	0x0C005C26	/* jal         vcd_krom_hankaku_to_sjis */
	.word	0x00000000	/* nop */
	.word	0x00408021	/* addu        $s0, $v0, $zero */
	.word	0x3202FFFF	/* andi        $v0, $s0, 0xFFFF */
	.word	0x14400008	/* bnez        $v0, . + 4 + (0x8 << 2) */
	.word	0x26027EC0	/* addiu       $v0, $s0, 0x7EC0 */
	.word	0x0800574F	/* j           func_80015D3C */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x90820000	/* lbu         $v0, 0x0($a0) */
	.word	0x90830001	/* lbu         $v1, 0x1($a0) */
	.word	0x00021200	/* sll         $v0, $v0, 8 */
	.word	0x00628025	/* or          $s0, $v1, $v0 */
	.word	0x26027EC0	/* addiu       $v0, $s0, 0x7EC0 */
	.word	0x3042FFFF	/* andi        $v0, $v0, 0xFFFF */
	.word	0x2C42037F	/* sltiu       $v0, $v0, 0x37F */
	.word	0x1440000C	/* bnez        $v0, . + 4 + (0xC << 2) */
	.word	0x34048140	/* ori         $a0, $zero, 0x8140 */
	.word	0x26027761	/* addiu       $v0, $s0, 0x7761 */
	.word	0x3042FFFF	/* andi        $v0, $v0, 0xFFFF */
	.word	0x2C420FD4	/* sltiu       $v0, $v0, 0xFD4 */
	.word	0x14400007	/* bnez        $v0, . + 4 + (0x7 << 2) */
	.word	0x3404889F	/* ori         $a0, $zero, 0x889F */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x24848DD0	/* addiu       $a0, $a0, -0x7230 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x3205FFFF	/* andi        $a1, $s0, 0xFFFF */
	.word	0x0800574F	/* j           func_80015D3C */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x0C006218	/* jal         vcd_Krom2RawAdd */
	.word	0x00000000	/* nop */
	.word	0x00408821	/* addu        $s1, $v0, $zero */
	.word	0x0C005AD3	/* jal         vcd_krom_sjis_index */
	.word	0x3204FFFF	/* andi        $a0, $s0, 0xFFFF */
	.word	0x00022100	/* sll         $a0, $v0, 4 */
	.word	0x00822023	/* subu        $a0, $a0, $v0 */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x8CA5A4D8	/* lw          $a1, -0x5B28($a1) */
	.word	0x00042040	/* sll         $a0, $a0, 1 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442AB80	/* addiu       $v0, $v0, -0x5480 */
	.word	0x02242021	/* addu        $a0, $s1, $a0 */
	.word	0x2406001E	/* addiu       $a2, $zero, 0x1E */
	.word	0x00052940	/* sll         $a1, $a1, 5 */
	.word	0x0C005FBC	/* jal         vcd_bcopy */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4D8	/* lw          $v1, -0x5B28($v1) */
	.word	0x00000000	/* nop */
	.word	0x00601021	/* addu        $v0, $v1, $zero */
	.word	0x04610002	/* bgez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00032900	/* sll         $a1, $v1, 4 */
	.word	0x2462000F	/* addiu       $v0, $v1, 0xF */
	.word	0x00021103	/* sra         $v0, $v0, 4 */
	.word	0x00022100	/* sll         $a0, $v0, 4 */
	.word	0x00641023	/* subu        $v0, $v1, $a0 */
	.word	0x3C018003	/* lui         $at, 0x8003 */
	.word	0x00250821	/* addu        $at, $at, $a1 */
	.word	0x00021100	/* sll         $v0, $v0, 4 */
	.word	0xAC2287B8	/* sw          $v0, -0x7848($at) */
	.word	0x3C018003	/* lui         $at, 0x8003 */
	.word	0x00250821	/* addu        $at, $at, $a1 */
	.word	0xAC2487BC	/* sw          $a0, -0x7844($at) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.globl	func_80015D3C
func_80015D3C:
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_kfnt_load_glyphs
vcd_kfnt_load_glyphs:
	.word	0x3C080001	/* lui         $t0, 0x1 */
	.word	0x35080038	/* ori         $t0, $t0, 0x38 */
	.word	0x03A8E823	/* subu        $sp, $sp, $t0 */
	.word	0x011D4821	/* addu        $t1, $t0, $sp */
	.word	0xAD32FFF8	/* sw          $s2, -0x8($t1) */
	.word	0xAD3FFFFC	/* sw          $ra, -0x4($t1) */
	.word	0xAD31FFF4	/* sw          $s1, -0xC($t1) */
	.word	0xAD30FFF0	/* sw          $s0, -0x10($t1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4D8	/* lw          $v1, -0x5B28($v1) */
	.word	0x00809021	/* addu        $s2, $a0, $zero */
	.word	0x28620010	/* slti        $v0, $v1, 0x10 */
	.word	0x10400009	/* beqz        $v0, . + 4 + (0x9 << 2) */
	.word	0x00A08821	/* addu        $s1, $a1, $zero */
	.word	0x04610002	/* bgez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00601021	/* addu        $v0, $v1, $zero */
	.word	0x2462000F	/* addiu       $v0, $v1, 0xF */
	.word	0x00021103	/* sra         $v0, $v0, 4 */
	.word	0x00021100	/* sll         $v0, $v0, 4 */
	.word	0x00621023	/* subu        $v0, $v1, $v0 */
	.word	0x0800576B	/* j           func_80015DAC */
	.word	0x244C0001	/* addiu       $t4, $v0, 0x1 */
	.word	0x240C0010	/* addiu       $t4, $zero, 0x10 */
	.globl	func_80015DAC
func_80015DAC:
	.word	0x3C188002	/* lui         $t8, 0x8002 */
	.word	0x3C108002	/* lui         $s0, 0x8002 */
	.word	0x8F18A4D8	/* lw          $t8, -0x5B28($t8) */
	.word	0x2610AB80	/* addiu       $s0, $s0, -0x5480 */
	.word	0x00005821	/* addu        $t3, $zero, $zero */
	.word	0x0000C821	/* addu        $t9, $zero, $zero */
	.word	0x27A70020	/* addiu       $a3, $sp, 0x20 */
	.word	0x00007821	/* addu        $t7, $zero, $zero */
	.globl	func_80015DCC
func_80015DCC:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4D8	/* lw          $v0, -0x5B28($v0) */
	.word	0x00000000	/* nop */
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2442000F	/* addiu       $v0, $v0, 0xF */
	.word	0x00021103	/* sra         $v0, $v0, 4 */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0x0322102A	/* slt         $v0, $t9, $v0 */
	.word	0x10400051	/* beqz        $v0, . + 4 + (0x51 << 2) */
	.word	0x00004821	/* addu        $t1, $zero, $zero */
	.word	0x01E07021	/* addu        $t6, $t7, $zero */
	.word	0x19800046	/* blez        $t4, . + 4 + (0x46 << 2) */
	.word	0x00004021	/* addu        $t0, $zero, $zero */
	.word	0x000B1040	/* sll         $v0, $t3, 1 */
	.word	0x00473021	/* addu        $a2, $v0, $a3 */
	.word	0x00096840	/* sll         $t5, $t1, 1 */
	.word	0x01C85021	/* addu        $t2, $t6, $t0 */
	.word	0x0158102A	/* slt         $v0, $t2, $t8 */
	.word	0x1040003B	/* beqz        $v0, . + 4 + (0x3B << 2) */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0x000A2940	/* sll         $a1, $t2, 5 */
	.word	0x00B02821	/* addu        $a1, $a1, $s0 */
	.word	0x01A52821	/* addu        $a1, $t5, $a1 */
	.word	0x94A40000	/* lhu         $a0, 0x0($a1) */
	.word	0x00000000	/* nop */
	.word	0x000419C2	/* srl         $v1, $a0, 7 */
	.word	0x00041082	/* srl         $v0, $a0, 2 */
	.word	0x30420010	/* andi        $v0, $v0, 0x10 */
	.word	0x30630001	/* andi        $v1, $v1, 0x1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x000410C0	/* sll         $v0, $a0, 3 */
	.word	0x30420100	/* andi        $v0, $v0, 0x100 */
	.word	0x00042200	/* sll         $a0, $a0, 8 */
	.word	0x30841000	/* andi        $a0, $a0, 0x1000 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0xA4C30000	/* sh          $v1, 0x0($a2) */
	.word	0x94A30000	/* lhu         $v1, 0x0($a1) */
	.word	0x00000000	/* nop */
	.word	0x000320C2	/* srl         $a0, $v1, 3 */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x30420010	/* andi        $v0, $v0, 0x10 */
	.word	0x30840001	/* andi        $a0, $a0, 0x1 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x94A20000	/* lhu         $v0, 0x0($a1) */
	.word	0x000319C0	/* sll         $v1, $v1, 7 */
	.word	0x30630100	/* andi        $v1, $v1, 0x100 */
	.word	0x30420001	/* andi        $v0, $v0, 0x1 */
	.word	0x00021300	/* sll         $v0, $v0, 12 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0xA4C40002	/* sh          $a0, 0x2($a2) */
	.word	0x94A40000	/* lhu         $a0, 0x0($a1) */
	.word	0x00000000	/* nop */
	.word	0x00041282	/* srl         $v0, $a0, 10 */
	.word	0x30420010	/* andi        $v0, $v0, 0x10 */
	.word	0x00041BC2	/* srl         $v1, $a0, 15 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x00041142	/* srl         $v0, $a0, 5 */
	.word	0x30420100	/* andi        $v0, $v0, 0x100 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x30841000	/* andi        $a0, $a0, 0x1000 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0xA4C30004	/* sh          $v1, 0x4($a2) */
	.word	0x94A40000	/* lhu         $a0, 0x0($a1) */
	.word	0x00000000	/* nop */
	.word	0x00041AC2	/* srl         $v1, $a0, 11 */
	.word	0x00041182	/* srl         $v0, $a0, 6 */
	.word	0x30420010	/* andi        $v0, $v0, 0x10 */
	.word	0x30630001	/* andi        $v1, $v1, 0x1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x00041042	/* srl         $v0, $a0, 1 */
	.word	0x30420100	/* andi        $v0, $v0, 0x100 */
	.word	0x00042100	/* sll         $a0, $a0, 4 */
	.word	0x30841000	/* andi        $a0, $a0, 0x1000 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0xA4C30006	/* sh          $v1, 0x6($a2) */
	.word	0x24C60008	/* addiu       $a2, $a2, 0x8 */
	.word	0x010C102A	/* slt         $v0, $t0, $t4 */
	.word	0x1440FFBF	/* bnez        $v0, . + 4 + (-0x41 << 2) */
	.word	0x256B0004	/* addiu       $t3, $t3, 0x4 */
	.word	0x25290001	/* addiu       $t1, $t1, 0x1 */
	.word	0x29220010	/* slti        $v0, $t1, 0x10 */
	.word	0x1440FFB6	/* bnez        $v0, . + 4 + (-0x4A << 2) */
	.word	0x0158102A	/* slt         $v0, $t2, $t8 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x01EC7821	/* addu        $t7, $t7, $t4 */
	.word	0x08005773	/* j           func_80015DCC */
	.word	0x27390001	/* addiu       $t9, $t9, 0x1 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4D8	/* lw          $v1, -0x5B28($v1) */
	.word	0x000C1100	/* sll         $v0, $t4, 4 */
	.word	0xAFB10010	/* sw          $s1, 0x10($sp) */
	.word	0x04610002	/* bgez        $v1, . + 4 + (0x2 << 2) */
	.word	0xAFA20014	/* sw          $v0, 0x14($sp) */
	.word	0x2463000F	/* addiu       $v1, $v1, 0xF */
	.word	0x00031103	/* sra         $v0, $v1, 4 */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0x00021100	/* sll         $v0, $v0, 4 */
	.word	0x27A40020	/* addiu       $a0, $sp, 0x20 */
	.word	0x00002821	/* addu        $a1, $zero, $zero */
	.word	0x00003021	/* addu        $a2, $zero, $zero */
	.word	0x02403821	/* addu        $a3, $s2, $zero */
	.word	0x0C005C74	/* jal         vcd_LoadTPage */
	.word	0xAFA20018	/* sw          $v0, 0x18($sp) */
	.word	0x3C080001	/* lui         $t0, 0x1 */
	.word	0x35080038	/* ori         $t0, $t0, 0x38 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xA422CB80	/* sh          $v0, -0x3480($at) */
	.word	0x011D4821	/* addu        $t1, $t0, $sp */
	.word	0x8D3FFFFC	/* lw          $ra, -0x4($t1) */
	.word	0x8D32FFF8	/* lw          $s2, -0x8($t1) */
	.word	0x8D31FFF4	/* lw          $s1, -0xC($t1) */
	.word	0x8D30FFF0	/* lw          $s0, -0x10($t1) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x03A8E821	/* addu        $sp, $sp, $t0 */
	.globl	vcd_KanjiFntOpen
vcd_KanjiFntOpen:
	.word	0x27BDFFC0	/* addiu       $sp, $sp, -0x40 */
	.word	0xAFB5002C	/* sw          $s5, 0x2C($sp) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0xAFB60030	/* sw          $s6, 0x30($sp) */
	.word	0xAFB40028	/* sw          $s4, 0x28($sp) */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0x0080A821	/* addu        $s5, $a0, $zero */
	.word	0xAFB70034	/* sw          $s7, 0x34($sp) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x00A0B021	/* addu        $s6, $a1, $zero */
	.word	0xAFBE0038	/* sw          $fp, 0x38($sp) */
	.word	0x8FB30064	/* lw          $s3, 0x64($sp) */
	.word	0x8FB40060	/* lw          $s4, 0x60($sp) */
	.word	0x8FB1005C	/* lw          $s1, 0x5C($sp) */
	.word	0x8FB00058	/* lw          $s0, 0x58($sp) */
	.word	0x00E0F021	/* addu        $fp, $a3, $zero */
	.word	0x24052000	/* addiu       $a1, $zero, 0x2000 */
	.word	0x2484AB80	/* addiu       $a0, $a0, -0x5480 */
	.word	0x00C0B821	/* addu        $s7, $a2, $zero */
	.word	0xAFBF003C	/* sw          $ra, 0x3C($sp) */
	.word	0x0C005F68	/* jal         vcd_bzero */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4D0	/* lw          $v0, -0x5B30($v0) */
	.word	0x3C128003	/* lui         $s2, 0x8003 */
	.word	0x00022040	/* sll         $a0, $v0, 1 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x00042080	/* sll         $a0, $a0, 2 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x00042080	/* sll         $a0, $a0, 2 */
	.word	0x265297B0	/* addiu       $s2, $s2, -0x6850 */
	.word	0x00002821	/* addu        $a1, $zero, $zero */
	.word	0x24060034	/* addiu       $a2, $zero, 0x34 */
	.word	0x0C005FCC	/* jal         vcd_memset */
	.word	0x00922021	/* addu        $a0, $a0, $s2 */
	.word	0x0C004D23	/* jal         vcd_DrawSync */
	.word	0x00002021	/* addu        $a0, $zero, $zero */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x2484A4DC	/* addiu       $a0, $a0, -0x5B24 */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x0C005CC7	/* jal         vcd_LoadClut2 */
	.word	0x02203021	/* addu        $a2, $s1, $zero */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4D0	/* lw          $v1, -0x5B30($v1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xA4226F88	/* sh          $v0, 0x6F88($at) */
	.word	0x28620004	/* slti        $v0, $v1, 0x4 */
	.word	0x1040000C	/* beqz        $v0, . + 4 + (0xC << 2) */
	.word	0x00000000	/* nop */
	.word	0x14600003	/* bnez        $v1, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A4FC	/* sw          $zero, -0x5B04($at) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4FC	/* lw          $v0, -0x5B04($v0) */
	.word	0x00000000	/* nop */
	.word	0x02621021	/* addu        $v0, $s3, $v0 */
	.word	0x28420400	/* slti        $v0, $v0, 0x400 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0800589F	/* j           func_8001627C */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x12800026	/* beqz        $s4, . + 4 + (0x26 << 2) */
	.word	0x00008821	/* addu        $s1, $zero, $zero */
	.word	0x00032040	/* sll         $a0, $v1, 1 */
	.word	0x00832021	/* addu        $a0, $a0, $v1 */
	.word	0x00042080	/* sll         $a0, $a0, 2 */
	.word	0x00832021	/* addu        $a0, $a0, $v1 */
	.word	0x00042080	/* sll         $a0, $a0, 2 */
	.word	0x0C005E35	/* jal         vcd_SetTile */
	.word	0x00922021	/* addu        $a0, $a0, $s2 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4D0	/* lw          $v1, -0x5B30($v1) */
	.word	0x00000000	/* nop */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00521021	/* addu        $v0, $v0, $s2 */
	.word	0xA0400004	/* sb          $zero, 0x4($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4D0	/* lw          $v1, -0x5B30($v1) */
	.word	0x00000000	/* nop */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00521021	/* addu        $v0, $v0, $s2 */
	.word	0xA0400005	/* sb          $zero, 0x5($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4D0	/* lw          $v1, -0x5B30($v1) */
	.word	0x00000000	/* nop */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00521021	/* addu        $v0, $v0, $s2 */
	.word	0xA0400006	/* sb          $zero, 0x6($v0) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4D0	/* lw          $v0, -0x5B30($v0) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x00021840	/* sll         $v1, $v0, 1 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031880	/* sll         $v1, $v1, 2 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031880	/* sll         $v1, $v1, 2 */
	.word	0x8C84A4FC	/* lw          $a0, -0x5B04($a0) */
	.word	0x00721021	/* addu        $v0, $v1, $s2 */
	.word	0xA4550008	/* sh          $s5, 0x8($v0) */
	.word	0xA456000A	/* sh          $s6, 0xA($v0) */
	.word	0xA457000C	/* sh          $s7, 0xC($v0) */
	.word	0xA45E000E	/* sh          $fp, 0xE($v0) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442CB88	/* addiu       $v0, $v0, -0x3478 */
	.word	0x3C018003	/* lui         $at, 0x8003 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x00821021	/* addu        $v0, $a0, $v0 */
	.word	0xAC2297D4	/* sw          $v0, -0x682C($at) */
	.word	0x3C058003	/* lui         $a1, 0x8003 */
	.word	0x00A32821	/* addu        $a1, $a1, $v1 */
	.word	0x3C018003	/* lui         $at, 0x8003 */
	.word	0x00041080	/* sll         $v0, $a0, 2 */
	.word	0x8CA597D4	/* lw          $a1, -0x682C($a1) */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0xAC3397CC	/* sw          $s3, -0x6834($at) */
	.word	0x3C018003	/* lui         $at, 0x8003 */
	.word	0x2484CF88	/* addiu       $a0, $a0, -0x3078 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xAC2297D0	/* sw          $v0, -0x6830($at) */
	.word	0x3C018003	/* lui         $at, 0x8003 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xAC2097D8	/* sw          $zero, -0x6828($at) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0xA0A00000	/* sb          $zero, 0x0($a1) */
	.word	0x8C63A4D0	/* lw          $v1, -0x5B30($v1) */
	.word	0x3C108003	/* lui         $s0, 0x8003 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x8FA80050	/* lw          $t0, 0x50($sp) */
	.word	0x02028021	/* addu        $s0, $s0, $v0 */
	.word	0x3C018003	/* lui         $at, 0x8003 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8E1097D0	/* lw          $s0, -0x6830($s0) */
	.word	0xAC2897DC	/* sw          $t0, -0x6824($at) */
	.word	0x8FA80054	/* lw          $t0, 0x54($sp) */
	.word	0x3C018003	/* lui         $at, 0x8003 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x1A60000D	/* blez        $s3, . + 4 + (0xD << 2) */
	.word	0xAC2897E0	/* sw          $t0, -0x6820($at) */
	.word	0x0C005E08	/* jal         vcd_SetPolyFT4 */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x0C005DE4	/* jal         vcd_SetShadeTex */
	.word	0x24050001	/* addiu       $a1, $zero, 0x1 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x94426F88	/* lhu         $v0, 0x6F88($v0) */
	.word	0x26310001	/* addiu       $s1, $s1, 0x1 */
	.word	0xA602000E	/* sh          $v0, 0xE($s0) */
	.word	0x0233102A	/* slt         $v0, $s1, $s3 */
	.word	0x1440FFF5	/* bnez        $v0, . + 4 + (-0xB << 2) */
	.word	0x26100028	/* addiu       $s0, $s0, 0x28 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4FC	/* lw          $v1, -0x5B04($v1) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x02631821	/* addu        $v1, $s3, $v1 */
	.word	0x8C42A4D0	/* lw          $v0, -0x5B30($v0) */
	.word	0xAC23A4FC	/* sw          $v1, -0x5B04($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x24430001	/* addiu       $v1, $v0, 0x1 */
	.word	0xAC23A4D0	/* sw          $v1, -0x5B30($at) */
	.globl	func_8001627C
func_8001627C:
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
	.globl	vcd_KanjiFntClose
vcd_KanjiFntClose:
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A4D8	/* sw          $zero, -0x5B28($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A4D4	/* sw          $zero, -0x5B2C($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC20A4D0	/* sw          $zero, -0x5B30($at) */
	.globl	vcd_KanjiFntFlush
vcd_KanjiFntFlush:
	.word	0x27BDFFA8	/* addiu       $sp, $sp, -0x58 */
	.word	0xAFBE0050	/* sw          $fp, 0x50($sp) */
	.word	0xAFBF0054	/* sw          $ra, 0x54($sp) */
	.word	0xAFB7004C	/* sw          $s7, 0x4C($sp) */
	.word	0xAFB60048	/* sw          $s6, 0x48($sp) */
	.word	0xAFB50044	/* sw          $s5, 0x44($sp) */
	.word	0xAFB40040	/* sw          $s4, 0x40($sp) */
	.word	0xAFB3003C	/* sw          $s3, 0x3C($sp) */
	.word	0xAFB20038	/* sw          $s2, 0x38($sp) */
	.word	0x0000F021	/* addu        $fp, $zero, $zero */
	.word	0xAFB10034	/* sw          $s1, 0x34($sp) */
	.word	0x04800007	/* bltz        $a0, . + 4 + (0x7 << 2) */
	.word	0xAFB00030	/* sw          $s0, 0x30($sp) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4D0	/* lw          $v0, -0x5B30($v0) */
	.word	0x00000000	/* nop */
	.word	0x0082102A	/* slt         $v0, $a0, $v0 */
	.word	0x14400010	/* bnez        $v0, . + 4 + (0x10 << 2) */
	.word	0x00041040	/* sll         $v0, $a0, 1 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C84A4D4	/* lw          $a0, -0x5B2C($a0) */
	.word	0x3C018003	/* lui         $at, 0x8003 */
	.word	0x00041040	/* sll         $v0, $a0, 1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C2297D4	/* lw          $v0, -0x682C($at) */
	.word	0x00000000	/* nop */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x00041040	/* sll         $v0, $a0, 1 */
	.word	0x08005993	/* j           func_8001664C */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x3C038003	/* lui         $v1, 0x8003 */
	.word	0x246397B0	/* addiu       $v1, $v1, -0x6850 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x0043B021	/* addu        $s6, $v0, $v1 */
	.word	0x86D10008	/* lh          $s1, 0x8($s6) */
	.word	0x86D3000A	/* lh          $s3, 0xA($s6) */
	.word	0x86C2000C	/* lh          $v0, 0xC($s6) */
	.word	0x86C3000E	/* lh          $v1, 0xE($s6) */
	.word	0x26D70010	/* addiu       $s7, $s6, 0x10 */
	.word	0x8ED00024	/* lw          $s0, 0x24($s6) */
	.word	0x8ED5001C	/* lw          $s5, 0x1C($s6) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A4D8	/* sw          $zero, -0x5B28($at) */
	.word	0x02E02021	/* addu        $a0, $s7, $zero */
	.word	0x0222A021	/* addu        $s4, $s1, $v0 */
	.word	0x02631821	/* addu        $v1, $s3, $v1 */
	.word	0x0C005DD3	/* jal         vcd_TermPrim */
	.word	0xAFA30010	/* sw          $v1, 0x10($sp) */
	.word	0x08005948	/* j           func_80016520 */
	.word	0x00000000	/* nop */
	.word	0x12A00060	/* beqz        $s5, . + 4 + (0x60 << 2) */
	.word	0x00031600	/* sll         $v0, $v1, 24 */
	.word	0x00021E03	/* sra         $v1, $v0, 24 */
	.word	0x24020020	/* addiu       $v0, $zero, 0x20 */
	.word	0x1062004A	/* beq         $v1, $v0, . + 4 + (0x4A << 2) */
	.word	0x00009021	/* addu        $s2, $zero, $zero */
	.word	0x28620021	/* slti        $v0, $v1, 0x21 */
	.word	0x10400007	/* beqz        $v0, . + 4 + (0x7 << 2) */
	.word	0x24020009	/* addiu       $v0, $zero, 0x9 */
	.word	0x1062000F	/* beq         $v1, $v0, . + 4 + (0xF << 2) */
	.word	0x2402000A	/* addiu       $v0, $zero, 0xA */
	.word	0x10620047	/* beq         $v1, $v0, . + 4 + (0x47 << 2) */
	.word	0x00000000	/* nop */
	.word	0x08005906	/* j           func_80016418 */
	.word	0x00000000	/* nop */
	.word	0x2402007E	/* addiu       $v0, $zero, 0x7E */
	.word	0x1462000A	/* bne         $v1, $v0, . + 4 + (0xA << 2) */
	.word	0x24020070	/* addiu       $v0, $zero, 0x70 */
	.word	0x82030001	/* lb          $v1, 0x1($s0) */
	.word	0x00000000	/* nop */
	.word	0x1462003F	/* bne         $v1, $v0, . + 4 + (0x3F << 2) */
	.word	0x00000000	/* nop */
	.word	0x241E0001	/* addiu       $fp, $zero, 0x1 */
	.word	0x0800593F	/* j           func_800164FC */
	.word	0x26100001	/* addiu       $s0, $s0, 0x1 */
	.word	0x0800593B	/* j           func_800164EC */
	.word	0x26310040	/* addiu       $s1, $s1, 0x40 */
	.globl	func_80016418
func_80016418:
	.word	0x92030000	/* lbu         $v1, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x2462FF7F	/* addiu       $v0, $v1, -0x81 */
	.word	0x2C420018	/* sltiu       $v0, $v0, 0x18 */
	.word	0x10400012	/* beqz        $v0, . + 4 + (0x12 << 2) */
	.word	0x2462FFE0	/* addiu       $v0, $v1, -0x20 */
	.word	0x0C005704	/* jal         vcd_kfnt_get_glyph */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x0440FFC3	/* bltz        $v0, . + 4 + (-0x3D << 2) */
	.word	0x26100001	/* addiu       $s0, $s0, 0x1 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4D8	/* lw          $v1, -0x5B28($v1) */
	.word	0x3C018003	/* lui         $at, 0x8003 */
	.word	0x00031100	/* sll         $v0, $v1, 4 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xAC3187B0	/* sw          $s1, -0x7850($at) */
	.word	0x3C018003	/* lui         $at, 0x8003 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xAC3387B4	/* sw          $s3, -0x784C($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x24630001	/* addiu       $v1, $v1, 0x1 */
	.word	0x08005930	/* j           func_800164C0 */
	.word	0xAC23A4D8	/* sw          $v1, -0x5B28($at) */
	.word	0x2C42005F	/* sltiu       $v0, $v0, 0x5F */
	.word	0x10400074	/* beqz        $v0, . + 4 + (0x74 << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x0C005704	/* jal         vcd_kfnt_get_glyph */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x04400070	/* bltz        $v0, . + 4 + (0x70 << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4D8	/* lw          $v0, -0x5B28($v0) */
	.word	0x3C018003	/* lui         $at, 0x8003 */
	.word	0x00021900	/* sll         $v1, $v0, 4 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xAC3187B0	/* sw          $s1, -0x7850($at) */
	.word	0x3C018003	/* lui         $at, 0x8003 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0xAC3387B4	/* sw          $s3, -0x784C($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0xAC22A4D8	/* sw          $v0, -0x5B28($at) */
	.globl	func_800164C0
func_800164C0:
	.word	0x13C00009	/* beqz        $fp, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x92020000	/* lbu         $v0, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x2442FF9F	/* addiu       $v0, $v0, -0x61 */
	.word	0x2C42001A	/* sltiu       $v0, $v0, 0x1A */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0800593B	/* j           func_800164EC */
	.word	0x2631000C	/* addiu       $s1, $s1, 0xC */
	.word	0x26310010	/* addiu       $s1, $s1, 0x10 */
	.globl	func_800164EC
func_800164EC:
	.word	0x0234102A	/* slt         $v0, $s1, $s4 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24120001	/* addiu       $s2, $zero, 0x1 */
	.globl	func_800164FC
func_800164FC:
	.word	0x12400007	/* beqz        $s2, . + 4 + (0x7 << 2) */
	.word	0x26B5FFFF	/* addiu       $s5, $s5, -0x1 */
	.word	0x8FA70010	/* lw          $a3, 0x10($sp) */
	.word	0x26730010	/* addiu       $s3, $s3, 0x10 */
	.word	0x86D10008	/* lh          $s1, 0x8($s6) */
	.word	0x0267102A	/* slt         $v0, $s3, $a3 */
	.word	0x10400006	/* beqz        $v0, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x26100001	/* addiu       $s0, $s0, 0x1 */
	.globl	func_80016520
func_80016520:
	.word	0x82020000	/* lb          $v0, 0x0($s0) */
	.word	0x92030000	/* lbu         $v1, 0x0($s0) */
	.word	0x1440FFA0	/* bnez        $v0, . + 4 + (-0x60 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8EC4002C	/* lw          $a0, 0x2C($s6) */
	.word	0x8EC50030	/* lw          $a1, 0x30($s6) */
	.word	0x00000000	/* nop */
	.word	0x0C005754	/* jal         vcd_kfnt_load_glyphs */
	.word	0x0000A821	/* addu        $s5, $zero, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4D8	/* lw          $v0, -0x5B28($v0) */
	.word	0x8ED40020	/* lw          $s4, 0x20($s6) */
	.word	0x18400032	/* blez        $v0, . + 4 + (0x32 << 2) */
	.word	0x00000000	/* nop */
	.word	0x26900022	/* addiu       $s0, $s4, 0x22 */
	.word	0x00009021	/* addu        $s2, $zero, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9442CB80	/* lhu         $v0, -0x3480($v0) */
	.word	0x3C038003	/* lui         $v1, 0x8003 */
	.word	0xA602FFF4	/* sh          $v0, -0xC($s0) */
	.word	0x3C028003	/* lui         $v0, 0x8003 */
	.word	0x00721821	/* addu        $v1, $v1, $s2 */
	.word	0x3C118003	/* lui         $s1, 0x8003 */
	.word	0x3C138003	/* lui         $s3, 0x8003 */
	.word	0x906387B8	/* lbu         $v1, -0x7848($v1) */
	.word	0x02729821	/* addu        $s3, $s3, $s2 */
	.word	0x02328821	/* addu        $s1, $s1, $s2 */
	.word	0x00521021	/* addu        $v0, $v0, $s2 */
	.word	0x904287BC	/* lbu         $v0, -0x7844($v0) */
	.word	0x8E3187B0	/* lw          $s1, -0x7850($s1) */
	.word	0x8E7387B4	/* lw          $s3, -0x784C($s3) */
	.word	0xA202FFF3	/* sb          $v0, -0xD($s0) */
	.word	0xA202FFEB	/* sb          $v0, -0x15($s0) */
	.word	0xA203FFFA	/* sb          $v1, -0x6($s0) */
	.word	0xA203FFEA	/* sb          $v1, -0x16($s0) */
	.word	0xA611FFF6	/* sh          $s1, -0xA($s0) */
	.word	0xA611FFE6	/* sh          $s1, -0x1A($s0) */
	.word	0xA613FFE8	/* sh          $s3, -0x18($s0) */
	.word	0xA613FFF0	/* sh          $s3, -0x10($s0) */
	.word	0x2442000F	/* addiu       $v0, $v0, 0xF */
	.word	0xA202FFFB	/* sb          $v0, -0x5($s0) */
	.word	0xA2020003	/* sb          $v0, 0x3($s0) */
	.word	0x2466000F	/* addiu       $a2, $v1, 0xF */
	.word	0xA206FFF2	/* sb          $a2, -0xE($s0) */
	.word	0xA2060002	/* sb          $a2, 0x2($s0) */
	.word	0x2623000F	/* addiu       $v1, $s1, 0xF */
	.word	0xA603FFEE	/* sh          $v1, -0x12($s0) */
	.word	0x02802821	/* addu        $a1, $s4, $zero */
	.word	0x2662000F	/* addiu       $v0, $s3, 0xF */
	.word	0xA602FFF8	/* sh          $v0, -0x8($s0) */
	.word	0x26940028	/* addiu       $s4, $s4, 0x28 */
	.word	0xA603FFFE	/* sh          $v1, -0x2($s0) */
	.word	0x26520010	/* addiu       $s2, $s2, 0x10 */
	.word	0x02E02021	/* addu        $a0, $s7, $zero */
	.word	0x26B50001	/* addiu       $s5, $s5, 0x1 */
	.word	0x0C005DAC	/* jal         vcd_AddPrim */
	.word	0xA6020000	/* sh          $v0, 0x0($s0) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4D8	/* lw          $v0, -0x5B28($v0) */
	.word	0x00000000	/* nop */
	.word	0x02A2102A	/* slt         $v0, $s5, $v0 */
	.word	0x1440FFD2	/* bnez        $v0, . + 4 + (-0x2E << 2) */
	.word	0x26100028	/* addiu       $s0, $s0, 0x28 */
	.word	0x92C20007	/* lbu         $v0, 0x7($s6) */
	.word	0x00000000	/* nop */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x02E02021	/* addu        $a0, $s7, $zero */
	.word	0x0C005DAC	/* jal         vcd_AddPrim */
	.word	0x02C02821	/* addu        $a1, $s6, $zero */
	.word	0x0C004E6D	/* jal         vcd_DrawOTag */
	.word	0x02E02021	/* addu        $a0, $s7, $zero */
	.word	0x8EC30024	/* lw          $v1, 0x24($s6) */
	.word	0xAEC00028	/* sw          $zero, 0x28($s6) */
	.word	0x02E01021	/* addu        $v0, $s7, $zero */
	.word	0xA0600000	/* sb          $zero, 0x0($v1) */
	.globl	func_8001664C
func_8001664C:
	.word	0x8FBF0054	/* lw          $ra, 0x54($sp) */
	.word	0x8FBE0050	/* lw          $fp, 0x50($sp) */
	.word	0x8FB7004C	/* lw          $s7, 0x4C($sp) */
	.word	0x8FB60048	/* lw          $s6, 0x48($sp) */
	.word	0x8FB50044	/* lw          $s5, 0x44($sp) */
	.word	0x8FB40040	/* lw          $s4, 0x40($sp) */
	.word	0x8FB3003C	/* lw          $s3, 0x3C($sp) */
	.word	0x8FB20038	/* lw          $s2, 0x38($sp) */
	.word	0x8FB10034	/* lw          $s1, 0x34($sp) */
	.word	0x8FB00030	/* lw          $s0, 0x30($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0058	/* addiu       $sp, $sp, 0x58 */
	.globl	vcd_KanjiFntPrint
vcd_KanjiFntPrint:
	.word	0xAFA40000	/* sw          $a0, 0x0($sp) */
	.word	0xAFA50004	/* sw          $a1, 0x4($sp) */
	.word	0xAFA60008	/* sw          $a2, 0x8($sp) */
	.word	0xAFA7000C	/* sw          $a3, 0xC($sp) */
	.word	0x27BDFDC8	/* addiu       $sp, $sp, -0x238 */
	.word	0xAFBF0234	/* sw          $ra, 0x234($sp) */
	.word	0xAFB60230	/* sw          $s6, 0x230($sp) */
	.word	0xAFB5022C	/* sw          $s5, 0x22C($sp) */
	.word	0xAFB40228	/* sw          $s4, 0x228($sp) */
	.word	0xAFB30224	/* sw          $s3, 0x224($sp) */
	.word	0xAFB20220	/* sw          $s2, 0x220($sp) */
	.word	0xAFB1021C	/* sw          $s1, 0x21C($sp) */
	.word	0xAFB00218	/* sw          $s0, 0x218($sp) */
	.word	0x27A2023C	/* addiu       $v0, $sp, 0x23C */
	.word	0xAFA40238	/* sw          $a0, 0x238($sp) */
	.word	0x04800007	/* bltz        $a0, . + 4 + (0x7 << 2) */
	.word	0xAFA20210	/* sw          $v0, 0x210($sp) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4D0	/* lw          $v0, -0x5B30($v0) */
	.word	0x00000000	/* nop */
	.word	0x0082102A	/* slt         $v0, $a0, $v0 */
	.word	0x14400010	/* bnez        $v0, . + 4 + (0x10 << 2) */
	.word	0x27A20240	/* addiu       $v0, $sp, 0x240 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4D4	/* lw          $v0, -0x5B2C($v0) */
	.word	0x3C018003	/* lui         $at, 0x8003 */
	.word	0x00021840	/* sll         $v1, $v0, 1 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031880	/* sll         $v1, $v1, 2 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031880	/* sll         $v1, $v1, 2 */
	.word	0x00230821	/* addu        $at, $at, $v1 */
	.word	0x8C2397D4	/* lw          $v1, -0x682C($at) */
	.word	0x00809821	/* addu        $s3, $a0, $zero */
	.word	0x14600005	/* bnez        $v1, . + 4 + (0x5 << 2) */
	.word	0xAFA20238	/* sw          $v0, 0x238($sp) */
	.word	0x08005A9B	/* j           func_80016A6C */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x8FB3023C	/* lw          $s3, 0x23C($sp) */
	.word	0xAFA20210	/* sw          $v0, 0x210($sp) */
	.word	0x8FA30238	/* lw          $v1, 0x238($sp) */
	.word	0x00000000	/* nop */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038003	/* lui         $v1, 0x8003 */
	.word	0x246397B0	/* addiu       $v1, $v1, -0x6850 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00439021	/* addu        $s2, $v0, $v1 */
	.word	0x8E430028	/* lw          $v1, 0x28($s2) */
	.word	0x8E42001C	/* lw          $v0, 0x1C($s2) */
	.word	0x00000000	/* nop */
	.word	0x0043102A	/* slt         $v0, $v0, $v1 */
	.word	0x1440FFED	/* bnez        $v0, . + 4 + (-0x13 << 2) */
	.word	0x00000000	/* nop */
	.word	0x82650000	/* lb          $a1, 0x0($s3) */
	.word	0x00000000	/* nop */
	.word	0x10A000BA	/* beqz        $a1, . + 4 + (0xBA << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C14CCCC	/* lui         $s4, 0xCCCC */
	.word	0x3694CCCD	/* ori         $s4, $s4, 0xCCCD */
	.word	0x24150025	/* addiu       $s5, $zero, 0x25 */
	.word	0x3416824F	/* ori         $s6, $zero, 0x824F */
	.word	0x14B50005	/* bne         $a1, $s5, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x82650001	/* lb          $a1, 0x1($s3) */
	.word	0x26730001	/* addiu       $s3, $s3, 0x1 */
	.word	0x14B50008	/* bne         $a1, $s5, . + 4 + (0x8 << 2) */
	.word	0x00008821	/* addu        $s1, $zero, $zero */
	.word	0x8E440028	/* lw          $a0, 0x28($s2) */
	.word	0x8E430024	/* lw          $v1, 0x24($s2) */
	.word	0x24820001	/* addiu       $v0, $a0, 0x1 */
	.word	0xAE420028	/* sw          $v0, 0x28($s2) */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x08005A90	/* j           func_80016A40 */
	.word	0xA0650000	/* sb          $a1, 0x0($v1) */
	.word	0x38A20030	/* xori        $v0, $a1, 0x30 */
	.word	0x2C420001	/* sltiu       $v0, $v0, 0x1 */
	.word	0x080059F7	/* j           func_800167DC */
	.word	0x00403821	/* addu        $a3, $v0, $zero */
	.word	0x00111080	/* sll         $v0, $s1, 2 */
	.word	0x00511021	/* addu        $v0, $v0, $s1 */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x2442FFD0	/* addiu       $v0, $v0, -0x30 */
	.word	0x00458821	/* addu        $s1, $v0, $a1 */
	.word	0x82650001	/* lb          $a1, 0x1($s3) */
	.word	0x26730001	/* addiu       $s3, $s3, 0x1 */
	.globl	func_800167DC
func_800167DC:
	.word	0x24A2FFD0	/* addiu       $v0, $a1, -0x30 */
	.word	0x2C42000A	/* sltiu       $v0, $v0, 0xA */
	.word	0x1440FFF6	/* bnez        $v0, . + 4 + (-0xA << 2) */
	.word	0x00000000	/* nop */
	.word	0x00118840	/* sll         $s1, $s1, 1 */
	.word	0x1E200002	/* bgtz        $s1, . + 4 + (0x2 << 2) */
	.word	0x27B00210	/* addiu       $s0, $sp, 0x210 */
	.word	0x24110001	/* addiu       $s1, $zero, 0x1 */
	.word	0x24A3FFA8	/* addiu       $v1, $a1, -0x58 */
	.word	0x2C620021	/* sltiu       $v0, $v1, 0x21 */
	.word	0x10400073	/* beqz        $v0, . + 4 + (0x73 << 2) */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C228E08	/* lw          $v0, -0x71F8($at) */
	.word	0x00000000	/* nop */
	.word	0x00400008	/* jr          $v0 */
	.word	0x00000000	/* nop */
	.word	0x8FA30210	/* lw          $v1, 0x210($sp) */
	.word	0x00000000	/* nop */
	.word	0x24620004	/* addiu       $v0, $v1, 0x4 */
	.word	0xAFA20210	/* sw          $v0, 0x210($sp) */
	.word	0x8C640000	/* lw          $a0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0x04810003	/* bgez        $a0, . + 4 + (0x3 << 2) */
	.word	0x00002821	/* addu        $a1, $zero, $zero */
	.word	0x00042023	/* negu        $a0, $a0 */
	.word	0x2405815B	/* addiu       $a1, $zero, -0x7EA5 */
	.word	0x00003021	/* addu        $a2, $zero, $zero */
	.word	0x00940019	/* multu       $a0, $s4 */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0x24C60002	/* addiu       $a2, $a2, 0x2 */
	.word	0x00001010	/* mfhi        $v0 */
	.word	0x000210C2	/* srl         $v0, $v0, 3 */
	.word	0x00021880	/* sll         $v1, $v0, 2 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031840	/* sll         $v1, $v1, 1 */
	.word	0x00831823	/* subu        $v1, $a0, $v1 */
	.word	0x2464004F	/* addiu       $a0, $v1, 0x4F */
	.word	0xA2040001	/* sb          $a0, 0x1($s0) */
	.word	0x00761821	/* addu        $v1, $v1, $s6 */
	.word	0x00031A02	/* srl         $v1, $v1, 8 */
	.word	0x00402021	/* addu        $a0, $v0, $zero */
	.word	0x10C0FFF0	/* beqz        $a2, . + 4 + (-0x10 << 2) */
	.word	0xA2030000	/* sb          $v1, 0x0($s0) */
	.word	0x1480FFEE	/* bnez        $a0, . + 4 + (-0x12 << 2) */
	.word	0x00051400	/* sll         $v0, $a1, 16 */
	.word	0x1040004D	/* beqz        $v0, . + 4 + (0x4D << 2) */
	.word	0x00021602	/* srl         $v0, $v0, 24 */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0xA2050001	/* sb          $a1, 0x1($s0) */
	.word	0x24C60002	/* addiu       $a2, $a2, 0x2 */
	.word	0x08005A75	/* j           func_800169D4 */
	.word	0xA2020000	/* sb          $v0, 0x0($s0) */
	.word	0x8FA30210	/* lw          $v1, 0x210($sp) */
	.word	0x00003021	/* addu        $a2, $zero, $zero */
	.word	0x24620004	/* addiu       $v0, $v1, 0x4 */
	.word	0xAFA20210	/* sw          $v0, 0x210($sp) */
	.word	0x8C640000	/* lw          $a0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A500	/* lw          $v0, -0x5B00($v0) */
	.word	0x3083000F	/* andi        $v1, $a0, 0xF */
	.word	0x00031840	/* sll         $v1, $v1, 1 */
	.word	0x00621021	/* addu        $v0, $v1, $v0 */
	.word	0x90420001	/* lbu         $v0, 0x1($v0) */
	.word	0x00042102	/* srl         $a0, $a0, 4 */
	.word	0xA2020000	/* sb          $v0, 0x0($s0) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A500	/* lw          $v0, -0x5B00($v0) */
	.word	0x24C60002	/* addiu       $a2, $a2, 0x2 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x90620000	/* lbu         $v0, 0x0($v1) */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0x10C0FFF0	/* beqz        $a2, . + 4 + (-0x10 << 2) */
	.word	0xA2020000	/* sb          $v0, 0x0($s0) */
	.word	0x1480FFEF	/* bnez        $a0, . + 4 + (-0x11 << 2) */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0x26100001	/* addiu       $s0, $s0, 0x1 */
	.word	0x00E01021	/* addu        $v0, $a3, $zero */
	.word	0x1040002A	/* beqz        $v0, . + 4 + (0x2A << 2) */
	.word	0x00D1102A	/* slt         $v0, $a2, $s1 */
	.word	0x10400035	/* beqz        $v0, . + 4 + (0x35 << 2) */
	.word	0x2404004F	/* addiu       $a0, $zero, 0x4F */
	.word	0x2403FF82	/* addiu       $v1, $zero, -0x7E */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0x24C60002	/* addiu       $a2, $a2, 0x2 */
	.word	0x00D1102A	/* slt         $v0, $a2, $s1 */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0xA2040001	/* sb          $a0, 0x1($s0) */
	.word	0x1440FFFA	/* bnez        $v0, . + 4 + (-0x6 << 2) */
	.word	0xA2030000	/* sb          $v1, 0x0($s0) */
	.word	0x08005A76	/* j           func_800169D8 */
	.word	0x00000000	/* nop */
	.word	0x8FA30210	/* lw          $v1, 0x210($sp) */
	.word	0x00000000	/* nop */
	.word	0x24620004	/* addiu       $v0, $v1, 0x4 */
	.word	0xAFA20210	/* sw          $v0, 0x210($sp) */
	.word	0x94630000	/* lhu         $v1, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0x00032202	/* srl         $a0, $v1, 8 */
	.word	0x2482FF7F	/* addiu       $v0, $a0, -0x81 */
	.word	0x2C420018	/* sltiu       $v0, $v0, 0x18 */
	.word	0x10400006	/* beqz        $v0, . + 4 + (0x6 << 2) */
	.word	0x24060002	/* addiu       $a2, $zero, 0x2 */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0xA2030001	/* sb          $v1, 0x1($s0) */
	.word	0x08005A75	/* j           func_800169D4 */
	.word	0xA2040000	/* sb          $a0, 0x0($s0) */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0xA2030000	/* sb          $v1, 0x0($s0) */
	.word	0x08005A75	/* j           func_800169D4 */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0x8FA30210	/* lw          $v1, 0x210($sp) */
	.word	0x00000000	/* nop */
	.word	0x24620004	/* addiu       $v0, $v1, 0x4 */
	.word	0xAFA20210	/* sw          $v0, 0x210($sp) */
	.word	0x8C700000	/* lw          $s0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0x0C005FD8	/* jal         vcd_strlen */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x00403021	/* addu        $a2, $v0, $zero */
	.word	0x00D1102A	/* slt         $v0, $a2, $s1 */
	.globl	func_800169D8
func_800169D8:
	.word	0x1040000B	/* beqz        $v0, . + 4 + (0xB << 2) */
	.word	0x00000000	/* nop */
	.word	0x24050020	/* addiu       $a1, $zero, 0x20 */
	.word	0x8E440028	/* lw          $a0, 0x28($s2) */
	.word	0x8E430024	/* lw          $v1, 0x24($s2) */
	.word	0x24820001	/* addiu       $v0, $a0, 0x1 */
	.word	0xAE420028	/* sw          $v0, 0x28($s2) */
	.word	0x2631FFFE	/* addiu       $s1, $s1, -0x2 */
	.word	0x00D1102A	/* slt         $v0, $a2, $s1 */
	.word	0x00641821	/* addu        $v1, $v1, $a0 */
	.word	0x1440FFF8	/* bnez        $v0, . + 4 + (-0x8 << 2) */
	.word	0xA0650000	/* sb          $a1, 0x0($v1) */
	.word	0x24C6FFFF	/* addiu       $a2, $a2, -0x1 */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x10C2000B	/* beq         $a2, $v0, . + 4 + (0xB << 2) */
	.word	0x2405FFFF	/* addiu       $a1, $zero, -0x1 */
	.word	0x8E440028	/* lw          $a0, 0x28($s2) */
	.word	0x24C6FFFF	/* addiu       $a2, $a2, -0x1 */
	.word	0x24820001	/* addiu       $v0, $a0, 0x1 */
	.word	0xAE420028	/* sw          $v0, 0x28($s2) */
	.word	0x8E420024	/* lw          $v0, 0x24($s2) */
	.word	0x92030000	/* lbu         $v1, 0x0($s0) */
	.word	0x26100001	/* addiu       $s0, $s0, 0x1 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x14C5FFF7	/* bne         $a2, $a1, . + 4 + (-0x9 << 2) */
	.word	0xA0430000	/* sb          $v1, 0x0($v0) */
	.globl	func_80016A40
func_80016A40:
	.word	0x82650001	/* lb          $a1, 0x1($s3) */
	.word	0x26730001	/* addiu       $s3, $s3, 0x1 */
	.word	0x14A0FF4C	/* bnez        $a1, . + 4 + (-0xB4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8E420024	/* lw          $v0, 0x24($s2) */
	.word	0x8E430028	/* lw          $v1, 0x28($s2) */
	.word	0x00000000	/* nop */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0xA0400000	/* sb          $zero, 0x0($v0) */
	.word	0x8E420028	/* lw          $v0, 0x28($s2) */
	.word	0x00000000	/* nop */
	.globl	func_80016A6C
func_80016A6C:
	.word	0x8FBF0234	/* lw          $ra, 0x234($sp) */
	.word	0x8FB60230	/* lw          $s6, 0x230($sp) */
	.word	0x8FB5022C	/* lw          $s5, 0x22C($sp) */
	.word	0x8FB40228	/* lw          $s4, 0x228($sp) */
	.word	0x8FB30224	/* lw          $s3, 0x224($sp) */
	.word	0x8FB20220	/* lw          $s2, 0x220($sp) */
	.word	0x8FB1021C	/* lw          $s1, 0x21C($sp) */
	.word	0x8FB00218	/* lw          $s0, 0x218($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0238	/* addiu       $sp, $sp, 0x238 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
