/*
 * kernel/entry: Kernel entry and exception handling: kernel variable setup, the A/B/C table dispatchers, the exception handler and its helpers.
 * Functions: SysInitKernelVariables, AdjustA0Table, clear_kernel_bss, table_dispatch, k_get_sr, k_set_sr, k_syscall0, GetC0Table, GetB0Table, ExceptionHandler, k_get_cause_epc, InstallExceptionHandlers, exception_vector, HookEntryInt, ResetEntryInt, ReturnFromException
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

	.ent	SysInitKernelVariables
	.globl	SysInitKernelVariables
SysInitKernelVariables:
	la	t0, clear_kernel_bss
	j	t0
	nop
	la	t0, table_dispatch
	j	t0
	nop
	la	t0, D_000005E0
	j	t0
	nop
	la	t0, D_00000600
	j	t0
	nop
	.end	SysInitKernelVariables

	.ent	AdjustA0Table
	.set	reorder
	.set	at
	.globl	AdjustA0Table
AdjustA0Table:
	la	a1, D_0000093C
	li	a2, 0x200
	la	a0, D_00000964
L00000554:
	lw	v0, 0x0(a1)
	addi	a1, a1, 0x4
	addi	a2, a2, 0x4
	sw	v0, -0x4(a2)
	bne	a1, a0, L00000554
	la	a1, D_00000964
	li	a2, 0x2EC
	la	a0, D_00000974
L0000057C:
	lw	v0, 0x0(a1)
	addi	a1, a1, 0x4
	addi	a2, a2, 0x4
	sw	v0, -0x4(a2)
	bne	a1, a0, L0000057C
	j	ra
	.set	noat
	.set	noreorder
	.end	AdjustA0Table

	.ent	clear_kernel_bss
	.globl	clear_kernel_bss
clear_kernel_bss:
	la	v0, kmem_top
	la	v1, D_8920
L000005A8:
	sw	zero, 0x0(v0)
	addi	v0, v0, 0x4
	sltu	$at, v0, v1
	bnez	$at, L000005A8
	nop
	j	ra
	nop
	.end	clear_kernel_bss

	.ent	table_dispatch
	.globl	table_dispatch
table_dispatch:
	li	t0, 0x200
	sll	t1, t1, 2
	add	t0, t0, t1
	lw	t0, 0x0(t0)
	nop
	j	t0
	nop
	.globl	D_000005E0
D_000005E0:
	la	t0, D_00000874
	sll	t1, t1, 2
	add	t0, t0, t1
	lw	t0, 0x0(t0)
	nop
	j	t0
	nop
	.globl	D_00000600
D_00000600:
	la	t0, D_00000674
	sll	t1, t1, 2
	add	t0, t0, t1
	lw	t0, 0x0(t0)
	nop
	j	t0
	nop
	mfc0	v0, $13
	nop
	j	ra
	nop
	.end	table_dispatch

	.ent	k_get_sr
	.globl	k_get_sr
k_get_sr:
	mfc0	v0, $12
	nop
	j	ra
	nop
	.end	k_get_sr

	.ent	k_set_sr
	.globl	k_set_sr
k_set_sr:
	mtc0	a0, $12
	nop
	j	ra
	nop
	.end	k_set_sr

	.ent	k_syscall0
	.globl	k_syscall0
k_syscall0:
	syscall
	j	ra
	nop
	.end	k_syscall0

	.ent	GetC0Table
	.globl	GetC0Table
GetC0Table:
	.word	0x3C020000		/* lui v0, %hi(D_00000674); split pair */
	j	ra
	.word	0x24420674		/* addiu v0, v0, %lo(D_00000674); split pair */
	.end	GetC0Table

	.ent	GetB0Table
	.globl	GetB0Table
GetB0Table:
	.word	0x3C020000		/* lui v0, %hi(D_00000874); split pair */
	j	ra
	.word	0x24420874		/* addiu v0, v0, %lo(D_00000874); split pair */
	.globl	D_00000674
D_00000674:
	.word	EnqueueTimerAndVblankIrqs
	.word	EnqueueSyscallHandler
	.word	SysEnqIntRP
	.word	SysDeqIntRP
	.word	get_free_EvCB_slot
	.word	get_free_TCB_slot
	.word	ExceptionHandler
	.word	InstallExceptionHandlers
	.word	SysInitMemory
	.word	SysInitKernelVariables
	.word	ChangeClearRCnt
	.word	C_0B
	.word	InitDefInt
	.word	SetIrqAutoAck
	.word	io_nop
	.word	io_nop
	.word	io_nop
	.word	io_nop
	.word	InstallDevices
	.word	FlushStdInOutPut
	.word	io_nop
	.word	_cdevinput
	.word	_cdevscan
	.word	_circgetc
	.word	_circputc
	.word	_ioabort
	.word	set_card_find_mode
	.word	KernelRedirect
	.word	AdjustA0Table
	.word	get_card_find_mode
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.globl	D_00000874
D_00000874:
	.word	alloc_kernel_memory
	.word	free_kernel_memory
	.word	init_timer
	.word	get_timer
	.word	enable_timer_irq
	.word	disable_timer_irq
	.word	restart_timer
	.word	DeliverEvent
	.word	OpenEvent
	.word	CloseEvent
	.word	WaitEvent
	.word	TestEvent
	.word	EnableEvent
	.word	DisableEvent
	.word	OpenTh
	.word	CloseTh
	.word	ChangeTh
	.word	0x00000000
	.word	InitPAD2
	.word	StartPAD2
	.word	StopPAD2
	.word	PAD_init2
	.word	PAD_dr
	.word	ReturnFromException
	.word	ResetEntryInt
	.word	HookEntryInt
	.word	0x00006BB0
	.word	0x00006BC0
	.word	0x00006BD0
	.word	0x00006BE0
	.word	0x00006BF0
	.word	0x00006C00
	.word	UnDeliverEvent
	.word	0x00006C10
	.word	0x00006C20
	.word	0x00006C30
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00006C40
	.word	0x00006C50
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.globl	D_0000093C
D_0000093C:
	.word	open
	.word	lseek
	.word	read
	.word	write
	.word	close
	.word	ioctl
	.word	exit
	.word	isatty
	.word	getc
	.word	putc
	.globl	D_00000964
D_00000964:
	.word	getchar
	.word	putchar
	.word	gets
	.word	puts
	.globl	D_00000974
D_00000974:
	.word	cd
	.word	format
	.word	firstfile2
	.word	nextfile
	.word	rename
	.word	erase
	.word	undelete
	.word	AddDrv
	.word	DelDrv
	.word	PrintInstalledDevices
	.word	InitCARD2
	.word	StartCARD2
	.word	StopCARD2
	.word	_card_info_subfunc
	.word	_card_write
	.word	_card_read
	.word	_new_card
	.word	Krom2RawAdd
	.word	B_52
	.word	Krom2Offset
	.word	_get_errno
	.word	_get_error
	.word	GetC0Table
	.word	GetB0Table
	.word	_card_chan
	.word	testdevice
	.word	0x00006A60
	.word	ChangeClearPAD
	.word	_card_status
	.word	_card_wait
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.end	GetB0Table

	.ent	ExceptionHandler
	.globl	ExceptionHandler
ExceptionHandler:
	nop
	nop
	nop
	nop
	li	k0, 0x100
	lw	k0, 0x8(k0)
	nop
	lw	k0, 0x0(k0)
	nop
	addi	k0, k0, 0x8
	sw	$at, 0x4(k0)
	sw	v0, 0x8(k0)
	sw	v1, 0xC(k0)
	sw	ra, 0x7C(k0)
	jal	k_get_cause_epc
	nop
	andi	v0, v0, 0x3C
	bnez	v0, L00000CEC
	nop
	lw	v0, 0x0(v1)
	nop
	srl	v0, v0, 24
	andi	v0, v0, 0xFE
	li	$at, 0x4A
	bne	v0, $at, L00000CEC
	nop
	addi	v1, v1, 0x4
L00000CEC:
	sw	v1, 0x80(k0)
	.globl	D_00000CF0
D_00000CF0:
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	sw	a0, 0x10(k0)
	sw	a1, 0x14(k0)
	sw	a2, 0x18(k0)
	sw	a3, 0x1C(k0)
	mfc0	a0, $12
	nop
	sw	a0, 0x8C(k0)
	mfc0	a1, $13
	nop
	sw	a1, 0x90(k0)
	sw	k1, 0x6C(k0)
	sw	s0, 0x40(k0)
	sw	s1, 0x44(k0)
	sw	s2, 0x48(k0)
	sw	s3, 0x4C(k0)
	sw	s4, 0x50(k0)
	sw	s5, 0x54(k0)
	sw	s6, 0x58(k0)
	sw	s7, 0x5C(k0)
	sw	t0, 0x20(k0)
	sw	t1, 0x24(k0)
	sw	t2, 0x28(k0)
	sw	t3, 0x2C(k0)
	sw	t4, 0x30(k0)
	sw	t5, 0x34(k0)
	sw	t6, 0x38(k0)
	sw	t7, 0x3C(k0)
	sw	t8, 0x60(k0)
	sw	t9, 0x64(k0)
	sw	gp, 0x70(k0)
	sw	sp, 0x74(k0)
	sw	fp, 0x78(k0)
	mfhi	a0
	nop
	sw	a0, 0x84(k0)
	mflo	a0
	nop
	sw	a0, 0x88(k0)
	.word	0x3C1D0000		/* lui sp, %hi(D_00006CF0); split pair */
	li	s3, 0x100
	.word	0x8FBD6CF0		/* lw sp, %lo(D_00006CF0)(sp); split pair */
	lw	s3, 0x0(s3)
	lui	gp, (0x10000 >> 16)
	addiu	gp, gp, -0xBB0
	move	fp, sp
	addi	s4, s3, 0x20
L00000DE8:
	lw	s6, 0x0(s3)
	nop
	beqz	s6, L00000E38
	nop
L00000DF8:
	lw	s1, 0x8(s6)
	lw	s0, 0x4(s6)
	beqz	s1, L00000E28
	nop
	jal	s1
	nop
	beqz	v0, L00000E28
	nop
	beqz	s0, L00000E28
	move	a0, v0
	jal	s0
	nop
L00000E28:
	lw	s6, 0x0(s6)
	nop
	bnez	s6, L00000DF8
	nop
L00000E38:
	addi	s3, s3, 0x8
	bne	s4, s3, L00000DE8
	nop
	li	k0, 0x100
	lw	k0, 0x8(k0)
	.word	0x3C040000		/* lui a0, %hi(entry_int_hook); split pair */
	lw	k0, 0x0(k0)
	.word	0x248475D0		/* addiu a0, a0, %lo(entry_int_hook); split pair */
	lw	a0, 0x0(a0)
	li	a1, 0x1
	addi	k0, k0, 0x8
	lw	ra, 0x0(a0)
	lw	gp, 0x2C(a0)
	lw	sp, 0x4(a0)
	lw	fp, 0x8(a0)
	lw	s0, 0xC(a0)
	lw	s1, 0x10(a0)
	lw	s2, 0x14(a0)
	lw	s3, 0x18(a0)
	lw	s4, 0x1C(a0)
	lw	s5, 0x20(a0)
	lw	s6, 0x24(a0)
	lw	s7, 0x28(a0)
	move	v0, a1
	j	ra
	nop
	.end	ExceptionHandler

	.ent	k_get_cause_epc
	.globl	k_get_cause_epc
k_get_cause_epc:
	mfc0	v0, $13
	mfc0	v1, $14
	j	ra
	nop
	.end	k_get_cause_epc

	.ent	InstallExceptionHandlers
	.globl	InstallExceptionHandlers
InstallExceptionHandlers:
	lui	v0, (0x80000080 >> 16)
	.word	0x3C1A0000		/* lui k0, %hi(exception_vector); split pair */
	.word	0x3C1B0000		/* lui k1, %hi(D_00000F1C); split pair */
	ori	v0, v0, (0x80000080 & 0xFFFF)
	.word	0x275A0F0C		/* addiu k0, k0, %lo(exception_vector); split pair */
	.word	0x277B0F1C		/* addiu k1, k1, %lo(D_00000F1C); split pair */
L00000EC8:
	lw	v1, 0x0(k0)
	addiu	k0, k0, 0x4
	addiu	v0, v0, 0x4
	bne	k0, k1, L00000EC8
	sw	v1, -0x4(v0)
	.word	0x3C1A0000		/* lui k0, %hi(exception_vector); split pair */
	.word	0x3C1B0000		/* lui k1, %hi(D_00000F1C); split pair */
	.word	0x3C028000		/* lui v0, %hi(D_80000004); split pair */
	.word	0x275A0F0C		/* addiu k0, k0, %lo(exception_vector); split pair */
	.word	0x277B0F1C		/* addiu k1, k1, %lo(D_00000F1C); split pair */
L00000EF0:
	lw	v1, 0x0(k0)
	addiu	k0, k0, 0x4
	.word	0x24420004		/* addiu v0, v0, %lo(D_80000004); split pair */
	bne	k0, k1, L00000EF0
	sw	v1, -0x4(v0)
	j	A_FlushCache
	nop
	.end	InstallExceptionHandlers

	.ent	exception_vector
	.globl	exception_vector
exception_vector:
	la	k0, ExceptionHandler
	j	k0
	nop
	.globl	D_00000F1C
D_00000F1C:
	nop
	.end	exception_vector

	.ent	HookEntryInt
	.globl	HookEntryInt
HookEntryInt:
	.word	0x3C010000		/* lui $at, %hi(entry_int_hook); split pair */
	j	ra
	.word	0xAC2475D0		/* sw a0, %lo(entry_int_hook)($at); split pair */
	.end	HookEntryInt

	.ent	ResetEntryInt
	.set	reorder
	.set	at
	.globl	ResetEntryInt
ResetEntryInt:
	la	v0, D_00006CF4
	sw	v0, entry_int_hook
	j	ra
	.set	noat
	.set	noreorder
	.end	ResetEntryInt

	.ent	ReturnFromException
	.globl	ReturnFromException
ReturnFromException:
	li	k0, 0x100
	lw	k0, 0x8(k0)
	nop
	lw	k0, 0x0(k0)
	nop
	addi	a0, k0, 0x8
	lw	v0, 0x88(a0)
	nop
	mtlo	v0
	nop
	lw	v0, 0x84(a0)
	nop
	mthi	v0
	nop
	lw	v0, 0x8C(a0)
	nop
	mtc0	v0, $12
	nop
	lw	v0, 0x8(a0)
	lw	v1, 0xC(a0)
	lw	a1, 0x14(a0)
	lw	a2, 0x18(a0)
	lw	a3, 0x1C(a0)
	lw	t0, 0x20(a0)
	lw	t1, 0x24(a0)
	lw	t2, 0x28(a0)
	lw	t3, 0x2C(a0)
	lw	t4, 0x30(a0)
	lw	t5, 0x34(a0)
	lw	t6, 0x38(a0)
	lw	t7, 0x3C(a0)
	lw	s0, 0x40(a0)
	lw	s1, 0x44(a0)
	lw	s2, 0x48(a0)
	lw	s3, 0x4C(a0)
	lw	s4, 0x50(a0)
	lw	s5, 0x54(a0)
	lw	s6, 0x58(a0)
	lw	s7, 0x5C(a0)
	lw	t8, 0x60(a0)
	lw	t9, 0x64(a0)
	lw	k1, 0x6C(a0)
	lw	gp, 0x70(a0)
	lw	sp, 0x74(a0)
	lw	fp, 0x78(a0)
	lw	ra, 0x7C(a0)
	nop
	lw	$at, 0x4(a0)
	lw	k0, 0x80(a0)
	nop
	lw	a0, 0x10(a0)
	nop
	j	k0
	rfe
	lw	v0, D_00006CF0
	j	ra
	nop
	nop
	nop
	.end	ReturnFromException

