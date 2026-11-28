/*
 * scph5903/vcd/main.data: SCPH-5903's Video CD control module, main (its own code, MIPS cc 3.x: not the BIOS compiler)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.data
	.globl	vcd_version
vcd_version:
	.word	0x65646956
	.word	0x2044436F
	.word	0x2E726576
	.word	0x302E3120
	.word	0x00000030
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
