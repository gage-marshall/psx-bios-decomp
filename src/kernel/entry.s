/*
 * kernel/entry: exception handling and the A/B/C BIOS call dispatch.
 *
 * This is the start of the kernel image that copy_kernel (rom/boot.s) copies
 * from ROM to RAM at 0x500.  It contains:
 *   * four trampolines at 0x500..0x53F (SysInitKernelVariables): clear the
 *     kernel bss, and the A0/B0/C0 dispatchers that init_a0_b0_c0_vectors
 *     copies to the CPU-visible vectors 0xA0, 0xB0 and 0xC0.
 *   * table_dispatch: the dispatchers.  The BIOS API is called as
 *         li t2, 0xA0|0xB0|0xC0;  jr t2;  li t1, function_number
 *     A() functions live in a table in RAM (0x200, copied from ROM by
 *     copy_a_table), B() functions in the table at 0x874 and C() functions
 *     in the table at 0x674 (both built into the kernel image, below).
 *   * ExceptionHandler: saves the interrupted thread in its TCB (thread
 *     control block), runs the queued interrupt handlers (kernel/event.c),
 *     and ReturnFromException restores a TCB and executes rfe.
 *   * Install/hook helpers for the exception vector and entry_int_hook.
 * Fixed kernel pointers at RAM 0x100: ExCB table, PCB table, TCB table (each
 * pointer followed by its size).  cop0: SR = $12, Cause = $13, EPC = $14.
 */
#include "regdef.h"
#include "version.h"

/*
 * Per-BIOS values. Split %hi/%lo pairs are spelled out as words (the assembler has no %lo), so
 * their low halves are this BIOS's addresses; KERNEL_GP_LO is the low half of the kernel gp.
 */
#ifdef BIOS_DTLH2000
#define LW_SP_EXC_STACK_TOP		0x8FBD5460	/* lw sp, %lo(exc_stack_top)(sp) */
#define ADDIU_A0_ENTRY_INT_HOOK		0x24845CB0	/* addiu a0, a0, %lo(entry_int_hook) */
#define SW_A0_ENTRY_INT_HOOK		0xAC245CB0	/* sw a0, %lo(entry_int_hook)($at) */
#define ADDIU_K0_EXCEPTION_VECTOR	0x275A0A7C	/* addiu k0, k0, %lo(exception_vector) */
#define ADDIU_K1_EXCEPTION_VECTOR_END	0x277B0A8C	/* addiu k1, k1, %lo(exception_vector_end) */
#define KERNEL_GP_LO			-0x2440		/* kernel gp = 0xDBC0 */
#elif defined(ROM_V1)
#define LW_SP_EXC_STACK_TOP		0x8FBD6C80
#define ADDIU_A0_ENTRY_INT_HOOK		0x248475C0
#define SW_A0_ENTRY_INT_HOOK		0xAC2475C0
#define ADDIU_K0_EXCEPTION_VECTOR	0x275A0ECC
#define ADDIU_K1_EXCEPTION_VECTOR_END	0x277B0EDC
#define KERNEL_GP_LO			-0xBC0		/* kernel gp = 0xF440 */
#else
#define LW_SP_EXC_STACK_TOP		0x8FBD6CF0
#define ADDIU_A0_ENTRY_INT_HOOK		0x248475D0
#define SW_A0_ENTRY_INT_HOOK		0xAC2475D0
#define ADDIU_K0_EXCEPTION_VECTOR	0x275A0F0C
#define ADDIU_K1_EXCEPTION_VECTOR_END	0x277B0F1C
#define KERNEL_GP_LO			-0xBB0		/* kernel gp = 0xF450 */
#endif

	.set	noreorder
	.set	noat
	.text

/*
 * SysInitKernelVariables (C(09h)) and the trampolines that follow it.  This
 * symbol is the first word of the kernel image, at 0x500.  It is really four
 * 16-byte trampolines (`la t0, X; j t0; nop` = 4 instructions each):
 *   0x500  -> clear_kernel_bss         (entered by copy_kernel, returns to caller)
 *   0x510  -> table_dispatch           (copied to the A0 vector at 0xA0)
 *   0x520  -> b_table_dispatch               (copied to the B0 vector at 0xB0)
 *   0x530  -> c_table_dispatch               (copied to the C0 vector at 0xC0)
 * init_a0_b0_c0_vectors (rom/vectors.s) copies the last three to 0xA0/0xB0/0xC0.
 */
	.ent	SysInitKernelVariables
	.globl	SysInitKernelVariables
SysInitKernelVariables:
	la	t0, clear_kernel_bss		/* trampoline 0 (0x500) */
	j	t0
	nop
	la	t0, table_dispatch		/* trampoline 1 (0x510): A0 vector */
	j	t0
	nop
	la	t0, b_table_dispatch		/* trampoline 2 (0x520): B0 vector */
	j	t0
	nop
	la	t0, c_table_dispatch		/* trampoline 3 (0x530): C0 vector */
	j	t0
	nop
	.end	SysInitKernelVariables

/*
 * AdjustA0Table (C(1Ch)): called from boot_system after copy_a_table.  Copies the
 * file-I/O functions from the B table's entries B(32h)..B(3Bh) (b0_io_funcs: open,
 * lseek, read, write, close, ioctl, exit, isatty, getc, putc) to A table slots
 * A(00h)..A(09h) (RAM 0x200..0x227), and B(3Ch)..B(3Fh) (getchar, putchar, gets,
 * puts) to A(3Bh)..A(3Eh) (RAM 0x2EC..0x2FB).  So the same kernel function is
 * reachable as A(00h) and B(32h) etc.  Clobbers a0-a2, v0.
 */
	.ent	AdjustA0Table
	.set	reorder
	.set	at
	.globl	AdjustA0Table
AdjustA0Table:
	la	a1, b0_io_funcs
	li	a2, 0x200		/* destination: A table entry 0 */
	la	a0, b0_tty_funcs
L00000554:
	lw	v0, 0x0(a1)
	addi	a1, a1, 0x4
	addi	a2, a2, 0x4
	sw	v0, -0x4(a2)
	bne	a1, a0, L00000554
	la	a1, b0_tty_funcs
	li	a2, 0x2EC		/* destination: A table entry 0x3B */
	la	a0, b0_fs_funcs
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

/*
 * void clear_kernel_bss(void): zero the kernel's bss/heap words from kmem_top
 * (0x7460) up to 0x8920.  First thing run by copy_kernel (see trampoline 0).
 */
	.ent	clear_kernel_bss
	.globl	clear_kernel_bss
clear_kernel_bss:
	la	v0, kmem_top
	la	v1, kernel_bss_end
L000005A8:
	sw	zero, 0x0(v0)
	addi	v0, v0, 0x4
	sltu	$at, v0, v1
	bnez	$at, L000005A8
	nop
	j	ra
	nop
	.end	clear_kernel_bss

/*
 * Call dispatchers for the A0, B0 and C0 vectors.  Entered by `j` from the
 * vector at 0xA0/0xB0/0xC0 with t1 = function number; a0..a3 are the call's
 * arguments and are left alone.  Each one loads the target from its table and
 * jumps to it (the target returns directly to the caller's ra).
 *   A: table in RAM at 0x200 (word index t1)
 *   B: table at b0_table (0x874) in the kernel image
 *   C: table at c0_table (0x674) in the kernel image
 * Clobbers t0 and t1.  The mfc0 v0,$13 / j ra after the C dispatcher is never
 * executed (leftover code; same as get_cause).
 */
	.ent	table_dispatch
	.globl	table_dispatch
table_dispatch:
	li	t0, 0x200		/* A function table */
	sll	t1, t1, 2		/* index * 4 */
	add	t0, t0, t1
	lw	t0, 0x0(t0)		/* function address */
	nop
	j	t0		/* tail call */
	nop
	.globl	b_table_dispatch
/*
 * B0 dispatcher (trampoline 2).
 */
b_table_dispatch:
	la	t0, b0_table		/* B function table */
	sll	t1, t1, 2
	add	t0, t0, t1
	lw	t0, 0x0(t0)
	nop
	j	t0
	nop
	.globl	c_table_dispatch
/*
 * C0 dispatcher (trampoline 3).
 */
c_table_dispatch:
	la	t0, c0_table		/* C function table */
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

/*
 * unsigned long k_get_sr(void): read cop0 SR ($12) (kernel's own copy).
 */
	.ent	k_get_sr
	.globl	k_get_sr
k_get_sr:
	mfc0	v0, $12
	nop
	j	ra
	nop
	.end	k_get_sr

/*
 * void k_set_sr(unsigned long sr): write cop0 SR ($12).
 */
	.ent	k_set_sr
	.globl	k_set_sr
k_set_sr:
	mtc0	a0, $12
	nop
	j	ra
	nop
	.end	k_set_sr

/*
 * void k_syscall0(int n, struct TCB *tcb): issue a `syscall` exception with
 * a0 = n, a1 = tcb; syscall_handler (kernel/event.c) acts on it.  n = 3 is
 * ChangeThreadSubFunction (switch pcb->current to the TCB in a1).
 */
	.ent	k_syscall0
	.globl	k_syscall0
k_syscall0:
	syscall
	j	ra
	nop
	.end	k_syscall0

#ifndef BIOS_DTLH2000	/* GetC0Table/GetB0Table came after the DTL-H2000 */
/*
 * A(56h)/B(56h): GetC0Table(): return the C function table, 0x674 in v0.
 */
	.ent	GetC0Table
	.globl	GetC0Table
GetC0Table:
	.word	0x3C020000		/* lui v0, %hi(c0_table); split pair */
	j	ra
	.word	0x24420674		/* addiu v0, v0, %lo(c0_table); split pair */
	.end	GetC0Table

/*
 * GetB0Table() A(57h)/B(57h): return the B function table, 0x874, in v0.  The
 * .ent also contains (as .word data) the function tables themselves:
 *   c0_table: C function table, 0xC0 slots.
 *   b0_table: B function table, 0xC0 slots (B(32h)..B(3Fh) slots hold the
 *     file-I/O functions which AdjustA0Table also copies into the A table).
 * Entries are kernel addresses; zero words are unused slots.  Entries in the
 * 0x6BB0..0x6C50 range are 16-byte stubs `li t2,0xB0; j t2; li t1,n` (see
 * kernel/stub/critical.s).  The numbers in comments are function numbers.
 */
	.ent	GetB0Table
	.globl	GetB0Table
GetB0Table:
	.word	0x3C020000		/* lui v0, %hi(b0_table); split pair */
	j	ra
	.word	0x24420874		/* addiu v0, v0, %lo(b0_table); split pair */
#endif
	.globl	c0_table
/*
 * C function table, C(00h) onwards.
 */
c0_table:
	.word	EnqueueTimerAndVblankIrqs		/* C(00h) */
	.word	EnqueueSyscallHandler		/* C(01h) */
	.word	SysEnqIntRP		/* C(02h) */
	.word	SysDeqIntRP		/* C(03h) */
	.word	get_free_EvCB_slot		/* C(04h) */
	.word	get_free_TCB_slot		/* C(05h) */
	.word	ExceptionHandler		/* C(06h) */
	.word	InstallExceptionHandlers		/* C(07h) */
	.word	SysInitMemory		/* C(08h) */
	.word	SysInitKernelVariables		/* C(09h) */
	.word	ChangeClearRCnt		/* C(0Ah) */
	.word	C_0B		/* C(0Bh) */
	.word	InitDefInt		/* C(0Ch) */
	.word	SetIrqAutoAck		/* C(0Dh) */
#ifdef BIOS_DTLH2000
	.word	dev_sio_init		/* C(0Eh)..C(11h): the DTL-H2000's serial console device */
	.word	dev_sio_open
	.word	dev_sio_in_out
	.word	dev_sio_ioctl
#else
	.word	io_nop
	.word	io_nop
	.word	io_nop
	.word	io_nop
#endif
	.word	InstallDevices
	.word	FlushStdInOutPut
#ifdef BIOS_DTLH2000
	.word	c_14_stub		/* C(14h): a stub calling C(14h) itself (unused) */
#else
	.word	io_nop
#endif
	.word	_cdevinput		/* C(15h)  (C(0Eh)-C(11h), C(14h): io_nop) */
	.word	_cdevscan
	.word	_circgetc
	.word	_circputc
	.word	_ioabort
	.word	set_card_find_mode
	.word	KernelRedirect		/* C(1Bh) */
	.word	AdjustA0Table		/* C(1Ch) */
	.word	get_card_find_mode		/* C(1Dh); the remaining C slots are unused */
#ifndef BIOS_DTLH2000	/* the DTL-H2000's C table ends here: the B table follows */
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
#endif
	.globl	b0_table
/*
 * B function table, B(00h) onwards.
 */
b0_table:
	.word	alloc_kernel_memory		/* B(00h) */
	.word	free_kernel_memory		/* B(01h) */
	.word	init_timer		/* B(02h); timers B(02h)..B(06h) */
	.word	get_timer
	.word	enable_timer_irq
	.word	disable_timer_irq
	.word	restart_timer
	.word	DeliverEvent		/* B(07h); events B(07h)..B(0Dh) */
	.word	OpenEvent
	.word	CloseEvent
	.word	WaitEvent
	.word	TestEvent
	.word	EnableEvent
	.word	DisableEvent
	.word	OpenTh		/* B(0Eh); threads B(0Eh)..B(10h) */
	.word	CloseTh
	.word	ChangeTh
	.word	0x00000000
	.word	InitPAD2		/* B(12h) */
	.word	StartPAD2
	.word	StopPAD2
	.word	PAD_init2
	.word	PAD_dr
	.word	ReturnFromException		/* B(17h) */
	.word	ResetEntryInt		/* B(18h) */
	.word	HookEntryInt		/* B(19h) */
	.word	b_1a_stub		/* B(1Ah): stub, 0x6BB0..0x6C00 = B(1Ah)..B(1Fh) */
	.word	b_1b_stub
	.word	b_1c_stub
	.word	b_1d_stub
	.word	b_1e_stub
	.word	b_1f_stub
	.word	UnDeliverEvent		/* B(20h) */
	.word	b_21_stub		/* B(21h), B(22h)=0x6C20, B(23h)=0x6C30 */
	.word	b_22_stub
	.word	b_23_stub
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	b_2a_stub		/* B(2Ah); B(2Bh)=0x6C50 */
	.word	b_2b_stub
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.word	0x00000000
	.globl	b0_io_funcs
/*
 * B(32h) onwards: file-I/O functions (also copied to A(00h) by AdjustA0Table).
 */
b0_io_funcs:
	.word	open		/* B(32h) */
	.word	lseek
	.word	read
	.word	write
	.word	close
	.word	ioctl
	.word	exit
	.word	isatty
	.word	getc
	.word	putc
	.globl	b0_tty_funcs
b0_tty_funcs:
	.word	getchar		/* B(3Ch); AdjustA0Table copies B(3Ch)..B(3Fh) to A(3Bh)..A(3Eh) */
	.word	putchar
	.word	gets
	.word	puts
	.globl	b0_fs_funcs
b0_fs_funcs:
	.word	cd		/* B(40h) onwards: filesystem and memory-card functions */
	.word	format
	.word	firstfile2
	.word	nextfile
	.word	rename
	.word	erase
	.word	undelete
	.word	AddDrv
	.word	DelDrv
	.word	PrintInstalledDevices
#ifndef BIOS_DTLH2000	/* card, Kanji ROM and later B functions (not on the DTL-H2000) */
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
	.word	GetC0Table		/* B(56h) */
	.word	GetB0Table		/* B(57h) */
	.word	_card_chan
	.word	testdevice
	.word	b_5a_stub		/* B(5Ah): a stub calling B(5Ah) itself (kernel/stub/B_52.s) */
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
#ifndef ROM_V1	/* 12 more unused B slots from v2.1 on */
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
#endif
#else
	.word	0x00000000		/* the DTL-H2000's B table ends with one unused slot */
#endif
#ifndef BIOS_DTLH2000
	.end	GetB0Table
#endif

/*
 * ExceptionHandler (C(06h)): the general exception handler for everything,
 * reached from the vector copied to 0x80000080 (see InstallExceptionHandlers).
 * Interrupt cause comes from SR/Cause, EPC = return address.
 *
 * Kernel tables at 0x100 (set by alloc_excb/alloc_pcb_tcb/alloc_evcb):
 *   [0x100] ExCB table   [0x108] PCB table   [0x110] TCB table   (ptr, size)
 * The running thread's TCB is  *(*(0x108))  (pcb->current); k0 is set to
 * &tcb->reg[0] = tcb + 8, so the saved registers are at (k0 + 4*regno):
 *   $at 0x04, v0 0x08, v1 0x0C, a0-a3 0x10..0x1C, t0-t7 0x20..0x3C,
 *   s0-s7 0x40..0x5C, t8 0x60, t9 0x64, k1 0x6C, gp 0x70, sp 0x74, fp 0x78,
 *   ra 0x7C, EPC 0x80, HI 0x84, LO 0x88, SR 0x8C, Cause 0x90.
 * (k0 itself is not saved; it is the exception scratch register.)
 *
 * Steps: save registers to the TCB; switch to the exception stack; walk the 4
 * priority lists of the ExCB table and run each queued handler (struct INTRQ
 * {next, handler, verifier}: call verifier(); if nonzero call handler(result));
 * finally longjmp through entry_int_hook (a jmp_buf), a1 = 1 as return value.
 * Handlers such as syscall_handler leave through ReturnFromException instead.
 */
	.ent	ExceptionHandler
	.globl	ExceptionHandler
ExceptionHandler:
	nop
	nop
	nop
	nop
	li	k0, 0x100
	lw	k0, 0x8(k0)		/* PCB table pointer */
	nop
	lw	k0, 0x0(k0)		/* pcb->current (running TCB) */
	nop
	addi	k0, k0, 0x8		/* k0 = &tcb->reg[0] */
	sw	$at, 0x4(k0)		/* save $at, v0, v1 first: needed as scratch */
	sw	v0, 0x8(k0)
	sw	v1, 0xC(k0)
	sw	ra, 0x7C(k0)		/* ra (jal below clobbers it) */
#if defined(BIOS_DTLH2000) || defined(ROM_V1)
	mfc0	v1, $14		/* EPC only: v0 still holds the interrupted code's v0 here (fixed later) */
#else
	jal	k_get_cause_epc		/* v0 = Cause, v1 = EPC */
#endif
	nop
	andi	v0, v0, 0x3C		/* ExcCode field (bits 2..6); 0 = external interrupt */
	bnez	v0, L00000CEC		/* not an interrupt (syscall etc.): EPC as is */
	nop
	lw	v0, 0x0(v1)		/* instruction at EPC */
	nop
	srl	v0, v0, 24		/* opcode and the first bits of the cop2 command */
	andi	v0, v0, 0xFE
	li	$at, 0x4A		/* 0x4A/0x4B = COP2 command (GTE op, bit 25 set) */
	bne	v0, $at, L00000CEC
	nop
	addi	v1, v1, 0x4		/* interrupted a GTE command: skip it (assumed GTE quirk) */
L00000CEC:
	sw	v1, 0x80(k0)		/* save EPC (maybe +4) in tcb->epc */
	.globl	exc_patch_slot
/*
 * 16 reserved nops at 0xCF0..0xD2F.  sio_fast_xfer_install (kernel/sio_fast.s)
 * overwrites the first four with `la v0, handler; jal v0; nop` so the memory-card
 * fast path can run before the full register save.  Without it they do nothing.
 */
exc_patch_slot:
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
	sw	a0, 0x10(k0)		/* save the remaining registers into the TCB */
	sw	a1, 0x14(k0)
	sw	a2, 0x18(k0)
	sw	a3, 0x1C(k0)
	mfc0	a0, $12		/* SR */
	nop
	sw	a0, 0x8C(k0)		/* tcb->sr */
	mfc0	a1, $13		/* Cause */
	nop
	sw	a1, 0x90(k0)		/* tcb->cause */
	sw	k1, 0x6C(k0)		/* k1 (k0 itself is not saved) */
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
	sw	a0, 0x84(k0)		/* tcb->hi */
	mflo	a0
	nop
	sw	a0, 0x88(k0)		/* tcb->lo */
	.word	0x3C1D0000		/* lui sp, %hi(exc_stack_top); split pair */
	li	s3, 0x100
	.word	LW_SP_EXC_STACK_TOP	/* split pair */
	lw	s3, 0x0(s3)		/* s3 = ExCB table: 4 priority slots of 8 bytes */
	lui	gp, (0x10000 >> 16)		/* kernel gp */
	addiu	gp, gp, KERNEL_GP_LO
	move	fp, sp		/* sp = exception stack, from the word at exc_stack_top */
	addi	s4, s3, 0x20		/* end of the 4 priority slots */
/*
 * For each priority slot (highest priority first): walk its list of INTRQs.
 */
L00000DE8:
	lw	s6, 0x0(s3)		/* first INTRQ in this slot */
	nop
	beqz	s6, L00000E38		/* empty slot */
	nop
L00000DF8:
	lw	s1, 0x8(s6)		/* intrq->verifier */
	lw	s0, 0x4(s6)		/* intrq->handler */
	beqz	s1, L00000E28		/* no verifier: skip this entry */
	nop
	jal	s1		/* verifier(): nonzero if this source raised the interrupt */
	nop
	beqz	v0, L00000E28		/* not ours */
	nop
	beqz	s0, L00000E28
	move	a0, v0		/* (delay slot) handler argument = verifier result */
	jal	s0		/* handler(result) */
	nop
L00000E28:
	lw	s6, 0x0(s6)		/* next INTRQ in the list */
	nop
	bnez	s6, L00000DF8
	nop
L00000E38:
	addi	s3, s3, 0x8		/* next priority slot */
	bne	s4, s3, L00000DE8
	nop
	li	k0, 0x100		/* recomputed (value not used afterwards) */
	lw	k0, 0x8(k0)
	.word	0x3C040000		/* lui a0, %hi(entry_int_hook); split pair */
	lw	k0, 0x0(k0)
	.word	ADDIU_A0_ENTRY_INT_HOOK	/* split pair */
/*
 * All handlers declined or returned: "return" through entry_int_hook.  This is a
 * longjmp (jmp_buf layout of rom/setjmp.s) with a1 = 1.  HookEntryInt installs a
 * user jmp_buf, ResetEntryInt restores the default one at default_entry_int.  I assume
 * the default buffer resumes via ReturnFromException; not verified.
 */
	lw	a0, 0x0(a0)
	li	a1, 0x1
	addi	k0, k0, 0x8
	lw	ra, 0x0(a0)		/* jmp_buf: ra, gp, sp, fp, s0-s7 as in longjmp */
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
	move	v0, a1		/* return value 1 */
	j	ra
	nop
	.end	ExceptionHandler

#if !defined(BIOS_DTLH2000) && !defined(ROM_V1)	/* added in v2.1 */
/*
 * k_get_cause_epc(): v0 = cop0 Cause ($13), v1 = cop0 EPC ($14).
 */
	.ent	k_get_cause_epc
	.globl	k_get_cause_epc
k_get_cause_epc:
	mfc0	v0, $13
	mfc0	v1, $14		/* EPC: address of the faulting/interrupted instruction */
	j	ra
	nop
	.end	k_get_cause_epc
#endif

/*
 * InstallExceptionHandlers (C(07h)): copy the 4-instruction stub exception_vector
 * (`la k0, ExceptionHandler; j k0; nop`) to the CPU's exception vectors in RAM:
 *   0x80000080  general exception vector (BEV = 0)
 *   0x80000000  the old UTLB-miss vector (no TLB on the PSX, but filled anyway)
 * then tail-calls A_FlushCache to make the I-cache see the new code.
 * Clobbers v0, v1, k0, k1.
 */
	.ent	InstallExceptionHandlers
	.globl	InstallExceptionHandlers
InstallExceptionHandlers:
	lui	v0, (0x80000080 >> 16)		/* destination 1: 0x80000080 */
	.word	0x3C1A0000		/* lui k0, %hi(exception_vector); split pair */
	.word	0x3C1B0000		/* lui k1, %hi(exception_vector_end); split pair */
	ori	v0, v0, (0x80000080 & 0xFFFF)
	.word	ADDIU_K0_EXCEPTION_VECTOR	/* split pair */
	.word	ADDIU_K1_EXCEPTION_VECTOR_END	/* split pair */
L00000EC8:
	lw	v1, 0x0(k0)
	addiu	k0, k0, 0x4
	addiu	v0, v0, 0x4
	bne	k0, k1, L00000EC8		/* copy 4 words */
	sw	v1, -0x4(v0)
	.word	0x3C1A0000		/* lui k0, %hi(exception_vector); split pair */
	.word	0x3C1B0000		/* lui k1, %hi(exception_vector_end); split pair */
	.word	0x3C028000		/* lui v0, 0x8000; split pair */
	.word	ADDIU_K0_EXCEPTION_VECTOR	/* split pair */
	.word	ADDIU_K1_EXCEPTION_VECTOR_END	/* split pair */
L00000EF0:
	lw	v1, 0x0(k0)
	addiu	k0, k0, 0x4
	.word	0x24420004		/* addiu v0, v0, 0x4: the loop step (sw to v0 - 4: 0x80000000 on) */
	bne	k0, k1, L00000EF0
	sw	v1, -0x4(v0)
	j	A_FlushCache		/* invalidate the I-cache; returns to our caller */
	nop
	.end	InstallExceptionHandlers

/*
 * exception_vector: template for the stub copied to 0x80000000/0x80000080; the
 * copy jumps to ExceptionHandler at 0xC80 (k0 is free at that point).
 */
	.ent	exception_vector
	.globl	exception_vector
exception_vector:
	la	k0, ExceptionHandler
	j	k0
	nop
	.globl	exception_vector_end
exception_vector_end:
	nop
	.end	exception_vector

/*
 * void HookEntryInt(jmp_buf *buf) B(19h): a0 = pointer to a jmp_buf; stores it
 * in entry_int_hook so that ExceptionHandler longjmps to it after the interrupt
 * handlers have run.  (Argument stored as given; no copy.)
 */
	.ent	HookEntryInt
	.globl	HookEntryInt
HookEntryInt:
	.word	0x3C010000		/* lui $at, %hi(entry_int_hook); split pair */
	j	ra
	.word	SW_A0_ENTRY_INT_HOOK	/* split pair */
	.end	HookEntryInt

/*
 * void ResetEntryInt(void) B(18h): restore the default entry_int_hook, the
 * jmp_buf at default_entry_int.
 */
	.ent	ResetEntryInt
	.set	reorder
	.set	at
	.globl	ResetEntryInt
ResetEntryInt:
	la	v0, default_entry_int
	sw	v0, entry_int_hook
	j	ra
	.set	noat
	.set	noreorder
	.end	ResetEntryInt

/*
 * void ReturnFromException(void) B(17h): leave an exception and resume the
 * thread in pcb->current.  Restores HI, LO, SR, and all general registers from
 * the TCB (offsets as listed at ExceptionHandler), then `j k0` to the saved EPC
 * with `rfe` in the delay slot.  Used by syscall_handler and the IRQ handlers
 * in kernel/event.c; never returns to its caller.  a0 is used as the TCB
 * pointer and restored last; $at/k0 are reloaded just before the jump.
 */
	.ent	ReturnFromException
	.globl	ReturnFromException
ReturnFromException:
	li	k0, 0x100
	lw	k0, 0x8(k0)
	nop
	lw	k0, 0x0(k0)
	nop
	addi	a0, k0, 0x8		/* a0 = &tcb->reg[0] */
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
	mtc0	v0, $12		/* restore SR (tcb->sr; IEc state as saved/modified) */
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
	lw	k0, 0x80(a0)		/* EPC */
	nop
	lw	a0, 0x10(a0)
	nop
	j	k0		/* resume */
	rfe		/* (delay slot) pop SR mode stack */
	lw	v0, exc_stack_top
	j	ra
	nop
	nop
	nop
	.end	ReturnFromException

/*
 * Kernel data: the top of the exception stack (ExceptionHandler switches to it), and the
 * default entry_int jump buffer (ResetEntryInt puts it back): ReturnFromException, with the
 * stack just below the top.
 */
#if defined(BIOS_DTLH2000)
#define EXC_STACK_TOP	0x6CB8
#elif defined(ROM_V1)
#define EXC_STACK_TOP	0x85C8
#else
#define EXC_STACK_TOP	0x85D8
#endif
	.data
	.globl	exc_stack_top
exc_stack_top:
	.word	EXC_STACK_TOP
	.globl	default_entry_int
default_entry_int:
	.word	ReturnFromException		/* ra */
	.word	EXC_STACK_TOP - 4		/* sp */
	.word	0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
