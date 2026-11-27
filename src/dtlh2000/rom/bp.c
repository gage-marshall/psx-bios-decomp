/*
 * PS-X ROM monitor: breakpoints and single-stepping (after MIPS Computer Systems' dbgmon).
 * Breakpoints are BREAK instructions written over the client's code while it runs
 * (install_bps) and taken out again when it stops (remove_bps). Stepping plants
 * temporary breakpoints after the instruction, or at its branch target.
 */
#include "common.h"
#include "inst.h"

#define NBREAKS 10

/* breakpoint types */
#define BP_NONE      0
#define BP_SUSPENDED 1  /* lifted to step over it; the type is kept in oldtype */
#define BP_RESUME    2  /* temporary: resume after stepping over a breakpoint */
#define BP_STEP      3  /* temporary: single step */
#define BP_PERM      4  /* set by the user */

struct bp {
    int type;
    int oldtype;
    unsigned long inst;     /* the instruction under the BREAK */
    unsigned long *addr;
};

#define MAXARGS 3

struct arg {
    int val;                    /* the argument read as a hex number */
    char *str;
};

struct cmdline {                /* a parsed command line (monitor.c) */
    int argc;
    int cmdno;
    int unused;
    char *name;
    void (*func)();
    struct arg argv[MAXARGS];
};

/* the client's registers: r0-r31, then epc, hi, lo, sr, cause, ... */
#define R_EPC   32
#define R_CAUSE 36
#define NREGS   40
#define CAUSE_BD 0x80000000
#define PC ((unsigned long *)mon_regs[R_EPC])

struct TCB {
    long status;
    long mode;
    unsigned long regs[NREGS];
};

struct PCB {
    struct TCB *thread;
};

extern int printf();
extern int dis();
extern void FlushCache();
extern void mon_resume();
extern void B_exit();
extern unsigned long cmd_break[];  /* moncall.s: starts with the BREAK planted at breakpoints */

extern struct PCB *pcb_table;
extern unsigned long mon_regs[];
extern struct bp bptable[NBREAKS];
extern int step_count;
extern int (*step_func)();
extern int bp_kind;

int is_branch();
int is_call();
int is_bp();
int find_bp();
int is_conditional();
unsigned long *branch_target();
void new_bp();
void clear_bps();
void suspend_bp();
void bp_error();
void bp_panic();
void resume();
void go();
int do_step();
int do_Step();

/* bp [addr ...]: list the breakpoints, or set them */
/* NON_MATCHING: register and save-slot assignment only: the ROM keeps n in $s1 and i in $s2,
   and saves $s0/$s3 one word higher (sp+40/36). */
int bp_cmd(c)
    struct cmdline *c;
{
    int n, i;
    struct bp *bp;

    n = c->argc;
    if (n == 1) {
        for (i = 0, bp = bptable; i < NBREAKS; i++, bp++)
            if (bp->type)
                printf("%d:\t0x%x\n", i, bp->addr);
        return 0;
    }
    for (i = 0; --n > 0; i++)
        new_bp(c->argv[i].val, BP_PERM);
    return 0;
}

/* c [addr]: continue, at addr */
int cont_cmd(c)
    struct cmdline *c;
{
    int argc;

    argc = c->argc;
    if (argc >= 2)
        mon_regs[R_EPC] = c->argv[0].val;
    resume();
}

/* ub [n ...]: remove breakpoints by number, or all of them */
int ub_cmd(c)
    struct cmdline *c;
{
    int n, i, num;

    n = c->argc;
    if (n == 1) {
        clear_bps();
        return 0;
    }
    num = c->argv[0].val;
    for (i = 0; --n > 0; i++) {
        if (num < 0 || num >= NBREAKS || bptable[num].type == BP_NONE)
            printf("illegal breakpoint number: %8x\n", num);
        else
            bptable[num].type = BP_NONE;
        num = c->argv[i + 1].val;
    }
    return 0;
}

void bp_nop()
{
}

/* s [count]: step count instructions */
/* NON_MATCHING: the ROM keeps the count in $a1 and stores step_count on each path (a count
   of 1 goes straight to do_step); this compiles to one store ahead of the test. */
int step_cmd(c)
    struct cmdline *c;
{
    int n;

    if (c->argc > 2)
        return 1;
    if (c->argc != 2)
        n = 1;
    else
        n = c->argv[0].val;
    step_count = n;
    if (n <= 0)
        bp_error("illegal count: %8x\n", n);
    do_step(BP_STEP);
}

/* plant breakpoints of the given type after the instruction at pc, then resume */
int do_step(type)
    int type;
{
    unsigned long inst;
    unsigned long *target;

    inst = *PC;
    if (is_branch(inst)) {
        if (is_branch(PC[1]))
            bp_error("branch in branch delay slot");
        target = branch_target(inst, PC);
        if (target == PC) {
            if (is_conditional(inst))
                printf("WARNING: stepping over self-branch\n");
            else
                bp_error("can't step over self-branch");
        } else
            new_bp(target, type);
        if (is_conditional(inst))
            new_bp(PC + 2, type);
    } else
        new_bp(PC + 1, type);
    step_func = do_step;
    resume();
}

/* S [count]: step count instructions, over subroutine calls */
/* NON_MATCHING: as step_cmd. */
int Step_cmd(c)
    struct cmdline *c;
{
    int n;

    if (c->argc > 2)
        return 1;
    if (c->argc != 2)
        n = 1;
    else
        n = c->argv[0].val;
    step_count = n;
    if (n <= 0)
        bp_error("illegal count: %8x\n", n);
    do_Step(BP_STEP);
}

int do_Step(type)
    int type;
{
    unsigned long inst;
    unsigned long *target;

    inst = *PC;
    if (is_branch(inst)) {
        if (is_branch(PC[1]))
            bp_error("branch in branch delay slot");
        if (is_call(inst))
            new_bp(PC + 2, type);
        else {
            target = branch_target(inst, PC);
            if (target == PC) {
                if (is_conditional(inst))
                    printf("WARNING: stepping self-branch\n");
                else
                    bp_error("can't step over self-branch");
            } else
                new_bp(target, type);
            if (is_conditional(inst))
                new_bp(PC + 2, type);
        }
    } else
        new_bp(PC + 1, type);
    step_func = do_Step;
    resume();
}

/* g: go */
int go_cmd(c)
    struct cmdline *c;
{
    if (c->argc != 1)
        return 1;
    resume();
}

/* resume the client; a breakpoint at pc (or in its delay slot) is stepped over first */
void resume()
{
    int atbp;
    int inslot;
    unsigned long pc;
    unsigned long inst;

    pc = mon_regs[R_EPC];
    inst = *PC;
    atbp = is_bp(PC);
    inslot = is_branch(inst) && is_bp(pc + 4);
    if (atbp || inslot) {
        if (atbp)
            suspend_bp(pc);
        if (inslot)
            suspend_bp(pc + 4);
        do_step(BP_RESUME);
    }
    go();
}

void new_bp(addr, type)
    unsigned long *addr;
    int type;
{
    struct bp *bp, *free;

    if ((unsigned long)addr & 3)
        bp_error("not on instruction boundry");
    free = 0;
    for (bp = bptable; bp < &bptable[NBREAKS]; bp++) {
        if (bp->type == BP_NONE && free == 0)
            free = bp;
        if (bp->type != BP_NONE && bp->addr == addr) {
            if (bp->type == BP_SUSPENDED)
                bp_panic("new_bp");
            if (bp->type < type)
                bp->type = type;
            return;
        }
    }
    if (free == 0)
        bp_error("breakpoint table full");
    free->addr = addr;
    free->type = type;
}

/* NON_MATCHING: register assignment only: the ROM gives the table end $a0 and the constant 1
   $a1, here they are swapped. */
void install_bps()
{
    struct bp *bp;

    for (bp = bptable; bp < &bptable[NBREAKS]; bp++) {
        if (bp->type != BP_NONE && bp->type != BP_SUSPENDED) {
            bp->inst = *bp->addr;
            *bp->addr = cmd_break[0];
        }
    }
}

void clear_bps()
{
    struct bp *bp;

    for (bp = bptable; bp < &bptable[NBREAKS]; bp++)
        bp->type = BP_NONE;
}

/* the client stopped: fetch its registers and take the breakpoints out */
/* NON_MATCHING: register assignment only: the ROM gives the table end $a3 and the constant 3
   $t0, here they are swapped. */
void remove_bps()
{
    int i, kind;
    struct bp *bp;

    for (i = 0; i < NREGS; i++)
        mon_regs[i] = pcb_table->thread->regs[i];
    bp_kind = kind = find_bp(mon_regs[R_CAUSE] & CAUSE_BD ? PC + 1 : PC);
    for (bp = bptable; bp < &bptable[NBREAKS]; bp++) {
        if (bp->type != BP_NONE) {
            if (bp->type != BP_SUSPENDED)
                *bp->addr = bp->inst;
            if (bp->type == BP_STEP && kind != BP_RESUME || bp->type == BP_RESUME)
                bp->type = BP_NONE;
            if (bp->type == BP_SUSPENDED)
                bp->type = bp->oldtype;
        }
    }
}

/* type of the breakpoint at addr, 0 if none */
int find_bp(addr)
    unsigned long *addr;
{
    struct bp *bp;

    for (bp = bptable; bp < &bptable[NBREAKS]; bp++)
        if (bp->type != BP_NONE && bp->addr == addr)
            return bp->type;
    return 0;
}

/* report why the client stopped */
void _fault_bp()
{
    switch (bp_kind) {
    case BP_STEP:
        dis(mon_regs[R_EPC], *PC, 1);
        if (--step_count > 0)
            (*step_func)(BP_STEP);
        break;
    case BP_NONE:
        printf("Unknown breakpoint\n");
        dis(mon_regs[R_EPC], *PC, 1);
        mon_regs[R_EPC] += 4;
        dis(mon_regs[R_EPC], *PC, 1);
        break;
    case BP_PERM:
        printf("Breakpoint\n");
        dis(mon_regs[R_EPC], *PC, 1);
        break;
    case BP_RESUME:
        go();
        /* fall through */
    default:
        bp_panic("_fault_bp");
    }
}

int is_branch(i)
    union mips_instruction i;
{
    switch (i.j_format.opcode) {
    case 0x00: /* special */
        switch (i.r_format.func) {
        case 0x08: /* jr */
        case 0x09: /* jalr */
            return 1;
        }
        return 0;
    case 0x01: /* bcond */
    case 0x02: /* j */
    case 0x03: /* jal */
    case 0x04: /* beq */
    case 0x05: /* bne */
    case 0x06: /* blez */
    case 0x07: /* bgtz */
        return 1;
    case 0x10: /* cop0 */
    case 0x11: /* cop1 */
    case 0x12: /* cop2 */
    case 0x13: /* cop3 */
        switch (i.r_format.rs) {
        case 0x08: /* bc */
            return 1;
        }
        return 0;
    }
    return 0;
}

int is_call(i)
    union mips_instruction i;
{
    switch (i.j_format.opcode) {
    case 0x00: /* special */
        switch (i.r_format.func) {
        case 0x09: /* jalr */
            return 1;
        }
        return 0;
    case 0x03: /* jal */
        return 1;
    case 0x01: /* bcond */
        switch (i.r_format.rt) {
        case 0x10: /* bltzal */
        case 0x11: /* bgezal */
            return 1;
        }
        return 0;
    }
    return 0;
}

/* nonzero if a breakpoint the client will hit is set at addr */
int is_bp(addr)
    unsigned long *addr;
{
    struct bp *bp;

    for (bp = bptable; bp < &bptable[NBREAKS]; bp++) {
        switch (bp->type) {
        case BP_RESUME:
        case BP_STEP:
        case BP_PERM:
            if (bp->addr == addr)
                return 1;
            break;
        default:
            bp_panic("is_bp");
        case BP_NONE:
        case BP_SUSPENDED:
            break;
        }
    }
    return 0;
}

int is_conditional(i)
    union mips_instruction i;
{
    switch (i.j_format.opcode) {
    case 0x01: /* bcond */
    case 0x04: /* beq */
    case 0x05: /* bne */
    case 0x06: /* blez */
    case 0x07: /* bgtz */
        return 1;
    case 0x10: /* cop0 */
    case 0x11: /* cop1 */
    case 0x12: /* cop2 */
    case 0x13: /* cop3 */
        switch (i.r_format.rs) {
        case 0x08: /* bc */
            return 1;
        }
        return 0;
    }
    return 0;
}

unsigned long *branch_target(i, pc)
    union mips_instruction i;
    unsigned long *pc;
{
    short off;

    switch (i.j_format.opcode) {
    case 0x00: /* special */
        switch (i.r_format.func) {
        case 0x08: /* jr */
        case 0x09: /* jalr */
            return (unsigned long *)mon_regs[i.r_format.rs];
        }
        break;
    case 0x02: /* j */
    case 0x03: /* jal */
        return (unsigned long *)(((unsigned long)(pc + 1) & 0xF0000000) | (i.j_format.target << 2));
    case 0x01: /* bcond */
    case 0x04: /* beq */
    case 0x05: /* bne */
    case 0x06: /* blez */
    case 0x07: /* bgtz */
        off = i.i_format.simmediate;
        return pc + off + 1;
    case 0x10: /* cop0 */
    case 0x11: /* cop1 */
    case 0x12: /* cop2 */
    case 0x13: /* cop3 */
        switch (i.r_format.rs) {
        case 0x08: /* bc */
            off = i.i_format.simmediate;
            return pc + off + 1;
        }
        break;
    }
    bp_panic("branch_target");
}

/* lift the breakpoint at addr while the client steps over it */
void suspend_bp(addr)
    unsigned long *addr;
{
    struct bp *bp;

    for (bp = bptable; bp < &bptable[NBREAKS]; bp++) {
        if (bp->type != BP_NONE && bp->addr == addr) {
            switch (bp->type) {
            case BP_STEP:
            case BP_PERM:
                bp->oldtype = bp->type;
                bp->type = BP_SUSPENDED;
                break;
            case BP_SUSPENDED:
            case BP_RESUME:
                bp_panic("suspend_bp");
                break;
            }
        }
    }
}

void bp_error(fmt, a, b)
    char *fmt;
    int a, b;
{
    printf(fmt, a, b);
    printf("\n");
    B_exit(0);
}

void bp_panic(fmt, a, b)
    char *fmt;
    int a, b;
{
    printf(fmt, a, b);
    printf("\n");
    B_exit(0);
}

/* plant the breakpoints and run the client */
void go()
{
    install_bps();
    FlushCache();
    mon_resume(mon_regs);
}
