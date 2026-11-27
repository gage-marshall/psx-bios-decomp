#include "common.h"

/*
 * PS-X ROM monitor Ver.2.3 (DTL-H2000): command line parser, line editor with history, and the
 * monitor's own commands. Every command gets the parsed command line (struct cmdline).
 */

extern int printf();
extern int strlen();
extern int strcmp();
extern char *strcpy();
extern char *strcat();
extern char *strncpy();
extern void *memcpy();
extern int toupper();
extern int B_getchar();
extern void B_putchar();
extern void B_putc();
extern void B_exit();
extern int B_AddDrv();
extern int B_RemoveDevice();
extern void FlushCache();
extern void longjmp();
extern int mon_call();
extern void mon_syscall();
extern int get_sr();
extern int get_cause();
extern void kernel_setup();
extern void boot_system();
extern void set_tty_flag();
extern void post_code();
extern void C_KernelRedirect();
extern void sn_debug_halt();      /* qdebug: hand the target to the remote debugger */
extern void func_BFC03CF0();      /* disassembler */
extern void func_BFC05188();      /* breakpoint handling */
extern void func_BFC05360();
extern void cmd_ds();
extern char ctype[];

#define isspace(c) ((ctype + 1)[(unsigned char)(c)] & 8)
#define isdigit(c) ((ctype + 1)[(unsigned char)(c)] & 4)
#define isxdigit(c) ((ctype + 1)[(unsigned char)(c)] & 0x44)

#define MAXARGS 3
#define NUSERCMD 20
#define LINEMAX 48
#define NHISTORY 10

struct arg {
    int val;                    /* the argument read as a hex number */
    char *str;
};

struct cmdline {
    int argc;
    int cmdno;
    int unused;
    char *name;
    void (*func)();
    struct arg argv[MAXARGS];
};

struct cmd {
    char *name;
    void (*func)();
};

extern struct cmdline cmdline;
extern char cmd_linebuf[];
extern struct cmd usercmds[NUSERCMD];
extern char usercmd_names[NUSERCMD][21];
extern struct cmd cmdtab[];
extern char cmd_history[NHISTORY][50];
extern int history_next;
extern int history_cur;
extern int mon_jmpbuf[];
extern int mon_regs[];
extern unsigned long tcb_size;
extern unsigned long evcb_size;
extern int conf_tcbs;
extern int conf_evcbs;
extern int conf_stack;
extern int tty_flag;
extern char cnf_name[];
extern char exe_name[];

struct tcb {
    int status;
    int mode;
    int regs[40];               /* r0-r31, epc, hi, lo, sr, cause, ... */
};
extern struct tcb **pcb_table;

int cmd_parse();
int atoh();
void line_redraw();
char *mon_getline();
void history_save();
char *history_recall();

int cmd_lookup()
{
    int i;
    struct cmd *p;

    cmdline.func = 0;
    cmdline.cmdno = -1;
    for (i = 0, p = usercmds; i < NUSERCMD; i++, p++) {
        if (strcmp(p->name, cmdline.name) == 0) {
            cmdline.func = p->func;
            cmdline.cmdno = i;
            return i;
        }
    }
    for (i = 0; cmdtab[i].name; i++) {
        if (strcmp(cmdtab[i].name, cmdline.name) == 0) {
            cmdline.func = cmdtab[i].func;
            cmdline.cmdno = i;
            return i;
        }
    }
    return -1;
}

int cmd_parse()
{
    int i;
    int n;
    char *s;
    char *p;
    char *q;
    int c;

    s = cmd_linebuf;
    for (i = 0; i < MAXARGS; i++) {
        cmdline.argv[i].val = 0;
        cmdline.argv[i].str = 0;
    }
    cmdline.argc = 0;
    n = 0;
    while (*s && isspace(*s))
        s++;
    if (*s == '\0')
        return -1;
    cmdline.name = s;
    p = s;
    while (*p && !isspace(*p))
        p++;
    if (*p != '\0') {
        *p++ = '\0';
        while (*p && isspace(*p))
            p++;
        if (*p != '\0') {
            for (i = 0; i < MAXARGS; i++) {
                q = p;
                while (*p && !isspace(*p))
                    p++;
                c = *p;
                *p++ = '\0';
                n++;
                cmdline.argv[i].val = atoh(q);
                cmdline.argv[i].str = q;
                if (c == '\0')
                    goto done;
                while (*p && isspace(*p))
                    p++;
                if (*p == '\0')
                    goto done;
            }
        }
    }
done:
    cmdline.argc = n + 1;
    return cmd_lookup();
}

int atoh(s)
    char *s;
{
    int v;
    int c;
    int d;

    v = 0;
    while (*s && isxdigit(*s)) {
        c = toupper(*s);
        if (isdigit(*s))
            d = '0';
        else
            d = 'A' - 10;
        v = v * 16 + c - d;
        s++;
    }
    return v;
}

void cmd_call(c)
    struct cmdline *c;
{
    int jb[12];
    int adr;

    adr = c->argv[0].val;
    if (c->argc >= 2)
        mon_regs[32] = adr;
    FlushCache();
    mon_call(mon_regs, jb);
    FlushCache();
}

void line_redraw(buf, prompt)
    char *buf;
    char *prompt;
{
    char *p;

    B_putc('\r', 1);
    B_putc(0x1B, 1);
    B_putc('[', 1);
    B_putc('K', 1);
    B_putc('\r', 1);
    for (p = prompt; *p; p++)
        B_putc(*p, 1);
    for (p = buf; *p; p++)
        B_putc(*p, 1);
}

#define ADDCHAR(ch) \
    if (strlen(buf) <= LINEMAX) { \
        B_putchar(ch); \
        *p++ = (ch); \
    } else \
        B_putchar(7)

char *mon_getline(buf, prompt, again)
    char *buf;
    char *prompt;
    char again;
{
    int unused[2];
    char *p;
    char *q;
    int c;
    int n;

    *buf = '\0';
    history_cur = history_next;
    p = buf;
    if (again)
        line_redraw(buf, prompt);
    else
        for (q = prompt; *q; q++)
            B_putchar(*q);
    for (;;) {
        c = B_getchar();
        switch (c) {
        case 3:                 /* ^C */
            *buf = '\0';
        case '\r':
            if (strlen(buf) <= LINEMAX) {
                B_putchar('\n');
                *p = '\n';
            } else
                B_putchar(7);
            *p = '\0';
            if (strlen(buf) > 0)
                history_save(buf);
            return buf;
        case 1:
        case '\b':
            if (buf < p) {
                *--p = '\0';
                B_putc('\b', 1);
                B_putc(' ', 1);
                B_putc('\b', 1);
            }
            break;
        case 5:
        case '\t':
            for (n = 15 - (p - buf) % 15; n > 0; n--) {
                ADDCHAR(' ');
            }
            *p = '\0';
            break;
        case 0x15:              /* ^U */
            *buf = '\0';
            p = buf;
            line_redraw(buf, prompt);
            break;
        case 0x19:              /* ^Y */
            B_exit(0);
        case 2:                 /* ^B */
        case 0x10:              /* ^P */
            p = history_recall(buf);
            line_redraw(buf, prompt);
            break;
        default:
            ADDCHAR(c);
            *p = '\0';
            break;
        }
    }
}

void history_save(s)
    char *s;
{
    memcpy(cmd_history[history_next], s, strlen(s) + 1);
    if (++history_next >= NHISTORY)
        history_next = 0;
}

char *history_recall(buf)
    char *buf;
{
    if (--history_cur < 0)
        history_cur = NHISTORY - 1;
    memcpy(buf, cmd_history[history_cur], strlen(cmd_history[history_cur]) + 1);
    return buf + strlen(cmd_history[history_cur]);
}

char *helpmsg[] = {
    "help\t\t\t\tdisplay user commands",
    "help2\t\t\t\tdisplay commands for hardware test",
    "...........................",
    "re/restart/exit/quit\t\treset debug monitor",
    "...........................",
    "dr [<reg>]\t\t\tdump stored register",
    "sr [<reg>]\t\t\tset stored register",
    "ds\t\t\t\tshow stored status and cause register",
    "...........................",
    "ca/call [<adr>]\t\tcall program",
    "go [<adr>]\t\t\texecute program with break point",
    "...........................",
    "dw/dh/db <adr> [<nt>]\t\tdump memory (word/half-word/byte)",
    "sw/sh/sb <adr>\t\t\tset  memory (word/half-word/byte)",
    "fw/fh/fb <adr> <data> [<cnt>]\tfill memory (word/half-word/byte)",
    "...........................",
    "di/dis <addr>\t\t\tdisassemble memory contents",
    "...........................",
    "bp <adr>\t\t\tset break poiner",
    "ub <num>\t\t\tcancel break point",
    "step/s/Step/S\t\t\tstep execution",
    "cont/c\t\t\t\tcontinue breaked program",
    "...........................",
    "qdebug\t\t\t\tstart remote debugger",
    "...........................",
    "dir/udir <drive>\t\tshow file list",
    "cd\t\t\t\tchange default directory of dir/udir",
    "del/undel/ren/format\t\tfor writabe file system",
    "...........................",
    "exec <file> <sp>\t\tload and execute a PS-X EXE file",
    "load <file> <addr>\t\tload a PS-X EXE file",
    "read <file> <addr>\t\tload a binary file",
    "sector <file> <addr> [<cnt>]\tload <cnt> sectors of a file",
    "...........................",
    "dc\t\t\t\tdisplay kernel configuration",
    "sc <ev> <tcb> <sp> \t\tchange kernel configuration",
    "mem <Mbyte>\t\t\tchange/display effective memory size",
    "sd/ad/dd\t\t\tdevice driver management",
    "showcom/addcom/delcom\t\tuser command management",
};

char *help2msg[] = {
    "mem1/mem2 <adr> <size>\t\ttest main memory",
    "pad1/pad2\t\t\tdispaly controle pad status",
    "cb\t\t\t\tdisplay color bar",
    "led <pat>\t\t\tchange LED pattern",
    "dip\t\t\t\tdisplay DIP switch patter",
    "fc\t\t\t\tflush I-cache",
    "dbc/dhc/dwc\t\t\tdump memory continuously",
    "sbc/shc/swc\t\t\tdump memory continuously",
    "stop\t\t\t\tstop CD drive",
};

/* NON_MATCHING: the ROM tests the loop with `slti i,39`; ours becomes `bne i,$s5` with 39 kept in a sixth saved register (8 bytes longer) */
void cmd_help(c)
    struct cmdline *c;
{
    int i;

    for (i = 0; i < 39; i++) {
        if (i != 0 && i % 20 == 0) {
            printf("------  Push any key  ------");
            B_getchar();
            printf("\n");
        }
        printf("%s\n", helpmsg[i]);
    }
    if (i % 20 > 16) {
        printf("------  Push any key  ------");
        B_getchar();
        printf("\n");
    }
    printf("\nKEY FUNCTION\n");
    printf("Control-b\tpast input buffer (recent 10 line)\n");
    printf("Control-h\tback-space 1 character\n");
    printf("Control-i\ttaburation\n");
}

/* NON_MATCHING: the ROM keeps a dead `i = 0` and ends the strength-reduced loop with `sltu`; ours ends it with `bne` (one instruction shorter) */
void cmd_help2(c)
    struct cmdline *c;
{
    int i;
    char **p;

    for (i = 0; i < 9; i++)
        printf("%s\n", help2msg[i]);
}

void mon_exception()
{
    int i;
    struct tcb *tcb;
    int cause;
    unsigned long *epc;

    tcb = *pcb_table;
    cause = tcb->regs[36];
    epc = (unsigned long *)tcb->regs[32];
    for (i = 0; i < 40; i++)
        mon_regs[i] = (*pcb_table)->regs[i];
    if ((cause & 0x3C) == 0x24 && ((*(unsigned long *)tcb->regs[32] >> 16) & 0x3FF) == 0xF1) {
        func_BFC05188();
        func_BFC05360();
    } else {
        printf("interrupted!!\n");
        func_BFC03CF0(epc, *epc, 1);
        cmd_ds();
    }
    longjmp(mon_jmpbuf, 1);
}

void cmd_hot()
{
    longjmp(mon_jmpbuf, 1);
}

void cmd_exit()
{
    cmd_hot();
}

void mon_set_jmpbuf(jb)
    int *jb;
{
    memcpy(mon_jmpbuf, jb, 0x30);
}

void cmd_syscall(c)
    struct cmdline *c;
{
    int n;

    printf("execute system call\n");
    if (c->argc == 0)
        n = 0;
    else
        switch (c->argv[0].val) {
        case 0:
            n = 0;
            break;
        case 1:
            n = 1;
            break;
        case 2:
            n = 2;
            break;
        case 3:
            n = 3;
            break;
        default:
            return;
        }
    mon_syscall(n);
}

void cmd_dc0(c)
    struct cmdline *c;
{
    printf("sr:%08x  cr:%08x\n", get_sr(), get_cause());
}

void usercmd_show(i)
    int i;
{
    if (usercmds[i].name)
        printf("%03d:%s\t%08x\n", i, usercmds[i].name, usercmds[i].func);
}

void cmd_showcom(c)
    struct cmdline *c;
{
    int i;

    printf("Show user commands\n");
    if (c->argc < 2) {
        for (i = 0; i < NUSERCMD; i++)
            usercmd_show(i);
    } else {
        i = c->argv[0].val;
        if (usercmds[i].name)
            usercmd_show(i);
        else
            printf("no such user command\n");
    }
}

void cmd_addcom(c)
    struct cmdline *c;
{
    int i;

    if (c->argc < 3) {
        printf("usage:<command> command-name entry-address\n");
        return;
    }
    for (i = 0; i < NUSERCMD; i++)
        if (usercmds[i].name == 0)
            break;
    if (i >= NUSERCMD) {
        printf("no space to add a command\n");
        return;
    }
    strncpy(usercmd_names[i], c->argv[0].str, 20);
    usercmds[i].name = usercmd_names[i];
    usercmds[i].func = (void (*)())c->argv[1].val;
}

void cmd_delcom(c)
    struct cmdline *c;
{
    int i;

    if (c->argc < 2) {
        printf("usage:<command> command-name\n");
        return;
    }
    for (i = 0; i < NUSERCMD; i++)
        if (strcmp(usercmds[i].name, c->argv[0].str) == 0)
            break;
    if (i >= NUSERCMD) {
        printf("no such a command\n");
        return;
    }
    strncpy(usercmd_names[i], "", 20);
    usercmds[i].name = 0;
    usercmds[i].func = 0;
}

void cmd_dc(c)
    struct cmdline *c;
{
    unsigned long nev;
    unsigned long ntcb;

    ntcb = tcb_size / 0xC0;
    nev = evcb_size / 0x1C;
    printf("EVENT = %08x\n", nev, conf_evcbs);
    printf("TCB   = %08x\n", ntcb, conf_tcbs);
    printf("STACK = %08x\n", conf_stack);
}

void cmd_sc(c)
    struct cmdline *c;
{
    if (c->argc < 2) {
        printf("Usage:<command> <EvCB> <TCB> <SP>\n");
        return;
    }
    if (c->argc >= 2)
        conf_evcbs = c->argv[0].val;
    if (c->argc >= 3)
        conf_tcbs = c->argv[1].val;
    if (c->argc >= 4)
        conf_stack = c->argv[2].val;
    printf("Clean up and reconfigure the kernel!\n");
    kernel_setup();
}

void cmd_boot(c)
    struct cmdline *c;
{
    char cnf[80];
    char exe[80];

    if (c->argc >= 2) {
        strcpy(cnf, c->argv[0].str);
        strcpy(exe, c->argv[0].str);
    } else {
        strcpy(cnf, "cdrom");
        strcpy(exe, "cdrom");
    }
    strcat(cnf, ":");
    strcat(cnf, cnf_name);
    strcat(exe, ":");
    strcat(exe, exe_name);
    boot_system(cnf, exe);
}

void cmd_mem(c)
    struct cmdline *c;
{
    int mb;

    if (c->argc < 2) {
        printf("Current effective memory : %d MBytes\n", *(int *)0x60);
        return;
    }
    switch (mb = c->argv[0].val) {
    case 2:
        *(int *)0x1F801060 = 0x880;
        break;
    case 8:
        *(int *)0x1F801060 = 0xB80;
        break;
    case 16:
        *(int *)0x1F801060 = 0xF80;
        break;
    default:
        goto bad;
    }
    *(int *)0x60 = mb;
    printf("Change effective memory : %d MBytes\n", mb);
    return;
bad:
    printf("Effective memory must be 2/8/16 MBytes\n");
}

void cmd_ad(c)
    struct cmdline *c;
{
    char **drv;

    if (c->argc < 2) {
        printf("Usage: <command> driver-addres\n");
        return;
    }
    drv = (char **)c->argv[0].val;
    printf("Add driver %08x (name:%s)\t", drv, *drv);
    if (B_AddDrv(c->argv[0].val) == 0)
        printf("done\n");
    else
        printf("falt\n");
}

void cmd_dd(c)
    struct cmdline *c;
{
    if (c->argc < 2) {
        printf("Usage: <command> device-name\n");
        return;
    }
    printf("Delete driver %s\t", c->argv[0].str);
    if (B_RemoveDevice(c->argv[0].str) == 1)
        printf("done\n");
    else
        printf("falt\n");
}

void cmd_console(c)
    struct cmdline *c;
{
    printf("Setup console device for next boot\n");
    if (c->argc < 2)
        printf("Usage:<command> mode (0:nullcon 1:standard 2:SIO)\n");
    else
        set_tty_flag(c->argv[0].val);
}

void cmd_led(c)
    struct cmdline *c;
{
    if (c->argc >= 2)
        post_code(c->argv[0].val);
    else
        printf("LED:%02x\n", *(unsigned char *)0x1F802042);
}

void cmd_qdebug(c)
    struct cmdline *c;
{
    if (c->argc >= 2)
        C_KernelRedirect(tty_flag);
    else
        C_KernelRedirect(c->argv[0].val);
    sn_debug_halt();
}
