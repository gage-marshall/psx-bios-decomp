/*
 * mc_copy_file_step: NON_MATCHING in src/shell/memcard.c; its words as the ROM has them (jp10).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	mc_copy_file_step 2
mc_copy_file_step:
	.frame	$sp, 0, $31
	.word	0x27BDFF50	# addiu       $sp, $sp, -0xB0
	.word	0xAFA500B4	# sw          $a1, 0xB4($sp)
	.word	0x8FAE00B4	# lw          $t6, 0xB4($sp)
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0x11C00098	# beqz        $t6, . + 4 + (0x98 << 2)
	.word	0x00000000	# nop
	.word	0x1480000C	# bnez        $a0, . + 4 + (0xC << 2)
	.word	0x00000000	# nop
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A57468	# addiu       $a1, $a1, 0x7468
	jal	A_strcpy
	.word	0x27A40028	# addiu       $a0, $sp, 0x28
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A57470	# addiu       $a1, $a1, 0x7470
	jal	A_strcpy
	.word	0x248465E8	# addiu       $a0, $a0, 0x65E8
	.word	0x1000000B	# b           . + 4 + (0xB << 2)
	.word	0x27A40070	# addiu       $a0, $sp, 0x70
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A57478	# addiu       $a1, $a1, 0x7478
	jal	A_strcpy
	.word	0x27A40028	# addiu       $a0, $sp, 0x28
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A57480	# addiu       $a1, $a1, 0x7480
	jal	A_strcpy
	.word	0x248465E8	# addiu       $a0, $a0, 0x65E8
	.word	0x27A40070	# addiu       $a0, $sp, 0x70
	jal	A_strcpy
	.word	0x27A50028	# addiu       $a1, $sp, 0x28
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A565E8	# addiu       $a1, $a1, 0x65E8
	jal	A_strcpy
	.word	0x248465A8	# addiu       $a0, $a0, 0x65A8
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A565E8	# addiu       $a1, $a1, 0x65E8
	jal	A_strcpy
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	.word	0x8FA500B4	# lw          $a1, 0xB4($sp)
	jal	func_8005AA90
	.word	0x27A40070	# addiu       $a0, $sp, 0x70
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8FA500B4	# lw          $a1, 0xB4($sp)
	jal	func_8005AA90
	.word	0x248465A8	# addiu       $a0, $a0, 0x65A8
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A57488	# addiu       $a1, $a1, 0x7488
	jal	func_8005AA90
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x8FA500B4	# lw          $a1, 0xB4($sp)
	jal	A_strcpy
	.word	0x24846258	# addiu       $a0, $a0, 0x6258
	.word	0x27A40070	# addiu       $a0, $sp, 0x70
	jal	func_8005AAF0
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410006	# bne         $v0, $at, . + 4 + (0x6 << 2)
	.word	0x00402021	# addu        $a0, $v0, $zero
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC247460	# sw          $a0, 0x7460($at)
	.word	0x100000E3	# b           . + 4 + (0xE3 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC247460	# sw          $a0, 0x7460($at)
	.word	0x24A562A0	# addiu       $a1, $a1, 0x62A0
	jal	func_8005AB00
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410009	# bne         $v0, $at, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C847460	# lw          $a0, 0x7460($a0)
	jal	func_8005AB10
	.word	0x00000000	# nop
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC207460	# sw          $zero, 0x7460($at)
	.word	0x100000D2	# b           . + 4 + (0xD2 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	jal	B_erase
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x80A562A3	# lb          $a1, 0x62A3($a1)
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	.word	0x00052C00	# sll         $a1, $a1, 16
	jal	func_8005AAF0
	.word	0x34A50200	# ori         $a1, $a1, 0x200
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC227464	# sw          $v0, 0x7464($at)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410009	# bne         $v0, $at, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C847460	# lw          $a0, 0x7460($a0)
	jal	func_8005AB10
	.word	0x00000000	# nop
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC207460	# sw          $zero, 0x7460($at)
	.word	0x100000BD	# b           . + 4 + (0xBD << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C847464	# lw          $a0, 0x7464($a0)
	jal	func_8005AB10
	.word	0x00000000	# nop
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	jal	func_8005AAF0
	.word	0x24050002	# addiu       $a1, $zero, 0x2
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC227464	# sw          $v0, 0x7464($at)
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x1441000B	# bne         $v0, $at, . + 4 + (0xB << 2)
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C847460	# lw          $a0, 0x7460($a0)
	jal	func_8005AB10
	.word	0x00000000	# nop
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC207460	# sw          $zero, 0x7460($at)
	jal	B_erase
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	.word	0x100000A7	# b           . + 4 + (0xA7 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C847464	# lw          $a0, 0x7464($a0)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A562A0	# addiu       $a1, $a1, 0x62A0
	jal	func_8005AB20
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x2401FFFF	# addiu       $at, $zero, -0x1
	.word	0x14410011	# bne         $v0, $at, . + 4 + (0x11 << 2)
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C847460	# lw          $a0, 0x7460($a0)
	jal	func_8005AB10
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C847464	# lw          $a0, 0x7464($a0)
	jal	func_8005AB10
	.word	0x00000000	# nop
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC207460	# sw          $zero, 0x7460($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC207464	# sw          $zero, 0x7464($at)
	jal	B_erase
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	.word	0x1000008E	# b           . + 4 + (0x8E << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC206520	# sw          $zero, 0x6520($at)
	.word	0x24020080	# addiu       $v0, $zero, 0x80
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000088	# b           . + 4 + (0x88 << 2)
	.word	0xAC226524	# sw          $v0, 0x6524($at)
	.word	0x3C0F8006	# lui         $t7, 0x8006
	.word	0x8DEF7460	# lw          $t7, 0x7460($t7)
	.word	0x00000000	# nop
	.word	0x11E00080	# beqz        $t7, . + 4 + (0x80 << 2)
	.word	0x00000000	# nop
	.word	0x3C188008	# lui         $t8, 0x8008
	.word	0x8F186520	# lw          $t8, 0x6520($t8)
	.word	0x00000000	# nop
	.word	0x17000025	# bnez        $t8, . + 4 + (0x25 << 2)
	.word	0x00000000	# nop
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A56528	# addiu       $a1, $a1, 0x6528
	.word	0x01E02021	# addu        $a0, $t7, $zero
	jal	func_8005AB00
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x24010080	# addiu       $at, $zero, 0x80
	.word	0x1041001A	# beq         $v0, $at, . + 4 + (0x1A << 2)
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C847464	# lw          $a0, 0x7464($a0)
	jal	func_8005AB10
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C847460	# lw          $a0, 0x7460($a0)
	jal	func_8005AB10
	.word	0x00000000	# nop
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC207460	# sw          $zero, 0x7460($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0xAC207464	# sw          $zero, 0x7464($at)
	.word	0x24A565E8	# addiu       $a1, $a1, 0x65E8
	jal	A_strcpy
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A57494	# addiu       $a1, $a1, 0x7494
	jal	func_8005AA90
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	jal	B_erase
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	.word	0x1000005E	# b           . + 4 + (0x5E << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x24190001	# addiu       $t9, $zero, 0x1
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x10000059	# b           . + 4 + (0x59 << 2)
	.word	0xAC396520	# sw          $t9, 0x6520($at)
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C847464	# lw          $a0, 0x7464($a0)
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A56528	# addiu       $a1, $a1, 0x6528
	jal	func_8005AB20
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x24010080	# addiu       $at, $zero, 0x80
	.word	0x10410019	# beq         $v0, $at, . + 4 + (0x19 << 2)
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C847464	# lw          $a0, 0x7464($a0)
	jal	func_8005AB10
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C847460	# lw          $a0, 0x7460($a0)
	jal	func_8005AB10
	.word	0x00000000	# nop
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC207460	# sw          $zero, 0x7460($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0xAC207464	# sw          $zero, 0x7464($at)
	.word	0x24A565E8	# addiu       $a1, $a1, 0x65E8
	jal	A_strcpy
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A574A0	# addiu       $a1, $a1, 0x74A0
	jal	func_8005AA90
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	jal	B_erase
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	.word	0x10000039	# b           . + 4 + (0x39 << 2)
	.word	0x2402FFFF	# addiu       $v0, $zero, -0x1
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x3C088008	# lui         $t0, 0x8008
	.word	0x8C426524	# lw          $v0, 0x6524($v0)
	.word	0x810862A3	# lb          $t0, 0x62A3($t0)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC206520	# sw          $zero, 0x6520($at)
	.word	0x24420080	# addiu       $v0, $v0, 0x80
	.word	0x00084B40	# sll         $t1, $t0, 13
	.word	0x0049082A	# slt         $at, $v0, $t1
	.word	0x1420001E	# bnez        $at, . + 4 + (0x1E << 2)
	.word	0x00000000	# nop
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0x8C847464	# lw          $a0, 0x7464($a0)
	jal	func_8005AB10
	.word	0xAC226524	# sw          $v0, 0x6524($at)
	.word	0x3C048006	# lui         $a0, 0x8006
	.word	0x8C847460	# lw          $a0, 0x7460($a0)
	jal	func_8005AB10
	.word	0x00000000	# nop
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0xAC207460	# sw          $zero, 0x7460($at)
	.word	0x3C018006	# lui         $at, 0x8006
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0xAC207464	# sw          $zero, 0x7464($at)
	.word	0x24A565E8	# addiu       $a1, $a1, 0x65E8
	jal	A_strcpy
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	.word	0x3C058006	# lui         $a1, 0x8006
	.word	0x24A574AC	# addiu       $a1, $a1, 0x74AC
	jal	func_8005AA90
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A565A8	# addiu       $a1, $a1, 0x65A8
	jal	func_8005AB30
	.word	0x27A40030	# addiu       $a0, $sp, 0x30
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0x804262A3	# lb          $v0, 0x62A3($v0)
	.word	0x10000012	# b           . + 4 + (0x12 << 2)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x3C018008	# lui         $at, 0x8008
	.word	0xAC226524	# sw          $v0, 0x6524($at)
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
	.word	0xAC2BCCD8	# sw          $t3, -0x3328($at)
	.word	0x10000002	# b           . + 4 + (0x2 << 2)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x27BD00B0	# addiu       $sp, $sp, 0xB0
	.word	0x03E00008	# jr          $ra
	.word	0x00000000	# nop
	.end	mc_copy_file_step
	.set	reorder
