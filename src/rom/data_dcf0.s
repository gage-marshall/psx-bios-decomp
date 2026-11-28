/*
 * rom/data_dcf0: 0x20 bytes of .rdata from a hand-written object (the compiler has no const, so C
 * data never lands in .rdata), placed after the C objects' .rdata. Nothing in the ROM reads it:
 * a RAM address and the GPU's two ports (GP0 0x1F801810, GP1 0x1F801814), each padded to 16.
 */
	.rdata
	.word	0xA000B040
	.word	0
	.word	0
	.word	0
	.word	0x1F801810		/* GP0 */
	.word	0x1F801814		/* GP1 */
	.word	0
	.word	0
