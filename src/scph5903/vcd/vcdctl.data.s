/*
 * scph5903/vcd/vcdctl.data: SCPH-5903's Video CD control module, vcdctl (its own code, MIPS cc 3.x: not the BIOS compiler)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.data
	.globl	vcd_status_code
vcd_status_code:
	.word	0x000000FF
	.globl	vcd_cd_state
vcd_cd_state:
	.word	0x00000000
	.globl	vcd_toc_read
vcd_toc_read:
	.word	0x00000000
	.globl	vcd_key_bits
vcd_key_bits:
	.word	0x0000FFFF
	.globl	vcd_lid_closed
vcd_lid_closed:
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
