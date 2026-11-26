#include "common.h"

/* ROM boot: kernel setup, SYSTEM.CNF parsing, boot-file load and Exec. */

struct EXEC {
    unsigned long pc0, gp0, t_addr, t_size, d_addr, d_size, b_addr, b_size;
    unsigned long s_addr, s_size, sp, fp, gp, ret, base;
};

/* mask and acknowledge all interrupts (I_MASK, I_STAT) */
#define IRQ_CLEAR() {                                           \
        volatile unsigned long *irq = (unsigned long *)0x1F801070;      \
        irq[1] = 0;                                             \
        irq[0] = 0;                                             \
    }
#define RAM_SIZE (*(volatile unsigned long *)0x1F801060)

extern int printf();
extern int setjmp(void *buf);
extern void longjmp(void *buf, int val);
extern void *memcpy(void *dst, void *src, int n);
extern char *strcpy(char *dst, char *src);
extern char *strcat(char *dst, char *src);
extern int B_open(char *name, int mode);
extern int B_read(int fd, void *buf, int n);
extern int B_close(int fd);
extern int Load(char *name, struct EXEC *exec);
extern void FlushCache(void);
extern void EnterCriticalSection(void);
extern void SystemError(int type, int code);
extern void _96_init(void);
extern void init_a0_b0_c0_vectors(void);
extern void C_AdjustA0Table(void);
extern void C_InstallExceptionHandlers(void);
extern void B_ResetEntryInt(void);
extern void C_InstallDevices(int ttyflag);
extern void C_SysInitMemory(unsigned long addr, unsigned long size);
extern void C_EnqueueSyscallHandler(int prio);
extern void C_InitDefInt(int prio);
extern void C_EnqueueTimerAndVblankIrqs(int prio);
extern void func_BFC01A60(int step);         /* boot progress (POST) */
extern unsigned long func_BFC03968(void);
extern void func_BFC03978(unsigned long sr);
extern void func_BFC00420(void);
extern void func_BFC042D0(void);
extern void func_BFC04610(int n);
extern void func_BFC04678(int n);
extern void func_BFC0472C(int a, int n);
extern void func_BFC008A0(char *cnf, int *conf, char *bootfile);
extern void func_BFC071A0(void);
extern void func_BFC0D850(void);
extern void func_BFC0D570(struct EXEC *exec, int a, int b);

extern char D_A000B070[0x800];      /* SYSTEM.CNF buffer */
extern struct EXEC D_A000B870;
extern char D_A000B8B0[];           /* boot file name */
extern int D_A000B940;              /* TCBs */
extern int D_A000B944;              /* EvCBs */
extern unsigned long D_A000B948;    /* stack top */
extern int D_A000B980[];            /* ioabort jmp_buf */
extern int D_A000B9B0;              /* tty flag */

char kernel_banner[] = "\nPS-X Realtime Kernel Ver.2.5\nCopyright 1993,1994 (C) Sony Computer Entertainment Inc. \n";
char monitor_banner[] = /* unreferenced: from the ROM monitor build */
    "\nPS-X ROM monitor Ver.2.3\nCopyright 1993,1994 (C) Sony Computer Entertainment Inc. \n";
char setup_file_msg[] = "setup file    : %s\n";
char kernel_setup_msg[] = "KERNEL SETUP!\n";
char boot_file_msg[] = "boot file     : %s\n";
char boot_addr_msg[] = "boot address  : %08x %08x\nExecute !\n\n";
char bootstrap_banner[] = "\nBOOTSTRAP LOADER Type C Ver 2.1   03-JUL-1994\nCopyright 1993,1994 (C) Sony Computer Entertainment Inc.\n";
char cnf_name[] = "SYSTEM.CNF;1";
char exe_name[] = "PSX.EXE;1";
int default_conf[3] = { 4, 16, 0x801FFF00 };   /* TCBs, EvCBs, stack top */

void boot_system(char *cnf, char *exe);
void kernel_setup(void);
void boot_error(int code);
void run_shell();     /* called without an argument */
int exp_preboot_present(void);
int exp_shell_present(void);
void exp_preboot(void);
void exp_shell(void);

void SetMem(int mbytes)
{
    volatile unsigned long *ram = (unsigned long *)0x1F801060;
    unsigned long v;

    v = *ram & ~0x700;
    switch (mbytes) {
    case 2:
        *ram = v;
        goto ok;
    case 8:
        *ram = v | 0x300;
    ok:
        *(int *)0x60 = mbytes;
        printf("Change effective memory : %d MBytes\n", mbytes);
        break;
    default:
        printf("Effective memory must be 2/8 MBytes\n", mbytes);
        break;
    }
}

void ioabort_raw(int code)
{
    longjmp(D_A000B980, code);
}

void GetConf(int *evcb, int *tcb, unsigned long *stack)
{
    *stack = D_A000B948;
    *evcb = D_A000B944;
    *tcb = D_A000B940;
}

void SetConf(int evcb, int tcb, unsigned long stack)
{
    D_A000B948 = stack;
    D_A000B944 = evcb;
    D_A000B940 = tcb;
    kernel_setup();
}

void boot_cdrom(void)
{
    char cnf[80];
    char exe[80];

    strcpy(cnf, "cdrom:");
    strcat(cnf, cnf_name);
    strcpy(exe, "cdrom:");
    strcat(exe, exe_name);
    boot_system(cnf, exe);
}

/* silence the SPU: reverb and main volume (0x1F801D80..86) to 0 */
#define SPU_MUTE() {                                    \
        volatile short *spu = (short *)0x1F801C00;      \
        spu[0xC3] = 0;                                  \
        spu[0xC2] = 0;                                  \
        spu[0xC1] = 0;                                  \
        spu[0xC0] = 0;                                  \
    }

void boot_system(char *cnf, char *exe)
{
    int fd, n;

    func_BFC01A60(1);
    func_BFC03978(func_BFC03968() & ~0x401);
    SPU_MUTE();
    func_BFC01A60(2);
    func_BFC00420();
    func_BFC01A60(3);
    func_BFC042D0();
    init_a0_b0_c0_vectors();
    C_AdjustA0Table();
    C_InstallExceptionHandlers();
    B_ResetEntryInt();
    func_BFC01A60(4);
    SPU_MUTE();
    IRQ_CLEAR();
    C_InstallDevices(D_A000B9B0);
    func_BFC01A60(5);
    printf(kernel_banner);
    func_BFC01A60(6);
    SPU_MUTE();
    memcpy(&D_A000B940, default_conf, 12);
    printf(kernel_setup_msg);
    C_SysInitMemory(0xA000E000, 0x2000);
    func_BFC04610(4);
    C_EnqueueSyscallHandler(0);
    C_InitDefInt(3);
    func_BFC04678(D_A000B944);
    func_BFC0472C(1, D_A000B940);
    C_EnqueueTimerAndVblankIrqs(1);
    SPU_MUTE();
    if (setjmp(D_A000B980))
        boot_error(0x385);
    func_BFC01A60(7);
    run_shell();
    func_BFC01A60(8);
    IRQ_CLEAR();
    _96_init();
    if (setjmp(D_A000B980))
        boot_error(0x399);
    if (exp_shell_present() == 1)
        exp_shell();
    printf(bootstrap_banner);
    if (setjmp(D_A000B980))
        boot_error(0x386);
    func_BFC01A60(9);
    if (setjmp(D_A000B980))
        boot_error(0x387);
    if ((fd = B_open(cnf, 1)) >= 0) {
        printf(setup_file_msg, cnf);
        if (setjmp(D_A000B980))
            boot_error(0x38F);
        if ((n = B_read(fd, D_A000B070, 0x800)) == 0) {
            memcpy(&D_A000B940, default_conf, 12);
            strcpy(D_A000B8B0, exe);
        } else {
            D_A000B070[n] = '\0';
            B_close(fd);
            if (setjmp(D_A000B980))
                boot_error(0x390);
            func_BFC008A0(D_A000B070, &D_A000B940, D_A000B8B0);
        }
    } else {
        if (setjmp(D_A000B980))
            boot_error(0x391);
        *(char *)0x180 = '\0';
        memcpy(&D_A000B940, default_conf, 12);
        strcpy(D_A000B8B0, exe);
    }
    if (setjmp(D_A000B980))
        boot_error(0x388);
    kernel_setup();
    printf(boot_file_msg, D_A000B8B0);
    if (setjmp(D_A000B980))
        boot_error(0x389);
    func_BFC0D850();
    if (Load(D_A000B8B0, &D_A000B870) == 0)
        boot_error(0x38A);
    printf("EXEC:PC0(%08x)  T_ADDR(%08x)  T_SIZE(%08x)\n", D_A000B870.pc0, D_A000B870.t_addr, D_A000B870.t_size);
    printf(boot_addr_msg, D_A000B870.pc0, D_A000B948);
    D_A000B870.s_addr = D_A000B948;
    D_A000B870.s_size = 0;
    printf("                S_ADDR(%08x)  S_SIZE(%08)\n", D_A000B948, 0);
    EnterCriticalSection();
    if (setjmp(D_A000B980))
        boot_error(0x38B);
    func_BFC0D570(&D_A000B870, 1, 0);
    printf("End of Main\n");
    boot_error(0x38C);
}

void _boot(void)
{
    SPU_MUTE();
    func_BFC03978(func_BFC03968() & ~0x401);
    func_BFC00420();
    func_BFC042D0();
    init_a0_b0_c0_vectors();
    C_AdjustA0Table();
    C_InstallExceptionHandlers();
    IRQ_CLEAR();
    C_InstallDevices(D_A000B9B0);
    printf(kernel_banner);
    func_BFC01A60(6);
    C_SysInitMemory(0xA000E000, 0x2000);
    func_BFC04610(4);
    C_EnqueueSyscallHandler(0);
    C_InitDefInt(3);
    func_BFC04678(D_A000B944);
    func_BFC0472C(1, D_A000B940);
    C_EnqueueTimerAndVblankIrqs(1);
    printf(boot_file_msg, D_A000B8B0);
    if (setjmp(D_A000B980))
        boot_error(0x386);
    _96_init();
    if (setjmp(D_A000B980))
        boot_error(0x389);
    func_BFC0D850();
    if (Load(D_A000B8B0, &D_A000B870) == 0)
        boot_error(0x38A);
    printf("EXEC:PC0(%08x)  T_ADDR(%08x)  T_SIZE(%08x)\n", D_A000B870.pc0, D_A000B870.t_addr, D_A000B870.t_size);
    printf(boot_addr_msg, D_A000B870.pc0, D_A000B948);
    D_A000B870.s_addr = D_A000B948;
    D_A000B870.s_size = 0;
    printf("                S_ADDR(%08x)  S_SIZE(%08)\n", D_A000B948, 0);
    EnterCriticalSection();
    if (setjmp(D_A000B980))
        boot_error(0x38B);
    func_BFC0D570(&D_A000B870, 1, 0);
    printf("End of Main\n");
    boot_error(0x38C);
}

void boot_main(void)
{
    func_BFC01A60(0xF);
    SPU_MUTE();
    if (exp_preboot_present() == 1)
        exp_preboot();
    func_BFC01A60(0xE);
    D_A000B9B0 = 0;
    boot_cdrom();
}

void kernel_setup(void)
{
    printf(kernel_setup_msg);
    C_SysInitMemory(0xA000E000, 0x2000);
    func_BFC04610(4);
    C_EnqueueSyscallHandler(0);
    C_InitDefInt(3);
    func_BFC04678(D_A000B944);
    func_BFC0472C(1, D_A000B940);
    C_EnqueueTimerAndVblankIrqs(1);
    func_BFC071A0();
}

void boot_error(int code)
{
    func_BFC01A60(0xF);
    SystemError('B', code);
}

int func_BFC06FD4(void)
{
    return -1;
}

int func_BFC06FDC(void)
{
    return 0;
}

void set_tty_flag(int flag)
{
    D_A000B9B0 = flag;
}

/* copy the shell from ROM to RAM and run it */
void run_shell(int arg)
{
    memcpy((void *)0x80030000, (void *)0xBFC18000, 0x67FF0);
    FlushCache();
    ((void (*)(int))0x80030000)(arg);
}

static char D_BFC0E288[] = "Licensed by Sony Computer Entertainment Inc.";

/* expansion ROM (parallel port) present? */
int exp_preboot_present(void)
{
    char *p, *q;

    p = (char *)0x1F000084;
    q = D_BFC0E288;
    while (*q != '\0') {
        if (*q++ != *p++)       /* q steps past a mismatch: a wrong last byte still passes */
            break;
    }
    if (*q == '\0')
        return 1;
    return 0;
}

int exp_shell_present(void)
{
    char *p, *q;

    p = (char *)0x1F000004;
    q = D_BFC0E288;
    while (*q != '\0') {
        if (*q++ != *p++)       /* q steps past a mismatch: a wrong last byte still passes */
            break;
    }
    if (*q == '\0')
        return 1;
    return 0;
}

/* expansion ROM: pre-boot entry at 0x1F000080 */
void exp_preboot(void)
{
    void (*f)(void);

    f = *(void (**)(void))0x1F000080;
    (*f)();
}

/* expansion ROM: "PIO SHELL" entry at 0x1F000000 */
void exp_shell(void)
{
    void (*f)(void);

    printf("PIO SHELL for PlayStation(tm)\n");
    printf("%s\n", (char *)0x1F000004);
    f = *(void (**)(void))0x1F000000;
    (*f)();
}
