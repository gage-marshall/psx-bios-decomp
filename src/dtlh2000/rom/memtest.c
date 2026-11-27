/*
 * DTL-H2000 ROM monitor: the memory test commands. The tests themselves are hand-written
 * assembly (memtest.s): fill patterns, read back, and return 0 or the number of the check
 * that failed.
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

extern int printf();
extern int mem_test1(unsigned long start, unsigned long size);   /* long words */
extern int mem_test2(unsigned long start, unsigned long size);   /* bytes */

int cmd_memtest1(struct cmdline *c)
{
    int r;
    char *msg;

    printf("memory test #1   unit:long word\n");
    if (c->argc != 3) {
        printf("arg #1 : start address  #2 : size of byte\n");
        return -1;
    }
    printf("start:%08x\tend:%08x\n", c->argv[0].val, c->argv[0].val + c->argv[1].val);
    r = mem_test1(c->argv[0].val, c->argv[1].val);
    printf("result = %d : ", r);
    switch (r) {
    case 0:
        msg = "normal end";
        break;
    case 1:
        msg = "can not write ( maybe ROM )";
        break;
    case 2:
        msg = "write address conflict (2)";
        break;
    case 3:
        msg = "write address conflict (3)";
        break;
    case 4:
        msg = "write address conflict (4)";
        break;
    case 5:
        msg = "can not write (5)";
        break;
    case 6:
        msg = "can not write (6)";
        break;
    default:
        msg = "???";
        break;
    }
    printf("%s\n", msg);
    printf("end of memory test #1\n");     /* (sic) for both */
}

int cmd_memtest2(struct cmdline *c)
{
    int r;
    char *msg;

    printf("memory test #2    unit:byte\n");
    if (c->argc != 3) {
        printf("arg #1 : start address  #2 : size of byte\n");
        return -1;
    }
    printf("start:%08x\tend:%08x\n", c->argv[0].val, c->argv[0].val + c->argv[1].val);
    r = mem_test2(c->argv[0].val, c->argv[1].val);
    printf("result = %d : ", r);
    switch (r) {
    case 0:
        msg = "normal end";
        break;
    case 1:
        msg = "can not write ( maybe ROM )";
        break;
    case 2:
        msg = "write address conflict (2)";
        break;
    case 3:
        msg = "write address conflict (3)";
        break;
    case 4:
        msg = "write address conflict (4)";
        break;
    case 5:
        msg = "can not write (5)";
        break;
    case 6:
        msg = "can not write (6)";
        break;
    default:
        msg = "???";
        break;
    }
    printf("%s\n", msg);
    printf("end of memory test #1\n");     /* (sic) for both */
}
