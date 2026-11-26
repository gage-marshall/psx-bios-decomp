#include "common.h"

/* Unreferenced in retail: bench tests for the 6-button pad support. */
extern int printf();
extern void EnterCriticalSection(void);
extern void ExitCriticalSection(void);
extern void B_InitPAD2(unsigned char *buf1, int siz1, unsigned char *buf2, int siz2);
extern void B_StartPAD2(void);
extern int B_PAD_init2(unsigned long type, unsigned long *buf);
extern unsigned long B_PAD_dr(void);

void test_pad6_quick(int arg)
{
    int unused[2];  /* dead local: never referenced, but it still takes 8 bytes in the ROM frame */
    volatile int i;
    unsigned char buf1[10];
    unsigned char buf2[10];

    printf("test 6 button PAD (QUICK TYPE)\n");
    B_InitPAD2(buf1, 10, buf2, 10);
    B_StartPAD2();
    for (;;) {
        for (i = 0; i < 10000; i++)
            i = i;
        EnterCriticalSection();
        printf("A: ");
        for (i = 0; i < 10; i++)
            printf("%02x ", buf1[i]);
        printf("\nB: ");
        for (i = 0; i < 10; i++)
            printf("%02x ", buf2[i]);
        printf("\n");
        ExitCriticalSection();
    }
}

void test_pad6_new(int arg)
{
    unsigned long ret;
    unsigned long stock;
    volatile int i;

    printf("test 6 button PAD (NEW)\n");
    stock = -1;
    if (B_PAD_init2(0x20000001, &stock) != 0) {
        for (;;) {
            for (i = 0; i < 100000; i++)
                i = i;
            ret = B_PAD_dr();
            EnterCriticalSection();
            printf("ret:%08x     stock:", ret);
            printf("  %08x", stock);
            printf("\n");
            ExitCriticalSection();
        }
    }
}
