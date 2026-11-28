/*
 * scph5903/vcd/cdctl.data: SCPH-5903's Video CD control module, cdctl (its own code, MIPS cc 3.x: not the BIOS compiler)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.data
	.globl	vcd_reg_i_stat
vcd_reg_i_stat:
	.word	0x1F801070
	.globl	vcd_reg_i_mask
vcd_reg_i_mask:
	.word	0x1F801074
	.globl	vcd_reg_cd_index
vcd_reg_cd_index:
	.word	0x1F801800
	.globl	vcd_reg_cd_1
vcd_reg_cd_1:
	.word	0x1F801801
	.globl	vcd_reg_cd_2
vcd_reg_cd_2:
	.word	0x1F801802
	.globl	vcd_reg_cd_3
vcd_reg_cd_3:
	.word	0x1F801803
	.globl	vcd_reg_spu_ctrl
vcd_reg_spu_ctrl:
	.word	0x1F801DAA
	.globl	vcd_reg_spu_main_vol
vcd_reg_spu_main_vol:
	.word	0x1F801D80
	.globl	vcd_reg_spu_cd_vol
vcd_reg_spu_cd_vol:
	.word	0x1F801DB0
	.globl	vcd_vblank_count
vcd_vblank_count:
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
