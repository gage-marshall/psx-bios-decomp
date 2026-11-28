/*
 * scph5903/vcd/libetc/video: SCPH-5903's Video CD control module: the PsyQ SDK's libetc/video (1996 libetc, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_SetVideoMode
vcd_SetVideoMode:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2E0	/* lw          $v0, -0x5D20($v0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC24A2E0	/* sw          $a0, -0x5D20($at) */
	.globl	vcd_GetVideoMode
vcd_GetVideoMode:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A2E0	/* lw          $v0, -0x5D20($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
