/*
 * DTL-H2000 ROM monitor: loading an executable as Motorola S-records (S0 gp, S3 data, S7 pc)
 * over the console, each record acknowledged.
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
extern int strlen();
extern int toupper();
extern int B_read(int fd, void *buf, int n);
extern int B_write(int fd, void *buf, int n);
extern void FlushCache(void);
extern void delay4_rom(void);
extern void post_code(int code);
extern char ctype[];

#define isdigit(c) ((ctype + 1)[(unsigned char)(c)] & 4)
extern char cd_sector_buf[];            /* the record line */
extern unsigned long srec_gp, srec_pc;
extern unsigned long mon_regs[];

#define REG_GP 28
#define REG_PC 32

static char srec_unused[] = "SQX";
static char srec_ack[] = "N\n";
static int srec_in;                     /* input and acknowledge fds */
static int srec_out;

char *srec_getline(char *buf);
void srec_load(void);
int srec_checksum(char *p);
unsigned long srec_swap(unsigned long v);
void srec_revcpy(char *src, char *dst, int n);
unsigned long srec_hex(char *p, int n);

/* sl [name]: load S-records from the console */
int cmd_sload(struct cmdline *c)
{
    unsigned char ch;

    srec_in = 0;
    srec_out = 1;
    if (c->argc == 1)
        printf("\nS-format data load start\n");
    else
        printf("\nS-format file load start\n");
    do {
        B_read(srec_in, &ch, 1);
        if (ch == 'F') {
            if (c->argc >= 2)
                printf("%s\n", c->argv[0].str);
            else
                printf("unknown file\n");
        }
    } while (ch != 'G');
    do
        B_read(srec_in, &ch, 1);
    while (ch != '\n');
    srec_load();
    printf("\nGP:%8x\t", srec_gp);
    printf("PC:%8x\n", srec_pc);
    mon_regs[REG_PC] = srec_pc;
    mon_regs[REG_GP] = srec_gp;
}

/* read one record (from 'S' to the end of the line) into buf */
char *srec_getline(char *buf)
{
    int unused;
    unsigned char ch;
    char *p;

    delay4_rom();
    post_code(0xF);
    delay4_rom();
    *buf = 0;
    do
        B_read(srec_in, &ch, 1);
    while (ch != 'S');
    *buf = ch;
    delay4_rom();
    post_code(0xE);
    p = buf + 1;
    delay4_rom();
    do {
        B_read(srec_in, &ch, 1);
        *p = ch;
        delay4_rom();
        p++;
        delay4_rom();
    } while (ch != '\n');
    delay4_rom();
    post_code(0xD);
    p--;
    delay4_rom();
    *p = 0;
    return buf;
}

void srec_load(void)
{
    char *msg;
    int n, words;
    unsigned long addr;

    FlushCache();
    msg = "end";
    for (;;) {
        srec_getline(cd_sector_buf);
        if (cd_sector_buf[0] == 0)
            continue;
        if (cd_sector_buf[0] != 'S') {
            msg = "head";
            break;
        }
        if (!srec_checksum(&cd_sector_buf[2])) {
            msg = "sum";
            break;
        }
        switch (cd_sector_buf[1]) {
        case '0':
            if (strlen(cd_sector_buf) != 14) {
                msg = "0";
                goto done;
            }
            srec_gp = srec_hex(&cd_sector_buf[4], 8);
            break;
        case '7':
            if (strlen(cd_sector_buf) != 14) {
                msg = "7";
                goto done;
            }
            srec_pc = srec_hex(&cd_sector_buf[4], 8);
            goto done;
        case '3':
            n = srec_hex(&cd_sector_buf[2], 2);
            if (strlen(cd_sector_buf) != n * 2 + 4) {
                msg = "3";
                goto done;
            }
            addr = srec_hex(&cd_sector_buf[4], 8) | 0xA0000000;
            words = (n - 9) / 4 + 1;
            for (n = 0; n < words; n++) {
                delay4_rom();
                *(unsigned long *)addr = srec_swap(srec_hex(&cd_sector_buf[12 + n * 8], 8));
                delay4_rom();
                addr += 4;
            }
            delay4_rom();
            if (!(addr & 0xFF))
                ;
            break;
        default:
            msg = "default";
            goto done;
        }
        B_write(srec_out, srec_ack, 2);
    }
done:
    B_write(srec_out, srec_ack, 2);
    delay4_rom();
    FlushCache();
    printf("%s\n", msg);
}

/* the record's checksum: the bytes from the count on add up to 0xFF */
int srec_checksum(char *p)
{
    int sum;

    sum = 0;
    while (*p) {
        sum += (unsigned char)srec_hex(p, 2);
        p += 2;
    }
    return (unsigned char)sum == 0xFF;
}

unsigned long srec_swap(unsigned long v)
{
    unsigned long r;

    srec_revcpy((char *)&v, (char *)&r, 4);
    return r;
}

void srec_revcpy(char *src, char *dst, int n)
{
    while (n--)
        dst[n] = *src++;
}

/* n hex digits */
unsigned long srec_hex(char *p, int n)
{
    unsigned long v;

    v = 0;
    for (; n > 0; n--, p++)
        v = v * 16 + toupper(*p) - (isdigit(*p) ? '0' : '7');
    return v;
}
