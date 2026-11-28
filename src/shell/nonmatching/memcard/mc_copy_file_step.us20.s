/*
 * mc_copy_file_step: NON_MATCHING in src/shell/memcard.c; its words as the ROM has them (us20).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	mc_copy_file_step 2
mc_copy_file_step:
	.frame	$sp, 0, $31
	.word	0x27BDFF48	# addiu       $sp, $sp, -0xB8
	.word	0xAFA500BC	# sw          $a1, 0xBC($sp)
	.word	0x8FAE00BC	# lw          $t6, 0xBC($sp)
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x11C000AC	# beqz        $t6, . + 4 + (0xAC << 2)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x1480000C	# bnez        $a0, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A564B8	# addiu       $a1, $a1, 0x64B8
	jal	A_strcpy
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A564C0	# addiu       $a1, $a1, 0x64C0
	jal	A_strcpy
	.word	0x24849EA8	# addiu       $a0, $a0, -0x6158
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0x27A40078	# addiu       $a0, $sp, 0x78
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A564C8	# addiu       $a1, $a1, 0x64C8
	jal	A_strcpy
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A564D0	# addiu       $a1, $a1, 0x64D0
	jal	A_strcpy
	.word	0x24849EA8	# addiu       $a0, $a0, -0x6158
	.word	0x27A40078	# addiu       $a0, $sp, 0x78
	jal	A_strcpy
	.word	0x27A50030	# addiu       $a1, $sp, 0x30
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A59EA8	# addiu       $a1, $a1, -0x6158
	jal	A_strcpy
	.word	0x24849E68	# addiu       $a0, $a0, -0x6198
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A59EA8	# addiu       $a1, $a1, -0x6158
	jal	A_strcpy
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	.word	0x8FA500BC	# lw          $a1, 0xBC($sp)
	jal	func_8005AA90
	.word	0x27A40078	# addiu       $a0, $sp, 0x78
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8FA500BC	# lw          $a1, 0xBC($sp)
	jal	func_8005AA90
	.word	0x24849E68	# addiu       $a0, $a0, -0x6198
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A564D8	# addiu       $a1, $a1, 0x64D8
	jal	func_8005AA90
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8FA500BC	# lw          $a1, 0xBC($sp)
	jal	A_strcpy
	.word	0x24849B18	# addiu       $a0, $a0, -0x64E8
	.word	0x27A40078	# addiu       $a0, $sp, 0x78
	jal	func_8005AAF0
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410006	# bne         $v0, $at, . + 4 + (0x6 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2364B0	# sw          $v1, 0x64B0($at)
	.word	0x10000109	# b           . + 4 + (0x109 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2364B0	# sw          $v1, 0x64B0($at)
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x8C6364B0	# lw          $v1, 0x64B0($v1)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A59B60	# addiu       $a1, $a1, -0x64A0
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	jal	func_8005AB00
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x1441000E	# bne         $v0, $at, . + 4 + (0xE << 2)
	.word	0x00000000	# nop
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2A01000A	# slti        $at, $s0, 0xA
	.word	0x1420FFF3	# bnez        $at, . + 4 + (-0xD << 2)
	.word	0x00000000	# nop
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x8C6364B0	# lw          $v1, 0x64B0($v1)
	jal	func_8005AB10
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2364B0	# sw          $v1, 0x64B0($at)
	.word	0x100000F0	# b           . + 4 + (0xF0 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x00008021	# addu        $s0, $zero, $zero
	jal	B_erase
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x80A59B63	# lb          $a1, -0x649D($a1)
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	.word	0x00052C00	# sll         $a1, $a1, 16
	jal	func_8005AAF0
	.word	0x34A50200	# ori         $a1, $a1, 0x200
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x1441000C	# bne         $v0, $at, . + 4 + (0xC << 2)
	.word	0x00403821	# addu        $a3, $v0, $zero
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x8C6364B0	# lw          $v1, 0x64B0($v1)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2764B4	# sw          $a3, 0x64B4($at)
	jal	func_8005AB10
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2364B0	# sw          $v1, 0x64B0($at)
	.word	0x100000D9	# b           . + 4 + (0xD9 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2764B4	# sw          $a3, 0x64B4($at)
	jal	func_8005AB10
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	jal	func_8005AAF0
	.word	0x24050002	# addiu       $a1, $zero, 0x2
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x1441000E	# bne         $v0, $at, . + 4 + (0xE << 2)
	.word	0x00403821	# addu        $a3, $v0, $zero
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x8C6364B0	# lw          $v1, 0x64B0($v1)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2764B4	# sw          $a3, 0x64B4($at)
	jal	func_8005AB10
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2364B0	# sw          $v1, 0x64B0($at)
	jal	B_erase
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	.word	0x100000C2	# b           . + 4 + (0xC2 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2764B4	# sw          $a3, 0x64B4($at)
	.word	0x3C078006	# lui         $a3, 0x8006
	.word	0x8CE764B4	# lw          $a3, 0x64B4($a3)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A59B60	# addiu       $a1, $a1, -0x64A0
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	jal	func_8005AB20
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410017	# bne         $v0, $at, . + 4 + (0x17 << 2)
	.word	0x00000000	# nop
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2A01000A	# slti        $at, $s0, 0xA
	.word	0x1420FFF3	# bnez        $at, . + 4 + (-0xD << 2)
	.word	0x00000000	# nop
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x8C6364B0	# lw          $v1, 0x64B0($v1)
	jal	func_8005AB10
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x3C078006	# lui         $a3, 0x8006
	.word	0x8CE764B4	# lw          $a3, 0x64B4($a3)
	jal	func_8005AB10
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2364B0	# sw          $v1, 0x64B0($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2764B4	# sw          $a3, 0x64B4($at)
	jal	B_erase
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	.word	0x100000A0	# b           . + 4 + (0xA0 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC209DE0	# sw          $zero, -0x6220($at)
	.word	0x24020080	# addiu       $v0, $zero, 0x80
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000009A	# b           . + 4 + (0x9A << 2)
	.word	0xAC229DE4	# sw          $v0, -0x621C($at)
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x8C6364B0	# lw          $v1, 0x64B0($v1)
	.word	0x00000000	# nop
	.word	0x10600092	# beqz        $v1, . + 4 + (0x92 << 2)
	.word	0x00000000	# nop
	.word	0x3C0F8008	# lui         $t7, 0x8008
	.word	0x8DEF9DE0	# lw          $t7, -0x6220($t7)
	.word	0x00000000	# nop
	.word	0x15E0002D	# bnez        $t7, . + 4 + (0x2D << 2)
	.word	0x00000000	# nop
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x8C6364B0	# lw          $v1, 0x64B0($v1)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A59DE8	# addiu       $a1, $a1, -0x6218
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	jal	func_8005AB00
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x24010080	# addiu       $at, $zero, 0x80
	.word	0x10410020	# beq         $v0, $at, . + 4 + (0x20 << 2)
	.word	0x24180001	# addiu       $t8, $zero, 0x1
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2A01000A	# slti        $at, $s0, 0xA
	.word	0x1420FFF3	# bnez        $at, . + 4 + (-0xD << 2)
	.word	0x00000000	# nop
	.word	0x3C078006	# lui         $a3, 0x8006
	.word	0x8CE764B4	# lw          $a3, 0x64B4($a3)
	jal	func_8005AB10
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x8C6364B0	# lw          $v1, 0x64B0($v1)
	jal	func_8005AB10
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2364B0	# sw          $v1, 0x64B0($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A59EA8	# addiu       $a1, $a1, -0x6158
	.word	0xAC2764B4	# sw          $a3, 0x64B4($at)
	jal	A_strcpy
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A564E4	# addiu       $a1, $a1, 0x64E4
	jal	func_8005AA90
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	jal	B_erase
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	.word	0x10000068	# b           . + 4 + (0x68 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x24180001	# addiu       $t8, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000063	# b           . + 4 + (0x63 << 2)
	.word	0xAC389DE0	# sw          $t8, -0x6220($at)
	.word	0x3C078006	# lui         $a3, 0x8006
	.word	0x8CE764B4	# lw          $a3, 0x64B4($a3)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A59DE8	# addiu       $a1, $a1, -0x6218
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	jal	func_8005AB20
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x24010080	# addiu       $at, $zero, 0x80
	.word	0x1041001F	# beq         $v0, $at, . + 4 + (0x1F << 2)
	.word	0x00000000	# nop
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2A01000A	# slti        $at, $s0, 0xA
	.word	0x1420FFF3	# bnez        $at, . + 4 + (-0xD << 2)
	.word	0x00000000	# nop
	.word	0x3C078006	# lui         $a3, 0x8006
	.word	0x8CE764B4	# lw          $a3, 0x64B4($a3)
	jal	func_8005AB10
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x8C6364B0	# lw          $v1, 0x64B0($v1)
	jal	func_8005AB10
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2364B0	# sw          $v1, 0x64B0($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A59EA8	# addiu       $a1, $a1, -0x6158
	.word	0xAC2764B4	# sw          $a3, 0x64B4($at)
	jal	A_strcpy
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A564F0	# addiu       $a1, $a1, 0x64F0
	jal	func_8005AA90
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	jal	B_erase
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	.word	0x1000003C	# b           . + 4 + (0x3C << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x3C198008	# lui         $t9, 0x8008
	.word	0x8C429DE4	# lw          $v0, -0x621C($v0)
	.word	0x83399B63	# lb          $t9, -0x649D($t9)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC209DE0	# sw          $zero, -0x6220($at)
	.word	0x24420080	# addiu       $v0, $v0, 0x80
	.word	0x00194340	# sll         $t0, $t9, 13
	.word	0x0048082A	# slt         $at, $v0, $t0
	.word	0x14200021	# bnez        $at, . + 4 + (0x21 << 2)
	.word	0x00000000	# nop
	.word	0x3C078006	# lui         $a3, 0x8006
	.word	0x8CE764B4	# lw          $a3, 0x64B4($a3)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC229DE4	# sw          $v0, -0x621C($at)
	jal	func_8005AB10
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x3C038006	# lui         $v1, 0x8006
	.word	0x8C6364B0	# lw          $v1, 0x64B0($v1)
	jal	func_8005AB10
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC2364B0	# sw          $v1, 0x64B0($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A59EA8	# addiu       $a1, $a1, -0x6158
	.word	0xAC2764B4	# sw          $a3, 0x64B4($at)
	jal	A_strcpy
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A564FC	# addiu       $a1, $a1, 0x64FC
	jal	func_8005AA90
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A59E68	# addiu       $a1, $a1, -0x6198
	jal	func_8005AB30
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x80429B63	# lb          $v0, -0x649D($v0)
	.word	0x10000012	# b           . + 4 + (0x12 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC229DE4	# sw          $v0, -0x621C($at)
	.word	0x04410004	# bgez        $v0, . + 4 + (0x4 << 2)
	.word	0x30491FFF	# andi        $t1, $v0, 0x1FFF
	.word	0x11200002	# beqz        $t1, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x2529E000	# addiu       $t1, $t1, -0x2000
	.word	0x15200008	# bnez        $t1, . + 4 + (0x8 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x240AFFFF	# addiu       $t2, $zero, -0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0xAC2A986C	# sw          $t2, -0x6794($at)
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD00B8	# addiu       $sp, $sp, 0xB8
	.end	mc_copy_file_step
	.set	reorder
