/*
 * scph5903/vcd/libetc/intr_dma: SCPH-5903's Video CD control module: the PsyQ SDK's libetc/intr_dma (1996 libetc, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_startIntrDMA
vcd_startIntrDMA:
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x2484A334	/* addiu       $a0, $a0, -0x5CCC */
	.word	0xAFBF0010	/* sw          $ra, 0x10($sp) */
	.word	0x0C004BFB	/* jal         vcd_dma_memclr */
	.word	0x24050008	/* addiu       $a1, $zero, 0x8 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A330	/* lw          $v0, -0x5CD0($v0) */
	.word	0x3C058001	/* lui         $a1, 0x8001 */
	.word	0x24A52DC8	/* addiu       $a1, $a1, 0x2DC8 */
	.word	0x24040003	/* addiu       $a0, $zero, 0x3 */
	.word	0x0C0048EC	/* jal         vcd_InterruptCallback */
	.word	0xAC400000	/* sw          $zero, 0x0($v0) */
	.word	0x8FBF0010	/* lw          $ra, 0x10($sp) */
	.word	0x3C028001	/* lui         $v0, 0x8001 */
	.word	0x24422F48	/* addiu       $v0, $v0, 0x2F48 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_trapIntrDMA
vcd_trapIntrDMA:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0xAFBF0028	/* sw          $ra, 0x28($sp) */
	.word	0x8C42A330	/* lw          $v0, -0x5CD0($v0) */
	.word	0xAFB50024	/* sw          $s5, 0x24($sp) */
	.word	0xAFB40020	/* sw          $s4, 0x20($sp) */
	.word	0xAFB3001C	/* sw          $s3, 0x1C($sp) */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00021602	/* srl         $v0, $v0, 24 */
	.word	0x3051007F	/* andi        $s1, $v0, 0x7F */
	.word	0x12200028	/* beqz        $s1, . + 4 + (0x28 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C1300FF	/* lui         $s3, 0xFF */
	.word	0x3C158002	/* lui         $s5, 0x8002 */
	.word	0x26B5A334	/* addiu       $s5, $s5, -0x5CCC */
	.word	0x3673FFFF	/* ori         $s3, $s3, 0xFFFF */
	.word	0x24140001	/* addiu       $s4, $zero, 0x1 */
	.word	0x12200018	/* beqz        $s1, . + 4 + (0x18 << 2) */
	.word	0x00008021	/* addu        $s0, $zero, $zero */
	.word	0x02A09021	/* addu        $s2, $s5, $zero */
	.word	0x2A020007	/* slti        $v0, $s0, 0x7 */
	.word	0x10400014	/* beqz        $v0, . + 4 + (0x14 << 2) */
	.word	0x32220001	/* andi        $v0, $s1, 0x1 */
	.word	0x1040000E	/* beqz        $v0, . + 4 + (0xE << 2) */
	.word	0x26020018	/* addiu       $v0, $s0, 0x18 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C84A330	/* lw          $a0, -0x5CD0($a0) */
	.word	0x00541004	/* sllv        $v0, $s4, $v0 */
	.word	0x8C830000	/* lw          $v1, 0x0($a0) */
	.word	0x00531025	/* or          $v0, $v0, $s3 */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0xAC820000	/* sw          $v0, 0x0($a0) */
	.word	0x8E420000	/* lw          $v0, 0x0($s2) */
	.word	0x00000000	/* nop */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0040F809	/* jalr        $v0 */
	.word	0x00000000	/* nop */
	.word	0x26520004	/* addiu       $s2, $s2, 0x4 */
	.word	0x00118842	/* srl         $s1, $s1, 1 */
	.word	0x1620FFEB	/* bnez        $s1, . + 4 + (-0x15 << 2) */
	.word	0x26100001	/* addiu       $s0, $s0, 0x1 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A330	/* lw          $v0, -0x5CD0($v0) */
	.word	0x00000000	/* nop */
	.word	0x8C420000	/* lw          $v0, 0x0($v0) */
	.word	0x00000000	/* nop */
	.word	0x00021602	/* srl         $v0, $v0, 24 */
	.word	0x3051007F	/* andi        $s1, $v0, 0x7F */
	.word	0x1620FFDF	/* bnez        $s1, . + 4 + (-0x21 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x8CA5A330	/* lw          $a1, -0x5CD0($a1) */
	.word	0x3C03FF00	/* lui         $v1, 0xFF00 */
	.word	0x8CA20000	/* lw          $v0, 0x0($a1) */
	.word	0x00000000	/* nop */
	.word	0x00431024	/* and         $v0, $v0, $v1 */
	.word	0x3C038000	/* lui         $v1, 0x8000 */
	.word	0x10430006	/* beq         $v0, $v1, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8CA20000	/* lw          $v0, 0x0($a1) */
	.word	0x00000000	/* nop */
	.word	0x30428000	/* andi        $v0, $v0, 0x8000 */
	.word	0x10400013	/* beqz        $v0, . + 4 + (0x13 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8CA50000	/* lw          $a1, 0x0($a1) */
	.word	0x24848B60	/* addiu       $a0, $a0, -0x74A0 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x00008021	/* addu        $s0, $zero, $zero */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A354	/* lw          $v0, -0x5CAC($v0) */
	.word	0x00101900	/* sll         $v1, $s0, 4 */
	.word	0x00621821	/* addu        $v1, $v1, $v0 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x8C660000	/* lw          $a2, 0x0($v1) */
	.word	0x24848B7C	/* addiu       $a0, $a0, -0x7484 */
	.word	0x02002821	/* addu        $a1, $s0, $zero */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x26100001	/* addiu       $s0, $s0, 0x1 */
	.word	0x2A020007	/* slti        $v0, $s0, 0x7 */
	.word	0x1440FFF4	/* bnez        $v0, . + 4 + (-0xC << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FBF0028	/* lw          $ra, 0x28($sp) */
	.word	0x8FB50024	/* lw          $s5, 0x24($sp) */
	.word	0x8FB40020	/* lw          $s4, 0x20($sp) */
	.word	0x8FB3001C	/* lw          $s3, 0x1C($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	vcd_setIntrDMA
vcd_setIntrDMA:
	.word	0x00803021	/* addu        $a2, $a0, $zero */
	.word	0x3C038002	/* lui         $v1, 0x8002 */
	.word	0x2463A334	/* addiu       $v1, $v1, -0x5CCC */
	.word	0x00061080	/* sll         $v0, $a2, 2 */
	.word	0x00431821	/* addu        $v1, $v0, $v1 */
	.word	0x8C670000	/* lw          $a3, 0x0($v1) */
	.word	0x00A02021	/* addu        $a0, $a1, $zero */
	.word	0x1087001F	/* beq         $a0, $a3, . + 4 + (0x1F << 2) */
	.word	0x00000000	/* nop */
	.word	0x1080000F	/* beqz        $a0, . + 4 + (0xF << 2) */
	.word	0x3C0200FF	/* lui         $v0, 0xFF */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x8CA5A330	/* lw          $a1, -0x5CD0($a1) */
	.word	0xAC640000	/* sw          $a0, 0x0($v1) */
	.word	0x8CA40000	/* lw          $a0, 0x0($a1) */
	.word	0x3442FFFF	/* ori         $v0, $v0, 0xFFFF */
	.word	0x00822024	/* and         $a0, $a0, $v0 */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x24C30010	/* addiu       $v1, $a2, 0x10 */
	.word	0x00621004	/* sllv        $v0, $v0, $v1 */
	.word	0x3C030080	/* lui         $v1, 0x80 */
	.word	0x00431025	/* or          $v0, $v0, $v1 */
	.word	0x00822025	/* or          $a0, $a0, $v0 */
	.word	0x08004BF9	/* j           func_80012FE4 */
	.word	0xACA40000	/* sw          $a0, 0x0($a1) */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x8CA5A330	/* lw          $a1, -0x5CD0($a1) */
	.word	0xAC600000	/* sw          $zero, 0x0($v1) */
	.word	0x8CA30000	/* lw          $v1, 0x0($a1) */
	.word	0x3442FFFF	/* ori         $v0, $v0, 0xFFFF */
	.word	0x00621824	/* and         $v1, $v1, $v0 */
	.word	0x3C020080	/* lui         $v0, 0x80 */
	.word	0x00621825	/* or          $v1, $v1, $v0 */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x24C40010	/* addiu       $a0, $a2, 0x10 */
	.word	0x00821004	/* sllv        $v0, $v0, $a0 */
	.word	0x00021027	/* nor         $v0, $zero, $v0 */
	.word	0x00621824	/* and         $v1, $v1, $v0 */
	.word	0xACA30000	/* sw          $v1, 0x0($a1) */
	.globl	func_80012FE4
func_80012FE4:
	.word	0x03E00008	/* jr          $ra */
	.word	0x00E01021	/* addu        $v0, $a3, $zero */
	.globl	vcd_dma_memclr
vcd_dma_memclr:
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
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
