/*
 * _spu_init: NON_MATCHING in src/shell/libspu/spu.c; its words as the ROM has them (SCPH-5501; also v2.1-v4.5).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	_spu_init 2
_spu_init:
	.frame	$sp, 0, $31
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xAC20EE68	# sw          $zero, -0x1198($at)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x27BDFFE0	# addiu       $sp, $sp, -0x20
	.word	0x3C028008	# lui         $v0, 0x8008
	.word	0xAC20EE70	# sw          $zero, -0x1190($at)
	.word	0x8C4297F0	# lw          $v0, -0x6810($v0)
	.word	0xAFB00018	# sw          $s0, 0x18($sp)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xAFBF001C	# sw          $ra, 0x1C($sp)
	.word	0xA420EE64	# sh          $zero, -0x119C($at)
	.word	0x8C4E0000	# lw          $t6, 0x0($v0)
	.word	0x3C108008	# lui         $s0, 0x8008
	.word	0x8E1097E0	# lw          $s0, -0x6820($s0)
	.word	0x3C01000B	# lui         $at, 0xB
	.word	0x01C17825	# or          $t7, $t6, $at
	.word	0x34188000	# ori         $t8, $zero, 0x8000
	.word	0xAC4F0000	# sw          $t7, 0x0($v0)
	jal	spu_delay
	.word	0xA61801AA	# sh          $t8, 0x1AA($s0)
	.word	0x961901AE	# lhu         $t9, 0x1AE($s0)
	.word	0x00001021	# addu        $v0, $zero, $zero
	.word	0x332A07FF	# andi        $t2, $t9, 0x7FF
	.word	0x15400003	# bnez        $t2, . + 4 + (0x3 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x10000015	# b           . + 4 + (0x15 << 2)
	.word	0xAC22EE60	# sw          $v0, -0x11A0($at)
	.word	0x24420001	# addiu       $v0, $v0, 0x1
	.word	0x28411389	# slti        $at, $v0, 0x1389
	.word	0x1420000B	# bnez        $at, . + 4 + (0xB << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0xAC22EE60	# sw          $v0, -0x11A0($at)
	.word	0x24A59820	# addiu       $a1, $a1, -0x67E0
	jal	func_8005A950
	.word	0x2484980C	# addiu       $a0, $a0, -0x67F4
	.word	0x3C108008	# lui         $s0, 0x8008
	.word	0x8E1097E0	# lw          $s0, -0x6820($s0)
	.word	0x10000008	# b           . + 4 + (0x8 << 2)
	.word	0xA6000180	# sh          $zero, 0x180($s0)
	.word	0x960B01AE	# lhu         $t3, 0x1AE($s0)
	.word	0x00000000	# nop
	.word	0x316C07FF	# andi        $t4, $t3, 0x7FF
	.word	0x1580FFEE	# bnez        $t4, . + 4 + (-0x12 << 2)
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0xAC22EE60	# sw          $v0, -0x11A0($at)
	.word	0xA6000180	# sh          $zero, 0x180($s0)
	.word	0xA6000182	# sh          $zero, 0x182($s0)
	.word	0xA6000184	# sh          $zero, 0x184($s0)
	.word	0xA6000186	# sh          $zero, 0x186($s0)
	.word	0x3402FFFF	# ori         $v0, $zero, 0xFFFF
	.word	0xA602018C	# sh          $v0, 0x18C($s0)
	.word	0xA602018E	# sh          $v0, 0x18E($s0)
	.word	0xA6000190	# sh          $zero, 0x190($s0)
	.word	0xA6000192	# sh          $zero, 0x192($s0)
	.word	0xA6000194	# sh          $zero, 0x194($s0)
	.word	0xA6000196	# sh          $zero, 0x196($s0)
	.word	0xA6000198	# sh          $zero, 0x198($s0)
	.word	0xA600019A	# sh          $zero, 0x19A($s0)
	.word	0xA60001B0	# sh          $zero, 0x1B0($s0)
	.word	0xA60001B2	# sh          $zero, 0x1B2($s0)
	.word	0xA60001B4	# sh          $zero, 0x1B4($s0)
	.word	0xA60001B6	# sh          $zero, 0x1B6($s0)
	.word	0x240D0004	# addiu       $t5, $zero, 0x4
	.word	0xA60D01AC	# sh          $t5, 0x1AC($s0)
	.word	0x240E0200	# addiu       $t6, $zero, 0x200
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x3C048008	# lui         $a0, 0x8008
	.word	0xA42EEE64	# sh          $t6, -0x119C($at)
	.word	0x248497FC	# addiu       $a0, $a0, -0x6804
	jal	_spu_write
	.word	0x24050010	# addiu       $a1, $zero, 0x10
	.word	0x3C108008	# lui         $s0, 0x8008
	.word	0x3C01800E	# lui         $at, 0x800E
	.word	0x8E1097E0	# lw          $s0, -0x6820($s0)
	.word	0xAC20EE70	# sw          $zero, -0x1190($at)
	.word	0x00004021	# addu        $t0, $zero, $zero
	.word	0x24063FFF	# addiu       $a2, $zero, 0x3FFF
	.word	0x24070200	# addiu       $a3, $zero, 0x200
	.word	0x24090018	# addiu       $t1, $zero, 0x18
	.word	0x000878C0	# sll         $t7, $t0, 3
	.word	0x000FC040	# sll         $t8, $t7, 1
	.word	0x02181021	# addu        $v0, $s0, $t8
	.word	0xA4400000	# sh          $zero, 0x0($v0)
	.word	0xA4400002	# sh          $zero, 0x2($v0)
	.word	0xA4460004	# sh          $a2, 0x4($v0)
	.word	0xA4400008	# sh          $zero, 0x8($v0)
	.word	0xA440000A	# sh          $zero, 0xA($v0)
	.word	0xA4470006	# sh          $a3, 0x6($v0)
	.word	0x25190001	# addiu       $t9, $t0, 0x1
	.word	0x001950C0	# sll         $t2, $t9, 3
	.word	0x000A5840	# sll         $t3, $t2, 1
	.word	0x020B1821	# addu        $v1, $s0, $t3
	.word	0xA4600000	# sh          $zero, 0x0($v1)
	.word	0xA4600002	# sh          $zero, 0x2($v1)
	.word	0xA4660004	# sh          $a2, 0x4($v1)
	.word	0xA4600008	# sh          $zero, 0x8($v1)
	.word	0xA460000A	# sh          $zero, 0xA($v1)
	.word	0xA4670006	# sh          $a3, 0x6($v1)
	.word	0x250C0002	# addiu       $t4, $t0, 0x2
	.word	0x000C68C0	# sll         $t5, $t4, 3
	.word	0x000D7040	# sll         $t6, $t5, 1
	.word	0x020E2021	# addu        $a0, $s0, $t6
	.word	0xA4800000	# sh          $zero, 0x0($a0)
	.word	0xA4800002	# sh          $zero, 0x2($a0)
	.word	0xA4860004	# sh          $a2, 0x4($a0)
	.word	0xA4800008	# sh          $zero, 0x8($a0)
	.word	0x250F0003	# addiu       $t7, $t0, 0x3
	.word	0xA480000A	# sh          $zero, 0xA($a0)
	.word	0x000FC0C0	# sll         $t8, $t7, 3
	.word	0x0018C840	# sll         $t9, $t8, 1
	.word	0xA4870006	# sh          $a3, 0x6($a0)
	.word	0x02192821	# addu        $a1, $s0, $t9
	.word	0xA4A00000	# sh          $zero, 0x0($a1)
	.word	0xA4A00002	# sh          $zero, 0x2($a1)
	.word	0xA4A60004	# sh          $a2, 0x4($a1)
	.word	0xA4A00008	# sh          $zero, 0x8($a1)
	.word	0xA4A0000A	# sh          $zero, 0xA($a1)
	.word	0x25080004	# addiu       $t0, $t0, 0x4
	.word	0x1509FFD8	# bne         $t0, $t1, . + 4 + (-0x28 << 2)
	.word	0xA4A70006	# sh          $a3, 0x6($a1)
	.word	0x960A0188	# lhu         $t2, 0x188($s0)
	.word	0x00000000	# nop
	.word	0x354BFFFF	# ori         $t3, $t2, 0xFFFF
	.word	0xA60B0188	# sh          $t3, 0x188($s0)
	.word	0x960C018A	# lhu         $t4, 0x18A($s0)
	.word	0x00000000	# nop
	.word	0x358D00FF	# ori         $t5, $t4, 0xFF
	jal	spu_delay
	.word	0xA60D018A	# sh          $t5, 0x18A($s0)
	jal	spu_delay
	.word	0x00000000	# nop
	jal	spu_delay
	.word	0x00000000	# nop
	jal	spu_delay
	.word	0x00000000	# nop
	.word	0x960E018C	# lhu         $t6, 0x18C($s0)
	.word	0x00000000	# nop
	.word	0x35CFFFFF	# ori         $t7, $t6, 0xFFFF
	.word	0xA60F018C	# sh          $t7, 0x18C($s0)
	.word	0x9618018E	# lhu         $t8, 0x18E($s0)
	.word	0x00000000	# nop
	.word	0x371900FF	# ori         $t9, $t8, 0xFF
	jal	spu_delay
	.word	0xA619018E	# sh          $t9, 0x18E($s0)
	jal	spu_delay
	.word	0x00000000	# nop
	jal	spu_delay
	.word	0x00000000	# nop
	jal	spu_delay
	.word	0x00000000	# nop
	.word	0x340AC000	# ori         $t2, $zero, 0xC000
	.word	0xA60A01AA	# sh          $t2, 0x1AA($s0)
	.word	0x8FBF001C	# lw          $ra, 0x1C($sp)
	.word	0x8FB00018	# lw          $s0, 0x18($sp)
	.word	0x27BD0020	# addiu       $sp, $sp, 0x20
	.word	0x03E00008	# jr          $ra
	.word	0x00001021	# addu        $v0, $zero, $zero
	.end	_spu_init
	.set	reorder
