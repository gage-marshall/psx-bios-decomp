/*
 * scph5903/vcd/libgpu/ext: SCPH-5903's Video CD control module: the PsyQ SDK's libgpu/ext (1996 libgpu, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_LoadTPage
vcd_LoadTPage:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0xAFB30024	/* sw          $s3, 0x24($sp) */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x8FA20048	/* lw          $v0, 0x48($sp) */
	.word	0xAFB20020	/* sw          $s2, 0x20($sp) */
	.word	0xA7A20016	/* sh          $v0, 0x16($sp) */
	.word	0x00E08821	/* addu        $s1, $a3, $zero */
	.word	0x8FB30040	/* lw          $s3, 0x40($sp) */
	.word	0x8FA30044	/* lw          $v1, 0x44($sp) */
	.word	0xA7B10010	/* sh          $s1, 0x10($sp) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x00C09021	/* addu        $s2, $a2, $zero */
	.word	0x00A08021	/* addu        $s0, $a1, $zero */
	.word	0xAFBF0028	/* sw          $ra, 0x28($sp) */
	.word	0x00804021	/* addu        $t0, $a0, $zero */
	.word	0x12020013	/* beq         $s0, $v0, . + 4 + (0x13 << 2) */
	.word	0xA7B30012	/* sh          $s3, 0x12($sp) */
	.word	0x2A020002	/* slti        $v0, $s0, 0x2 */
	.word	0x10400005	/* beqz        $v0, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x12000008	/* beqz        $s0, . + 4 + (0x8 << 2) */
	.word	0x27A40010	/* addiu       $a0, $sp, 0x10 */
	.word	0x08005C9F	/* j           func_8001727C */
	.word	0x00000000	/* nop */
	.word	0x24020002	/* addiu       $v0, $zero, 0x2 */
	.word	0x1202000E	/* beq         $s0, $v0, . + 4 + (0xE << 2) */
	.word	0x27A40010	/* addiu       $a0, $sp, 0x10 */
	.word	0x08005C9F	/* j           func_8001727C */
	.word	0x00000000	/* nop */
	.word	0x04610002	/* bgez        $v1, . + 4 + (0x2 << 2) */
	.word	0x00601021	/* addu        $v0, $v1, $zero */
	.word	0x24620003	/* addiu       $v0, $v1, 0x3 */
	.word	0x00021083	/* sra         $v0, $v0, 2 */
	.word	0x08005C9E	/* j           func_80017278 */
	.word	0xA7A20014	/* sh          $v0, 0x14($sp) */
	.word	0x000317C2	/* srl         $v0, $v1, 31 */
	.word	0x00621021	/* addu        $v0, $v1, $v0 */
	.word	0x00021043	/* sra         $v0, $v0, 1 */
	.word	0x08005C9E	/* j           func_80017278 */
	.word	0xA7A20014	/* sh          $v0, 0x14($sp) */
	.word	0xA7A30014	/* sh          $v1, 0x14($sp) */
	.globl	func_80017278
func_80017278:
	.word	0x27A40010	/* addiu       $a0, $sp, 0x10 */
	.globl	func_8001727C
func_8001727C:
	.word	0x0C004DA7	/* jal         vcd_LoadImage */
	.word	0x01002821	/* addu        $a1, $t0, $zero */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x02402821	/* addu        $a1, $s2, $zero */
	.word	0x02203021	/* addu        $a2, $s1, $zero */
	.word	0x0C005D24	/* jal         vcd_GetTPage */
	.word	0x02603821	/* addu        $a3, $s3, $zero */
	.word	0x8FBF0028	/* lw          $ra, 0x28($sp) */
	.word	0x8FB30024	/* lw          $s3, 0x24($sp) */
	.word	0x8FB20020	/* lw          $s2, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x3042FFFF	/* andi        $v0, $v0, 0xFFFF */
	.globl	vcd_LoadClut
vcd_LoadClut:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x00A08021	/* addu        $s0, $a1, $zero */
	.word	0x00801021	/* addu        $v0, $a0, $zero */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0x00402821	/* addu        $a1, $v0, $zero */
	.word	0xA7B00010	/* sh          $s0, 0x10($sp) */
	.word	0x24020100	/* addiu       $v0, $zero, 0x100 */
	.word	0xA7A20014	/* sh          $v0, 0x14($sp) */
	.word	0x00C08821	/* addu        $s1, $a2, $zero */
	.word	0xA7B10012	/* sh          $s1, 0x12($sp) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x27A40010	/* addiu       $a0, $sp, 0x10 */
	.word	0xAFBF0020	/* sw          $ra, 0x20($sp) */
	.word	0x0C004DA7	/* jal         vcd_LoadImage */
	.word	0xA7A20016	/* sh          $v0, 0x16($sp) */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x0C005D55	/* jal         vcd_GetClut */
	.word	0x02202821	/* addu        $a1, $s1, $zero */
	.word	0x8FBF0020	/* lw          $ra, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x3042FFFF	/* andi        $v0, $v0, 0xFFFF */
	.globl	vcd_LoadClut2
vcd_LoadClut2:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0x00A08021	/* addu        $s0, $a1, $zero */
	.word	0x00801021	/* addu        $v0, $a0, $zero */
	.word	0xAFB1001C	/* sw          $s1, 0x1C($sp) */
	.word	0x00402821	/* addu        $a1, $v0, $zero */
	.word	0xA7B00010	/* sh          $s0, 0x10($sp) */
	.word	0x24020010	/* addiu       $v0, $zero, 0x10 */
	.word	0xA7A20014	/* sh          $v0, 0x14($sp) */
	.word	0x00C08821	/* addu        $s1, $a2, $zero */
	.word	0xA7B10012	/* sh          $s1, 0x12($sp) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x27A40010	/* addiu       $a0, $sp, 0x10 */
	.word	0xAFBF0020	/* sw          $ra, 0x20($sp) */
	.word	0x0C004DA7	/* jal         vcd_LoadImage */
	.word	0xA7A20016	/* sh          $v0, 0x16($sp) */
	.word	0x02002021	/* addu        $a0, $s0, $zero */
	.word	0x0C005D55	/* jal         vcd_GetClut */
	.word	0x02202821	/* addu        $a1, $s1, $zero */
	.word	0x8FBF0020	/* lw          $ra, 0x20($sp) */
	.word	0x8FB1001C	/* lw          $s1, 0x1C($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x3042FFFF	/* andi        $v0, $v0, 0xFFFF */
	.globl	vcd_SetDefDrawEnv
vcd_SetDefDrawEnv:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFB20018	/* sw          $s2, 0x18($sp) */
	.word	0xAFB10014	/* sw          $s1, 0x14($sp) */
	.word	0xAFB3001C	/* sw          $s3, 0x1C($sp) */
	.word	0xAFB40020	/* sw          $s4, 0x20($sp) */
	.word	0x8FB20038	/* lw          $s2, 0x38($sp) */
	.word	0xAFB00010	/* sw          $s0, 0x10($sp) */
	.word	0x00C0A021	/* addu        $s4, $a2, $zero */
	.word	0x00A09821	/* addu        $s3, $a1, $zero */
	.word	0x00808821	/* addu        $s1, $a0, $zero */
	.word	0xAFBF0024	/* sw          $ra, 0x24($sp) */
	.word	0x0C004A99	/* jal         vcd_GetVideoMode */
	.word	0x00E08021	/* addu        $s0, $a3, $zero */
	.word	0xA6330000	/* sh          $s3, 0x0($s1) */
	.word	0xA6340002	/* sh          $s4, 0x2($s1) */
	.word	0xA6300004	/* sh          $s0, 0x4($s1) */
	.word	0xA620000C	/* sh          $zero, 0xC($s1) */
	.word	0xA620000E	/* sh          $zero, 0xE($s1) */
	.word	0xA6200010	/* sh          $zero, 0x10($s1) */
	.word	0xA6200012	/* sh          $zero, 0x12($s1) */
	.word	0xA2200019	/* sb          $zero, 0x19($s1) */
	.word	0xA220001A	/* sb          $zero, 0x1A($s1) */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0xA2230016	/* sb          $v1, 0x16($s1) */
	.word	0xA220001B	/* sb          $zero, 0x1B($s1) */
	.word	0x10400003	/* beqz        $v0, . + 4 + (0x3 << 2) */
	.word	0xA6320006	/* sh          $s2, 0x6($s1) */
	.word	0x08005CFE	/* j           func_800173F8 */
	.word	0x2A420121	/* slti        $v0, $s2, 0x121 */
	.word	0x2A420101	/* slti        $v0, $s2, 0x101 */
	.globl	func_800173F8
func_800173F8:
	.word	0xA2220017	/* sb          $v0, 0x17($s1) */
	.word	0xA6330008	/* sh          $s3, 0x8($s1) */
	.word	0x0C004CE0	/* jal         vcd_GetGraphType */
	.word	0xA634000A	/* sh          $s4, 0xA($s1) */
	.word	0x24030001	/* addiu       $v1, $zero, 0x1 */
	.word	0x10430004	/* beq         $v0, $v1, . + 4 + (0x4 << 2) */
	.word	0x02201021	/* addu        $v0, $s1, $zero */
	.word	0x0C004CE0	/* jal         vcd_GetGraphType */
	.word	0x00000000	/* nop */
	.word	0x02201021	/* addu        $v0, $s1, $zero */
	.word	0x2403000A	/* addiu       $v1, $zero, 0xA */
	.word	0xA4430014	/* sh          $v1, 0x14($v0) */
	.word	0xA0400018	/* sb          $zero, 0x18($v0) */
	.word	0x8FBF0024	/* lw          $ra, 0x24($sp) */
	.word	0x8FB00010	/* lw          $s0, 0x10($sp) */
	.word	0x8FB10014	/* lw          $s1, 0x14($sp) */
	.word	0x8FB20018	/* lw          $s2, 0x18($sp) */
	.word	0x8FB3001C	/* lw          $s3, 0x1C($sp) */
	.word	0x8FB40020	/* lw          $s4, 0x20($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.globl	vcd_SetDefDispEnv
vcd_SetDefDispEnv:
	.word	0x8FA30010	/* lw          $v1, 0x10($sp) */
	.word	0x00801021	/* addu        $v0, $a0, $zero */
	.word	0xA4450000	/* sh          $a1, 0x0($v0) */
	.word	0xA4460002	/* sh          $a2, 0x2($v0) */
	.word	0xA4470004	/* sh          $a3, 0x4($v0) */
	.word	0xA4400008	/* sh          $zero, 0x8($v0) */
	.word	0xA440000A	/* sh          $zero, 0xA($v0) */
	.word	0xA440000C	/* sh          $zero, 0xC($v0) */
	.word	0xA440000E	/* sh          $zero, 0xE($v0) */
	.word	0xA0400011	/* sb          $zero, 0x11($v0) */
	.word	0xA0400010	/* sb          $zero, 0x10($v0) */
	.word	0xA0400013	/* sb          $zero, 0x13($v0) */
	.word	0xA0400012	/* sb          $zero, 0x12($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA4430006	/* sh          $v1, 0x6($v0) */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
