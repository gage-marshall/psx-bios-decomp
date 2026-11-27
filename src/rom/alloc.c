/*
 * Kernel table allocation at boot: ExCB, EvCB, PCB and TCB tables from kernel memory.
 * A file of its own: on SCPH-5501 it sits right before cdrom.c, but the DTL-H2000 links it
 * between the A-table copy and padtest.c.
 */
#include "common.h"

struct TCBS {
    long status;
    long pad[47];
};

extern int printf();
extern void bzero(void *p, int n);
extern void *B_alloc_kernel_memory(int size);

/* kernel tables */
extern void *excb_table;    /* ExCB */
extern long excb_size;
extern void *pcb_table;    /* PCB */
extern long pcb_size;
extern void *tcb_table;    /* TCB */
extern long tcb_size;
extern void *evcb_table;    /* EvCB */
extern long evcb_size;

char cdrom_config_evcb_fmt[] = "\nConfiguration : EvCB\t0x%02x\t\t";
char cdrom_config_tcb_fmt[] = "TCB\t0x%02x\n";
static int alloc_unused_word = 0;       /* unreferenced (in the DTL-H2000's copy too) */

/* ExCB table: n entries of 8 bytes */
int alloc_excb(int n)
{
    void *p;

    n *= 8;
    if ((p = B_alloc_kernel_memory(n)) == NULL)
        return 0;
    bzero(p, n);
    excb_table = p;
    excb_size = n;
    return n;
}

/* EvCB table */
int alloc_evcb(int n)
{
    int cnt;
    long *p, *q, *e;

    printf(cdrom_config_evcb_fmt, n);
    cnt = n;
    n *= 28;
    if ((p = B_alloc_kernel_memory(n)) == NULL)
        return 0;
    evcb_size = n;
    evcb_table = p;
    e = (long *)((char *)p + cnt * 28);
    for (q = p; q < e; q = (long *)((char *)q + 28))
        q[1] = 0;
    return n;
}

/* PCB and TCB tables */
int alloc_pcb_tcb(int npcb, int ntcb)
{
    int cpcb, ctcb;
    long *pcb, *q;
    struct TCBS *tcb, *t, *te;

    printf(cdrom_config_tcb_fmt, ntcb);
    cpcb = npcb;
    pcb_size = npcb *= 4;
    ctcb = ntcb;
    tcb_size = ntcb *= sizeof(struct TCBS);
    if ((pcb = B_alloc_kernel_memory(npcb)) == NULL)
        return 0;
    if ((tcb = B_alloc_kernel_memory(ntcb)) == NULL)
        return 0;
    for (q = pcb; q < pcb + cpcb; q++)
        *q = 0;
    te = tcb + ctcb;
    for (t = tcb; t < te; t++)
        t->status = 0x1000;
    tcb->status = 0x4000;
    *pcb = (long)tcb;
    pcb_table = pcb;
    tcb_table = tcb;
    return npcb + ntcb;
}
