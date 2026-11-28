/*
 * scph5903/vcd/libetc/intr: SCPH-5903's Video CD control module: the PsyQ SDK's libetc/intr (1996 libetc, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_ResetCallback
vcd_ResetCallback:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2C8	/* lw          $v0, -0x5D38($v0) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x8C42000C	/* lw          $v0, 0xC($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00000000	/* nop */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_InterruptCallback
vcd_InterruptCallback:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2C8	/* lw          $v0, -0x5D38($v0) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x8C420008	/* lw          $v0, 0x8($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00000000	/* nop */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_DMACallback
vcd_DMACallback:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2C8	/* lw          $v0, -0x5D38($v0) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x8C420004	/* lw          $v0, 0x4($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00000000	/* nop */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_VSyncCallback
vcd_VSyncCallback:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2C8	/* lw          $v0, -0x5D38($v0) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x8C420014	/* lw          $v0, 0x14($v0) */
	.word	0x00802821	/* addu        $a1, $a0, $zero */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00002021	/* addu        $a0, $zero, $zero */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_VSyncCallbacks
vcd_VSyncCallbacks:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2C8	/* lw          $v0, -0x5D38($v0) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x8C420014	/* lw          $v0, 0x14($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00000000	/* nop */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_StopCallback
vcd_StopCallback:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2C8	/* lw          $v0, -0x5D38($v0) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x8C420010	/* lw          $v0, 0x10($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00000000	/* nop */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_RestartCallback
vcd_RestartCallback:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2C8	/* lw          $v0, -0x5D38($v0) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x8C420018	/* lw          $v0, 0x18($v0) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00000000	/* nop */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_CheckCallback
vcd_CheckCallback:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x94429242	/* lhu         $v0, -0x6DBE($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_GetIntrMask
vcd_GetIntrMask:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2D0	/* lw          $v0, -0x5D30($v0) */
	.word	0x00000000	/* nop */
	.word	0x94420000	/* lhu         $v0, 0x0($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_SetIntrMask
vcd_SetIntrMask:
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A2D0	/* lw          $v1, -0x5D30($v1) */
	.word	0x00000000	/* nop */
	.word	0x94620000	/* lhu         $v0, 0x0($v1) */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA4640000	/* sh          $a0, 0x0($v1) */
	.globl	vcd_startIntr
vcd_startIntr:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x3C108002	/* lui         $s0, 0x8002 */
	.word	0x26109240	/* addiu       $s0, $s0, -0x6DC0 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x96020000	/* lhu         $v0, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x1440002C	/* bnez        $v0, . + 4 + (0x2C << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2D0	/* lw          $v0, -0x5D30($v0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A2CC	/* lw          $v1, -0x5D34($v1) */
	.word	0xA4400000	/* sh          $zero, 0x0($v0) */
	.word	0x94420000	/* lhu         $v0, 0x0($v0) */
	.word	0x3C053333	/* lui         $a1, 0x3333 */
	.word	0xA4620000	/* sh          $v0, 0x0($v1) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2D4	/* lw          $v0, -0x5D2C($v0) */
	.word	0x34A53333	/* ori         $a1, $a1, 0x3333 */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0xAC450000	/* sw          $a1, 0x0($v0) */
	.word	0x0C004A89	/* jal         vcd_intr_memclr */
	.word	0x2405041A	/* addiu       $a1, $zero, 0x41A */
	.word	0x0C005F88	/* jal         vcd_setjmp */
	.word	0x26040038	/* addiu       $a0, $s0, 0x38 */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C00497C	/* jal         vcd_trapIntr */
	.word	0x00000000	/* nop */
	.word	0x3C108002	/* lui         $s0, 0x8002 */
	.word	0x2610927C	/* addiu       $s0, $s0, -0x6D84 */
	.word	0x2604FFFC	/* addiu       $a0, $s0, -0x4 */
	.word	0x26020FDC	/* addiu       $v0, $s0, 0xFDC */
	.word	0x0C0061F8	/* jal         vcd_HookEntryInt */
	.word	0xAE020000	/* sw          $v0, 0x0($s0) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x0C004B18	/* jal         vcd_startIntrVSync */
	.word	0xA602FFC4	/* sh          $v0, -0x3C($s0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A2C8	/* lw          $v1, -0x5D38($v1) */
	.word	0x00000000	/* nop */
	.word	0x0C004B60	/* jal         vcd_startIntrDMA */
	.word	0xAC620014	/* sw          $v0, 0x14($v1) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C84A2C8	/* lw          $a0, -0x5D38($a0) */
	.word	0x00000000	/* nop */
	.word	0x0C0061FC	/* jal         vcd__96_remove */
	.word	0xAC820004	/* sw          $v0, 0x4($a0) */
	.word	0x0C006200	/* jal         vcd_ExitCriticalSection */
	.word	0x2610FFC4	/* addiu       $s0, $s0, -0x3C */
	.word	0x02001021	/* addu        $v0, $s0, $zero */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_trapIntr
vcd_trapIntr:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x3C118002	/* lui         $s1, 0x8002 */
	.word	0x26319240	/* addiu       $s1, $s1, -0x6DC0 */
	.word	0xAFBF0024	/* sw          $ra, 0x24($sp) */
	.word	0xAFB40020	/* sw          $s4, 0x20($sp) */
	.word	0xAFB3001C	/* sw          $s3, 0x1C($sp) */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x96220000	/* lhu         $v0, 0x0($s1) */
	.word	0x00000000	/* nop */
	.word	0x14400009	/* bnez        $v0, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2CC	/* lw          $v0, -0x5D34($v0) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x94450000	/* lhu         $a1, 0x0($v0) */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848B14	/* addiu       $a0, $a0, -0x74EC */
	.word	0x0C006204	/* jal         vcd_ReturnFromException */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x8C84A2CC	/* lw          $a0, -0x5D34($a0) */
	.word	0xA4229242	/* sh          $v0, -0x6DBE($at) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A2D0	/* lw          $v1, -0x5D30($v1) */
	.word	0x94840000	/* lhu         $a0, 0x0($a0) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x94429270	/* lhu         $v0, -0x6D90($v0) */
	.word	0x94630000	/* lhu         $v1, 0x0($v1) */
	.word	0x00441024	/* and         $v0, $v0, $a0 */
	.word	0x00628024	/* and         $s0, $v1, $v0 */
	.word	0x12000026	/* beqz        $s0, . + 4 + (0x26 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24130001	/* addiu       $s3, $zero, 0x1 */
	.word	0x26340004	/* addiu       $s4, $s1, 0x4 */
	.word	0x12000016	/* beqz        $s0, . + 4 + (0x16 << 2) */
	.word	0x00008821	/* addu        $s1, $zero, $zero */
	.word	0x02809021	/* addu        $s2, $s4, $zero */
	.word	0x2A22000B	/* slti        $v0, $s1, 0xB */
	.word	0x10400012	/* beqz        $v0, . + 4 + (0x12 << 2) */
	.word	0x32020001	/* andi        $v0, $s0, 0x1 */
	.word	0x1040000B	/* beqz        $v0, . + 4 + (0xB << 2) */
	.word	0x02331004	/* sllv        $v0, $s3, $s1 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A2CC	/* lw          $v1, -0x5D34($v1) */
	.word	0x00021027	/* nor         $v0, $zero, $v0 */
	.word	0xA4620000	/* sh          $v0, 0x0($v1) */
	.word	0x8E420000	/* lw          $v0, 0x0($s2) */
	.word	0x00000000	/* nop */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00000000	/* nop */
	.word	0x00108042	/* srl         $s0, $s0, 1 */
	.word	0x3202FFFF	/* andi        $v0, $s0, 0xFFFF */
	.word	0x26520004	/* addiu       $s2, $s2, 0x4 */
	.word	0x1440FFED	/* bnez        $v0, . + 4 + (-0x13 << 2) */
	.word	0x26310001	/* addiu       $s1, $s1, 0x1 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C84A2CC	/* lw          $a0, -0x5D34($a0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x8C63A2D0	/* lw          $v1, -0x5D30($v1) */
	.word	0x94840000	/* lhu         $a0, 0x0($a0) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x94429270	/* lhu         $v0, -0x6D90($v0) */
	.word	0x94630000	/* lhu         $v1, 0x0($v1) */
	.word	0x00441024	/* and         $v0, $v0, $a0 */
	.word	0x00628024	/* and         $s0, $v1, $v0 */
	.word	0x1600FFDE	/* bnez        $s0, . + 4 + (-0x22 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x8CA5A2CC	/* lw          $a1, -0x5D34($a1) */
	.word	0x3C068002	/* lui         $a2, 0x8002 */
	.word	0x8CC6A2D0	/* lw          $a2, -0x5D30($a2) */
	.word	0x94A20000	/* lhu         $v0, 0x0($a1) */
	.word	0x94C30000	/* lhu         $v1, 0x0($a2) */
	.word	0x00000000	/* nop */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x10400013	/* beqz        $v0, . + 4 + (0x13 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2D8	/* lw          $v0, -0x5D28($v0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x24430001	/* addiu       $v1, $v0, 0x1 */
	.word	0x28420801	/* slti        $v0, $v0, 0x801 */
	.word	0x1440000E	/* bnez        $v0, . + 4 + (0xE << 2) */
	.word	0xAC23A2D8	/* sw          $v1, -0x5D28($at) */
	.word	0x94A50000	/* lhu         $a1, 0x0($a1) */
	.word	0x94C60000	/* lhu         $a2, 0x0($a2) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848B30	/* addiu       $a0, $a0, -0x74D0 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2CC	/* lw          $v0, -0x5D34($v0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A2D8	/* sw          $zero, -0x5D28($at) */
	.word	0x080049E3	/* j           func_8001278C */
	.word	0xA4400000	/* sh          $zero, 0x0($v0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A2D8	/* sw          $zero, -0x5D28($at) */
	.globl	func_8001278C
func_8001278C:
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x0C006204	/* jal         vcd_ReturnFromException */
	.word	0xA4209242	/* sh          $zero, -0x6DBE($at) */
	.word	0x8FBF0024	/* lw          $ra, 0x24($sp) */
	.word	0x8FB40020	/* lw          $s4, 0x20($sp) */
	.word	0x8FB3001C	/* lw          $s3, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.globl	vcd_setIntr
vcd_setIntr:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0x00A09021	/* addu        $s2, $a1, $zero */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0x00808821	/* addu        $s1, $a0, $zero */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x24A59244	/* addiu       $a1, $a1, -0x6DBC */
	.word	0x00111080	/* sll         $v0, $s1, 2 */
	.word	0xAFBF0024	/* sw          $ra, 0x24($sp) */
	.word	0x00452021	/* addu        $a0, $v0, $a1 */
	.word	0xAFB40020	/* sw          $s4, 0x20($sp) */
	.word	0xAFB3001C	/* sw          $s3, 0x1C($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x8C940000	/* lw          $s4, 0x0($a0) */
	.word	0x00000000	/* nop */
	.word	0x1254003C	/* beq         $s2, $s4, . + 4 + (0x3C << 2) */
	.word	0x02801021	/* addu        $v0, $s4, $zero */
	.word	0x94A2FFFC	/* lhu         $v0, -0x4($a1) */
	.word	0x00000000	/* nop */
	.word	0x10400038	/* beqz        $v0, . + 4 + (0x38 << 2) */
	.word	0x02801021	/* addu        $v0, $s4, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2D0	/* lw          $v0, -0x5D30($v0) */
	.word	0x00000000	/* nop */
	.word	0x94430000	/* lhu         $v1, 0x0($v0) */
	.word	0xA4400000	/* sh          $zero, 0x0($v0) */
	.word	0x12400009	/* beqz        $s2, . + 4 + (0x9 << 2) */
	.word	0x3073FFFF	/* andi        $s3, $v1, 0xFFFF */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0xAC920000	/* sw          $s2, 0x0($a0) */
	.word	0x94A2002C	/* lhu         $v0, 0x2C($a1) */
	.word	0x02231804	/* sllv        $v1, $v1, $s1 */
	.word	0x02639825	/* or          $s3, $s3, $v1 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x08004A1C	/* j           func_80012870 */
	.word	0xA4A2002C	/* sh          $v0, 0x2C($a1) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0xAC800000	/* sw          $zero, 0x0($a0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x94639270	/* lhu         $v1, -0x6D90($v1) */
	.word	0x02221004	/* sllv        $v0, $v0, $s1 */
	.word	0x00021027	/* nor         $v0, $zero, $v0 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00621824	/* and         $v1, $v1, $v0 */
	.word	0xA4239270	/* sh          $v1, -0x6D90($at) */
	.word	0x02629824	/* and         $s3, $s3, $v0 */
	.globl	func_80012870
func_80012870:
	.word	0x16200008	/* bnez        $s1, . + 4 + (0x8 << 2) */
	.word	0x24020004	/* addiu       $v0, $zero, 0x4 */
	.word	0x2E500001	/* sltiu       $s0, $s2, 0x1 */
	.word	0x0C0061E8	/* jal         vcd_ChangeClearPAD */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x24040003	/* addiu       $a0, $zero, 0x3 */
	.word	0x0C006208	/* jal         vcd_ChangeClearRCnt */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x24020004	/* addiu       $v0, $zero, 0x4 */
	.word	0x16220005	/* bne         $s1, $v0, . + 4 + (0x5 << 2) */
	.word	0x24020005	/* addiu       $v0, $zero, 0x5 */
	.word	0x00002021	/* addu        $a0, $zero, $zero */
	.word	0x0C006208	/* jal         vcd_ChangeClearRCnt */
	.word	0x2E450001	/* sltiu       $a1, $s2, 0x1 */
	.word	0x24020005	/* addiu       $v0, $zero, 0x5 */
	.word	0x16220005	/* bne         $s1, $v0, . + 4 + (0x5 << 2) */
	.word	0x24020006	/* addiu       $v0, $zero, 0x6 */
	.word	0x24040001	/* addiu       $a0, $zero, 0x1 */
	.word	0x0C006208	/* jal         vcd_ChangeClearRCnt */
	.word	0x2E450001	/* sltiu       $a1, $s2, 0x1 */
	.word	0x24020006	/* addiu       $v0, $zero, 0x6 */
	.word	0x16220003	/* bne         $s1, $v0, . + 4 + (0x3 << 2) */
	.word	0x24040002	/* addiu       $a0, $zero, 0x2 */
	.word	0x0C006208	/* jal         vcd_ChangeClearRCnt */
	.word	0x2E450001	/* sltiu       $a1, $s2, 0x1 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2D0	/* lw          $v0, -0x5D30($v0) */
	.word	0x00000000	/* nop */
	.word	0xA4530000	/* sh          $s3, 0x0($v0) */
	.word	0x02801021	/* addu        $v0, $s4, $zero */
	.word	0x8FBF0024	/* lw          $ra, 0x24($sp) */
	.word	0x8FB40020	/* lw          $s4, 0x20($sp) */
	.word	0x8FB3001C	/* lw          $s3, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.globl	vcd_stopIntr
vcd_stopIntr:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x3C108002	/* lui         $s0, 0x8002 */
	.word	0x26109240	/* addiu       $s0, $s0, -0x6DC0 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x96020000	/* lhu         $v0, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x1040001C	/* beqz        $v0, . + 4 + (0x1C << 2) */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x0C00620C	/* jal         vcd_EnterCriticalSection */
	.word	0x00000000	/* nop */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2D0	/* lw          $v0, -0x5D30($v0) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x94430000	/* lhu         $v1, 0x0($v0) */
	.word	0x8C84A2D4	/* lw          $a0, -0x5D2C($a0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xA4239272	/* sh          $v1, -0x6D8E($at) */
	.word	0x8C830000	/* lw          $v1, 0x0($a0) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C84A2CC	/* lw          $a0, -0x5D34($a0) */
	.word	0xAC239274	/* sw          $v1, -0x6D8C($at) */
	.word	0xA4400000	/* sh          $zero, 0x0($v0) */
	.word	0x94420000	/* lhu         $v0, 0x0($v0) */
	.word	0x3C037777	/* lui         $v1, 0x7777 */
	.word	0xA4820000	/* sh          $v0, 0x0($a0) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C84A2D4	/* lw          $a0, -0x5D2C($a0) */
	.word	0x34637777	/* ori         $v1, $v1, 0x7777 */
	.word	0x8C820000	/* lw          $v0, 0x0($a0) */
	.word	0x00000000	/* nop */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x0C006210	/* jal         vcd_ResetEntryInt */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.word	0x02001021	/* addu        $v0, $s0, $zero */
	.word	0xA4400000	/* sh          $zero, 0x0($v0) */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_restartIntr
vcd_restartIntr:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x3C108002	/* lui         $s0, 0x8002 */
	.word	0x26109240	/* addiu       $s0, $s0, -0x6DC0 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x96020000	/* lhu         $v0, 0x0($s0) */
	.word	0x00000000	/* nop */
	.word	0x14400012	/* bnez        $v0, . + 4 + (0x12 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C0061F8	/* jal         vcd_HookEntryInt */
	.word	0x26040038	/* addiu       $a0, $s0, 0x38 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x94639272	/* lhu         $v1, -0x6D8E($v1) */
	.word	0x8C84A2D0	/* lw          $a0, -0x5D30($a0) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0xA6020000	/* sh          $v0, 0x0($s0) */
	.word	0xA4830000	/* sh          $v1, 0x0($a0) */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C429274	/* lw          $v0, -0x6D8C($v0) */
	.word	0x8C63A2D4	/* lw          $v1, -0x5D2C($v1) */
	.word	0x0C006200	/* jal         vcd_ExitCriticalSection */
	.word	0xAC620000	/* sw          $v0, 0x0($v1) */
	.word	0x08004A85	/* j           func_80012A14 */
	.word	0x02001021	/* addu        $v0, $s0, $zero */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.globl	func_80012A14
func_80012A14:
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_intr_memclr
vcd_intr_memclr:
	.word	0x27BDFFF8	/* addiu       $sp, $sp, -0x8 */
	.word	0x10A00006	/* beqz        $a1, . + 4 + (0x6 << 2) */
	.word	0x24A2FFFF	/* addiu       $v0, $a1, -0x1 */
	.word	0x2403FFFF	/* addiu       $v1, $zero, -0x1 */
	.word	0xAC800000	/* sw          $zero, 0x0($a0) */
	.word	0x2442FFFF	/* addiu       $v0, $v0, -0x1 */
	.word	0x1443FFFD	/* bne         $v0, $v1, . + 4 + (-0x3 << 2) */
	.word	0x24840004	/* addiu       $a0, $a0, 0x4 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0008	/* addiu       $sp, $sp, 0x8 */
	.word	0x00000000	/* nop */
