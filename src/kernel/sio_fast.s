/*
 * kernel/sio_fast: fast memory-card byte transfer, run from the exception path.
 *
 * The card protocol (kernel/pad.c) normally moves one byte per SIO interrupt
 * through the C interrupt queue, which is too slow for the 128-byte data part of
 * a sector read/write.  To speed it up pad.c calls sio_fast_xfer_install once;
 * this copies a 4-instruction stub (sio_fast_xfer_hook .. sio_fast_hook_end) over the
 * 16 reserved nops at 0xCF0 inside ExceptionHandler (kernel/entry.s):
 *         la   v0, <handler>;  jal v0;  nop
 * so every exception first calls the handler at sio_fast_handler, with
 *   k0 = &tcb->reg[0] of the interrupted thread (state already partly saved:
 *        $at, v0, v1, ra and EPC), v1 = EPC.
 * If a fast transfer is active and the exception is the SIO interrupt, the
 * handler moves one byte directly, acknowledges the SIO and I_STAT bits and
 * leaves the exception through sio_fast_xfer_return, which restores only the
 * registers it touched and executes rfe.  Otherwise it returns (`j ra`) into
 * ExceptionHandler, which carries on with the full register save.
 *
 * Hardware: SIO0 data 0x1F801040 (+0x0A = SIO_CTRL, bit 4 = acknowledge),
 * I_STAT 0x1F801070 and I_MASK 0x1F801074, bit 7 = SIO interrupt.
 * State variables (kernel data): sio_fast_active, sio_fast_count (bytes done),
 * sio_fast_buf (data pointer), sio_fast_status (pointer to the port's status
 * byte in pad.c: 2 = reading, 4 = writing), sio_fast_sum (pointer to the running
 * XOR checksum).
 */
#include "regdef.h"
#include "version.h"

/*
 * Split %hi/%lo pairs are spelled out as words (the assembler has no %lo): their low halves
 * are this BIOS's addresses of sio_fast_buf and sio_fast_count.
 */
#ifdef BIOS_DTLH2000
#define SW_K0_SIO_FAST_BUF	0xAC3A5CA4	/* sw k0, %lo(sio_fast_buf)($at) */
#define SH_K0_SIO_FAST_COUNT	0xA43A5B30	/* sh k0, %lo(sio_fast_count)($at) */
#elif defined(ROM_V1)
#define SW_K0_SIO_FAST_BUF	0xAC3A75B4
#define SH_K0_SIO_FAST_COUNT	0xA43A72E0
#else
#define SW_K0_SIO_FAST_BUF	0xAC3A75C4
#define SH_K0_SIO_FAST_COUNT	0xA43A72F0
#endif

	.set	noreorder
	.set	noat
	.text

/*
 * void sio_fast_xfer_start(void): arm the fast transfer (active = 1).  Called
 * by pad.c right after the sector number has been sent, before the 128 data
 * bytes.  Clobbers t6.
 */
	.ent	sio_fast_xfer_start
	.set	reorder
	.set	at
	.globl	sio_fast_xfer_start
sio_fast_xfer_start:
	li	t6, 0x1
	sw	t6, sio_fast_active		/* sio_fast_active = 1 */
	j	ra
	.set	noat
	.set	noreorder
	.end	sio_fast_xfer_start

/*
 * void sio_fast_xfer_setup(unsigned char *buf, volatile unsigned char *status,
 *                          long *checksum)
 * Initialise a transfer: count = 0, active = 0, and remember the data buffer,
 * the status-byte pointer and the checksum pointer (a0..a2).
 */
	.ent	sio_fast_xfer_setup
	.set	reorder
	.set	at
	.globl	sio_fast_xfer_setup
sio_fast_xfer_setup:
	sw	zero, sio_fast_count
	sw	zero, sio_fast_active
	sw	a0, sio_fast_buf
	sw	a1, sio_fast_status
	sw	a2, sio_fast_sum
	j	ra
	.set	noat
	.set	noreorder
	.end	sio_fast_xfer_setup

/*
 * int sio_fast_xfer_install(void): patch the exception handler.  Clears
 * active, copies the 4 words from sio_fast_xfer_hook up to sio_fast_hook_end into
 * 0xCF0 (the nop slot in ExceptionHandler) and tail-calls A_FlushCache so the
 * patched instructions are fetched.  Clobbers v0, v1, k0, k1.
 */
	.ent	sio_fast_xfer_install
	.set	reorder
	.set	at
	.globl	sio_fast_xfer_install
sio_fast_xfer_install:
	sw	zero, sio_fast_active
#ifdef BIOS_DTLH2000
	li	v0, 0x870		/* exc_patch_slot: a fixed address in the DTL-H2000 source */
#else
	la	v0, exc_patch_slot		/* destination: nop slot in ExceptionHandler */
#endif
	la	k0, sio_fast_xfer_hook		/* source: the 4-word stub */
	la	k1, sio_fast_hook_end		/* end of the stub */
L000063DC:
	lw	v1, 0x0(k0)
	addiu	k0, k0, 0x4
	addiu	v0, v0, 0x4
	sw	v1, -0x4(v0)
	bne	k0, k1, L000063DC
	j	A_FlushCache
	.set	noat
	.set	noreorder
	.end	sio_fast_xfer_install

/*
 * int sio_fast_xfer_active(void): returns sio_fast_active (pad.c's SIO verifier
 * skips the normal handler while a fast transfer is running).
 */
	.ent	sio_fast_xfer_active
	.globl	sio_fast_xfer_active
sio_fast_xfer_active:
#ifdef BIOS_DTLH2000
	lh	v0, sio_fast_active	/* a halfword on the DTL-H2000 */
#else
	lw	v0, sio_fast_active
#endif
	j	ra
	nop
	.end	sio_fast_xfer_active

/*
 * sio_fast_xfer_hook: this label is the template copied to 0xCF0 (the first 4
 * instructions, up to sio_fast_hook_end; they run in place at 0xCF0 after copying and
 * `jal` here to sio_fast_handler) - what follows is the real handler.
 *
 * Handler contract (called with jal from the exception handler):
 *   k0 = TCB register area, v1 = EPC; may clobber v0, v1, k0, $at, ra
 *   returns with `j ra` (L00006594) when the exception is not ours, otherwise
 *   leaves through sio_fast_xfer_return and never comes back.
 */
	.ent	sio_fast_xfer_hook
	.globl	sio_fast_xfer_hook
sio_fast_xfer_hook:
	la	v0, sio_fast_handler		/* address of the handler body in kernel RAM */
	jal	v0		/* call it; ra = the instruction after the patched stub */
	nop
	.globl	sio_fast_hook_end
sio_fast_hook_end:
	nop
	.globl	sio_fast_handler
sio_fast_handler:
#ifdef BIOS_DTLH2000
	lhu	v0, sio_fast_active		/* transfer armed? */
#else
	lw	v0, sio_fast_active		/* transfer armed? */
#endif
	.word	0x3C031F80		/* lui v1, %hi(hw_i_stat); split pair */
	beqz	v0, L00006594		/* no: not ours, back to ExceptionHandler */
	nop
	.word	0x8C621070		/* lw v0, %lo(hw_i_stat)(v1); split pair */
	nop
	andi	v0, v0, 0x80		/* I_STAT bit 7: SIO interrupt pending? */
	beqz	v0, L00006594
	nop
	.word	0x8C621074		/* lw v0, %lo(hw_i_mask)(v1) */
	nop
	andi	v0, v0, 0x80		/* I_MASK bit 7: SIO interrupt enabled? */
	beqz	v0, L00006594
	nop
	lw	v0, sio_fast_status		/* pointer to card status byte */
	li	$at, 0x4		/* status 4 = card write */
	lbu	v0, 0x0(v0)
	nop
	bne	v0, $at, L0000650C		/* not writing: try the read path */
	li	$at, 0x2		/* (delay slot) status 2 = card read */
/*
 * Write path (status 4): discard the received byte (dummy read of SIO data),
 * send *buf++ to the card, acknowledge the SIO (ctrl |= 0x10), clear the SIO bit
 * in I_STAT (write ~0x80), XOR the byte into the checksum, count++.
 */
	lw	k0, sio_fast_buf
	.word	0x90601040		/* lbu zero, %lo(hw_sio0_data)(v1) */
	lbu	v0, 0x0(k0)		/* next data byte to send */
	.word	0x3C010000		/* lui $at, %hi(sio_fast_buf); split pair */
	addiu	k0, k0, 0x1
	.word	0xA0621040		/* sb v0, %lo(hw_sio0_data)(v1) */
	.word	SW_K0_SIO_FAST_BUF	/* split pair */
	.word	0x947A104A		/* lhu k0, %lo(hw_sio0_ctrl)(v1) */
	.word	0x3C010000		/* lui $at, %hi(sio_fast_count); split pair */
	ori	k0, k0, 0x10		/* SIO_CTRL |= 0x10: acknowledge */
	.word	0xA47A104A		/* sh k0, %lo(hw_sio0_ctrl)(v1) */
	li	k0, -0x81		/* I_STAT write mask: clear bit 7 only */
	.word	0xAC7A1070		/* sw k0, %lo(hw_i_stat)(v1) */
	lw	v1, sio_fast_sum		/* pointer to the checksum */
	nop
	lw	k0, 0x0(v1)
	nop
	xor	k0, k0, v0		/* checksum ^= byte */
	sw	k0, 0x0(v1)
	lhu	k0, sio_fast_count
	nop
	addiu	k0, k0, 0x1		/* count++ */
	.word	SH_K0_SIO_FAST_COUNT	/* split pair */
	sltiu	$at, k0, 0x80		/* fewer than 128 bytes done? */
	bnez	$at, L000064EC		/* NB: target is the next instruction */
	sh	zero, sio_fast_active		/* (delay slot) always executes, see note */
/*
 * Note: the delay-slot store above runs whether or not the branch is taken (the
 * target is the very next instruction), so active is cleared after every byte and
 * the count test has no effect.  Looks like a quirk of the original; unsure.
 */
L000064EC:
	j	sio_fast_xfer_return		/* done: leave the exception here */
	nop
	lw	k0, sio_fast_status
	nop
	lbu	k0, 0x0(k0)
	nop
	li	$at, 0x2
/*
 * Read path (status 2): the instructions just above L0000650C (lw k0, status;
 * lbu; li $at,2) are not reached (dead code); the bne at the write path jumps
 * here with $at = 2.  Copies the received byte to *buf++ and sends 0 to clock
 * the next byte in; same ack, checksum and count handling as the write path.
 */
L0000650C:
	bne	v0, $at, L00006594		/* neither 2 nor 4: not ours */
	nop
	lw	k0, sio_fast_buf
	.word	0x90621040		/* lbu v0, %lo(hw_sio0_data)(v1) */
	.word	0x3C010000		/* lui $at, %hi(sio_fast_buf); split pair */
	sb	v0, 0x0(k0)		/* *buf = received byte */
	.word	0xA0601040		/* sb zero, %lo(hw_sio0_data)(v1) */
	addiu	k0, k0, 0x1
	.word	SW_K0_SIO_FAST_BUF	/* split pair */
	.word	0x947A104A		/* lhu k0, %lo(hw_sio0_ctrl)(v1) */
	nop
	ori	k0, k0, 0x10		/* SIO_CTRL |= 0x10: acknowledge */
	.word	0xA47A104A		/* sh k0, %lo(hw_sio0_ctrl)(v1) */
	li	k0, -0x81		/* clear I_STAT bit 7 */
	.word	0xAC7A1070		/* sw k0, %lo(hw_i_stat)(v1) */
	lw	v1, sio_fast_sum
	.word	0x3C010000		/* lui $at, %hi(sio_fast_count); split pair */
	lw	k0, 0x0(v1)
	nop
	xor	k0, k0, v0
	sw	k0, 0x0(v1)
	lhu	k0, sio_fast_count
	nop
	addiu	k0, k0, 0x1
	.word	SH_K0_SIO_FAST_COUNT	/* split pair */
	/* read path stops at 127 bytes (the rest is left to the C code) */
	sltiu	$at, k0, 0x7F
	bnez	$at, L0000658C		/* NB: target is the next instruction */
	sh	zero, sio_fast_active		/* (delay slot) unconditional, see write path */
L0000658C:
	j	sio_fast_xfer_return		/* leave the exception */
	nop
L00006594:
	/* not our exception: back into ExceptionHandler (full save follows) */
	j	ra
	nop
	.end	sio_fast_xfer_hook

/*
 * sio_fast_xfer_return: fast exit from the exception.  Reloads the thread
 * pointer from the kernel tables (0x108 -> PCB -> current TCB), restores v0, v1,
 * ra, $at and k0 (= saved EPC) and returns to the interrupted code with
 * `j k0` / `rfe`.  Only these registers need restoring because the fast handler
 * used no others.
 */
	.ent	sio_fast_xfer_return
	.globl	sio_fast_xfer_return
sio_fast_xfer_return:
	li	k0, 0x100		/* kernel table pointers at 0x100 */
	lw	k0, 0x8(k0)		/* PCB table pointer ([0x108]) */
	nop
	lw	k0, 0x0(k0)		/* pcb->current: the running TCB */
	nop
	lw	v0, 0x10(k0)		/* tcb->reg[2] (v0) */
	lw	v1, 0x14(k0)		/* tcb->reg[3] (v1) */
	lw	ra, 0x84(k0)		/* tcb->reg[31] (ra) */
	addi	k0, k0, 0x8		/* k0 = &tcb->reg[0] */
	lw	$at, 0x4(k0)		/* reg[1] ($at) */
	lw	k0, 0x80(k0)		/* tcb->epc */
	nop
	j	k0		/* resume interrupted code */
	rfe		/* (delay slot) restore SR mode bits */
#ifndef BIOS_DTLH2000
	nop
	nop
	nop
#endif
	.end	sio_fast_xfer_return

/* state that has an initial value (the rest is in the kernel's bss) */
	.data
	.globl	sio_fast_count
sio_fast_count:
	.word	0		/* bytes transferred */
#ifdef BIOS_DTLH2000
	.word	0
#else
	.word	0x2A		/* (not read by this code) */
#endif
	.word	0
	.word	0
