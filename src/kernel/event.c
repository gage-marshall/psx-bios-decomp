/*
 * interrupt queues, root counters, events, threads,
 * syscall + default IRQ handlers; -signed and owns kernel .data 0x6D40..0x6DC0.
 * 39/39 match with the 2.11 compiler (init_timer: unsigned short params, signed test of n).
 * Lessons: file-only data must be static (uopt then keeps it in a variable register);
 * $v0/$v1 in the ROM usually means a local variable, $t6+ an expression temp.
 */
#include "common.h"

/* Kernel: interrupt queues, root counters, events, threads, syscall and default handlers. */

struct INTRQ {
    struct INTRQ *next;
    int (*func2)();
    int (*func1)();
    int pad;
};

struct EvCB {
    unsigned long class;
    long status, spec, mode;
    int (*func)();
    long pad[2];
};

struct TCB {
    long status, mode;
    unsigned long reg[32];      /* 0x08 */
    unsigned long epc, hi, lo, sr, cause;   /* 0x88.. */
    long pad[9];
};

struct PCB {
    struct TCB *current;
};

struct rcnt {                   /* root counter registers, 0x10 apart */
    unsigned short count, pad0;
    unsigned short mode, pad1;
    unsigned short target, pad2;
    long pad3;
};

#define EvStUNUSED 0x0000
#define EvStWAIT   0x1000
#define EvStACTIVE 0x2000
#define EvStALREADY 0x4000
#define EvMdINTR   0x1000
#define EvMdNOINTR 0x2000

extern void ReturnFromException(void);
extern void A_SystemErrorUnresolvedException(void);
extern void k_syscall0(int n, struct TCB *tcb);

extern struct INTRQ **excb_table;   /* ExCB: queue heads, 8 bytes per priority */
extern struct PCB *pcb_table;
extern struct TCB *tcb_table;
extern unsigned long tcb_size;
extern struct EvCB *evcb_table;
extern unsigned long evcb_size;

extern long rcnt_autoack[4];          /* root counter auto-ack */
extern long irq_autoack[11];         /* IRQ auto-ack */
extern volatile long kdelay_scratch;

void DeliverEvent(unsigned long class, long spec);
void delay4(void);
int rcnt0_handler(void);
int rcnt1_handler(void);
int rcnt2_handler(void);
int rcnt3_handler(void);
void rcnt0_ack(void);
void rcnt1_ack(void);
void rcnt2_ack(void);
void rcnt3_ack(void);
int syscall_handler(void);
int deliver_irq_events(void);

static volatile long *irq_regs = (long *)0x1F801070;            /* I_STAT, I_MASK */
static volatile struct rcnt *rcnt_regs = (struct rcnt *)0x1F801100;
static long rcnt_irq_bits[4] = { 0x10, 0x20, 0x40, 0x01 };           /* IRQ bit per counter */
struct INTRQ rcnt_intrq[4] = {
    { 0, (int (*)())rcnt0_ack, rcnt0_handler, 0 },
    { 0, (int (*)())rcnt1_ack, rcnt1_handler, 0 },
    { 0, (int (*)())rcnt2_ack, rcnt2_handler, 0 },
    { 0, (int (*)())rcnt3_ack, rcnt3_handler, 0 },
};
struct INTRQ irq_event_intrq = { 0, 0, deliver_irq_events, 0 };
struct INTRQ syscall_intrq = { 0, 0, syscall_handler, 0 };

int SysEnqIntRP(int prio, struct INTRQ *q)
{
    struct INTRQ **head;
    struct INTRQ *old;

    head = (struct INTRQ **)((char *)excb_table + prio * 8);
    old = *head;
    *head = q;
    q->next = old;
    return 0;
}

struct INTRQ *SysDeqIntRP(int prio, struct INTRQ *q)
{
    struct INTRQ **head;
    struct INTRQ *prev, *p;

    head = (struct INTRQ **)((char *)excb_table + prio * 8);
    if ((p = *head) == NULL)
        return NULL;
    if (p == q) {
        *head = p->next;
        return p;
    }
    if (p->next == NULL)
        return NULL;
    while (p != q && p->next != NULL) {
        prev = p;
        p = p->next;
    }
    if (p == q) {
        prev->next = p->next;
        return p;
    }
    return NULL;
}

void EnqueueTimerAndVblankIrqs(int prio)
{
    volatile struct rcnt *t;
    int i;

    t = rcnt_regs;
    irq_regs[1] &= ~0x71;
    delay4();
    for (i = 0; i < 4; i++) {
        rcnt_autoack[i] = 1;
        SysEnqIntRP(prio, &rcnt_intrq[i]);
    }
    for (i = 0; i != 3; i++, t++) {
        t->mode = 0;
        delay4();
        t->target = 0;
        t->count = 0;
        delay4();
    }
}

long ChangeClearRCnt(int n, long flag)
{
    long old;

    old = rcnt_autoack[n];
    rcnt_autoack[n] = flag;
    return old;
}

/*
 * Root counter specs (libapi RCntCnt0..2). The original macro is unparenthesised,
 * so `n == RCNT(1)` parses as `(n == 0xF2000000) | 1` and is always true: counters
 * 0, 1 and 2 all take the first branch. Kept as found.
 */
#define RCNT(i) 0xF2000000 | (i)

int init_timer(unsigned short n, unsigned short target, long flags)
{
    volatile struct rcnt *t;
    int mode;

    if ((int)n >= 3)            /* unsigned short promotes to unsigned here: the ROM compares signed */
        return 0;
    t = &rcnt_regs[n];
    t->mode = 0;
    t->target = target;
    mode = 0x48;
    if (n == RCNT(0) || n == RCNT(1)) {
        if (flags & 0x10)
            mode = 0x49;
        if (!(flags & 1))
            mode |= 0x100;
    } else if (n == RCNT(2)) {
        if (!(flags & 1))
            mode = 0x248;
    }
    if (flags & 0x1000)
        mode |= 0x10;
    t->mode = mode;
    return 1;
}

unsigned short get_timer(int n)
{
    n &= 0xFFFF;
    if (n >= 3)
        return 0;
    return rcnt_regs[n].count;
}

int enable_timer_irq(int n)
{
    volatile long *I;

    I = irq_regs;
    n &= 0xFFFF;
    I[1] |= rcnt_irq_bits[n];
    if (n >= 3)
        return 0;
    return 1;
}

int disable_timer_irq(int n)
{
    volatile long *I;

    I = irq_regs;
    n &= 0xFFFF;
    I[1] &= ~rcnt_irq_bits[n];
    return 1;
}

int restart_timer(int n)
{
    n &= 0xFFFF;
    if (n >= 3)
        return 0;
#ifdef BIOS_DTLH2000
    rcnt_regs[n].target = 0;    /* the DTL-H2000 kernel clears the target, not the count */
#else
    rcnt_regs[n].count = 0;
#endif
    return 1;
}

int rcnt0_handler(void)
{
    volatile long *I;

    I = irq_regs;
    if (!(I[1] & 0x10) || !(I[0] & 0x10))
        return 0;
    DeliverEvent(0xF2000000, 2);
    return 1;
}

int rcnt1_handler(void)
{
    volatile long *I;

    I = irq_regs;
    if (!(I[1] & 0x20) || !(I[0] & 0x20))
        return 0;
    DeliverEvent(0xF2000001, 2);
    return 1;
}

int rcnt2_handler(void)
{
    volatile long *I;

    I = irq_regs;
    if (!(I[1] & 0x40) || !(I[0] & 0x40))
        return 0;
    DeliverEvent(0xF2000002, 2);
    return 1;
}

int rcnt3_handler(void)
{
    volatile long *I;

    I = irq_regs;
    if (!(I[1] & 1) || !(I[0] & 1))
        return 0;
    DeliverEvent(0xF2000003, 2);
    return 1;
}

void rcnt0_ack(void)
{
    if (rcnt_autoack[0]) {
        irq_regs[0] = ~0x10;
        ReturnFromException();
    }
}

void rcnt1_ack(void)
{
    if (rcnt_autoack[1]) {
        irq_regs[0] = ~0x20;
        ReturnFromException();
    }
}

void rcnt2_ack(void)
{
    if (rcnt_autoack[2]) {
        irq_regs[0] = ~0x40;
        ReturnFromException();
    }
}

void rcnt3_ack(void)
{
    if (rcnt_autoack[3]) {
        irq_regs[0] = ~1;
        ReturnFromException();
    }
}

/* syscall exception handler */
int syscall_handler(void)
{
    struct PCB *pcb;
    struct TCB *tcb;

    pcb = pcb_table;
    tcb = pcb->current;
    switch (tcb->cause & 0x3C) {
    case 0:                     /* interrupt: not ours */
        return 0;
    case 0x20:                  /* syscall */
        tcb->epc += 4;
        switch (tcb->reg[4]) {
        case 0:
            break;
        case 1:                 /* EnterCriticalSection */
            if ((tcb->sr & 0x404) == 0x404)
                tcb->reg[2] = 1;
            else
                tcb->reg[2] = 0;
            tcb->sr &= ~0x404;
            break;
        case 2:                 /* ExitCriticalSection */
            tcb->sr |= 0x404;
            break;
        case 3:                 /* ChangeThreadSubFunction */
            pcb->current = (struct TCB *)tcb->reg[5];
            tcb->reg[2] = 1;
            break;
        default:
#ifndef BIOS_DTLH2000
            DeliverEvent(0xF0000010, 0x4000);   /* unknown syscall (not reported on the DTL-H2000) */
#endif
            break;
        }
        ReturnFromException();
    }
    DeliverEvent(0xF0000010, 0x1000);
    A_SystemErrorUnresolvedException();
}

void EnqueueSyscallHandler(int prio)
{
    SysEnqIntRP(prio, &syscall_intrq);
}

void DeliverEvent(unsigned long class, long spec)
{
    struct EvCB *e, *end;

    end = evcb_table + evcb_size / sizeof(struct EvCB);
    for (e = evcb_table; e < end; e++) {
        if (e->status == EvStACTIVE && class == e->class && spec == e->spec) {
            if (e->mode == EvMdNOINTR)
                e->status = EvStALREADY;
            else if (e->mode == EvMdINTR && e->func != NULL)
                (*e->func)();
        }
    }
}

void UnDeliverEvent(unsigned long class, long spec)
{
    struct EvCB *e, *end;

    e = evcb_table;
    end = e + evcb_size / sizeof(struct EvCB);
    for (; e < end; e++)
        if (e->status == EvStALREADY && class == e->class && spec == e->spec && e->mode == EvMdNOINTR)
            e->status = EvStACTIVE;
}

int get_free_EvCB_slot(void)
{
    struct EvCB *e, *end;

    end = evcb_table + evcb_size / sizeof(struct EvCB);
    for (e = evcb_table; e < end; e++)
        if (e->status == EvStUNUSED)
            return e - evcb_table;
    return -1;
}

long OpenEvent(unsigned long class, long spec, long mode, int (*func)())
{
    struct EvCB *e;
    int i;

    e = evcb_table;
    if ((i = get_free_EvCB_slot()) == -1)
        return -1;
    e += i;
    e->class = class;
    e->spec = spec;
    e->mode = mode;
    e->func = func;
    e->status = EvStWAIT;
    return i | 0xF1000000;
}

int CloseEvent(unsigned long ev)
{
    ev &= 0xFFFF;
    evcb_table[ev].status = EvStUNUSED;
    return 1;
}

int WaitEvent(unsigned long ev)
{
    volatile struct EvCB *e;

    ev &= 0xFFFF;
    e = &evcb_table[ev];
    if (e->status == EvStALREADY) {
        e->status = EvStACTIVE;
        return 1;
    }
    if (e->status != EvStACTIVE)
        return 0;
    while (e->status != EvStALREADY)
        ;
    e->status = EvStACTIVE;
    return 1;
}

int TestEvent(unsigned long ev)
{
    struct EvCB *e;

    ev &= 0xFFFF;
    e = &evcb_table[ev];
    if (e->status == EvStALREADY) {
        e->status = EvStACTIVE;
        return 1;
    }
    return 0;
}

int EnableEvent(unsigned long ev)
{
    struct EvCB *e;

    ev &= 0xFFFF;
    e = &evcb_table[ev];
    if (e->status != EvStUNUSED)
        e->status = EvStACTIVE;
    return 1;
}

int DisableEvent(unsigned long ev)
{
    struct EvCB *e;

    ev &= 0xFFFF;
    e = &evcb_table[ev];
    if (e->status != EvStUNUSED)
        e->status = EvStWAIT;
    return 1;
}

int get_free_TCB_slot(void)
{
    struct TCB *t, *end;

    end = tcb_table + tcb_size / sizeof(struct TCB);
    for (t = tcb_table; t < end; t++)
        if (t->status == 0x1000)
            return t - tcb_table;
    return -1;
}

long OpenTh(unsigned long pc, unsigned long sp, unsigned long gp)
{
    int i;
    struct TCB *t;

    t = tcb_table;
    if ((i = get_free_TCB_slot()) == -1)
        return -1;
    t += i;
    t->status = 0x4000;
    t->mode = 0x1000;
    t->epc = pc;
    t->reg[29] = sp;
    t->reg[30] = sp;
    t->reg[28] = gp;
    return i | 0xFF000000;
}

int CloseTh(unsigned long th)
{
    th &= 0xFFFF;
    tcb_table[th].status = 0x1000;
    return 1;
}

void ChangeTh(unsigned long th)
{
    th &= 0xFFFF;
    k_syscall0(3, &tcb_table[th]);
}

/* kernel-private memcpy / bzero */
unsigned char *kmemcpy(unsigned char *src, unsigned char *dst, int n)
{
    unsigned char *s;

    if (src == NULL)
        return NULL;
    s = src;
    while (n > 0) {
        n--;
        *dst++ = *src++;
    }
    return s;
}

char *kbzero(char *p, int n)
{
    char *s;

    if (p == NULL || n <= 0)
        return NULL;
    s = p;
    while (n > 0) {
        n--;
        *p++ = 0;
    }
    return s;
}

#define IRQ_EVENT(bit, class) \
    if (irq_regs[1] & irq_regs[0] & (bit)) \
        DeliverEvent((class), 0x1000)

/* default interrupt handler (unused copy) */
int default_irq_handler_copy(void)
{
    long *p;
    int i, mask;

    IRQ_EVENT(0x004, 0xF0000003);
    IRQ_EVENT(0x200, 0xF0000009);
    IRQ_EVENT(0x002, 0xF0000002);
    IRQ_EVENT(0x400, 0xF000000A);
    IRQ_EVENT(0x100, 0xF000000B);
    IRQ_EVENT(0x001, 0xF0000001);
    IRQ_EVENT(0x010, 0xF0000005);
    IRQ_EVENT(0x020, 0xF0000006);
    IRQ_EVENT(0x040, 0xF0000006);
    IRQ_EVENT(0x080, 0xF0000008);
    IRQ_EVENT(0x008, 0xF0000004);
    mask = 0;
    for (i = 0, p = irq_autoack; i != 11; i++, p++)
        if (*p)
            mask |= 1 << i;
    irq_regs[0] = ~mask;
    return 0;
}

int deliver_irq_events(void)
{
    long *p;
    int i, mask;

    IRQ_EVENT(0x004, 0xF0000003);
    IRQ_EVENT(0x200, 0xF0000009);
    IRQ_EVENT(0x002, 0xF0000002);
    IRQ_EVENT(0x400, 0xF000000A);
    IRQ_EVENT(0x100, 0xF000000B);
    IRQ_EVENT(0x001, 0xF0000001);
    IRQ_EVENT(0x010, 0xF0000005);
    IRQ_EVENT(0x020, 0xF0000006);
    IRQ_EVENT(0x040, 0xF0000006);
    IRQ_EVENT(0x080, 0xF0000008);
    IRQ_EVENT(0x008, 0xF0000004);
    mask = 0;
    for (i = 0, p = irq_autoack; i != 11; i++, p++)
        if (*p)
            mask |= 1 << i;
    irq_regs[0] = ~mask;
    return 0;
}

void InitDefInt(int prio)
{
    int i;

    for (i = 0; i < 11; i++)
        irq_autoack[i] = 0;
    SysEnqIntRP(prio, &irq_event_intrq);
}

void SetIrqAutoAck(int irq, long flag)
{
    irq_autoack[irq] = flag;
}

#ifndef BIOS_DTLH2000   /* the DTL-H2000 links delay4 in another object, after this one */
/* short delay: four writes */
void delay4(void)
{
    volatile long *p;

    p = &kdelay_scratch;
    *p = 0;
    *p = 0;
    *p = 0;
    *p = 0;
}
#endif
