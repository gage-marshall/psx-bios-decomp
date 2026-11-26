/*
 * WIP: replaces asm/rom/text_39b0.s. Compile with: -O2 -G 0 -signed
 * 2/4 match (LoadTest, header reader). Load: code identical, ROM frame 8 bytes larger.
 * LoadExec: loops/registers differ (ROM: *q = toupper(*p) tested after store).
 */
#include "common.h"

/* PS-X EXE header (libapi `struct EXEC`), found at offset 0x10 of the file's 2K header */
struct EXEC {
    unsigned long pc0, gp0;
    unsigned long t_addr, t_size;
    unsigned long d_addr, d_size;
    unsigned long b_addr, b_size;
    unsigned long s_addr, s_size;
    unsigned long sp, fp, gp, ret, base;
};

extern char D_A000B070[0x800];     /* header sector buffer */
extern struct EXEC D_A000B870;     /* exec record used by LoadExec */
extern char *D_A000B8B0;           /* boot file name */
extern unsigned long D_A0009144;   /* saved s_addr */
extern unsigned long D_A0009148;   /* saved s_size */

extern int B_open(char *name, int mode);
extern int B_read(int fd, void *buf, int n);
extern int B_close(int fd);
extern void FlushCache(void);
extern int Exec(struct EXEC *exec, int argc, char **argv);
extern void ExitCriticalSection(void);   /* ExitCriticalSection */
extern int printf();
extern char *strcat(char *dst, char *src);
extern char *memcpy(char *dst, char *src, int n);
extern int toupper(int c);

int func_BFC03C90(int fd, struct EXEC *exec);

int LoadTest(char *name, struct EXEC *exec)
{
    int fd;

    if ((fd = B_open(name, 1)) < 0)
        return 0;
    if (func_BFC03C90(fd, exec) == 0) {
        B_close(fd);
        return 0;
    }
    B_close(fd);
    return 1;
}

int Load(char *name, struct EXEC *exec)
{
    int unused[2];  /* dead local: never referenced, but it still takes 8 bytes in the ROM frame */
    int fd;

    if ((fd = B_open(name, 1)) < 0)
        return 0;
    if (func_BFC03C90(fd, exec) == 0) {
        B_close(fd);
        return 0;
    }
    B_read(fd, (void *)exec->t_addr, exec->t_size);
    B_close(fd);
    FlushCache();
    return 1;
}

void LoadExec(char *file, unsigned long s_addr, unsigned long s_size)
{
    char *p, *q;
    char name[28];

    p = file;
    q = name;
    while (*p != '\0' && *p != ':') {
        *q = *p;
        p++;
        q++;
    }
    while ((*q = toupper(*p)) != '\0') {
        p++;
        q++;
    }
    for (p = name; *p != '\0'; p++)
        if (*p == ';')
            break;
    if (*p == '\0')
        strcat(name, ";1");
    D_A0009144 = D_A000B870.s_addr;
    D_A0009148 = D_A000B870.s_size;
    ExitCriticalSection();
    if (Load(name, &D_A000B870) == 1) {
        D_A000B870.s_addr = s_addr;
        D_A000B870.s_size = s_size;
        Exec(&D_A000B870, 1, 0);
    } else {
        printf("No EXE-file !\n");
    }
    printf("Execute the boot file %s.\n", D_A000B8B0);
    ExitCriticalSection();
    if (Load(D_A000B8B0, &D_A000B870) == 1) {
        D_A000B870.s_addr = D_A0009144;
        D_A000B870.s_size = D_A0009148;
        Exec(&D_A000B870, 1, 0);
    }
    printf("No boot file !\n");
    for (;;)
        ;
}

int func_BFC03C90(int fd, struct EXEC *exec)
{
    if (B_read(fd, D_A000B070, 0x800) < 0x800)
        return 0;
    memcpy((char *)exec, D_A000B070 + 0x10, sizeof(struct EXEC));
    return 1;
}
