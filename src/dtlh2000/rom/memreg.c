#include "common.h"

/*
 * PS-X ROM monitor (DTL-H2000): the stored registers (dr/sr/ds) and the memory dump, set and fill
 * commands (dw/dh/db, sw/sh/sb, fw/fh/fb and the "continuous" forms that stay on one address).
 */

extern int printf();
extern int strcmp();
extern char *strcpy();
extern char *B_gets();
extern int atoh();
extern char *mon_getline();
extern void func_BFC03CF0();      /* disassembler */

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

extern int mon_regs[NREGS];
extern int regname_set;
extern int dump_addr_w;
extern int dump_addr_h;
extern int dump_addr_b;

void reg_list();
void show_sr();
void show_cr();

/*
 * The ROM keeps these strings at the start of this file's data, ahead of the register name
 * table: they are named arrays, not literals in the functions that print them.
 */
char exc_hi[7][4] = { "Bp", "RI", "CpU", "Ov", "???", "???", "???" };   /* ExcCode 9-15 */
char sr_title[] = "sr: CU   RE  BEV TS  PE  CM  PZ SwC IsC Intr   Sw  KUo IEo KUp IEp KUc IEc\n";
char sr_format[] = "    %d%d%d%d %d   %d   %d   %d   %d   %d   %d  %d   %d%d%d%d%d%d %d%d  %d   %d   %d   %d   %d   %d\n";
char cr_title[] = "cr: BD   CE  IP      Sw  ExcCode\n";
char cr_format[] = "    %d    %d%d  %d%d%d%d%d%d  %d%d  %02d (%s)\n";
char epc_label[] = "epc:";
char bva_format[] = "bva:%08x\n";

char *regname[3][40] = {
    {
        "zero", "at", "v0", "v1", "a0", "a1", "a2", "a3",
        "t0", "t1", "t2", "t3", "t4", "t5", "t6", "t7",
        "s0", "s1", "s2", "s3", "s4", "s5", "s6", "s7",
        "t8", "t9", "k0", "k1", "gp", "sp", "fp", "ra",
        "epc", "hi", "lo", "sr", "cr", 0, 0, 0,
    }, {
        "r0", "r1", "r2", "r3", "r4", "r5", "r6", "r7",
        "r8", "r9", "r10", "r11", "r12", "r13", "r14", "r15",
        "r16", "r17", "r18", "r19", "r20", "r21", "r22", "r23",
        "r24", "r25", "r26", "r27", "gp", "sp", "fp", "r31",
        "epc", "hi", "lo", "sr", "cr", 0, 0, 0,
    }, {
        "zero(0)", "at( 1) ", "v0( 2) ", "v1( 3) ", "a0( 4) ", "a1( 5) ",
        "a2( 6) ", "a3( 7) ", "t0( 8) ", "t1( 9) ", "t2(10) ", "t3(11) ",
        "t4(12) ", "t5(13) ", "t6(14) ", "t7(15) ", "s0(16) ", "s1(17) ",
        "s2(18) ", "s3(19) ", "s4(20) ", "s5(21) ", "s6(22) ", "s7(23) ",
        "t8(24) ", "t9(25) ", "k0(26) ", "k1(27) ", "gp(28) ", "sp(29) ",
        "fp(30) ", "ra(31) ", "pc(epc)", "hi     ", "lo     ", "sr     ",
        "cr     ", 0, 0, 0,
    }
};

int reg_lookup(name)
    char *name;
{
    int i;
    int j;

    for (i = 0; i < NREGS && regname[0][i]; i++)
        for (j = 0; j < 2; j++)
            if (strcmp(regname[j][i], name) == 0) {
                regname_set = j;
                return i;
            }
    return -1;
}

void cmd_sr(c)
    struct cmdline *c;
{
    char buf[128];
    int i;
    int unused;

    if (c->argc == 1) {
        printf("Register:");
        B_gets(buf);
        if (buf[0] == '.')
            return;
    } else
        strcpy(buf, c->argv[0].str);
    for (i = 0; i < NREGS && regname[0][i]; i++)
        if (strcmp(regname[0][i], buf) == 0)
            break;
    if (i == NREGS)
        for (i = 0; i < NREGS && regname[1][i]; i++)
            if (strcmp(regname[1][i], buf) == 0)
                break;
    if (i == NREGS || regname[0][i] == 0) {
        printf("Registr %s is not exist. Check register list.\n", buf);
        for (i = 0; i < NREGS && regname[regname_set][i]; i++) {
            printf("%s\t", regname[regname_set][i]);
            if (i % 8 == 7)
                printf("\n");
        }
        printf("\n");
        return;
    }
    if (i == 0 || i == 1 || i == 26 || i == 27) {
        printf("You cannot set some registrs (zeor,AT,k0,k1)\n");
        return;
    }
    if (c->argc < 3) {
        printf("Now value:\t%08x\n", mon_regs[i]);
        mon_getline(buf, "New value:\t", 0);
        if (buf[0] != '.')
            mon_regs[i] = atoh(buf);
    } else
        mon_regs[i] = c->argv[1].val;
    printf("Set value:\t%08x\n", mon_regs[i]);
}

void cmd_dr(c)
    struct cmdline *c;
{
    int unused;
    int i;
    int n;

    if (c->argc == 1) {
        n = 0;
        for (i = 0; i < NREGS && regname[2][i]; i++) {
            printf("%s=%08x  ", regname[2][i], mon_regs[i]);
            if (n % 4 == 3)
                printf("\n");
            n++;
        }
        printf("\n");
        return;
    }
    i = reg_lookup(c->argv[0].str);
    if (i == -1) {
        printf("Registr %s is not exist. Check register list.\n", c->argv[0].str);
        reg_list();
        return;
    }
    printf("%s=%08x\n", regname[regname_set][i], mon_regs[i]);
}

void reg_list()
{
    int i;

    for (i = 0; i < NREGS && regname[2][i]; i++) {
        printf("%s ", regname[2][i]);
        if (i % 8 == 7)
            printf("\n");
    }
    printf("\n");
}

void cmd_dwc(c)
    struct cmdline *c;
{
    unsigned long *adr;
    int n;
    int i;

    adr = (unsigned long *)c->argv[0].val;
    n = c->argv[1].val;
    if (c->argc < 2)
        adr = (unsigned long *)dump_addr_w;
    if (n == 0)
        n = 64;
    n += (n % 4 == 0) ? 0 : 4 - n % 4;
    for (i = 0; i < n; i++) {
        if (i % 4 == 0) {
            if (i != 0)
                printf("\n");
            printf("%08x:", adr);
        }
        printf("%08x  ", *adr);
    }
    printf("\n");
}

void cmd_dhc(c)
    struct cmdline *c;
{
    unsigned short *adr;
    int n;
    int i;

    adr = (unsigned short *)c->argv[0].val;
    n = c->argv[1].val;
    if (c->argc < 2)
        adr = (unsigned short *)dump_addr_h;
    if (n == 0)
        n = 64;
    n += (n % 2 == 0) ? 0 : 1;
    for (i = 0; i < n; i++) {
        if (i % 8 == 0) {
            if (i != 0)
                printf("\n");
            printf("%08x:", adr);
        }
        printf("%04x  ", *adr);
    }
    printf("\n");
}

void cmd_dbc(c)
    struct cmdline *c;
{
    unsigned char *adr;
    int n;
    int i;

    adr = (unsigned char *)c->argv[0].val;
    n = c->argv[1].val;
    if (c->argc < 2)
        adr = (unsigned char *)dump_addr_b;
    if (n == 0)
        n = 64;
    for (i = 0; i < n; i++) {
        if (i % 16 == 0) {
            if (i != 0)
                printf("\n");
            printf("%08x:", adr);
        }
        printf("%02x ", *adr);
    }
    printf("\n");
}

void cmd_dw(c)
    struct cmdline *c;
{
    unsigned long *adr;
    int n;
    int i;

    adr = (unsigned long *)c->argv[0].val;
    n = c->argv[1].val;
    if (c->argc < 2)
        adr = (unsigned long *)dump_addr_w;
    if (n == 0)
        n = 0x100;
    n += (n % 4 == 0) ? 0 : 4 - n % 4;
    for (i = 0; i < n; i += 4, adr++) {
        if (i % 16 == 0) {
            if (i != 0)
                printf("\n");
            printf("%08x:", adr);
        }
        printf("%08x  ", *adr);
    }
    printf("\n");
    dump_addr_w = (int)adr;
}

void cmd_dh(c)
    struct cmdline *c;
{
    unsigned short *adr;
    int n;
    int i;

    adr = (unsigned short *)c->argv[0].val;
    n = c->argv[1].val;
    if (c->argc < 2)
        adr = (unsigned short *)dump_addr_h;
    if (n == 0)
        n = 0x100;
    n += (n % 2 == 0) ? 0 : 1;
    for (i = 0; i < n; i += 2, adr++) {
        if (i % 16 == 0) {
            if (i != 0)
                printf("\n");
            printf("%08x:", adr);
        }
        printf("%04x  ", *adr);
    }
    printf("\n");
    dump_addr_h = (int)adr;
}

void cmd_db(c)
    struct cmdline *c;
{
    unsigned char *adr;
    int n;
    int i;

    adr = (unsigned char *)c->argv[0].val;
    n = c->argv[1].val;
    if (c->argc < 2)
        adr = (unsigned char *)dump_addr_b;
    if (n == 0)
        n = 0x100;
    for (i = 0; i < n; i += 1, adr++) {
        if (i % 16 == 0) {
            if (i != 0)
                printf("\n");
            printf("%08x:", adr);
        }
        printf("%02x ", *adr);
    }
    printf("\n");
    dump_addr_b = (int)adr;
}

void cmd_swc(c)
    struct cmdline *c;
{
    char buf[128];
    unsigned long *adr;

    if (c->argc == 1) {
        mon_getline(buf, "Address :", 0);
        if (buf[0] == '.')
            return;
        adr = (unsigned long *)atoh(buf);
    } else
        adr = (unsigned long *)c->argv[0].val;
    for (;;) {
        printf("%08x:", adr);
        mon_getline(buf, "", 0);
        if (buf[0] == '.')
            break;
        *adr = atoh(buf);
    }
}

void cmd_shc(c)
    struct cmdline *c;
{
    char buf[128];
    unsigned short *adr;

    if (c->argc == 1) {
        printf("Address :");
        B_gets(buf);
        if (buf[0] == '.')
            return;
        adr = (unsigned short *)atoh(buf);
    } else
        adr = (unsigned short *)c->argv[0].val;
    for (;;) {
        printf("%08x:", adr);
        mon_getline(buf, "", 0);
        if (buf[0] == '.')
            break;
        *adr = atoh(buf);
    }
}

void cmd_sbc(c)
    struct cmdline *c;
{
    char buf[128];
    unsigned char *adr;

    if (c->argc == 1) {
        printf("Address :");
        B_gets(buf);
        if (buf[0] == '.')
            return;
        adr = (unsigned char *)atoh(buf);
    } else
        adr = (unsigned char *)c->argv[0].val;
    for (;;) {
        printf("%08x:", adr);
        mon_getline(buf, "", 0);
        if (buf[0] == '.')
            break;
        *adr = atoh(buf);
    }
}

void cmd_sw(c)
    struct cmdline *c;
{
    char buf[128];
    unsigned long *adr;

    if (c->argc == 1) {
        mon_getline(buf, "Address :", 0);
        if (buf[0] == '.')
            return;
        adr = (unsigned long *)atoh(buf);
    } else
        adr = (unsigned long *)c->argv[0].val;
    for (;;) {
        printf("%08x:", adr);
        mon_getline(buf, "", 0);
        if (buf[0] == '.')
            break;
        *adr++ = atoh(buf);
    }
}

void cmd_sh(c)
    struct cmdline *c;
{
    char buf[128];
    unsigned short *adr;

    if (c->argc == 1) {
        printf("Address :");
        B_gets(buf);
        if (buf[0] == '.')
            return;
        adr = (unsigned short *)atoh(buf);
    } else
        adr = (unsigned short *)c->argv[0].val;
    for (;;) {
        printf("%08x:", adr);
        mon_getline(buf, "", 0);
        if (buf[0] == '.')
            break;
        *adr++ = atoh(buf);
    }
}

void cmd_sb(c)
    struct cmdline *c;
{
    char buf[128];
    unsigned char *adr;

    if (c->argc == 1) {
        printf("Address :");
        B_gets(buf);
        if (buf[0] == '.')
            return;
        adr = (unsigned char *)atoh(buf);
    } else
        adr = (unsigned char *)c->argv[0].val;
    for (;;) {
        printf("%08x:", adr);
        mon_getline(buf, "", 0);
        if (buf[0] == '.')
            break;
        *adr++ = atoh(buf);
    }
}

void cmd_fw(c)
    struct cmdline *c;
{
    unsigned long *adr;
    unsigned long data;
    int n;

    adr = (unsigned long *)c->argv[0].val;
    data = c->argv[1].val;
    n = c->argv[2].val;
    if (c->argc < 3)
        return;
    if (c->argc == 3)
        n = 4;
    while (n > 0) {
        n--;
        *adr++ = data;
    }
}

void cmd_fh(c)
    struct cmdline *c;
{
    unsigned short *adr;
    unsigned short data;
    int n;

    adr = (unsigned short *)c->argv[0].val;
    data = c->argv[1].val;
    n = c->argv[2].val;
    if (c->argc < 3)
        return;
    if (c->argc == 3)
        n = 8;
    while (n > 0) {
        n--;
        *adr++ = data;
    }
}

void cmd_fb(c)
    struct cmdline *c;
{
    unsigned char *adr;
    unsigned char data;
    int n;

    adr = (unsigned char *)c->argv[0].val;
    data = c->argv[1].val;
    n = c->argv[2].val;
    if (c->argc < 3)
        return;
    if (c->argc == 3)
        n = 16;
    while (n > 0) {
        n--;
        *adr++ = data;
    }
}

void cmd_ds(c)
    struct cmdline *c;
{
    show_sr(mon_regs[35]);
    show_cr(mon_regs[36]);
}

void show_sr(sr)
    unsigned long sr;
{
    printf(sr_title);
    printf(sr_format,
           (sr >> 31) & 1, (sr >> 30) & 1, (sr >> 29) & 1, (sr >> 28) & 1, (sr >> 25) & 1,
           (sr >> 22) & 1, (sr >> 21) & 1, (sr >> 20) & 1, (sr >> 19) & 1, (sr >> 18) & 1,
           (sr >> 17) & 1, (sr >> 16) & 1, (sr >> 15) & 1, (sr >> 14) & 1, (sr >> 13) & 1,
           (sr >> 12) & 1, (sr >> 11) & 1, (sr >> 10) & 1, (sr >> 9) & 1, (sr >> 8) & 1,
           (sr >> 5) & 1, (sr >> 4) & 1, (sr >> 3) & 1, (sr >> 2) & 1, (sr >> 1) & 1, sr & 1);
}

char *excname[16] = {
    "Int", "Mod", "TLBL", "TLBS", "AdEL", "AdES", "IBE", "DBE",
    "Sys", exc_hi[0], exc_hi[1], exc_hi[2], exc_hi[3], exc_hi[4], exc_hi[5], exc_hi[6],
};

void show_cr(cr)
    unsigned long cr;
{
    printf(cr_title);
    printf(cr_format,
           (cr >> 31) & 1, (cr >> 29) & 1, (cr >> 28) & 1, (cr >> 15) & 1, (cr >> 14) & 1,
           (cr >> 13) & 1, (cr >> 12) & 1, (cr >> 11) & 1, (cr >> 10) & 1, (cr >> 9) & 1,
           (cr >> 8) & 1, (cr >> 2) & 0xF, excname[(cr >> 2) & 0xF]);
}

void show_epc(epc)
    unsigned long *epc;
{
    printf(epc_label);
    func_BFC03CF0(epc, *epc, regname_set);
}

void show_bva(bva)
    unsigned long bva;
{
    printf(bva_format, bva);
}
