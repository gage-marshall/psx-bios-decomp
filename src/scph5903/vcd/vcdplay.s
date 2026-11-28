/*
 * scph5903/vcd/vcdplay: SCPH-5903's Video CD control module, vcdplay (its own code, MIPS cc 3.x: not the BIOS compiler)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_pad_repeat
vcd_pad_repeat:
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x25CEA888	/* addiu       $t6, $t6, -0x5778 */
	.word	0x00CE7821	/* addu        $t7, $a2, $t6 */
	.word	0x91F80000	/* lbu         $t8, 0x0($t7) */
	.word	0x00000000	/* nop */
	.word	0x13000008	/* beqz        $t8, . + 4 + (0x8 << 2) */
	.word	0x00000000	/* nop */
	.word	0x00CEC821	/* addu        $t9, $a2, $t6 */
	.word	0x93280000	/* lbu         $t0, 0x0($t9) */
	.word	0x00CE5021	/* addu        $t2, $a2, $t6 */
	.word	0x2509FFFF	/* addiu       $t1, $t0, -0x1 */
	.word	0xA1490000	/* sb          $t1, 0x0($t2) */
	.word	0x10000012	/* b           . + 4 + (0x12 << 2) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x00C45806	/* srlv        $t3, $a0, $a2 */
	.word	0x316C0001	/* andi        $t4, $t3, 0x1 */
	.word	0x15800003	/* bnez        $t4, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x1000000C	/* b           . + 4 + (0xC << 2) */
	.word	0x00001025	/* move        $v0, $zero */
	.word	0x00C56806	/* srlv        $t5, $a1, $a2 */
	.word	0x31AF0001	/* andi        $t7, $t5, 0x1 */
	.word	0x11E00003	/* beqz        $t7, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x10000006	/* b           . + 4 + (0x6 << 2) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x00260821	/* addu        $at, $at, $a2 */
	.word	0x24180003	/* addiu       $t8, $zero, 0x3 */
	.word	0xA038A888	/* sb          $t8, -0x5778($at) */
	.word	0x24020001	/* addiu       $v0, $zero, 0x1 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_pad_edges
vcd_pad_edges:
	.word	0x27BDFFC0	/* addiu       $sp, $sp, -0x40 */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0xAFA40040	/* sw          $a0, 0x40($sp) */
	.word	0xAFB00018	/* sw          $s0, 0x18($sp) */
	.word	0xAFA00038	/* sw          $zero, 0x38($sp) */
	.word	0xAFA0003C	/* sw          $zero, 0x3C($sp) */
	.word	0x3C058002	/* lui         $a1, 0x8002 */
	.word	0x8CA5A880	/* lw          $a1, -0x5780($a1) */
	.word	0x8FA40040	/* lw          $a0, 0x40($sp) */
	.word	0x8FA6003C	/* lw          $a2, 0x3C($sp) */
	.word	0x0C00474C	/* jal         vcd_pad_repeat */
	.word	0x00000000	/* nop */
	.word	0x8FA8003C	/* lw          $t0, 0x3C($sp) */
	.word	0x8FAF003C	/* lw          $t7, 0x3C($sp) */
	.word	0x8FAE0038	/* lw          $t6, 0x38($sp) */
	.word	0x305000FF	/* andi        $s0, $v0, 0xFF */
	.word	0x25090001	/* addiu       $t1, $t0, 0x1 */
	.word	0x01F0C004	/* sllv        $t8, $s0, $t7 */
	.word	0x2D210020	/* sltiu       $at, $t1, 0x20 */
	.word	0x01D8C821	/* addu        $t9, $t6, $t8 */
	.word	0xAFA9003C	/* sw          $t1, 0x3C($sp) */
	.word	0x1420FFF0	/* bnez        $at, . + 4 + (-0x10 << 2) */
	.word	0xAFB90038	/* sw          $t9, 0x38($sp) */
	.word	0x8FAA0040	/* lw          $t2, 0x40($sp) */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x8FA20038	/* lw          $v0, 0x38($sp) */
	.word	0x8FB00018	/* lw          $s0, 0x18($sp) */
	.word	0x27BD0040	/* addiu       $sp, $sp, 0x40 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC2AA880	/* sw          $t2, -0x5780($at) */
	.globl	vcd_pad_update
vcd_pad_update:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x0C0048CB	/* jal         vcd_PadRead */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0xAFA2002C	/* sw          $v0, 0x2C($sp) */
	.word	0x8FAE002C	/* lw          $t6, 0x2C($sp) */
	.word	0x00000000	/* nop */
	.word	0x31D8FFFF	/* andi        $t8, $t6, 0xFFFF */
	.word	0x33190002	/* andi        $t9, $t8, 0x2 */
	.word	0x000E7C02	/* srl         $t7, $t6, 16 */
	.word	0xAFAF0028	/* sw          $t7, 0x28($sp) */
	.word	0x1320000C	/* beqz        $t9, . + 4 + (0xC << 2) */
	.word	0xAFB8002C	/* sw          $t8, 0x2C($sp) */
	.word	0x8FA80028	/* lw          $t0, 0x28($sp) */
	.word	0x00000000	/* nop */
	.word	0x31090800	/* andi        $t1, $t0, 0x800 */
	.word	0x11200007	/* beqz        $t1, . + 4 + (0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0x310A0004	/* andi        $t2, $t0, 0x4 */
	.word	0x11400004	/* beqz        $t2, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240B0001	/* addiu       $t3, $zero, 0x1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC2B6FA0	/* sw          $t3, 0x6FA0($at) */
	.word	0x8FAC0028	/* lw          $t4, 0x28($sp) */
	.word	0x00000000	/* nop */
	.word	0x318D0002	/* andi        $t5, $t4, 0x2 */
	.word	0x11A0000A	/* beqz        $t5, . + 4 + (0xA << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FAF002C	/* lw          $t7, 0x2C($sp) */
	.word	0x00000000	/* nop */
	.word	0x31EE0800	/* andi        $t6, $t7, 0x800 */
	.word	0x11C00005	/* beqz        $t6, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x31F80004	/* andi        $t8, $t7, 0x4 */
	.word	0x13000002	/* beqz        $t8, . + 4 + (0x2 << 2) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC206FA0	/* sw          $zero, 0x6FA0($at) */
	.word	0x8FB9002C	/* lw          $t9, 0x2C($sp) */
	.word	0x8FA90028	/* lw          $t1, 0x28($sp) */
	.word	0x0C00476D	/* jal         vcd_pad_edges */
	.word	0x03292025	/* or          $a0, $t9, $t1 */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC226FA4	/* sw          $v0, 0x6FA4($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.globl	vcd_cd_init
vcd_cd_init:
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x27BDFFB0	/* addiu       $sp, $sp, -0x50 */
	.word	0xAC20A880	/* sw          $zero, -0x5780($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0xAC206FA4	/* sw          $zero, 0x6FA4($at) */
	.word	0xAFA0004C	/* sw          $zero, 0x4C($sp) */
	.word	0x8FAE004C	/* lw          $t6, 0x4C($sp) */
	.word	0x8FAF004C	/* lw          $t7, 0x4C($sp) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x002E0821	/* addu        $at, $at, $t6 */
	.word	0xA020A888	/* sb          $zero, -0x5778($at) */
	.word	0x25F80001	/* addiu       $t8, $t7, 0x1 */
	.word	0x2F010020	/* sltiu       $at, $t8, 0x20 */
	.word	0x1420FFF8	/* bnez        $at, . + 4 + (-0x8 << 2) */
	.word	0xAFB8004C	/* sw          $t8, 0x4C($sp) */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F396FA0	/* lw          $t9, 0x6FA0($t9) */
	.word	0x00000000	/* nop */
	.word	0x13200004	/* beqz        $t9, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848A60	/* addiu       $a0, $a0, -0x75A0 */
	.word	0x0C0045CA	/* jal         vcd_cd_install_handler */
	.word	0x00000000	/* nop */
	.word	0x0C00411C	/* jal         vcd_send_request */
	.word	0x24040001	/* addiu       $a0, $zero, 0x1 */
	.word	0x0C0045B1	/* jal         vcd_spu_play_cd_audio */
	.word	0x00000000	/* nop */
	.word	0x0C00443B	/* jal         vcd_reset_state */
	.word	0x00000000	/* nop */
	.word	0x27A80030	/* addiu       $t0, $sp, 0x30 */
	.word	0xAFA80010	/* sw          $t0, 0x10($sp) */
	.word	0x24040001	/* addiu       $a0, $zero, 0x1 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x0C004636	/* jal         vcd_cd_command */
	.word	0x27A70034	/* addiu       $a3, $sp, 0x34 */
	.word	0x3C098002	/* lui         $t1, 0x8002 */
	.word	0x8D296FA0	/* lw          $t1, 0x6FA0($t1) */
	.word	0x00000000	/* nop */
	.word	0x11200007	/* beqz        $t1, . + 4 + (0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0x27AA0034	/* addiu       $t2, $sp, 0x34 */
	.word	0x91450000	/* lbu         $a1, 0x0($t2) */
	.word	0x91460001	/* lbu         $a2, 0x1($t2) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848A80	/* addiu       $a0, $a0, -0x7580 */
	.word	0x240B0002	/* addiu       $t3, $zero, 0x2 */
	.word	0x27AC0044	/* addiu       $t4, $sp, 0x44 */
	.word	0xA18B0000	/* sb          $t3, 0x0($t4) */
	.word	0x27AD0030	/* addiu       $t5, $sp, 0x30 */
	.word	0xAFAD0010	/* sw          $t5, 0x10($sp) */
	.word	0x2404000E	/* addiu       $a0, $zero, 0xE */
	.word	0x27A50044	/* addiu       $a1, $sp, 0x44 */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0x0C004636	/* jal         vcd_cd_command */
	.word	0x27A70034	/* addiu       $a3, $sp, 0x34 */
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCE6FA0	/* lw          $t6, 0x6FA0($t6) */
	.word	0x00000000	/* nop */
	.word	0x11C00007	/* beqz        $t6, . + 4 + (0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0x27AF0034	/* addiu       $t7, $sp, 0x34 */
	.word	0x91E50000	/* lbu         $a1, 0x0($t7) */
	.word	0x91E60001	/* lbu         $a2, 0x1($t7) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848A98	/* addiu       $a0, $a0, -0x7568 */
	.word	0x27B80030	/* addiu       $t8, $sp, 0x30 */
	.word	0xAFB80010	/* sw          $t8, 0x10($sp) */
	.word	0x24040008	/* addiu       $a0, $zero, 0x8 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x0C00468D	/* jal         vcd_cd_command_wait */
	.word	0x27A70034	/* addiu       $a3, $sp, 0x34 */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F396FA0	/* lw          $t9, 0x6FA0($t9) */
	.word	0x00000000	/* nop */
	.word	0x13200007	/* beqz        $t9, . + 4 + (0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0x27A80034	/* addiu       $t0, $sp, 0x34 */
	.word	0x91050000	/* lbu         $a1, 0x0($t0) */
	.word	0x91060001	/* lbu         $a2, 0x1($t0) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848AB4	/* addiu       $a0, $a0, -0x754C */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x27BD0050	/* addiu       $sp, $sp, 0x50 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_set_clear_background
vcd_set_clear_background:
	.word	0x240E0001	/* addiu       $t6, $zero, 0x1 */
	.word	0xA08E0018	/* sb          $t6, 0x18($a0) */
	.word	0xA0800019	/* sb          $zero, 0x19($a0) */
	.word	0xA080001A	/* sb          $zero, 0x1A($a0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA080001B	/* sb          $zero, 0x1B($a0) */
	.globl	vcd_system_init
vcd_system_init:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x0C0045A9	/* jal         vcd_spu_mute_cd_audio */
	.word	0x00000000	/* nop */
	.word	0x0C0048E0	/* jal         vcd_ResetCallback */
	.word	0x00000000	/* nop */
	.word	0x0C004CFE	/* jal         vcd_SetDispMask */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x0C004A94	/* jal         vcd_SetVideoMode */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x0C0048B8	/* jal         vcd_PadInit */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x0C0061E8	/* jal         vcd_ChangeClearPAD */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x0C004C08	/* jal         vcd_ResetGraph */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x0C004C9E	/* jal         vcd_SetGraphDebug */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x0C0047BB	/* jal         vcd_cd_init */
	.word	0x00000000	/* nop */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_play
vcd_play:
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x0C00481E	/* jal         vcd_system_init */
	.word	0x00000000	/* nop */
	.word	0x8FAF002C	/* lw          $t7, 0x2C($sp) */
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x25CEA790	/* addiu       $t6, $t6, -0x5870 */
	.word	0x15CF0004	/* bne         $t6, $t7, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x25D80078	/* addiu       $t8, $t6, 0x78 */
	.word	0x10000004	/* b           . + 4 + (0x4 << 2) */
	.word	0xAFB8002C	/* sw          $t8, 0x2C($sp) */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x2739A790	/* addiu       $t9, $t9, -0x5870 */
	.word	0xAFB9002C	/* sw          $t9, 0x2C($sp) */
	.word	0x0C00478C	/* jal         vcd_pad_update */
	.word	0x00000000	/* nop */
	.word	0x0C0043F8	/* jal         vcd_poll */
	.word	0x00000000	/* nop */
	.word	0x8FA4002C	/* lw          $a0, 0x2C($sp) */
	.word	0x24050002	/* addiu       $a1, $zero, 0x2 */
	.word	0x0C004E04	/* jal         vcd_ClearOTag */
	.word	0x24840070	/* addiu       $a0, $a0, 0x70 */
	.word	0x0C004D23	/* jal         vcd_DrawSync */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x0C004AA0	/* jal         vcd_VSync */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x8FA4002C	/* lw          $a0, 0x2C($sp) */
	.word	0x0C004E87	/* jal         vcd_PutDrawEnv */
	.word	0x00000000	/* nop */
	.word	0x8FA4002C	/* lw          $a0, 0x2C($sp) */
	.word	0x0C004EF6	/* jal         vcd_PutDispEnv */
	.word	0x2484005C	/* addiu       $a0, $a0, 0x5C */
	.word	0x8FA4002C	/* lw          $a0, 0x2C($sp) */
	.word	0x0C004E6D	/* jal         vcd_DrawOTag */
	.word	0x24840070	/* addiu       $a0, $a0, 0x70 */
	.word	0x1000FFDF	/* b           . + 4 + (-0x21 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_log_init
vcd_log_init:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x240E000B	/* addiu       $t6, $zero, 0xB */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0xAC2EAA28	/* sw          $t6, -0x55D8($at) */
	.word	0x2484A8B0	/* addiu       $a0, $a0, -0x5750 */
	.word	0x0C005F68	/* jal         vcd_bzero */
	.word	0x24050176	/* addiu       $a1, $zero, 0x176 */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_log_set_line
vcd_log_set_line:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFA40028	/* sw          $a0, 0x28($sp) */
	.word	0x8FAE0028	/* lw          $t6, 0x28($sp) */
	.word	0xAFA5002C	/* sw          $a1, 0x2C($sp) */
	.word	0x000E7900	/* sll         $t7, $t6, 4 */
	.word	0x3C188002	/* lui         $t8, 0x8002 */
	.word	0x01EE7821	/* addu        $t7, $t7, $t6 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x000F7840	/* sll         $t7, $t7, 1 */
	.word	0x2718A8B0	/* addiu       $t8, $t8, -0x5750 */
	.word	0x8FA5002C	/* lw          $a1, 0x2C($sp) */
	.word	0x0C005F74	/* jal         vcd_strcpy */
	.word	0x01F82021	/* addu        $a0, $t7, $t8 */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_log_print
vcd_log_print:
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCEAA28	/* lw          $t6, -0x55D8($t6) */
	.word	0x27BDFFD0	/* addiu       $sp, $sp, -0x30 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x11C00012	/* beqz        $t6, . + 4 + (0x12 << 2) */
	.word	0xAFA0002C	/* sw          $zero, 0x2C($sp) */
	.word	0x8FAF002C	/* lw          $t7, 0x2C($sp) */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x000FC100	/* sll         $t8, $t7, 4 */
	.word	0x030FC021	/* addu        $t8, $t8, $t7 */
	.word	0x0018C040	/* sll         $t8, $t8, 1 */
	.word	0x2739A8B0	/* addiu       $t9, $t9, -0x5750 */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x24848AD0	/* addiu       $a0, $a0, -0x7530 */
	.word	0x0C00599F	/* jal         vcd_KanjiFntPrint */
	.word	0x03192821	/* addu        $a1, $t8, $t9 */
	.word	0x8FA8002C	/* lw          $t0, 0x2C($sp) */
	.word	0x3C0A8002	/* lui         $t2, 0x8002 */
	.word	0x8D4AAA28	/* lw          $t2, -0x55D8($t2) */
	.word	0x25090001	/* addiu       $t1, $t0, 0x1 */
	.word	0x012A082B	/* sltu        $at, $t1, $t2 */
	.word	0x1420FFF0	/* bnez        $at, . + 4 + (-0x10 << 2) */
	.word	0xAFA9002C	/* sw          $t1, 0x2C($sp) */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x27BD0030	/* addiu       $sp, $sp, 0x30 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_log_flush
vcd_log_flush:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFA40028	/* sw          $a0, 0x28($sp) */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x8FA40028	/* lw          $a0, 0x28($sp) */
	.word	0x0C0058B2	/* jal         vcd_KanjiFntFlush */
	.word	0x00000000	/* nop */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_log_clear
vcd_log_clear:
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCEAA28	/* lw          $t6, -0x55D8($t6) */
	.word	0x27BDFFE8	/* addiu       $sp, $sp, -0x18 */
	.word	0x11C0000F	/* beqz        $t6, . + 4 + (0xF << 2) */
	.word	0xAFA00014	/* sw          $zero, 0x14($sp) */
	.word	0x8FAF0014	/* lw          $t7, 0x14($sp) */
	.word	0x8FB90014	/* lw          $t9, 0x14($sp) */
	.word	0x000FC100	/* sll         $t8, $t7, 4 */
	.word	0x030FC021	/* addu        $t8, $t8, $t7 */
	.word	0x0018C040	/* sll         $t8, $t8, 1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x3C098002	/* lui         $t1, 0x8002 */
	.word	0x8D29AA28	/* lw          $t1, -0x55D8($t1) */
	.word	0x00380821	/* addu        $at, $at, $t8 */
	.word	0xA020A8B0	/* sb          $zero, -0x5750($at) */
	.word	0x27280001	/* addiu       $t0, $t9, 0x1 */
	.word	0x0109082B	/* sltu        $at, $t0, $t1 */
	.word	0x1420FFF3	/* bnez        $at, . + 4 + (-0xD << 2) */
	.word	0xAFA80014	/* sw          $t0, 0x14($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0018	/* addiu       $sp, $sp, 0x18 */
