/*
 * DTL-H2000: SN Systems PSY-Q target stub, copied to 0x1FA00000 by the boot code (hand-written)
 * Functions: sn_entry, func_1FA00128, func_1FA001E0, func_1FA00240, func_1FA00294, func_1FA002BC, func_1FA0058C, func_1FA005CC, func_1FA00604, func_1FA00610, func_1FA00688, func_1FA006A0, func_1FA0073C, func_1FA00758, func_1FA009F8, func_1FA00A74, func_1FA00AF0, func_1FA00B3C, func_1FA00B80, func_1FA00BBC, func_1FA00BF8, func_1FA00D50, func_1FA00E14, func_1FA00E7C, func_1FA0102C, func_1FA010A4, func_1FA010C0, func_1FA01234, func_1FA0126C, func_1FA01294, func_1FA014C8, func_1FA014F8, func_1FA015D0, func_1FA01864, func_1FA019C8, func_1FA01AE0
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	sn_entry
	.globl	sn_entry
sn_entry:
	bgez	zero, L1FA0010C
	nop
	bgez	zero, L1FA00104
	nop
	bgez	zero, L1FA00140
	nop
	bgez	zero, L1FA001A4
	nop
	bgez	zero, func_1FA001E0
	nop
	bgez	zero, func_1FA00240
	nop
	bgez	zero, L1FA002EC
	nop
	nop
	nop
	bgez	zero, L1FA00068
	nop
	bgez	zero, L1FA00090
	nop
	bgez	zero, L1FA000B0
	nop
	bgez	zero, L1FA000C0
	nop
	bgez	zero, L1FA000E0
	nop
L1FA00068:
	sw	ra, 0x78(zero)
	bal	func_1FA001E0
	nop
	bal	func_1FA00240
	nop
	break	0, 257
	lw	ra, 0x78(zero)
	nop
	j	ra
	nop
L1FA00090:
	move	a1, a0
	move	a2, zero
	break	0, 259
	beqz	v0, L1FA000A8
	move	v0, v1
	li	v0, -0x1
L1FA000A8:
	j	ra
	nop
L1FA000B0:
	move	a1, a0
	break	0, 260
	j	ra
	nop
L1FA000C0:
	move	a3, a1
	move	a1, a0
	break	0, 261
	beqz	v0, L1FA000D8
	move	v0, v1
	li	v0, -0x1
L1FA000D8:
	j	ra
	nop
L1FA000E0:
	move	a3, a2
	move	a2, a1
	move	a1, a0
	break	0, 263
	beqz	v0, L1FA000FC
	move	v0, v1
	li	v0, -0x1
L1FA000FC:
	j	ra
	nop
L1FA00104:
	j	ra
	ori	v0, zero, 0x284
L1FA0010C:
	lui	v0, (0x807FF000 >> 16)
	ori	v0, v0, (0x807FF000 & 0xFFFF)
	lui	v1, (0x80000070 >> 16)
	ori	v1, v1, (0x80000070 & 0xFFFF)
	sw	v0, 0x0(v1)
	bal	func_1FA00128
	addi	v0, ra, 0x18
	.end	sn_entry

	.ent	func_1FA00128
	.globl	func_1FA00128
func_1FA00128:
	sll	v0, v0, 3
	srl	v0, v0, 3
	lui	$at, (0x80000000 >> 16)
	or	v0, v0, $at
	j	v0
	nop
L1FA00140:
	mfc0	v0, $12
	li	$at, -0x4
	and	$at, $at, v0
	mtc0	$at, $12
	nop
	nop
	lw	k0, D_80000070
	nop
	sw	ra, 0xF8(k0)
	bal	func_1FA019C8
	nop
	move	gp, k0
	lui	k1, (0xBF800000 >> 16)
	sw	sp, 0xC(gp)
	bal	func_1FA00294
	nop
	bal	func_1FA00AF0
	nop
	bal	func_1FA00604
	nop
	bal	func_1FA006B0
	nop
	bgez	zero, L1FA00C28
	nop
L1FA001A4:
	mfc0	v0, $12
	li	$at, -0x4
	and	$at, $at, v0
	mtc0	$at, $12
	nop
	nop
	lw	k0, D_80000070
	nop
	lui	k1, (0xBF800000 >> 16)
	move	gp, k0
	bal	func_1FA006B0
	nop
	bgez	zero, L1FA00C28
	nop
	.end	func_1FA00128

	.ent	func_1FA001E0
	.globl	func_1FA001E0
func_1FA001E0:
	mfc0	v0, $12
	li	$at, -0x4
	and	$at, $at, v0
	mtc0	$at, $12
	nop
	nop
	lui	gp, (0x80000000 >> 16)
	lw	gp, 0x70(gp)
	nop
	move	k0, gp
	lui	k1, (0xBF800000 >> 16)
	sw	v0, 0x104(gp)
	sw	ra, 0xF8(gp)
	bal	func_1FA00294
	nop
	bal	func_1FA00AF0
	nop
	sb	zero, 0x147(gp)
	lw	ra, 0xF8(gp)
	lw	v0, 0x104(gp)
	nop
	mtc0	v0, $12
	j	ra
	nop
	.end	func_1FA001E0

	.ent	func_1FA00240
	.globl	func_1FA00240
func_1FA00240:
	mfc0	v0, $12
	li	$at, -0x4
	and	$at, $at, v0
	mtc0	$at, $12
	nop
	nop
	lui	gp, (0x80000000 >> 16)
	lw	gp, 0x70(gp)
	nop
	move	k0, gp
	lui	k1, (0xBF800000 >> 16)
	sw	v0, 0x104(gp)
	sw	ra, 0xF8(gp)
	bal	func_1FA00604
	nop
	lw	ra, 0xF8(gp)
	lw	v0, 0x104(gp)
	nop
	mtc0	v0, $12
	j	ra
	nop
	.end	func_1FA00240

	.ent	func_1FA00294
	.globl	func_1FA00294
func_1FA00294:
	move	fp, ra
	li	v0, -0x4
	sw	v0, 0x4(gp)
	sw	zero, 0x8(gp)
	ori	v0, zero, 0x1FFE
	sw	v0, 0x30(gp)
	sb	zero, 0x142(gp)
	sw	zero, 0x7C(gp)
	bal	func_1FA002BC
	addi	v0, ra, 0x414
	.end	func_1FA00294

	.ent	func_1FA002BC
	.globl	func_1FA002BC
func_1FA002BC:
	sw	v0, 0x10C(gp)
	sb	zero, 0x132(gp)
	sb	zero, 0x148(gp)
	sb	zero, 0x147(gp)
	li	v0, -0x1
	sb	v0, 0x130(gp)
	sb	v0, 0x145(gp)
	sb	v0, 0x144(gp)
	sb	v0, 0x1EF(gp)
	sb	zero, 0x143(gp)
	j	fp
	nop
L1FA002EC:
	lw	k0, D_80000070
	nop
	sw	$at, 0x1C(k0)
	sw	v0, 0x20(k0)
	mfc0	$at, $13
	lw	v0, 0x30(k0)
	srl	$at, $at, 2
	andi	$at, $at, 0x1F
	srl	v0, v0, $at
	andi	v0, v0, 0x1
	bnez	v0, L1FA00334
	nop
	lw	$at, 0x1C(k0)
	lw	v0, 0x20(k0)
	addi	k0, k0, 0x34
	j	k0
	nop
L1FA00334:
	mfc0	v0, $14
	nop
	sw	v0, 0x14(k0)
	ori	v0, zero, 0x9
	bne	$at, v0, L1FA0037C
	nop
	mfc0	v0, $14
	nop
	lw	v0, 0x0(v0)
	nop
	srl	v0, v0, 6
	addiu	$at, v0, -0x400
	bgez	$at, L1FA003DC
	nop
	addiu	$at, v0, -0x100
	bgez	$at, L1FA017F4
	nop
L1FA00378:
	ori	$at, zero, 0x9
L1FA0037C:
	sb	$at, 0x130(k0)
	lw	$at, 0x1C(k0)
	lw	v0, 0x20(k0)
	sw	ra, 0xF8(k0)
	bal	func_1FA019C8
	nop
	move	gp, k0
	lui	k1, (0xBF800000 >> 16)
	sb	zero, 0x132(gp)
	ori	$at, zero, 0x1
	sb	$at, 0x142(gp)
	bal	func_1FA006B0
	nop
	bgez	zero, L1FA00C3C
	nop
	lw	k0, D_80000070
	nop
	nop
	sw	$at, 0x1C(k0)
	sw	v0, 0x20(k0)
	ori	$at, zero, 0xF
	bgez	zero, L1FA0037C
	nop
L1FA003DC:
	addiu	$at, v0, -0x407
	bgez	$at, L1FA00378
	nop
	lw	$at, 0x14(k0)
	nop
	addiu	$at, $at, 0x4
	sw	$at, 0x14(k0)
	sw	ra, 0x1C8(k0)
	bal	func_1FA00404
	addi	$at, ra, 0x20
	.globl	func_1FA00404
func_1FA00404:
	.word	0x2442FC00
	.word	0x00021080
	.word	0x00411021
	.word	0x8C420000
	.word	0x8F5F01C8
	.word	0x00220821
	.word	0x00200008
	.word	0x00000000
	.word	0x0000001C
	.word	0x000000AC
	.word	0x000000B4
	.word	0x000000D8
	.word	0x000000E8
	.word	0x00000120
	.word	0x000000BC
L1FA00440:
	.word	0x83410142
	.word	0x00000000
	.word	0x14200011
	.word	0x00000000
	.word	0xAF5B00E8
	.word	0x3C1BBF80
	.word	0x93612030
	.word	0x00000000
	.word	0x30210001
	.word	0x10200009
	.word	0x00000000
	.word	0x93612002
	.word	0x34020020
	.word	0xA3622030
	.word	0x34020001
	.word	0xA3622030
	.word	0x2421FFFC
	.word	0x10200008
	.word	0x00000000
	.word	0x8F5B00E8
	.word	0x8F41001C
	.word	0x8F420020
	.word	0x8F5A0014
	.word	0x00000000
	.word	0x03400008
	.word	0x42000010
	.word	0x8F5B00E8
L1FA004AC:
	.word	0x8F41001C
	.word	0x8F420020
	.word	0xAF5F00F8
	.word	0x04110543
	.word	0x00000000
	.word	0x0340E021
	.word	0x3C1BBF80
	.word	0x040101EC
	.word	0x00000000
	.word	0x0401FF1B
	.word	0x00000000
	.word	0x0401FF32
	.word	0x00000000
	.word	0xAF440030
	.word	0x8F41001C
	.word	0x8F420020
	.word	0x8F5A0014
	.word	0x00000000
	.word	0x03400008
	.word	0x42000010
	.word	0xAF440004
	.word	0xAF450008
	.word	0x0401FFF7
	.word	0x00000000
	.word	0x3C03FFFE
	.word	0x14800007
	.word	0x00000000
	.word	0x2404F7FF
	.word	0x8C610130
	.word	0x00000000
	.word	0x00240824
	.word	0x0401FFEE
	.word	0xAC610130
	.word	0x8C610130
	.word	0x00000000
	.word	0x34210800
	.word	0x0401FFE9
	.word	0xAC610130
	.word	0xAF430158
	.word	0xAF44015C
	.word	0x3C038000
	.word	0x34630080
	.word	0x27420034
	.word	0x24440020
	.word	0x8C410000
	.word	0x24420004
	.word	0xAC610000
	.word	0x24630004
	.word	0x1444FFFB
	.word	0x00000000
	.word	0x8F44015C
	.word	0x0401FFDA
	.word	0x8F430158
	.word	0x03E00821
	.word	0x04110001
	.word	0x23E40150
	.end	func_1FA002BC

	.ent	func_1FA0058C
	.globl	func_1FA0058C
func_1FA0058C:
	move	ra, $at
	addiu	v1, gp, 0x54
	ori	v0, zero, 0xA
L1FA00598:
	lw	a1, 0x0(v1)
	addiu	v1, v1, 0x4
	lw	$at, 0x0(a0)
	addiu	a0, a0, 0x4
	subu	$at, $at, a1
	bnez	$at, L1FA005C4
	addiu	v0, v0, -0x1
	bnez	v0, L1FA00598
	nop
	j	ra
	nop
L1FA005C4:
	j	ra
	li	v0, -0x1
	.end	func_1FA0058C

	.ent	func_1FA005CC
	.globl	func_1FA005CC
func_1FA005CC:
	srl	a0, v1, 16
	lui	$at, (0x3C1A0000 >> 16)
	or	a0, a0, $at
	sw	a0, 0x0(v0)
	andi	a0, v1, 0xFFFF
	lui	$at, (0x375A0000 >> 16)
	or	a0, a0, $at
	sw	a0, 0x4(v0)
	lui	a0, (0x3400008 >> 16)
	ori	a0, a0, (0x3400008 & 0xFFFF)
	sw	a0, 0x8(v0)
	sw	zero, 0xC(v0)
	j	ra
	nop
	.end	func_1FA005CC

	.ent	func_1FA00604
	.globl	func_1FA00604
func_1FA00604:
	move	fp, ra
	bal	func_1FA00610
	addi	v1, ra, -0x324
	.end	func_1FA00604

	.ent	func_1FA00610
	.globl	func_1FA00610
func_1FA00610:
	addiu	v0, gp, 0x204
	bal	func_1FA005CC
	nop
	lui	v1, (0x80000080 >> 16)
	ori	v1, v1, (0x80000080 & 0xFFFF)
	addiu	a0, v0, 0x10
L1FA00628:
	lw	a1, 0x0(v0)
	addiu	v0, v0, 0x4
	lw	$at, 0x0(v1)
	addiu	v1, v1, 0x4
	bne	$at, a1, L1FA00650
	nop
	bne	v0, a0, L1FA00628
	nop
	bgez	zero, L1FA006A8
	nop
L1FA00650:
	lui	v0, (0x80000080 >> 16)
	ori	v0, v0, (0x80000080 & 0xFFFF)
	addiu	v1, gp, 0x34
	addiu	a0, v0, 0x20
L1FA00660:
	lw	$at, 0x0(v0)
	addiu	v0, v0, 0x4
	sw	$at, 0x0(v1)
	addiu	v1, v1, 0x4
	bne	v0, a0, L1FA00660
	nop
	lui	v0, (0x80000080 >> 16)
	ori	v0, v0, (0x80000080 & 0xFFFF)
	bal	func_1FA00688
	addi	v1, ra, -0x39C
	.end	func_1FA00610

	.ent	func_1FA00688
	.globl	func_1FA00688
func_1FA00688:
	bal	func_1FA005CC
	nop
	lui	v0, (0x80000040 >> 16)
	ori	v0, v0, (0x80000040 & 0xFFFF)
	bal	func_1FA006A0
	addi	v1, ra, -0x2E8
	.end	func_1FA00688

	.ent	func_1FA006A0
	.globl	func_1FA006A0
func_1FA006A0:
	bal	func_1FA005CC
	nop
L1FA006A8:
	j	fp
	nop
	.globl	func_1FA006B0
func_1FA006B0:
	.word	0x40016000
	.word	0x8F820004
	.word	0x8F830008
	.word	0x00220824
	.word	0x00230825
	.word	0x40816000
	.word	0x03E00008
	.word	0x00000000
	.word	0x0000004D
	.word	0x0401FFFE
	.word	0x00000000
	.word	0x2D595350
	.word	0x43282051
	.word	0x39312029
	.word	0x53203439
	.word	0x53204E20
	.word	0x65747379
	.word	0x4C20736D
	.word	0x74696D69
	.word	0x202E6465
	.word	0x20202020
	.word	0x00000020
	.word	0x00000074
	.word	0x000000A4
	.word	0x0000012C
	.word	0x00000190
	.word	0x000001C0
	.word	0x00000224
	.word	0x00000280
	.word	0x1080000A
	.word	0x2482FFF8
	.word	0x04410008
	.word	0x00041080
	.word	0x04110001
	.word	0x23E3FFC8
	.end	func_1FA006A0

	.ent	func_1FA0073C
	.globl	func_1FA0073C
func_1FA0073C:
	addu	v0, v0, v1
	lw	v1, 0x0(v0)
	nop
	j	v1
	nop
	j	t8
	ori	v0, zero, 0x42
	.end	func_1FA0073C

	.ent	func_1FA00758
	.globl	func_1FA00758
func_1FA00758:
	move	a0, a1
	move	v0, zero
L1FA00760:
	lbu	v1, 0x0(a0)
	addiu	v0, v0, 0x1
	bnez	v1, L1FA00760
	addiu	a0, a0, 0x1
	j	ra
	nop
	sw	zero, 0x1D8(gp)
	sw	zero, 0x1E0(gp)
	addiu	a0, gp, 0x1F6
	ori	v0, zero, 0xD9
	sb	v0, 0x0(a0)
	ori	v0, zero, 0x80
	sb	v0, 0x1(a0)
	sw	zero, 0x2(a0)
	bal	func_1FA015D0
	nop
	j	t8
	nop
	sw	a1, 0x1D4(gp)
	bal	func_1FA00758
	nop
	sw	v0, 0x1D8(gp)
	li	$at, -0x1
	sh	$at, 0x1EC(gp)
	addiu	$at, gp, 0x1EC
	sw	$at, 0x1DC(gp)
	ori	$at, zero, 0x2
	sw	$at, 0x1E0(gp)
	addiu	a0, gp, 0x1F6
	ori	$at, zero, 0xC9
	sb	$at, 0x0(a0)
	ori	$at, zero, 0x80
	sb	$at, 0x1(a0)
	bal	func_1FA0126C
	nop
	sh	v0, 0x2(a0)
	bal	func_1FA0126C
	move	v0, a2
	sh	v0, 0x4(a0)
	bal	func_1FA015D0
	nop
L1FA00804:
	move	a0, v0
	lh	v0, 0x1EC(gp)
	bal	func_1FA0126C
	nop
	sh	v0, 0x1EC(gp)
	lh	v0, 0x1EC(gp)
	nop
	sw	v0, 0x158(gp)
	move	v0, a0
	j	t8
	nop
	sw	a1, 0x1D4(gp)
	bal	func_1FA00758
	nop
	sw	v0, 0x1D8(gp)
	li	$at, -0x1
	sh	$at, 0x1EC(gp)
	addiu	$at, gp, 0x1EC
	sw	$at, 0x1DC(gp)
	ori	$at, zero, 0x2
	sw	$at, 0x1E0(gp)
	addiu	a0, gp, 0x1F6
	ori	$at, zero, 0xCA
	sb	$at, 0x0(a0)
	ori	$at, zero, 0x80
	sb	$at, 0x1(a0)
	bal	func_1FA0126C
	nop
	sh	v0, 0x2(a0)
	bal	func_1FA0126C
	move	v0, a2
	sh	v0, 0x4(a0)
	bal	func_1FA015D0
	nop
	bgez	zero, L1FA00804
	nop
	addiu	a0, gp, 0x1F6
	ori	$at, zero, 0xCB
	sb	$at, 0x0(a0)
	ori	$at, zero, 0x80
	sb	$at, 0x1(a0)
	bal	func_1FA0126C
	move	v0, a1
	sh	v0, 0x2(a0)
	bal	func_1FA015D0
	nop
	j	t8
	nop
	sw	a3, 0x1DC(gp)
	sw	a2, 0x1E0(gp)
	addiu	a0, gp, 0x1F6
	ori	v0, zero, 0xCC
	sb	v0, 0x0(a0)
	ori	v0, zero, 0x80
	sb	v0, 0x1(a0)
	bal	func_1FA0126C
	move	v0, a1
	sh	v0, 0x2(a0)
	bal	func_1FA0126C
	move	v0, a2
	sh	v0, 0x4(a0)
	li	v0, -0x1
	sb	v0, 0x1F0(gp)
	bal	func_1FA015D0
	nop
L1FA00908:
	move	a0, v0
	lw	v0, 0x1E4(gp)
	bal	func_1FA01234
	nop
	sw	v0, 0x158(gp)
	move	v0, a0
	j	t8
	nop
	sw	a3, 0x1D4(gp)
	sw	a2, 0x1D8(gp)
	sw	zero, 0x1E4(gp)
	addiu	v0, gp, 0x1E6
	sw	v0, 0x1DC(gp)
	ori	v0, zero, 0x2
	sw	v0, 0x1E0(gp)
	addiu	a0, gp, 0x1F6
	ori	v0, zero, 0xCD
	sb	v0, 0x0(a0)
	ori	v0, zero, 0x80
	sb	v0, 0x1(a0)
	bal	func_1FA0126C
	move	v0, a1
	sh	v0, 0x2(a0)
	bal	func_1FA0126C
	move	v0, a2
	sh	v0, 0x4(a0)
	sb	zero, 0x1F0(gp)
	bal	func_1FA015D0
	nop
	bgez	zero, L1FA00908
	nop
	sw	zero, 0x1E8(gp)
	addiu	v0, gp, 0x1E8
	sw	v0, 0x1DC(gp)
	ori	v0, zero, 0x4
	sw	v0, 0x1E0(gp)
	addiu	a0, gp, 0x1F6
	ori	v0, zero, 0xE1
	sb	v0, 0x0(a0)
	ori	v0, zero, 0x80
	sb	v0, 0x1(a0)
	bal	func_1FA0126C
	move	v0, a1
	sh	v0, 0x2(a0)
	bal	func_1FA0126C
	move	v0, a3
	sh	v0, 0x4(a0)
	bal	func_1FA01234
	move	v0, a2
	sw	v0, 0x6(a0)
	bal	func_1FA015D0
	nop
	move	a0, v0
	lw	v0, 0x1E8(gp)
	bal	func_1FA01234
	nop
	sw	v0, 0x158(gp)
	move	v0, a0
	j	t8
	nop
	.end	func_1FA00758

	.ent	func_1FA009F8
	.globl	func_1FA009F8
func_1FA009F8:
	sw	$at, 0x150(k0)
	sw	v0, 0x154(k0)
	sw	v1, 0x158(k0)
	sw	a0, 0x15C(k0)
	sw	a1, 0x160(k0)
	sw	a2, 0x164(k0)
	sw	a3, 0x168(k0)
	sw	t0, 0x16C(k0)
	sw	t1, 0x170(k0)
	sw	t2, 0x174(k0)
	sw	t3, 0x178(k0)
	sw	t4, 0x17C(k0)
	sw	t5, 0x180(k0)
	sw	t6, 0x184(k0)
	sw	t7, 0x188(k0)
	sw	s0, 0x18C(k0)
	sw	s1, 0x190(k0)
	sw	s2, 0x194(k0)
	sw	s3, 0x198(k0)
	sw	s4, 0x19C(k0)
	sw	s5, 0x1A0(k0)
	sw	s6, 0x1A4(k0)
	sw	s7, 0x1A8(k0)
	sw	t8, 0x1AC(k0)
	sw	t9, 0x1B0(k0)
	sw	k1, 0x1B8(k0)
	sw	gp, 0x1BC(k0)
	sw	sp, 0x1C0(k0)
	sw	fp, 0x1C4(k0)
	j	ra
	nop
	.end	func_1FA009F8

	.ent	func_1FA00A74
	.globl	func_1FA00A74
func_1FA00A74:
	move	k0, gp
	lw	$at, 0x150(k0)
	lw	v1, 0x158(k0)
	lw	a0, 0x15C(k0)
	lw	a1, 0x160(k0)
	lw	a2, 0x164(k0)
	lw	a3, 0x168(k0)
	lw	t0, 0x16C(k0)
	lw	t1, 0x170(k0)
	lw	t2, 0x174(k0)
	lw	t3, 0x178(k0)
	lw	t4, 0x17C(k0)
	lw	t5, 0x180(k0)
	lw	t6, 0x184(k0)
	lw	t7, 0x188(k0)
	lw	s0, 0x18C(k0)
	lw	s1, 0x190(k0)
	lw	s2, 0x194(k0)
	lw	s3, 0x198(k0)
	lw	s4, 0x19C(k0)
	lw	s5, 0x1A0(k0)
	lw	s6, 0x1A4(k0)
	lw	s7, 0x1A8(k0)
	lw	t8, 0x1AC(k0)
	lw	t9, 0x1B0(k0)
	lw	k1, 0x1B8(k0)
	lw	gp, 0x1BC(k0)
	lw	sp, 0x1C0(k0)
	lw	fp, 0x1C4(k0)
	j	ra
	nop
	.end	func_1FA00A74

	.ent	func_1FA00AF0
	.globl	func_1FA00AF0
func_1FA00AF0:
	lbu	v0, 0x2032(k1)
	nop
	andi	v0, v0, 0xFFFE
	sb	v0, 0x2032(k1)
	ori	v0, zero, 0x10
	sb	v0, 0x2030(k1)
	ori	v0, zero, 0x1
	sb	v0, 0x2030(k1)
	ori	v0, zero, 0x20
	sb	v0, 0x2030(k1)
	j	ra
	nop
L1FA00B20:
	lbu	$at, 0x2030(k1)
	nop
	andi	$at, $at, 0x1
	beqz	$at, func_1FA00B3C
	nop
	j	ra
	li	$at, -0x1
	.end	func_1FA00AF0

	.ent	func_1FA00B3C
	.globl	func_1FA00B3C
func_1FA00B3C:
	lbu	$at, 0x2000(k1)
	nop
	andi	$at, $at, 0x10
	beqz	$at, L1FA00B20
	nop
	lbu	v0, 0x2002(k1)
	ori	$at, zero, 0x20
	sb	$at, 0x2030(k1)
	j	ra
	move	$at, zero
L1FA00B64:
	lbu	$at, 0x2030(k1)
	nop
	andi	$at, $at, 0x1
	beqz	$at, func_1FA00B80
	nop
	j	ra
	li	$at, -0x1
	.end	func_1FA00B3C

	.ent	func_1FA00B80
	.globl	func_1FA00B80
func_1FA00B80:
	lbu	$at, 0x2000(k1)
	nop
	andi	$at, $at, 0x8
	beqz	$at, L1FA00B64
	nop
	sb	v0, 0x2002(k1)
	j	ra
	move	$at, zero
L1FA00BA0:
	lbu	$at, 0x2030(k1)
	nop
	andi	$at, $at, 0x1
	beqz	$at, func_1FA00BBC
	nop
	j	ra
	li	$at, -0x1
	.end	func_1FA00B80

	.ent	func_1FA00BBC
	.globl	func_1FA00BBC
func_1FA00BBC:
	lbu	$at, 0x2000(k1)
	nop
	andi	$at, $at, 0x1
	beqz	$at, L1FA00BA0
	nop
	lhu	v0, 0x2004(k1)
	j	ra
	move	$at, zero
L1FA00BDC:
	lbu	$at, 0x2030(k1)
	nop
	andi	$at, $at, 0x1
	beqz	$at, func_1FA00BF8
	nop
	j	ra
	li	$at, -0x1
	.end	func_1FA00BBC

	.ent	func_1FA00BF8
	.globl	func_1FA00BF8
func_1FA00BF8:
	lbu	$at, 0x2000(k1)
	nop
	andi	$at, $at, 0x4
	beqz	$at, L1FA00BDC
	nop
	sh	v0, 0x2004(k1)
	j	ra
	move	$at, zero
L1FA00C18:
	bal	func_1FA00AF0
	nop
	bgez	zero, L1FA00C3C
	sb	zero, 0x148(gp)
L1FA00C28:
	sb	zero, 0x148(gp)
	lw	sp, 0xC(gp)
	bal	func_1FA00AF0
	nop
	sb	zero, 0x147(gp)
L1FA00C3C:
	lbu	v0, 0x148(gp)
	nop
	bnez	v0, L1FA00C84
	nop
L1FA00C4C:
	lbu	v1, 0x2030(k1)
	nop
	andi	v1, v1, 0x1
	beqz	v1, L1FA00C4C
	nop
	lbu	v0, 0x2002(k1)
	nop
	ori	$at, zero, 0x4
	bne	$at, v0, L1FA00C18
	nop
	ori	$at, zero, 0x20
	sb	$at, 0x2030(k1)
	ori	v0, zero, 0x1
	sb	v0, 0x2030(k1)
L1FA00C84:
	li	v0, -0x1
	sb	v0, 0x148(gp)
	ori	v0, zero, 0x2
	bal	func_1FA00B80
	nop
	bnez	$at, L1FA00C18
	nop
	move	a1, gp
	bal	func_1FA00BBC
	nop
	bnez	$at, L1FA00C18
	nop
	sh	v0, 0x136(a1)
	addiu	a1, a1, 0x2
	bal	func_1FA014C8
	nop
	srl	v1, v1, 1
	addiu	v1, v1, -0x1
L1FA00CCC:
	bal	func_1FA00BBC
	nop
	bnez	$at, L1FA00C18
	nop
	sh	v0, 0x136(a1)
	addiu	v1, v1, -0x1
	bnez	v1, L1FA00CCC
	addiu	a1, a1, 0x2
	lbu	v1, 0x137(gp)
	lbu	v0, 0x136(gp)
	andi	v1, v1, 0x7F
	bal	func_1FA014F8
	nop
	bnez	v0, L1FA00D34
	nop
	jal	fp, v1
	nop
	lb	v0, 0x148(gp)
	nop
	bnez	v0, L1FA00C84
	nop
	sb	zero, 0x147(gp)
	bal	func_1FA01AE0
	nop
	bgez	zero, L1FA00C3C
	nop
L1FA00D34:
	ori	v0, zero, 0x40
	bal	func_1FA00D50
	nop
	beqz	v1, L1FA00C3C
	nop
	bgez	zero, L1FA00C84
	nop
	.end	func_1FA00BF8

	.ent	func_1FA00D50
	.globl	func_1FA00D50
func_1FA00D50:
	move	v1, v0
	ori	v0, zero, 0x3
	move	s1, ra
	bal	func_1FA00B80
	nop
	move	ra, s1
	bnez	$at, L1FA00C18
	nop
	move	v0, v1
	move	s1, ra
	bal	func_1FA00BF8
	nop
	move	ra, s1
	bnez	$at, L1FA00C18
	nop
	ori	v0, zero, 0x7
	move	s1, ra
	bal	func_1FA00B80
	nop
	move	ra, s1
	bnez	$at, L1FA00C18
	nop
	ori	v0, zero, 0x0
	move	s1, ra
	bal	func_1FA00BF8
	nop
	move	ra, s1
	bnez	$at, L1FA00C18
	nop
	move	v0, v1
	lb	v1, 0x137(gp)
	bnez	v0, L1FA00E04
	nop
	bgez	v1, L1FA00E0C
	nop
	ori	v0, zero, 0x5
	move	s1, ra
	bal	func_1FA00B80
	nop
	move	ra, s1
	bnez	$at, L1FA00C18
	nop
	sb	zero, 0x148(gp)
	j	ra
	move	v1, zero
L1FA00E04:
	andi	v1, v1, 0x7F
	sb	v1, 0x137(gp)
L1FA00E0C:
	j	ra
	li	v1, -0x1
	.end	func_1FA00D50

	.ent	func_1FA00E14
	.globl	func_1FA00E14
func_1FA00E14:
	andi	$at, a0, 0x3
	bnez	$at, L1FA00E5C
	nop
	andi	$at, a1, 0x3
	bnez	$at, L1FA00E5C
	nop
	addiu	$at, a1, -0x80
	bgtz	$at, L1FA00E5C
	nop
	addiu	v1, gp, 0x204
	move	v0, a1
L1FA00E40:
	lw	$at, 0x0(a0)
	addiu	a0, a0, 0x4
	sw	$at, 0x0(v1)
	addiu	v0, v0, -0x4
	bgtz	v0, L1FA00E40
	addiu	v1, v1, 0x4
	addiu	a0, gp, 0x204
L1FA00E5C:
	nop
	ori	v0, zero, 0x1
	move	s0, ra
	bal	func_1FA00B80
	nop
	move	ra, s0
	bnez	$at, L1FA00F44
	nop
	.end	func_1FA00E14

	.ent	func_1FA00E7C
	.globl	func_1FA00E7C
func_1FA00E7C:
	andi	$at, a0, 0x1
	bnez	$at, L1FA00F4C
	nop
	srl	a2, a1, 12
	beqz	a2, L1FA00EE0
	andi	a1, a1, 0xFFF
L1FA00E94:
	lbu	$at, 0x2030(k1)
	nop
	andi	$at, $at, 0x1
	bnez	$at, L1FA00F44
	nop
	lbu	v0, 0x2000(k1)
	nop
	andi	v0, v0, 0x4
	beqz	v0, L1FA00E94
	nop
	ori	a3, zero, 0x800
L1FA00EC0:
	lh	v0, 0x0(a0)
	addiu	a3, a3, -0x1
	sh	v0, 0x2004(k1)
	bnez	a3, L1FA00EC0
	addiu	a0, a0, 0x2
	addiu	a2, a2, -0x1
	bnez	a2, L1FA00E94
	nop
L1FA00EE0:
	lbu	$at, 0x2030(k1)
	nop
	andi	$at, $at, 0x1
	bnez	$at, L1FA00F44
	nop
	lbu	v0, 0x2000(k1)
	nop
	andi	v0, v0, 0x4
	beqz	v0, L1FA00EE0
	nop
	andi	a2, a1, 0xFFFE
	beqz	a2, L1FA00F28
	subu	a1, a1, a2
L1FA00F14:
	lh	v0, 0x0(a0)
	addiu	a2, a2, -0x2
	sh	v0, 0x2004(k1)
	bnez	a2, L1FA00F14
	addiu	a0, a0, 0x2
L1FA00F28:
	beqz	a1, L1FA00F3C
	nop
	lbu	v0, 0x0(a0)
	addiu	a0, a0, 0x1
	sh	v0, 0x2004(k1)
L1FA00F3C:
	j	ra
	move	v0, zero
L1FA00F44:
	j	ra
	li	v0, -0x1
L1FA00F4C:
	srl	a2, a1, 12
	beqz	a2, L1FA00FB4
	nop
	andi	a1, a1, 0xFFF
L1FA00F5C:
	lbu	$at, 0x2030(k1)
	nop
	andi	$at, $at, 0x1
	bnez	$at, L1FA01024
	nop
	lb	v0, 0x2000(k1)
	nop
	andi	v0, v0, 0x4
	beqz	v0, L1FA00F5C
	nop
	ori	a3, zero, 0x800
L1FA00F88:
	lbu	$at, 0x1(a0)
	lbu	v0, 0x0(a0)
	sll	$at, $at, 8
	or	v0, v0, $at
	addiu	a3, a3, -0x1
	sh	v0, 0x2004(k1)
	bnez	a3, L1FA00F88
	addiu	a0, a0, 0x2
	addiu	a2, a2, -0x1
	bnez	a2, L1FA00F5C
	nop
L1FA00FB4:
	lbu	$at, 0x2030(k1)
	nop
	andi	$at, $at, 0x1
	bnez	$at, L1FA01024
	nop
	lb	v0, 0x2000(k1)
	nop
	andi	v0, v0, 0x4
	beqz	v0, L1FA00FB4
	nop
	andi	a2, a1, 0xFFFE
	beqz	a2, L1FA01008
	subu	a1, a1, a2
L1FA00FE8:
	lbu	$at, 0x1(a0)
	lbu	v0, 0x0(a0)
	sll	$at, $at, 8
	or	v0, v0, $at
	addiu	a2, a2, -0x2
	sh	v0, 0x2004(k1)
	bnez	a2, L1FA00FE8
	addiu	a0, a0, 0x2
L1FA01008:
	beqz	a1, L1FA0101C
	nop
	lbu	v0, 0x0(a0)
	addiu	a0, a0, 0x1
	sh	v0, 0x2004(k1)
L1FA0101C:
	j	ra
	move	v0, zero
L1FA01024:
	j	ra
	li	v0, -0x1
	.end	func_1FA00E7C

	.ent	func_1FA0102C
	.globl	func_1FA0102C
func_1FA0102C:
	andi	$at, a0, 0x3
	bnez	$at, L1FA010A0
	nop
	andi	$at, a1, 0x3
	bnez	$at, L1FA010A0
	nop
	addiu	$at, a1, -0x80
	bgtz	$at, L1FA010A0
	nop
	sw	ra, 0x24(gp)
	sw	a0, 0x28(gp)
	sw	a1, 0x2C(gp)
	addiu	a0, gp, 0x204
	bal	func_1FA010A4
	nop
	lw	a1, 0x2C(gp)
	lw	a0, 0x28(gp)
	lw	ra, 0x24(gp)
	addiu	v1, gp, 0x204
	bnez	v0, L1FA01098
	nop
L1FA01080:
	lw	$at, 0x0(v1)
	addiu	v1, v1, 0x4
	sw	$at, 0x0(a0)
	addiu	a1, a1, -0x4
	bgtz	a1, L1FA01080
	addiu	a0, a0, 0x4
L1FA01098:
	j	ra
	nop
L1FA010A0:
	nop
	.end	func_1FA0102C

	.ent	func_1FA010A4
	.globl	func_1FA010A4
func_1FA010A4:
	ori	v0, zero, 0x0
	move	s0, ra
	bal	func_1FA00B80
	nop
	move	ra, s0
	bnez	$at, L1FA01174
	nop
	.end	func_1FA010A4

	.ent	func_1FA010C0
	.globl	func_1FA010C0
func_1FA010C0:
	andi	$at, a0, 0x1
	bnez	$at, L1FA0117C
	nop
	srl	a2, a1, 1
	beqz	a2, L1FA01124
	andi	a1, a1, 0x1
	bgez	zero, L1FA010F4
	nop
L1FA010E0:
	lbu	$at, 0x2030(k1)
	nop
	andi	$at, $at, 0x1
	bnez	$at, L1FA01174
	nop
L1FA010F4:
	lbu	v0, 0x2000(k1)
	nop
	andi	$at, v0, 0x1
	beqz	$at, L1FA010E0
	nop
	lh	v0, 0x2004(k1)
	nop
	sh	v0, 0x0(a0)
	addiu	a0, a0, 0x2
	addiu	a2, a2, -0x1
	bnez	a2, L1FA010F4
	nop
L1FA01124:
	beqz	a1, L1FA0116C
	nop
	bgez	zero, L1FA01148
	nop
L1FA01134:
	lbu	$at, 0x2030(k1)
	nop
	andi	$at, $at, 0x1
	bnez	$at, L1FA01174
	nop
L1FA01148:
	lbu	v0, 0x2000(k1)
	nop
	andi	$at, v0, 0x1
	beqz	$at, L1FA01134
	nop
	lh	v0, 0x2004(k1)
	nop
	sb	v0, 0x0(a0)
	addiu	a0, a0, 0x1
L1FA0116C:
	j	ra
	move	v0, zero
L1FA01174:
	j	ra
	li	v0, -0x1
L1FA0117C:
	srl	a2, a1, 1
	beqz	a2, L1FA011DC
	andi	a1, a1, 0x1
	bgez	zero, L1FA011A4
	nop
L1FA01190:
	lbu	$at, 0x2030(k1)
	nop
	andi	$at, $at, 0x1
	bnez	$at, L1FA0122C
	nop
L1FA011A4:
	lbu	v0, 0x2000(k1)
	nop
	andi	$at, v0, 0x1
	beqz	$at, L1FA01190
	nop
	lh	v0, 0x2004(k1)
	nop
	sb	v0, 0x0(a0)
	srl	v0, v0, 8
	sb	v0, 0x1(a0)
	addiu	a0, a0, 0x2
	addiu	a2, a2, -0x1
	bnez	a2, L1FA011A4
	nop
L1FA011DC:
	beqz	a1, L1FA01224
	nop
	bgez	zero, L1FA01200
	nop
L1FA011EC:
	lbu	$at, 0x2030(k1)
	nop
	andi	$at, $at, 0x1
	bnez	$at, L1FA0122C
	nop
L1FA01200:
	lbu	v0, 0x2000(k1)
	nop
	andi	$at, v0, 0x1
	beqz	$at, L1FA011EC
	nop
	lh	v0, 0x2004(k1)
	nop
	sb	v0, 0x0(a0)
	addiu	a0, a0, 0x1
L1FA01224:
	j	ra
	move	v0, zero
L1FA0122C:
	j	ra
	li	v0, -0x1
	.end	func_1FA010C0

	.ent	func_1FA01234
	.globl	func_1FA01234
func_1FA01234:
	andi	$at, v0, 0xFF
	srl	v0, v0, 8
	sll	$at, $at, 8
	andi	v1, v0, 0xFF
	or	$at, $at, v1
	srl	v0, v0, 8
	sll	$at, $at, 8
	andi	v1, v0, 0xFF
	or	$at, $at, v1
	srl	v0, v0, 8
	sll	$at, $at, 8
	or	v0, v0, $at
	j	ra
	nop
	.end	func_1FA01234

	.ent	func_1FA0126C
	.globl	func_1FA0126C
func_1FA0126C:
	andi	v0, v0, 0xFFFF
	andi	$at, v0, 0xFF
	srl	v0, v0, 8
	sll	$at, $at, 8
	or	v0, v0, $at
	j	ra
	nop
	move	$at, ra
	bal	func_1FA01294
	addi	a0, ra, 0x978
	.end	func_1FA0126C

	.ent	func_1FA01294
	.globl	func_1FA01294
func_1FA01294:
	move	ra, $at
	bal	func_1FA00E14
	ori	a1, zero, 0x18
	bal	func_1FA00D50
	nop
	j	fp
	nop
	bal	func_1FA00D50
	move	v0, zero
	j	fp
	nop
	mtc0	zero, $12
	sw	zero, 0x104(gp)
	sb	zero, 0x130(gp)
	sb	zero, 0x132(gp)
	bal	func_1FA00D50
	move	v0, zero
	j	fp
	nop
	addiu	v0, gp, 0x7C
	bal	func_1FA01234
	addiu	a0, gp, 0x10
	sw	v0, 0x0(a0)
	bal	func_1FA00E14
	ori	a1, zero, 0x4
	bal	func_1FA00D50
	nop
	j	fp
	nop
	sb	zero, 0x132(gp)
	sb	zero, 0x130(gp)
	bal	func_1FA00D50
	move	v0, zero
	j	fp
	nop
	li	v1, -0x1
	sb	v1, 0x132(gp)
	bal	func_1FA00D50
	move	v0, zero
	j	fp
	nop
	lw	v0, 0x138(gp)
	bal	func_1FA01234
	nop
	move	a1, v0
	lw	v0, 0x13C(gp)
	bal	func_1FA01234
	nop
	move	a0, v0
	bal	func_1FA0102C
	nop
	bal	func_1FA00D50
	nop
	j	fp
	nop
	lw	v0, 0x138(gp)
	bal	func_1FA01234
	nop
	move	a1, v0
	lw	v0, 0x13C(gp)
	bal	func_1FA01234
	nop
	move	a0, v0
	bal	func_1FA00E14
	nop
	bal	func_1FA00D50
	nop
	j	fp
	nop
	lw	v0, 0x138(gp)
	bal	func_1FA01234
	nop
	move	a1, v0
	sw	v0, 0x288(gp)
	addiu	a0, gp, 0x28C
	bal	func_1FA0102C
	nop
	bnez	v0, L1FA01428
	nop
	addiu	a2, gp, 0x28C
	lw	a3, 0x288(gp)
	nop
	srl	a3, a3, 3
	beqz	a3, L1FA01424
	nop
L1FA013E8:
	lw	v0, 0x0(a2)
	bal	func_1FA01234
	nop
	move	a1, v0
	lw	v0, 0x4(a2)
	bal	func_1FA01234
	nop
	move	a0, v0
	bal	func_1FA00E14
	nop
	bnez	v0, L1FA01428
	addiu	a2, a2, 0x8
	addiu	a3, a3, -0x1
	bnez	a3, L1FA013E8
	nop
L1FA01424:
	move	v0, zero
L1FA01428:
	bal	func_1FA00D50
	nop
	j	fp
	nop
	lw	v0, 0x138(gp)
	bal	func_1FA01234
	nop
	move	a1, v0
	sw	v0, 0x288(gp)
	addiu	a0, gp, 0x28C
	bal	func_1FA0102C
	nop
	bnez	v0, L1FA014B8
	nop
	addiu	a2, gp, 0x28C
	lw	a3, 0x288(gp)
	nop
	srl	a3, a3, 3
	beqz	a3, L1FA014B4
	nop
L1FA01478:
	lw	v0, 0x0(a2)
	bal	func_1FA01234
	nop
	move	a1, v0
	lw	v0, 0x4(a2)
	bal	func_1FA01234
	nop
	move	a0, v0
	bal	func_1FA0102C
	nop
	bnez	v0, L1FA014B8
	addiu	a2, a2, 0x8
	addiu	a3, a3, -0x1
	bnez	a3, L1FA01478
	nop
L1FA014B4:
	move	v0, zero
L1FA014B8:
	bal	func_1FA00D50
	nop
	j	fp
	nop
	.end	func_1FA01294

	.ent	func_1FA014C8
	.globl	func_1FA014C8
func_1FA014C8:
	move	$at, ra
	bal	func_1FA014D4
	addi	a2, ra, 0x1C
	.globl	func_1FA014D4
func_1FA014D4:
	.word	0x0020F821
	.word	0x304300FF
	.word	0x00031942
	.word	0x00C33021
	.word	0x90C30000
	.word	0x03E00008
	.word	0x00000000
	.word	0x06060A06
	.word	0x0A060C06
	.end	func_1FA014C8

	.ent	func_1FA014F8
	.globl	func_1FA014F8
func_1FA014F8:
	bnez	v1, L1FA01544
	nop
	move	$at, ra
	bal	func_1FA0150C
	addi	v1, ra, 0x50
	.globl	func_1FA0150C
func_1FA0150C:
	.word	0x0020F821
	.word	0x00602021
	.word	0x304200FF
	.word	0x8C850000
	.word	0x24840004
	.word	0x8C810000
	.word	0x24840008
	.word	0x10220008
	.word	0x00000000
	.word	0x24A5FFFF
	.word	0x14A0FFFA
	.word	0x00000000
	.word	0x03E00008
	.word	0x34020040
L1FA01544:
	.word	0x03E00008
	.word	0x34020041
	.word	0x8C81FFFC
	.word	0x00001021
	.word	0x03E00008
	.word	0x00611821
	.word	0x0000001D
	.word	0x00000000
	.word	0xFFFFFD2C
	.word	0x00000001
	.word	0xFFFFFD54
	.word	0x00000002
	.word	0xFFFFFD64
	.word	0x00000004
	.word	0xFFFFFD84
	.word	0x00000005
	.word	0xFFFFFE4C
	.word	0x00000006
	.word	0xFFFFFEDC
	.word	0x00000007
	.word	0xFFFFFE4C
	.word	0x00000008
	.word	0xFFFFFEDC
	.word	0x0000000C
	.word	0xFFFFFDAC
	.word	0x0000000D
	.word	0xFFFFFDC4
	.word	0x00000020
	.word	0xFFFFFDDC
	.word	0x00000021
	.word	0xFFFFFE14
	.word	0x00000022
	.word	0xFFFFFDDC
	.word	0x00000023
	.word	0xFFFFFE14
	.end	func_1FA014F8

	.ent	func_1FA015D0
	.globl	func_1FA015D0
func_1FA015D0:
	move	s7, ra
	sw	a0, 0x1CC(gp)
	li	v0, -0x1
	sw	v0, 0x1D0(gp)
	lbu	v1, 0x2032(k1)
	nop
	ori	v1, v1, 0x10
	sb	v1, 0x2032(k1)
L1FA015F0:
	lbu	v1, 0x2030(k1)
	nop
	andi	v1, v1, 0x1
	bnez	v1, L1FA016FC
	nop
	lbu	v0, 0x2000(k1)
	nop
	andi	v0, v0, 0x10
	beqz	v0, L1FA015F0
	nop
	lbu	v0, 0x2002(k1)
	ori	v1, zero, 0x2
	bne	v0, v1, L1FA015F0
	nop
	ori	v1, zero, 0x20
	sb	v1, 0x2030(k1)
	li	v1, -0x1
	sb	v1, 0x148(gp)
L1FA01638:
	lbu	$at, 0x2030(k1)
	nop
	andi	$at, $at, 0x1
	bnez	$at, L1FA016FC
	nop
	lbu	$at, 0x2000(k1)
	nop
	andi	$at, $at, 0x4
	beqz	$at, L1FA01638
	nop
	lw	a0, 0x1CC(gp)
	nop
	lbu	v0, 0x0(a0)
	bal	func_1FA014C8
	nop
	srl	v1, v1, 1
L1FA01678:
	lhu	v0, 0x0(a0)
	addiu	v1, v1, -0x1
	sh	v0, 0x2004(k1)
	bnez	v1, L1FA01678
	addiu	a0, a0, 0x2
	bal	func_1FA00B3C
	nop
	bnez	$at, L1FA016FC
	nop
	andi	v1, v0, 0xF8
	bnez	v1, L1FA016E4
	nop
	andi	v0, v0, 0x7
	move	$at, ra
	bal	func_1FA016B8
	addi	v1, ra, 0x54
	.globl	func_1FA016B8
func_1FA016B8:
	.word	0x0020F821
	.word	0x00021080
	.word	0x00431021
	.word	0x8C420000
	.word	0x00000000
	.word	0x00621821
	.word	0x0060F009
	.word	0x00000000
	.word	0x1040FFEC
	.word	0x00000000
	.word	0xAF8201D0
L1FA016E4:
	.word	0x0411FD02
	.word	0x00000000
	.word	0xA3800148
	.word	0x8F8201D0
	.word	0x02E00008
	.word	0x00000000
L1FA016FC:
	.word	0x34020010
	.word	0xAF8201D0
	.word	0x02E00008
	.word	0x00000000
	.word	0x00000038
	.word	0x00000050
	.word	0x00000020
	.word	0x000000D0
	.word	0x000000A0
	.word	0x00000028
	.word	0x000000A8
	.word	0x000000BC
	.word	0x03C00008
	.word	0x2402FFFC
	.word	0xA3800148
	.word	0x8F8201D0
	.word	0x02E00008
	.word	0x00000000
	.word	0x8F8401D4
	.word	0x8F8501D8
	.word	0x0411FDCB
	.word	0x00000000
	.word	0x03C00008
	.word	0x00000000
	.word	0x8F8501E0
	.word	0x00000000
	.word	0x10A00006
	.word	0x00000000
	.word	0x8F8401DC
	.word	0x0411FE53
	.word	0x00000000
	.word	0x1440000A
	.word	0x00000000
	.word	0x938201F0
	.word	0x00000000
	.word	0x10400006
	.word	0x00000000
	.word	0xAF8001E4
	.word	0x278401E6
	.word	0x34050002
	.word	0x0411FE48
	.word	0x00000000
	.word	0x03C00008
	.word	0x00000000
	.word	0x03C00008
	.word	0x2402FFFD
	.word	0x00001021
	.word	0x0411FD0F
	.word	0x00000000
	.word	0x03C00008
	.word	0x00201021
	.word	0x0411FCFC
	.word	0x00000000
	.word	0xA38201EE
	.word	0x03C00008
	.word	0x00201021
	.word	0x0411FCF7
	.word	0x00000000
	.word	0x304200FF
	.word	0xAF8201D0
	.word	0x03C00008
	.word	0x00201021
L1FA017F4:
	.word	0x2442FF00
	.word	0x2441FFF8
	.word	0x0421FADF
	.word	0x34010009
	.word	0xAF42014C
	.word	0x8F41001C
	.word	0x8F420020
	.word	0xAF5F01C8
	.word	0x0411FC78
	.word	0x00000000
	.word	0x0340E021
	.word	0x83820142
	.word	0x00000000
	.word	0x24420001
	.word	0xA3820142
	.word	0x34010001
	.word	0x1422002B
	.word	0x00000000
	.word	0x8F830158
	.word	0x8F84015C
	.word	0x8F850160
	.word	0x3C1BBF80
	.word	0xA3800148
	.word	0xA38001F0
	.word	0xAF8001E4
	.word	0x8F82014C
	.word	0x04110001
	.word	0x23E3EEA0
	.end	func_1FA015D0

	.ent	func_1FA01864
	.globl	func_1FA01864
func_1FA01864:
	sll	v0, v0, 2
	addu	v0, v0, v1
	lw	v0, 0x0(v0)
	nop
	addu	v1, v1, v0
	jal	t8, v1
	nop
	ori	$at, zero, 0x10
	bne	$at, v0, L1FA01900
	nop
	lbu	$at, 0x142(gp)
	nop
	addiu	$at, $at, -0x1
	sb	$at, 0x142(gp)
	li	$at, -0x1
	sb	$at, 0x132(gp)
	bal	func_1FA00A74
	nop
	lw	ra, 0x1C8(k0)
	bgez	zero, L1FA00440
	nop
	lbu	$at, 0x142(gp)
	nop
	addiu	$at, $at, -0x1
	sb	$at, 0x142(gp)
	li	$at, -0x1
	sb	$at, 0x132(gp)
	bal	func_1FA00A74
	nop
	lw	ra, 0x1C8(k0)
	bgez	zero, L1FA004AC
	nop
	ori	v0, zero, 0x10
	lbu	$at, 0x142(gp)
	nop
	addiu	$at, $at, -0x1
	sb	$at, 0x142(gp)
	bgez	zero, L1FA01910
	nop
L1FA01900:
	lbu	$at, 0x142(gp)
	nop
	addiu	$at, $at, -0x1
	sb	$at, 0x142(gp)
L1FA01910:
	bal	func_1FA00A74
	nop
	lw	ra, 0x1C8(k0)
	lw	k0, 0x14(k0)
	nop
	addiu	k0, k0, 0x4
	j	k0
	rfe
	lui	v1, (0xFFFE0130 >> 16)
	ori	v1, v1, (0xFFFE0130 & 0xFFFF)
	lw	a1, 0x0(v1)
	li	$at, -0x484
	and	$at, $at, a1
	ori	$at, $at, 0x804
	sw	$at, 0x0(v1)
	mfc0	a0, $12
	lui	$at, (0x10000 >> 16)
	or	$at, $at, a0
	mtc0	$at, $12
	nop
	nop
	ori	$at, zero, 0x0
	ori	v0, zero, 0xF80
L1FA0196C:
	sw	zero, 0x0($at)
	sw	zero, 0x10($at)
	sw	zero, 0x20($at)
	sw	zero, 0x30($at)
	sw	zero, 0x40($at)
	sw	zero, 0x50($at)
	sw	zero, 0x60($at)
	sw	zero, 0x70($at)
	bne	$at, v0, L1FA0196C
	addiu	$at, $at, 0x80
	lui	$at, (0xFFFEFFFF >> 16)
	ori	$at, $at, (0xFFFEFFFF & 0xFFFF)
	and	$at, $at, a0
	mtc0	a0, $12
	nop
	nop
	sw	a1, 0x0(v1)
	nop
	nop
	nop
	nop
	j	ra
	nop
	.end	func_1FA01864

	.ent	func_1FA019C8
	.globl	func_1FA019C8
func_1FA019C8:
	sw	$at, 0x80(k0)
	sw	v0, 0x84(k0)
	sw	v1, 0x88(k0)
	sw	a0, 0x8C(k0)
	sw	a1, 0x90(k0)
	sw	a2, 0x94(k0)
	sw	a3, 0x98(k0)
	sw	t0, 0x9C(k0)
	sw	t1, 0xA0(k0)
	sw	t2, 0xA4(k0)
	sw	t3, 0xA8(k0)
	sw	t4, 0xAC(k0)
	sw	t5, 0xB0(k0)
	sw	t6, 0xB4(k0)
	sw	t7, 0xB8(k0)
	sw	s0, 0xBC(k0)
	sw	s1, 0xC0(k0)
	sw	s2, 0xC4(k0)
	sw	s3, 0xC8(k0)
	sw	s4, 0xCC(k0)
	sw	s5, 0xD0(k0)
	sw	s6, 0xD4(k0)
	sw	s7, 0xD8(k0)
	sw	t8, 0xDC(k0)
	sw	t9, 0xE0(k0)
	sw	k1, 0xE8(k0)
	sw	gp, 0xEC(k0)
	sw	sp, 0xF0(k0)
	sw	fp, 0xF4(k0)
	mflo	$at
	nop
	sw	$at, 0xFC(k0)
	mfhi	$at
	nop
	sw	$at, 0x100(k0)
	mfc0	$at, $12
	nop
	sw	$at, 0x104(k0)
	lw	$at, 0x14(k0)
	nop
	sw	$at, 0x10C(k0)
	mfc0	$at, $15
	nop
	sw	$at, 0x110(k0)
	mfc0	$at, $13
	nop
	sw	$at, 0x108(k0)
	mfc0	$at, $3
	nop
	sw	$at, 0x114(k0)
	mfc0	$at, $5
	nop
	sw	$at, 0x118(k0)
	mfc0	$at, $6
	nop
	sw	$at, 0x11C(k0)
	mfc0	$at, $7
	nop
	sw	$at, 0x120(k0)
	mfc0	$at, $8
	nop
	sw	$at, 0x124(k0)
	mfc0	$at, $9
	nop
	sw	$at, 0x128(k0)
	mfc0	$at, $11
	nop
	sw	$at, 0x12C(k0)
	j	ra
	nop
	.end	func_1FA019C8

	.ent	func_1FA01AE0
	.globl	func_1FA01AE0
func_1FA01AE0:
	lb	v0, 0x132(gp)
	nop
	bnez	v0, L1FA01AF8
	nop
	j	ra
	nop
L1FA01AF8:
	lw	$at, 0x104(gp)
	li	v0, -0x4
	and	$at, $at, v0
	mtc0	$at, $12
	bal	func_1FA01B10
	addi	v0, ra, -0x1E0
	.globl	func_1FA01B10
func_1FA01B10:
	.word	0x3C01A000
	.word	0x00411025
	.word	0x0040F809
	.word	0x00000000
	.word	0x8F810100
	.word	0x00000000
	.word	0x00200011
	.word	0x8F8100FC
	.word	0x00000000
	.word	0x00200013
	.word	0x0380D021
	.word	0x8F420084
	.word	0x8F430088
	.word	0x8F44008C
	.word	0x8F450090
	.word	0x8F460094
	.word	0x8F470098
	.word	0x8F48009C
	.word	0x8F4900A0
	.word	0x8F4A00A4
	.word	0x8F4B00A8
	.word	0x8F4C00AC
	.word	0x8F4D00B0
	.word	0x8F4E00B4
	.word	0x8F4F00B8
	.word	0x8F5000BC
	.word	0x8F5100C0
	.word	0x8F5200C4
	.word	0x8F5300C8
	.word	0x8F5400CC
	.word	0x8F5500D0
	.word	0x8F5600D4
	.word	0x8F5700D8
	.word	0x8F5800DC
	.word	0x8F5900E0
	.word	0x8F5B00E8
	.word	0x8F5C00EC
	.word	0x8F5D00F0
	.word	0x8F5E00F4
	.word	0x8F5F00F8
	.word	0x34010001
	.word	0xA3410130
	.word	0x8F410114
	.word	0x00000000
	.word	0x40811800
	.word	0x8F410118
	.word	0x00000000
	.word	0x40812800
	.word	0x8F410128
	.word	0x00000000
	.word	0x40814800
	.word	0x8F41012C
	.word	0x00000000
	.word	0x40815800
	.word	0x8F410120
	.word	0x00000000
	.word	0x40813800
	.word	0x8F410080
	.word	0xA3400142
	.word	0x8F5A010C
	.word	0x00000000
	.word	0x03400008
	.word	0x42000010
	.word	0x30303352
	.word	0x20202030
	.word	0x20202020
	.word	0x594E4F53
	.word	0x5853505F
	.word	0x30302E34
	.end	func_1FA01AE0

