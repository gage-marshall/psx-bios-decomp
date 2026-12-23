#include "common.h"
#include "devboard.h"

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
extern void post_code(int step);         /* boot progress (POST) */
extern unsigned long get_sr(void);
extern void set_sr(unsigned long sr);
extern void copy_kernel(void);
extern void copy_a_table(void);
extern void alloc_excb(int n);
extern void alloc_evcb(int n);
extern void alloc_pcb_tcb(int a, int n);
extern void parse_system_cnf(char *cnf, int *conf, char *bootfile);
extern void cd_open_events(void);
extern void clear_user_ram(void);
extern void cd_reset_exec(struct EXEC *exec, int a, int b);

extern char cd_sector_buf[0x800];      /* SYSTEM.CNF buffer */
extern struct EXEC exec_record;
extern char boot_file[];           /* boot file name */
extern int conf_tcbs;              /* TCBs */
extern int conf_evcbs;              /* EvCBs */
extern unsigned long conf_stack;    /* stack top */
extern int ioabort_jmpbuf[];            /* ioabort jmp_buf */
extern int tty_flag;              /* tty flag */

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
#if defined(BIOS_DTLH2000) || defined(ROM_V1)
extern int Exec(struct EXEC *exec, int argc, char **argv);
#endif
#ifdef BIOS_DTLH2000
void boot_error();
void mon_boot();
extern void mon_loop(char *prompt, int flag);   /* the ROM monitor's command loop */
extern void color_bars(void);
extern void cdfs_init(void);
extern void sn_debug_init(void), sn_debug_halt(void);
extern int B_close(int fd);
extern int mon_jmpbuf[];                /* the monitor's jmp_buf */
#else
void boot_error(int code);
#endif
void run_shell();     /* called without an argument */
int exp_preboot_present(void);
int exp_shell_present(void);
void exp_preboot(void);
void exp_shell(void);

void SetMem(int mbytes)
{
    volatile unsigned long *ram = (unsigned long *)0x1F801060;
    unsigned long v;

#if defined(BIOS_DTLH2000) || defined(ROM_V1)
    switch (mbytes) {
    case 2:
        *ram = 0x880;
        goto ok;
    case 8:
        *ram = 0xB80;
#else
    v = *ram & ~0x700;
    switch (mbytes) {
    case 2:
        *ram = v;
        goto ok;
    case 8:
        *ram = v | 0x300;
#endif
    ok:
        *(int *)0x60 = mbytes;
        printf("Change effective memory : %d MBytes\n", mbytes);
        break;
    default:
        printf("Effective memory must be 2/8 MBytes\n", mbytes);
        break;
    }
}

#if !defined(BIOS_DTLH2000) && !defined(ROM_V1)
void ioabort_raw(int code)
{
    longjmp(ioabort_jmpbuf, code);
}

#endif
void GetConf(int *evcb, int *tcb, unsigned long *stack)
{
    *stack = conf_stack;
    *evcb = conf_evcbs;
    *tcb = conf_tcbs;
}

void SetConf(int evcb, int tcb, unsigned long stack)
{
    conf_stack = stack;
    conf_evcbs = evcb;
    conf_tcbs = tcb;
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

#ifdef BIOS_DTLH2000
void boot_system(char *cnf, char *exe)
{
    int fd, n;
    int unused[2];
    volatile int i;

    post_code(1);
    set_sr(get_sr() & ~0x401);
    post_code(2);
    copy_kernel();
    post_code(9);
    copy_a_table();
    init_a0_b0_c0_vectors();
    C_AdjustA0Table();
    C_InstallExceptionHandlers();
    B_ResetEntryInt();
    post_code(0xA);
    IRQ_CLEAR();
    C_InstallDevices(tty_flag);
    printf(kernel_banner);
    post_code(0xB);
    printf(kernel_setup_msg);
    C_SysInitMemory(0xA000E000, 0x2000);
    alloc_excb(4);
    C_EnqueueSyscallHandler(0);
    C_InitDefInt(3);
    alloc_evcb(16);
    alloc_pcb_tcb(1, 4);
    C_EnqueueTimerAndVblankIrqs(1);
    if (setjmp(mon_jmpbuf))
        boot_error();
    post_code(0xC);
    printf(bootstrap_banner);
    _96_init();
    if ((fd = B_open(cnf, 1)) >= 0) {
        printf(setup_file_msg, cnf);
        if ((n = B_read(fd, cd_sector_buf, 0x800)) == 0) {
            memcpy(&conf_tcbs, default_conf, 12);
            strcpy(boot_file, exe);
        } else {
            cd_sector_buf[n] = '\0';
            B_close(fd);
            parse_system_cnf(cd_sector_buf, &conf_tcbs, boot_file);
        }
    } else {
        *(char *)0x180 = '\0';
        memcpy(&conf_tcbs, default_conf, 12);
        strcpy(boot_file, exe);
    }
    kernel_setup();
    printf(boot_file_msg, boot_file);
    if (Load(boot_file, &exec_record) == 0)
        boot_error();
    printf("EXEC:PC0(%08x)  T_ADDR(%08x)  T_SIZE(%08x)\n", exec_record.pc0, exec_record.t_addr, exec_record.t_size);
    printf(boot_addr_msg, exec_record.pc0, conf_stack);
    exec_record.s_addr = conf_stack;
    exec_record.s_size = 0;
    EnterCriticalSection();
    for (i = 0; i < 200000; i++)
        i = i;
    Exec(&exec_record, 1, 0);
    printf("End of Main\n");
    for (;;)
        ;
}
#else
void boot_system(char *cnf, char *exe)
{
    int fd, n;

    post_code(1);
    set_sr(get_sr() & ~0x401);
    SPU_MUTE();
    post_code(2);
    copy_kernel();
    post_code(3);
    copy_a_table();
    init_a0_b0_c0_vectors();
    C_AdjustA0Table();
    C_InstallExceptionHandlers();
    B_ResetEntryInt();
    post_code(4);
    SPU_MUTE();
    IRQ_CLEAR();
    C_InstallDevices(tty_flag);
    post_code(5);
    printf(kernel_banner);
    post_code(6);
    SPU_MUTE();
#ifndef ROM_V1
    memcpy(&conf_tcbs, default_conf, 12);
#endif
    printf(kernel_setup_msg);
    C_SysInitMemory(0xA000E000, 0x2000);
    alloc_excb(4);
    C_EnqueueSyscallHandler(0);
    C_InitDefInt(3);
#ifdef ROM_V1
    alloc_evcb(16);             /* the defaults, before SYSTEM.CNF is read */
    alloc_pcb_tcb(1, 4);
#else
    alloc_evcb(conf_evcbs);
    alloc_pcb_tcb(1, conf_tcbs);
#endif
    C_EnqueueTimerAndVblankIrqs(1);
    SPU_MUTE();
    if (setjmp(ioabort_jmpbuf))
        boot_error(0x385);
    post_code(7);
    run_shell();
    post_code(8);
    IRQ_CLEAR();
    _96_init();
    if (setjmp(ioabort_jmpbuf))
        boot_error(0x399);
    if (exp_shell_present() == 1)
        exp_shell();
    printf(bootstrap_banner);
    if (setjmp(ioabort_jmpbuf))
        boot_error(0x386);
    post_code(9);
    if (setjmp(ioabort_jmpbuf))
        boot_error(0x387);
    if ((fd = B_open(cnf, 1)) >= 0) {
        printf(setup_file_msg, cnf);
        if (setjmp(ioabort_jmpbuf))
            boot_error(0x38F);
        if ((n = B_read(fd, cd_sector_buf, 0x800)) == 0) {
            memcpy(&conf_tcbs, default_conf, 12);
            strcpy(boot_file, exe);
        } else {
            cd_sector_buf[n] = '\0';
            B_close(fd);
            if (setjmp(ioabort_jmpbuf))
                boot_error(0x390);
            parse_system_cnf(cd_sector_buf, &conf_tcbs, boot_file);
        }
    } else {
        if (setjmp(ioabort_jmpbuf))
            boot_error(0x391);
        *(char *)0x180 = '\0';
        memcpy(&conf_tcbs, default_conf, 12);
        strcpy(boot_file, exe);
    }
    if (setjmp(ioabort_jmpbuf))
        boot_error(0x388);
    kernel_setup();
    printf(boot_file_msg, boot_file);
    if (setjmp(ioabort_jmpbuf))
        boot_error(0x389);
#ifndef ROM_V1
    clear_user_ram();
#endif
    if (Load(boot_file, &exec_record) == 0)
        boot_error(0x38A);
    printf("EXEC:PC0(%08x)  T_ADDR(%08x)  T_SIZE(%08x)\n", exec_record.pc0, exec_record.t_addr, exec_record.t_size);
    printf(boot_addr_msg, exec_record.pc0, conf_stack);
    exec_record.s_addr = conf_stack;
    exec_record.s_size = 0;
    printf("                S_ADDR(%08x)  S_SIZE(%08)\n", conf_stack, 0);
    EnterCriticalSection();
    if (setjmp(ioabort_jmpbuf))
        boot_error(0x38B);
#ifdef ROM_V1
    Exec(&exec_record, 1, 0);
#else
    cd_reset_exec(&exec_record, 1, 0);      /* reset the CD drive first (cdexec.c) */
#endif
    printf("End of Main\n");
    boot_error(0x38C);
}
#endif

#ifndef BIOS_DTLH2000
void _boot(void)
{
    SPU_MUTE();
    set_sr(get_sr() & ~0x401);
    copy_kernel();
    copy_a_table();
    init_a0_b0_c0_vectors();
    C_AdjustA0Table();
    C_InstallExceptionHandlers();
    IRQ_CLEAR();
    C_InstallDevices(tty_flag);
    printf(kernel_banner);
    post_code(6);
    C_SysInitMemory(0xA000E000, 0x2000);
    alloc_excb(4);
    C_EnqueueSyscallHandler(0);
    C_InitDefInt(3);
    alloc_evcb(conf_evcbs);
    alloc_pcb_tcb(1, conf_tcbs);
    C_EnqueueTimerAndVblankIrqs(1);
    printf(boot_file_msg, boot_file);
    if (setjmp(ioabort_jmpbuf))
        boot_error(0x386);
    _96_init();
    if (setjmp(ioabort_jmpbuf))
        boot_error(0x389);
#ifndef ROM_V1
    clear_user_ram();
#endif
    if (Load(boot_file, &exec_record) == 0)
        boot_error(0x38A);
    printf("EXEC:PC0(%08x)  T_ADDR(%08x)  T_SIZE(%08x)\n", exec_record.pc0, exec_record.t_addr, exec_record.t_size);
    printf(boot_addr_msg, exec_record.pc0, conf_stack);
    exec_record.s_addr = conf_stack;
    exec_record.s_size = 0;
    printf("                S_ADDR(%08x)  S_SIZE(%08)\n", conf_stack, 0);
    EnterCriticalSection();
    if (setjmp(ioabort_jmpbuf))
        boot_error(0x38B);
#ifdef ROM_V1
    Exec(&exec_record, 1, 0);
#else
    cd_reset_exec(&exec_record, 1, 0);      /* reset the CD drive first (cdexec.c) */
#endif
    printf("End of Main\n");
    boot_error(0x38C);
}
#endif

#ifdef BIOS_DTLH2000
/* boot by the DIP switch: 0 the CD, 1 the SN debugger, 2 the ROM monitor */
void boot_main(void)
{
    int mode;
    int dip;

    color_bars();
    /* The self-assignments keep the final volatile reads in a result register. */
    switch (mode = DIP_SWITCH) {
    case 0:
        tty_flag = 0;
        boot_cdrom();
        dip = DIP_SWITCH;
        dip = dip;
        break;
    case 1:
        mon_boot(1);
        dip = DIP_SWITCH;
        dip = dip;
        break;
    case 2:
        mon_boot(0);
        dip = DIP_SWITCH;
        dip = dip;
        break;
    default:
        post_code(mode);
        dip = DIP_SWITCH;
        dip = dip;
        break;
    case 3:
        break;
    }
    for (;;)
        ;
}
#else
void boot_main(void)
{
    post_code(0xF);
    SPU_MUTE();
    if (exp_preboot_present() == 1)
        exp_preboot();
    post_code(0xE);
    tty_flag = 0;
    boot_cdrom();
}
#endif

void kernel_setup(void)
{
    printf(kernel_setup_msg);
    C_SysInitMemory(0xA000E000, 0x2000);
    alloc_excb(4);
    C_EnqueueSyscallHandler(0);
    C_InitDefInt(3);
    alloc_evcb(conf_evcbs);
    alloc_pcb_tcb(1, conf_tcbs);
    C_EnqueueTimerAndVblankIrqs(1);
    cd_open_events();
}

#ifdef BIOS_DTLH2000
void boot_error()
{
    post_code(0xF);
    printf("Error\n");
    mon_boot();
}

/* start the ROM monitor (sn: under the SN debugger, with the message window as console) */
void mon_boot(sn)
    int sn;
{
    post_code(1);
    set_sr(get_sr() & ~0x401);
    copy_kernel();
    copy_a_table();
    init_a0_b0_c0_vectors();
    C_AdjustA0Table();
    C_InstallExceptionHandlers();
    B_ResetEntryInt();
    post_code(2);
    IRQ_CLEAR();
    if (sn == 1) {
        tty_flag = 0;
        C_InstallDevices(0);
    } else {
        tty_flag = 1;
        C_InstallDevices(1);
    }
    post_code(0xC);
    printf(kernel_banner);
    post_code(0xB);
    *(char *)0x180 = '\0';
    memcpy(&conf_tcbs, default_conf, 12);
    strcpy(boot_file, "cdrom:");
    strcat(boot_file, exe_name);
    printf(kernel_setup_msg);
    C_SysInitMemory(0xA000E000, 0x2000);
    alloc_excb(4);
    C_EnqueueSyscallHandler(0);
    C_InitDefInt(3);
    alloc_evcb(conf_evcbs);
    alloc_pcb_tcb(1, conf_tcbs);
    C_EnqueueTimerAndVblankIrqs(1);
    if (setjmp(mon_jmpbuf))
        boot_error();
    post_code(0xC);
    cdfs_init();
    post_code(0xD);
    printf(monitor_banner);
    if (sn == 1) {
        sn_debug_init();
        B_close(1);
        B_open("mwin00:", 2);
        sn_debug_halt();
    } else
        mon_loop("PSX>", 1);
}
#else
void boot_error(int code)
{
    post_code(0xF);
    SystemError('B', code);
}
#endif

int dev_err(void)
{
    return -1;
}

int dev_ok(void)
{
    return 0;
}

void set_tty_flag(int flag)
{
    tty_flag = flag;
}

#ifndef BIOS_DTLH2000   /* no shell or expansion ROM on the DTL-H2000 */
/* copy the shell from ROM to RAM and run it */
/*
 * SCPH-5903 (the 1 MB Video CD model) is NOT built from different source here: its ROM is
 * SCPH-5501's v2.2 build with this function's memcpy immediates edited in the binary, so that it
 * copies the shell from the second half of the ROM:
 *
 *     memcpy((void *)0x80030000, (void *)0xBFC80000, 0x4DFF0);
 *
 * The edit left `lui a1, 0xBFC8; ori a1, a1, 0`. No C gives that pair: every spelling of
 * 0xBFC80000 reaches as1 as `li`, which it assembles to the `lui` alone (docs/matching.md).
 * So the build does what Sony did: it compiles the statement below for SCPH-5903 too, and
 * tools/binpatch.py then changes four bytes of the built ROM segment (configure.py's
 * BIN_PATCHES; each byte is checked to be the compiled one first). This is the one place where
 * the build post-processes compiler output.
 */
void run_shell(int arg)
{
    memcpy((void *)0x80030000, (void *)0xBFC18000, 0x67FF0);
    FlushCache();
    ((void (*)(int))0x80030000)(arg);
}

static char license_text[] = "Licensed by Sony Computer Entertainment Inc.";

/* expansion ROM (parallel port) present? */
int exp_preboot_present(void)
{
    char *p, *q;

    p = (char *)0x1F000084;
    q = license_text;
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
    q = license_text;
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
#endif
