/*
 * scph5903/vcd/libgpu/prim: SCPH-5903's Video CD control module: the PsyQ SDK's libgpu/prim (1996 libgpu, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_GetTPage
vcd_GetTPage:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0xAFB3001C	/* sw          $s3, 0x1C($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x00C09821	/* addu        $s3, $a2, $zero */
	.word	0x00A09021	/* addu        $s2, $a1, $zero */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0xAFBF0020	/* sw          $ra, 0x20($sp) */
	.word	0x0C004CE0	/* jal         vcd_GetGraphType */
	.word	0x00E08821	/* addu        $s1, $a3, $zero */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0x10430006	/* beq         $v0, $v1, . + 4 + (0x6 << 2) */
	.word	0x32030003	/* andi        $v1, $s0, 0x3 */
	.word	0x0C004CE0	/* jal         vcd_GetGraphType */
	.word	0x00000000	/* nop */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x1443000B	/* bne         $v0, $v1, . + 4 + (0xB << 2) */
	.word	0x32030003	/* andi        $v1, $s0, 0x3 */
	.word	0x32420003	/* andi        $v0, $s2, 0x3 */
	.word	0x000211C0	/* sll         $v0, $v0, 7 */
	.word	0x00031A40	/* sll         $v1, $v1, 9 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x32220300	/* andi        $v0, $s1, 0x300 */
	.word	0x000210C3	/* sra         $v0, $v0, 3 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x326203FF	/* andi        $v0, $s3, 0x3FF */
	.word	0x08005D4D	/* j           func_80017534 */
	.word	0x00021183	/* sra         $v0, $v0, 6 */
	.word	0x32420003	/* andi        $v0, $s2, 0x3 */
	.word	0x00021140	/* sll         $v0, $v0, 5 */
	.word	0x000319C0	/* sll         $v1, $v1, 7 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x32220100	/* andi        $v0, $s1, 0x100 */
	.word	0x00021103	/* sra         $v0, $v0, 4 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x326203FF	/* andi        $v0, $s3, 0x3FF */
	.word	0x00021183	/* sra         $v0, $v0, 6 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x32220200	/* andi        $v0, $s1, 0x200 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.globl	func_80017534
func_80017534:
	.word	0x8FBF0020	/* lw          $ra, 0x20($sp) */
	.word	0x8FB3001C	/* lw          $s3, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00621025	/* or          $v0, $v1, $v0 */
	.globl	vcd_GetClut
vcd_GetClut:
	.word	0x00042103	/* sra         $a0, $a0, 4 */
	.word	0x3084003F	/* andi        $a0, $a0, 0x3F */
	.word	0x00051180	/* sll         $v0, $a1, 6 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x3042FFFF	/* andi        $v0, $v0, 0xFFFF */
	.globl	vcd_DumpTPage
vcd_DumpTPage:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0x0C004CE0	/* jal         vcd_GetGraphType */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0x10430006	/* beq         $v0, $v1, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C004CE0	/* jal         vcd_GetGraphType */
	.word	0x00000000	/* nop */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x14430012	/* bne         $v0, $v1, . + 4 + (0x12 << 2) */
	.word	0x3202FFFF	/* andi        $v0, $s0, 0xFFFF */
	.word	0x3202FFFF	/* andi        $v0, $s0, 0xFFFF */
	.word	0x00022A42	/* srl         $a1, $v0, 9 */
	.word	0x000231C2	/* srl         $a2, $v0, 7 */
	.word	0x00023980	/* sll         $a3, $v0, 6 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C63A3A4	/* lw          $v1, -0x5C5C($v1) */
	.word	0x24848ED0	/* addiu       $a0, $a0, -0x7130 */
	.word	0x30420300	/* andi        $v0, $v0, 0x300 */
	.word	0x30E707C0	/* andi        $a3, $a3, 0x7C0 */
	.word	0x30C60003	/* andi        $a2, $a2, 0x3 */
	.word	0x30A50003	/* andi        $a1, $a1, 0x3 */
	.word	0x0060F809	/* jalr        $v1 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x08005D8A	/* j           func_80017628 */
	.word	0x00000000	/* nop */
	.word	0x000229C2	/* srl         $a1, $v0, 7 */
	.word	0x00023142	/* srl         $a2, $v0, 5 */
	.word	0x00023980	/* sll         $a3, $v0, 6 */
	.word	0x00021900	/* sll         $v1, $v0, 4 */
	.word	0x00021082	/* srl         $v0, $v0, 2 */
	.word	0x3C088002	/* lui         $t0, 0x8002 */
	.word	0x30420200	/* andi        $v0, $v0, 0x200 */
	.word	0x30630100	/* andi        $v1, $v1, 0x100 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8D08A3A4	/* lw          $t0, -0x5C5C($t0) */
	.word	0x24848ED0	/* addiu       $a0, $a0, -0x7130 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x30E707C0	/* andi        $a3, $a3, 0x7C0 */
	.word	0x30C60003	/* andi        $a2, $a2, 0x3 */
	.word	0x30A50003	/* andi        $a1, $a1, 0x3 */
	.word	0x0100F809	/* jalr        $t0 */
	.word	0xAFA30010	/* sw          $v1, 0x10($sp) */
	.globl	func_80017628
func_80017628:
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_DumpClut
vcd_DumpClut:
	.word	0x00803021	/* addu        $a2, $a0, $zero */
	.word	0x30C5003F	/* andi        $a1, $a2, 0x3F */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x24848EE8	/* addiu       $a0, $a0, -0x7118 */
	.word	0x00052900	/* sll         $a1, $a1, 4 */
	.word	0x30C6FFFF	/* andi        $a2, $a2, 0xFFFF */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00063182	/* srl         $a2, $a2, 6 */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_NextPrim
vcd_NextPrim:
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x3C0300FF	/* lui         $v1, 0xFF */
	.word	0x3463FFFF	/* ori         $v1, $v1, 0xFFFF */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x3C038000	/* lui         $v1, 0x8000 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.globl	vcd_IsEndPrim
vcd_IsEndPrim:
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x3C0300FF	/* lui         $v1, 0xFF */
	.word	0x3463FFFF	/* ori         $v1, $v1, 0xFFFF */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x00431026	/* xor         $v0, $v0, $v1 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x2C420001	/* sltiu       $v0, $v0, 0x1 */
	.globl	vcd_AddPrim
vcd_AddPrim:
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C07FF00	/* lui         $a3, 0xFF00 */
	.word	0x00671824	/* and         $v1, $v1, $a3 */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x00A62824	/* and         $a1, $a1, $a2 */
	.word	0x00471024	/* and         $v0, $v0, $a3 */
	.word	0x00451025	/* or          $v0, $v0, $a1 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.globl	vcd_AddPrims
vcd_AddPrims:
	.word	0x8CC30000	/* lw          $v1, 0x0($a2) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x3C0700FF	/* lui         $a3, 0xFF */
	.word	0x34E7FFFF	/* ori         $a3, $a3, 0xFFFF */
	.word	0x3C08FF00	/* lui         $t0, 0xFF00 */
	.word	0x00681824	/* and         $v1, $v1, $t0 */
	.word	0x00471024	/* and         $v0, $v0, $a3 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0xACC30000	/* sw          $v1, 0x0($a2) */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x00A72824	/* and         $a1, $a1, $a3 */
	.word	0x00481024	/* and         $v0, $v0, $t0 */
	.word	0x00451025	/* or          $v0, $v0, $a1 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.globl	vcd_CatPrim
vcd_CatPrim:
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x3C0600FF	/* lui         $a2, 0xFF */
	.word	0x34C6FFFF	/* ori         $a2, $a2, 0xFFFF */
	.word	0x3C03FF00	/* lui         $v1, 0xFF00 */
	.word	0x00A62824	/* and         $a1, $a1, $a2 */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x00451025	/* or          $v0, $v0, $a1 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.globl	vcd_TermPrim
vcd_TermPrim:
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x3C0300FF	/* lui         $v1, 0xFF */
	.word	0x3463FFFF	/* ori         $v1, $v1, 0xFFFF */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.globl	vcd_SetSemiTrans
vcd_SetSemiTrans:
	.word	0x10A00005	/* beqz        $a1, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x90820007	/* lbu         $v0, 0x7($a0) */
	.word	0x00000000	/* nop */
	.word	0x08005DE2	/* j           func_80017788 */
	.word	0x34420002	/* ori         $v0, $v0, 0x2 */
	.word	0x90820007	/* lbu         $v0, 0x7($a0) */
	.word	0x00000000	/* nop */
	.word	0x304200FD	/* andi        $v0, $v0, 0xFD */
	.globl	func_80017788
func_80017788:
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetShadeTex
vcd_SetShadeTex:
	.word	0x10A00005	/* beqz        $a1, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x90820007	/* lbu         $v0, 0x7($a0) */
	.word	0x00000000	/* nop */
	.word	0x08005DED	/* j           func_800177B4 */
	.word	0x34420001	/* ori         $v0, $v0, 0x1 */
	.word	0x90820007	/* lbu         $v0, 0x7($a0) */
	.word	0x00000000	/* nop */
	.word	0x304200FE	/* andi        $v0, $v0, 0xFE */
	.globl	func_800177B4
func_800177B4:
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetPolyF3
vcd_SetPolyF3:
	.word	0x24020004	/* addiu       $v0, $zero, 0x4 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020020	/* addiu       $v0, $zero, 0x20 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetPolyFT3
vcd_SetPolyFT3:
	.word	0x24020007	/* addiu       $v0, $zero, 0x7 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020024	/* addiu       $v0, $zero, 0x24 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetPolyG3
vcd_SetPolyG3:
	.word	0x24020006	/* addiu       $v0, $zero, 0x6 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020030	/* addiu       $v0, $zero, 0x30 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetPolyGT3
vcd_SetPolyGT3:
	.word	0x24020009	/* addiu       $v0, $zero, 0x9 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020034	/* addiu       $v0, $zero, 0x34 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetPolyF4
vcd_SetPolyF4:
	.word	0x24020005	/* addiu       $v0, $zero, 0x5 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020028	/* addiu       $v0, $zero, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetPolyFT4
vcd_SetPolyFT4:
	.word	0x24020009	/* addiu       $v0, $zero, 0x9 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x2402002C	/* addiu       $v0, $zero, 0x2C */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetPolyG4
vcd_SetPolyG4:
	.word	0x24020008	/* addiu       $v0, $zero, 0x8 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020038	/* addiu       $v0, $zero, 0x38 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetPolyGT4
vcd_SetPolyGT4:
	.word	0x2402000C	/* addiu       $v0, $zero, 0xC */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x2402003C	/* addiu       $v0, $zero, 0x3C */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetSprt8
vcd_SetSprt8:
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020074	/* addiu       $v0, $zero, 0x74 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetSprt16
vcd_SetSprt16:
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x2402007C	/* addiu       $v0, $zero, 0x7C */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetSprt
vcd_SetSprt:
	.word	0x24020004	/* addiu       $v0, $zero, 0x4 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020064	/* addiu       $v0, $zero, 0x64 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetTile1
vcd_SetTile1:
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020068	/* addiu       $v0, $zero, 0x68 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetTile8
vcd_SetTile8:
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020070	/* addiu       $v0, $zero, 0x70 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetTile16
vcd_SetTile16:
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020078	/* addiu       $v0, $zero, 0x78 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetTile
vcd_SetTile:
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020060	/* addiu       $v0, $zero, 0x60 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetLineF2
vcd_SetLineF2:
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020040	/* addiu       $v0, $zero, 0x40 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetLineG2
vcd_SetLineG2:
	.word	0x24020004	/* addiu       $v0, $zero, 0x4 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020050	/* addiu       $v0, $zero, 0x50 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetLineF3
vcd_SetLineF3:
	.word	0x24020005	/* addiu       $v0, $zero, 0x5 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020048	/* addiu       $v0, $zero, 0x48 */
	.word	0x3C035555	/* lui         $v1, 0x5555 */
	.word	0x34635555	/* ori         $v1, $v1, 0x5555 */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC830014	/* sw          $v1, 0x14($a0) */
	.globl	vcd_SetLineG3
vcd_SetLineG3:
	.word	0x24020007	/* addiu       $v0, $zero, 0x7 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020058	/* addiu       $v0, $zero, 0x58 */
	.word	0x3C035555	/* lui         $v1, 0x5555 */
	.word	0x34635555	/* ori         $v1, $v1, 0x5555 */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC83001C	/* sw          $v1, 0x1C($a0) */
	.globl	vcd_SetLineF4
vcd_SetLineF4:
	.word	0x24020006	/* addiu       $v0, $zero, 0x6 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x2402004C	/* addiu       $v0, $zero, 0x4C */
	.word	0x3C035555	/* lui         $v1, 0x5555 */
	.word	0x34635555	/* ori         $v1, $v1, 0x5555 */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC830018	/* sw          $v1, 0x18($a0) */
	.globl	vcd_SetLineG4
vcd_SetLineG4:
	.word	0x24020009	/* addiu       $v0, $zero, 0x9 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x2402005C	/* addiu       $v0, $zero, 0x5C */
	.word	0x3C035555	/* lui         $v1, 0x5555 */
	.word	0x34635555	/* ori         $v1, $v1, 0x5555 */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC830024	/* sw          $v1, 0x24($a0) */
	.globl	vcd_SetBlockFill
vcd_SetBlockFill:
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.globl	vcd_SetDrawMove
vcd_SetDrawMove:
	.word	0x24020005	/* addiu       $v0, $zero, 0x5 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0xA0820007	/* sb          $v0, 0x7($a0) */
	.word	0x3C028000	/* lui         $v0, 0x8000 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC820008	/* sw          $v0, 0x8($a0) */
	.globl	vcd_SetDrawTPage
vcd_SetDrawTPage:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFB3001C	/* sw          $s3, 0x1C($sp) */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x00E08821	/* addu        $s1, $a3, $zero */
	.word	0x00C08021	/* addu        $s0, $a2, $zero */
	.word	0x00A09021	/* addu        $s2, $a1, $zero */
	.word	0x00809821	/* addu        $s3, $a0, $zero */
	.word	0xAFBF0020	/* sw          $ra, 0x20($sp) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x0C004CE0	/* jal         vcd_GetGraphType */
	.word	0xA2620003	/* sb          $v0, 0x3($s3) */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0x10430006	/* beq         $v0, $v1, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C004CE0	/* jal         vcd_GetGraphType */
	.word	0x00000000	/* nop */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x14430009	/* bne         $v0, $v1, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x12000002	/* beqz        $s0, . + 4 + (0x2 << 2) */
	.word	0x3C03E100	/* lui         $v1, 0xE100 */
	.word	0x34630800	/* ori         $v1, $v1, 0x800 */
	.word	0x12400002	/* beqz        $s2, . + 4 + (0x2 << 2) */
	.word	0x322227FF	/* andi        $v0, $s1, 0x27FF */
	.word	0x34421000	/* ori         $v0, $v0, 0x1000 */
	.word	0x08005E94	/* j           func_80017A50 */
	.word	0x00621025	/* or          $v0, $v1, $v0 */
	.word	0x12000002	/* beqz        $s0, . + 4 + (0x2 << 2) */
	.word	0x3C07E100	/* lui         $a3, 0xE100 */
	.word	0x34E70200	/* ori         $a3, $a3, 0x200 */
	.word	0x12400002	/* beqz        $s2, . + 4 + (0x2 << 2) */
	.word	0x322209FF	/* andi        $v0, $s1, 0x9FF */
	.word	0x34420400	/* ori         $v0, $v0, 0x400 */
	.word	0x00E21025	/* or          $v0, $a3, $v0 */
	.globl	func_80017A50
func_80017A50:
	.word	0xAE620004	/* sw          $v0, 0x4($s3) */
	.word	0x8FBF0020	/* lw          $ra, 0x20($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB3001C	/* lw          $s3, 0x1C($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.globl	vcd_SetDrawLoad
vcd_SetDrawLoad:
	.word	0x84A30004	/* lh          $v1, 0x4($a1) */
	.word	0x84A20006	/* lh          $v0, 0x6($a1) */
	.word	0x00000000	/* nop */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0x24430004	/* addiu       $v1, $v0, 0x4 */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0x2C42000B	/* sltiu       $v0, $v0, 0xB */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x3C020100	/* lui         $v0, 0x100 */
	.word	0x00001821	/* addu        $v1, $zero, $zero */
	.word	0xAC820004	/* sw          $v0, 0x4($a0) */
	.word	0x3C02A000	/* lui         $v0, 0xA000 */
	.word	0xAC820008	/* sw          $v0, 0x8($a0) */
	.word	0xA0830003	/* sb          $v1, 0x3($a0) */
	.word	0x8CA20000	/* lw          $v0, 0x0($a1) */
	.word	0x00000000	/* nop */
	.word	0xAC82000C	/* sw          $v0, 0xC($a0) */
	.word	0x8CA20004	/* lw          $v0, 0x4($a1) */
	.word	0x00000000	/* nop */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC820010	/* sw          $v0, 0x10($a0) */
	.globl	vcd_MargePrim
vcd_MargePrim:
	.word	0x90820003	/* lbu         $v0, 0x3($a0) */
	.word	0x90A30003	/* lbu         $v1, 0x3($a1) */
	.word	0x00000000	/* nop */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x24430001	/* addiu       $v1, $v0, 0x1 */
	.word	0x28620021	/* slti        $v0, $v1, 0x21 */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0xA0830003	/* sb          $v1, 0x3($a0) */
	.word	0x08005EC2	/* j           func_80017B08 */
	.word	0xACA00000	/* sw          $zero, 0x0($a1) */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.globl	func_80017B08
func_80017B08:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_DumpDrawEnv
vcd_DumpDrawEnv:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C63A3A4	/* lw          $v1, -0x5C5C($v1) */
	.word	0x86020006	/* lh          $v0, 0x6($s0) */
	.word	0x86070004	/* lh          $a3, 0x4($s0) */
	.word	0x86060002	/* lh          $a2, 0x2($s0) */
	.word	0x86050000	/* lh          $a1, 0x0($s0) */
	.word	0x24848EF8	/* addiu       $a0, $a0, -0x7108 */
	.word	0x0060F809	/* jalr        $v1 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x86050008	/* lh          $a1, 0x8($s0) */
	.word	0x8606000A	/* lh          $a2, 0xA($s0) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x24848F10	/* addiu       $a0, $a0, -0x70F0 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C63A3A4	/* lw          $v1, -0x5C5C($v1) */
	.word	0x8605000C	/* lh          $a1, 0xC($s0) */
	.word	0x8606000E	/* lh          $a2, 0xE($s0) */
	.word	0x86070010	/* lh          $a3, 0x10($s0) */
	.word	0x86020012	/* lh          $v0, 0x12($s0) */
	.word	0x24848F20	/* addiu       $a0, $a0, -0x70E0 */
	.word	0x0060F809	/* jalr        $v1 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x92050016	/* lbu         $a1, 0x16($s0) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x24848F38	/* addiu       $a0, $a0, -0x70C8 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x92050017	/* lbu         $a1, 0x17($s0) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x24848F44	/* addiu       $a0, $a0, -0x70BC */
	.word	0x0C004CE0	/* jal         vcd_GetGraphType */
	.word	0x00000000	/* nop */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0x10430006	/* beq         $v0, $v1, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C004CE0	/* jal         vcd_GetGraphType */
	.word	0x00000000	/* nop */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x14430012	/* bne         $v0, $v1, . + 4 + (0x12 << 2) */
	.word	0x00000000	/* nop */
	.word	0x96020014	/* lhu         $v0, 0x14($s0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x00022A42	/* srl         $a1, $v0, 9 */
	.word	0x000231C2	/* srl         $a2, $v0, 7 */
	.word	0x00023980	/* sll         $a3, $v0, 6 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x000210C0	/* sll         $v0, $v0, 3 */
	.word	0x8C63A3A4	/* lw          $v1, -0x5C5C($v1) */
	.word	0x30420300	/* andi        $v0, $v0, 0x300 */
	.word	0x24848ED0	/* addiu       $a0, $a0, -0x7130 */
	.word	0x30E707C0	/* andi        $a3, $a3, 0x7C0 */
	.word	0x30C60003	/* andi        $a2, $a2, 0x3 */
	.word	0x30A50003	/* andi        $a1, $a1, 0x3 */
	.word	0x0060F809	/* jalr        $v1 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x08005F1C	/* j           func_80017C70 */
	.word	0x00000000	/* nop */
	.word	0x96020014	/* lhu         $v0, 0x14($s0) */
	.word	0x3C088002	/* lui         $t0, 0x8002 */
	.word	0x000229C2	/* srl         $a1, $v0, 7 */
	.word	0x00023142	/* srl         $a2, $v0, 5 */
	.word	0x00023980	/* sll         $a3, $v0, 6 */
	.word	0x00021900	/* sll         $v1, $v0, 4 */
	.word	0x00021082	/* srl         $v0, $v0, 2 */
	.word	0x30420200	/* andi        $v0, $v0, 0x200 */
	.word	0x30630100	/* andi        $v1, $v1, 0x100 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8D08A3A4	/* lw          $t0, -0x5C5C($t0) */
	.word	0x24848ED0	/* addiu       $a0, $a0, -0x7130 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x30E707C0	/* andi        $a3, $a3, 0x7C0 */
	.word	0x30C60003	/* andi        $a2, $a2, 0x3 */
	.word	0x30A50003	/* andi        $a1, $a1, 0x3 */
	.word	0x0100F809	/* jalr        $t0 */
	.word	0xAFA30010	/* sw          $v1, 0x10($sp) */
	.globl	func_80017C70
func_80017C70:
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_DumpDispEnv
vcd_DumpDispEnv:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C63A3A4	/* lw          $v1, -0x5C5C($v1) */
	.word	0x86020006	/* lh          $v0, 0x6($s0) */
	.word	0x86070004	/* lh          $a3, 0x4($s0) */
	.word	0x86060002	/* lh          $a2, 0x2($s0) */
	.word	0x86050000	/* lh          $a1, 0x0($s0) */
	.word	0x24848F50	/* addiu       $a0, $a0, -0x70B0 */
	.word	0x0060F809	/* jalr        $v1 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C63A3A4	/* lw          $v1, -0x5C5C($v1) */
	.word	0x86050008	/* lh          $a1, 0x8($s0) */
	.word	0x8606000A	/* lh          $a2, 0xA($s0) */
	.word	0x8607000C	/* lh          $a3, 0xC($s0) */
	.word	0x8602000E	/* lh          $v0, 0xE($s0) */
	.word	0x24848F6C	/* addiu       $a0, $a0, -0x7094 */
	.word	0x0060F809	/* jalr        $v1 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x92050010	/* lbu         $a1, 0x10($s0) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x24848F88	/* addiu       $a0, $a0, -0x7078 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x92050011	/* lbu         $a1, 0x11($s0) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x24848F94	/* addiu       $a0, $a0, -0x706C */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
