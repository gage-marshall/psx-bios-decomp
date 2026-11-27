/*
 * DTL-H2000: the ROM monitor's top level ("PSX>" prompt): mon_loop (entered from mon_boot,
 * rom/main.c) and running a command line, from the prompt or from a file (fiload.c). The
 * commands themselves are in monitor.c.
 */
#include "common.h"

#define NUSERCMD 20
#define NREGS 40

struct arg {
    int val;
    char *str;
};

struct cmdline {
    int argc;
    int cmdno;
    int unused;
    char *name;
    void (*func)();
    struct arg argv[3];
};

struct cmd {
    char *name;
    void (*func)();
};

extern int setjmp(void *buf);
extern void EnterCriticalSection(void);
extern void ExitCriticalSection(void);
extern char *strcpy();
extern char *mon_getline();
extern int cmd_parse();
extern void clear_bps(void);

extern struct cmdline cmdline;
extern char cmd_linebuf[];
extern struct cmd usercmds[NUSERCMD];
extern int mon_regs[NREGS];
extern int mon_jmpbuf[];
extern int dis_next;            /* (unsigned long * in dis.c) */
extern int dump_addr_b, dump_addr_h, dump_addr_w;
extern int cd_errno;

void mon_cmdloop(char *prompt);

/* init: first entry (clear the user commands, addresses, registers and breakpoints) */
void mon_loop(char *prompt, int init)
{
    int i;

    cd_errno = 0;
    if (init == 1) {
        for (i = 0; i < NUSERCMD; i++)
            usercmds[i].name = NULL;
        EnterCriticalSection();
        dis_next = 0xA0040000;
        dump_addr_b = 0xA0040000;
        dump_addr_h = 0xA0040000;
        dump_addr_w = 0xA0040000;
        for (i = 0; i < NREGS; i++)
            mon_regs[i] = 0;
        clear_bps();
    }
    setjmp(mon_jmpbuf);         /* errors come back here */
    EnterCriticalSection();
    mon_cmdloop(prompt);
}

void mon_cmdloop(char *prompt)
{
    for (;;) {
        mon_getline(cmd_linebuf, prompt, 1);
        if (cmd_parse() == -1)
            continue;
        ExitCriticalSection();
        (*cmdline.func)(&cmdline);
        EnterCriticalSection();
    }
}

void mon_exec(char *line)
{
    strcpy(cmd_linebuf, line);
    if (cmd_parse() != -1)
        (*cmdline.func)(&cmdline);
}
