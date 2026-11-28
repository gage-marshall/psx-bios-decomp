/*
 * scph5903/vcd/cdctl.rodata: SCPH-5903's Video CD control module, cdctl (its own code, MIPS cc 3.x: not the BIOS compiler)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.rdata
	.globl	D_80018A10
D_80018A10:
	.word	0x6E6B6E75
	.word	0x206E776F
	.word	0x28746E69
	.word	0x78323025
	.word	0x00000A29
	.globl	jtbl_80018A24
jtbl_80018A24:
	.word	0x8001117C
	.word	0x80011164
	.word	0x8001114C
	.word	0x80011194
	.word	0x800111AC
	.globl	jtbl_80018A38
jtbl_80018A38:
	.word	0x80011228
	.word	0x80011210
	.word	0x800111F8
	.word	0x80011240
	.word	0x80011258
	.globl	jtbl_80018A4C
jtbl_80018A4C:
	.word	0x800114C8
	.word	0x800114A0
	.word	0x80011478
	.word	0x800114F0
	.word	0x80011518
