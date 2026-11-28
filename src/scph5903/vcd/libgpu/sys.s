/*
 * scph5903/vcd/libgpu/sys: SCPH-5903's Video CD control module: the PsyQ SDK's libgpu/sys (1996 libgpu, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_ResetGraph
vcd_ResetGraph:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x00802821	/* addu        $a1, $a0, $zero */
	.word	0x30B10007	/* andi        $s1, $a1, 0x7 */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0x12200004	/* beqz        $s1, . + 4 + (0x4 << 2) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.word	0x16220033	/* bne         $s1, $v0, . + 4 + (0x33 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x3C108002	/* lui         $s0, 0x8002 */
	.word	0x2610A3A8	/* addiu       $s0, $s0, -0x5C58 */
	.word	0x24A5A360	/* addiu       $a1, $a1, -0x5CA0 */
	.word	0x24848BC4	/* addiu       $a0, $a0, -0x743C */
	.word	0x0C005F48	/* jal         func_80017D20 */
	.word	0x02003021	/* addu        $a2, $s0, $zero */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x00002821	/* addu        $a1, $zero, $zero */
	.word	0x0C0056FA	/* jal         func_80015BE8 */
	.word	0x24060080	/* addiu       $a2, $zero, 0x80 */
	.word	0x0C0048E0	/* jal         func_80012380 */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x3C0200FF	/* lui         $v0, 0xFF */
	.word	0x8C84A3A0	/* lw          $a0, -0x5C60($a0) */
	.word	0x3442FFFF	/* ori         $v0, $v0, 0xFFFF */
	.word	0x0C006214	/* jal         func_80018850 */
	.word	0x00822024	/* and         $a0, $a0, $v0 */
	.word	0x0C0055C2	/* jal         func_80015708 */
	.word	0x0011202B	/* sltu        $a0, $zero, $s1 */
	.word	0xA2020000	/* sb          $v0, 0x0($s0) */
	.word	0x92020000	/* lbu         $v0, 0x0($s0) */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xA023A3A9	/* sb          $v1, -0x5C57($at) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x9463A428	/* lhu         $v1, -0x5BD8($v1) */
	.word	0x92020000	/* lbu         $v0, 0x0($s0) */
	.word	0xA423A3AC	/* sh          $v1, -0x5C54($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00021080	/* sll         $v0, $v0, 2 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x9422A43C	/* lhu         $v0, -0x5BC4($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x26040010	/* addiu       $a0, $s0, 0x10 */
	.word	0x2405FFFF	/* addiu       $a1, $zero, -0x1 */
	.word	0xA422A3AE	/* sh          $v0, -0x5C52($at) */
	.word	0x0C0056FA	/* jal         func_80015BE8 */
	.word	0x2406005C	/* addiu       $a2, $zero, 0x5C */
	.word	0x2604006C	/* addiu       $a0, $s0, 0x6C */
	.word	0x2405FFFF	/* addiu       $a1, $zero, -0x1 */
	.word	0x0C0056FA	/* jal         func_80015BE8 */
	.word	0x24060014	/* addiu       $a2, $zero, 0x14 */
	.word	0x92020000	/* lbu         $v0, 0x0($s0) */
	.word	0x08004C56	/* j           func_80013158 */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9042A3AA	/* lbu         $v0, -0x5C56($v0) */
	.word	0x00000000	/* nop */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x24848BE4	/* addiu       $a0, $a0, -0x741C */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A0	/* lw          $v0, -0x5C60($v0) */
	.word	0x00000000	/* nop */
	.word	0x8C420034	/* lw          $v0, 0x34($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x24040001	/* addiu       $a0, $zero, 0x1 */
	.globl	func_80013158
func_80013158:
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_SetGraphReverse
vcd_SetGraphReverse:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x3C108002	/* lui         $s0, 0x8002 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9042A3AA	/* lbu         $v0, -0x5C56($v0) */
	.word	0x2610A3AB	/* addiu       $s0, $s0, -0x5C55 */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0x92120000	/* lbu         $s2, 0x0($s0) */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400007	/* bnez        $v0, . + 4 + (0x7 << 2) */
	.word	0x00808821	/* addu        $s1, $a0, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x24848BF8	/* addiu       $a0, $a0, -0x7408 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02202821	/* addu        $a1, $s1, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A0	/* lw          $v0, -0x5C60($v0) */
	.word	0xA2110000	/* sb          $s1, 0x0($s0) */
	.word	0x8C420028	/* lw          $v0, 0x28($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x24040008	/* addiu       $a0, $zero, 0x8 */
	.word	0x92030000	/* lbu         $v1, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x10600004	/* beqz        $v1, . + 4 + (0x4 << 2) */
	.word	0x00402021	/* addu        $a0, $v0, $zero */
	.word	0x3C020800	/* lui         $v0, 0x800 */
	.word	0x08004C7D	/* j           func_800131F4 */
	.word	0x34420080	/* ori         $v0, $v0, 0x80 */
	.word	0x3C020800	/* lui         $v0, 0x800 */
	.globl	func_800131F4
func_800131F4:
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A0	/* lw          $v0, -0x5C60($v0) */
	.word	0x00000000	/* nop */
	.word	0x8C420010	/* lw          $v0, 0x10($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00000000	/* nop */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x9063A3A8	/* lbu         $v1, -0x5C58($v1) */
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0x1462000F	/* bne         $v1, $v0, . + 4 + (0xF << 2) */
	.word	0x02401021	/* addu        $v0, $s2, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A3A0	/* lw          $v1, -0x5C60($v1) */
	.word	0x9042A3AB	/* lbu         $v0, -0x5C55($v0) */
	.word	0x3C042000	/* lui         $a0, 0x2000 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x34840504	/* ori         $a0, $a0, 0x504 */
	.word	0x3C042000	/* lui         $a0, 0x2000 */
	.word	0x34840501	/* ori         $a0, $a0, 0x501 */
	.word	0x8C620010	/* lw          $v0, 0x10($v1) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00000000	/* nop */
	.word	0x02401021	/* addu        $v0, $s2, $zero */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_SetGraphDebug
vcd_SetGraphDebug:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x2463A3AA	/* addiu       $v1, $v1, -0x5C56 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x90700000	/* lbu         $s0, 0x0($v1) */
	.word	0xA0640000	/* sb          $a0, 0x0($v1) */
	.word	0x308400FF	/* andi        $a0, $a0, 0xFF */
	.word	0x1080000C	/* beqz        $a0, . + 4 + (0xC << 2) */
	.word	0x02001021	/* addu        $v0, $s0, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x3C068002	/* lui         $a2, 0x8002 */
	.word	0x3C078002	/* lui         $a3, 0x8002 */
	.word	0x90E7A3AB	/* lbu         $a3, -0x5C55($a3) */
	.word	0x90C6A3A8	/* lbu         $a2, -0x5C58($a2) */
	.word	0x90650000	/* lbu         $a1, 0x0($v1) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x24848C10	/* addiu       $a0, $a0, -0x73F0 */
	.word	0x02001021	/* addu        $v0, $s0, $zero */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_SetGraphQueue
vcd_SetGraphQueue:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x3C118002	/* lui         $s1, 0x8002 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9042A3AA	/* lbu         $v0, -0x5C56($v0) */
	.word	0x2631A3A9	/* addiu       $s1, $s1, -0x5C57 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0x92320000	/* lbu         $s2, 0x0($s1) */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400007	/* bnez        $v0, . + 4 + (0x7 << 2) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x24848C3C	/* addiu       $a0, $a0, -0x73C4 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x92220000	/* lbu         $v0, 0x0($s1) */
	.word	0x00000000	/* nop */
	.word	0x1202000D	/* beq         $s0, $v0, . + 4 + (0xD << 2) */
	.word	0x02401021	/* addu        $v0, $s2, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A0	/* lw          $v0, -0x5C60($v0) */
	.word	0x00000000	/* nop */
	.word	0x8C420034	/* lw          $v0, 0x34($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x24040001	/* addiu       $a0, $zero, 0x1 */
	.word	0x24040002	/* addiu       $a0, $zero, 0x2 */
	.word	0x00002821	/* addu        $a1, $zero, $zero */
	.word	0x0C0048F8	/* jal         func_800123E0 */
	.word	0xA2300000	/* sb          $s0, 0x0($s1) */
	.word	0x02401021	/* addu        $v0, $s2, $zero */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_GetGraphType
vcd_GetGraphType:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9042A3A8	/* lbu         $v0, -0x5C58($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_GetGraphDebug
vcd_GetGraphDebug:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9042A3AA	/* lbu         $v0, -0x5C56($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_DrawSyncCallback
vcd_DrawSyncCallback:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9042A3AA	/* lbu         $v0, -0x5C56($v0) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400007	/* bnez        $v0, . + 4 + (0x7 << 2) */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x24848C50	/* addiu       $a0, $a0, -0x73B0 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3B4	/* lw          $v0, -0x5C4C($v0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0xAC30A3B4	/* sw          $s0, -0x5C4C($at) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_SetDispMask
vcd_SetDispMask:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x3C118002	/* lui         $s1, 0x8002 */
	.word	0x2631A3AA	/* addiu       $s1, $s1, -0x5C56 */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x92220000	/* lbu         $v0, 0x0($s1) */
	.word	0x00000000	/* nop */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400007	/* bnez        $v0, . + 4 + (0x7 << 2) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x24848C6C	/* addiu       $a0, $a0, -0x7394 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x16000004	/* bnez        $s0, . + 4 + (0x4 << 2) */
	.word	0x2624006A	/* addiu       $a0, $s1, 0x6A */
	.word	0x2405FFFF	/* addiu       $a1, $zero, -0x1 */
	.word	0x0C0056FA	/* jal         func_80015BE8 */
	.word	0x24060014	/* addiu       $a2, $zero, 0x14 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A0	/* lw          $v0, -0x5C60($v0) */
	.word	0x3C040300	/* lui         $a0, 0x300 */
	.word	0x12000002	/* beqz        $s0, . + 4 + (0x2 << 2) */
	.word	0x34840001	/* ori         $a0, $a0, 0x1 */
	.word	0x3C040300	/* lui         $a0, 0x300 */
	.word	0x8C420010	/* lw          $v0, 0x10($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00000000	/* nop */
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_DrawSync
vcd_DrawSync:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9042A3AA	/* lbu         $v0, -0x5C56($v0) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400007	/* bnez        $v0, . + 4 + (0x7 << 2) */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x24848C80	/* addiu       $a0, $a0, -0x7380 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A0	/* lw          $v0, -0x5C60($v0) */
	.word	0x00000000	/* nop */
	.word	0x8C42003C	/* lw          $v0, 0x3C($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_checkRECT
vcd_checkRECT:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x9063A3AA	/* lbu         $v1, -0x5C56($v1) */
	.word	0x00A08021	/* addu        $s0, $a1, $zero */
	.word	0x00804021	/* addu        $t0, $a0, $zero */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x10620006	/* beq         $v1, $v0, . + 4 + (0x6 << 2) */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0x10620028	/* beq         $v1, $v0, . + 4 + (0x28 << 2) */
	.word	0x00000000	/* nop */
	.word	0x08004D80	/* j           func_80013600 */
	.word	0x00000000	/* nop */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8463A3AC	/* lh          $v1, -0x5C54($v1) */
	.word	0x86050004	/* lh          $a1, 0x4($s0) */
	.word	0x00000000	/* nop */
	.word	0x0065102A	/* slt         $v0, $v1, $a1 */
	.word	0x1440001C	/* bnez        $v0, . + 4 + (0x1C << 2) */
	.word	0x00000000	/* nop */
	.word	0x86070000	/* lh          $a3, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x00A71021	/* addu        $v0, $a1, $a3 */
	.word	0x0062102A	/* slt         $v0, $v1, $v0 */
	.word	0x14400016	/* bnez        $v0, . + 4 + (0x16 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8484A3AE	/* lh          $a0, -0x5C52($a0) */
	.word	0x86030002	/* lh          $v1, 0x2($s0) */
	.word	0x00000000	/* nop */
	.word	0x0083102A	/* slt         $v0, $a0, $v1 */
	.word	0x1440000F	/* bnez        $v0, . + 4 + (0xF << 2) */
	.word	0x00000000	/* nop */
	.word	0x86060006	/* lh          $a2, 0x6($s0) */
	.word	0x00000000	/* nop */
	.word	0x00661021	/* addu        $v0, $v1, $a2 */
	.word	0x0082102A	/* slt         $v0, $a0, $v0 */
	.word	0x14400009	/* bnez        $v0, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x18A00007	/* blez        $a1, . + 4 + (0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0x04E00005	/* bltz        $a3, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x04600003	/* bltz        $v1, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x1CC00015	/* bgtz        $a2, . + 4 + (0x15 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x08004D71	/* j           func_800135C4 */
	.word	0x24848C94	/* addiu       $a0, $a0, -0x736C */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x24848CB4	/* addiu       $a0, $a0, -0x734C */
	.globl	func_800135C4
func_800135C4:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x01002821	/* addu        $a1, $t0, $zero */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C63A3A4	/* lw          $v1, -0x5C5C($v1) */
	.word	0x86050000	/* lh          $a1, 0x0($s0) */
	.word	0x86060002	/* lh          $a2, 0x2($s0) */
	.word	0x86070004	/* lh          $a3, 0x4($s0) */
	.word	0x86020006	/* lh          $v0, 0x6($s0) */
	.word	0x24848CA0	/* addiu       $a0, $a0, -0x7360 */
	.word	0x0060F809	/* jalr        $v1 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.globl	func_80013600
func_80013600:
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_ClearImage
vcd_ClearImage:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFB3001C	/* sw          $s3, 0x1C($sp) */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0x00809821	/* addu        $s3, $a0, $zero */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x00A09021	/* addu        $s2, $a1, $zero */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x02602821	/* addu        $a1, $s3, $zero */
	.word	0x24848CB8	/* addiu       $a0, $a0, -0x7348 */
	.word	0x00C08821	/* addu        $s1, $a2, $zero */
	.word	0xAFBF0020	/* sw          $ra, 0x20($sp) */
	.word	0x0C004D3C	/* jal         func_800134F0 */
	.word	0x00E08021	/* addu        $s0, $a3, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A0	/* lw          $v0, -0x5C60($v0) */
	.word	0x321000FF	/* andi        $s0, $s0, 0xFF */
	.word	0x323100FF	/* andi        $s1, $s1, 0xFF */
	.word	0x8C44000C	/* lw          $a0, 0xC($v0) */
	.word	0x00118A00	/* sll         $s1, $s1, 8 */
	.word	0x00108400	/* sll         $s0, $s0, 16 */
	.word	0x8C420008	/* lw          $v0, 0x8($v0) */
	.word	0x02118025	/* or          $s0, $s0, $s1 */
	.word	0x02602821	/* addu        $a1, $s3, $zero */
	.word	0x325200FF	/* andi        $s2, $s2, 0xFF */
	.word	0x24060008	/* addiu       $a2, $zero, 0x8 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02123825	/* or          $a3, $s0, $s2 */
	.word	0x8FBF0020	/* lw          $ra, 0x20($sp) */
	.word	0x8FB3001C	/* lw          $s3, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.globl	vcd_LoadImage
vcd_LoadImage:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x00A08821	/* addu        $s1, $a1, $zero */
	.word	0x24848CC4	/* addiu       $a0, $a0, -0x733C */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0x0C004D3C	/* jal         func_800134F0 */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A0	/* lw          $v0, -0x5C60($v0) */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x8C440020	/* lw          $a0, 0x20($v0) */
	.word	0x8C420008	/* lw          $v0, 0x8($v0) */
	.word	0x24060008	/* addiu       $a2, $zero, 0x8 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02203821	/* addu        $a3, $s1, $zero */
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_StoreImage
vcd_StoreImage:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x00A08821	/* addu        $s1, $a1, $zero */
	.word	0x24848CD0	/* addiu       $a0, $a0, -0x7330 */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0x0C004D3C	/* jal         func_800134F0 */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A0	/* lw          $v0, -0x5C60($v0) */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x8C44001C	/* lw          $a0, 0x1C($v0) */
	.word	0x8C420008	/* lw          $v0, 0x8($v0) */
	.word	0x24060008	/* addiu       $a2, $zero, 0x8 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02203821	/* addu        $a3, $s1, $zero */
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_MoveImage
vcd_MoveImage:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x00C08821	/* addu        $s1, $a2, $zero */
	.word	0x24848CDC	/* addiu       $a0, $a0, -0x7324 */
	.word	0x00A09021	/* addu        $s2, $a1, $zero */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0x0C004D3C	/* jal         func_800134F0 */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x86020004	/* lh          $v0, 0x4($s0) */
	.word	0x00000000	/* nop */
	.word	0x1040001A	/* beqz        $v0, . + 4 + (0x1A << 2) */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x86020006	/* lh          $v0, 0x6($s0) */
	.word	0x00000000	/* nop */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x00111400	/* sll         $v0, $s1, 16 */
	.word	0x08004DFE	/* j           func_800137F8 */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x3243FFFF	/* andi        $v1, $s2, 0xFFFF */
	.word	0x8E040000	/* lw          $a0, 0x0($s0) */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x8C63A3A0	/* lw          $v1, -0x5C60($v1) */
	.word	0xAC22A45C	/* sw          $v0, -0x5BA4($at) */
	.word	0x24A5A458	/* addiu       $a1, $a1, -0x5BA8 */
	.word	0xACA40000	/* sw          $a0, 0x0($a1) */
	.word	0x8E020004	/* lw          $v0, 0x4($s0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC22A460	/* sw          $v0, -0x5BA0($at) */
	.word	0x8C620008	/* lw          $v0, 0x8($v1) */
	.word	0x8C640018	/* lw          $a0, 0x18($v1) */
	.word	0x24060014	/* addiu       $a2, $zero, 0x14 */
	.word	0x00003821	/* addu        $a3, $zero, $zero */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x24A5FFF8	/* addiu       $a1, $a1, -0x8 */
	.globl	func_800137F8
func_800137F8:
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_ClearOTag
vcd_ClearOTag:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0x9042A3AA	/* lbu         $v0, -0x5C56($v0) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x00A08821	/* addu        $s1, $a1, $zero */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400008	/* bnez        $v0, . + 4 + (0x8 << 2) */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x24848CE8	/* addiu       $a0, $a0, -0x7318 */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02203021	/* addu        $a2, $s1, $zero */
	.word	0x2631FFFF	/* addiu       $s1, $s1, -0x1 */
	.word	0x1220000F	/* beqz        $s1, . + 4 + (0xF << 2) */
	.word	0x3C0300FF	/* lui         $v1, 0xFF */
	.word	0x3C0500FF	/* lui         $a1, 0xFF */
	.word	0x34A5FFFF	/* ori         $a1, $a1, 0xFFFF */
	.word	0x3C06FF00	/* lui         $a2, 0xFF00 */
	.word	0xA2000003	/* sb          $zero, 0x3($s0) */
	.word	0x8E020000	/* lw          $v0, 0x0($s0) */
	.word	0x26040004	/* addiu       $a0, $s0, 0x4 */
	.word	0x00851824	/* and         $v1, $a0, $a1 */
	.word	0x00461024	/* and         $v0, $v0, $a2 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xAE020000	/* sw          $v0, 0x0($s0) */
	.word	0x2631FFFF	/* addiu       $s1, $s1, -0x1 */
	.word	0x1620FFF7	/* bnez        $s1, . + 4 + (-0x9 << 2) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x3C0300FF	/* lui         $v1, 0xFF */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A464	/* addiu       $v0, $v0, -0x5B9C */
	.word	0x3463FFFF	/* ori         $v1, $v1, 0xFFFF */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0xAE020000	/* sw          $v0, 0x0($s0) */
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x02001021	/* addu        $v0, $s0, $zero */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_ClearOTagR
vcd_ClearOTagR:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0x9042A3AA	/* lbu         $v0, -0x5C56($v0) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x00A08821	/* addu        $s1, $a1, $zero */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400008	/* bnez        $v0, . + 4 + (0x8 << 2) */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x24848D00	/* addiu       $a0, $a0, -0x7300 */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02203021	/* addu        $a2, $s1, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A0	/* lw          $v0, -0x5C60($v0) */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x8C42002C	/* lw          $v0, 0x2C($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02202821	/* addu        $a1, $s1, $zero */
	.word	0x3C0400FF	/* lui         $a0, 0xFF */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x2463A464	/* addiu       $v1, $v1, -0x5B9C */
	.word	0x3484FFFF	/* ori         $a0, $a0, 0xFFFF */
	.word	0x00641824	/* and         $v1, $v1, $a0 */
	.word	0x02001021	/* addu        $v0, $s0, $zero */
	.word	0xAC430000	/* sw          $v1, 0x0($v0) */
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_DrawPrim
vcd_DrawPrim:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A0	/* lw          $v0, -0x5C60($v0) */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x92110003	/* lbu         $s1, 0x3($s0) */
	.word	0x8C42003C	/* lw          $v0, 0x3C($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00002021	/* addu        $a0, $zero, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A0	/* lw          $v0, -0x5C60($v0) */
	.word	0x26040004	/* addiu       $a0, $s0, 0x4 */
	.word	0x8C420014	/* lw          $v0, 0x14($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02202821	/* addu        $a1, $s1, $zero */
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_DrawOTag
vcd_DrawOTag:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9042A3AA	/* lbu         $v0, -0x5C56($v0) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400007	/* bnez        $v0, . + 4 + (0x7 << 2) */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x24848D18	/* addiu       $a0, $a0, -0x72E8 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A0	/* lw          $v0, -0x5C60($v0) */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x8C440018	/* lw          $a0, 0x18($v0) */
	.word	0x8C420008	/* lw          $v0, 0x8($v0) */
	.word	0x00003021	/* addu        $a2, $zero, $zero */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00003821	/* addu        $a3, $zero, $zero */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_PutDrawEnv
vcd_PutDrawEnv:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0x3C128002	/* lui         $s2, 0x8002 */
	.word	0x2652A3AA	/* addiu       $s2, $s2, -0x5C56 */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x92420000	/* lbu         $v0, 0x0($s2) */
	.word	0x00000000	/* nop */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400007	/* bnez        $v0, . + 4 + (0x7 << 2) */
	.word	0x00808821	/* addu        $s1, $a0, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x24848D2C	/* addiu       $a0, $a0, -0x72D4 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02202821	/* addu        $a1, $s1, $zero */
	.word	0x2630001C	/* addiu       $s0, $s1, 0x1C */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x0C005096	/* jal         func_80014258 */
	.word	0x02202821	/* addu        $a1, $s1, $zero */
	.word	0x8E22001C	/* lw          $v0, 0x1C($s1) */
	.word	0x3C0400FF	/* lui         $a0, 0xFF */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A3A0	/* lw          $v1, -0x5C60($v1) */
	.word	0x3484FFFF	/* ori         $a0, $a0, 0xFFFF */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0xAE22001C	/* sw          $v0, 0x1C($s1) */
	.word	0x8C620008	/* lw          $v0, 0x8($v1) */
	.word	0x8C640018	/* lw          $a0, 0x18($v1) */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x24060040	/* addiu       $a2, $zero, 0x40 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00003821	/* addu        $a3, $zero, $zero */
	.word	0x02202021	/* addu        $a0, $s1, $zero */
	.word	0x2645000E	/* addiu       $a1, $s2, 0xE */
	.word	0x0C005FBC	/* jal         func_80017EF0 */
	.word	0x2406005C	/* addiu       $a2, $zero, 0x5C */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x02201021	/* addu        $v0, $s1, $zero */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_DrawOTagEnv
vcd_DrawOTagEnv:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFB3001C	/* sw          $s3, 0x1C($sp) */
	.word	0x3C138002	/* lui         $s3, 0x8002 */
	.word	0x2673A3AA	/* addiu       $s3, $s3, -0x5C56 */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0xAFBF0020	/* sw          $ra, 0x20($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x92620000	/* lbu         $v0, 0x0($s3) */
	.word	0x00809021	/* addu        $s2, $a0, $zero */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400008	/* bnez        $v0, . + 4 + (0x8 << 2) */
	.word	0x00A08821	/* addu        $s1, $a1, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x24848D44	/* addiu       $a0, $a0, -0x72BC */
	.word	0x02402821	/* addu        $a1, $s2, $zero */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02203021	/* addu        $a2, $s1, $zero */
	.word	0x2630001C	/* addiu       $s0, $s1, 0x1C */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x0C005096	/* jal         func_80014258 */
	.word	0x02202821	/* addu        $a1, $s1, $zero */
	.word	0x8E22001C	/* lw          $v0, 0x1C($s1) */
	.word	0x3C03FF00	/* lui         $v1, 0xFF00 */
	.word	0x3C0400FF	/* lui         $a0, 0xFF */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x3484FFFF	/* ori         $a0, $a0, 0xFFFF */
	.word	0x8C63A3A0	/* lw          $v1, -0x5C60($v1) */
	.word	0x02442024	/* and         $a0, $s2, $a0 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0xAE22001C	/* sw          $v0, 0x1C($s1) */
	.word	0x8C620008	/* lw          $v0, 0x8($v1) */
	.word	0x8C640018	/* lw          $a0, 0x18($v1) */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x24060040	/* addiu       $a2, $zero, 0x40 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00003821	/* addu        $a3, $zero, $zero */
	.word	0x02202021	/* addu        $a0, $s1, $zero */
	.word	0x2665000E	/* addiu       $a1, $s3, 0xE */
	.word	0x0C005FBC	/* jal         func_80017EF0 */
	.word	0x2406005C	/* addiu       $a2, $zero, 0x5C */
	.word	0x8FBF0020	/* lw          $ra, 0x20($sp) */
	.word	0x8FB3001C	/* lw          $s3, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.globl	vcd_GetDrawEnv
vcd_GetDrawEnv:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x2484A3B8	/* addiu       $a0, $a0, -0x5C48 */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x0C005FBC	/* jal         func_80017EF0 */
	.word	0x2406005C	/* addiu       $a2, $zero, 0x5C */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x02001021	/* addu        $v0, $s0, $zero */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_PutDispEnv
vcd_PutDispEnv:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x2442A3AA	/* addiu       $v0, $v0, -0x5C56 */
	.word	0xAFBF0020	/* sw          $ra, 0x20($sp) */
	.word	0xAFB3001C	/* sw          $s3, 0x1C($sp) */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x90420000	/* lbu         $v0, 0x0($v0) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400007	/* bnez        $v0, . + 4 + (0x7 << 2) */
	.word	0x3C130800	/* lui         $s3, 0x800 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C42A3A4	/* lw          $v0, -0x5C5C($v0) */
	.word	0x24848D60	/* addiu       $a0, $a0, -0x72A0 */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9042A3A8	/* lbu         $v0, -0x5C58($v0) */
	.word	0x00000000	/* nop */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x1040000A	/* beqz        $v0, . + 4 + (0xA << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C0051ED	/* jal         func_800147B4 */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x96030002	/* lhu         $v1, 0x2($s0) */
	.word	0x30420FFF	/* andi        $v0, $v0, 0xFFF */
	.word	0x30630FFF	/* andi        $v1, $v1, 0xFFF */
	.word	0x00031B00	/* sll         $v1, $v1, 12 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x08004F20	/* j           func_80013C80 */
	.word	0x3C020500	/* lui         $v0, 0x500 */
	.word	0x96020002	/* lhu         $v0, 0x2($s0) */
	.word	0x96030000	/* lhu         $v1, 0x0($s0) */
	.word	0x304203FF	/* andi        $v0, $v0, 0x3FF */
	.word	0x00021280	/* sll         $v0, $v0, 10 */
	.word	0x306303FF	/* andi        $v1, $v1, 0x3FF */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x3C030500	/* lui         $v1, 0x500 */
	.globl	func_80013C80
func_80013C80:
	.word	0x00432025	/* or          $a0, $v0, $v1 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A0	/* lw          $v0, -0x5C60($v0) */
	.word	0x00000000	/* nop */
	.word	0x8C420010	/* lw          $v0, 0x10($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A41C	/* addiu       $v0, $v0, -0x5BE4 */
	.word	0x94420000	/* lhu         $v0, 0x0($v0) */
	.word	0x86030008	/* lh          $v1, 0x8($s0) */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x14430016	/* bne         $v0, $v1, . + 4 + (0x16 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9442A41E	/* lhu         $v0, -0x5BE2($v0) */
	.word	0x8603000A	/* lh          $v1, 0xA($s0) */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x1443000F	/* bne         $v0, $v1, . + 4 + (0xF << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9442A420	/* lhu         $v0, -0x5BE0($v0) */
	.word	0x8603000C	/* lh          $v1, 0xC($s0) */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x14430008	/* bne         $v0, $v1, . + 4 + (0x8 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9442A422	/* lhu         $v0, -0x5BDE($v0) */
	.word	0x8603000E	/* lh          $v1, 0xE($s0) */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x10430071	/* beq         $v0, $v1, . + 4 + (0x71 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C004A99	/* jal         func_80012A64 */
	.word	0x00000000	/* nop */
	.word	0x86030008	/* lh          $v1, 0x8($s0) */
	.word	0xA2020012	/* sb          $v0, 0x12($s0) */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x24450260	/* addiu       $a1, $v0, 0x260 */
	.word	0x92020012	/* lbu         $v0, 0x12($s0) */
	.word	0x8604000A	/* lh          $a0, 0xA($s0) */
	.word	0x00000000	/* nop */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x24910013	/* addiu       $s1, $a0, 0x13 */
	.word	0x24910010	/* addiu       $s1, $a0, 0x10 */
	.word	0x8603000C	/* lh          $v1, 0xC($s0) */
	.word	0x00000000	/* nop */
	.word	0x10600005	/* beqz        $v1, . + 4 + (0x5 << 2) */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x08004F5C	/* j           func_80013D70 */
	.word	0x00A23021	/* addu        $a2, $a1, $v0 */
	.word	0x24A60A00	/* addiu       $a2, $a1, 0xA00 */
	.globl	func_80013D70
func_80013D70:
	.word	0x8602000E	/* lh          $v0, 0xE($s0) */
	.word	0x00000000	/* nop */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x02229021	/* addu        $s2, $s1, $v0 */
	.word	0x263200F0	/* addiu       $s2, $s1, 0xF0 */
	.word	0x28A201F4	/* slti        $v0, $a1, 0x1F4 */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x240401F4	/* addiu       $a0, $zero, 0x1F4 */
	.word	0x00A02021	/* addu        $a0, $a1, $zero */
	.word	0x28820CDB	/* slti        $v0, $a0, 0xCDB */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x00802821	/* addu        $a1, $a0, $zero */
	.word	0x24040CDA	/* addiu       $a0, $zero, 0xCDA */
	.word	0x00802821	/* addu        $a1, $a0, $zero */
	.word	0x24A30050	/* addiu       $v1, $a1, 0x50 */
	.word	0x00C3102A	/* slt         $v0, $a2, $v1 */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x2A220010	/* slti        $v0, $s1, 0x10 */
	.word	0x00C01821	/* addu        $v1, $a2, $zero */
	.word	0x28620CDB	/* slti        $v0, $v1, 0xCDB */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x2A220010	/* slti        $v0, $s1, 0x10 */
	.word	0x24030CDA	/* addiu       $v1, $zero, 0xCDA */
	.word	0x14400014	/* bnez        $v0, . + 4 + (0x14 << 2) */
	.word	0x00603021	/* addu        $a2, $v1, $zero */
	.word	0x92020012	/* lbu         $v0, 0x12($s0) */
	.word	0x00000000	/* nop */
	.word	0x10400005	/* beqz        $v0, . + 4 + (0x5 << 2) */
	.word	0x2A220137	/* slti        $v0, $s1, 0x137 */
	.word	0x10400006	/* beqz        $v0, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x08004F89	/* j           func_80013E24 */
	.word	0x02202021	/* addu        $a0, $s1, $zero */
	.word	0x2A220101	/* slti        $v0, $s1, 0x101 */
	.word	0x14400007	/* bnez        $v0, . + 4 + (0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0x92020012	/* lbu         $v0, 0x12($s0) */
	.word	0x00000000	/* nop */
	.word	0x10400006	/* beqz        $v0, . + 4 + (0x6 << 2) */
	.word	0x24040100	/* addiu       $a0, $zero, 0x100 */
	.word	0x08004F89	/* j           func_80013E24 */
	.word	0x24040136	/* addiu       $a0, $zero, 0x136 */
	.word	0x08004F89	/* j           func_80013E24 */
	.word	0x02202021	/* addu        $a0, $s1, $zero */
	.word	0x24040010	/* addiu       $a0, $zero, 0x10 */
	.globl	func_80013E24
func_80013E24:
	.word	0x00808821	/* addu        $s1, $a0, $zero */
	.word	0x26230002	/* addiu       $v1, $s1, 0x2 */
	.word	0x0243102A	/* slt         $v0, $s2, $v1 */
	.word	0x14400013	/* bnez        $v0, . + 4 + (0x13 << 2) */
	.word	0x00000000	/* nop */
	.word	0x92020012	/* lbu         $v0, 0x12($s0) */
	.word	0x00000000	/* nop */
	.word	0x10400005	/* beqz        $v0, . + 4 + (0x5 << 2) */
	.word	0x2A420139	/* slti        $v0, $s2, 0x139 */
	.word	0x10400006	/* beqz        $v0, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x08004FA0	/* j           func_80013E80 */
	.word	0x02401821	/* addu        $v1, $s2, $zero */
	.word	0x2A420103	/* slti        $v0, $s2, 0x103 */
	.word	0x14400007	/* bnez        $v0, . + 4 + (0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0x92020012	/* lbu         $v0, 0x12($s0) */
	.word	0x00000000	/* nop */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x24030102	/* addiu       $v1, $zero, 0x102 */
	.word	0x08004FA0	/* j           func_80013E80 */
	.word	0x24030138	/* addiu       $v1, $zero, 0x138 */
	.word	0x02401821	/* addu        $v1, $s2, $zero */
	.globl	func_80013E80
func_80013E80:
	.word	0x30A40FFF	/* andi        $a0, $a1, 0xFFF */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x00609021	/* addu        $s2, $v1, $zero */
	.word	0x8CA5A3A0	/* lw          $a1, -0x5C60($a1) */
	.word	0x3C030600	/* lui         $v1, 0x600 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0x30C20FFF	/* andi        $v0, $a2, 0xFFF */
	.word	0x8CA30010	/* lw          $v1, 0x10($a1) */
	.word	0x00021300	/* sll         $v0, $v0, 12 */
	.word	0x0060F809	/* jalr        $v1 */
	.word	0x00442025	/* or          $a0, $v0, $a0 */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x8CA5A3A0	/* lw          $a1, -0x5C60($a1) */
	.word	0x322403FF	/* andi        $a0, $s1, 0x3FF */
	.word	0x3C030700	/* lui         $v1, 0x700 */
	.word	0x00832025	/* or          $a0, $a0, $v1 */
	.word	0x324203FF	/* andi        $v0, $s2, 0x3FF */
	.word	0x8CA30010	/* lw          $v1, 0x10($a1) */
	.word	0x00021280	/* sll         $v0, $v0, 10 */
	.word	0x0060F809	/* jalr        $v1 */
	.word	0x00442025	/* or          $a0, $v0, $a0 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A424	/* lw          $v1, -0x5BDC($v1) */
	.word	0x8E020010	/* lw          $v0, 0x10($s0) */
	.word	0x00000000	/* nop */
	.word	0x1462001D	/* bne         $v1, $v0, . + 4 + (0x1D << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9442A414	/* lhu         $v0, -0x5BEC($v0) */
	.word	0x86030000	/* lh          $v1, 0x0($s0) */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x14430016	/* bne         $v0, $v1, . + 4 + (0x16 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9442A416	/* lhu         $v0, -0x5BEA($v0) */
	.word	0x86030002	/* lh          $v1, 0x2($s0) */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x1443000F	/* bne         $v0, $v1, . + 4 + (0xF << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9442A418	/* lhu         $v0, -0x5BE8($v0) */
	.word	0x86030004	/* lh          $v1, 0x4($s0) */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x14430008	/* bne         $v0, $v1, . + 4 + (0x8 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9442A41A	/* lhu         $v0, -0x5BE6($v0) */
	.word	0x86030006	/* lh          $v1, 0x6($s0) */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x1043003D	/* beq         $v0, $v1, . + 4 + (0x3D << 2) */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x0C004A99	/* jal         func_80012A64 */
	.word	0x00000000	/* nop */
	.word	0xA2020012	/* sb          $v0, 0x12($s0) */
	.word	0x92030012	/* lbu         $v1, 0x12($s0) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x14620002	/* bne         $v1, $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x36730008	/* ori         $s3, $s3, 0x8 */
	.word	0x92020011	/* lbu         $v0, 0x11($s0) */
	.word	0x00000000	/* nop */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x36730010	/* ori         $s3, $s3, 0x10 */
	.word	0x92020010	/* lbu         $v0, 0x10($s0) */
	.word	0x00000000	/* nop */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x36730020	/* ori         $s3, $s3, 0x20 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A3AB	/* addiu       $v0, $v0, -0x5C55 */
	.word	0x90420000	/* lbu         $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x36730080	/* ori         $s3, $s3, 0x80 */
	.word	0x86030004	/* lh          $v1, 0x4($s0) */
	.word	0x00000000	/* nop */
	.word	0x28620119	/* slti        $v0, $v1, 0x119 */
	.word	0x1440000E	/* bnez        $v0, . + 4 + (0xE << 2) */
	.word	0x28620161	/* slti        $v0, $v1, 0x161 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x28620191	/* slti        $v0, $v1, 0x191 */
	.word	0x08005002	/* j           func_80014008 */
	.word	0x36730001	/* ori         $s3, $s3, 0x1 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x28620231	/* slti        $v0, $v1, 0x231 */
	.word	0x08005002	/* j           func_80014008 */
	.word	0x36730040	/* ori         $s3, $s3, 0x40 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x08005002	/* j           func_80014008 */
	.word	0x36730002	/* ori         $s3, $s3, 0x2 */
	.word	0x36730003	/* ori         $s3, $s3, 0x3 */
	.globl	func_80014008
func_80014008:
	.word	0x92020012	/* lbu         $v0, 0x12($s0) */
	.word	0x86030006	/* lh          $v1, 0x6($s0) */
	.word	0x00000000	/* nop */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x28620121	/* slti        $v0, $v1, 0x121 */
	.word	0x28620101	/* slti        $v0, $v1, 0x101 */
	.word	0x14400002	/* bnez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x36730024	/* ori         $s3, $s3, 0x24 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A0	/* lw          $v0, -0x5C60($v0) */
	.word	0x00000000	/* nop */
	.word	0x8C420010	/* lw          $v0, 0x10($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x02602021	/* addu        $a0, $s3, $zero */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x24A5A414	/* addiu       $a1, $a1, -0x5BEC */
	.word	0x0C005FBC	/* jal         func_80017EF0 */
	.word	0x24060014	/* addiu       $a2, $zero, 0x14 */
	.word	0x8FBF0020	/* lw          $ra, 0x20($sp) */
	.word	0x02001021	/* addu        $v0, $s0, $zero */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x8FB3001C	/* lw          $s3, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.globl	vcd_GetDispEnv
vcd_GetDispEnv:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x2484A414	/* addiu       $a0, $a0, -0x5BEC */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x0C005FBC	/* jal         func_80017EF0 */
	.word	0x24060014	/* addiu       $a2, $zero, 0x14 */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x02001021	/* addu        $v0, $s0, $zero */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_GetODE
vcd_GetODE:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3A0	/* lw          $v0, -0x5C60($v0) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x8C420038	/* lw          $v0, 0x38($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00000000	/* nop */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x000217C2	/* srl         $v0, $v0, 31 */
	.globl	vcd_SetTexWindow
vcd_SetTexWindow:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x00A02021	/* addu        $a0, $a1, $zero */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0x0C0051CD	/* jal         func_80014734 */
	.word	0xA2020003	/* sb          $v0, 0x3($s0) */
	.word	0xAE020004	/* sw          $v0, 0x4($s0) */
	.word	0xAE000008	/* sw          $zero, 0x8($s0) */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_SetDrawArea
vcd_SetDrawArea:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808821	/* addu        $s1, $a0, $zero */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0xA2220003	/* sb          $v0, 0x3($s1) */
	.word	0x00A08021	/* addu        $s0, $a1, $zero */
	.word	0x86040000	/* lh          $a0, 0x0($s0) */
	.word	0x86050002	/* lh          $a1, 0x2($s0) */
	.word	0x0C005155	/* jal         func_80014554 */
	.word	0x00000000	/* nop */
	.word	0xAE220004	/* sw          $v0, 0x4($s1) */
	.word	0x96020004	/* lhu         $v0, 0x4($s0) */
	.word	0x96040000	/* lhu         $a0, 0x0($s0) */
	.word	0x96050002	/* lhu         $a1, 0x2($s0) */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x96020006	/* lhu         $v0, 0x6($s0) */
	.word	0x2484FFFF	/* addiu       $a0, $a0, -0x1 */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0x24A5FFFF	/* addiu       $a1, $a1, -0x1 */
	.word	0x00042400	/* sll         $a0, $a0, 16 */
	.word	0x00042403	/* sra         $a0, $a0, 16 */
	.word	0x00052C00	/* sll         $a1, $a1, 16 */
	.word	0x0C005188	/* jal         func_80014620 */
	.word	0x00052C03	/* sra         $a1, $a1, 16 */
	.word	0xAE220008	/* sw          $v0, 0x8($s1) */
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_SetDrawOffset
vcd_SetDrawOffset:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0xA2020003	/* sb          $v0, 0x3($s0) */
	.word	0x84A40000	/* lh          $a0, 0x0($a1) */
	.word	0x84A50002	/* lh          $a1, 0x2($a1) */
	.word	0x0C0051BB	/* jal         func_800146EC */
	.word	0x00000000	/* nop */
	.word	0xAE020004	/* sw          $v0, 0x4($s0) */
	.word	0xAE000008	/* sw          $zero, 0x8($s0) */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_SetPriority
vcd_SetPriority:
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0xA0820003	/* sb          $v0, 0x3($a0) */
	.word	0x10A00002	/* beqz        $a1, . + 4 + (0x2 << 2) */
	.word	0x3C03E600	/* lui         $v1, 0xE600 */
	.word	0x34630002	/* ori         $v1, $v1, 0x2 */
	.word	0x0006102B	/* sltu        $v0, $zero, $a2 */
	.word	0x00621025	/* or          $v0, $v1, $v0 */
	.word	0xAC820004	/* sw          $v0, 0x4($a0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC800008	/* sw          $zero, 0x8($a0) */
	.globl	vcd_SetDrawMode
vcd_SetDrawMode:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0x00A02021	/* addu        $a0, $a1, $zero */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x00C02821	/* addu        $a1, $a2, $zero */
	.word	0x8FB10030	/* lw          $s1, 0x30($sp) */
	.word	0x30E6FFFF	/* andi        $a2, $a3, 0xFFFF */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0x0C00513E	/* jal         func_800144F8 */
	.word	0xA2020003	/* sb          $v0, 0x3($s0) */
	.word	0xAE020004	/* sw          $v0, 0x4($s0) */
	.word	0x0C0051CD	/* jal         func_80014734 */
	.word	0x02202021	/* addu        $a0, $s1, $zero */
	.word	0xAE020008	/* sw          $v0, 0x8($s0) */
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd_SetDrawEnv
vcd_SetDrawEnv:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0x00A08021	/* addu        $s0, $a1, $zero */
	.word	0xAFBF0020	/* sw          $ra, 0x20($sp) */
	.word	0x00808821	/* addu        $s1, $a0, $zero */
	.word	0x86040000	/* lh          $a0, 0x0($s0) */
	.word	0x86050002	/* lh          $a1, 0x2($s0) */
	.word	0x0C005155	/* jal         func_80014554 */
	.word	0x00000000	/* nop */
	.word	0xAE220004	/* sw          $v0, 0x4($s1) */
	.word	0x96020000	/* lhu         $v0, 0x0($s0) */
	.word	0x96040004	/* lhu         $a0, 0x4($s0) */
	.word	0x96050002	/* lhu         $a1, 0x2($s0) */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x96020006	/* lhu         $v0, 0x6($s0) */
	.word	0x2484FFFF	/* addiu       $a0, $a0, -0x1 */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0x24A5FFFF	/* addiu       $a1, $a1, -0x1 */
	.word	0x00042400	/* sll         $a0, $a0, 16 */
	.word	0x00042403	/* sra         $a0, $a0, 16 */
	.word	0x00052C00	/* sll         $a1, $a1, 16 */
	.word	0x0C005188	/* jal         func_80014620 */
	.word	0x00052C03	/* sra         $a1, $a1, 16 */
	.word	0xAE220008	/* sw          $v0, 0x8($s1) */
	.word	0x8605000A	/* lh          $a1, 0xA($s0) */
	.word	0x86040008	/* lh          $a0, 0x8($s0) */
	.word	0x0C0051BB	/* jal         func_800146EC */
	.word	0x00000000	/* nop */
	.word	0xAE22000C	/* sw          $v0, 0xC($s1) */
	.word	0x96060014	/* lhu         $a2, 0x14($s0) */
	.word	0x92050016	/* lbu         $a1, 0x16($s0) */
	.word	0x92040017	/* lbu         $a0, 0x17($s0) */
	.word	0x0C00513E	/* jal         func_800144F8 */
	.word	0x00000000	/* nop */
	.word	0x2604000C	/* addiu       $a0, $s0, 0xC */
	.word	0x0C0051CD	/* jal         func_80014734 */
	.word	0xAE220010	/* sw          $v0, 0x10($s1) */
	.word	0xAE220014	/* sw          $v0, 0x14($s1) */
	.word	0x3C02E600	/* lui         $v0, 0xE600 */
	.word	0xAE220018	/* sw          $v0, 0x18($s1) */
	.word	0x92020018	/* lbu         $v0, 0x18($s0) */
	.word	0x00000000	/* nop */
	.word	0x10400075	/* beqz        $v0, . + 4 + (0x75 << 2) */
	.word	0x24080007	/* addiu       $t0, $zero, 0x7 */
	.word	0x96020000	/* lhu         $v0, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0xA7A20010	/* sh          $v0, 0x10($sp) */
	.word	0x96020002	/* lhu         $v0, 0x2($s0) */
	.word	0x00000000	/* nop */
	.word	0xA7A20012	/* sh          $v0, 0x12($sp) */
	.word	0x96020004	/* lhu         $v0, 0x4($s0) */
	.word	0x00000000	/* nop */
	.word	0xA7A20014	/* sh          $v0, 0x14($sp) */
	.word	0x96030006	/* lhu         $v1, 0x6($s0) */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0xA7A30016	/* sh          $v1, 0x16($sp) */
	.word	0x00021C03	/* sra         $v1, $v0, 16 */
	.word	0x0460000D	/* bltz        $v1, . + 4 + (0xD << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A3AC	/* addiu       $v0, $v0, -0x5C54 */
	.word	0x94420000	/* lhu         $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x2444FFFF	/* addiu       $a0, $v0, -0x1 */
	.word	0x0083102A	/* slt         $v0, $a0, $v1 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x00601021	/* addu        $v0, $v1, $zero */
	.word	0x00801821	/* addu        $v1, $a0, $zero */
	.word	0x00601021	/* addu        $v0, $v1, $zero */
	.word	0x87A30016	/* lh          $v1, 0x16($sp) */
	.word	0x00000000	/* nop */
	.word	0x0460000E	/* bltz        $v1, . + 4 + (0xE << 2) */
	.word	0xA7A20014	/* sh          $v0, 0x14($sp) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A3AE	/* addiu       $v0, $v0, -0x5C52 */
	.word	0x94420000	/* lhu         $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x2444FFFF	/* addiu       $a0, $v0, -0x1 */
	.word	0x0083102A	/* slt         $v0, $a0, $v1 */
	.word	0x10400005	/* beqz        $v0, . + 4 + (0x5 << 2) */
	.word	0x00601021	/* addu        $v0, $v1, $zero */
	.word	0x00801821	/* addu        $v1, $a0, $zero */
	.word	0x080050F0	/* j           func_800143C0 */
	.word	0x00601021	/* addu        $v0, $v1, $zero */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.globl	func_800143C0
func_800143C0:
	.word	0x97A30010	/* lhu         $v1, 0x10($sp) */
	.word	0xA7A20016	/* sh          $v0, 0x16($sp) */
	.word	0x3062003F	/* andi        $v0, $v1, 0x3F */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x00083080	/* sll         $a2, $t0, 2 */
	.word	0x97A20014	/* lhu         $v0, 0x14($sp) */
	.word	0x00000000	/* nop */
	.word	0x3042003F	/* andi        $v0, $v0, 0x3F */
	.word	0x10400028	/* beqz        $v0, . + 4 + (0x28 << 2) */
	.word	0x00082880	/* sll         $a1, $t0, 2 */
	.word	0x96020008	/* lhu         $v0, 0x8($s0) */
	.word	0x3C046000	/* lui         $a0, 0x6000 */
	.word	0x00621023	/* subu        $v0, $v1, $v0 */
	.word	0xA7A20010	/* sh          $v0, 0x10($sp) */
	.word	0x9603000A	/* lhu         $v1, 0xA($s0) */
	.word	0x97A20012	/* lhu         $v0, 0x12($sp) */
	.word	0x00D13021	/* addu        $a2, $a2, $s1 */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0xA7A20012	/* sh          $v0, 0x12($sp) */
	.word	0x9203001A	/* lbu         $v1, 0x1A($s0) */
	.word	0x9202001B	/* lbu         $v0, 0x1B($s0) */
	.word	0x00031A00	/* sll         $v1, $v1, 8 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x92040019	/* lbu         $a0, 0x19($s0) */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0xACC20000	/* sw          $v0, 0x0($a2) */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0x8FA20010	/* lw          $v0, 0x10($sp) */
	.word	0x00082880	/* sll         $a1, $t0, 2 */
	.word	0x00B12821	/* addu        $a1, $a1, $s1 */
	.word	0xACA20000	/* sw          $v0, 0x0($a1) */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0x8FA30014	/* lw          $v1, 0x14($sp) */
	.word	0x00081080	/* sll         $v0, $t0, 2 */
	.word	0x00511021	/* addu        $v0, $v0, $s1 */
	.word	0xAC430000	/* sw          $v1, 0x0($v0) */
	.word	0x97A20010	/* lhu         $v0, 0x10($sp) */
	.word	0x96030008	/* lhu         $v1, 0x8($s0) */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0xA7A20010	/* sh          $v0, 0x10($sp) */
	.word	0x9603000A	/* lhu         $v1, 0xA($s0) */
	.word	0x97A20012	/* lhu         $v0, 0x12($sp) */
	.word	0x00000000	/* nop */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x08005137	/* j           func_800144DC */
	.word	0xA7A20012	/* sh          $v0, 0x12($sp) */
	.word	0x9203001A	/* lbu         $v1, 0x1A($s0) */
	.word	0x9202001B	/* lbu         $v0, 0x1B($s0) */
	.word	0x3C040200	/* lui         $a0, 0x200 */
	.word	0x00031A00	/* sll         $v1, $v1, 8 */
	.word	0x00641825	/* or          $v1, $v1, $a0 */
	.word	0x92040019	/* lbu         $a0, 0x19($s0) */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x00B12821	/* addu        $a1, $a1, $s1 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0xACA20000	/* sw          $v0, 0x0($a1) */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0x8FA20010	/* lw          $v0, 0x10($sp) */
	.word	0x00083080	/* sll         $a2, $t0, 2 */
	.word	0x00D13021	/* addu        $a2, $a2, $s1 */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0xACC20000	/* sw          $v0, 0x0($a2) */
	.word	0x8FA20014	/* lw          $v0, 0x14($sp) */
	.word	0x00083880	/* sll         $a3, $t0, 2 */
	.word	0x00F13821	/* addu        $a3, $a3, $s1 */
	.word	0x25080001	/* addiu       $t0, $t0, 0x1 */
	.word	0xACE20000	/* sw          $v0, 0x0($a3) */
	.globl	func_800144DC
func_800144DC:
	.word	0x2502FFFF	/* addiu       $v0, $t0, -0x1 */
	.word	0xA2220003	/* sb          $v0, 0x3($s1) */
	.word	0x8FBF0020	/* lw          $ra, 0x20($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.globl	vcd_get_mode
vcd_get_mode:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A3A8	/* addiu       $v0, $v0, -0x5C58 */
	.word	0x90420000	/* lbu         $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x10400008	/* beqz        $v0, . + 4 + (0x8 << 2) */
	.word	0x00000000	/* nop */
	.word	0x10A00002	/* beqz        $a1, . + 4 + (0x2 << 2) */
	.word	0x3C03E100	/* lui         $v1, 0xE100 */
	.word	0x34630800	/* ori         $v1, $v1, 0x800 */
	.word	0x10800009	/* beqz        $a0, . + 4 + (0x9 << 2) */
	.word	0x30C227FF	/* andi        $v0, $a2, 0x27FF */
	.word	0x08005153	/* j           func_8001454C */
	.word	0x34421000	/* ori         $v0, $v0, 0x1000 */
	.word	0x10A00002	/* beqz        $a1, . + 4 + (0x2 << 2) */
	.word	0x3C03E100	/* lui         $v1, 0xE100 */
	.word	0x34630200	/* ori         $v1, $v1, 0x200 */
	.word	0x10800002	/* beqz        $a0, . + 4 + (0x2 << 2) */
	.word	0x30C209FF	/* andi        $v0, $a2, 0x9FF */
	.word	0x34420400	/* ori         $v0, $v0, 0x400 */
	.globl	func_8001454C
func_8001454C:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00621025	/* or          $v0, $v1, $v0 */
	.globl	vcd_get_cs
vcd_get_cs:
	.word	0x00042400	/* sll         $a0, $a0, 16 */
	.word	0x00042403	/* sra         $a0, $a0, 16 */
	.word	0x0480000D	/* bltz        $a0, . + 4 + (0xD << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A3AC	/* addiu       $v0, $v0, -0x5C54 */
	.word	0x94420000	/* lhu         $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x2446FFFF	/* addiu       $a2, $v0, -0x1 */
	.word	0x00C4102A	/* slt         $v0, $a2, $a0 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x00801021	/* addu        $v0, $a0, $zero */
	.word	0x00C02021	/* addu        $a0, $a2, $zero */
	.word	0x00801021	/* addu        $v0, $a0, $zero */
	.word	0x00402021	/* addu        $a0, $v0, $zero */
	.word	0x00051400	/* sll         $v0, $a1, 16 */
	.word	0x00021C03	/* sra         $v1, $v0, 16 */
	.word	0x0460000D	/* bltz        $v1, . + 4 + (0xD << 2) */
	.word	0x00002821	/* addu        $a1, $zero, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A3AE	/* addiu       $v0, $v0, -0x5C52 */
	.word	0x94420000	/* lhu         $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x2445FFFF	/* addiu       $a1, $v0, -0x1 */
	.word	0x00A3102A	/* slt         $v0, $a1, $v1 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x00A01821	/* addu        $v1, $a1, $zero */
	.word	0x00602821	/* addu        $a1, $v1, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A3A8	/* addiu       $v0, $v0, -0x5C58 */
	.word	0x90420000	/* lbu         $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x30A30FFF	/* andi        $v1, $a1, 0xFFF */
	.word	0x30A303FF	/* andi        $v1, $a1, 0x3FF */
	.word	0x00031A80	/* sll         $v1, $v1, 10 */
	.word	0x08005184	/* j           func_80014610 */
	.word	0x308203FF	/* andi        $v0, $a0, 0x3FF */
	.word	0x00031B00	/* sll         $v1, $v1, 12 */
	.word	0x30820FFF	/* andi        $v0, $a0, 0xFFF */
	.globl	func_80014610
func_80014610:
	.word	0x3C04E300	/* lui         $a0, 0xE300 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00621025	/* or          $v0, $v1, $v0 */
	.globl	vcd_get_ce
vcd_get_ce:
	.word	0x00042400	/* sll         $a0, $a0, 16 */
	.word	0x00042403	/* sra         $a0, $a0, 16 */
	.word	0x0480000D	/* bltz        $a0, . + 4 + (0xD << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A3AC	/* addiu       $v0, $v0, -0x5C54 */
	.word	0x94420000	/* lhu         $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x2446FFFF	/* addiu       $a2, $v0, -0x1 */
	.word	0x00C4102A	/* slt         $v0, $a2, $a0 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x00801021	/* addu        $v0, $a0, $zero */
	.word	0x00C02021	/* addu        $a0, $a2, $zero */
	.word	0x00801021	/* addu        $v0, $a0, $zero */
	.word	0x00402021	/* addu        $a0, $v0, $zero */
	.word	0x00051400	/* sll         $v0, $a1, 16 */
	.word	0x00021C03	/* sra         $v1, $v0, 16 */
	.word	0x0460000D	/* bltz        $v1, . + 4 + (0xD << 2) */
	.word	0x00002821	/* addu        $a1, $zero, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A3AE	/* addiu       $v0, $v0, -0x5C52 */
	.word	0x94420000	/* lhu         $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x2445FFFF	/* addiu       $a1, $v0, -0x1 */
	.word	0x00A3102A	/* slt         $v0, $a1, $v1 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x00A01821	/* addu        $v1, $a1, $zero */
	.word	0x00602821	/* addu        $a1, $v1, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A3A8	/* addiu       $v0, $v0, -0x5C58 */
	.word	0x90420000	/* lbu         $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x30A30FFF	/* andi        $v1, $a1, 0xFFF */
	.word	0x30A303FF	/* andi        $v1, $a1, 0x3FF */
	.word	0x00031A80	/* sll         $v1, $v1, 10 */
	.word	0x080051B7	/* j           func_800146DC */
	.word	0x308203FF	/* andi        $v0, $a0, 0x3FF */
	.word	0x00031B00	/* sll         $v1, $v1, 12 */
	.word	0x30820FFF	/* andi        $v0, $a0, 0xFFF */
	.globl	func_800146DC
func_800146DC:
	.word	0x3C04E400	/* lui         $a0, 0xE400 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00621025	/* or          $v0, $v1, $v0 */
	.globl	vcd_get_ofs
vcd_get_ofs:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A3A8	/* addiu       $v0, $v0, -0x5C58 */
	.word	0x90420000	/* lbu         $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0x2C420002	/* sltiu       $v0, $v0, 0x2 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x30A30FFF	/* andi        $v1, $a1, 0xFFF */
	.word	0x30A307FF	/* andi        $v1, $a1, 0x7FF */
	.word	0x00031AC0	/* sll         $v1, $v1, 11 */
	.word	0x080051C9	/* j           func_80014724 */
	.word	0x308207FF	/* andi        $v0, $a0, 0x7FF */
	.word	0x00031B00	/* sll         $v1, $v1, 12 */
	.word	0x30820FFF	/* andi        $v0, $a0, 0xFFF */
	.globl	func_80014724
func_80014724:
	.word	0x3C04E500	/* lui         $a0, 0xE500 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00621025	/* or          $v0, $v1, $v0 */
	.globl	vcd_get_tw
vcd_get_tw:
	.word	0x14800003	/* bnez        $a0, . + 4 + (0x3 << 2) */
	.word	0x27BDFFF0	/* addiu       $sp, $sp, -0x10 */
	.word	0x080051EB	/* j           func_800147AC */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x90850000	/* lbu         $a1, 0x0($a0) */
	.word	0x00000000	/* nop */
	.word	0x000528C2	/* srl         $a1, $a1, 3 */
	.word	0xAFA50000	/* sw          $a1, 0x0($sp) */
	.word	0x84860004	/* lh          $a2, 0x4($a0) */
	.word	0x00052A80	/* sll         $a1, $a1, 10 */
	.word	0x00063023	/* negu        $a2, $a2 */
	.word	0x30C600FF	/* andi        $a2, $a2, 0xFF */
	.word	0x000630C3	/* sra         $a2, $a2, 3 */
	.word	0xAFA60008	/* sw          $a2, 0x8($sp) */
	.word	0x90820002	/* lbu         $v0, 0x2($a0) */
	.word	0x00000000	/* nop */
	.word	0x000210C2	/* srl         $v0, $v0, 3 */
	.word	0xAFA20004	/* sw          $v0, 0x4($sp) */
	.word	0x84830006	/* lh          $v1, 0x6($a0) */
	.word	0x3C04E200	/* lui         $a0, 0xE200 */
	.word	0x00031823	/* negu        $v1, $v1 */
	.word	0x306300FF	/* andi        $v1, $v1, 0xFF */
	.word	0x00A42825	/* or          $a1, $a1, $a0 */
	.word	0x000318C3	/* sra         $v1, $v1, 3 */
	.word	0x000213C0	/* sll         $v0, $v0, 15 */
	.word	0x00451025	/* or          $v0, $v0, $a1 */
	.word	0x00032140	/* sll         $a0, $v1, 5 */
	.word	0x00441025	/* or          $v0, $v0, $a0 */
	.word	0x00461025	/* or          $v0, $v0, $a2 */
	.word	0xAFA3000C	/* sw          $v1, 0xC($sp) */
	.globl	func_800147AC
func_800147AC:
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0010	/* addiu       $sp, $sp, 0x10 */
	.globl	vcd_get_dx
vcd_get_dx:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A3A8	/* addiu       $v0, $v0, -0x5C58 */
	.word	0x90420000	/* lbu         $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x304300FF	/* andi        $v1, $v0, 0xFF */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x10620005	/* beq         $v1, $v0, . + 4 + (0x5 << 2) */
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0x1062000E	/* beq         $v1, $v0, . + 4 + (0xE << 2) */
	.word	0x00000000	/* nop */
	.word	0x0800521A	/* j           func_80014868 */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9042A3AB	/* lbu         $v0, -0x5C55($v0) */
	.word	0x00000000	/* nop */
	.word	0x1040001D	/* beqz        $v0, . + 4 + (0x1D << 2) */
	.word	0x24020400	/* addiu       $v0, $zero, 0x400 */
	.word	0x84830004	/* lh          $v1, 0x4($a0) */
	.word	0x84840000	/* lh          $a0, 0x0($a0) */
	.word	0x00000000	/* nop */
	.globl	func_80014804
func_80014804:
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x0800521C	/* j           func_80014870 */
	.word	0x00441023	/* subu        $v0, $v0, $a0 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x9042A3AB	/* lbu         $v0, -0x5C55($v0) */
	.word	0x00000000	/* nop */
	.word	0x1040000A	/* beqz        $v0, . + 4 + (0xA << 2) */
	.word	0x00000000	/* nop */
	.word	0x94820004	/* lhu         $v0, 0x4($a0) */
	.word	0x84840000	/* lh          $a0, 0x0($a0) */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021C03	/* sra         $v1, $v0, 16 */
	.word	0x000217C2	/* srl         $v0, $v0, 31 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x00031843	/* sra         $v1, $v1, 1 */
	.word	0x08005201	/* j           func_80014804 */
	.word	0x24020400	/* addiu       $v0, $zero, 0x400 */
	.word	0x94820000	/* lhu         $v0, 0x0($a0) */
	.word	0x00000000	/* nop */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021C03	/* sra         $v1, $v0, 16 */
	.word	0x000217C2	/* srl         $v0, $v0, 31 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x0800521C	/* j           func_80014870 */
	.word	0x00031043	/* sra         $v0, $v1, 1 */
	.globl	func_80014868
func_80014868:
	.word	0x84820000	/* lh          $v0, 0x0($a0) */
	.word	0x00000000	/* nop */
	.globl	func_80014870
func_80014870:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd__status
vcd__status:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A47C	/* lw          $v0, -0x5B84($v0) */
	.word	0x00000000	/* nop */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd__otc
vcd__otc:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00A08021	/* addu        $s0, $a1, $zero */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x8CA5A498	/* lw          $a1, -0x5B68($a1) */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x8CA20000	/* lw          $v0, 0x0($a1) */
	.word	0x3C030800	/* lui         $v1, 0x800 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xACA20000	/* sw          $v0, 0x0($a1) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A494	/* lw          $v0, -0x5B6C($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0xAC400000	/* sw          $zero, 0x0($v0) */
	.word	0x00101080	/* sll         $v0, $s0, 2 */
	.word	0x2442FFFC	/* addiu       $v0, $v0, -0x4 */
	.word	0x8C63A48C	/* lw          $v1, -0x5B74($v1) */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0xAC640000	/* sw          $a0, 0x0($v1) */
	.word	0x8C42A490	/* lw          $v0, -0x5B70($v0) */
	.word	0x3C031100	/* lui         $v1, 0x1100 */
	.word	0xAC500000	/* sw          $s0, 0x0($v0) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A494	/* lw          $v0, -0x5B6C($v0) */
	.word	0x34630002	/* ori         $v1, $v1, 0x2 */
	.word	0x0C005660	/* jal         func_80015980 */
	.word	0xAC430000	/* sw          $v1, 0x0($v0) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A494	/* lw          $v0, -0x5B6C($v0) */
	.word	0x3C030100	/* lui         $v1, 0x100 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x1040000E	/* beqz        $v0, . + 4 + (0xE << 2) */
	.word	0x02001021	/* addu        $v0, $s0, $zero */
	.word	0x3C110100	/* lui         $s1, 0x100 */
	.word	0x0C00566C	/* jal         func_800159B0 */
	.word	0x00000000	/* nop */
	.word	0x14400009	/* bnez        $v0, . + 4 + (0x9 << 2) */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A494	/* lw          $v0, -0x5B6C($v0) */
	.word	0x00000000	/* nop */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00511024	/* and         $v0, $v0, $s1 */
	.word	0x1440FFF5	/* bnez        $v0, . + 4 + (-0xB << 2) */
	.word	0x02001021	/* addu        $v0, $s0, $zero */
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.globl	vcd__clr
vcd__clr:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00804021	/* addu        $t0, $a0, $zero */
	.word	0x85030004	/* lh          $v1, 0x4($t0) */
	.word	0x00000000	/* nop */
	.word	0x0460000E	/* bltz        $v1, . + 4 + (0xE << 2) */
	.word	0x00A04821	/* addu        $t1, $a1, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A3AC	/* addiu       $v0, $v0, -0x5C54 */
	.word	0x94420000	/* lhu         $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x2444FFFF	/* addiu       $a0, $v0, -0x1 */
	.word	0x0083102A	/* slt         $v0, $a0, $v1 */
	.word	0x10400005	/* beqz        $v0, . + 4 + (0x5 << 2) */
	.word	0x00601021	/* addu        $v0, $v1, $zero */
	.word	0x00801821	/* addu        $v1, $a0, $zero */
	.word	0x08005272	/* j           func_800149C8 */
	.word	0x00601021	/* addu        $v0, $v1, $zero */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.globl	func_800149C8
func_800149C8:
	.word	0x85030006	/* lh          $v1, 0x6($t0) */
	.word	0x00000000	/* nop */
	.word	0x0460000D	/* bltz        $v1, . + 4 + (0xD << 2) */
	.word	0xA5020004	/* sh          $v0, 0x4($t0) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A3AE	/* addiu       $v0, $v0, -0x5C52 */
	.word	0x94420000	/* lhu         $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x2444FFFF	/* addiu       $a0, $v0, -0x1 */
	.word	0x0083102A	/* slt         $v0, $a0, $v1 */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x08005283	/* j           func_80014A0C */
	.word	0x00801821	/* addu        $v1, $a0, $zero */
	.word	0x00001821	/* addu        $v1, $zero, $zero */
	.globl	func_80014A0C
func_80014A0C:
	.word	0x95020000	/* lhu         $v0, 0x0($t0) */
	.word	0x00000000	/* nop */
	.word	0x3042003F	/* andi        $v0, $v0, 0x3F */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0xA5030006	/* sh          $v1, 0x6($t0) */
	.word	0x95020004	/* lhu         $v0, 0x4($t0) */
	.word	0x00000000	/* nop */
	.word	0x3042003F	/* andi        $v0, $v0, 0x3F */
	.word	0x10400034	/* beqz        $v0, . + 4 + (0x34 << 2) */
	.word	0x3C0204FF	/* lui         $v0, 0x4FF */
	.word	0x3C0400FF	/* lui         $a0, 0xFF */
	.word	0x3C068002	/* lui         $a2, 0x8002 */
	.word	0x24C6AA60	/* addiu       $a2, $a2, -0x55A0 */
	.word	0x3484FFFF	/* ori         $a0, $a0, 0xFFFF */
	.word	0x00C41024	/* and         $v0, $a2, $a0 */
	.word	0x3C030700	/* lui         $v1, 0x700 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC22AA40	/* sw          $v0, -0x55C0($at) */
	.word	0x3C02E600	/* lui         $v0, 0xE600 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC22AA50	/* sw          $v0, -0x55B0($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x3C10E300	/* lui         $s0, 0xE300 */
	.word	0xAC30AA44	/* sw          $s0, -0x55BC($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x3C05E4FF	/* lui         $a1, 0xE4FF */
	.word	0x34A5FFFF	/* ori         $a1, $a1, 0xFFFF */
	.word	0x3C11E500	/* lui         $s1, 0xE500 */
	.word	0xAC31AA4C	/* sw          $s1, -0x55B4($at) */
	.word	0xAC25AA48	/* sw          $a1, -0x55B8($at) */
	.word	0x3C026000	/* lui         $v0, 0x6000 */
	.word	0x01242024	/* and         $a0, $t1, $a0 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC24AA54	/* sw          $a0, -0x55AC($at) */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC22AA58	/* sw          $v0, -0x55A8($at) */
	.word	0x8D020004	/* lw          $v0, 0x4($t0) */
	.word	0x3C0703FF	/* lui         $a3, 0x3FF */
	.word	0x34E7FFFF	/* ori         $a3, $a3, 0xFFFF */
	.word	0xACC70000	/* sw          $a3, 0x0($a2) */
	.word	0xAC22AA5C	/* sw          $v0, -0x55A4($at) */
	.word	0x0C005447	/* jal         func_8001511C */
	.word	0x24040003	/* addiu       $a0, $zero, 0x3 */
	.word	0x00501025	/* or          $v0, $v0, $s0 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC22AA64	/* sw          $v0, -0x559C($at) */
	.word	0x0C005447	/* jal         func_8001511C */
	.word	0x24040004	/* addiu       $a0, $zero, 0x4 */
	.word	0x3C03E400	/* lui         $v1, 0xE400 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC22AA68	/* sw          $v0, -0x5598($at) */
	.word	0x0C005447	/* jal         func_8001511C */
	.word	0x24040005	/* addiu       $a0, $zero, 0x5 */
	.word	0x00511025	/* or          $v0, $v0, $s1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x080052D2	/* j           func_80014B48 */
	.word	0xAC22AA6C	/* sw          $v0, -0x5594($at) */
	.word	0x3442FFFF	/* ori         $v0, $v0, 0xFFFF */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC22AA40	/* sw          $v0, -0x55C0($at) */
	.word	0x3C02E600	/* lui         $v0, 0xE600 */
	.word	0x3C0300FF	/* lui         $v1, 0xFF */
	.word	0x3463FFFF	/* ori         $v1, $v1, 0xFFFF */
	.word	0xAC22AA44	/* sw          $v0, -0x55BC($at) */
	.word	0x3C020200	/* lui         $v0, 0x200 */
	.word	0x01231824	/* and         $v1, $t1, $v1 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC23AA48	/* sw          $v1, -0x55B8($at) */
	.word	0x8D020000	/* lw          $v0, 0x0($t0) */
	.word	0x00000000	/* nop */
	.word	0xAC22AA4C	/* sw          $v0, -0x55B4($at) */
	.word	0x8D020004	/* lw          $v0, 0x4($t0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC22AA50	/* sw          $v0, -0x55B0($at) */
	.globl	func_80014B48
func_80014B48:
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005436	/* jal         func_800150D8 */
	.word	0x2484AA40	/* addiu       $a0, $a0, -0x55C0 */
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.globl	vcd__dws
vcd__dws:
	.word	0x27BDFFC0	/* addiu       $sp, $sp, -0x40 */
	.word	0xAFB10024	/* sw          $s1, 0x24($sp) */
	.word	0xAFB20028	/* sw          $s2, 0x28($sp) */
	.word	0xAFBF0038	/* sw          $ra, 0x38($sp) */
	.word	0xAFB50034	/* sw          $s5, 0x34($sp) */
	.word	0xAFB40030	/* sw          $s4, 0x30($sp) */
	.word	0x00A09021	/* addu        $s2, $a1, $zero */
	.word	0x00808821	/* addu        $s1, $a0, $zero */
	.word	0xAFB3002C	/* sw          $s3, 0x2C($sp) */
	.word	0x0C005660	/* jal         func_80015980 */
	.word	0xAFB00020	/* sw          $s0, 0x20($sp) */
	.word	0x86240004	/* lh          $a0, 0x4($s1) */
	.word	0x0000A821	/* addu        $s5, $zero, $zero */
	.word	0x0480000D	/* bltz        $a0, . + 4 + (0xD << 2) */
	.word	0x00801821	/* addu        $v1, $a0, $zero */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x24A5A3AC	/* addiu       $a1, $a1, -0x5C54 */
	.word	0x94A20000	/* lhu         $v0, 0x0($a1) */
	.word	0x00000000	/* nop */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x0044102A	/* slt         $v0, $v0, $a0 */
	.word	0x10400005	/* beqz        $v0, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x94A30000	/* lhu         $v1, 0x0($a1) */
	.word	0x080052F7	/* j           func_80014BDC */
	.word	0x00000000	/* nop */
	.word	0x00001821	/* addu        $v1, $zero, $zero */
	.globl	func_80014BDC
func_80014BDC:
	.word	0x86250006	/* lh          $a1, 0x6($s1) */
	.word	0xA6230004	/* sh          $v1, 0x4($s1) */
	.word	0x04A0000E	/* bltz        $a1, . + 4 + (0xE << 2) */
	.word	0x00A01821	/* addu        $v1, $a1, $zero */
	.word	0x3C068002	/* lui         $a2, 0x8002 */
	.word	0x24C6A3AE	/* addiu       $a2, $a2, -0x5C52 */
	.word	0x94C20000	/* lhu         $v0, 0x0($a2) */
	.word	0x00000000	/* nop */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x0045102A	/* slt         $v0, $v0, $a1 */
	.word	0x10400006	/* beqz        $v0, . + 4 + (0x6 << 2) */
	.word	0x00602021	/* addu        $a0, $v1, $zero */
	.word	0x94C40000	/* lhu         $a0, 0x0($a2) */
	.word	0x00000000	/* nop */
	.word	0x0800530A	/* j           func_80014C28 */
	.word	0x00041400	/* sll         $v0, $a0, 16 */
	.word	0x00002021	/* addu        $a0, $zero, $zero */
	.word	0x00041400	/* sll         $v0, $a0, 16 */
	.globl	func_80014C28
func_80014C28:
	.word	0x86230004	/* lh          $v1, 0x4($s1) */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0xA6240006	/* sh          $a0, 0x6($s1) */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00022043	/* sra         $a0, $v0, 1 */
	.word	0x1C800003	/* bgtz        $a0, . + 4 + (0x3 << 2) */
	.word	0x00028143	/* sra         $s0, $v0, 5 */
	.word	0x08005366	/* j           func_80014D98 */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x02001821	/* addu        $v1, $s0, $zero */
	.word	0x00031100	/* sll         $v0, $v1, 4 */
	.word	0x00828023	/* subu        $s0, $a0, $v0 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A47C	/* lw          $v0, -0x5B84($v0) */
	.word	0x0060A021	/* addu        $s4, $v1, $zero */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x3C030400	/* lui         $v1, 0x400 */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x1440000E	/* bnez        $v0, . + 4 + (0xE << 2) */
	.word	0x3C04A000	/* lui         $a0, 0xA000 */
	.word	0x3C130400	/* lui         $s3, 0x400 */
	.word	0x0C00566C	/* jal         func_800159B0 */
	.word	0x00000000	/* nop */
	.word	0x14400040	/* bnez        $v0, . + 4 + (0x40 << 2) */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A47C	/* lw          $v0, -0x5B84($v0) */
	.word	0x00000000	/* nop */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00531024	/* and         $v0, $v0, $s3 */
	.word	0x1040FFF5	/* beqz        $v0, . + 4 + (-0xB << 2) */
	.word	0x3C04A000	/* lui         $a0, 0xA000 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A47C	/* lw          $v1, -0x5B84($v1) */
	.word	0x3C020400	/* lui         $v0, 0x400 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A478	/* lw          $v1, -0x5B88($v1) */
	.word	0x3C020100	/* lui         $v0, 0x100 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A478	/* lw          $v0, -0x5B88($v0) */
	.word	0x12A00002	/* beqz        $s5, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C04B000	/* lui         $a0, 0xB000 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A478	/* lw          $v1, -0x5B88($v1) */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A478	/* lw          $v1, -0x5B88($v1) */
	.word	0x8E220004	/* lw          $v0, 0x4($s1) */
	.word	0x00000000	/* nop */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x12020009	/* beq         $s0, $v0, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2404FFFF	/* addiu       $a0, $zero, -0x1 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A478	/* lw          $v0, -0x5B88($v0) */
	.word	0x8E430000	/* lw          $v1, 0x0($s2) */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0x26520004	/* addiu       $s2, $s2, 0x4 */
	.word	0x1604FFFA	/* bne         $s0, $a0, . + 4 + (-0x6 << 2) */
	.word	0xAC430000	/* sw          $v1, 0x0($v0) */
	.word	0x12800012	/* beqz        $s4, . + 4 + (0x12 << 2) */
	.word	0x3C030400	/* lui         $v1, 0x400 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A47C	/* lw          $v0, -0x5B84($v0) */
	.word	0x34630002	/* ori         $v1, $v1, 0x2 */
	.word	0xAC430000	/* sw          $v1, 0x0($v0) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A480	/* lw          $v0, -0x5B80($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0xAC520000	/* sw          $s2, 0x0($v0) */
	.word	0x8C63A484	/* lw          $v1, -0x5B7C($v1) */
	.word	0x00141400	/* sll         $v0, $s4, 16 */
	.word	0x34420010	/* ori         $v0, $v0, 0x10 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A488	/* lw          $v0, -0x5B78($v0) */
	.word	0x3C040100	/* lui         $a0, 0x100 */
	.word	0x34840201	/* ori         $a0, $a0, 0x201 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.globl	func_80014D98
func_80014D98:
	.word	0x8FBF0038	/* lw          $ra, 0x38($sp) */
	.word	0x8FB50034	/* lw          $s5, 0x34($sp) */
	.word	0x8FB40030	/* lw          $s4, 0x30($sp) */
	.word	0x8FB3002C	/* lw          $s3, 0x2C($sp) */
	.word	0x8FB20028	/* lw          $s2, 0x28($sp) */
	.word	0x8FB10024	/* lw          $s1, 0x24($sp) */
	.word	0x8FB00020	/* lw          $s0, 0x20($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0040	/* addiu       $sp, $sp, 0x40 */
	.globl	vcd__drs
vcd__drs:
	.word	0x27BDFFC8	/* addiu       $sp, $sp, -0x38 */
	.word	0xAFB10024	/* sw          $s1, 0x24($sp) */
	.word	0xAFB20028	/* sw          $s2, 0x28($sp) */
	.word	0xAFBF0034	/* sw          $ra, 0x34($sp) */
	.word	0xAFB40030	/* sw          $s4, 0x30($sp) */
	.word	0x00A09021	/* addu        $s2, $a1, $zero */
	.word	0x00808821	/* addu        $s1, $a0, $zero */
	.word	0xAFB3002C	/* sw          $s3, 0x2C($sp) */
	.word	0x0C005660	/* jal         func_80015980 */
	.word	0xAFB00020	/* sw          $s0, 0x20($sp) */
	.word	0x86240004	/* lh          $a0, 0x4($s1) */
	.word	0x00000000	/* nop */
	.word	0x0480000D	/* bltz        $a0, . + 4 + (0xD << 2) */
	.word	0x00801821	/* addu        $v1, $a0, $zero */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x24A5A3AC	/* addiu       $a1, $a1, -0x5C54 */
	.word	0x94A20000	/* lhu         $v0, 0x0($a1) */
	.word	0x00000000	/* nop */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x0044102A	/* slt         $v0, $v0, $a0 */
	.word	0x10400005	/* beqz        $v0, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x94A30000	/* lhu         $v1, 0x0($a1) */
	.word	0x0800538A	/* j           func_80014E28 */
	.word	0x00000000	/* nop */
	.word	0x00001821	/* addu        $v1, $zero, $zero */
	.globl	func_80014E28
func_80014E28:
	.word	0x86250006	/* lh          $a1, 0x6($s1) */
	.word	0xA6230004	/* sh          $v1, 0x4($s1) */
	.word	0x04A0000E	/* bltz        $a1, . + 4 + (0xE << 2) */
	.word	0x00A01821	/* addu        $v1, $a1, $zero */
	.word	0x3C068002	/* lui         $a2, 0x8002 */
	.word	0x24C6A3AE	/* addiu       $a2, $a2, -0x5C52 */
	.word	0x94C20000	/* lhu         $v0, 0x0($a2) */
	.word	0x00000000	/* nop */
	.word	0x00021400	/* sll         $v0, $v0, 16 */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x0045102A	/* slt         $v0, $v0, $a1 */
	.word	0x10400006	/* beqz        $v0, . + 4 + (0x6 << 2) */
	.word	0x00602021	/* addu        $a0, $v1, $zero */
	.word	0x94C40000	/* lhu         $a0, 0x0($a2) */
	.word	0x00000000	/* nop */
	.word	0x0800539D	/* j           func_80014E74 */
	.word	0x00041400	/* sll         $v0, $a0, 16 */
	.word	0x00002021	/* addu        $a0, $zero, $zero */
	.word	0x00041400	/* sll         $v0, $a0, 16 */
	.globl	func_80014E74
func_80014E74:
	.word	0x86230004	/* lh          $v1, 0x4($s1) */
	.word	0x00021403	/* sra         $v0, $v0, 16 */
	.word	0x00620018	/* mult        $v1, $v0 */
	.word	0xA6240006	/* sh          $a0, 0x6($s1) */
	.word	0x00001012	/* mflo        $v0 */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0x00021FC2	/* srl         $v1, $v0, 31 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00022043	/* sra         $a0, $v0, 1 */
	.word	0x1C800003	/* bgtz        $a0, . + 4 + (0x3 << 2) */
	.word	0x00028143	/* sra         $s0, $v0, 5 */
	.word	0x0800540E	/* j           func_80015038 */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x02001821	/* addu        $v1, $s0, $zero */
	.word	0x00031100	/* sll         $v0, $v1, 4 */
	.word	0x00828023	/* subu        $s0, $a0, $v0 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A47C	/* lw          $v0, -0x5B84($v0) */
	.word	0x0060A021	/* addu        $s4, $v1, $zero */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x3C030400	/* lui         $v1, 0x400 */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x1440000E	/* bnez        $v0, . + 4 + (0xE << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C130400	/* lui         $s3, 0x400 */
	.word	0x0C00566C	/* jal         func_800159B0 */
	.word	0x00000000	/* nop */
	.word	0x14400055	/* bnez        $v0, . + 4 + (0x55 << 2) */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A47C	/* lw          $v0, -0x5B84($v0) */
	.word	0x00000000	/* nop */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00531024	/* and         $v0, $v0, $s3 */
	.word	0x1040FFF5	/* beqz        $v0, . + 4 + (-0xB << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A47C	/* lw          $v1, -0x5B84($v1) */
	.word	0x3C020400	/* lui         $v0, 0x400 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A478	/* lw          $v1, -0x5B88($v1) */
	.word	0x3C020100	/* lui         $v0, 0x100 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A478	/* lw          $v1, -0x5B88($v1) */
	.word	0x3C02C000	/* lui         $v0, 0xC000 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A478	/* lw          $v1, -0x5B88($v1) */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x00000000	/* nop */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A478	/* lw          $v1, -0x5B88($v1) */
	.word	0x8E220004	/* lw          $v0, 0x4($s1) */
	.word	0x00000000	/* nop */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A47C	/* lw          $v0, -0x5B84($v0) */
	.word	0x3C030800	/* lui         $v1, 0x800 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x1440000E	/* bnez        $v0, . + 4 + (0xE << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C110800	/* lui         $s1, 0x800 */
	.word	0x0C00566C	/* jal         func_800159B0 */
	.word	0x00000000	/* nop */
	.word	0x1440002A	/* bnez        $v0, . + 4 + (0x2A << 2) */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A47C	/* lw          $v0, -0x5B84($v0) */
	.word	0x00000000	/* nop */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00511024	/* and         $v0, $v0, $s1 */
	.word	0x1040FFF5	/* beqz        $v0, . + 4 + (-0xB << 2) */
	.word	0x00000000	/* nop */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x1202000A	/* beq         $s0, $v0, . + 4 + (0xA << 2) */
	.word	0x00000000	/* nop */
	.word	0x2403FFFF	/* addiu       $v1, $zero, -0x1 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A478	/* lw          $v0, -0x5B88($v0) */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0xAE420000	/* sw          $v0, 0x0($s2) */
	.word	0x1603FFF9	/* bne         $s0, $v1, . + 4 + (-0x7 << 2) */
	.word	0x26520004	/* addiu       $s2, $s2, 0x4 */
	.word	0x12800012	/* beqz        $s4, . + 4 + (0x12 << 2) */
	.word	0x3C030400	/* lui         $v1, 0x400 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A47C	/* lw          $v0, -0x5B84($v0) */
	.word	0x34630003	/* ori         $v1, $v1, 0x3 */
	.word	0xAC430000	/* sw          $v1, 0x0($v0) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A480	/* lw          $v0, -0x5B80($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0xAC520000	/* sw          $s2, 0x0($v0) */
	.word	0x8C63A484	/* lw          $v1, -0x5B7C($v1) */
	.word	0x00141400	/* sll         $v0, $s4, 16 */
	.word	0x34420010	/* ori         $v0, $v0, 0x10 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A488	/* lw          $v0, -0x5B78($v0) */
	.word	0x3C040100	/* lui         $a0, 0x100 */
	.word	0x34840200	/* ori         $a0, $a0, 0x200 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.globl	func_80015038
func_80015038:
	.word	0x8FBF0034	/* lw          $ra, 0x34($sp) */
	.word	0x8FB40030	/* lw          $s4, 0x30($sp) */
	.word	0x8FB3002C	/* lw          $s3, 0x2C($sp) */
	.word	0x8FB20028	/* lw          $s2, 0x28($sp) */
	.word	0x8FB10024	/* lw          $s1, 0x24($sp) */
	.word	0x8FB00020	/* lw          $s0, 0x20($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0038	/* addiu       $sp, $sp, 0x38 */
	.globl	vcd__ctl
vcd__ctl:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A47C	/* lw          $v0, -0x5B84($v0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x00041602	/* srl         $v0, $a0, 24 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA024AA80	/* sb          $a0, -0x5580($at) */
	.globl	vcd__getctl
vcd__getctl:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x9042AA80	/* lbu         $v0, -0x5580($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd__cwb
vcd__cwb:
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A47C	/* lw          $v1, -0x5B84($v1) */
	.word	0x3C020400	/* lui         $v0, 0x400 */
	.word	0x27BDFFF8	/* addiu       $sp, $sp, -0x8 */
	.word	0x24A6FFFF	/* addiu       $a2, $a1, -0x1 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x10A0000A	/* beqz        $a1, . + 4 + (0xA << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x2405FFFF	/* addiu       $a1, $zero, -0x1 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A478	/* lw          $v0, -0x5B88($v0) */
	.word	0x8C830000	/* lw          $v1, 0x0($a0) */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x24C6FFFF	/* addiu       $a2, $a2, -0x1 */
	.word	0xAC430000	/* sw          $v1, 0x0($v0) */
	.word	0x14C5FFF9	/* bne         $a2, $a1, . + 4 + (-0x7 << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0008	/* addiu       $sp, $sp, 0x8 */
	.globl	vcd__cwc
vcd__cwc:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A47C	/* lw          $v0, -0x5B84($v0) */
	.word	0x3C030400	/* lui         $v1, 0x400 */
	.word	0x34630002	/* ori         $v1, $v1, 0x2 */
	.word	0xAC430000	/* sw          $v1, 0x0($v0) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A480	/* lw          $v0, -0x5B80($v0) */
	.word	0x3C030100	/* lui         $v1, 0x100 */
	.word	0xAC440000	/* sw          $a0, 0x0($v0) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A484	/* lw          $v0, -0x5B7C($v0) */
	.word	0x34630401	/* ori         $v1, $v1, 0x401 */
	.word	0xAC400000	/* sw          $zero, 0x0($v0) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A488	/* lw          $v0, -0x5B78($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC430000	/* sw          $v1, 0x0($v0) */
	.globl	vcd__param
vcd__param:
	.word	0x3C021000	/* lui         $v0, 0x1000 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A47C	/* lw          $v1, -0x5B84($v1) */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0xAC640000	/* sw          $a0, 0x0($v1) */
	.word	0x8C42A478	/* lw          $v0, -0x5B88($v0) */
	.word	0x3C0300FF	/* lui         $v1, 0xFF */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x3463FFFF	/* ori         $v1, $v1, 0xFFFF */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.globl	vcd__addque
vcd__addque:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x00C03821	/* addu        $a3, $a2, $zero */
	.word	0x0C00545C	/* jal         func_80015170 */
	.word	0x00003021	/* addu        $a2, $zero, $zero */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd__addque2
vcd__addque2:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFB3001C	/* sw          $s3, 0x1C($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0x00C08821	/* addu        $s1, $a2, $zero */
	.word	0x00A08021	/* addu        $s0, $a1, $zero */
	.word	0x00809821	/* addu        $s3, $a0, $zero */
	.word	0xAFBF0020	/* sw          $ra, 0x20($sp) */
	.word	0x0C005660	/* jal         func_80015980 */
	.word	0x00E09021	/* addu        $s2, $a3, $zero */
	.word	0x0800546F	/* j           func_800151BC */
	.word	0x00000000	/* nop */
	.word	0x0C00566C	/* jal         func_800159B0 */
	.word	0x00000000	/* nop */
	.word	0x1440009A	/* bnez        $v0, . + 4 + (0x9A << 2) */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x0C00550D	/* jal         func_80015434 */
	.word	0x00000000	/* nop */
	.globl	func_800151BC
func_800151BC:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4AC	/* lw          $v0, -0x5B54($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4B0	/* lw          $v1, -0x5B50($v1) */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0x3042003F	/* andi        $v0, $v0, 0x3F */
	.word	0x1043FFF3	/* beq         $v0, $v1, . + 4 + (-0xD << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C00493E	/* jal         func_800124F8 */
	.word	0x00002021	/* addu        $a0, $zero, $zero */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x2463A3B0	/* addiu       $v1, $v1, -0x5C50 */
	.word	0x24040001	/* addiu       $a0, $zero, 0x1 */
	.word	0xAC640000	/* sw          $a0, 0x0($v1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x9063A3A9	/* lbu         $v1, -0x5C57($v1) */
	.word	0xAC22A4B4	/* sw          $v0, -0x5B4C($at) */
	.word	0x10600015	/* beqz        $v1, . + 4 + (0x15 << 2) */
	.word	0x3C040400	/* lui         $a0, 0x400 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4AC	/* lw          $v1, -0x5B54($v1) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4B0	/* lw          $v0, -0x5B50($v0) */
	.word	0x00000000	/* nop */
	.word	0x14620024	/* bne         $v1, $v0, . + 4 + (0x24 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A488	/* lw          $v0, -0x5B78($v0) */
	.word	0x3C030100	/* lui         $v1, 0x100 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x1440001C	/* bnez        $v0, . + 4 + (0x1C << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3B4	/* lw          $v0, -0x5C4C($v0) */
	.word	0x00000000	/* nop */
	.word	0x14400017	/* bnez        $v0, . + 4 + (0x17 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A47C	/* lw          $v1, -0x5B84($v1) */
	.word	0x00000000	/* nop */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0x00441024	/* and         $v0, $v0, $a0 */
	.word	0x1040FFFC	/* beqz        $v0, . + 4 + (-0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x0260F809	/* jalr        $s3 */
	.word	0x02402821	/* addu        $a1, $s2, $zero */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A49C	/* addiu       $v0, $v0, -0x5B64 */
	.word	0x8C84A4B4	/* lw          $a0, -0x5B4C($a0) */
	.word	0xAC530000	/* sw          $s3, 0x0($v0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC30A4A0	/* sw          $s0, -0x5B60($at) */
	.word	0x0C00493E	/* jal         func_800124F8 */
	.word	0xAC32A4A4	/* sw          $s2, -0x5B5C($at) */
	.word	0x08005506	/* j           func_80015418 */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x3C058001	/* lui         $a1, 0x8001 */
	.word	0x24A55434	/* addiu       $a1, $a1, 0x5434 */
	.word	0x0C0048F8	/* jal         func_800123E0 */
	.word	0x24040002	/* addiu       $a0, $zero, 0x2 */
	.word	0x1220002A	/* beqz        $s1, . + 4 + (0x2A << 2) */
	.word	0x00003021	/* addu        $a2, $zero, $zero */
	.word	0x3C088002	/* lui         $t0, 0x8002 */
	.word	0x25086FBC	/* addiu       $t0, $t0, 0x6FBC */
	.word	0x02003821	/* addu        $a3, $s0, $zero */
	.word	0x02201021	/* addu        $v0, $s1, $zero */
	.globl	func_800152DC
func_800152DC:
	.word	0x04410002	/* bgez        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24420003	/* addiu       $v0, $v0, 0x3 */
	.word	0x00021083	/* sra         $v0, $v0, 2 */
	.word	0x00C2102A	/* slt         $v0, $a2, $v0 */
	.word	0x1040000E	/* beqz        $v0, . + 4 + (0xE << 2) */
	.word	0x00062080	/* sll         $a0, $a2, 2 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4AC	/* lw          $v1, -0x5B54($v1) */
	.word	0x8CE50000	/* lw          $a1, 0x0($a3) */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021140	/* sll         $v0, $v0, 5 */
	.word	0x00481021	/* addu        $v0, $v0, $t0 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x24E70004	/* addiu       $a3, $a3, 0x4 */
	.word	0x24C60001	/* addiu       $a2, $a2, 0x1 */
	.word	0xAC850000	/* sw          $a1, 0x0($a0) */
	.word	0x080054B7	/* j           func_800152DC */
	.word	0x02201021	/* addu        $v0, $s1, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4AC	/* lw          $v0, -0x5B54($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4AC	/* lw          $v1, -0x5B54($v1) */
	.word	0x00022040	/* sll         $a0, $v0, 1 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x24636FBC	/* addiu       $v1, $v1, 0x6FBC */
	.word	0x00021140	/* sll         $v0, $v0, 5 */
	.word	0x00042140	/* sll         $a0, $a0, 5 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00240821	/* addu        $at, $at, $a0 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x080054E4	/* j           func_80015390 */
	.word	0xAC226FB4	/* sw          $v0, 0x6FB4($at) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4AC	/* lw          $v1, -0x5B54($v1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021140	/* sll         $v0, $v0, 5 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xAC306FB4	/* sw          $s0, 0x6FB4($at) */
	.globl	func_80015390
func_80015390:
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4AC	/* lw          $v1, -0x5B54($v1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021140	/* sll         $v0, $v0, 5 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xAC326FB8	/* sw          $s2, 0x6FB8($at) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4AC	/* lw          $v1, -0x5B54($v1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021140	/* sll         $v0, $v0, 5 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0xAC336FB0	/* sw          $s3, 0x6FB0($at) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4AC	/* lw          $v0, -0x5B54($v0) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0x3042003F	/* andi        $v0, $v0, 0x3F */
	.word	0x8C84A4B4	/* lw          $a0, -0x5B4C($a0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x0C00493E	/* jal         func_800124F8 */
	.word	0xAC22A4AC	/* sw          $v0, -0x5B54($at) */
	.word	0x0C00550D	/* jal         func_80015434 */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4AC	/* lw          $v0, -0x5B54($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4B0	/* lw          $v1, -0x5B50($v1) */
	.word	0x00000000	/* nop */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x3042003F	/* andi        $v0, $v0, 0x3F */
	.globl	func_80015418
func_80015418:
	.word	0x8FBF0020	/* lw          $ra, 0x20($sp) */
	.word	0x8FB3001C	/* lw          $s3, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.globl	vcd__exeque
vcd__exeque:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0x8C42A488	/* lw          $v0, -0x5B78($v0) */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x3C100100	/* lui         $s0, 0x100 */
	.word	0x00501024	/* and         $v0, $v0, $s0 */
	.word	0x144000A8	/* bnez        $v0, . + 4 + (0xA8 << 2) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x0C00493E	/* jal         func_800124F8 */
	.word	0x00002021	/* addu        $a0, $zero, $zero */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C84A4AC	/* lw          $a0, -0x5B54($a0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4B0	/* lw          $v1, -0x5B50($v1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x10830074	/* beq         $a0, $v1, . + 4 + (0x74 << 2) */
	.word	0xAC22A4B8	/* sw          $v0, -0x5B48($at) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A488	/* lw          $v0, -0x5B78($v0) */
	.word	0x00000000	/* nop */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00501024	/* and         $v0, $v0, $s0 */
	.word	0x1440006C	/* bnez        $v0, . + 4 + (0x6C << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C108002	/* lui         $s0, 0x8002 */
	.word	0x2610A49C	/* addiu       $s0, $s0, -0x5B64 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4B0	/* lw          $v0, -0x5B50($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4AC	/* lw          $v1, -0x5B54($v1) */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0x3042003F	/* andi        $v0, $v0, 0x3F */
	.word	0x14430009	/* bne         $v0, $v1, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A3B4	/* addiu       $v0, $v0, -0x5C4C */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x24040002	/* addiu       $a0, $zero, 0x2 */
	.word	0x0C0048F8	/* jal         func_800123E0 */
	.word	0x00002821	/* addu        $a1, $zero, $zero */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C84A47C	/* lw          $a0, -0x5B84($a0) */
	.word	0x3C030400	/* lui         $v1, 0x400 */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x00000000	/* nop */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x14400007	/* bnez        $v0, . + 4 + (0x7 << 2) */
	.word	0x00801821	/* addu        $v1, $a0, $zero */
	.word	0x3C040400	/* lui         $a0, 0x400 */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0x00441024	/* and         $v0, $v0, $a0 */
	.word	0x1040FFFC	/* beqz        $v0, . + 4 + (-0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x8CA5A4B0	/* lw          $a1, -0x5B50($a1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4B0	/* lw          $v1, -0x5B50($v1) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021140	/* sll         $v0, $v0, 5 */
	.word	0x00051840	/* sll         $v1, $a1, 1 */
	.word	0x00822021	/* addu        $a0, $a0, $v0 */
	.word	0x00651821	/* addu        $v1, $v1, $a1 */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x8C846FB4	/* lw          $a0, 0x6FB4($a0) */
	.word	0x8CA5A4B0	/* lw          $a1, -0x5B50($a1) */
	.word	0x00031940	/* sll         $v1, $v1, 5 */
	.word	0x00051040	/* sll         $v0, $a1, 1 */
	.word	0x00451021	/* addu        $v0, $v0, $a1 */
	.word	0x00021140	/* sll         $v0, $v0, 5 */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x00A22821	/* addu        $a1, $a1, $v0 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x8CA56FB8	/* lw          $a1, 0x6FB8($a1) */
	.word	0x8C426FB0	/* lw          $v0, 0x6FB0($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00000000	/* nop */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4B0	/* lw          $v1, -0x5B50($v1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021140	/* sll         $v0, $v0, 5 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C226FB0	/* lw          $v0, 0x6FB0($at) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0xAE020000	/* sw          $v0, 0x0($s0) */
	.word	0x8C63A4B0	/* lw          $v1, -0x5B50($v1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021140	/* sll         $v0, $v0, 5 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C226FB4	/* lw          $v0, 0x6FB4($at) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0xAE020004	/* sw          $v0, 0x4($s0) */
	.word	0x8C63A4B0	/* lw          $v1, -0x5B50($v1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00031040	/* sll         $v0, $v1, 1 */
	.word	0x00431021	/* addu        $v0, $v0, $v1 */
	.word	0x00021140	/* sll         $v0, $v0, 5 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C226FB8	/* lw          $v0, 0x6FB8($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAE020008	/* sw          $v0, 0x8($s0) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4B0	/* lw          $v0, -0x5B50($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x24420001	/* addiu       $v0, $v0, 0x1 */
	.word	0x3042003F	/* andi        $v0, $v0, 0x3F */
	.word	0xAC22A4B0	/* sw          $v0, -0x5B50($at) */
	.word	0x8C63A4AC	/* lw          $v1, -0x5B54($v1) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4B0	/* lw          $v0, -0x5B50($v0) */
	.word	0x00000000	/* nop */
	.word	0x10620009	/* beq         $v1, $v0, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A488	/* lw          $v0, -0x5B78($v0) */
	.word	0x3C030100	/* lui         $v1, 0x100 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x1040FF98	/* beqz        $v0, . + 4 + (-0x68 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C84A4B8	/* lw          $a0, -0x5B48($a0) */
	.word	0x0C00493E	/* jal         func_800124F8 */
	.word	0x00000000	/* nop */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4AC	/* lw          $v1, -0x5B54($v1) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4B0	/* lw          $v0, -0x5B50($v0) */
	.word	0x00000000	/* nop */
	.word	0x1462001A	/* bne         $v1, $v0, . + 4 + (0x1A << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A488	/* lw          $v0, -0x5B78($v0) */
	.word	0x3C030100	/* lui         $v1, 0x100 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x14400012	/* bnez        $v0, . + 4 + (0x12 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x2463A3B0	/* addiu       $v1, $v1, -0x5C50 */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0x1040000C	/* beqz        $v0, . + 4 + (0xC << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3B4	/* lw          $v0, -0x5C4C($v0) */
	.word	0x00000000	/* nop */
	.word	0x10400007	/* beqz        $v0, . + 4 + (0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0xAC600000	/* sw          $zero, 0x0($v1) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A3B4	/* lw          $v0, -0x5C4C($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4AC	/* lw          $v0, -0x5B54($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4B0	/* lw          $v1, -0x5B50($v1) */
	.word	0x00000000	/* nop */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x3042003F	/* andi        $v0, $v0, 0x3F */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd__reset
vcd__reset:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00808021	/* addu        $s0, $a0, $zero */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x0C00493E	/* jal         func_800124F8 */
	.word	0x00002021	/* addu        $a0, $zero, $zero */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A4B0	/* sw          $zero, -0x5B50($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4B0	/* lw          $v1, -0x5B50($v1) */
	.word	0xAC22A4BC	/* sw          $v0, -0x5B44($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC23A4AC	/* sw          $v1, -0x5B54($at) */
	.word	0x32030007	/* andi        $v1, $s0, 0x7 */
	.word	0x10600005	/* beqz        $v1, . + 4 + (0x5 << 2) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x1062001B	/* beq         $v1, $v0, . + 4 + (0x1B << 2) */
	.word	0x24020401	/* addiu       $v0, $zero, 0x401 */
	.word	0x08005602	/* j           func_80015808 */
	.word	0x00000000	/* nop */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A488	/* lw          $v1, -0x5B78($v1) */
	.word	0x24020401	/* addiu       $v0, $zero, 0x401 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A498	/* lw          $v1, -0x5B68($v1) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x2484AA80	/* addiu       $a0, $a0, -0x5580 */
	.word	0x34420800	/* ori         $v0, $v0, 0x800 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A47C	/* lw          $v0, -0x5B84($v0) */
	.word	0x00002821	/* addu        $a1, $zero, $zero */
	.word	0x24060100	/* addiu       $a2, $zero, 0x100 */
	.word	0x0C0056FA	/* jal         func_80015BE8 */
	.word	0xAC400000	/* sw          $zero, 0x0($v0) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x24846FB0	/* addiu       $a0, $a0, 0x6FB0 */
	.word	0x00002821	/* addu        $a1, $zero, $zero */
	.word	0x0C0056FA	/* jal         func_80015BE8 */
	.word	0x24061800	/* addiu       $a2, $zero, 0x1800 */
	.word	0x08005602	/* j           func_80015808 */
	.word	0x00000000	/* nop */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A488	/* lw          $v1, -0x5B78($v1) */
	.word	0x00000000	/* nop */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A498	/* lw          $v1, -0x5B68($v1) */
	.word	0x00000000	/* nop */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0x34420800	/* ori         $v0, $v0, 0x800 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A47C	/* lw          $v1, -0x5B84($v1) */
	.word	0x3C020200	/* lui         $v0, 0x200 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A47C	/* lw          $v1, -0x5B84($v1) */
	.word	0x3C020100	/* lui         $v0, 0x100 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.globl	func_80015808
func_80015808:
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C84A4BC	/* lw          $a0, -0x5B44($a0) */
	.word	0x0C00493E	/* jal         func_800124F8 */
	.word	0x00000000	/* nop */
	.word	0x32020007	/* andi        $v0, $s0, 0x7 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x0C0056C4	/* jal         func_80015B10 */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd__sync
vcd__sync:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x1480002A	/* bnez        $a0, . + 4 + (0x2A << 2) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x0C005660	/* jal         func_80015980 */
	.word	0x00000000	/* nop */
	.word	0x0800561D	/* j           func_80015874 */
	.word	0x00000000	/* nop */
	.globl	func_8001585C
func_8001585C:
	.word	0x0C00550D	/* jal         func_80015434 */
	.word	0x00000000	/* nop */
	.word	0x0C00566C	/* jal         func_800159B0 */
	.word	0x00000000	/* nop */
	.word	0x14400040	/* bnez        $v0, . + 4 + (0x40 << 2) */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.globl	func_80015874
func_80015874:
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4AC	/* lw          $v1, -0x5B54($v1) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4B0	/* lw          $v0, -0x5B50($v0) */
	.word	0x00000000	/* nop */
	.word	0x10620007	/* beq         $v1, $v0, . + 4 + (0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0x08005617	/* j           func_8001585C */
	.word	0x00000000	/* nop */
	.word	0x0C00566C	/* jal         func_800159B0 */
	.word	0x00000000	/* nop */
	.word	0x14400033	/* bnez        $v0, . + 4 + (0x33 << 2) */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A488	/* lw          $v0, -0x5B78($v0) */
	.word	0x3C030100	/* lui         $v1, 0x100 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x1440FFF5	/* bnez        $v0, . + 4 + (-0xB << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A47C	/* lw          $v0, -0x5B84($v0) */
	.word	0x3C030400	/* lui         $v1, 0x400 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x1040FFED	/* beqz        $v0, . + 4 + (-0x13 << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x0800565C	/* j           func_80015970 */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A4AC	/* lw          $v0, -0x5B54($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4B0	/* lw          $v1, -0x5B50($v1) */
	.word	0x00000000	/* nop */
	.word	0x00431023	/* subu        $v0, $v0, $v1 */
	.word	0x3050003F	/* andi        $s0, $v0, 0x3F */
	.word	0x12000003	/* beqz        $s0, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C00550D	/* jal         func_80015434 */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A488	/* lw          $v0, -0x5B78($v0) */
	.word	0x3C030100	/* lui         $v1, 0x100 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x14400009	/* bnez        $v0, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A47C	/* lw          $v0, -0x5B84($v0) */
	.word	0x3C030400	/* lui         $v1, 0x400 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x14400005	/* bnez        $v0, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x16000004	/* bnez        $s0, . + 4 + (0x4 << 2) */
	.word	0x02001021	/* addu        $v0, $s0, $zero */
	.word	0x0800565C	/* j           func_80015970 */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x02001021	/* addu        $v0, $s0, $zero */
	.globl	func_80015970
func_80015970:
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_set_alarm
vcd_set_alarm:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x0C004AA0	/* jal         func_80012A80 */
	.word	0x2404FFFF	/* addiu       $a0, $zero, -0x1 */
	.word	0x244200F0	/* addiu       $v0, $v0, 0xF0 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0xAC22A4C0	/* sw          $v0, -0x5B40($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A4C4	/* sw          $zero, -0x5B3C($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_get_alarm
vcd_get_alarm:
	.word	0x27BDFFE0	/* addiu       $sp, $sp, -0x20 */
	.word	0xAFBF0018	/* sw          $ra, 0x18($sp) */
	.word	0x0C004AA0	/* jal         func_80012A80 */
	.word	0x2404FFFF	/* addiu       $a0, $zero, -0x1 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4C0	/* lw          $v1, -0x5B40($v1) */
	.word	0x00000000	/* nop */
	.word	0x0062182A	/* slt         $v1, $v1, $v0 */
	.word	0x1460000A	/* bnez        $v1, . + 4 + (0xA << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4C4	/* lw          $v1, -0x5B3C($v1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x24620001	/* addiu       $v0, $v1, 0x1 */
	.word	0xAC22A4C4	/* sw          $v0, -0x5B3C($at) */
	.word	0x3C02000F	/* lui         $v0, 0xF */
	.word	0x0043102A	/* slt         $v0, $v0, $v1 */
	.word	0x10400041	/* beqz        $v0, . + 4 + (0x41 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A47C	/* lw          $v1, -0x5B84($v1) */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A480	/* lw          $v0, -0x5B80($v0) */
	.word	0x8CA5A4AC	/* lw          $a1, -0x5B54($a1) */
	.word	0x3C088002	/* lui         $t0, 0x8002 */
	.word	0x8D08A4B0	/* lw          $t0, -0x5B50($t0) */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0xAFA20010	/* sw          $v0, 0x10($sp) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A488	/* lw          $v0, -0x5B78($v0) */
	.word	0x8C660000	/* lw          $a2, 0x0($v1) */
	.word	0x8C470000	/* lw          $a3, 0x0($v0) */
	.word	0x24848D78	/* addiu       $a0, $a0, -0x7288 */
	.word	0x00A82823	/* subu        $a1, $a1, $t0 */
	.word	0x0C005F48	/* jal         func_80017D20 */
	.word	0x30A5003F	/* andi        $a1, $a1, 0x3F */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x2442A49C	/* addiu       $v0, $v0, -0x5B64 */
	.word	0x8C450000	/* lw          $a1, 0x0($v0) */
	.word	0x3C068002	/* lui         $a2, 0x8002 */
	.word	0x8CC6A4A0	/* lw          $a2, -0x5B60($a2) */
	.word	0x3C078002	/* lui         $a3, 0x8002 */
	.word	0x8CE7A4A4	/* lw          $a3, -0x5B5C($a3) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         func_80017D20 */
	.word	0x24848DAC	/* addiu       $a0, $a0, -0x7254 */
	.word	0x0C00493E	/* jal         func_800124F8 */
	.word	0x00002021	/* addu        $a0, $zero, $zero */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A4B0	/* sw          $zero, -0x5B50($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A4B0	/* lw          $v1, -0x5B50($v1) */
	.word	0xAC22A4BC	/* sw          $v0, -0x5B44($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC23A4AC	/* sw          $v1, -0x5B54($at) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A488	/* lw          $v1, -0x5B78($v1) */
	.word	0x24020401	/* addiu       $v0, $zero, 0x401 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A498	/* lw          $v1, -0x5B68($v1) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0x34420800	/* ori         $v0, $v0, 0x800 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A47C	/* lw          $v1, -0x5B84($v1) */
	.word	0x3C020200	/* lui         $v0, 0x200 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A47C	/* lw          $v1, -0x5B84($v1) */
	.word	0x3C020100	/* lui         $v0, 0x100 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x8C84A4BC	/* lw          $a0, -0x5B44($a0) */
	.word	0x0C00493E	/* jal         func_800124F8 */
	.word	0x00000000	/* nop */
	.word	0x080056C0	/* j           func_80015B00 */
	.word	0x2402FFFF	/* addiu       $v0, $zero, -0x1 */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.globl	func_80015B00
func_80015B00:
	.word	0x8FBF0018	/* lw          $ra, 0x18($sp) */
	.word	0x27BD0020	/* addiu       $sp, $sp, 0x20 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd__version
vcd__version:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A47C	/* lw          $v0, -0x5B84($v0) */
	.word	0x3C031000	/* lui         $v1, 0x1000 */
	.word	0x34630007	/* ori         $v1, $v1, 0x7 */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0xAC430000	/* sw          $v1, 0x0($v0) */
	.word	0x8CA5A478	/* lw          $a1, -0x5B88($a1) */
	.word	0x3C0300FF	/* lui         $v1, 0xFF */
	.word	0x8CA20000	/* lw          $v0, 0x0($a1) */
	.word	0x3463FFFF	/* ori         $v1, $v1, 0xFFFF */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x24030002	/* addiu       $v1, $zero, 0x2 */
	.word	0x1043001D	/* beq         $v0, $v1, . + 4 + (0x1D << 2) */
	.word	0x3C03E100	/* lui         $v1, 0xE100 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A47C	/* lw          $v0, -0x5B84($v0) */
	.word	0x34631000	/* ori         $v1, $v1, 0x1000 */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x30423FFF	/* andi        $v0, $v0, 0x3FFF */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0xACA20000	/* sw          $v0, 0x0($a1) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A478	/* lw          $v0, -0x5B88($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A47C	/* lw          $v1, -0x5B84($v1) */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x8C620000	/* lw          $v0, 0x0($v1) */
	.word	0x00000000	/* nop */
	.word	0x30421000	/* andi        $v0, $v0, 0x1000 */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x30820008	/* andi        $v0, $a0, 0x8 */
	.word	0x080056F8	/* j           func_80015BE0 */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x14400003	/* bnez        $v0, . + 4 + (0x3 << 2) */
	.word	0x3C022000	/* lui         $v0, 0x2000 */
	.word	0x080056F8	/* j           func_80015BE0 */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x34420504	/* ori         $v0, $v0, 0x504 */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x080056F8	/* j           func_80015BE0 */
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0x30820008	/* andi        $v0, $a0, 0x8 */
	.word	0x10400007	/* beqz        $v0, . + 4 + (0x7 << 2) */
	.word	0x3C040900	/* lui         $a0, 0x900 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A47C	/* lw          $v1, -0x5B84($v1) */
	.word	0x34840001	/* ori         $a0, $a0, 0x1 */
	.word	0x24020004	/* addiu       $v0, $zero, 0x4 */
	.word	0x080056F8	/* j           func_80015BE0 */
	.word	0xAC640000	/* sw          $a0, 0x0($v1) */
	.word	0x24020003	/* addiu       $v0, $zero, 0x3 */
	.globl	func_80015BE0
func_80015BE0:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_gpu_memset
vcd_gpu_memset:
	.word	0x27BDFFF8	/* addiu       $sp, $sp, -0x8 */
	.word	0x10C00006	/* beqz        $a2, . + 4 + (0x6 << 2) */
	.word	0x24C2FFFF	/* addiu       $v0, $a2, -0x1 */
	.word	0x2403FFFF	/* addiu       $v1, $zero, -0x1 */
	.word	0xA0850000	/* sb          $a1, 0x0($a0) */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0x1443FFFD	/* bne         $v0, $v1, . + 4 + (-0x3 << 2) */
	.word	0x24840001	/* addiu       $a0, $a0, 0x1 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0008	/* addiu       $sp, $sp, 0x8 */
