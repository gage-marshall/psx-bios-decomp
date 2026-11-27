/* Loading and running PS-X EXE files (Load, LoadTest, LoadExec). */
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

extern char cd_sector_buf[0x800];     /* header sector buffer */
extern struct EXEC exec_record;     /* exec record used by LoadExec */
extern char *boot_file;           /* boot file name */
extern unsigned long saved_s_addr;   /* saved s_addr */
extern unsigned long saved_s_size;   /* saved s_size */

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

int read_exe_header(int fd, struct EXEC *exec);

int LoadTest(char *name, struct EXEC *exec)
{
    int fd;

    if ((fd = B_open(name, 1)) < 0)
        return 0;
    if (read_exe_header(fd, exec) == 0) {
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
    if (read_exe_header(fd, exec) == 0) {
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
    char name[20];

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
    saved_s_addr = exec_record.s_addr;
    saved_s_size = exec_record.s_size;
    ExitCriticalSection();
    if (Load(name, &exec_record) == 1) {
        exec_record.s_addr = s_addr;
        exec_record.s_size = s_size;
        Exec(&exec_record, 1, 0);
    } else {
        printf("No EXE-file !\n");
    }
    printf("Execute the boot file %s.\n", boot_file);
    ExitCriticalSection();
    if (Load(boot_file, &exec_record) == 1) {
        exec_record.s_addr = saved_s_addr;
        exec_record.s_size = saved_s_size;
        Exec(&exec_record, 1, 0);
    }
    printf("No boot file !\n");
    for (;;)
        ;
}

int read_exe_header(int fd, struct EXEC *exec)
{
    if (B_read(fd, cd_sector_buf, 0x800) < 0x800)
        return 0;
    memcpy((char *)exec, cd_sector_buf + 0x10, sizeof(struct EXEC));
    return 1;
}
