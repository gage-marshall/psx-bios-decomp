/*
 * WIP: replaces asm/kernel/text_10f20.s (interrupt queues, root counters, events, threads,
 * syscall + default IRQ handlers; -signed) and owns kernel .data 0x6D40..0x6DC0.
 * 34/39. Open: EnqueueTimerAndVblankIrqs (s-register order), init_timer (2 off: the flags copy is scheduled before the branch, not in its delay slot; the ROM tests counters with an unparenthesised RCNT macro), UnDeliverEvent,
 * the two default IRQ handlers.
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
extern void func_00000650(int n, struct TCB *tcb);

extern struct INTRQ **D_A0000100;   /* ExCB: queue heads, 8 bytes per priority */
extern struct PCB *D_A0000108;
extern struct TCB *D_A0000110;
extern unsigned long D_A0000114;
extern struct EvCB *D_A0000120;
extern unsigned long D_A0000124;

extern long D_8600[4];          /* root counter auto-ack */
extern long D_8610[11];         /* IRQ auto-ack */
extern volatile long D_863C;

void DeliverEvent(unsigned long class, long spec);
void func_000027A0(void);
int func_00001794(void);
int func_000017F4(void);
int func_00001858(void);
int func_000018BC(void);
void func_00001920(void);
void func_00001958(void);
void func_00001990(void);
void func_000019C8(void);
int func_00001A00(void);
int func_00002458(void);

static volatile long *D_00006D40 = (long *)0x1F801070;            /* I_STAT, I_MASK */
static volatile struct rcnt *D_00006D44 = (struct rcnt *)0x1F801100;
static long D_00006D48[4] = { 0x10, 0x20, 0x40, 0x01 };           /* IRQ bit per counter */
struct INTRQ D_00006D58[4] = {
    { 0, (int (*)())func_00001920, func_00001794, 0 },
    { 0, (int (*)())func_00001958, func_000017F4, 0 },
    { 0, (int (*)())func_00001990, func_00001858, 0 },
    { 0, (int (*)())func_000019C8, func_000018BC, 0 },
};
struct INTRQ D_00006D98 = { 0, 0, func_00002458, 0 };
struct INTRQ D_00006DA8 = { 0, 0, func_00001A00, 0 };

int SysEnqIntRP(int prio, struct INTRQ *q)
{
    struct INTRQ **head;
    struct INTRQ *old;

    head = (struct INTRQ **)((char *)D_A0000100 + prio * 8);
    old = *head;
    *head = q;
    q->next = old;
    return 0;
}

struct INTRQ *SysDeqIntRP(int prio, struct INTRQ *q)
{
    struct INTRQ **head;
    struct INTRQ *prev, *p;

    head = (struct INTRQ **)((char *)D_A0000100 + prio * 8);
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
    struct INTRQ *q;
    long *ack;
    volatile struct rcnt *t;
    int i;

    t = D_00006D44;
    D_00006D40[1] &= ~0x71;
    func_000027A0();
    i = 0;
    for (q = D_00006D58, ack = D_8600; q != &D_00006D58[4]; q++, ack++) {
        *ack = 1;
        SysEnqIntRP(prio, q);
    }
    for (i = 0; i != 3; i++, t++) {
        t->mode = 0;
        func_000027A0();
        t->target = 0;
        t->count = 0;
        func_000027A0();
    }
}

long ChangeClearRCnt(int n, long flag)
{
    long old;

    old = D_8600[n];
    D_8600[n] = flag;
    return old;
}

/*
 * Root counter specs (libapi RCntCnt0..2). The original macro is unparenthesised,
 * so `n == RCNT(1)` parses as `(n == 0xF2000000) | 1` and is always true: counters
 * 0, 1 and 2 all take the first branch. Kept as found.
 */
#define RCNT(i) 0xF2000000 | (i)

int init_timer(int n, int target, long flags)
{
    volatile struct rcnt *t;
    int mode;

    n &= 0xFFFF;
    target &= 0xFFFF;
    if (n >= 3)
        return 0;
    t = &D_00006D44[n];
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
    return D_00006D44[n].count;
}

int enable_timer_irq(int n)
{
    volatile long *I;

    I = D_00006D40;
    n &= 0xFFFF;
    I[1] |= D_00006D48[n];
    if (n >= 3)
        return 0;
    return 1;
}

int disable_timer_irq(int n)
{
    volatile long *I;

    I = D_00006D40;
    n &= 0xFFFF;
    I[1] &= ~D_00006D48[n];
    return 1;
}

int restart_timer(int n)
{
    n &= 0xFFFF;
    if (n >= 3)
        return 0;
    D_00006D44[n].count = 0;
    return 1;
}

int func_00001794(void)
{
    volatile long *I;

    I = D_00006D40;
    if (!(I[1] & 0x10) || !(I[0] & 0x10))
        return 0;
    DeliverEvent(0xF2000000, 2);
    return 1;
}

int func_000017F4(void)
{
    volatile long *I;

    I = D_00006D40;
    if (!(I[1] & 0x20) || !(I[0] & 0x20))
        return 0;
    DeliverEvent(0xF2000001, 2);
    return 1;
}

int func_00001858(void)
{
    volatile long *I;

    I = D_00006D40;
    if (!(I[1] & 0x40) || !(I[0] & 0x40))
        return 0;
    DeliverEvent(0xF2000002, 2);
    return 1;
}

int func_000018BC(void)
{
    volatile long *I;

    I = D_00006D40;
    if (!(I[1] & 1) || !(I[0] & 1))
        return 0;
    DeliverEvent(0xF2000003, 2);
    return 1;
}

void func_00001920(void)
{
    if (D_8600[0]) {
        D_00006D40[0] = ~0x10;
        ReturnFromException();
    }
}

void func_00001958(void)
{
    if (D_8600[1]) {
        D_00006D40[0] = ~0x20;
        ReturnFromException();
    }
}

void func_00001990(void)
{
    if (D_8600[2]) {
        D_00006D40[0] = ~0x40;
        ReturnFromException();
    }
}

void func_000019C8(void)
{
    if (D_8600[3]) {
        D_00006D40[0] = ~1;
        ReturnFromException();
    }
}

/* syscall exception handler */
int func_00001A00(void)
{
    struct PCB *pcb;
    struct TCB *tcb;

    pcb = D_A0000108;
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
            DeliverEvent(0xF0000010, 0x4000);
            break;
        }
        ReturnFromException();
    }
    DeliverEvent(0xF0000010, 0x1000);
    A_SystemErrorUnresolvedException();
}

void EnqueueSyscallHandler(int prio)
{
    SysEnqIntRP(prio, &D_00006DA8);
}

void DeliverEvent(unsigned long class, long spec)
{
    struct EvCB *e, *end;

    end = D_A0000120 + D_A0000124 / sizeof(struct EvCB);
    for (e = D_A0000120; e < end; e++) {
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

    end = D_A0000120 + D_A0000124 / sizeof(struct EvCB);
    for (e = D_A0000120; e < end; e++)
        if (e->status == EvStALREADY && class == e->class && spec == e->spec && e->mode == EvMdNOINTR)
            e->status = EvStACTIVE;
}

int get_free_EvCB_slot(void)
{
    struct EvCB *e, *end;

    end = D_A0000120 + D_A0000124 / sizeof(struct EvCB);
    for (e = D_A0000120; e < end; e++)
        if (e->status == EvStUNUSED)
            return e - D_A0000120;
    return -1;
}

long OpenEvent(unsigned long class, long spec, long mode, int (*func)())
{
    struct EvCB *e;
    int i;

    e = D_A0000120;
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
    D_A0000120[ev].status = EvStUNUSED;
    return 1;
}

int WaitEvent(unsigned long ev)
{
    volatile struct EvCB *e;

    ev &= 0xFFFF;
    e = &D_A0000120[ev];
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
    e = &D_A0000120[ev];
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
    e = &D_A0000120[ev];
    if (e->status != EvStUNUSED)
        e->status = EvStACTIVE;
    return 1;
}

int DisableEvent(unsigned long ev)
{
    struct EvCB *e;

    ev &= 0xFFFF;
    e = &D_A0000120[ev];
    if (e->status != EvStUNUSED)
        e->status = EvStWAIT;
    return 1;
}

int get_free_TCB_slot(void)
{
    struct TCB *t, *end;

    end = D_A0000110 + D_A0000114 / sizeof(struct TCB);
    for (t = D_A0000110; t < end; t++)
        if (t->status == 0x1000)
            return t - D_A0000110;
    return -1;
}

long OpenTh(unsigned long pc, unsigned long sp, unsigned long gp)
{
    int i;
    struct TCB *t;

    t = D_A0000110;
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
    D_A0000110[th].status = 0x1000;
    return 1;
}

void ChangeTh(unsigned long th)
{
    th &= 0xFFFF;
    func_00000650(3, &D_A0000110[th]);
}

/* kernel-private memcpy / bzero */
unsigned char *func_00002114(unsigned char *src, unsigned char *dst, int n)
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

char *func_00002150(char *p, int n)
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
    if (I[1] & I[0] & (bit)) \
        DeliverEvent((class), 0x1000)

/* default interrupt handler (unused copy) */
int func_0000218C(void)
{
    volatile long *I;
    long *p;
    int i, mask;

    I = D_00006D40;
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
    for (i = 0, p = D_8610; i != 11; i++, p++)
        if (*p)
            mask |= 1 << i;
    I[0] = ~mask;
    return 0;
}

int func_00002458(void)
{
    volatile long *I;
    long *p;
    int i, mask;

    I = D_00006D40;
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
    for (i = 0, p = D_8610; i != 11; i++, p++)
        if (*p)
            mask |= 1 << i;
    I[0] = ~mask;
    return 0;
}

void InitDefInt(int prio)
{
    int i;

    for (i = 0; i < 11; i++)
        D_8610[i] = 0;
    SysEnqIntRP(prio, &D_00006D98);
}

void SetIrqAutoAck(int irq, long flag)
{
    D_8610[irq] = flag;
}

/* short delay: four writes */
void func_000027A0(void)
{
    volatile long *p;

    p = &D_863C;
    *p = 0;
    *p = 0;
    *p = 0;
    *p = 0;
}
