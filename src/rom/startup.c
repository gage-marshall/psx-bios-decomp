/*
 * WIP: replaces asm/rom/text_0460.s up to 0xDA0 (boot helpers; -signed) and owns .data
 * 0xDD10..0xDD60. The formatter at 0xDA0 is a separate object (its data starts at 0xDD60).
 * 7/9. Open: func_BFC00B7C (22 off: compare operand canonicalisation), func_BFC00944
 * (the ROM keeps `x = c` register copies that 2.10 copy-propagates away).
 */
#include "common.h"

/* Boot helpers: GPU setup and colour bars (DTL-H boot screens), SYSTEM.CNF parsing. */

extern int printf();
extern int strlen(char *s);
extern int strncmp(char *a, char *b, int n);
extern char *strcpy(char *dst, char *src);
extern char *strncpy(char *dst, char *src, int n);
extern int toupper(int c);
extern void SendGP1Command(unsigned long cmd);
extern void GPU_cw(unsigned long cmd);
extern void GPU_cwp(unsigned long *p, int n);
extern void wait_vblank(void);
extern void func_BFC03990(void);
extern char D_BFC0DDB0[];           /* ctype */

#define isspace(c) ((D_BFC0DDB0 + 1)[(unsigned char)(c)] & 8)
#define isdigit(c) ((D_BFC0DDB0 + 1)[(unsigned char)(c)] & 4)
#define isxdigit(c) ((D_BFC0DDB0 + 1)[(unsigned char)(c)] & 0x44)

void func_BFC006D8(int r, int g, int b);
void func_BFC00778(void);
void func_BFC00810(int x, int y, int w, int h, int r, int g, int b);
void func_BFC00944(char *p, long *val, char *key);
void func_BFC00B7C(char *p, char *boot, char *arg, char *key);

/* colour bars */
int func_BFC00460(void)
{
    SendGP1Command(0x00000000);
    func_BFC03990();
    SendGP1Command(0x03000000);
    func_BFC03990();
    SendGP1Command(0x06C60260);
    func_BFC03990();
    SendGP1Command(0x07040010);
    func_BFC03990();
    GPU_cw(0xE1000400);
    func_BFC03990();
    GPU_cw(0xE3000000);
    func_BFC03990();
    GPU_cw(0xE407FFFF);
    func_BFC03990();
    GPU_cw(0xE5000000);
    func_BFC03990();
    SendGP1Command(0x08000000);
    func_BFC03990();
    SendGP1Command(0x08000000);
    func_BFC03990();
    func_BFC00778();
    SendGP1Command(0x08000000);
    func_BFC03990();
    func_BFC00778();
    func_BFC00810(0x00, 0, 0x20, 0xF1, 0xFF, 0xFF, 0xFF);
    func_BFC00810(0x20, 0, 0x20, 0xF1, 0xFF, 0xFF, 0x00);
    func_BFC00810(0x40, 0, 0x20, 0xF1, 0x00, 0xFF, 0xFF);
    func_BFC00810(0x60, 0, 0x20, 0xF1, 0x00, 0xFF, 0x00);
    func_BFC00810(0x80, 0, 0x20, 0xF1, 0xFF, 0x00, 0xFF);
    func_BFC00810(0xA0, 0, 0x20, 0xF1, 0xFF, 0x00, 0x00);
    func_BFC00810(0xC0, 0, 0x20, 0xF1, 0x00, 0x00, 0xFF);
    func_BFC00810(0xE0, 0, 0x20, 0xF1, 0x00, 0x00, 0x00);
    return 0;
}

void func_BFC00678(void)
{
    wait_vblank();
    func_BFC006D8(0, 0, 0x45);
}

void func_BFC006A8(void)
{
    wait_vblank();
    func_BFC006D8(0, 0x45, 0);
}

/* fill the screen with one colour */
void func_BFC006D8(int r, int g, int b)
{
    SendGP1Command(0x00000000);
    SendGP1Command(0x03000000);
    SendGP1Command(0x06C40240);
    GPU_cw(0xE1000400);
    GPU_cw(0xE3000000);
    GPU_cw(0xE407FFFF);
    GPU_cw(0xE5000000);
    SendGP1Command(0x08000023);
    func_BFC00810(0, 0, 0x280, 0xF0, r, g, b);
}

/* clear VRAM */
void func_BFC00778(void)
{
    func_BFC00810(0x000, 0x000, 0x201, 0x101, 0, 0, 0);
    func_BFC00810(0x000, 0x100, 0x201, 0x101, 0, 0, 0);
    func_BFC00810(0x200, 0x000, 0x201, 0x101, 0, 0, 0);
    func_BFC00810(0x200, 0x100, 0x201, 0x101, 0, 0, 0);
}

/* flat rectangle */
void func_BFC00810(int x, int y, int w, int h, int r, int g, int b)
{
    unsigned long p[5];

    p[0] = 0x28000000 | ((b & 0xFF) << 16) | ((g & 0xFF) << 8) | (r & 0xFF);
    p[1] = (y << 16) | x;
    p[2] = (y << 16) | (x + w);
    p[3] = ((y + h) << 16) | x;
    p[4] = ((y + h) << 16) | (x + w);
    GPU_cwp(p, 5);
}

/* parse SYSTEM.CNF: TCB, EVENT, STACK (hex) and BOOT */
void func_BFC008A0(char *cnf, long *conf, char *boot)
{
    int i;

    for (i = 0; i < 3; i++)
        conf[i] = 0;
    *boot = '\0';
    *(char *)0x180 = '\0';
    func_BFC00944(cnf, &conf[0], "TCB");
    func_BFC00944(cnf, &conf[1], "EVENT");
    func_BFC00944(cnf, &conf[2], "STACK");
    func_BFC00B7C(cnf, boot, (char *)0x180, "BOOT");
}

/* key = hex value */
/* NON_MATCHING: compare operand order only (beq $17,$4 in the ROM, 3 sites); see func_BFC00B7C */
void func_BFC00944(char *cnf, long *val, char *key)
{
    char *p;
    long v;
    char c;
    unsigned x;
    int t;

    p = cnf;
    if (*cnf != '\0' && strncmp(cnf, key, strlen(key)) != 0) {
        for (;;) {
            c = *p;
            while (c != '\n') {
                if (c == '\0')
                    return;
                c = *++p;
            }
            if (*++p == '\0' || strncmp(p, key, strlen(key)) == 0)
                break;
        }
    }
    p += strlen(key);
    c = *p;
    while (isspace(c)) {
        if (c == '\n' || c == '\0')
            return;
        c = *++p;
    }
    if (c == '=' && c != '\n' && c != '\0') {
        c = *++p;
        x = c;
        t = (D_BFC0DDB0 + 1)[(unsigned char)x];
        while (t & 8) {
            if (c == '\n' || c == '\0')
                return;
            c = *++p;
            x = c;
            t = (D_BFC0DDB0 + 1)[(unsigned char)x];
        }
        v = 0;
        while (t & 0x44) {
            if (t & 4)
                v = v * 16 + x - '0';
            else
                v = v * 16 + toupper(c) - 'A' + 10;
            c = *++p;
            x = c;
            t = (D_BFC0DDB0 + 1)[(unsigned char)x];
        }
        *val = v;
        if (c)
            ;   /* dead: c stays live to here in the ROM's allocation; the body
                   generated no code (presumably a debug print compiled out of retail) */
        printf("%s\t%08x\n", key, v);
    }
}

/* key = file argument */
/* NON_MATCHING: compare operand order only (beq $17,$x in the ROM) */
void func_BFC00B7C(char *cnf, char *boot, char *arg, char *key)
{
    int unused;                 /* dead local (frame layout) */
    char c;
    int n;
    char *p;
    char *q;
    char *r;

    p = cnf;
    n = strlen(key);
    if (*cnf == '\0')
        return;
    for (;;) {
        if (strncmp(p, key, n) == 0) {
            p += n;
            c = *p;
            while (isspace(c)) {
                if (c == '\n' || c == '\0')
                    return;
                c = *++p;
            }
            if (c == '=' && c != '\n' && c != '\0') {
                c = *++p;
                while (isspace(c)) {
                    if (c == '\n' || c == '\0')
                        return;
                    c = *++p;
                }
                q = p;
                if (c != '\n')
                    do
                        ;
                    while (*++p != '\n');
                *p = '\0';
                for (r = q; !isspace(*r); r++)
                    ;
                *r = '\0';
                strcpy(boot, q);
                strncpy(arg, r + 1, 128);
                printf("BOOT =\t%s\n", boot);
                printf("argument =\t%s\n", arg);
            }
            return;
        }
        c = *p;
        while (c != '\n') {
            if (c == '\0')
                return;
            c = *++p;
        }
        if (*++p == '\0')
            return;
    }
}
