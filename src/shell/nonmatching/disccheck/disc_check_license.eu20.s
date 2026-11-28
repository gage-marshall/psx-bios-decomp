/*
 * disc_check_license: NON_MATCHING in src/shell/disccheck.c; its words as the ROM has them (eu20).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	disc_check_license 2
disc_check_license:
	.frame	$sp, 0, $31
	.word	0x27BDFFA8	# addiu       $sp, $sp, -0x58
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	jal	shell_set_post_code
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x3C06A001	# lui         $a2, 0xA001
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x8CA57484	# lw          $a1, 0x7484($a1)
	.word	0xAC267588	# sw          $a2, 0x7588($at)
	jal	disc_read_sector
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x1C400003	# bgtz        $v0, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x10000063	# b           . + 4 + (0x63 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C038007	# lui         $v1, 0x8007
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C07800F	# lui         $a3, 0x800F
	.word	0x3C05800F	# lui         $a1, 0x800F
	.word	0x8C637588	# lw          $v1, 0x7588($v1)
	.word	0x24A53D78	# addiu       $a1, $a1, 0x3D78
	.word	0x24E73D30	# addiu       $a3, $a3, 0x3D30
	.word	0x2404000A	# addiu       $a0, $zero, 0xA
	.word	0x80620000	# lb          $v0, 0x0($v1)
	.word	0x00000000	# nop
	.word	0x10820007	# beq         $a0, $v0, . + 4 + (0x7 << 2)
	.word	0x00000000	# nop
	.word	0x10400005	# beqz        $v0, . + 4 + (0x5 << 2)
	.word	0x00000000	# nop
	.word	0x24E70001	# addiu       $a3, $a3, 0x1
	.word	0xA0E2FFFF	# sb          $v0, -0x1($a3)
	.word	0x14E5FFF7	# bne         $a3, $a1, . + 4 + (-0x9 << 2)
	.word	0x24630001	# addiu       $v1, $v1, 0x1
	.word	0xA0E00000	# sb          $zero, 0x0($a3)
	.word	0x3C068007	# lui         $a2, 0x8007
	.word	0x8CC67588	# lw          $a2, 0x7588($a2)
	.word	0x24040007	# addiu       $a0, $zero, 0x7
	jal	disc_read_sector
	.word	0x24050005	# addiu       $a1, $zero, 0x5
	.word	0x1C400004	# bgtz        $v0, . + 4 + (0x4 << 2)
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x10000047	# b           . + 4 + (0x47 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x27A20058	# addiu       $v0, $sp, 0x58
	.word	0x27A30060	# addiu       $v1, $sp, 0x60
	.word	0xA040FFD8	# sb          $zero, -0x28($v0)
	.word	0x24420004	# addiu       $v0, $v0, 0x4
	.word	0xA040FFD5	# sb          $zero, -0x2B($v0)
	.word	0xA040FFD6	# sb          $zero, -0x2A($v0)
	.word	0x1443FFFB	# bne         $v0, $v1, . + 4 + (-0x5 << 2)
	.word	0xA040FFD7	# sb          $zero, -0x29($v0)
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	jal	disc_poll_status
	.word	0x27A5002C	# addiu       $a1, $sp, 0x2C
	.word	0x04410025	# bgez        $v0, . + 4 + (0x25 << 2)
	.word	0xAFA20044	# sw          $v0, 0x44($sp)
	.word	0x93A20030	# lbu         $v0, 0x30($sp)
	.word	0x00000000	# nop
	.word	0x30420080	# andi        $v0, $v0, 0x80
	.word	0x1040000B	# beqz        $v0, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x93AE002C	# lbu         $t6, 0x2C($sp)
	.word	0x00000000	# nop
	.word	0x31CF0080	# andi        $t7, $t6, 0x80
	.word	0x11E00006	# beqz        $t7, . + 4 + (0x6 << 2)
	.word	0x00000000	# nop
	.word	0x3C048007	# lui         $a0, 0x8007
	jal	func_8005A950
	.word	0x248456B0	# addiu       $a0, $a0, 0x56B0
	.word	0x1000000C	# b           . + 4 + (0xC << 2)
	.word	0x93A80030	# lbu         $t0, 0x30($sp)
	.word	0x1040000A	# beqz        $v0, . + 4 + (0xA << 2)
	.word	0x93A80030	# lbu         $t0, 0x30($sp)
	.word	0x93B8002C	# lbu         $t8, 0x2C($sp)
	.word	0x00000000	# nop
	.word	0x33190010	# andi        $t9, $t8, 0x10
	.word	0x13200005	# beqz        $t9, . + 4 + (0x5 << 2)
	.word	0x93A80030	# lbu         $t0, 0x30($sp)
	.word	0x3C048007	# lui         $a0, 0x8007
	jal	func_8005A950
	.word	0x248456D0	# addiu       $a0, $a0, 0x56D0
	.word	0x93A80030	# lbu         $t0, 0x30($sp)
	.word	0x00000000	# nop
	.word	0x31090010	# andi        $t1, $t0, 0x10
	.word	0x11200005	# beqz        $t1, . + 4 + (0x5 << 2)
	.word	0x8FA20044	# lw          $v0, 0x44($sp)
	.word	0x3C048007	# lui         $a0, 0x8007
	jal	func_8005A950
	.word	0x248456E0	# addiu       $a0, $a0, 0x56E0
	.word	0x8FA20044	# lw          $v0, 0x44($sp)
	.word	0x10000016	# b           . + 4 + (0x16 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x93AA0035	# lbu         $t2, 0x35($sp)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x93AB0036	# lbu         $t3, 0x36($sp)
	.word	0xA02A7575	# sb          $t2, 0x7575($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x93AC0037	# lbu         $t4, 0x37($sp)
	.word	0xA02B7576	# sb          $t3, 0x7576($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x83A20034	# lb          $v0, 0x34($sp)
	.word	0xA02C7577	# sb          $t4, 0x7577($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10400004	# beqz        $v0, . + 4 + (0x4 << 2)
	.word	0xA0207578	# sb          $zero, 0x7578($at)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0xA0227574	# sb          $v0, 0x7574($at)
	.word	0x24020020	# addiu       $v0, $zero, 0x20
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xA0227574	# sb          $v0, 0x7574($at)
	.word	0x24020001	# addiu       $v0, $zero, 0x1
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD0058	# addiu       $sp, $sp, 0x58
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	disc_check_license
	.set	reorder
