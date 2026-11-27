/*
 * PS-X ROM monitor: MIPS instruction disassembler (after MIPS Computer Systems' dbgmon).
 * dis() prints one instruction; with showregs it also lists the registers the
 * instruction uses and their values in the client's register file.
 *
 * The data layout pins down the declarations: the compiler numbers every global symbol and
 * string literal as it meets them and emits .data ordered by that number modulo 256, so the
 * ROM's interleaving of the tables' strings fixes the tables' order and the count of the
 * declarations before them (8) and between them and dis() (the statics, dis_regname).
 * printf, B_puts and puthex are declared implicitly, at their first use.
 */
#include "common.h"

#include "inst.h"

extern int B_putchar();
extern int strcmp();
extern char *strcpy();
extern char *B_gets();
extern int atoh();

extern int regname_set;         /* register names: 0 compiler names, 1 r0..r31 */
extern unsigned long mon_regs[];  /* the client's registers */
extern unsigned long *dis_next;

char *op_name[64] = {
/* 0 */	"spec", "bcond", "j", "jal", "beq", "bne", "blez", "bgtz",
/* 8 */	"addi", "addiu", "slti", "sltiu", "andi", "ori", "xori", "lui",
/*16 */	"cop0", "cop1", "cop2", "cop3", "op50", "op54", "op58", "op5c",
/*24 */	"op60", "op64", "op68", "op6c", "op70", "op74", "op78", "op7c",
/*32 */	"lb", "lh", "lwl", "lw", "lbu", "lhu", "lwr", "ld",
/*40 */	"sb", "sh", "swl", "sw", "opb0", "opb4", "swr", "sd",
/*48 */	"lwc0", "lwc1", "lwc2", "lwc3", "ldc0", "ldc1", "ldc2", "ldc3",
/*56 */	"swc0", "swc1", "swc2", "swc3", "sdc0", "sdc1", "sdc2", "sdc3",
};

char *spec_name[64] = {
/* 0 */	"sll", "spec01", "srl", "sra", "sllv", "spec05", "srlv", "srav",
/* 8 */	"jr", "jalr", "spec12", "spec13", "syscall", "break", "vcall", "spec17",
/*16 */	"mfhi", "mthi", "mflo", "mtlo", "spec24", "spec25", "spec26", "spec27",
/*24 */	"mult", "multu", "div", "divu", "spec34", "spec35", "spec36", "spec37",
/*32 */	"add", "addu", "sub", "subu", "and", "or", "xor", "nor",
/*40 */	"spec50", "spec51", "slt", "sltu", "spec54", "spec55", "spec56", "spec57",
/*48 */	"spec60", "spec61", "spec62", "spec63", "spec64", "spec65", "spec66", "spec67",
/*56 */	"spec70", "spec71", "spec72", "spec73", "spec74", "spec75", "spec76", "spec77",
};

char *bcond_name[32] = {
/* 0 */	"bltz", "bgez",
};

char *cop1_name[64] = {
/* 0 */	"fadd", "fsub", "fmpy", "fdiv", "fsqrt", "fabs", "fmov", "fop07",
/* 8 */	"fop08", "fop09", "fop0a", "fop0b", "fop0c", "fop0d", "fop0e", "fop0f",
/*16 */	"fop10", "fop11", "fop12", "fop13", "fop14", "fop15", "fop16", "fop17",
/*24 */	"fop18", "fop19", "fop1a", "fop1b", "fop1c", "fop1d", "fop1e", "fop1f",
/*32 */	"fcvts", "fcvtd", "fcvte", "fop23", "fcvtw", "fop25", "fop26", "fop27",
/*40 */	"fop28", "fop29", "fop2a", "fop2b", "fop2c", "fop2d", "fop2e", "fop2f",
/*48 */	"fcmp0", "fcmp1", "fcmp2", "fcmp3", "fcmp4", "fcmp5", "fcmp6", "fcmp7",
/*56 */	"fcmp8", "fcmp9", "fcmpa", "fcmpb", "fcmpc", "fcmpd", "fcmpe", "fcmpf",
};

char *fmt_name[16] = {
/* 0 */	"s", "d", "e", "fmt3", "w", "fmt5", "fmt6", "fmt7",
/* 8 */	"fmt8", "fmt9", "fmta", "fmtb", "fmtc", "fmtd", "fmte", "fmtf",
};

char *reg_name[2][32] = {
    {
	"zero", "at", "v0", "v1", "a0", "a1", "a2", "a3",
	"t0", "t1", "t2", "t3", "t4", "t5", "t6", "t7",
	"s0", "s1", "s2", "s3", "s4", "s5", "s6", "s7",
	"t8", "t9", "k0", "k1", "gp", "sp", "fp", "ra",
    },
    {
	"r0", "r1", "r2", "r3", "r4", "r5", "r6", "r7",
	"r8", "r9", "r10", "r11", "r12", "r13", "r14", "r15",
	"r16", "r17", "r18", "r19", "r20", "r21", "r22", "r23",
	"r24", "r25", "r26", "r27", "gp", "sp", "fp", "r31",
    },
};

char *c0_opname[32] = {
/* 0 */	"c0op0", "tlbr", "tlbwi", "c0op3", "c0op4", "c0op5", "tlbwr", "c0op7",
/* 8 */	"tlbp", "c0op9", "c0op10", "c0op11", "c0op12", "c0op13", "c0op14", "c0op15",
/*16 */	"rfe", "c0op17", "c0op18", "c0op19", "c0op20", "c0op21", "c0op22", "c0op23",
/*24 */	"c0op24", "c0op25", "c0op26", "c0op27", "c0op28", "c0op29", "c0op30", "c0op31",
};

char *c0_reg[32] = {
/* 0 */	"index", "random", "tlblo", "c0r3", "context", "c0r5", "c0r6", "c0r7",
/* 8 */	"badvaddr", "c0r9", "tlbhi", "c0r11", "sr", "cause", "epc", "c0r15",
/*16 */	"c0r16", "c0r17", "c0r18", "c0r19", "c0r20", "c0r21", "c0r22", "c0r23",
/*24 */	"c0r24", "c0r25", "c0r26", "c0r27", "c0r28", "c0r29", "c0r30", "c0r31",
};

#define NREGSUSED 4

static int nregs_used;          /* registers dis_regname() noted for this instruction */
static int regs_pad;            /* unused (0xA0009244) */
static int regs_used[NREGSUSED];

/* name of register reg; notes it for the register listing of dis() */
char *dis_regname(reg, style)
    int reg, style;
{
    int i;

    for (i = 0; i < nregs_used; i++)
        if (regs_used[i] == reg)
            break;
    if (i >= nregs_used)
        regs_used[nregs_used++] = reg;
    return reg_name[style][reg];
}

/* print one instruction; returns its size, 8 when it has a delay slot (printed too) */
int dis(addr, inst, showregs)
    unsigned long *addr;
    unsigned long inst;
    int showregs;
{
    union mips_instruction i;
    int unused;                 /* dead: the ROM's frame has its slot */
    int delay;
    int n;
    int size;
    short simm;

    nregs_used = 0;
    delay = 0;
    size = 4;
    if (regname_set)
        regname_set = 1;
    else
        regname_set = 0;
    printf("%08x:", addr);
    i.word = inst;
    if (!showregs) {
        puthex(i.word);
        B_putchar('\t');
    }

    switch (i.j_format.opcode) {
    case 0x00: /* special */
        if (i.word == 0) {
            printf("nop");
            break;
        }
        if (i.r_format.func == 0x21 && i.r_format.rt == 0) {
            printf("move\t%s,%s", dis_regname(i.r_format.rd, regname_set),
                   dis_regname(i.r_format.rs, regname_set));
            break;
        }
        printf("%s", spec_name[i.r_format.func]);
        switch (i.r_format.func) {
        case 0x00: /* sll */
        case 0x02: /* srl */
        case 0x03: /* sra */
            printf("\t%s,%s,%d", dis_regname(i.r_format.rd, regname_set),
                   dis_regname(i.r_format.rt, regname_set), i.r_format.re);
            break;
        case 0x04: /* sllv */
        case 0x06: /* srlv */
        case 0x07: /* srav */
            printf("\t%s,%s,%s", dis_regname(i.r_format.rd, regname_set),
                   dis_regname(i.r_format.rt, regname_set), dis_regname(i.r_format.rs, regname_set));
            break;
        case 0x10: /* mfhi */
        case 0x12: /* mflo */
            printf("\t%s", dis_regname(i.r_format.rd, regname_set));
            break;
        case 0x08: /* jr */
        case 0x09: /* jalr */
            delay = 1;
            /* fall through */
        case 0x11: /* mthi */
        case 0x13: /* mtlo */
            printf("\t%s", dis_regname(i.r_format.rs, regname_set));
            break;
        case 0x18: /* mult */
        case 0x19: /* multu */
        case 0x1A: /* div */
        case 0x1B: /* divu */
            printf("\t%s,%s", dis_regname(i.r_format.rs, regname_set),
                   dis_regname(i.r_format.rt, regname_set));
            break;
        case 0x0C: /* syscall */
            break;
        case 0x0D: /* break */
        case 0x0E: /* vcall */
            printf("\t0x%x", (i.r_format.rs << 15) + (i.r_format.rt << 10) +
                   (i.r_format.rd << 5) + i.r_format.re);
            break;
        default:
            printf("\t%s,%s,%s", dis_regname(i.r_format.rd, regname_set),
                   dis_regname(i.r_format.rs, regname_set), dis_regname(i.r_format.rt, regname_set));
            break;
        }
        break;

    case 0x01: /* bcond */
        printf("%s\t%s,", bcond_name[i.i_format.rt], dis_regname(i.i_format.rs, regname_set));
        goto pr_displ;

    case 0x06: /* blez */
    case 0x07: /* bgtz */
        printf("%s\t%s,", op_name[i.i_format.opcode], dis_regname(i.i_format.rs, regname_set));
        goto pr_displ;

    case 0x04: /* beq */
        if (i.i_format.rs == 0 && i.i_format.rt == 0) {
            printf("b\t");
            goto pr_displ;
        }
        /* fall through */
    case 0x05: /* bne */
        printf("%s\t%s,%s,", op_name[i.i_format.opcode], dis_regname(i.i_format.rs, regname_set),
               dis_regname(i.i_format.rt, regname_set));
    pr_displ:
        simm = i.i_format.simmediate;
        printf("0x%x", addr + simm + 1);
        delay = 1;
        break;

    case 0x10: /* cop0 */
        switch (i.r_format.rs) {
        case 0x08: /* bc */
            printf("bc0%c\t", "ft"[i.r_format.rt]);
            goto pr_displ;
        case 0x04: /* mt */
            printf("mtc0\t%s,%s", dis_regname(i.r_format.rt, regname_set), c0_reg[i.r_format.rd]);
            break;
        case 0x00: /* mf */
            printf("mfc0\t%s,%s", dis_regname(i.r_format.rt, regname_set), c0_reg[i.r_format.rd]);
            break;
        default:
            printf("c0\t%s", c0_opname[i.r_format.func]);
            break;
        }
        break;

    case 0x12: /* cop2 (the GTE), printed in the dbgmon cop1 format */
        switch (i.r_format.rs) {
        case 0x08: /* bc */
            printf("bc1%c\t", "ft"[i.r_format.rt]);
            goto pr_displ;
        case 0x04: /* mt */
            printf("mtc1\t%s,f%d", dis_regname(i.r_format.rt, regname_set), i.r_format.rd);
            break;
        case 0x00: /* mf */
            printf("mfc1\t%s,f%d", dis_regname(i.r_format.rt, regname_set), i.r_format.rd);
            break;
        default:
            printf("%s.%s\tf%d,f%d,f%d", cop1_name[i.f_format.func], fmt_name[i.f_format.fmt],
                   i.f_format.fd, i.f_format.fs, i.f_format.ft);
            break;
        }
        break;

    case 0x02: /* j */
    case 0x03: /* jal */
        printf("%s\t", op_name[i.j_format.opcode]);
        printf("0x%x", ((unsigned long)(addr + 1) & 0xF0000000) + (i.j_format.target << 2));
        delay = 1;
        break;

    case 0x31: /* lwc1 */
    case 0x35: /* ldc1 */
    case 0x39: /* swc1 */
    case 0x3D: /* sdc1 */
        printf("%s\tf%d,", op_name[i.i_format.opcode], i.i_format.rt);
        goto loadstore;

    case 0x20: /* lb */
    case 0x21: /* lh */
    case 0x23: /* lw */
    case 0x24: /* lbu */
    case 0x25: /* lhu */
    case 0x27: /* ld */
    case 0x28: /* sb */
    case 0x29: /* sh */
    case 0x2B: /* sw */
    case 0x2F: /* sd */
        printf("%s\t%s,", op_name[i.i_format.opcode], dis_regname(i.i_format.rt, regname_set));
    loadstore:
        simm = i.i_format.simmediate;
        printf("0x%x(%s)", simm, dis_regname(i.i_format.rs, regname_set));
        if (showregs) {
            simm = i.i_format.simmediate;
            printf(" <0x%x>", simm + mon_regs[i.i_format.rs]);
        }
        break;

    case 0x0C: /* andi */
    case 0x0D: /* ori */
    case 0x0E: /* xori */
        printf("%s\t%s,%s,0x%x", op_name[i.u_format.opcode], dis_regname(i.u_format.rt, regname_set),
               dis_regname(i.u_format.rs, regname_set), i.u_format.uimmediate);
        break;

    case 0x0F: /* lui */
        printf("%s\t%s,0x%x", op_name[i.u_format.opcode], dis_regname(i.u_format.rt, regname_set),
               i.u_format.uimmediate);
        break;

    default:
        simm = i.i_format.simmediate;
        printf("%s\t%s,%s,0x%x", op_name[i.i_format.opcode], dis_regname(i.i_format.rt, regname_set),
               dis_regname(i.i_format.rs, regname_set), simm);
        break;
    }

    if (showregs && nregs_used > 0) {
        B_puts("\t<");
        for (n = 0; n < nregs_used; n++) {
            if (n)
                B_putchar(',');
            printf("%s=0x%x", reg_name[regname_set][regs_used[n]], mon_regs[regs_used[n]]);
        }
        B_putchar('>');
    }
    B_putchar('\n');
    if (delay) {
        dis(addr + 1, addr[1], showregs);
        size = 8;
    }
    return size;
}

/* print a word as 8 hex digits */
puthex(x)
    unsigned long x;
{
    int i;

    for (i = 28; i >= 0; i -= 4)
        B_putchar("0123456789abcdef"[(x >> i) & 0xF]);
}

struct cmdarg {
    char *str;
    long val;
};

struct cmdline {
    int argc;
    int flags;
    struct cmdarg argv[8];
};

/* dis [addr [count]]: disassemble count (10) instructions, from where the last one stopped */
void dis_cmd(struct cmdline *c)
{
    unsigned long *addr;
    int count;
    int n;

    addr = (unsigned long *)c->argv[1].val;
    count = c->argv[2].val;
    if (c->argc < 2)
        addr = dis_next;
    if (count <= 0)
        count = 10;
    for (n = 0; n < count; n++)
        addr += dis(addr, *addr, 0) / sizeof(*addr);
    dis_next = addr;
}
