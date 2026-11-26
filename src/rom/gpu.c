/*
 * WIP: replaces asm/rom/text_3d80.s (GPU / DMA2 driver) and owns its .data
 * (register pointers + strings at 0xDE90; switch its subsegment to .data when linking).
 * 8/11 match. The register pointers are `static volatile`: uopt then knows stores through
 * them cannot change the pointer variables.
 * Open: GPU_dw (18, registers), gpu_send_dma (17), gpu_sync (11: ROM keeps
 * the BG2 timeout test that never fires; this compile constant-folds it away).
 */
#include "common.h"

/* GPU and DMA channel 2 registers */
static volatile unsigned long *GPU_DATA = (unsigned long *)0x1F801810;  /* GP0 */
static volatile unsigned long *GPU_STAT = (unsigned long *)0x1F801814;  /* GP1 */
static volatile unsigned long *DMA2_MADR = (unsigned long *)0x1F8010A0;
static volatile unsigned long *DMA2_BCR = (unsigned long *)0x1F8010A4;
static volatile unsigned long *DMA2_CHCR = (unsigned long *)0x1F8010A8;
static volatile unsigned long *DMA_DPCR = (unsigned long *)0x1F8010F0;
static volatile unsigned long *DMA_DICR = (unsigned long *)0x1F8010F4;

extern int printf();

void func_BFC04260(char *who);
int gpu_sync(void);
void gpu_abort_dma(void);

/* NON_MATCHING: the ROM copies the count into $3 before the loop test; one word shorter here */
void GPU_dw(int x, int y, unsigned long w, unsigned long h, unsigned long *src)
{
    unsigned long n;
    int i;

    i = 0x100000;
    while (!(*GPU_STAT & 0x04000000)) {
        if (i-- == 0)
            func_BFC04260("GPU_dw");
    }
    *GPU_DATA = 0xA0000000;
    *GPU_DATA = (y << 16) | (x & 0xFFFF);
    *GPU_DATA = (h << 16) | (w & 0xFFFF);
    n = (w * h) >> 1;
    while (n--) {
        *GPU_DATA = *src;
        src++;
    }
}

void gpu_send_dma(int x, int y, unsigned long w, unsigned long h, unsigned long *src)
{
    int n;

    n = (w * h) >> 1;
    gpu_sync();
    *GPU_DATA = 0xA0000000;
    *GPU_DATA = (y << 16) | (x & 0xFFFF);
    *GPU_DATA = (h << 16) | (w & 0xFFFF);
    *GPU_STAT = 0x04000002;
    *DMA_DPCR |= 0x800;
    *DMA2_MADR = (unsigned long)src;
    *DMA2_BCR = ((n / 16) << 16) | 0x10;
    *DMA2_CHCR = 0x01000201;
}

void SendGP1Command(unsigned long cmd)
{
    *GPU_STAT = cmd;
}

void func_BFC03F9C(unsigned long cmd)
{
    *GPU_STAT = cmd;
}

void GPU_cw(unsigned long cmd)
{
    gpu_sync();
    *GPU_DATA = cmd;
}

void GPU_cwp(unsigned long *src, unsigned long n)
{
    gpu_sync();
    while (n--) {
        *GPU_DATA = *src;
        src++;
    }
}

void send_gpu_linked_list(unsigned long *list)
{
    printf("0x01(%08x)\n", list);
    gpu_sync();
    *GPU_STAT = 0x04000002;
    *DMA_DICR = 0;
    *DMA_DPCR |= 0x800;
    *DMA2_MADR = (unsigned long)list;
    *DMA2_BCR = 0;
    printf("0x02\n");
    *DMA2_CHCR = 0x01000401;
    printf("0x03\n");
}

void gpu_abort_dma(void)
{
    *DMA2_CHCR = 0x401;
    *GPU_STAT = 0x04000000;
    *GPU_STAT = 0x02000000;
    *GPU_STAT = 0x01000000;
}

unsigned long GetGPUStatus(void)
{
    return *GPU_STAT;
}

int gpu_sync(void)
{
    int i = 0x10000000;

    if (!(*GPU_STAT & 0x60000000)) {
        /* no DMA: wait for "ready to receive command word" */
        while (!(*GPU_STAT & 0x10000000)) {
            if (i-- == 0) {
                func_BFC04260("GPU_sync(FG)");
                return -1;
            }
        }
        return 0;
    }
    while (*DMA2_CHCR & 0x01000000) {
        if (i-- == 0) {
            func_BFC04260("GPU_sync(BG)");
            return -1;
        }
    }
    i = 0x100000;
    while (!(*GPU_STAT & 0x04000000))
        ;
    /* sic: the timeout test sits after the wait loop, so it never fires */
    if (i-- == 0) {
        func_BFC04260("GPU_sync(BG2)");
        return -1;
    }
    *GPU_STAT = 0x04000000;
    return 0;
}

void func_BFC04260(char *who)
{
    printf("%s timeout: gp1=%08x\n", who, *GPU_STAT);
    gpu_abort_dma();
}
