/*
 * scph5903/vcd/libc/prnt: SCPH-5903's Video CD control module: the PsyQ SDK's libc/prnt (1996 libc, GCC + ASPSX)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_prnt
vcd_prnt:
	.word	0x27BDFF78	/* addiu       $sp, $sp, -0x88 */
	.word	0xAFB10064	/* sw          $s1, 0x64($sp) */
	.word	0xAFBF0084	/* sw          $ra, 0x84($sp) */
	.word	0xAFBE0080	/* sw          $fp, 0x80($sp) */
	.word	0xAFB7007C	/* sw          $s7, 0x7C($sp) */
	.word	0xAFB60078	/* sw          $s6, 0x78($sp) */
	.word	0xAFB50074	/* sw          $s5, 0x74($sp) */
	.word	0xAFB40070	/* sw          $s4, 0x70($sp) */
	.word	0xAFB3006C	/* sw          $s3, 0x6C($sp) */
	.word	0x00C08821	/* addu        $s1, $a2, $zero */
	.word	0xAFB20068	/* sw          $s2, 0x68($sp) */
	.word	0x14A00003	/* bnez        $a1, . + 4 + (0x3 << 2) */
	.word	0xAFB00060	/* sw          $s0, 0x60($sp) */
	.word	0x08006171	/* j           func_800185C4 */
	.word	0x00001021	/* addu        $v0, $zero, $zero */
	.word	0x3C078002	/* lui         $a3, 0x8002 */
	.word	0x24E78FB0	/* addiu       $a3, $a3, -0x7050 */
	.word	0xAFA70058	/* sw          $a3, 0x58($sp) */
	.word	0x00A0B821	/* addu        $s7, $a1, $zero */
	.word	0xAFA00038	/* sw          $zero, 0x38($sp) */
	.globl	func_80017FE0
func_80017FE0:
	.word	0x92E40000	/* lbu         $a0, 0x0($s7) */
	.word	0x00000000	/* nop */
	.word	0x14800004	/* bnez        $a0, . + 4 + (0x4 << 2) */
	.word	0x24020025	/* addiu       $v0, $zero, 0x25 */
	.word	0x8FA20038	/* lw          $v0, 0x38($sp) */
	.word	0x08006171	/* j           func_800185C4 */
	.word	0x00000000	/* nop */
	.word	0x1482016D	/* bne         $a0, $v0, . + 4 + (0x16D << 2) */
	.word	0x00009821	/* addu        $s3, $zero, $zero */
	.word	0xAFA00040	/* sw          $zero, 0x40($sp) */
	.word	0xAFA00048	/* sw          $zero, 0x48($sp) */
	.word	0x2414FFFF	/* addiu       $s4, $zero, -0x1 */
	.word	0x0000F021	/* addu        $fp, $zero, $zero */
	.word	0xAFA00050	/* sw          $zero, 0x50($sp) */
	.globl	func_80018018
func_80018018:
	.word	0x92E30001	/* lbu         $v1, 0x1($s7) */
	.word	0x26F70001	/* addiu       $s7, $s7, 0x1 */
	.word	0x2C620079	/* sltiu       $v0, $v1, 0x79 */
	.word	0x1040015F	/* beqz        $v0, . + 4 + (0x15F << 2) */
	.word	0x00031080	/* sll         $v0, $v1, 2 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00220821	/* addu        $at, $at, $v0 */
	.word	0x8C228FE0	/* lw          $v0, -0x7020($at) */
	.word	0x00000000	/* nop */
	.word	0x00400008	/* jr          $v0 */
	.word	0x00000000	/* nop */
	.word	0x17C0FFF4	/* bnez        $fp, . + 4 + (-0xC << 2) */
	.word	0x00000000	/* nop */
	.word	0x08006006	/* j           func_80018018 */
	.word	0x241E0020	/* addiu       $fp, $zero, 0x20 */
	.word	0x08006006	/* j           func_80018018 */
	.word	0x36730008	/* ori         $s3, $s3, 0x8 */
	.word	0x8E270000	/* lw          $a3, 0x0($s1) */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x04E1FFEC	/* bgez        $a3, . + 4 + (-0x14 << 2) */
	.word	0xAFA70050	/* sw          $a3, 0x50($sp) */
	.word	0x00073823	/* negu        $a3, $a3 */
	.word	0xAFA70050	/* sw          $a3, 0x50($sp) */
	.word	0x08006006	/* j           func_80018018 */
	.word	0x36730010	/* ori         $s3, $s3, 0x10 */
	.word	0x08006006	/* j           func_80018018 */
	.word	0x241E002B	/* addiu       $fp, $zero, 0x2B */
	.word	0x92E30001	/* lbu         $v1, 0x1($s7) */
	.word	0x26F70001	/* addiu       $s7, $s7, 0x1 */
	.word	0x2402002A	/* addiu       $v0, $zero, 0x2A */
	.word	0x14620005	/* bne         $v1, $v0, . + 4 + (0x5 << 2) */
	.word	0x2C620080	/* sltiu       $v0, $v1, 0x80 */
	.word	0x8E300000	/* lw          $s0, 0x0($s1) */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x0800603E	/* j           func_800180F8 */
	.word	0x0200A021	/* addu        $s4, $s0, $zero */
	.word	0x10400011	/* beqz        $v0, . + 4 + (0x11 << 2) */
	.word	0x00008021	/* addu        $s0, $zero, $zero */
	.word	0x92E40000	/* lbu         $a0, 0x0($s7) */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x9042A681	/* lbu         $v0, -0x597F($v0) */
	.word	0x00000000	/* nop */
	.word	0x30420004	/* andi        $v0, $v0, 0x4 */
	.word	0x10400009	/* beqz        $v0, . + 4 + (0x9 << 2) */
	.word	0x00101080	/* sll         $v0, $s0, 2 */
	.word	0x92E30001	/* lbu         $v1, 0x1($s7) */
	.word	0x00501021	/* addu        $v0, $v0, $s0 */
	.word	0x00021040	/* sll         $v0, $v0, 1 */
	.word	0x2442FFD0	/* addiu       $v0, $v0, -0x30 */
	.word	0x26F70001	/* addiu       $s7, $s7, 0x1 */
	.word	0x2C630080	/* sltiu       $v1, $v1, 0x80 */
	.word	0x1460FFF1	/* bnez        $v1, . + 4 + (-0xF << 2) */
	.word	0x00448021	/* addu        $s0, $v0, $a0 */
	.word	0x26F7FFFF	/* addiu       $s7, $s7, -0x1 */
	.word	0x0200A021	/* addu        $s4, $s0, $zero */
	.globl	func_800180F8
func_800180F8:
	.word	0x2A82FFFF	/* slti        $v0, $s4, -0x1 */
	.word	0x1040FFC6	/* beqz        $v0, . + 4 + (-0x3A << 2) */
	.word	0x00000000	/* nop */
	.word	0x08006006	/* j           func_80018018 */
	.word	0x2414FFFF	/* addiu       $s4, $zero, -0x1 */
	.word	0x08006006	/* j           func_80018018 */
	.word	0x36730020	/* ori         $s3, $s3, 0x20 */
	.word	0x00008021	/* addu        $s0, $zero, $zero */
	.word	0x00101880	/* sll         $v1, $s0, 2 */
	.word	0x00701821	/* addu        $v1, $v1, $s0 */
	.word	0x92E20000	/* lbu         $v0, 0x0($s7) */
	.word	0x00031840	/* sll         $v1, $v1, 1 */
	.word	0x92E40001	/* lbu         $a0, 0x1($s7) */
	.word	0x2463FFD0	/* addiu       $v1, $v1, -0x30 */
	.word	0x00628021	/* addu        $s0, $v1, $v0 */
	.word	0x2C820080	/* sltiu       $v0, $a0, 0x80 */
	.word	0x10400008	/* beqz        $v0, . + 4 + (0x8 << 2) */
	.word	0x26F70001	/* addiu       $s7, $s7, 0x1 */
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x00441021	/* addu        $v0, $v0, $a0 */
	.word	0x9042A681	/* lbu         $v0, -0x597F($v0) */
	.word	0x00000000	/* nop */
	.word	0x30420004	/* andi        $v0, $v0, 0x4 */
	.word	0x1440FFF0	/* bnez        $v0, . + 4 + (-0x10 << 2) */
	.word	0x00000000	/* nop */
	.word	0xAFB00050	/* sw          $s0, 0x50($sp) */
	.word	0x08006006	/* j           func_80018018 */
	.word	0x26F7FFFF	/* addiu       $s7, $s7, -0x1 */
	.word	0x08006006	/* j           func_80018018 */
	.word	0x36730002	/* ori         $s3, $s3, 0x2 */
	.word	0x08006006	/* j           func_80018018 */
	.word	0x36730004	/* ori         $s3, $s3, 0x4 */
	.word	0x08006006	/* j           func_80018018 */
	.word	0x36730001	/* ori         $s3, $s3, 0x1 */
	.word	0x92220000	/* lbu         $v0, 0x0($s1) */
	.word	0x27B20010	/* addiu       $s2, $sp, 0x10 */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x24160001	/* addiu       $s6, $zero, 0x1 */
	.word	0x0000F021	/* addu        $fp, $zero, $zero */
	.word	0x080060F7	/* j           func_800183DC */
	.word	0xA3A20010	/* sb          $v0, 0x10($sp) */
	.word	0x36730001	/* ori         $s3, $s3, 0x1 */
	.word	0x32620001	/* andi        $v0, $s3, 0x1 */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x32620004	/* andi        $v0, $s3, 0x4 */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x86230000	/* lh          $v1, 0x0($s1) */
	.word	0x08006072	/* j           func_800181C8 */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.globl	func_800181C8
func_800181C8:
	.word	0x0461005D	/* bgez        $v1, . + 4 + (0x5D << 2) */
	.word	0x2405000A	/* addiu       $a1, $zero, 0xA */
	.word	0x00031823	/* negu        $v1, $v1 */
	.word	0x080060D0	/* j           func_80018340 */
	.word	0x241E002D	/* addiu       $fp, $zero, 0x2D */
	.word	0x32620001	/* andi        $v0, $s3, 0x1 */
	.word	0x14400008	/* bnez        $v0, . + 4 + (0x8 << 2) */
	.word	0x32620004	/* andi        $v0, $s3, 0x4 */
	.word	0x10400006	/* beqz        $v0, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x97A70038	/* lhu         $a3, 0x38($sp) */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x0800616F	/* j           func_800185BC */
	.word	0xA4470000	/* sh          $a3, 0x0($v0) */
	.word	0x8E220000	/* lw          $v0, 0x0($s1) */
	.word	0x8FA70038	/* lw          $a3, 0x38($sp) */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x0800616F	/* j           func_800185BC */
	.word	0xAC470000	/* sw          $a3, 0x0($v0) */
	.word	0x36730001	/* ori         $s3, $s3, 0x1 */
	.word	0x32620001	/* andi        $v0, $s3, 0x1 */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x32620004	/* andi        $v0, $s3, 0x4 */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x24050008	/* addiu       $a1, $zero, 0x8 */
	.word	0x86230000	/* lh          $v1, 0x0($s1) */
	.word	0x080060CF	/* j           func_8001833C */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x080060CF	/* j           func_8001833C */
	.word	0x24050008	/* addiu       $a1, $zero, 0x8 */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x080060CF	/* j           func_8001833C */
	.word	0x24050010	/* addiu       $a1, $zero, 0x10 */
	.word	0x8E320000	/* lw          $s2, 0x0($s1) */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x16400003	/* bnez        $s2, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C128002	/* lui         $s2, 0x8002 */
	.word	0x26528FC4	/* addiu       $s2, $s2, -0x703C */
	.word	0x0680000C	/* bltz        $s4, . + 4 + (0xC << 2) */
	.word	0x02402021	/* addu        $a0, $s2, $zero */
	.word	0x00002821	/* addu        $a1, $zero, $zero */
	.word	0x0C0061CC	/* jal         func_80018730 */
	.word	0x02803021	/* addu        $a2, $s4, $zero */
	.word	0x10400005	/* beqz        $v0, . + 4 + (0x5 << 2) */
	.word	0x0000F021	/* addu        $fp, $zero, $zero */
	.word	0x0052B023	/* subu        $s6, $v0, $s2 */
	.word	0x0296102A	/* slt         $v0, $s4, $s6 */
	.word	0x10400050	/* beqz        $v0, . + 4 + (0x50 << 2) */
	.word	0x00000000	/* nop */
	.word	0x080060F7	/* j           func_800183DC */
	.word	0x0280B021	/* addu        $s6, $s4, $zero */
	.word	0x0C005FD8	/* jal         func_80017F60 */
	.word	0x02402021	/* addu        $a0, $s2, $zero */
	.word	0x0040B021	/* addu        $s6, $v0, $zero */
	.word	0x080060F7	/* j           func_800183DC */
	.word	0x0000F021	/* addu        $fp, $zero, $zero */
	.word	0x36730001	/* ori         $s3, $s3, 0x1 */
	.word	0x32620001	/* andi        $v0, $s3, 0x1 */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x32620004	/* andi        $v0, $s3, 0x4 */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x2405000A	/* addiu       $a1, $zero, 0xA */
	.word	0x86230000	/* lh          $v1, 0x0($s1) */
	.word	0x080060CF	/* j           func_8001833C */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x080060CF	/* j           func_8001833C */
	.word	0x2405000A	/* addiu       $a1, $zero, 0xA */
	.word	0x3C078002	/* lui         $a3, 0x8002 */
	.word	0x24E78FCC	/* addiu       $a3, $a3, -0x7034 */
	.word	0xAFA70058	/* sw          $a3, 0x58($sp) */
	.word	0x32620001	/* andi        $v0, $s3, 0x1 */
	.word	0x14400006	/* bnez        $v0, . + 4 + (0x6 << 2) */
	.word	0x32620004	/* andi        $v0, $s3, 0x4 */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x32620008	/* andi        $v0, $s3, 0x8 */
	.word	0x86230000	/* lh          $v1, 0x0($s1) */
	.word	0x080060CA	/* j           func_80018328 */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x8E230000	/* lw          $v1, 0x0($s1) */
	.word	0x26310004	/* addiu       $s1, $s1, 0x4 */
	.word	0x32620008	/* andi        $v0, $s3, 0x8 */
	.globl	func_80018328
func_80018328:
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x24050010	/* addiu       $a1, $zero, 0x10 */
	.word	0x10600003	/* beqz        $v1, . + 4 + (0x3 << 2) */
	.word	0x0000F021	/* addu        $fp, $zero, $zero */
	.word	0x36730040	/* ori         $s3, $s3, 0x40 */
	.globl	func_8001833C
func_8001833C:
	.word	0x0000F021	/* addu        $fp, $zero, $zero */
	.globl	func_80018340
func_80018340:
	.word	0x06800003	/* bltz        $s4, . + 4 + (0x3 << 2) */
	.word	0xAFB40040	/* sw          $s4, 0x40($sp) */
	.word	0x2402FFDF	/* addiu       $v0, $zero, -0x21 */
	.word	0x02629824	/* and         $s3, $s3, $v0 */
	.word	0x14600005	/* bnez        $v1, . + 4 + (0x5 << 2) */
	.word	0x27B20038	/* addiu       $s2, $sp, 0x38 */
	.word	0x8FA70040	/* lw          $a3, 0x40($sp) */
	.word	0x00000000	/* nop */
	.word	0x10E0001D	/* beqz        $a3, . + 4 + (0x1D << 2) */
	.word	0x03B21023	/* subu        $v0, $sp, $s2 */
	.word	0x0065001B	/* divu        $zero, $v1, $a1 */
	.word	0x8FA70058	/* lw          $a3, 0x58($sp) */
	.word	0x2652FFFF	/* addiu       $s2, $s2, -0x1 */
	.word	0x00001010	/* mfhi        $v0 */
	.word	0x00E21021	/* addu        $v0, $a3, $v0 */
	.word	0x00001812	/* mflo        $v1 */
	.word	0x90440000	/* lbu         $a0, 0x0($v0) */
	.word	0x14A00002	/* bnez        $a1, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0007000D	/* break       7 */
	.word	0x1460FFF5	/* bnez        $v1, . + 4 + (-0xB << 2) */
	.word	0xA2440000	/* sb          $a0, 0x0($s2) */
	.word	0x3C078002	/* lui         $a3, 0x8002 */
	.word	0x24E78FB0	/* addiu       $a3, $a3, -0x7050 */
	.word	0x32620008	/* andi        $v0, $s3, 0x8 */
	.word	0x1040000B	/* beqz        $v0, . + 4 + (0xB << 2) */
	.word	0xAFA70058	/* sw          $a3, 0x58($sp) */
	.word	0x24020008	/* addiu       $v0, $zero, 0x8 */
	.word	0x14A20009	/* bne         $a1, $v0, . + 4 + (0x9 << 2) */
	.word	0x03B21023	/* subu        $v0, $sp, $s2 */
	.word	0x00041600	/* sll         $v0, $a0, 24 */
	.word	0x00021603	/* sra         $v0, $v0, 24 */
	.word	0x24030030	/* addiu       $v1, $zero, 0x30 */
	.word	0x10430003	/* beq         $v0, $v1, . + 4 + (0x3 << 2) */
	.word	0x24020030	/* addiu       $v0, $zero, 0x30 */
	.word	0x2652FFFF	/* addiu       $s2, $s2, -0x1 */
	.word	0xA2420000	/* sb          $v0, 0x0($s2) */
	.word	0x03B21023	/* subu        $v0, $sp, $s2 */
	.word	0x24560038	/* addiu       $s6, $v0, 0x38 */
	.globl	func_800183DC
func_800183DC:
	.word	0x8FA70048	/* lw          $a3, 0x48($sp) */
	.word	0x00000000	/* nop */
	.word	0x13C00002	/* beqz        $fp, . + 4 + (0x2 << 2) */
	.word	0x02C7A021	/* addu        $s4, $s6, $a3 */
	.word	0x26940001	/* addiu       $s4, $s4, 0x1 */
	.word	0x32620040	/* andi        $v0, $s3, 0x40 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x26940002	/* addiu       $s4, $s4, 0x2 */
	.word	0x8FB50040	/* lw          $s5, 0x40($sp) */
	.word	0x00000000	/* nop */
	.word	0x02B4102A	/* slt         $v0, $s5, $s4 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x32620030	/* andi        $v0, $s3, 0x30 */
	.word	0x0280A821	/* addu        $s5, $s4, $zero */
	.word	0x1440000E	/* bnez        $v0, . + 4 + (0xE << 2) */
	.word	0x03C02021	/* addu        $a0, $fp, $zero */
	.word	0x8FA70050	/* lw          $a3, 0x50($sp) */
	.word	0x00000000	/* nop */
	.word	0x10E0000A	/* beqz        $a3, . + 4 + (0xA << 2) */
	.word	0x02A7102A	/* slt         $v0, $s5, $a3 */
	.word	0x10400008	/* beqz        $v0, . + 4 + (0x8 << 2) */
	.word	0x02A08021	/* addu        $s0, $s5, $zero */
	.word	0x0C006180	/* jal         func_80018600 */
	.word	0x24040020	/* addiu       $a0, $zero, 0x20 */
	.word	0x8FA70050	/* lw          $a3, 0x50($sp) */
	.word	0x26100001	/* addiu       $s0, $s0, 0x1 */
	.word	0x0207102A	/* slt         $v0, $s0, $a3 */
	.word	0x1440FFFA	/* bnez        $v0, . + 4 + (-0x6 << 2) */
	.word	0x03C02021	/* addu        $a0, $fp, $zero */
	.word	0x10800004	/* beqz        $a0, . + 4 + (0x4 << 2) */
	.word	0x32620040	/* andi        $v0, $s3, 0x40 */
	.word	0x0C006180	/* jal         func_80018600 */
	.word	0x00000000	/* nop */
	.word	0x32620040	/* andi        $v0, $s3, 0x40 */
	.word	0x10400007	/* beqz        $v0, . + 4 + (0x7 << 2) */
	.word	0x32630030	/* andi        $v1, $s3, 0x30 */
	.word	0x0C006180	/* jal         func_80018600 */
	.word	0x24040030	/* addiu       $a0, $zero, 0x30 */
	.word	0x82E40000	/* lb          $a0, 0x0($s7) */
	.word	0x0C006180	/* jal         func_80018600 */
	.word	0x00000000	/* nop */
	.word	0x32630030	/* andi        $v1, $s3, 0x30 */
	.word	0x24020020	/* addiu       $v0, $zero, 0x20 */
	.word	0x1462000D	/* bne         $v1, $v0, . + 4 + (0xD << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FA70050	/* lw          $a3, 0x50($sp) */
	.word	0x00000000	/* nop */
	.word	0x02A7102A	/* slt         $v0, $s5, $a3 */
	.word	0x10400008	/* beqz        $v0, . + 4 + (0x8 << 2) */
	.word	0x02A08021	/* addu        $s0, $s5, $zero */
	.word	0x0C006180	/* jal         func_80018600 */
	.word	0x24040030	/* addiu       $a0, $zero, 0x30 */
	.word	0x8FA70050	/* lw          $a3, 0x50($sp) */
	.word	0x26100001	/* addiu       $s0, $s0, 0x1 */
	.word	0x0207102A	/* slt         $v0, $s0, $a3 */
	.word	0x1440FFFA	/* bnez        $v0, . + 4 + (-0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FA70040	/* lw          $a3, 0x40($sp) */
	.word	0x02808021	/* addu        $s0, $s4, $zero */
	.word	0x0207102A	/* slt         $v0, $s0, $a3 */
	.word	0x10400008	/* beqz        $v0, . + 4 + (0x8 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C006180	/* jal         func_80018600 */
	.word	0x24040030	/* addiu       $a0, $zero, 0x30 */
	.word	0x8FA70040	/* lw          $a3, 0x40($sp) */
	.word	0x26100001	/* addiu       $s0, $s0, 0x1 */
	.word	0x0207102A	/* slt         $v0, $s0, $a3 */
	.word	0x1440FFFA	/* bnez        $v0, . + 4 + (-0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x26D0FFFF	/* addiu       $s0, $s6, -0x1 */
	.word	0x0600000B	/* bltz        $s0, . + 4 + (0xB << 2) */
	.word	0x00000000	/* nop */
	.globl	func_80018500
func_80018500:
	.word	0x82440000	/* lb          $a0, 0x0($s2) */
	.word	0x26520001	/* addiu       $s2, $s2, 0x1 */
	.word	0x0C006180	/* jal         func_80018600 */
	.word	0x2610FFFF	/* addiu       $s0, $s0, -0x1 */
	.word	0x06000005	/* bltz        $s0, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x08006140	/* j           func_80018500 */
	.word	0x00000000	/* nop */
	.word	0x0C006180	/* jal         func_80018600 */
	.word	0x24040030	/* addiu       $a0, $zero, 0x30 */
	.word	0x8FA70048	/* lw          $a3, 0x48($sp) */
	.word	0x00000000	/* nop */
	.word	0x24E7FFFF	/* addiu       $a3, $a3, -0x1 */
	.word	0x04E1FFFA	/* bgez        $a3, . + 4 + (-0x6 << 2) */
	.word	0xAFA70048	/* sw          $a3, 0x48($sp) */
	.word	0x32620010	/* andi        $v0, $s3, 0x10 */
	.word	0x1040000D	/* beqz        $v0, . + 4 + (0xD << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FA70050	/* lw          $a3, 0x50($sp) */
	.word	0x00000000	/* nop */
	.word	0x02A7102A	/* slt         $v0, $s5, $a3 */
	.word	0x10400008	/* beqz        $v0, . + 4 + (0x8 << 2) */
	.word	0x02A08021	/* addu        $s0, $s5, $zero */
	.word	0x0C006180	/* jal         func_80018600 */
	.word	0x24040020	/* addiu       $a0, $zero, 0x20 */
	.word	0x8FA70050	/* lw          $a3, 0x50($sp) */
	.word	0x26100001	/* addiu       $s0, $s0, 0x1 */
	.word	0x0207102A	/* slt         $v0, $s0, $a3 */
	.word	0x1440FFFA	/* bnez        $v0, . + 4 + (-0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FA30050	/* lw          $v1, 0x50($sp) */
	.word	0x00000000	/* nop */
	.word	0x0075102A	/* slt         $v0, $v1, $s5 */
	.word	0x10400002	/* beqz        $v0, . + 4 + (0x2 << 2) */
	.word	0x26F70001	/* addiu       $s7, $s7, 0x1 */
	.word	0x02A01821	/* addu        $v1, $s5, $zero */
	.word	0x8FA70038	/* lw          $a3, 0x38($sp) */
	.word	0x00000000	/* nop */
	.word	0x00E33821	/* addu        $a3, $a3, $v1 */
	.word	0x08005FF8	/* j           func_80017FE0 */
	.word	0xAFA70038	/* sw          $a3, 0x38($sp) */
	.word	0x8FA70038	/* lw          $a3, 0x38($sp) */
	.word	0x82E40000	/* lb          $a0, 0x0($s7) */
	.word	0x24E70001	/* addiu       $a3, $a3, 0x1 */
	.word	0xAFA70038	/* sw          $a3, 0x38($sp) */
	.word	0x0C006180	/* jal         func_80018600 */
	.word	0x00000000	/* nop */
	.globl	func_800185BC
func_800185BC:
	.word	0x08005FF8	/* j           func_80017FE0 */
	.word	0x26F70001	/* addiu       $s7, $s7, 0x1 */
	.globl	func_800185C4
func_800185C4:
	.word	0x8FBF0084	/* lw          $ra, 0x84($sp) */
	.word	0x8FBE0080	/* lw          $fp, 0x80($sp) */
	.word	0x8FB7007C	/* lw          $s7, 0x7C($sp) */
	.word	0x8FB60078	/* lw          $s6, 0x78($sp) */
	.word	0x8FB50074	/* lw          $s5, 0x74($sp) */
	.word	0x8FB40070	/* lw          $s4, 0x70($sp) */
	.word	0x8FB3006C	/* lw          $s3, 0x6C($sp) */
	.word	0x8FB20068	/* lw          $s2, 0x68($sp) */
	.word	0x8FB10064	/* lw          $s1, 0x64($sp) */
	.word	0x8FB00060	/* lw          $s0, 0x60($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0088	/* addiu       $sp, $sp, 0x88 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
