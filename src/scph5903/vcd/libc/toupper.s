/*
 * scph5903/vcd/libc/toupper: SCPH-5903's Video CD control module: the PsyQ SDK's libc/toupper (1996 libc, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_toupper
vcd_toupper:
	.word	0x00801821	/* addu        $v1, $a0, $zero */
	.word	0x306200FF	/* andi        $v0, $v1, 0xFF */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x9022A681	/* lbu         $v0, -0x597F($at) */
	.word	0x00000000	/* nop */
	.word	0x30420002	/* andi        $v0, $v0, 0x2 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2483FFE0	/* addiu       $v1, $a0, -0x20 */
	.word	0x00031600	/* sll         $v0, $v1, 24 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00021603	/* sra         $v0, $v0, 24 */
	.globl	vcd_tolower
vcd_tolower:
	.word	0x00801821	/* addu        $v1, $a0, $zero */
	.word	0x306200FF	/* andi        $v0, $v1, 0xFF */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x9022A681	/* lbu         $v0, -0x597F($at) */
	.word	0x00000000	/* nop */
	.word	0x30420001	/* andi        $v0, $v0, 0x1 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24830020	/* addiu       $v1, $a0, 0x20 */
	.word	0x00031600	/* sll         $v0, $v1, 24 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00021603	/* sra         $v0, $v0, 24 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
