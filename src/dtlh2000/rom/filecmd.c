/*
 * DTL-H2000 ROM monitor: the file commands (load and run an executable, read a file or CD
 * sectors into memory, list / change directory, delete / undelete, format, rename).
 */
#include "common.h"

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

struct DIRENTRY {
    char name[20];
    long attr;
    long size;
    struct DIRENTRY *next;
    long head;
    char system[4];
};

struct EXEC {
    unsigned long pc0, gp0, t_addr, t_size, d_addr, d_size, b_addr, b_size;
    unsigned long s_addr, s_size, sp, fp, gp, ret, base;
};

extern int printf();
extern int strlen();
extern char *strcpy();
extern int Load(char *name, struct EXEC *exec);
extern int Exec(struct EXEC *exec, int argc, char **argv);
extern int B_open(char *name, int mode);
extern int B_read(int fd, void *buf, int n);
extern int B_close(int fd);
extern int B_cd(char *path);
extern struct DIRENTRY *B_firstfile(char *pattern, struct DIRENTRY *d);
extern struct DIRENTRY *B_nextfile(struct DIRENTRY *d);
extern int B_delete(char *name);
extern int B_undelete(char *name);
extern int B_format(char *dev);
extern int B_rename(char *old, char *new);
extern void C_set_card_find_mode(int mode);
extern char ctype[];

extern struct EXEC exec_record;
extern unsigned long mon_regs[];        /* the client's registers */

#define REG_GP 28
#define REG_SP 29
#define REG_PC 32

/* lo file [sp]: load an executable for the monitor to run */
int cmd_load(struct cmdline *c)
{
    unsigned long sp;
    unsigned long i;
    char *p;

    if (c->argc < 2) {
        printf("usage: <command> file-name [sp value]\n");
        return;
    }
    if (c->argc < 3)
        sp = 0x801FFFF0;
    else
        sp = c->argv[1].val;
    if (Load(c->argv[0].str, &exec_record) == 1) {
        mon_regs[REG_GP] = exec_record.gp0;
        mon_regs[REG_PC] = exec_record.pc0;
        exec_record.s_addr = sp;
        mon_regs[REG_SP] = sp;
        exec_record.s_size = 0;
        p = (char *)exec_record.b_addr;
        for (i = 0; i < exec_record.b_size; i++)
            *p = 0;             /* (sic): p is never advanced */
    }
}

/* load an executable and run it */
int cmd_exec(struct cmdline *c)
{
    unsigned long sp;

    if (c->argc < 2) {
        printf("usage: <command> file-name [sp value]\n");
        return;
    }
    if (c->argc < 3)
        sp = 0x801FFFF0;
    else
        sp = c->argv[1].val;
    if (Load(c->argv[0].str, &exec_record) == 1) {
        mon_regs[REG_GP] = exec_record.gp0;
        mon_regs[REG_PC] = exec_record.pc0;
        exec_record.s_addr = sp;
        mon_regs[REG_SP] = sp;
        exec_record.s_size = 0;
        Exec(&exec_record, 1, 0);
    }
}

/* read a file into memory, unit bytes at a time */
int cmd_readfile(struct cmdline *c)
{
    int unit;
    char *addr;
    int total;
    int fd;

    if (c->argc < 3) {
        printf("usage: <command> file-name address [unit]\n");
        return;
    }
    if (c->argc == 4)
        unit = c->argv[2].val;
    else
        unit = 0x800;
    addr = (char *)c->argv[1].val;
    total = 0;
    fd = B_open(c->argv[0].str, 1);
    while (B_read(fd, addr, unit) == unit) {
        printf("*");
        addr += unit;
        total += unit;
    }
    B_close(fd);
    printf("DONE\nsize=%d(hex:%08x) bytes\n", total, total);
}

/* read sectors from a file into memory, 0x800 bytes each */
int cmd_readsect(struct cmdline *c)
{
    unsigned long n;
    char *addr;
    int fd;
    unsigned long i;
    int unused[2];

    if (c->argc < 3) {
        printf("usage: <command> file-name address [sectors]\n");
        return;
    }
    if (c->argc == 4)
        n = c->argv[2].val;
    else
        n = 0x800;
    addr = (char *)c->argv[1].val;
    fd = B_open(c->argv[0].str, 1);
    for (i = 0; i < n; i++) {
        printf("*");
        B_read(fd, addr, 0x800);
        addr += 0x800;
    }
    B_close(fd);
    printf("DONE\nsector=%d(hex:%08x)\n", n, n);
}

#define isprint(c) ((ctype + 1)[(unsigned char)(c)] & 0x97)

/* list the files matching a pattern (default cdrom:*) */
/* NON_MATCHING: path sits at 0x54($sp) instead of 0x4C: the ROM's temporaries area below the
   locals is 8 bytes smaller (as in the DTL-H2000's CdromIoIrqFunc1); the code is the same */
int cmd_dir(struct cmdline *c)
{
    struct DIRENTRY d;
    char path[132];
    int n;
    char *p;

    if (c->argc < 2)
        strcpy(path, "cdrom:*");
    else
        strcpy(path, c->argv[0].str);
    printf("List of files\n");
    if (B_firstfile(path, &d) == &d) {
        printf("----------------------------------------------------------------------\n");
        printf(" #  name                      size      hex           head      hex \n");
        printf("----------------------------------------------------------------------\n");
        n = 1;
        do {
            for (p = d.name; *p; p++)
                if (!isprint(*p))
                    *p = ' ';
            if (strlen(d.name) != 0) {
                printf("%03d:%-16s", n, d.name);
                printf("  %12d(%8x) %c%12d(%8x)\n", d.size, d.size,
                       d.attr == 0xA0 ? '*' : ' ', d.head, d.head);
                n++;
            }
        } while (B_nextfile(&d) == &d);
        printf("----------------------------------------------------------------------\n");
    } else
        printf("no file\n");
}

int cmd_cd(struct cmdline *c)
{
    if (c->argc >= 2)
        B_cd(c->argv[0].str);
    printf("Chaneg current dir : %s\n", c->argv[0].str);      /* (sic) */
}

int cmd_delete(struct cmdline *c)
{
    if (c->argc >= 2) {
        printf("Delete file : %s\n", c->argv[0].str);
        B_delete(c->argv[0].str);
    }
}

int cmd_undelete(struct cmdline *c)
{
    if (c->argc >= 2) {
        printf("Undelete file : %s\n", c->argv[0].str);
        B_undelete(c->argv[0].str);
    }
}

int cmd_format(struct cmdline *c)
{
    if (c->argc >= 2) {
        printf("Format device : %s\n", c->argv[0].str);
        B_format(c->argv[0].str);
    }
}

int cmd_rename(struct cmdline *c)
{
    if (c->argc >= 3) {
        printf("Rename file : %s -> %s\n", c->argv[0].str, c->argv[1].str);
        B_rename(c->argv[0].str, c->argv[1].str);
    }
}

/* list deleted files (as cmd_dir, with the card driver finding them) */
int cmd_dirdel(struct cmdline *c)
{
    printf("List of deleted files\n");
    C_set_card_find_mode(1);
    cmd_dir(c);
    C_set_card_find_mode(0);
}
