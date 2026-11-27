/*
 * shell: disc check. Reads the licence sector (mode 1, LBA 0x16 + 150) and the ID string from the
 * CD, compares the 0x3278-byte licence image with the copy in RAM, and decodes the status bytes
 * ("Not PS Disk" / "Audio Disk" / "Shell Opened" paths). Uses CD-ROM library calls.
 */
#include "common.h"

extern void shell_set_post_code();
extern int func_800571E8();     /* CdControl-style: send command, nonzero when accepted */
extern int func_80057608();     /* CdRead-style: read sector */
extern int func_80058290();
extern void func_8005A950();    /* puts */
extern int func_8005AA40();     /* event test */
extern void func_8005ABA0();

extern char *D_80079F18;
extern int D_80079E24;
extern int D_80079E2C;
extern char D_80079E48[];
extern int D_80079EC0, D_80079EC8, D_80079ECC;
extern char D_80079F1C, D_80079F20;
extern unsigned char D_80079F1D, D_80079F1E, D_80079F1F;
extern char D_800ED0E8[], D_800ED130[];
extern char D_80066F50[], D_80066F70[], D_80066F80[];

extern int disc_poll_status();
extern int disc_read_sector();

/* NON_MATCHING: 131/149; right frame/locals, ROM keeps the loop counter in $s2 across the copy loops and uses different pointer regs */
int disc_check_license(arg0)
    int arg0;
{
    unsigned char info[8];
    unsigned char sp44;
    int unused2[5];
    char *src, *dst, *ref;
    int i, r;
    char c;

    shell_set_post_code(0);
    D_80079F18 = (char *)0xA0010000;
    if (disc_read_sector(1, D_80079E24, D_80079F18) <= 0)
        return -1;
    src = D_80079F18;
    dst = D_800ED0E8;
    do {
        c = *src;
        if (c == '\n' || c == '\0')
            break;
        *dst++ = c;
        src++;
    } while (dst != D_800ED130);
    *dst = '\0';
    if (disc_read_sector(7, 5, D_80079F18) <= 0)
        return -1;
    i = 0;
    if (D_80079E2C != 0) {
        src = D_80079F18;
        ref = D_80079E48;
        do {
            c = *ref++;
            if (*src++ != c) {
                shell_set_post_code(7);
                func_8005ABA0(0x42, 0x38D);
            }
            i++;
        } while (i != 0x3278);
    }
    for (i = 0; i < 8; i++)
        info[i] = 0;
    r = disc_poll_status(&info[0], &sp44);
    if (r < 0) {
        if ((info[0] & 0x80) && (sp44 & 0x80))
            func_8005A950(D_80066F50);
        else if ((info[0] & 0x80) && (sp44 & 0x10))
            func_8005A950(D_80066F70);
        if (info[0] & 0x10)
            func_8005A950(D_80066F80);
        return r;
    }
    D_80079F1D = info[5];
    D_80079F1E = info[6];
    c = info[4];
    D_80079F1F = info[7];
    D_80079F20 = 0;
    if (c != 0)
        D_80079F1C = c;
    else
        D_80079F1C = 0x20;
    return 1;
}

/* NON_MATCHING: second loop is exact (test at top: if/break, falls off the end). The ROM lays the empty poll loop as `jal; beqz body; b exit; body: jal; beqz body` where we emit `bnez exit; nop` (size 0x8c vs 0x94); tried do/while, if+do/while, for(;;)+break, goto, assignments */
int disc_poll_status(a, b)
    unsigned char *a, *b;
{
    int r;

    while (func_80058290(a, b) == 0)
        ;
    r = 1;
    while (1) {
        if (func_8005AA40(D_80079EC0) == r)
            break;
        if (func_8005AA40(D_80079ECC) == r)
            return -1;
    }
}

/* NON_MATCHING: 150/166; BCD conversion is identical, ROM shrink-wraps the $s1/$s3 saves and holds constant 1 in $s2 */
int disc_read_sector(mode, lba, buf)
    int mode, lba;
    char *buf;
{
    char msf[8];
    int unused[5];
    volatile int t;
    int tries, n, ret;

    lba += 150;
    t = lba / 4500;
    msf[0] = (t % 10) + (t / 10) * 16;
    lba -= t * 4500;
    t = lba / 75;
    msf[1] = (t % 10) + (t / 10) * 16;
    t = lba - t * 75;
    msf[2] = (t % 10) + (t / 10) * 16;
    while (func_800571E8(msf) == 0)
        ;
    ret = 1;
    while (func_8005AA40(D_80079EC0) != ret) {
        if (func_8005AA40(D_80079ECC) == ret)
            return -1;
    }
    tries = 99999;
    ret = func_80057608(mode, buf, 0x80);
    while (ret == 0 && --tries > 0)
        ret = func_80057608(mode, buf, 0x80);
    n = 0;
    while (tries > 0) {
        if (func_8005AA40(D_80079EC0) == 1 && ++n > 0)
            return mode;
        if (func_8005AA40(D_80079ECC) == 1)
            return -1;
        if (func_8005AA40(D_80079EC8) == 1)
            return -1;
    }
    return ret;
}
