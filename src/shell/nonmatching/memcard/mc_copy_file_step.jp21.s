/*
 * mc_copy_file_step: NON_MATCHING in src/shell/memcard.c; its words as the ROM has them (jp21).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	mc_copy_file_step 2
mc_copy_file_step:
	.frame	$sp, 0, $31
	.word	0x27BDFF40	# addiu       $sp, $sp, -0xC0
	.word	0xAFA500C4	# sw          $a1, 0xC4($sp)
	.word	0x8FAE00C4	# lw          $t6, 0xC4($sp)
	.word	0xAFB00020	# sw          $s0, 0x20($sp)
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFA600C8	# sw          $a2, 0xC8($sp)
	.word	0x11C000AF	# beqz        $t6, . + 4 + (0xAF << 2)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x1480000C	# bnez        $a0, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A59BD8	# addiu       $a1, $a1, -0x6428
	jal	A_strcpy
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A59BE0	# addiu       $a1, $a1, -0x6420
	jal	A_strcpy
	.word	0x2484D318	# addiu       $a0, $a0, -0x2CE8
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0x27A40080	# addiu       $a0, $sp, 0x80
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A59BE8	# addiu       $a1, $a1, -0x6418
	jal	A_strcpy
	.word	0x27A40038	# addiu       $a0, $sp, 0x38
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A59BF0	# addiu       $a1, $a1, -0x6410
	jal	A_strcpy
	.word	0x2484D318	# addiu       $a0, $a0, -0x2CE8
	.word	0x27A40080	# addiu       $a0, $sp, 0x80
	jal	A_strcpy
	.word	0x27A50038	# addiu       $a1, $sp, 0x38
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A5D318	# addiu       $a1, $a1, -0x2CE8
	jal	A_strcpy
	.word	0x2484D2D8	# addiu       $a0, $a0, -0x2D28
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A5D318	# addiu       $a1, $a1, -0x2CE8
	jal	A_strcpy
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	.word	0x8FA500C4	# lw          $a1, 0xC4($sp)
	jal	func_8005AA90
	.word	0x27A40080	# addiu       $a0, $sp, 0x80
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8FA500C4	# lw          $a1, 0xC4($sp)
	jal	func_8005AA90
	.word	0x2484D2D8	# addiu       $a0, $a0, -0x2D28
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A59BF8	# addiu       $a1, $a1, -0x6408
	jal	func_8005AA90
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8FA500C4	# lw          $a1, 0xC4($sp)
	jal	A_strcpy
	.word	0x2484CF88	# addiu       $a0, $a0, -0x3078
	.word	0x27A40080	# addiu       $a0, $sp, 0x80
	jal	func_8005AAF0
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410006	# bne         $v0, $at, . + 4 + (0x6 << 2)
	.word	0x00401821	# addu        $v1, $v0, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC239BD0	# sw          $v1, -0x6430($at)
	.word	0x1000010C	# b           . + 4 + (0x10C << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC239BD0	# sw          $v1, -0x6430($at)
	.word	0x3C038007	# lui         $v1, 0x8007
	.word	0x8C639BD0	# lw          $v1, -0x6430($v1)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A5CFD0	# addiu       $a1, $a1, -0x3030
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	jal	func_8005AB00
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x1441000F	# bne         $v0, $at, . + 4 + (0xF << 2)
	.word	0x8FAF00C8	# lw          $t7, 0xC8($sp)
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2A01000A	# slti        $at, $s0, 0xA
	.word	0x1420FFF3	# bnez        $at, . + 4 + (-0xD << 2)
	.word	0x00000000	# nop
	.word	0x3C038007	# lui         $v1, 0x8007
	.word	0x8C639BD0	# lw          $v1, -0x6430($v1)
	jal	func_8005AB10
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC239BD0	# sw          $v1, -0x6430($at)
	.word	0x100000F3	# b           . + 4 + (0xF3 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x8FAF00C8	# lw          $t7, 0xC8($sp)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	jal	B_erase
	.word	0xA02FCFD3	# sb          $t7, -0x302D($at)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x80A5CFD3	# lb          $a1, -0x302D($a1)
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	.word	0x00052C00	# sll         $a1, $a1, 16
	jal	func_8005AAF0
	.word	0x34A50200	# ori         $a1, $a1, 0x200
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x1441000C	# bne         $v0, $at, . + 4 + (0xC << 2)
	.word	0x00403821	# addu        $a3, $v0, $zero
	.word	0x3C038007	# lui         $v1, 0x8007
	.word	0x8C639BD0	# lw          $v1, -0x6430($v1)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC279BD4	# sw          $a3, -0x642C($at)
	jal	func_8005AB10
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC239BD0	# sw          $v1, -0x6430($at)
	.word	0x100000D9	# b           . + 4 + (0xD9 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC279BD4	# sw          $a3, -0x642C($at)
	jal	func_8005AB10
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	jal	func_8005AAF0
	.word	0x24050002	# addiu       $a1, $zero, 0x2
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x1441000E	# bne         $v0, $at, . + 4 + (0xE << 2)
	.word	0x00403821	# addu        $a3, $v0, $zero
	.word	0x3C038007	# lui         $v1, 0x8007
	.word	0x8C639BD0	# lw          $v1, -0x6430($v1)
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC279BD4	# sw          $a3, -0x642C($at)
	jal	func_8005AB10
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC239BD0	# sw          $v1, -0x6430($at)
	jal	B_erase
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	.word	0x100000C2	# b           . + 4 + (0xC2 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC279BD4	# sw          $a3, -0x642C($at)
	.word	0x3C078007	# lui         $a3, 0x8007
	.word	0x8CE79BD4	# lw          $a3, -0x642C($a3)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A5CFD0	# addiu       $a1, $a1, -0x3030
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
	.word	0x3C038007	# lui         $v1, 0x8007
	.word	0x8C639BD0	# lw          $v1, -0x6430($v1)
	jal	func_8005AB10
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x3C078007	# lui         $a3, 0x8007
	.word	0x8CE79BD4	# lw          $a3, -0x642C($a3)
	jal	func_8005AB10
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC239BD0	# sw          $v1, -0x6430($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC279BD4	# sw          $a3, -0x642C($at)
	jal	B_erase
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	.word	0x100000A0	# b           . + 4 + (0xA0 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20D250	# sw          $zero, -0x2DB0($at)
	.word	0x24020080	# addiu       $v0, $zero, 0x80
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x1000009A	# b           . + 4 + (0x9A << 2)
	.word	0xAC22D254	# sw          $v0, -0x2DAC($at)
	.word	0x3C038007	# lui         $v1, 0x8007
	.word	0x8C639BD0	# lw          $v1, -0x6430($v1)
	.word	0x00000000	# nop
	.word	0x10600092	# beqz        $v1, . + 4 + (0x92 << 2)
	.word	0x00000000	# nop
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F18D250	# lw          $t8, -0x2DB0($t8)
	.word	0x00000000	# nop
	.word	0x1700002D	# bnez        $t8, . + 4 + (0x2D << 2)
	.word	0x00000000	# nop
	.word	0x3C038007	# lui         $v1, 0x8007
	.word	0x8C639BD0	# lw          $v1, -0x6430($v1)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A5D258	# addiu       $a1, $a1, -0x2DA8
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	jal	func_8005AB00
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x24010080	# addiu       $at, $zero, 0x80
	.word	0x10410020	# beq         $v0, $at, . + 4 + (0x20 << 2)
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2A01000A	# slti        $at, $s0, 0xA
	.word	0x1420FFF3	# bnez        $at, . + 4 + (-0xD << 2)
	.word	0x00000000	# nop
	.word	0x3C078007	# lui         $a3, 0x8007
	.word	0x8CE79BD4	# lw          $a3, -0x642C($a3)
	jal	func_8005AB10
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x3C038007	# lui         $v1, 0x8007
	.word	0x8C639BD0	# lw          $v1, -0x6430($v1)
	jal	func_8005AB10
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC239BD0	# sw          $v1, -0x6430($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A5D318	# addiu       $a1, $a1, -0x2CE8
	.word	0xAC279BD4	# sw          $a3, -0x642C($at)
	jal	A_strcpy
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A59C04	# addiu       $a1, $a1, -0x63FC
	jal	func_8005AA90
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	jal	B_erase
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	.word	0x10000068	# b           . + 4 + (0x68 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000063	# b           . + 4 + (0x63 << 2)
	.word	0xAC39D250	# sw          $t9, -0x2DB0($at)
	.word	0x3C078007	# lui         $a3, 0x8007
	.word	0x8CE79BD4	# lw          $a3, -0x642C($a3)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A5D258	# addiu       $a1, $a1, -0x2DA8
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
	.word	0x3C078007	# lui         $a3, 0x8007
	.word	0x8CE79BD4	# lw          $a3, -0x642C($a3)
	jal	func_8005AB10
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x3C038007	# lui         $v1, 0x8007
	.word	0x8C639BD0	# lw          $v1, -0x6430($v1)
	jal	func_8005AB10
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC239BD0	# sw          $v1, -0x6430($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A5D318	# addiu       $a1, $a1, -0x2CE8
	.word	0xAC279BD4	# sw          $a3, -0x642C($at)
	jal	A_strcpy
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A59C10	# addiu       $a1, $a1, -0x63F0
	jal	func_8005AA90
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	jal	B_erase
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	.word	0x1000003C	# b           . + 4 + (0x3C << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8C42D254	# lw          $v0, -0x2DAC($v0)
	.word	0x8108CFD3	# lb          $t0, -0x302D($t0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC20D250	# sw          $zero, -0x2DB0($at)
	.word	0x24420080	# addiu       $v0, $v0, 0x80
	.word	0x00084B40	# sll         $t1, $t0, 13
	.word	0x0049082A	# slt         $at, $v0, $t1
	.word	0x14200021	# bnez        $at, . + 4 + (0x21 << 2)
	.word	0x00000000	# nop
	.word	0x3C078007	# lui         $a3, 0x8007
	.word	0x8CE79BD4	# lw          $a3, -0x642C($a3)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22D254	# sw          $v0, -0x2DAC($at)
	jal	func_8005AB10
	.word	0x00E02021	# addu        $a0, $a3, $zero
	.word	0x3C038007	# lui         $v1, 0x8007
	.word	0x8C639BD0	# lw          $v1, -0x6430($v1)
	jal	func_8005AB10
	.word	0x00602021	# addu        $a0, $v1, $zero
	.word	0x00001821	# addu        $v1, $zero, $zero
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0xAC239BD0	# sw          $v1, -0x6430($at)
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x3C018007	# lui         $at, 0x8007
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A5D318	# addiu       $a1, $a1, -0x2CE8
	.word	0xAC279BD4	# sw          $a3, -0x642C($at)
	jal	A_strcpy
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A59C1C	# addiu       $a1, $a1, -0x63E4
	jal	func_8005AA90
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A5D2D8	# addiu       $a1, $a1, -0x2D28
	jal	func_8005AB30
	.word	0x27A40040	# addiu       $a0, $sp, 0x40
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x8042CFD3	# lb          $v0, -0x302D($v0)
	.word	0x10000012	# b           . + 4 + (0x12 << 2)
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC22D254	# sw          $v0, -0x2DAC($at)
	.word	0x04410004	# bgez        $v0, . + 4 + (0x4 << 2)
	.word	0x304A1FFF	# andi        $t2, $v0, 0x1FFF
	.word	0x11400002	# beqz        $t2, . + 4 + (0x2 << 2)
	.word	0x00000000	# nop
	.word	0x254AE000	# addiu       $t2, $t2, -0x2000
	.word	0x15400008	# bnez        $t2, . + 4 + (0x8 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x240BFFFF	# addiu       $t3, $zero, -0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000003	# b           . + 4 + (0x3 << 2)
	.word	0xAC2BCCDC	# sw          $t3, -0x3324($at)
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB00020	# lw          $s0, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD00C0	# addiu       $sp, $sp, 0xC0
	.end	mc_copy_file_step
	.set	reorder
