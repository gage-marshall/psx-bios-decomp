/*
 * kernel/stub/critical: BIOS stubs for the critical-section syscalls and a
 * table of C/B-vector call stubs.
 *
 * EnterCriticalSection / ExitCriticalSection are not table calls: they issue a
 * `syscall` (a0 = 1 or 2).  The kernel's syscall_handler (kernel/event.c)
 * clears or sets SR bits 0x404 (IEc | IM2) in the saved thread state and returns
 * through ReturnFromException, so interrupts are masked/unmasked for the
 * interrupted code.
 */
#include "regdef.h"

	.set	noreorder
	.set	noat
	.text

/*
 * int EnterCriticalSection(void): syscall with a0 = 1.  Returns v0 = 1 if
 * interrupts were enabled before (they are now masked), 0 if already masked.
 */
	.ent	k_EnterCriticalSection
	.globl	k_EnterCriticalSection
k_EnterCriticalSection:
	li	a0, 0x1		/* syscall number 1: EnterCriticalSection */
	syscall		/* exception, Cause.ExcCode = 8 (Syscall) */
	j	ra
	nop
	.end	k_EnterCriticalSection

/*
 * void ExitCriticalSection(void): syscall with a0 = 2; re-enables interrupts
 * (sets SR.IEc and IM2).
 */
	.ent	k_ExitCriticalSection
	.globl	k_ExitCriticalSection
k_ExitCriticalSection:
	li	a0, 0x2		/* syscall number 2: ExitCriticalSection */
	syscall
	j	ra
	nop
	.end	k_ExitCriticalSection

/*
 * C_0B and the stubs following it: a run of 16-byte trampolines, each
 * `li t2, vector; j t2; li t1, n` (delay slot loads the function number),
 * which call through the C0 (0xC0) or B0 (0xB0) dispatch vector:
 *   C_0B -> C(0Bh)    next stubs -> B(1Ah) B(1Bh) B(1Ch) B(1Dh) B(1Eh)
 *   B(1Fh) B(21h) B(22h) B(23h) B(2Ah) B(2Bh)
 * Their addresses (0x6BA0, 0x6BB0, ...) are the entries stored in the kernel's
 * B-function table at 0x874 for B(1Ah)..B(2Bh).  The single .ent covers all of
 * them.  Note: that makes these table slots loop back into the same table; the
 * slots are presumably overwritten at run time or never called (not verified).
 */
	.ent	C_0B
	.globl	C_0B
C_0B:
	li	t2, 0xC0		/* C0 vector */
	j	t2
	li	t1, 0xB		/* (delay slot) function C(0Bh) */
	nop
	.globl	b_1a_stub
b_1a_stub:
	li	t2, 0xB0		/* B0 vector */
	j	t2
	li	t1, 0x1A		/* (delay slot) function B(1Ah) */
	nop
	.globl	b_1b_stub
b_1b_stub:
	li	t2, 0xB0
	j	t2
	li	t1, 0x1B		/* (delay slot) function B(1Bh) */
	nop
	.globl	b_1c_stub
b_1c_stub:
	li	t2, 0xB0
	j	t2
	li	t1, 0x1C		/* (delay slot) function B(1Ch) */
	nop
	.globl	b_1d_stub
b_1d_stub:
	li	t2, 0xB0
	j	t2
	li	t1, 0x1D		/* (delay slot) function B(1Dh) */
	nop
	.globl	b_1e_stub
b_1e_stub:
	li	t2, 0xB0
	j	t2
	li	t1, 0x1E		/* (delay slot) function B(1Eh) */
	nop
	.globl	b_1f_stub
b_1f_stub:
	li	t2, 0xB0
	j	t2
	li	t1, 0x1F		/* (delay slot) function B(1Fh) */
	nop
	.globl	b_21_stub
b_21_stub:
	li	t2, 0xB0
	j	t2
	li	t1, 0x21		/* (delay slot) function B(21h) */
	nop
	.globl	b_22_stub
b_22_stub:
	li	t2, 0xB0
	j	t2
	li	t1, 0x22		/* (delay slot) function B(22h) */
	nop
	.globl	b_23_stub
b_23_stub:
	li	t2, 0xB0
	j	t2
	li	t1, 0x23		/* (delay slot) function B(23h) */
	nop
	.globl	b_2a_stub
b_2a_stub:
	li	t2, 0xB0
	j	t2
	li	t1, 0x2A		/* (delay slot) function B(2Ah) */
	nop
	.globl	b_2b_stub
b_2b_stub:
	li	t2, 0xB0
	j	t2
	li	t1, 0x2B		/* (delay slot) function B(2Bh) */
	nop
	.end	C_0B

