/*
 * scph5903/vcd/vcdctl: SCPH-5903's Video CD control module, vcdctl (its own code, MIPS cc 3.x: not the BIOS compiler)
 * Data as code: the ROM's words (scph5903), not decompiled (docs/shell.md "PsyQ-built code stays
 * a listing"); every label is a global symbol. Made by tools/listing2src.py.
 */
	.set	noreorder
	.set	noat
	.text
	.globl	vcd_cd_begin
vcd_cd_begin:
	.word	0x27BDFFA0	/* addiu       $sp, $sp, -0x60 */
	.word	0xAFBF0024	/* sw          $ra, 0x24($sp) */
	.word	0x0C004733	/* jal         vcd_vblank_install */
	.word	0xAFB00020	/* sw          $s0, 0x20($sp) */
	.word	0x0C0045CA	/* jal         vcd_cd_install_handler */
	.word	0x00000000	/* nop */
	.word	0x0C00443B	/* jal         vcd_reset_state */
	.word	0x00000000	/* nop */
	.word	0x27AE0040	/* addiu       $t6, $sp, 0x40 */
	.word	0xAFAE0010	/* sw          $t6, 0x10($sp) */
	.word	0x2404000F	/* addiu       $a0, $zero, 0xF */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x0C004636	/* jal         vcd_cd_command */
	.word	0x27A70044	/* addiu       $a3, $sp, 0x44 */
	.word	0x27AF0044	/* addiu       $t7, $sp, 0x44 */
	.word	0x91F00001	/* lbu         $s0, 0x1($t7) */
	.word	0x27B80054	/* addiu       $t8, $sp, 0x54 */
	.word	0xA3100000	/* sb          $s0, 0x0($t8) */
	.word	0x27B90054	/* addiu       $t9, $sp, 0x54 */
	.word	0xA3B0005F	/* sb          $s0, 0x5F($sp) */
	.word	0x93280000	/* lbu         $t0, 0x0($t9) */
	.word	0x2401FFFB	/* addiu       $at, $zero, -0x5 */
	.word	0x01014824	/* and         $t1, $t0, $at */
	.word	0xA3290000	/* sb          $t1, 0x0($t9) */
	.word	0x27AA0054	/* addiu       $t2, $sp, 0x54 */
	.word	0x914B0000	/* lbu         $t3, 0x0($t2) */
	.word	0x27AD0040	/* addiu       $t5, $sp, 0x40 */
	.word	0x356C0002	/* ori         $t4, $t3, 0x2 */
	.word	0xA14C0000	/* sb          $t4, 0x0($t2) */
	.word	0xAFAD0010	/* sw          $t5, 0x10($sp) */
	.word	0x2404000E	/* addiu       $a0, $zero, 0xE */
	.word	0x27A50054	/* addiu       $a1, $sp, 0x54 */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0x0C004636	/* jal         vcd_cd_command */
	.word	0x27A70044	/* addiu       $a3, $sp, 0x44 */
	.word	0x8FBF0024	/* lw          $ra, 0x24($sp) */
	.word	0x8FB00020	/* lw          $s0, 0x20($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0060	/* addiu       $sp, $sp, 0x60 */
	.globl	vcd_cd_end
vcd_cd_end:
	.word	0x27BDFFB0	/* addiu       $sp, $sp, -0x50 */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0xAFA40050	/* sw          $a0, 0x50($sp) */
	.word	0x27AE0034	/* addiu       $t6, $sp, 0x34 */
	.word	0xAFAE0010	/* sw          $t6, 0x10($sp) */
	.word	0x24040008	/* addiu       $a0, $zero, 0x8 */
	.word	0x27A70038	/* addiu       $a3, $sp, 0x38 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x0C00468D	/* jal         vcd_cd_command_wait */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x93AF0050	/* lbu         $t7, 0x50($sp) */
	.word	0x27B80048	/* addiu       $t8, $sp, 0x48 */
	.word	0x27B90034	/* addiu       $t9, $sp, 0x34 */
	.word	0xA30F0000	/* sb          $t7, 0x0($t8) */
	.word	0xAFB90010	/* sw          $t9, 0x10($sp) */
	.word	0x2404000E	/* addiu       $a0, $zero, 0xE */
	.word	0x27A50048	/* addiu       $a1, $sp, 0x48 */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0x0C004636	/* jal         vcd_cd_command */
	.word	0x27A70038	/* addiu       $a3, $sp, 0x38 */
	.word	0x27A80034	/* addiu       $t0, $sp, 0x34 */
	.word	0xAFA80010	/* sw          $t0, 0x10($sp) */
	.word	0x2404000C	/* addiu       $a0, $zero, 0xC */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x0C004636	/* jal         vcd_cd_command */
	.word	0x27A70038	/* addiu       $a3, $sp, 0x38 */
	.word	0x0C0045C0	/* jal         vcd_cd_remove_handler */
	.word	0x00000000	/* nop */
	.word	0x0C004729	/* jal         vcd_vblank_remove */
	.word	0x00000000	/* nop */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x27BD0050	/* addiu       $sp, $sp, 0x50 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_check_disc
vcd_check_disc:
	.word	0x27BDFF90	/* addiu       $sp, $sp, -0x70 */
	.word	0xAFBF0024	/* sw          $ra, 0x24($sp) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0xAFB00020	/* sw          $s0, 0x20($sp) */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848880	/* addiu       $a0, $a0, -0x7780 */
	.word	0x0C004020	/* jal         vcd_cd_begin */
	.word	0x00000000	/* nop */
	.word	0x240EFFFF	/* addiu       $t6, $zero, -0x1 */
	.word	0x240F0001	/* addiu       $t7, $zero, 0x1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xA3A20043	/* sb          $v0, 0x43($sp) */
	.word	0xAFAE006C	/* sw          $t6, 0x6C($sp) */
	.word	0xAFAF0068	/* sw          $t7, 0x68($sp) */
	.word	0xAC206FA4	/* sw          $zero, 0x6FA4($at) */
	.word	0x24180001	/* addiu       $t8, $zero, 0x1 */
	.word	0x27B90058	/* addiu       $t9, $sp, 0x58 */
	.word	0xA3380000	/* sb          $t8, 0x0($t9) */
	.word	0x8FA8006C	/* lw          $t0, 0x6C($sp) */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x15010037	/* bne         $t0, $at, . + 4 + (0x37 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C00427A	/* jal         vcd_build_status */
	.word	0x27A40060	/* addiu       $a0, $sp, 0x60 */
	.word	0x27A40058	/* addiu       $a0, $sp, 0x58 */
	.word	0x24840001	/* addiu       $a0, $a0, 0x1 */
	.word	0x27A50060	/* addiu       $a1, $sp, 0x60 */
	.word	0x0C005F58	/* jal         vcd_memcpy */
	.word	0x24060005	/* addiu       $a2, $zero, 0x5 */
	.word	0x0C004143	/* jal         vcd_get_status_code */
	.word	0x00000000	/* nop */
	.word	0x24010080	/* addiu       $at, $zero, 0x80 */
	.word	0x10410024	/* beq         $v0, $at, . + 4 + (0x24 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FA90068	/* lw          $t1, 0x68($sp) */
	.word	0x00000000	/* nop */
	.word	0x11200005	/* beqz        $t1, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0xAFA00068	/* sw          $zero, 0x68($sp) */
	.word	0x240A0001	/* addiu       $t2, $zero, 0x1 */
	.word	0x27AB0058	/* addiu       $t3, $sp, 0x58 */
	.word	0xA16A0004	/* sb          $t2, 0x4($t3) */
	.word	0x27AC0044	/* addiu       $t4, $sp, 0x44 */
	.word	0xAFAC0010	/* sw          $t4, 0x10($sp) */
	.word	0x2404001F	/* addiu       $a0, $zero, 0x1F */
	.word	0x27A50058	/* addiu       $a1, $sp, 0x58 */
	.word	0x24060006	/* addiu       $a2, $zero, 0x6 */
	.word	0x0C004636	/* jal         vcd_cd_command */
	.word	0x27A70048	/* addiu       $a3, $sp, 0x48 */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x27A40048	/* addiu       $a0, $sp, 0x48 */
	.word	0x0C004317	/* jal         vcd_handle_request */
	.word	0x24840001	/* addiu       $a0, $a0, 0x1 */
	.word	0x0C004133	/* jal         vcd_get_result */
	.word	0x00000000	/* nop */
	.word	0x00408025	/* move        $s0, $v0 */
	.word	0x24010001	/* addiu       $at, $zero, 0x1 */
	.word	0x12010005	/* beq         $s0, $at, . + 4 + (0x5 << 2) */
	.word	0x24010002	/* addiu       $at, $zero, 0x2 */
	.word	0x12010006	/* beq         $s0, $at, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x10000007	/* b           . + 4 + (0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240D0001	/* addiu       $t5, $zero, 0x1 */
	.word	0x10000004	/* b           . + 4 + (0x4 << 2) */
	.word	0xAFAD006C	/* sw          $t5, 0x6C($sp) */
	.word	0x10000002	/* b           . + 4 + (0x2 << 2) */
	.word	0xAFA0006C	/* sw          $zero, 0x6C($sp) */
	.word	0xAFA0006C	/* sw          $zero, 0x6C($sp) */
	.word	0x0C004704	/* jal         vcd_wait_vblanks */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x8FAE006C	/* lw          $t6, 0x6C($sp) */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x11C1FFCB	/* beq         $t6, $at, . + 4 + (-0x35 << 2) */
	.word	0x00000000	/* nop */
	.word	0x93A40043	/* lbu         $a0, 0x43($sp) */
	.word	0x0C004048	/* jal         vcd_cd_end */
	.word	0x00000000	/* nop */
	.word	0x8FAF006C	/* lw          $t7, 0x6C($sp) */
	.word	0x00000000	/* nop */
	.word	0x11E00006	/* beqz        $t7, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848894	/* addiu       $a0, $a0, -0x776C */
	.word	0x10000004	/* b           . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x2484889C	/* addiu       $a0, $a0, -0x7764 */
	.word	0x8FBF0024	/* lw          $ra, 0x24($sp) */
	.word	0x8FA2006C	/* lw          $v0, 0x6C($sp) */
	.word	0x8FB00020	/* lw          $s0, 0x20($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0070	/* addiu       $sp, $sp, 0x70 */
	.globl	vcd_wait_response
vcd_wait_response:
	.word	0x27BDFFA0	/* addiu       $sp, $sp, -0x60 */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x248488A8	/* addiu       $a0, $a0, -0x7758 */
	.word	0x0C004020	/* jal         vcd_cd_begin */
	.word	0x00000000	/* nop */
	.word	0x240EFFFF	/* addiu       $t6, $zero, -0x1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xA3A20033	/* sb          $v0, 0x33($sp) */
	.word	0xAFAE005C	/* sw          $t6, 0x5C($sp) */
	.word	0xAC206FA4	/* sw          $zero, 0x6FA4($at) */
	.word	0x240F0001	/* addiu       $t7, $zero, 0x1 */
	.word	0x27B8004C	/* addiu       $t8, $sp, 0x4C */
	.word	0xA30F0000	/* sb          $t7, 0x0($t8) */
	.word	0x8FB9005C	/* lw          $t9, 0x5C($sp) */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x1721002B	/* bne         $t9, $at, . + 4 + (0x2B << 2) */
	.word	0xAFA00034	/* sw          $zero, 0x34($sp) */
	.word	0x0C00427A	/* jal         vcd_build_status */
	.word	0x27A40054	/* addiu       $a0, $sp, 0x54 */
	.word	0x27A4004C	/* addiu       $a0, $sp, 0x4C */
	.word	0x24840001	/* addiu       $a0, $a0, 0x1 */
	.word	0x27A50054	/* addiu       $a1, $sp, 0x54 */
	.word	0x0C005F58	/* jal         vcd_memcpy */
	.word	0x24060005	/* addiu       $a2, $zero, 0x5 */
	.word	0x24080002	/* addiu       $t0, $zero, 0x2 */
	.word	0x27A9004C	/* addiu       $t1, $sp, 0x4C */
	.word	0xA1280004	/* sb          $t0, 0x4($t1) */
	.word	0x27AA0038	/* addiu       $t2, $sp, 0x38 */
	.word	0xAFAA0010	/* sw          $t2, 0x10($sp) */
	.word	0x2404001F	/* addiu       $a0, $zero, 0x1F */
	.word	0x27A5004C	/* addiu       $a1, $sp, 0x4C */
	.word	0x24060006	/* addiu       $a2, $zero, 0x6 */
	.word	0x0C004636	/* jal         vcd_cd_command */
	.word	0x27A7003C	/* addiu       $a3, $sp, 0x3C */
	.word	0x10400004	/* beqz        $v0, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x27A4003C	/* addiu       $a0, $sp, 0x3C */
	.word	0x0C004317	/* jal         vcd_handle_request */
	.word	0x24840001	/* addiu       $a0, $a0, 0x1 */
	.word	0x0C00413A	/* jal         vcd_get_acked */
	.word	0x00000000	/* nop */
	.word	0x24010001	/* addiu       $at, $zero, 0x1 */
	.word	0x14410004	/* bne         $v0, $at, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240B0001	/* addiu       $t3, $zero, 0x1 */
	.word	0x1000000D	/* b           . + 4 + (0xD << 2) */
	.word	0xAFAB005C	/* sw          $t3, 0x5C($sp) */
	.word	0x0C004704	/* jal         vcd_wait_vblanks */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x8FAC0034	/* lw          $t4, 0x34($sp) */
	.word	0x00000000	/* nop */
	.word	0x258D0001	/* addiu       $t5, $t4, 0x1 */
	.word	0x29A1000A	/* slti        $at, $t5, 0xA */
	.word	0x10200005	/* beqz        $at, . + 4 + (0x5 << 2) */
	.word	0xAFAD0034	/* sw          $t5, 0x34($sp) */
	.word	0x8FAE005C	/* lw          $t6, 0x5C($sp) */
	.word	0x2401FFFF	/* addiu       $at, $zero, -0x1 */
	.word	0x11C1FFD7	/* beq         $t6, $at, . + 4 + (-0x29 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FAF005C	/* lw          $t7, 0x5C($sp) */
	.word	0x24010001	/* addiu       $at, $zero, 0x1 */
	.word	0x15E10006	/* bne         $t7, $at, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x248488C0	/* addiu       $a0, $a0, -0x7740 */
	.word	0x10000005	/* b           . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x248488CC	/* addiu       $a0, $a0, -0x7734 */
	.word	0xAFA0005C	/* sw          $zero, 0x5C($sp) */
	.word	0x93A40033	/* lbu         $a0, 0x33($sp) */
	.word	0x0C004048	/* jal         vcd_cd_end */
	.word	0x00000000	/* nop */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x8FA2005C	/* lw          $v0, 0x5C($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0060	/* addiu       $sp, $sp, 0x60 */
	.globl	vcd_send_request
vcd_send_request:
	.word	0x27BDFFB0	/* addiu       $sp, $sp, -0x50 */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0xAFA40050	/* sw          $a0, 0x50($sp) */
	.word	0x27AF0048	/* addiu       $t7, $sp, 0x48 */
	.word	0x240E0002	/* addiu       $t6, $zero, 0x2 */
	.word	0xA1EE0000	/* sb          $t6, 0x0($t7) */
	.word	0x93B80050	/* lbu         $t8, 0x50($sp) */
	.word	0x27B90048	/* addiu       $t9, $sp, 0x48 */
	.word	0x27A80034	/* addiu       $t0, $sp, 0x34 */
	.word	0xA3380001	/* sb          $t8, 0x1($t9) */
	.word	0xAFA80010	/* sw          $t0, 0x10($sp) */
	.word	0x2404001F	/* addiu       $a0, $zero, 0x1F */
	.word	0x27A50048	/* addiu       $a1, $sp, 0x48 */
	.word	0x27A70038	/* addiu       $a3, $sp, 0x38 */
	.word	0x0C004636	/* jal         vcd_cd_command */
	.word	0x24060006	/* addiu       $a2, $zero, 0x6 */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x27BD0050	/* addiu       $sp, $sp, 0x50 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_set_result
vcd_set_result:
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC24A714	/* sw          $a0, -0x58EC($at) */
	.globl	vcd_get_result
vcd_get_result:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A714	/* lw          $v0, -0x58EC($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_set_acked
vcd_set_acked:
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xAC24A710	/* sw          $a0, -0x58F0($at) */
	.globl	vcd_get_acked
vcd_get_acked:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x8C42A710	/* lw          $v0, -0x58F0($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_set_status_code
vcd_set_status_code:
	.word	0xAFA40000	/* sw          $a0, 0x0($sp) */
	.word	0x93AE0000	/* lbu         $t6, 0x0($sp) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA02E91F0	/* sb          $t6, -0x6E10($at) */
	.globl	vcd_get_status_code
vcd_get_status_code:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x904291F0	/* lbu         $v0, -0x6E10($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_set_cd_state
vcd_set_cd_state:
	.word	0xAFA40000	/* sw          $a0, 0x0($sp) */
	.word	0x93AE0000	/* lbu         $t6, 0x0($sp) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x03E00008	/* jr          $ra */
	.word	0xA02E91F4	/* sb          $t6, -0x6E0C($at) */
	.globl	vcd_get_cd_state
vcd_get_cd_state:
	.word	0x3C028002	/* lui         $v0, 0x8002 */
	.word	0x904291F4	/* lbu         $v0, -0x6E0C($v0) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_update_status
vcd_update_status:
	.word	0x27BDFFB8	/* addiu       $sp, $sp, -0x48 */
	.word	0xAFBF001C	/* sw          $ra, 0x1C($sp) */
	.word	0x27AE0044	/* addiu       $t6, $sp, 0x44 */
	.word	0xAFAE0010	/* sw          $t6, 0x10($sp) */
	.word	0x27A70034	/* addiu       $a3, $sp, 0x34 */
	.word	0x24040001	/* addiu       $a0, $zero, 0x1 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x0C004636	/* jal         vcd_cd_command */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x27AF0034	/* addiu       $t7, $sp, 0x34 */
	.word	0x91F80000	/* lbu         $t8, 0x0($t7) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x27A80044	/* addiu       $t0, $sp, 0x44 */
	.word	0x33190010	/* andi        $t9, $t8, 0x10 */
	.word	0xAC39A71C	/* sw          $t9, -0x58E4($at) */
	.word	0xAFA80010	/* sw          $t0, 0x10($sp) */
	.word	0x01E03825	/* move        $a3, $t7 */
	.word	0x2404001A	/* addiu       $a0, $zero, 0x1A */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x0C00468D	/* jal         vcd_cd_command_wait */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x27A90034	/* addiu       $t1, $sp, 0x34 */
	.word	0x912A0000	/* lbu         $t2, 0x0($t1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x314B0010	/* andi        $t3, $t2, 0x10 */
	.word	0xAC2BA720	/* sw          $t3, -0x58E0($at) */
	.word	0x912C0000	/* lbu         $t4, 0x0($t1) */
	.word	0x00000000	/* nop */
	.word	0x318D0080	/* andi        $t5, $t4, 0x80 */
	.word	0x11A00005	/* beqz        $t5, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C004147	/* jal         vcd_set_cd_state */
	.word	0x24040001	/* addiu       $a0, $zero, 0x1 */
	.word	0x10000013	/* b           . + 4 + (0x13 << 2) */
	.word	0x00000000	/* nop */
	.word	0x27AE0034	/* addiu       $t6, $sp, 0x34 */
	.word	0x91D80000	/* lbu         $t8, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0x33190002	/* andi        $t9, $t8, 0x2 */
	.word	0x17200005	/* bnez        $t9, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C004147	/* jal         vcd_set_cd_state */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x10000009	/* b           . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x27AF0034	/* addiu       $t7, $sp, 0x34 */
	.word	0x91E80000	/* lbu         $t0, 0x0($t7) */
	.word	0x00000000	/* nop */
	.word	0x310A0040	/* andi        $t2, $t0, 0x40 */
	.word	0x15400003	/* bnez        $t2, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C004147	/* jal         vcd_set_cd_state */
	.word	0x24040002	/* addiu       $a0, $zero, 0x2 */
	.word	0x27AB0034	/* addiu       $t3, $sp, 0x34 */
	.word	0x91690000	/* lbu         $t1, 0x0($t3) */
	.word	0x00000000	/* nop */
	.word	0x312C0008	/* andi        $t4, $t1, 0x8 */
	.word	0x1180000A	/* beqz        $t4, . + 4 + (0xA << 2) */
	.word	0x00000000	/* nop */
	.word	0x916D0001	/* lbu         $t5, 0x1($t3) */
	.word	0x00000000	/* nop */
	.word	0x31AE0040	/* andi        $t6, $t5, 0x40 */
	.word	0x11C00005	/* beqz        $t6, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C00413E	/* jal         vcd_set_status_code */
	.word	0x24040080	/* addiu       $a0, $zero, 0x80 */
	.word	0x1000000C	/* b           . + 4 + (0xC << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C188002	/* lui         $t8, 0x8002 */
	.word	0x8F1891F8	/* lw          $t8, -0x6E08($t8) */
	.word	0x00000000	/* nop */
	.word	0x13000005	/* beqz        $t8, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C00413E	/* jal         vcd_set_status_code */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x10000003	/* b           . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C00413E	/* jal         vcd_set_status_code */
	.word	0x240400FF	/* addiu       $a0, $zero, 0xFF */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F39A71C	/* lw          $t9, -0x58E4($t9) */
	.word	0x00000000	/* nop */
	.word	0x13200009	/* beqz        $t9, . + 4 + (0x9 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0F8002	/* lui         $t7, 0x8002 */
	.word	0x8DEFA720	/* lw          $t7, -0x58E0($t7) */
	.word	0x00000000	/* nop */
	.word	0x15E00004	/* bnez        $t7, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x24080001	/* addiu       $t0, $zero, 0x1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC289200	/* sw          $t0, -0x6E00($at) */
	.word	0x3C0A8002	/* lui         $t2, 0x8002 */
	.word	0x8D4A9200	/* lw          $t2, -0x6E00($t2) */
	.word	0x00000000	/* nop */
	.word	0x1140000F	/* beqz        $t2, . + 4 + (0xF << 2) */
	.word	0x00000000	/* nop */
	.word	0x27A90034	/* addiu       $t1, $sp, 0x34 */
	.word	0x912C0000	/* lbu         $t4, 0x0($t1) */
	.word	0x00000000	/* nop */
	.word	0x318B0001	/* andi        $t3, $t4, 0x1 */
	.word	0x11600005	/* beqz        $t3, . + 4 + (0x5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x912D0001	/* lbu         $t5, 0x1($t1) */
	.word	0x00000000	/* nop */
	.word	0x31AE0080	/* andi        $t6, $t5, 0x80 */
	.word	0x15C00004	/* bnez        $t6, . + 4 + (0x4 << 2) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC209200	/* sw          $zero, -0x6E00($at) */
	.word	0x0C00413E	/* jal         vcd_set_status_code */
	.word	0x24040001	/* addiu       $a0, $zero, 0x1 */
	.word	0x3C188002	/* lui         $t8, 0x8002 */
	.word	0x9318A718	/* lbu         $t8, -0x58E8($t8) */
	.word	0x00000000	/* nop */
	.word	0x33190010	/* andi        $t9, $t8, 0x10 */
	.word	0x13200003	/* beqz        $t9, . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C00413E	/* jal         vcd_set_status_code */
	.word	0x2404000A	/* addiu       $a0, $zero, 0xA */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xA020A718	/* sb          $zero, -0x58E8($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAC2091F8	/* sw          $zero, -0x6E08($at) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x240F0080	/* addiu       $t7, $zero, 0x80 */
	.word	0xA42F91FC	/* sh          $t7, -0x6E04($at) */
	.word	0x27A80034	/* addiu       $t0, $sp, 0x34 */
	.word	0x910A0000	/* lbu         $t2, 0x0($t0) */
	.word	0x00000000	/* nop */
	.word	0x314C0010	/* andi        $t4, $t2, 0x10 */
	.word	0x11800004	/* beqz        $t4, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x240B0081	/* addiu       $t3, $zero, 0x81 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xA42B91FC	/* sh          $t3, -0x6E04($at) */
	.word	0x3C098002	/* lui         $t1, 0x8002 */
	.word	0x8D296FA4	/* lw          $t1, 0x6FA4($t1) */
	.word	0x00000000	/* nop */
	.word	0x312D0800	/* andi        $t5, $t1, 0x800 */
	.word	0x11A00006	/* beqz        $t5, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x95CE91FC	/* lhu         $t6, -0x6E04($t6) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x35D80020	/* ori         $t8, $t6, 0x20 */
	.word	0xA43891FC	/* sh          $t8, -0x6E04($at) */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F396FA4	/* lw          $t9, 0x6FA4($t9) */
	.word	0x00000000	/* nop */
	.word	0x332F0100	/* andi        $t7, $t9, 0x100 */
	.word	0x11E00006	/* beqz        $t7, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C088002	/* lui         $t0, 0x8002 */
	.word	0x950891FC	/* lhu         $t0, -0x6E04($t0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x350A0040	/* ori         $t2, $t0, 0x40 */
	.word	0xA42A91FC	/* sh          $t2, -0x6E04($at) */
	.word	0x3C0C8002	/* lui         $t4, 0x8002 */
	.word	0x8D8C6FA4	/* lw          $t4, 0x6FA4($t4) */
	.word	0x00000000	/* nop */
	.word	0x318B0010	/* andi        $t3, $t4, 0x10 */
	.word	0x11600006	/* beqz        $t3, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C098002	/* lui         $t1, 0x8002 */
	.word	0x952991FC	/* lhu         $t1, -0x6E04($t1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x352D0002	/* ori         $t5, $t1, 0x2 */
	.word	0xA42D91FC	/* sh          $t5, -0x6E04($at) */
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCE6FA4	/* lw          $t6, 0x6FA4($t6) */
	.word	0x00000000	/* nop */
	.word	0x31D80040	/* andi        $t8, $t6, 0x40 */
	.word	0x13000006	/* beqz        $t8, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x973991FC	/* lhu         $t9, -0x6E04($t9) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x372F0010	/* ori         $t7, $t9, 0x10 */
	.word	0xA42F91FC	/* sh          $t7, -0x6E04($at) */
	.word	0x3C088002	/* lui         $t0, 0x8002 */
	.word	0x8D086FA4	/* lw          $t0, 0x6FA4($t0) */
	.word	0x00000000	/* nop */
	.word	0x310A0080	/* andi        $t2, $t0, 0x80 */
	.word	0x11400006	/* beqz        $t2, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0C8002	/* lui         $t4, 0x8002 */
	.word	0x958C91FC	/* lhu         $t4, -0x6E04($t4) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x358B0004	/* ori         $t3, $t4, 0x4 */
	.word	0xA42B91FC	/* sh          $t3, -0x6E04($at) */
	.word	0x3C098002	/* lui         $t1, 0x8002 */
	.word	0x8D296FA4	/* lw          $t1, 0x6FA4($t1) */
	.word	0x00000000	/* nop */
	.word	0x312D0020	/* andi        $t5, $t1, 0x20 */
	.word	0x11A00006	/* beqz        $t5, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x95CE91FC	/* lhu         $t6, -0x6E04($t6) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x35D80008	/* ori         $t8, $t6, 0x8 */
	.word	0xA43891FC	/* sh          $t8, -0x6E04($at) */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F396FA4	/* lw          $t9, 0x6FA4($t9) */
	.word	0x00000000	/* nop */
	.word	0x332F1000	/* andi        $t7, $t9, 0x1000 */
	.word	0x11E00006	/* beqz        $t7, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C088002	/* lui         $t0, 0x8002 */
	.word	0x950891FC	/* lhu         $t0, -0x6E04($t0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x350A0100	/* ori         $t2, $t0, 0x100 */
	.word	0xA42A91FC	/* sh          $t2, -0x6E04($at) */
	.word	0x3C0C8002	/* lui         $t4, 0x8002 */
	.word	0x8D8C6FA4	/* lw          $t4, 0x6FA4($t4) */
	.word	0x00000000	/* nop */
	.word	0x318B4000	/* andi        $t3, $t4, 0x4000 */
	.word	0x11600006	/* beqz        $t3, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C098002	/* lui         $t1, 0x8002 */
	.word	0x952991FC	/* lhu         $t1, -0x6E04($t1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x352D0400	/* ori         $t5, $t1, 0x400 */
	.word	0xA42D91FC	/* sh          $t5, -0x6E04($at) */
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCE6FA4	/* lw          $t6, 0x6FA4($t6) */
	.word	0x00000000	/* nop */
	.word	0x31D88000	/* andi        $t8, $t6, 0x8000 */
	.word	0x13000006	/* beqz        $t8, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x973991FC	/* lhu         $t9, -0x6E04($t9) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x372F0800	/* ori         $t7, $t9, 0x800 */
	.word	0xA42F91FC	/* sh          $t7, -0x6E04($at) */
	.word	0x3C088002	/* lui         $t0, 0x8002 */
	.word	0x8D086FA4	/* lw          $t0, 0x6FA4($t0) */
	.word	0x00000000	/* nop */
	.word	0x310A2000	/* andi        $t2, $t0, 0x2000 */
	.word	0x11400006	/* beqz        $t2, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0C8002	/* lui         $t4, 0x8002 */
	.word	0x958C91FC	/* lhu         $t4, -0x6E04($t4) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x358B0200	/* ori         $t3, $t4, 0x200 */
	.word	0xA42B91FC	/* sh          $t3, -0x6E04($at) */
	.word	0x3C098002	/* lui         $t1, 0x8002 */
	.word	0x8D296FA4	/* lw          $t1, 0x6FA4($t1) */
	.word	0x00000000	/* nop */
	.word	0x312D0008	/* andi        $t5, $t1, 0x8 */
	.word	0x11A00006	/* beqz        $t5, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x95CE91FC	/* lhu         $t6, -0x6E04($t6) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x35D81000	/* ori         $t8, $t6, 0x1000 */
	.word	0xA43891FC	/* sh          $t8, -0x6E04($at) */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x8F396FA4	/* lw          $t9, 0x6FA4($t9) */
	.word	0x00000000	/* nop */
	.word	0x332F0002	/* andi        $t7, $t9, 0x2 */
	.word	0x11E00006	/* beqz        $t7, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C088002	/* lui         $t0, 0x8002 */
	.word	0x950891FC	/* lhu         $t0, -0x6E04($t0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x350A2000	/* ori         $t2, $t0, 0x2000 */
	.word	0xA42A91FC	/* sh          $t2, -0x6E04($at) */
	.word	0x3C0C8002	/* lui         $t4, 0x8002 */
	.word	0x8D8C6FA4	/* lw          $t4, 0x6FA4($t4) */
	.word	0x00000000	/* nop */
	.word	0x318B0004	/* andi        $t3, $t4, 0x4 */
	.word	0x11600006	/* beqz        $t3, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C098002	/* lui         $t1, 0x8002 */
	.word	0x952991FC	/* lhu         $t1, -0x6E04($t1) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x352D4000	/* ori         $t5, $t1, 0x4000 */
	.word	0xA42D91FC	/* sh          $t5, -0x6E04($at) */
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCE6FA4	/* lw          $t6, 0x6FA4($t6) */
	.word	0x00000000	/* nop */
	.word	0x31D80001	/* andi        $t8, $t6, 0x1 */
	.word	0x13000006	/* beqz        $t8, . + 4 + (0x6 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C198002	/* lui         $t9, 0x8002 */
	.word	0x973991FC	/* lhu         $t9, -0x6E04($t9) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x372F8000	/* ori         $t7, $t9, 0x8000 */
	.word	0xA42F91FC	/* sh          $t7, -0x6E04($at) */
	.word	0x3C088002	/* lui         $t0, 0x8002 */
	.word	0x950891FC	/* lhu         $t0, -0x6E04($t0) */
	.word	0x8FBF001C	/* lw          $ra, 0x1C($sp) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x01005027	/* not         $t2, $t0 */
	.word	0xA42A91FC	/* sh          $t2, -0x6E04($at) */
	.word	0x3142FFFF	/* andi        $v0, $t2, 0xFFFF */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0048	/* addiu       $sp, $sp, 0x48 */
	.globl	vcd_build_status
vcd_build_status:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFA40028	/* sw          $a0, 0x28($sp) */
	.word	0x8FAE0028	/* lw          $t6, 0x28($sp) */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x0C004150	/* jal         vcd_update_status */
	.word	0xA1C00004	/* sb          $zero, 0x4($t6) */
	.word	0x8FAF0028	/* lw          $t7, 0x28($sp) */
	.word	0x0C00414C	/* jal         vcd_get_cd_state */
	.word	0xA5E20000	/* sh          $v0, 0x0($t7) */
	.word	0x8FB80028	/* lw          $t8, 0x28($sp) */
	.word	0x0C004143	/* jal         vcd_get_status_code */
	.word	0xA3020002	/* sb          $v0, 0x2($t8) */
	.word	0x8FB90028	/* lw          $t9, 0x28($sp) */
	.word	0x00000000	/* nop */
	.word	0xA3220003	/* sb          $v0, 0x3($t9) */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_simulate_request
vcd_simulate_request:
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCE6FA4	/* lw          $t6, 0x6FA4($t6) */
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0x31CF0800	/* andi        $t7, $t6, 0x800 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0xAFA40028	/* sw          $a0, 0x28($sp) */
	.word	0x11E00010	/* beqz        $t7, . + 4 + (0x10 << 2) */
	.word	0xAFA5002C	/* sw          $a1, 0x2C($sp) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x248488E0	/* addiu       $a0, $a0, -0x7720 */
	.word	0x8FB9002C	/* lw          $t9, 0x2C($sp) */
	.word	0x24180001	/* addiu       $t8, $zero, 0x1 */
	.word	0xA3380000	/* sb          $t8, 0x0($t9) */
	.word	0x8FA8002C	/* lw          $t0, 0x2C($sp) */
	.word	0x24090002	/* addiu       $t1, $zero, 0x2 */
	.word	0xA1000001	/* sb          $zero, 0x1($t0) */
	.word	0x8FAA002C	/* lw          $t2, 0x2C($sp) */
	.word	0x00000000	/* nop */
	.word	0xA1490002	/* sb          $t1, 0x2($t2) */
	.word	0x8FAB002C	/* lw          $t3, 0x2C($sp) */
	.word	0x10000051	/* b           . + 4 + (0x51 << 2) */
	.word	0xA1600003	/* sb          $zero, 0x3($t3) */
	.word	0x3C0C8002	/* lui         $t4, 0x8002 */
	.word	0x8D8C6FA4	/* lw          $t4, 0x6FA4($t4) */
	.word	0x00000000	/* nop */
	.word	0x318D0004	/* andi        $t5, $t4, 0x4 */
	.word	0x11A00010	/* beqz        $t5, . + 4 + (0x10 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x248488EC	/* addiu       $a0, $a0, -0x7714 */
	.word	0x8FAF002C	/* lw          $t7, 0x2C($sp) */
	.word	0x240E0001	/* addiu       $t6, $zero, 0x1 */
	.word	0xA1EE0000	/* sb          $t6, 0x0($t7) */
	.word	0x8FB9002C	/* lw          $t9, 0x2C($sp) */
	.word	0x24180005	/* addiu       $t8, $zero, 0x5 */
	.word	0xA3380001	/* sb          $t8, 0x1($t9) */
	.word	0x8FA8002C	/* lw          $t0, 0x2C($sp) */
	.word	0x00000000	/* nop */
	.word	0xA1000002	/* sb          $zero, 0x2($t0) */
	.word	0x8FA9002C	/* lw          $t1, 0x2C($sp) */
	.word	0x1000003C	/* b           . + 4 + (0x3C << 2) */
	.word	0xA1200003	/* sb          $zero, 0x3($t1) */
	.word	0x3C0A8002	/* lui         $t2, 0x8002 */
	.word	0x8D4A6FA4	/* lw          $t2, 0x6FA4($t2) */
	.word	0x00000000	/* nop */
	.word	0x314B0008	/* andi        $t3, $t2, 0x8 */
	.word	0x11600010	/* beqz        $t3, . + 4 + (0x10 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x248488F8	/* addiu       $a0, $a0, -0x7708 */
	.word	0x8FAD002C	/* lw          $t5, 0x2C($sp) */
	.word	0x240C0001	/* addiu       $t4, $zero, 0x1 */
	.word	0xA1AC0000	/* sb          $t4, 0x0($t5) */
	.word	0x8FAF002C	/* lw          $t7, 0x2C($sp) */
	.word	0x240E0015	/* addiu       $t6, $zero, 0x15 */
	.word	0xA1EE0001	/* sb          $t6, 0x1($t7) */
	.word	0x8FB8002C	/* lw          $t8, 0x2C($sp) */
	.word	0x00000000	/* nop */
	.word	0xA3000002	/* sb          $zero, 0x2($t8) */
	.word	0x8FB9002C	/* lw          $t9, 0x2C($sp) */
	.word	0x10000027	/* b           . + 4 + (0x27 << 2) */
	.word	0xA3200003	/* sb          $zero, 0x3($t9) */
	.word	0x3C088002	/* lui         $t0, 0x8002 */
	.word	0x8D086FA4	/* lw          $t0, 0x6FA4($t0) */
	.word	0x00000000	/* nop */
	.word	0x31090040	/* andi        $t1, $t0, 0x40 */
	.word	0x11200008	/* beqz        $t1, . + 4 + (0x8 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848904	/* addiu       $a0, $a0, -0x76FC */
	.word	0x8FAB002C	/* lw          $t3, 0x2C($sp) */
	.word	0x240A0003	/* addiu       $t2, $zero, 0x3 */
	.word	0x1000001A	/* b           . + 4 + (0x1A << 2) */
	.word	0xA16A0000	/* sb          $t2, 0x0($t3) */
	.word	0x3C0C8002	/* lui         $t4, 0x8002 */
	.word	0x8D8C6FA4	/* lw          $t4, 0x6FA4($t4) */
	.word	0x00000000	/* nop */
	.word	0x318D0100	/* andi        $t5, $t4, 0x100 */
	.word	0x11A00008	/* beqz        $t5, . + 4 + (0x8 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848910	/* addiu       $a0, $a0, -0x76F0 */
	.word	0x8FAF002C	/* lw          $t7, 0x2C($sp) */
	.word	0x240E0002	/* addiu       $t6, $zero, 0x2 */
	.word	0x1000000D	/* b           . + 4 + (0xD << 2) */
	.word	0xA1EE0000	/* sb          $t6, 0x0($t7) */
	.word	0x3C188002	/* lui         $t8, 0x8002 */
	.word	0x8F186FA4	/* lw          $t8, 0x6FA4($t8) */
	.word	0x00000000	/* nop */
	.word	0x33190001	/* andi        $t9, $t8, 0x1 */
	.word	0x13200007	/* beqz        $t9, . + 4 + (0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x2484891C	/* addiu       $a0, $a0, -0x76E4 */
	.word	0x8FA9002C	/* lw          $t1, 0x2C($sp) */
	.word	0x24080004	/* addiu       $t0, $zero, 0x4 */
	.word	0xA1280000	/* sb          $t0, 0x0($t1) */
	.word	0x8FAA0028	/* lw          $t2, 0x28($sp) */
	.word	0x24010001	/* addiu       $at, $zero, 0x1 */
	.word	0x914B0003	/* lbu         $t3, 0x3($t2) */
	.word	0x00000000	/* nop */
	.word	0x15610004	/* bne         $t3, $at, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FAD002C	/* lw          $t5, 0x2C($sp) */
	.word	0x240C0080	/* addiu       $t4, $zero, 0x80 */
	.word	0xA1AC0000	/* sb          $t4, 0x0($t5) */
	.word	0x8FAE0028	/* lw          $t6, 0x28($sp) */
	.word	0x24010002	/* addiu       $at, $zero, 0x2 */
	.word	0x91CF0003	/* lbu         $t7, 0x3($t6) */
	.word	0x00000000	/* nop */
	.word	0x15E10004	/* bne         $t7, $at, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x8FB9002C	/* lw          $t9, 0x2C($sp) */
	.word	0x24180005	/* addiu       $t8, $zero, 0x5 */
	.word	0xA3380000	/* sb          $t8, 0x0($t9) */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_data_ready_cb
vcd_data_ready_cb:
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xAFA50004	/* sw          $a1, 0x4($sp) */
	.word	0xA020A718	/* sb          $zero, -0x58E8($at) */
	.word	0x908E0000	/* lbu         $t6, 0x0($a0) */
	.word	0x00000000	/* nop */
	.word	0x31CF0010	/* andi        $t7, $t6, 0x10 */
	.word	0x11E00004	/* beqz        $t7, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x90980000	/* lbu         $t8, 0x0($a0) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xA038A718	/* sb          $t8, -0x58E8($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_handle_request
vcd_handle_request:
	.word	0x27BDFFA0	/* addiu       $sp, $sp, -0x60 */
	.word	0xAFBF0024	/* sw          $ra, 0x24($sp) */
	.word	0xAFA40060	/* sw          $a0, 0x60($sp) */
	.word	0xAFB00020	/* sw          $s0, 0x20($sp) */
	.word	0xAFA0005C	/* sw          $zero, 0x5C($sp) */
	.word	0x0C00413E	/* jal         vcd_set_status_code */
	.word	0x240400FF	/* addiu       $a0, $zero, 0xFF */
	.word	0x8FAE0060	/* lw          $t6, 0x60($sp) */
	.word	0x00000000	/* nop */
	.word	0x91D00000	/* lbu         $s0, 0x0($t6) */
	.word	0x00000000	/* nop */
	.word	0x2E010081	/* sltiu       $at, $s0, 0x81 */
	.word	0x14200005	/* bnez        $at, . + 4 + (0x5 << 2) */
	.word	0x24010081	/* addiu       $at, $zero, 0x81 */
	.word	0x120100CC	/* beq         $s0, $at, . + 4 + (0xCC << 2) */
	.word	0x00000000	/* nop */
	.word	0x100000CC	/* b           . + 4 + (0xCC << 2) */
	.word	0x00000000	/* nop */
	.word	0x2E010008	/* sltiu       $at, $s0, 0x8 */
	.word	0x14200005	/* bnez        $at, . + 4 + (0x5 << 2) */
	.word	0x24010080	/* addiu       $at, $zero, 0x80 */
	.word	0x120100C1	/* beq         $s0, $at, . + 4 + (0xC1 << 2) */
	.word	0x00000000	/* nop */
	.word	0x100000C5	/* b           . + 4 + (0xC5 << 2) */
	.word	0x00000000	/* nop */
	.word	0x2E010008	/* sltiu       $at, $s0, 0x8 */
	.word	0x102000C2	/* beqz        $at, . + 4 + (0xC2 << 2) */
	.word	0x00000000	/* nop */
	.word	0x00107880	/* sll         $t7, $s0, 2 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x002F0821	/* addu        $at, $at, $t7 */
	.word	0x8C2F89EC	/* lw          $t7, -0x7614($at) */
	.word	0x00000000	/* nop */
	.word	0x01E00008	/* jr          $t7 */
	.word	0x00000000	/* nop */
	.word	0x3C188002	/* lui         $t8, 0x8002 */
	.word	0x8F186FA0	/* lw          $t8, 0x6FA0($t8) */
	.word	0x00000000	/* nop */
	.word	0x13000004	/* beqz        $t8, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x2484892C	/* addiu       $a0, $a0, -0x76D4 */
	.word	0x0C004473	/* jal         vcd_cd_call_callback */
	.word	0x24040005	/* addiu       $a0, $zero, 0x5 */
	.word	0x8FB90060	/* lw          $t9, 0x60($sp) */
	.word	0x27A9004C	/* addiu       $t1, $sp, 0x4C */
	.word	0x93280001	/* lbu         $t0, 0x1($t9) */
	.word	0x27AC004C	/* addiu       $t4, $sp, 0x4C */
	.word	0xA1280000	/* sb          $t0, 0x0($t1) */
	.word	0x8FAA0060	/* lw          $t2, 0x60($sp) */
	.word	0x27AF004C	/* addiu       $t7, $sp, 0x4C */
	.word	0x914B0002	/* lbu         $t3, 0x2($t2) */
	.word	0x27B80054	/* addiu       $t8, $sp, 0x54 */
	.word	0xA18B0001	/* sb          $t3, 0x1($t4) */
	.word	0x8FAD0060	/* lw          $t5, 0x60($sp) */
	.word	0x24040002	/* addiu       $a0, $zero, 0x2 */
	.word	0x91AE0003	/* lbu         $t6, 0x3($t5) */
	.word	0x27A5004C	/* addiu       $a1, $sp, 0x4C */
	.word	0xA1EE0002	/* sb          $t6, 0x2($t7) */
	.word	0xAFB80010	/* sw          $t8, 0x10($sp) */
	.word	0x24060003	/* addiu       $a2, $zero, 0x3 */
	.word	0x0C004636	/* jal         vcd_cd_command */
	.word	0x27A70044	/* addiu       $a3, $sp, 0x44 */
	.word	0x1040009C	/* beqz        $v0, . + 4 + (0x9C << 2) */
	.word	0x00000000	/* nop */
	.word	0x27B90054	/* addiu       $t9, $sp, 0x54 */
	.word	0xAFB90010	/* sw          $t9, 0x10($sp) */
	.word	0x24040016	/* addiu       $a0, $zero, 0x16 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x0C00468D	/* jal         vcd_cd_command_wait */
	.word	0x27A70044	/* addiu       $a3, $sp, 0x44 */
	.word	0x10400093	/* beqz        $v0, . + 4 + (0x93 << 2) */
	.word	0x00000000	/* nop */
	.word	0x27A80054	/* addiu       $t0, $sp, 0x54 */
	.word	0xAFA80010	/* sw          $t0, 0x10($sp) */
	.word	0x2404000B	/* addiu       $a0, $zero, 0xB */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x0C004636	/* jal         vcd_cd_command */
	.word	0x27A70044	/* addiu       $a3, $sp, 0x44 */
	.word	0x1040008A	/* beqz        $v0, . + 4 + (0x8A << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C058001	/* lui         $a1, 0x8001 */
	.word	0x24A50C28	/* addiu       $a1, $a1, 0xC28 */
	.word	0x0C004448	/* jal         vcd_cd_set_callback */
	.word	0x24040005	/* addiu       $a0, $zero, 0x5 */
	.word	0x27A90054	/* addiu       $t1, $sp, 0x54 */
	.word	0xAFA90010	/* sw          $t1, 0x10($sp) */
	.word	0x24040003	/* addiu       $a0, $zero, 0x3 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x0C004636	/* jal         vcd_cd_command */
	.word	0x27A70044	/* addiu       $a3, $sp, 0x44 */
	.word	0x1440007D	/* bnez        $v0, . + 4 + (0x7D << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C004473	/* jal         vcd_cd_call_callback */
	.word	0x24040005	/* addiu       $a0, $zero, 0x5 */
	.word	0x10000079	/* b           . + 4 + (0x79 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0A8002	/* lui         $t2, 0x8002 */
	.word	0x8D4A6FA0	/* lw          $t2, 0x6FA0($t2) */
	.word	0x00000000	/* nop */
	.word	0x11400004	/* beqz        $t2, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848938	/* addiu       $a0, $a0, -0x76C8 */
	.word	0x0C004473	/* jal         vcd_cd_call_callback */
	.word	0x24040005	/* addiu       $a0, $zero, 0x5 */
	.word	0x27AB0054	/* addiu       $t3, $sp, 0x54 */
	.word	0xAFAB0010	/* sw          $t3, 0x10($sp) */
	.word	0x24040009	/* addiu       $a0, $zero, 0x9 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x0C00468D	/* jal         vcd_cd_command_wait */
	.word	0x27A70044	/* addiu       $a3, $sp, 0x44 */
	.word	0x10000066	/* b           . + 4 + (0x66 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0C8002	/* lui         $t4, 0x8002 */
	.word	0x8D8C6FA0	/* lw          $t4, 0x6FA0($t4) */
	.word	0x00000000	/* nop */
	.word	0x11800004	/* beqz        $t4, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848948	/* addiu       $a0, $a0, -0x76B8 */
	.word	0x0C004473	/* jal         vcd_cd_call_callback */
	.word	0x24040005	/* addiu       $a0, $zero, 0x5 */
	.word	0x27AD0054	/* addiu       $t5, $sp, 0x54 */
	.word	0xAFAD0010	/* sw          $t5, 0x10($sp) */
	.word	0x24040008	/* addiu       $a0, $zero, 0x8 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x0C00468D	/* jal         vcd_cd_command_wait */
	.word	0x27A70044	/* addiu       $a3, $sp, 0x44 */
	.word	0x10000053	/* b           . + 4 + (0x53 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0E8002	/* lui         $t6, 0x8002 */
	.word	0x8DCE6FA0	/* lw          $t6, 0x6FA0($t6) */
	.word	0x00000000	/* nop */
	.word	0x11C00004	/* beqz        $t6, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848954	/* addiu       $a0, $a0, -0x76AC */
	.word	0x0C004473	/* jal         vcd_cd_call_callback */
	.word	0x24040005	/* addiu       $a0, $zero, 0x5 */
	.word	0x240F0001	/* addiu       $t7, $zero, 0x1 */
	.word	0x27B8004C	/* addiu       $t8, $sp, 0x4C */
	.word	0xA30F0000	/* sb          $t7, 0x0($t8) */
	.word	0x27B90054	/* addiu       $t9, $sp, 0x54 */
	.word	0xAFB90010	/* sw          $t9, 0x10($sp) */
	.word	0x24040012	/* addiu       $a0, $zero, 0x12 */
	.word	0x27A5004C	/* addiu       $a1, $sp, 0x4C */
	.word	0x24060001	/* addiu       $a2, $zero, 0x1 */
	.word	0x0C00468D	/* jal         vcd_cd_command_wait */
	.word	0x27A70044	/* addiu       $a3, $sp, 0x44 */
	.word	0x1040003D	/* beqz        $v0, . + 4 + (0x3D << 2) */
	.word	0x00000000	/* nop */
	.word	0x24080001	/* addiu       $t0, $zero, 0x1 */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0x10000039	/* b           . + 4 + (0x39 << 2) */
	.word	0xAC2891F8	/* sw          $t0, -0x6E08($at) */
	.word	0x3C098002	/* lui         $t1, 0x8002 */
	.word	0x8D296FA0	/* lw          $t1, 0x6FA0($t1) */
	.word	0x00000000	/* nop */
	.word	0x11200004	/* beqz        $t1, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848964	/* addiu       $a0, $a0, -0x769C */
	.word	0x0C004137	/* jal         vcd_set_acked */
	.word	0x24040001	/* addiu       $a0, $zero, 0x1 */
	.word	0x1000002D	/* b           . + 4 + (0x2D << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0A8002	/* lui         $t2, 0x8002 */
	.word	0x8D4A6FA0	/* lw          $t2, 0x6FA0($t2) */
	.word	0x00000000	/* nop */
	.word	0x11400004	/* beqz        $t2, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848974	/* addiu       $a0, $a0, -0x768C */
	.word	0x0C004473	/* jal         vcd_cd_call_callback */
	.word	0x24040005	/* addiu       $a0, $zero, 0x5 */
	.word	0x27AB0054	/* addiu       $t3, $sp, 0x54 */
	.word	0xAFAB0010	/* sw          $t3, 0x10($sp) */
	.word	0x24040004	/* addiu       $a0, $zero, 0x4 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x0C004636	/* jal         vcd_cd_command */
	.word	0x27A70044	/* addiu       $a3, $sp, 0x44 */
	.word	0x1000001A	/* b           . + 4 + (0x1A << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0C8002	/* lui         $t4, 0x8002 */
	.word	0x8D8C6FA0	/* lw          $t4, 0x6FA0($t4) */
	.word	0x00000000	/* nop */
	.word	0x11800004	/* beqz        $t4, . + 4 + (0x4 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0x24848980	/* addiu       $a0, $a0, -0x7680 */
	.word	0x0C004473	/* jal         vcd_cd_call_callback */
	.word	0x24040005	/* addiu       $a0, $zero, 0x5 */
	.word	0x27AD0054	/* addiu       $t5, $sp, 0x54 */
	.word	0xAFAD0010	/* sw          $t5, 0x10($sp) */
	.word	0x24040005	/* addiu       $a0, $zero, 0x5 */
	.word	0x00002825	/* move        $a1, $zero */
	.word	0x00003025	/* move        $a2, $zero */
	.word	0x0C004636	/* jal         vcd_cd_command */
	.word	0x27A70044	/* addiu       $a3, $sp, 0x44 */
	.word	0x10000007	/* b           . + 4 + (0x7 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C004130	/* jal         vcd_set_result */
	.word	0x24040001	/* addiu       $a0, $zero, 0x1 */
	.word	0x10000003	/* b           . + 4 + (0x3 << 2) */
	.word	0x00000000	/* nop */
	.word	0x0C004130	/* jal         vcd_set_result */
	.word	0x24040002	/* addiu       $a0, $zero, 0x2 */
	.word	0x8FBF0024	/* lw          $ra, 0x24($sp) */
	.word	0x8FB00020	/* lw          $s0, 0x20($sp) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0060	/* addiu       $sp, $sp, 0x60 */
	.globl	vcd_poll
vcd_poll:
	.word	0x27BDFFA0	/* addiu       $sp, $sp, -0x60 */
	.word	0xAFBF0024	/* sw          $ra, 0x24($sp) */
	.word	0xAFA00038	/* sw          $zero, 0x38($sp) */
	.word	0x0C00427A	/* jal         vcd_build_status */
	.word	0x27A40058	/* addiu       $a0, $sp, 0x58 */
	.word	0x240E0001	/* addiu       $t6, $zero, 0x1 */
	.word	0x27AF0040	/* addiu       $t7, $sp, 0x40 */
	.word	0x27A40040	/* addiu       $a0, $sp, 0x40 */
	.word	0xA1EE0000	/* sb          $t6, 0x0($t7) */
	.word	0x24840001	/* addiu       $a0, $a0, 0x1 */
	.word	0x27A50058	/* addiu       $a1, $sp, 0x58 */
	.word	0x0C005F58	/* jal         vcd_memcpy */
	.word	0x24060005	/* addiu       $a2, $zero, 0x5 */
	.word	0x3C188002	/* lui         $t8, 0x8002 */
	.word	0x8F186FA0	/* lw          $t8, 0x6FA0($t8) */
	.word	0x00000000	/* nop */
	.word	0x1300000E	/* beqz        $t8, . + 4 + (0xE << 2) */
	.word	0x00000000	/* nop */
	.word	0x27B90040	/* addiu       $t9, $sp, 0x40 */
	.word	0x93280003	/* lbu         $t0, 0x3($t9) */
	.word	0x93250000	/* lbu         $a1, 0x0($t9) */
	.word	0x93260001	/* lbu         $a2, 0x1($t9) */
	.word	0x93270002	/* lbu         $a3, 0x2($t9) */
	.word	0xAFA80010	/* sw          $t0, 0x10($sp) */
	.word	0x93290004	/* lbu         $t1, 0x4($t9) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0xAFA90014	/* sw          $t1, 0x14($sp) */
	.word	0x932A0005	/* lbu         $t2, 0x5($t9) */
	.word	0x2484898C	/* addiu       $a0, $a0, -0x7674 */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0xAFAA0018	/* sw          $t2, 0x18($sp) */
	.word	0x27AB003C	/* addiu       $t3, $sp, 0x3C */
	.word	0xAFAB0010	/* sw          $t3, 0x10($sp) */
	.word	0x2404001F	/* addiu       $a0, $zero, 0x1F */
	.word	0x27A50040	/* addiu       $a1, $sp, 0x40 */
	.word	0x24060006	/* addiu       $a2, $zero, 0x6 */
	.word	0x0C004636	/* jal         vcd_cd_command */
	.word	0x27A70048	/* addiu       $a3, $sp, 0x48 */
	.word	0x10400018	/* beqz        $v0, . + 4 + (0x18 << 2) */
	.word	0x00000000	/* nop */
	.word	0x3C0C8002	/* lui         $t4, 0x8002 */
	.word	0x8D8C6FA0	/* lw          $t4, 0x6FA0($t4) */
	.word	0x00000000	/* nop */
	.word	0x11800010	/* beqz        $t4, . + 4 + (0x10 << 2) */
	.word	0x00000000	/* nop */
	.word	0x27AD0048	/* addiu       $t5, $sp, 0x48 */
	.word	0x91AE0002	/* lbu         $t6, 0x2($t5) */
	.word	0x91A50000	/* lbu         $a1, 0x0($t5) */
	.word	0x91A70001	/* lbu         $a3, 0x1($t5) */
	.word	0xAFAE0010	/* sw          $t6, 0x10($sp) */
	.word	0x91AF0003	/* lbu         $t7, 0x3($t5) */
	.word	0x3C048002	/* lui         $a0, 0x8002 */
	.word	0xAFAF0014	/* sw          $t7, 0x14($sp) */
	.word	0x91B80004	/* lbu         $t8, 0x4($t5) */
	.word	0x8FA6003C	/* lw          $a2, 0x3C($sp) */
	.word	0xAFB80018	/* sw          $t8, 0x18($sp) */
	.word	0x91A80005	/* lbu         $t0, 0x5($t5) */
	.word	0x248489B4	/* addiu       $a0, $a0, -0x764C */
	.word	0x0C005F48	/* jal         vcd_printf */
	.word	0xAFA8001C	/* sw          $t0, 0x1C($sp) */
	.word	0x27A40048	/* addiu       $a0, $sp, 0x48 */
	.word	0x0C004317	/* jal         vcd_handle_request */
	.word	0x24840001	/* addiu       $a0, $a0, 0x1 */
	.word	0x8FBF0024	/* lw          $ra, 0x24($sp) */
	.word	0x27BD0060	/* addiu       $sp, $sp, 0x60 */
	.word	0x03E00008	/* jr          $ra */
	.word	0x00000000	/* nop */
	.globl	vcd_reset_state
vcd_reset_state:
	.word	0x27BDFFD8	/* addiu       $sp, $sp, -0x28 */
	.word	0xAFBF0014	/* sw          $ra, 0x14($sp) */
	.word	0x0C004130	/* jal         vcd_set_result */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x0C004137	/* jal         vcd_set_acked */
	.word	0x00002025	/* move        $a0, $zero */
	.word	0x8FBF0014	/* lw          $ra, 0x14($sp) */
	.word	0x3C018002	/* lui         $at, 0x8002 */
	.word	0xA020A718	/* sb          $zero, -0x58E8($at) */
	.word	0x03E00008	/* jr          $ra */
	.word	0x27BD0028	/* addiu       $sp, $sp, 0x28 */
	.word	0x00000000	/* nop */
	.word	0x00000000	/* nop */
