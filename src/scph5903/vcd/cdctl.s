/*
 * scph5903/vcd/cdctl: SCPH-5903's Video CD control module, cdctl (its own code, MIPS cc 3.x: not the BIOS compiler)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_cd_set_callback
vcd_cd_set_callback:
	.word	0x248EFFFF	/* addiu       $t6, $a0, -0x1 */
	.word	0x2DC10005	/* sltiu       $at, $t6, 0x5 */
	.word	0x10200025	/* beqz        $at, . + 4 + (0x25 << 2) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0x000E7080	/* sll         $t6, $t6, 2 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x002E0821	/* addu        $at, $at, $t6 */
	.word	0x8C2E8A24	/* lw          $t6, -0x75DC($at) */
	.word	0x00000000	/* nop */
	.word	0x01C00008	/* jr          $t6 */
	.word	0x00000000	/* nop */
	.word	0x3C0F8002	/* lui         $t7, 0x8002 */
	.word	0x8DEFA75C	/* lw          $t7, -0x58A4($t7) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC25A75C	/* sw          $a1, -0x58A4($at) */
	.word	0x10000018	/* b           . + 4 + (0x18 << 2) */
	.word	0xAFAF0014	/* sw          $t7, 0x14($sp) */
	.word	0x3C188002	/* lui         $t8, 0x8002 */
	.word	0x8F18A760	/* lw          $t8, -0x58A0($t8) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC25A760	/* sw          $a1, -0x58A0($at) */
	.word	0x10000012	/* b           . + 4 + (0x12 << 2) */
	.word	0xAFB80014	/* sw          $t8, 0x14($sp) */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F39A764	/* lw          $t9, -0x589C($t9) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC25A764	/* sw          $a1, -0x589C($at) */
	.word	0x1000000C	/* b           . + 4 + (0xC << 2) */
	.word	0xAFB90014	/* sw          $t9, 0x14($sp) */
	.word	0x3C088002	/* lui         $t0, 0x8002 */
	.word	0x8D08A768	/* lw          $t0, -0x5898($t0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC25A768	/* sw          $a1, -0x5898($at) */
	.word	0x10000006	/* b           . + 4 + (0x6 << 2) */
	.word	0xAFA80014	/* sw          $t0, 0x14($sp) */
	.word	0x3C098002	/* lui         $t1, 0x8002 */
	.word	0x8D29A76C	/* lw          $t1, -0x5894($t1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC25A76C	/* sw          $a1, -0x5894($at) */
	.word	0xAFA90014	/* sw          $t1, 0x14($sp) */
	.word	0x8FA20014	/* lw          $v0, 0x14($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_cd_call_callback
vcd_cd_call_callback:
	.word	0x248EFFFF	/* addiu       $t6, $a0, -0x1 */
	.word	0x2DC10005	/* sltiu       $at, $t6, 0x5 */
	.word	0x10200025	/* beqz        $at, . + 4 + (0x25 << 2) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0x000E7080	/* sll         $t6, $t6, 2 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x002E0821	/* addu        $at, $at, $t6 */
	.word	0x8C2E8A38	/* lw          $t6, -0x75C8($at) */
	.word	0x00000000	/* nop */
	.word	0x01C00008	/* jr          $t6 */
	.word	0x00000000	/* nop */
	.word	0x3C0F8002	/* lui         $t7, 0x8002 */
	.word	0x8DEFA75C	/* lw          $t7, -0x58A4($t7) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A75C	/* sw          $zero, -0x58A4($at) */
	.word	0x10000018	/* b           . + 4 + (0x18 << 2) */
	.word	0xAFAF0014	/* sw          $t7, 0x14($sp) */
	.word	0x3C188002	/* lui         $t8, 0x8002 */
	.word	0x8F18A760	/* lw          $t8, -0x58A0($t8) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A760	/* sw          $zero, -0x58A0($at) */
	.word	0x10000012	/* b           . + 4 + (0x12 << 2) */
	.word	0xAFB80014	/* sw          $t8, 0x14($sp) */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F39A764	/* lw          $t9, -0x589C($t9) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A764	/* sw          $zero, -0x589C($at) */
	.word	0x1000000C	/* b           . + 4 + (0xC << 2) */
	.word	0xAFB90014	/* sw          $t9, 0x14($sp) */
	.word	0x3C088002	/* lui         $t0, 0x8002 */
	.word	0x8D08A768	/* lw          $t0, -0x5898($t0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A768	/* sw          $zero, -0x5898($at) */
	.word	0x10000006	/* b           . + 4 + (0x6 << 2) */
	.word	0xAFA80014	/* sw          $t0, 0x14($sp) */
	.word	0x3C098002	/* lui         $t1, 0x8002 */
	.word	0x8D29A76C	/* lw          $t1, -0x5894($t1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A76C	/* sw          $zero, -0x5894($at) */
	.word	0xAFA90014	/* sw          $t1, 0x14($sp) */
	.word	0x8FA20014	/* lw          $v0, 0x14($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_cd_read_response
vcd_cd_read_response:
	.word	0x3C0F8002	/* lui         $t7, 0x8002 */
	.word	0x8DEF9218	/* lw          $t7, -0x6DE8($t7) */
	.word	0x240E0001	/* addiu       $t6, $zero, 0x1 */
	.word	0x3C188002	/* lui         $t8, 0x8002 */
	.word	0xA1EE0000	/* sb          $t6, 0x0($t7) */
	.word	0x8F189224	/* lw          $t8, -0x6DDC($t8) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0x93190000	/* lbu         $t9, 0x0($t8) */
	.word	0x00000000	/* nop */
	.word	0x33280007	/* andi        $t0, $t9, 0x7 */
	.word	0x310900FF	/* andi        $t1, $t0, 0xFF */
	.word	0x15200003	/* bnez        $t1, . + 4 + (0x3 << 2) */
	.word	0xA3A80017	/* sb          $t0, 0x17($sp) */
	.word	0x10000058	/* b           . + 4 + (0x58 << 2) */
	.word	0x00001025	/* move        $v0, $zero */
	.word	0x3C0A8002	/* lui         $t2, 0x8002 */
	.word	0x8D4A9224	/* lw          $t2, -0x6DDC($t2) */
	.word	0x93AD0017	/* lbu         $t5, 0x17($sp) */
	.word	0x914B0000	/* lbu         $t3, 0x0($t2) */
	.word	0x00000000	/* nop */
	.word	0x316C0007	/* andi        $t4, $t3, 0x7 */
	.word	0x118D000D	/* beq         $t4, $t5, . + 4 + (0xD << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCE9224	/* lw          $t6, -0x6DDC($t6) */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x91CF0000	/* lbu         $t7, 0x0($t6) */
	.word	0x8F399224	/* lw          $t9, -0x6DDC($t9) */
	.word	0x31F80007	/* andi        $t8, $t7, 0x7 */
	.word	0xA3B80017	/* sb          $t8, 0x17($sp) */
	.word	0x93280000	/* lbu         $t0, 0x0($t9) */
	.word	0x93AA0017	/* lbu         $t2, 0x17($sp) */
	.word	0x31090007	/* andi        $t1, $t0, 0x7 */
	.word	0x152AFFF5	/* bne         $t1, $t2, . + 4 + (-0xB << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0B8002	/* lui         $t3, 0x8002 */
	.word	0x8D6B9218	/* lw          $t3, -0x6DE8($t3) */
	.word	0x00000000	/* nop */
	.word	0x916C0000	/* lbu         $t4, 0x0($t3) */
	.word	0x00000000	/* nop */
	.word	0x318D0020	/* andi        $t5, $t4, 0x20 */
	.word	0x15A00009	/* bnez        $t5, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCE9218	/* lw          $t6, -0x6DE8($t6) */
	.word	0x00000000	/* nop */
	.word	0x91CF0000	/* lbu         $t7, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0x31F80020	/* andi        $t8, $t7, 0x20 */
	.word	0x1300FFF9	/* beqz        $t8, . + 4 + (-0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0xACA00000	/* sw          $zero, 0x0($a1) */
	.word	0x8CB90000	/* lw          $t9, 0x0($a1) */
	.word	0x00000000	/* nop */
	.word	0x2B210010	/* slti        $at, $t9, 0x10 */
	.word	0x10200020	/* beqz        $at, . + 4 + (0x20 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C088002	/* lui         $t0, 0x8002 */
	.word	0x8D089218	/* lw          $t0, -0x6DE8($t0) */
	.word	0x00000000	/* nop */
	.word	0x91090000	/* lbu         $t1, 0x0($t0) */
	.word	0x00000000	/* nop */
	.word	0x312A0020	/* andi        $t2, $t1, 0x20 */
	.word	0x11400018	/* beqz        $t2, . + 4 + (0x18 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0B8002	/* lui         $t3, 0x8002 */
	.word	0x8D6B921C	/* lw          $t3, -0x6DE4($t3) */
	.word	0x8CAD0000	/* lw          $t5, 0x0($a1) */
	.word	0x916C0000	/* lbu         $t4, 0x0($t3) */
	.word	0x008D7021	/* addu        $t6, $a0, $t5 */
	.word	0xA1CC0000	/* sb          $t4, 0x0($t6) */
	.word	0x8CAF0000	/* lw          $t7, 0x0($a1) */
	.word	0x00000000	/* nop */
	.word	0x25F80001	/* addiu       $t8, $t7, 0x1 */
	.word	0xACB80000	/* sw          $t8, 0x0($a1) */
	.word	0x8CB90000	/* lw          $t9, 0x0($a1) */
	.word	0x00000000	/* nop */
	.word	0x2B210010	/* slti        $at, $t9, 0x10 */
	.word	0x10200009	/* beqz        $at, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C088002	/* lui         $t0, 0x8002 */
	.word	0x8D089218	/* lw          $t0, -0x6DE8($t0) */
	.word	0x00000000	/* nop */
	.word	0x91090000	/* lbu         $t1, 0x0($t0) */
	.word	0x00000000	/* nop */
	.word	0x312A0020	/* andi        $t2, $t1, 0x20 */
	.word	0x1540FFEA	/* bnez        $t2, . + 4 + (-0x16 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0D8002	/* lui         $t5, 0x8002 */
	.word	0x8DAD9218	/* lw          $t5, -0x6DE8($t5) */
	.word	0x240B0001	/* addiu       $t3, $zero, 0x1 */
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0xA1AB0000	/* sb          $t3, 0x0($t5) */
	.word	0x8DCE9224	/* lw          $t6, -0x6DDC($t6) */
	.word	0x240C0007	/* addiu       $t4, $zero, 0x7 */
	.word	0x3C188002	/* lui         $t8, 0x8002 */
	.word	0xA1CC0000	/* sb          $t4, 0x0($t6) */
	.word	0x8F189220	/* lw          $t8, -0x6DE0($t8) */
	.word	0x240F0007	/* addiu       $t7, $zero, 0x7 */
	.word	0xA30F0000	/* sb          $t7, 0x0($t8) */
	.word	0x93A20017	/* lbu         $v0, 0x17($sp) */
	.word	0x00000000	/* nop */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
	.globl	vcd_cd_irq_handler
vcd_cd_irq_handler:
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCE9218	/* lw          $t6, -0x6DE8($t6) */
	.word	0x27BDFFB8	/* addiu       $sp, $sp, -0x48 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x91CF0000	/* lbu         $t7, 0x0($t6) */
	.word	0x27A40030	/* addiu       $a0, $sp, 0x30 */
	.word	0x31F80003	/* andi        $t8, $t7, 0x3 */
	.word	0xAFB8002C	/* sw          $t8, 0x2C($sp) */
	.word	0x0C00449E	/* jal         vcd_cd_read_response */
	.word	0x27A50044	/* addiu       $a1, $sp, 0x44 */
	.word	0xA3A20043	/* sb          $v0, 0x43($sp) */
	.word	0x93B90043	/* lbu         $t9, 0x43($sp) */
	.word	0x00000000	/* nop */
	.word	0x2728FFFF	/* addiu       $t0, $t9, -0x1 */
	.word	0x2D010005	/* sltiu       $at, $t0, 0x5 */
	.word	0x1020003A	/* beqz        $at, . + 4 + (0x3A << 2) */
	.word	0x00000000	/* nop */
	.word	0x00084080	/* sll         $t0, $t0, 2 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00280821	/* addu        $at, $at, $t0 */
	.word	0x8C288A4C	/* lw          $t0, -0x75B4($at) */
	.word	0x00000000	/* nop */
	.word	0x01000008	/* jr          $t0 */
	.word	0x00000000	/* nop */
	.word	0x3C098002	/* lui         $t1, 0x8002 */
	.word	0x8D29A75C	/* lw          $t1, -0x58A4($t1) */
	.word	0x00000000	/* nop */
	.word	0x11200032	/* beqz        $t1, . + 4 + (0x32 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FA50044	/* lw          $a1, 0x44($sp) */
	.word	0x0120F809	/* jalr        $t1 */
	.word	0x27A40030	/* addiu       $a0, $sp, 0x30 */
	.word	0x1000002D	/* b           . + 4 + (0x2D << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0A8002	/* lui         $t2, 0x8002 */
	.word	0x8D4AA760	/* lw          $t2, -0x58A0($t2) */
	.word	0x00000000	/* nop */
	.word	0x11400028	/* beqz        $t2, . + 4 + (0x28 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FA50044	/* lw          $a1, 0x44($sp) */
	.word	0x0140F809	/* jalr        $t2 */
	.word	0x27A40030	/* addiu       $a0, $sp, 0x30 */
	.word	0x10000023	/* b           . + 4 + (0x23 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0B8002	/* lui         $t3, 0x8002 */
	.word	0x8D6BA764	/* lw          $t3, -0x589C($t3) */
	.word	0x00000000	/* nop */
	.word	0x1160001E	/* beqz        $t3, . + 4 + (0x1E << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FA50044	/* lw          $a1, 0x44($sp) */
	.word	0x0160F809	/* jalr        $t3 */
	.word	0x27A40030	/* addiu       $a0, $sp, 0x30 */
	.word	0x10000019	/* b           . + 4 + (0x19 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0C8002	/* lui         $t4, 0x8002 */
	.word	0x8D8CA768	/* lw          $t4, -0x5898($t4) */
	.word	0x00000000	/* nop */
	.word	0x11800014	/* beqz        $t4, . + 4 + (0x14 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FA50044	/* lw          $a1, 0x44($sp) */
	.word	0x0180F809	/* jalr        $t4 */
	.word	0x27A40030	/* addiu       $a0, $sp, 0x30 */
	.word	0x1000000F	/* b           . + 4 + (0xF << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0D8002	/* lui         $t5, 0x8002 */
	.word	0x8DADA76C	/* lw          $t5, -0x5894($t5) */
	.word	0x00000000	/* nop */
	.word	0x11A0000A	/* beqz        $t5, . + 4 + (0xA << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FA50044	/* lw          $a1, 0x44($sp) */
	.word	0x01A0F809	/* jalr        $t5 */
	.word	0x27A40030	/* addiu       $a0, $sp, 0x30 */
	.word	0x10000005	/* b           . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x93A50043	/* lbu         $a1, 0x43($sp) */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848A10	/* addiu       $a0, $a0, -0x75F0 */
	.word	0x3C0F8002	/* lui         $t7, 0x8002 */
	.word	0x8DEF9218	/* lw          $t7, -0x6DE8($t7) */
	.word	0x8FAE002C	/* lw          $t6, 0x2C($sp) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0xA1EE0000	/* sb          $t6, 0x0($t7) */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x27BD0048	/* addiu       $sp, $sp, 0x48 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_cd_irq_verifier
vcd_cd_irq_verifier:
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCE9210	/* lw          $t6, -0x6DF0($t6) */
	.word	0x00000000	/* nop */
	.word	0x95CF0000	/* lhu         $t7, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0x31F80004	/* andi        $t8, $t7, 0x4 */
	.word	0x17000003	/* bnez        $t8, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x10000008	/* b           . + 4 + (0x8 << 2) */
	.word	0x00001025	/* move        $v0, $zero */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F399210	/* lw          $t9, -0x6DF0($t9) */
	.word	0x2401FFFB	/* addiu       $at, $zero, -0x5 */
	.word	0x97280000	/* lhu         $t0, 0x0($t9) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x01014824	/* and         $t1, $t0, $at */
	.word	0xA7290000	/* sh          $t1, 0x0($t9) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_cd_clear_params
vcd_cd_clear_params:
	.word	0x3C0F8002	/* lui         $t7, 0x8002 */
	.word	0x8DEF9218	/* lw          $t7, -0x6DE8($t7) */
	.word	0x240E0001	/* addiu       $t6, $zero, 0x1 */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0xA1EE0000	/* sb          $t6, 0x0($t7) */
	.word	0x8F399224	/* lw          $t9, -0x6DDC($t9) */
	.word	0x24180040	/* addiu       $t8, $zero, 0x40 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA3380000	/* sb          $t8, 0x0($t9) */
	.globl	vcd_cd_write_command
vcd_cd_write_command:
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCE9218	/* lw          $t6, -0x6DE8($t6) */
	.word	0xAFA40000	/* sw          $a0, 0x0($sp) */
	.word	0x91CF0000	/* lbu         $t7, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0x31F80080	/* andi        $t8, $t7, 0x80 */
	.word	0x13000009	/* beqz        $t8, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F399218	/* lw          $t9, -0x6DE8($t9) */
	.word	0x00000000	/* nop */
	.word	0x93280000	/* lbu         $t0, 0x0($t9) */
	.word	0x00000000	/* nop */
	.word	0x31090080	/* andi        $t1, $t0, 0x80 */
	.word	0x1520FFF9	/* bnez        $t1, . + 4 + (-0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0A8002	/* lui         $t2, 0x8002 */
	.word	0x8D4A9218	/* lw          $t2, -0x6DE8($t2) */
	.word	0x3C0C8002	/* lui         $t4, 0x8002 */
	.word	0xA1400000	/* sb          $zero, 0x0($t2) */
	.word	0x8D8C921C	/* lw          $t4, -0x6DE4($t4) */
	.word	0x93AB0000	/* lbu         $t3, 0x0($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA18B0000	/* sb          $t3, 0x0($t4) */
	.globl	vcd_cd_write_param
vcd_cd_write_param:
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCE9218	/* lw          $t6, -0x6DE8($t6) */
	.word	0xAFA40000	/* sw          $a0, 0x0($sp) */
	.word	0x91CF0000	/* lbu         $t7, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0x31F80010	/* andi        $t8, $t7, 0x10 */
	.word	0x17000009	/* bnez        $t8, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F399218	/* lw          $t9, -0x6DE8($t9) */
	.word	0x00000000	/* nop */
	.word	0x93280000	/* lbu         $t0, 0x0($t9) */
	.word	0x00000000	/* nop */
	.word	0x31090010	/* andi        $t1, $t0, 0x10 */
	.word	0x1120FFF9	/* beqz        $t1, . + 4 + (-0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0A8002	/* lui         $t2, 0x8002 */
	.word	0x8D4A9218	/* lw          $t2, -0x6DE8($t2) */
	.word	0x3C0C8002	/* lui         $t4, 0x8002 */
	.word	0xA1400000	/* sb          $zero, 0x0($t2) */
	.word	0x8D8C9220	/* lw          $t4, -0x6DE0($t4) */
	.word	0x93AB0000	/* lbu         $t3, 0x0($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA18B0000	/* sb          $t3, 0x0($t4) */
	.globl	vcd_spu_mute_cd_audio
vcd_spu_mute_cd_audio:
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCE9228	/* lw          $t6, -0x6DD8($t6) */
	.word	0x2401BFFC	/* addiu       $at, $zero, -0x4004 */
	.word	0x85CF0000	/* lh          $t7, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0x01E1C024	/* and         $t8, $t7, $at */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA5D80000	/* sh          $t8, 0x0($t6) */
	.globl	vcd_spu_play_cd_audio
vcd_spu_play_cd_audio:
	.word	0x3C0F8002	/* lui         $t7, 0x8002 */
	.word	0x8DEF922C	/* lw          $t7, -0x6DD4($t7) */
	.word	0x3C0E3FFF	/* lui         $t6, 0x3FFF */
	.word	0x35CE3FFF	/* ori         $t6, $t6, 0x3FFF */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0xADEE0000	/* sw          $t6, 0x0($t7) */
	.word	0x8F399230	/* lw          $t9, -0x6DD0($t9) */
	.word	0x3C187FFF	/* lui         $t8, 0x7FFF */
	.word	0x37187FFF	/* ori         $t8, $t8, 0x7FFF */
	.word	0x3C098002	/* lui         $t1, 0x8002 */
	.word	0xAF380000	/* sw          $t8, 0x0($t9) */
	.word	0x8D299228	/* lw          $t1, -0x6DD8($t1) */
	.word	0x2408C001	/* addiu       $t0, $zero, -0x3FFF */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA5280000	/* sh          $t0, 0x0($t1) */
	.globl	vcd_cd_remove_handler
vcd_cd_remove_handler:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x8CA5A740	/* lw          $a1, -0x58C0($a1) */
	.word	0x0C0061E0	/* jal         vcd_SysDeqIntRP */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_cd_install_handler
vcd_cd_install_handler:
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A75C	/* sw          $zero, -0x58A4($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A760	/* sw          $zero, -0x58A0($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A764	/* sw          $zero, -0x589C($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A768	/* sw          $zero, -0x5898($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A76C	/* sw          $zero, -0x5894($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x3C0E8001	/* lui         $t6, 0x8001 */
	.word	0x25CE1418	/* addiu       $t6, $t6, 0x1418 */
	.word	0xAC20A730	/* sw          $zero, -0x58D0($at) */
	.word	0xAC2EA734	/* sw          $t6, -0x58CC($at) */
	.word	0x3C0F8001	/* lui         $t7, 0x8001 */
	.word	0x25EF1574	/* addiu       $t7, $t7, 0x1574 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAC2FA738	/* sw          $t7, -0x58C8($at) */
	.word	0x3C188002	/* lui         $t8, 0x8002 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x2718A730	/* addiu       $t8, $t8, -0x58D0 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC38A740	/* sw          $t8, -0x58C0($at) */
	.word	0x03002825	/* move        $a1, $t8 */
	.word	0x0C0061E4	/* jal         vcd_SysEnqIntRP */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F399214	/* lw          $t9, -0x6DEC($t9) */
	.word	0x00000000	/* nop */
	.word	0x97280000	/* lhu         $t0, 0x0($t9) */
	.word	0x00000000	/* nop */
	.word	0x35090004	/* ori         $t1, $t0, 0x4 */
	.word	0xA7290000	/* sh          $t1, 0x0($t9) */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_cd_ack_cb
vcd_cd_ack_cb:
	.word	0x3C0F8002	/* lui         $t7, 0x8002 */
	.word	0x8DEFA77C	/* lw          $t7, -0x5884($t7) */
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0x240E0001	/* addiu       $t6, $zero, 0x1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0xAFA40028	/* sw          $a0, 0x28($sp) */
	.word	0xAFA5002C	/* sw          $a1, 0x2C($sp) */
	.word	0x11E00005	/* beqz        $t7, . + 4 + (0x5 << 2) */
	.word	0xAC2EA778	/* sw          $t6, -0x5888($at) */
	.word	0x8FA50028	/* lw          $a1, 0x28($sp) */
	.word	0x8FA6002C	/* lw          $a2, 0x2C($sp) */
	.word	0x0C005F58	/* jal         vcd_memcpy */
	.word	0x01E02025	/* move        $a0, $t7 */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F39A780	/* lw          $t9, -0x5880($t9) */
	.word	0x8FB8002C	/* lw          $t8, 0x2C($sp) */
	.word	0x00000000	/* nop */
	.word	0xAF380000	/* sw          $t8, 0x0($t9) */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_cd_complete_cb
vcd_cd_complete_cb:
	.word	0x3C0F8002	/* lui         $t7, 0x8002 */
	.word	0x8DEFA77C	/* lw          $t7, -0x5884($t7) */
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0x240E0001	/* addiu       $t6, $zero, 0x1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0xAFA40028	/* sw          $a0, 0x28($sp) */
	.word	0xAFA5002C	/* sw          $a1, 0x2C($sp) */
	.word	0x11E00005	/* beqz        $t7, . + 4 + (0x5 << 2) */
	.word	0xAC2EA770	/* sw          $t6, -0x5890($at) */
	.word	0x8FA50028	/* lw          $a1, 0x28($sp) */
	.word	0x8FA6002C	/* lw          $a2, 0x2C($sp) */
	.word	0x0C005F58	/* jal         vcd_memcpy */
	.word	0x01E02025	/* move        $a0, $t7 */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F39A780	/* lw          $t9, -0x5880($t9) */
	.word	0x8FB8002C	/* lw          $t8, 0x2C($sp) */
	.word	0x00000000	/* nop */
	.word	0xAF380000	/* sw          $t8, 0x0($t9) */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_cd_error_cb
vcd_cd_error_cb:
	.word	0x3C0F8002	/* lui         $t7, 0x8002 */
	.word	0x8DEFA77C	/* lw          $t7, -0x5884($t7) */
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0x240E0001	/* addiu       $t6, $zero, 0x1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0xAFA40028	/* sw          $a0, 0x28($sp) */
	.word	0xAFA5002C	/* sw          $a1, 0x2C($sp) */
	.word	0x11E00005	/* beqz        $t7, . + 4 + (0x5 << 2) */
	.word	0xAC2EA774	/* sw          $t6, -0x588C($at) */
	.word	0x8FA50028	/* lw          $a1, 0x28($sp) */
	.word	0x8FA6002C	/* lw          $a2, 0x2C($sp) */
	.word	0x0C005F58	/* jal         vcd_memcpy */
	.word	0x01E02025	/* move        $a0, $t7 */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F39A780	/* lw          $t9, -0x5880($t9) */
	.word	0x8FB8002C	/* lw          $t8, 0x2C($sp) */
	.word	0x00000000	/* nop */
	.word	0xAF380000	/* sw          $t8, 0x0($t9) */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_cd_command
vcd_cd_command:
	.word	0x27BDFFC0	/* addiu       $sp, $sp, -0x40 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A770	/* sw          $zero, -0x5890($at) */
	.word	0xAFA7004C	/* sw          $a3, 0x4C($sp) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x8FAE004C	/* lw          $t6, 0x4C($sp) */
	.word	0xAC20A778	/* sw          $zero, -0x5888($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x8FAF0050	/* lw          $t7, 0x50($sp) */
	.word	0xAFA50044	/* sw          $a1, 0x44($sp) */
	.word	0xAC2EA77C	/* sw          $t6, -0x5884($at) */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0xAFA40040	/* sw          $a0, 0x40($sp) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x3C058001	/* lui         $a1, 0x8001 */
	.word	0xAFA60048	/* sw          $a2, 0x48($sp) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x24A51820	/* addiu       $a1, $a1, 0x1820 */
	.word	0x24040003	/* addiu       $a0, $zero, 0x3 */
	.word	0x0C004448	/* jal         vcd_cd_set_callback */
	.word	0xAC2FA780	/* sw          $t7, -0x5880($at) */
	.word	0x3C058001	/* lui         $a1, 0x8001 */
	.word	0xAFA2003C	/* sw          $v0, 0x3C($sp) */
	.word	0x24A517C4	/* addiu       $a1, $a1, 0x17C4 */
	.word	0x0C004448	/* jal         vcd_cd_set_callback */
	.word	0x24040005	/* addiu       $a0, $zero, 0x5 */
	.word	0x0C004570	/* jal         vcd_cd_clear_params */
	.word	0xAFA20038	/* sw          $v0, 0x38($sp) */
	.word	0x8FB80048	/* lw          $t8, 0x48($sp) */
	.word	0x00000000	/* nop */
	.word	0x03008025	/* move        $s0, $t8 */
	.word	0x2719FFFF	/* addiu       $t9, $t8, -0x1 */
	.word	0x1200000D	/* beqz        $s0, . + 4 + (0xD << 2) */
	.word	0xAFB90048	/* sw          $t9, 0x48($sp) */
	.word	0x8FA80044	/* lw          $t0, 0x44($sp) */
	.word	0x00000000	/* nop */
	.word	0x91040000	/* lbu         $a0, 0x0($t0) */
	.word	0x25090001	/* addiu       $t1, $t0, 0x1 */
	.word	0x0C004591	/* jal         vcd_cd_write_param */
	.word	0xAFA90044	/* sw          $t1, 0x44($sp) */
	.word	0x8FAA0048	/* lw          $t2, 0x48($sp) */
	.word	0x00000000	/* nop */
	.word	0x01408025	/* move        $s0, $t2 */
	.word	0x254BFFFF	/* addiu       $t3, $t2, -0x1 */
	.word	0x1600FFF5	/* bnez        $s0, . + 4 + (-0xB << 2) */
	.word	0xAFAB0048	/* sw          $t3, 0x48($sp) */
	.word	0x93A40040	/* lbu         $a0, 0x40($sp) */
	.word	0x0C004579	/* jal         vcd_cd_write_command */
	.word	0x00000000	/* nop */
	.word	0x3C0C8002	/* lui         $t4, 0x8002 */
	.word	0x8D8CA770	/* lw          $t4, -0x5890($t4) */
	.word	0x00000000	/* nop */
	.word	0x15800010	/* bnez        $t4, . + 4 + (0x10 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0D8002	/* lui         $t5, 0x8002 */
	.word	0x8DADA778	/* lw          $t5, -0x5888($t5) */
	.word	0x00000000	/* nop */
	.word	0x15A0000B	/* bnez        $t5, . + 4 + (0xB << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCEA770	/* lw          $t6, -0x5890($t6) */
	.word	0x00000000	/* nop */
	.word	0x15C00006	/* bnez        $t6, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0F8002	/* lui         $t7, 0x8002 */
	.word	0x8DEFA778	/* lw          $t7, -0x5888($t7) */
	.word	0x00000000	/* nop */
	.word	0x11E0FFF7	/* beqz        $t7, . + 4 + (-0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FA5003C	/* lw          $a1, 0x3C($sp) */
	.word	0x0C004448	/* jal         vcd_cd_set_callback */
	.word	0x24040003	/* addiu       $a0, $zero, 0x3 */
	.word	0x8FA50038	/* lw          $a1, 0x38($sp) */
	.word	0x0C004448	/* jal         vcd_cd_set_callback */
	.word	0x24040005	/* addiu       $a0, $zero, 0x5 */
	.word	0x3C188002	/* lui         $t8, 0x8002 */
	.word	0x8F18A778	/* lw          $t8, -0x5888($t8) */
	.word	0x00000000	/* nop */
	.word	0x13000003	/* beqz        $t8, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x10000002	/* b           . + 4 + (0x2 << 2) */
	.word	0x00001025	/* move        $v0, $zero */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0040	/* addiu       $sp, $sp, 0x40 */
	.globl	vcd_cd_command_wait
vcd_cd_command_wait:
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A770	/* sw          $zero, -0x5890($at) */
	.word	0x27BDFFC0	/* addiu       $sp, $sp, -0x40 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC20A774	/* sw          $zero, -0x588C($at) */
	.word	0xAFA7004C	/* sw          $a3, 0x4C($sp) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x8FAE004C	/* lw          $t6, 0x4C($sp) */
	.word	0xAC20A778	/* sw          $zero, -0x5888($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x8FAF0050	/* lw          $t7, 0x50($sp) */
	.word	0xAFA50044	/* sw          $a1, 0x44($sp) */
	.word	0xAC2EA77C	/* sw          $t6, -0x5884($at) */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0xAFA40040	/* sw          $a0, 0x40($sp) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x3C058001	/* lui         $a1, 0x8001 */
	.word	0xAFA60048	/* sw          $a2, 0x48($sp) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x24A51820	/* addiu       $a1, $a1, 0x1820 */
	.word	0x24040003	/* addiu       $a0, $zero, 0x3 */
	.word	0x0C004448	/* jal         vcd_cd_set_callback */
	.word	0xAC2FA780	/* sw          $t7, -0x5880($at) */
	.word	0x3C058001	/* lui         $a1, 0x8001 */
	.word	0xAFA2003C	/* sw          $v0, 0x3C($sp) */
	.word	0x24A5187C	/* addiu       $a1, $a1, 0x187C */
	.word	0x0C004448	/* jal         vcd_cd_set_callback */
	.word	0x24040002	/* addiu       $a0, $zero, 0x2 */
	.word	0x3C058001	/* lui         $a1, 0x8001 */
	.word	0xAFA20038	/* sw          $v0, 0x38($sp) */
	.word	0x24A517C4	/* addiu       $a1, $a1, 0x17C4 */
	.word	0x0C004448	/* jal         vcd_cd_set_callback */
	.word	0x24040005	/* addiu       $a0, $zero, 0x5 */
	.word	0x0C004570	/* jal         vcd_cd_clear_params */
	.word	0xAFA20034	/* sw          $v0, 0x34($sp) */
	.word	0x8FB80048	/* lw          $t8, 0x48($sp) */
	.word	0x00000000	/* nop */
	.word	0x03008025	/* move        $s0, $t8 */
	.word	0x2719FFFF	/* addiu       $t9, $t8, -0x1 */
	.word	0x1200000D	/* beqz        $s0, . + 4 + (0xD << 2) */
	.word	0xAFB90048	/* sw          $t9, 0x48($sp) */
	.word	0x8FA80044	/* lw          $t0, 0x44($sp) */
	.word	0x00000000	/* nop */
	.word	0x91040000	/* lbu         $a0, 0x0($t0) */
	.word	0x25090001	/* addiu       $t1, $t0, 0x1 */
	.word	0x0C004591	/* jal         vcd_cd_write_param */
	.word	0xAFA90044	/* sw          $t1, 0x44($sp) */
	.word	0x8FAA0048	/* lw          $t2, 0x48($sp) */
	.word	0x00000000	/* nop */
	.word	0x01408025	/* move        $s0, $t2 */
	.word	0x254BFFFF	/* addiu       $t3, $t2, -0x1 */
	.word	0x1600FFF5	/* bnez        $s0, . + 4 + (-0xB << 2) */
	.word	0xAFAB0048	/* sw          $t3, 0x48($sp) */
	.word	0x93A40040	/* lbu         $a0, 0x40($sp) */
	.word	0x0C004579	/* jal         vcd_cd_write_command */
	.word	0x00000000	/* nop */
	.word	0x3C0C8002	/* lui         $t4, 0x8002 */
	.word	0x8D8CA770	/* lw          $t4, -0x5890($t4) */
	.word	0x00000000	/* nop */
	.word	0x15800010	/* bnez        $t4, . + 4 + (0x10 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0D8002	/* lui         $t5, 0x8002 */
	.word	0x8DADA778	/* lw          $t5, -0x5888($t5) */
	.word	0x00000000	/* nop */
	.word	0x15A0000B	/* bnez        $t5, . + 4 + (0xB << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCEA770	/* lw          $t6, -0x5890($t6) */
	.word	0x00000000	/* nop */
	.word	0x15C00006	/* bnez        $t6, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0F8002	/* lui         $t7, 0x8002 */
	.word	0x8DEFA778	/* lw          $t7, -0x5888($t7) */
	.word	0x00000000	/* nop */
	.word	0x11E0FFF7	/* beqz        $t7, . + 4 + (-0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C188002	/* lui         $t8, 0x8002 */
	.word	0x8F18A778	/* lw          $t8, -0x5888($t8) */
	.word	0x00000000	/* nop */
	.word	0x17000012	/* bnez        $t8, . + 4 + (0x12 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F39A774	/* lw          $t9, -0x588C($t9) */
	.word	0x00000000	/* nop */
	.word	0x1720000D	/* bnez        $t9, . + 4 + (0xD << 2) */
	.word	0x00000000	/* nop */
	.word	0x1700000B	/* bnez        $t8, . + 4 + (0xB << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C088002	/* lui         $t0, 0x8002 */
	.word	0x8D08A774	/* lw          $t0, -0x588C($t0) */
	.word	0x00000000	/* nop */
	.word	0x15000006	/* bnez        $t0, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C098002	/* lui         $t1, 0x8002 */
	.word	0x8D29A778	/* lw          $t1, -0x5888($t1) */
	.word	0x00000000	/* nop */
	.word	0x1120FFF7	/* beqz        $t1, . + 4 + (-0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FA5003C	/* lw          $a1, 0x3C($sp) */
	.word	0x0C004448	/* jal         vcd_cd_set_callback */
	.word	0x24040003	/* addiu       $a0, $zero, 0x3 */
	.word	0x8FA50038	/* lw          $a1, 0x38($sp) */
	.word	0x0C004448	/* jal         vcd_cd_set_callback */
	.word	0x24040002	/* addiu       $a0, $zero, 0x2 */
	.word	0x8FA50034	/* lw          $a1, 0x34($sp) */
	.word	0x0C004448	/* jal         vcd_cd_set_callback */
	.word	0x24040005	/* addiu       $a0, $zero, 0x5 */
	.word	0x3C0A8002	/* lui         $t2, 0x8002 */
	.word	0x8D4AA778	/* lw          $t2, -0x5888($t2) */
	.word	0x00000000	/* nop */
	.word	0x11400003	/* beqz        $t2, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x10000002	/* b           . + 4 + (0x2 << 2) */
	.word	0x00001025	/* move        $v0, $zero */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0040	/* addiu       $sp, $sp, 0x40 */
	.globl	vcd_wait_vblanks
vcd_wait_vblanks:
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCE9234	/* lw          $t6, -0x6DCC($t6) */
	.word	0xAFA40000	/* sw          $a0, 0x0($sp) */
	.word	0x15C00006	/* bnez        $t6, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0F8002	/* lui         $t7, 0x8002 */
	.word	0x8DEF9234	/* lw          $t7, -0x6DCC($t7) */
	.word	0x00000000	/* nop */
	.word	0x11E0FFFC	/* beqz        $t7, . + 4 + (-0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC209234	/* sw          $zero, -0x6DCC($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00001025	/* move        $v0, $zero */
	.globl	vcd_vblank_handler
vcd_vblank_handler:
	.word	0x240E0001	/* addiu       $t6, $zero, 0x1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC2E9234	/* sw          $t6, -0x6DCC($at) */
	.globl	vcd_vblank_verifier
vcd_vblank_verifier:
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCE9210	/* lw          $t6, -0x6DF0($t6) */
	.word	0x00000000	/* nop */
	.word	0x95CF0000	/* lhu         $t7, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0x31F80001	/* andi        $t8, $t7, 0x1 */
	.word	0x17000003	/* bnez        $t8, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x10000008	/* b           . + 4 + (0x8 << 2) */
	.word	0x00001025	/* move        $v0, $zero */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F399210	/* lw          $t9, -0x6DF0($t9) */
	.word	0x2401FFFE	/* addiu       $at, $zero, -0x2 */
	.word	0x97280000	/* lhu         $t0, 0x0($t9) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x01014824	/* and         $t1, $t0, $at */
	.word	0xA7290000	/* sh          $t1, 0x0($t9) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_vblank_remove
vcd_vblank_remove:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x8CA5A758	/* lw          $a1, -0x58A8($a1) */
	.word	0x0C0061E0	/* jal         vcd_SysDeqIntRP */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_vblank_install
vcd_vblank_install:
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x3C0E8001	/* lui         $t6, 0x8001 */
	.word	0x25CE1C48	/* addiu       $t6, $t6, 0x1C48 */
	.word	0xAC20A748	/* sw          $zero, -0x58B8($at) */
	.word	0xAC2EA74C	/* sw          $t6, -0x58B4($at) */
	.word	0x3C0F8001	/* lui         $t7, 0x8001 */
	.word	0x25EF1C58	/* addiu       $t7, $t7, 0x1C58 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAC2FA750	/* sw          $t7, -0x58B0($at) */
	.word	0x3C188002	/* lui         $t8, 0x8002 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x2718A748	/* addiu       $t8, $t8, -0x58B8 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC38A758	/* sw          $t8, -0x58A8($at) */
	.word	0x03002825	/* move        $a1, $t8 */
	.word	0x0C0061E4	/* jal         vcd_SysEnqIntRP */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
