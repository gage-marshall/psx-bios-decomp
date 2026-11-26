/*
 * Runtime for statically recompiled IRIX 4 binaries: memory, loader, dispatch,
 * and the SVR3/IRIX system calls the MIPS compilers 2.10 tools use. This is a C
 * port of tools/irix4cc's system-call layer. Natively, guest file descriptors are
 * host descriptors and fork/exec/wait are the real host calls, so the cc driver
 * runs the other (recompiled) stages as ordinary processes.
 *
 * Built with -DGUEST_NEWSOS it runs Sony NEWS-OS 4.x binaries instead (4.3BSD system
 * calls: wait4, BSD stat and open flags, getpagesize, dup2, writev, ...), e.g. the
 * NEWS-OS MIPS compilers 2.11. The environment variables keep their IRIX4_ names.
 *
 * Environment:
 *   IRIX4_ROOT    sysroot for guest /usr, /lib, /bin (headers, libs...)
 *   IRIX4_NATIVE  directory holding the recompiled tools at their guest paths
 *                 (e.g. $IRIX4_NATIVE/usr/lib/uopt); defaults from argv[0]
 *   IRIX4_TMP     guest /tmp (created and removed by the first process if unset)
 *   IRIX4_TIME    fixed value for time(2), for reproducible objects
 */
#define _DARWIN_C_SOURCE
#define _GNU_SOURCE
#include "runtime.h"

#include <errno.h>
#include <fcntl.h>
#include <fenv.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <sys/times.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

uint8_t *mem;
uint32_t gr[32], hi, lo, fr[32], fcsr;
int fcc;

static uint32_t cur_brk;
static char *root, *native, *tmpdir;
static int own_tmp;
static pid_t tmp_owner;

#define STACK_TOP 0x7FFF0000u
#define SYS 1000

/* ---- errors ------------------------------------------------------------- */
enum { G_EPERM = 1, G_ENOENT = 2, G_EBADF = 9, G_ECHILD = 10, G_EACCES = 13, G_EEXIST = 17,
       G_ENOTDIR = 20, G_EISDIR = 21, G_EINVAL = 22, G_EMFILE = 24, G_ENOTTY = 25, G_ESPIPE = 29 };

static int map_errno(int e) {
    switch (e) {
    case EPERM: return G_EPERM;   case ENOENT: return G_ENOENT; case EBADF: return G_EBADF;
    case ECHILD: return G_ECHILD; case EACCES: return G_EACCES; case EEXIST: return G_EEXIST;
    case ENOTDIR: return G_ENOTDIR; case EISDIR: return G_EISDIR; case EMFILE: return G_EMFILE;
    case ENOTTY: return G_ENOTTY; case ESPIPE: return G_ESPIPE; default: return G_EINVAL;
    }
}

__attribute__((noreturn)) static void fatal(const char *fmt, const char *a, uint32_t b) {
    fprintf(stderr, "%s (recompiled): ", guest_name);
    fprintf(stderr, fmt, a, b);
    fputc('\n', stderr);
    exit(127);
}

/* ---- guest <-> host copies --------------------------------------------- */
static char *gstr(uint32_t a) {
    size_t n = 0;
    while (MEM8(a + n)) n++;
    char *s = malloc(n + 1);
    for (size_t i = 0; i < n; i++) s[i] = (char)MEM8(a + i);
    s[n] = 0;
    return s;
}
static char **gvec(uint32_t a) {
    size_t n = 0;
    while (a && MEM32(a + 4 * n)) n++;
    char **v = calloc(n + 1, sizeof *v);
    for (size_t i = 0; i < n; i++) v[i] = gstr(MEM32(a + 4 * i));
    return v;
}
static void to_guest(uint32_t a, const void *src, size_t n) {
    const uint8_t *p = src;
    for (size_t i = 0; i < n; i++) MEM8(a + i) = p[i];
}
static void from_guest(void *dst, uint32_t a, size_t n) {
    uint8_t *p = dst;
    for (size_t i = 0; i < n; i++) p[i] = MEM8(a + i);
}

/* guest path -> host path (caller frees) */
static char *host_path(const char *p) {
    char *out;
    if (!strcmp(p, "/tmp") || !strncmp(p, "/tmp/", 5)) {
        out = malloc(strlen(tmpdir) + strlen(p));
        sprintf(out, "%s%s", tmpdir, p + 4);
    } else if (!strncmp(p, "/usr/", 5) || !strncmp(p, "/lib/", 5) || !strncmp(p, "/bin/", 5) ||
               !strcmp(p, "/usr") || !strcmp(p, "/lib") || !strcmp(p, "/bin")) {
        out = malloc(strlen(root) + strlen(p) + 1);
        sprintf(out, "%s%s", root, p);
    } else {
        out = strdup(p);
    }
    return out;
}

/* ---- dispatch ----------------------------------------------------------- */
static int is_resume(uint32_t pc) {
    uint32_t lo_ = 0, hi_ = guest_resume_count;
    while (lo_ < hi_) {
        uint32_t m = (lo_ + hi_) / 2;
        if (guest_resume_points[m] < pc) lo_ = m + 1; else hi_ = m;
    }
    return lo_ < guest_resume_count && guest_resume_points[lo_] == pc;
}

uint32_t dispatch(uint32_t pc) {
    uint32_t lo_ = 0, hi_ = guest_function_count;
    while (lo_ < hi_) {
        uint32_t m = (lo_ + hi_) / 2;
        if (guest_functions[m].end <= pc) lo_ = m + 1; else hi_ = m;
    }
    if (lo_ >= guest_function_count || pc < guest_functions[lo_].start || !is_resume(pc))
        fatal("control transfer to unknown address %s%08x", "0x", pc);
    return guest_functions[lo_].fn(pc);
}

void bad_resume(uint32_t pc, const char *fn) { fatal("bad resume in %s at 0x%08x", fn, pc); }

void do_break(uint32_t code, uint32_t pc) {
    fprintf(stderr, "%s (recompiled): break %u at 0x%08x\n", guest_name, code, pc);
    exit(126);
}

int32_t cvt_w(double d) {
    switch (fcsr & 3) {
    case 0: return (int32_t)nearbyint(d);
    case 1: return (int32_t)trunc(d);
    case 2: return (int32_t)ceil(d);
    default: return (int32_t)floor(d);
    }
}

/* ---- syscalls ----------------------------------------------------------- */
#define A(n) gr[4 + (n)]
static uint32_t arg(int n) { return n < 4 ? A(n) : MEM32(gr[29] + 16 + 4 * (n - 4)); }
static void ok(uint32_t v) { gr[2] = v; gr[7] = 0; }
static void ok2(uint32_t v, uint32_t v1) { gr[2] = v; gr[3] = v1; gr[7] = 0; }
static void err(int e) { gr[2] = (uint32_t)e; gr[7] = 1; }
static void herr(void) { err(map_errno(errno)); }

static void put_stat(uint32_t buf, const struct stat *st) {
    MEM32(buf + 0) = (uint32_t)st->st_ino;
    MEM16(buf + 4) = (uint16_t)(st->st_dev & 0x7FFF);
    MEM16(buf + 6) = (uint16_t)st->st_mode;
    MEM16(buf + 8) = (uint16_t)(st->st_nlink > 0x7FFF ? 0x7FFF : st->st_nlink);
    MEM16(buf + 10) = 0;
    MEM16(buf + 12) = 0;
    MEM16(buf + 14) = 0;
    MEM32(buf + 16) = (uint32_t)(st->st_size > 0x7FFFFFFF ? 0x7FFFFFFF : st->st_size);
    MEM32(buf + 20) = (uint32_t)st->st_atime;
    MEM32(buf + 24) = (uint32_t)st->st_mtime;
    MEM32(buf + 28) = (uint32_t)st->st_ctime;
}

static void sys_open(uint32_t path, uint32_t flags, uint32_t mode) {
    char *g = gstr(path), *p = host_path(g);
    int hf = (flags & 3) == 1 ? O_WRONLY : (flags & 3) == 2 ? O_RDWR : O_RDONLY;
    if (flags & 0x08) hf |= O_APPEND;
#ifdef GUEST_NEWSOS
    if (flags & 0x200) hf |= O_CREAT;
    if (flags & 0x400) hf |= O_TRUNC;
    if (flags & 0x800) hf |= O_EXCL;
#else
    if (flags & 0x100) hf |= O_CREAT;
    if (flags & 0x200) hf |= O_TRUNC;
    if (flags & 0x400) hf |= O_EXCL;
#endif
    int fd = open(p, hf, mode & 0777);
    if (fd < 0) herr(); else ok((uint32_t)fd);
    free(g); free(p);
}

static void sys_exec(uint32_t path, uint32_t argv, uint32_t envp) {
    char *g = gstr(path);
    char *prog = malloc(strlen(native) + strlen(g) + 1);
    sprintf(prog, "%s%s", native, g);
    char **av = gvec(argv);
    extern char **environ;
    char **ge = envp ? gvec(envp) : NULL;
    size_t n = 0, k = 0;
    while (ge && ge[n]) n++;
    char **ev = calloc(n + 8, sizeof *ev);
    for (size_t i = 0; i < n; i++)
        if (strncmp(ge[i], "IRIX4_", 6)) ev[k++] = ge[i];
    for (char **e = environ; *e; e++)
        if (!strncmp(*e, "IRIX4_", 6)) ev[k++] = *e;
    ev[k] = NULL;
    if (access(prog, X_OK) != 0) { err(G_ENOENT); return; }
    execve(prog, av, ev);
    herr();
}

static uint32_t guest_time(void) {
    const char *t = getenv("IRIX4_TIME");
    return t ? (uint32_t)strtoul(t, NULL, 0) : (uint32_t)time(NULL);
}

#ifdef GUEST_NEWSOS
/* 4.3BSD MIPS struct stat (64 bytes) */
static void put_bsd_stat(uint32_t buf, const struct stat *st) {
    for (int i = 0; i < 64; i += 4) MEM32(buf + i) = 0;
    MEM16(buf + 0) = (uint16_t)(st->st_dev & 0x7FFF);
    MEM32(buf + 4) = (uint32_t)st->st_ino;
    MEM16(buf + 8) = (uint16_t)st->st_mode;
    MEM16(buf + 10) = (uint16_t)(st->st_nlink > 0x7FFF ? 0x7FFF : st->st_nlink);
    MEM32(buf + 20) = (uint32_t)(st->st_size > 0x7FFFFFFF ? 0x7FFFFFFF : st->st_size);
    MEM32(buf + 24) = (uint32_t)st->st_atime;
    MEM32(buf + 32) = (uint32_t)st->st_mtime;
    MEM32(buf + 40) = (uint32_t)st->st_ctime;
    MEM32(buf + 48) = 4096;
    MEM32(buf + 52) = (uint32_t)((st->st_size + 511) / 512);
}

void do_syscall(void) {
    uint32_t num = gr[2] - SYS;
    switch (num) {
    case 1: fflush(NULL); exit((int)(A(0) & 0xFF));
    case 2: case 66: { /* fork, vfork */
        fflush(NULL);
        pid_t pid = fork();
        if (pid < 0) herr();
        else if (pid == 0) ok2((uint32_t)getppid(), 1);
        else ok2((uint32_t)pid, 0);
        return;
    }
    case 3: { uint32_t n = A(2); uint8_t *b = malloc(n ? n : 1);
        ssize_t r = read((int)A(0), b, n);
        if (r < 0) herr(); else { to_guest(A(1), b, (size_t)r); ok((uint32_t)r); }
        free(b); return; }
    case 4: { uint32_t n = A(2); uint8_t *b = malloc(n ? n : 1);
        from_guest(b, A(1), n);
        ssize_t r = write((int)A(0), b, n);
        if (r < 0) herr(); else ok((uint32_t)r);
        free(b); return; }
    case 5: sys_open(A(0), A(1), A(2)); return;
    case 6: if (close((int)A(0)) < 0) herr(); else ok(0); return;
    case 7: case 84: { /* wait4(pid, &status, options, rusage) */
        int st; pid_t p = wait(&st);
        if (p < 0) { herr(); return; }
        uint32_t s = WIFEXITED(st) ? (uint32_t)(WEXITSTATUS(st) & 0xFF) << 8 : (uint32_t)(WTERMSIG(st) & 0x7F);
        if (A(1)) MEM32(A(1)) = s;
        ok2((uint32_t)p, s); return;
    }
    case 8: sys_open(A(0), 0x1 | 0x200 | 0x400, A(1)); return; /* creat */
    case 10: { char *g = gstr(A(0)), *p = host_path(g); if (unlink(p) < 0) herr(); else ok(0); free(g); free(p); return; }
    case 11: sys_exec(A(0), A(1), 0); return;
    case 59: sys_exec(A(0), A(1), A(2)); return;
    case 15: { char *g = gstr(A(0)), *p = host_path(g); if (chmod(p, A(1) & 07777) < 0) herr(); else ok(0); free(g); free(p); return; }
    case 17: if (A(0) > cur_brk) cur_brk = A(0); ok(0); return; /* obreak */
    case 19: { off_t r = lseek((int)A(0), (off_t)(int32_t)A(1), (int)A(2)); if (r < 0) herr(); else ok((uint32_t)r); return; }
    case 20: ok2((uint32_t)getpid(), (uint32_t)getppid()); return;
    case 24: case 47: ok2(0, 0); return; /* getuid, getgid */
    case 33: { char *g = gstr(A(0)), *p = host_path(g); int m = (int)(A(1) & 7);
        if (access(p, m ? m : F_OK) < 0) herr(); else ok(0); free(g); free(p); return; }
    case 37: ok(0); return; /* kill */
    case 38: case 40: { /* stat, lstat */
        char *g = gstr(A(0)), *p = host_path(g); struct stat st;
        if (stat(p, &st) < 0) herr(); else { put_bsd_stat(A(1), &st); ok(0); }
        free(g); free(p); return; }
    case 41: { int r = dup((int)A(0)); if (r < 0) herr(); else ok((uint32_t)r); return; }
    case 54: err(G_ENOTTY); return; /* ioctl */
    case 60: ok((uint32_t)umask((mode_t)A(0))); return;
    case 62: { struct stat st; if (fstat((int)A(0), &st) < 0) herr(); else { put_bsd_stat(A(1), &st); ok(0); } return; }
    case 64: ok(4096); return; /* getpagesize */
    case 89: ok(64); return; /* getdtablesize */
    case 90: { int r = dup2((int)A(0), (int)A(1)); if (r < 0) herr(); else ok((uint32_t)r); return; }
    case 92: { int r; /* fcntl */
        if (A(1) == 0) r = fcntl((int)A(0), F_DUPFD, (int)A(2));
        else if (A(1) == 3) r = 2;
        else r = 0;
        if (r < 0) herr(); else ok((uint32_t)r); return; }
    case 103: case 108: case 109: case 110: case 112: ok(0); return; /* sigreturn sigvec sigblock sigsetmask sigstack */
    case 116: /* gettimeofday */
        if (A(0)) { MEM32(A(0)) = guest_time(); MEM32(A(0) + 4) = 0; }
        ok(0); return;
    case 117: if (A(1)) for (int i = 0; i < 72; i += 4) MEM32(A(1) + i) = 0; ok(0); return; /* getrusage */
    case 121: { uint32_t total = 0; /* writev */
        for (uint32_t i = 0; i < A(2); i++) {
            uint32_t base = MEM32(A(1) + 8 * i), n = MEM32(A(1) + 8 * i + 4);
            uint8_t *b = malloc(n ? n : 1); from_guest(b, base, n);
            ssize_t r = write((int)A(0), b, n); free(b);
            if (r < 0) { herr(); return; }
            total += (uint32_t)r;
        }
        ok(total); return; }
    case 128: { char *a = gstr(A(0)), *b = gstr(A(1)), *pa = host_path(a), *pb = host_path(b);
        if (rename(pa, pb) < 0) herr(); else ok(0);
        free(a); free(b); free(pa); free(pb); return; }
    default:
        err(G_EINVAL); /* e.g. 152, a NEWS-OS call the driver tolerates failing */
    }
    (void)arg;
}
#else
void do_syscall(void) {
    uint32_t num = gr[2] - SYS;
    switch (num) {
    case 1: /* exit */ fflush(NULL); exit((int)(A(0) & 0xFF));
    case 2: { /* fork */
        fflush(NULL);
        pid_t pid = fork();
        if (pid < 0) herr();
        else if (pid == 0) ok2((uint32_t)getppid(), 1);
        else ok2((uint32_t)pid, 0);
        return;
    }
    case 3: { /* read */
        uint32_t n = A(2); uint8_t *b = malloc(n ? n : 1);
        ssize_t r = read((int)A(0), b, n);
        if (r < 0) herr(); else { to_guest(A(1), b, (size_t)r); ok((uint32_t)r); }
        free(b); return;
    }
    case 4: { /* write */
        uint32_t n = A(2); uint8_t *b = malloc(n ? n : 1);
        from_guest(b, A(1), n);
        ssize_t r = write((int)A(0), b, n);
        if (r < 0) herr(); else ok((uint32_t)r);
        free(b); return;
    }
    case 5: sys_open(A(0), A(1), A(2)); return;
    case 6: if (close((int)A(0)) < 0) herr(); else ok(0); return;
    case 7: { /* wait */
        int st; pid_t p = wait(&st);
        if (p < 0) { herr(); return; }
        uint32_t s = WIFEXITED(st) ? (uint32_t)(WEXITSTATUS(st) & 0xFF) << 8 : (uint32_t)(WTERMSIG(st) & 0x7F);
        ok2((uint32_t)p, s); return;
    }
    case 8: sys_open(A(0), 0x1 | 0x100 | 0x200, A(1)); return; /* creat */
    case 10: { char *g = gstr(A(0)), *p = host_path(g); if (unlink(p) < 0) herr(); else ok(0); free(g); free(p); return; }
    case 11: sys_exec(A(0), A(1), 0); return; /* execv */
    case 59: sys_exec(A(0), A(1), A(2)); return; /* execve */
    case 13: ok(guest_time()); return; /* time */
    case 15: { char *g = gstr(A(0)), *p = host_path(g); if (chmod(p, A(1) & 07777) < 0) herr(); else ok(0); free(g); free(p); return; }
    case 17: /* brk: memory is pre-reserved, just track it */
        if (A(0) > cur_brk) cur_brk = A(0);
        ok(0); return;
    case 18: case 117: { /* stat, lstat */
        char *g = gstr(A(0)), *p = host_path(g); struct stat st;
        if (stat(p, &st) < 0) herr(); else { put_stat(A(1), &st); ok(0); }
        free(g); free(p); return;
    }
    case 19: { /* lseek */
        off_t r = lseek((int)A(0), (off_t)(int32_t)A(1), (int)A(2));
        if (r < 0) herr(); else ok((uint32_t)r); return;
    }
    case 20: ok2((uint32_t)getpid(), (uint32_t)getppid()); return;
    case 24: case 47: ok2(0, 0); return; /* getuid, getgid */
    case 28: { struct stat st; if (fstat((int)A(0), &st) < 0) herr(); else { put_stat(A(1), &st); ok(0); } return; }
    case 30: case 37: case 40: case 48: case 50: case 82: ok(0); return; /* utime kill syssgi signal sysmips sginap */
    case 33: { /* access */
        char *g = gstr(A(0)), *p = host_path(g); int m = (int)(A(1) & 7);
        if (access(p, m ? m : F_OK) < 0) herr(); else ok(0);
        free(g); free(p); return;
    }
    case 41: { int r = dup((int)A(0)); if (r < 0) herr(); else ok((uint32_t)r); return; }
    case 43: { /* times */
        if (A(0)) for (int i = 0; i < 4; i++) MEM32(A(0) + 4 * i) = 0;
        struct tms t; ok((uint32_t)times(&t) & 0x7FFFFFFF); return;
    }
    case 54: err(G_ENOTTY); return; /* ioctl */
    case 60: ok((uint32_t)umask((mode_t)A(0))); return;
    case 62: { /* fcntl */
        int r;
        if (A(1) == 0) r = fcntl((int)A(0), F_DUPFD, (int)A(2));
        else if (A(1) == 1 || A(1) == 2) r = 0;
        else if (A(1) == 3) r = 2;
        else r = 0;
        if (r < 0) herr(); else ok((uint32_t)r); return;
    }
    case 63: ok(0x7FFFFFFF); return; /* ulimit */
    case 114: { /* rename */
        char *a = gstr(A(0)), *b = gstr(A(1)), *pa = host_path(a), *pb = host_path(b);
        if (rename(pa, pb) < 0) herr(); else ok(0);
        free(a); free(b); free(pa); free(pb); return;
    }
    default:
        fprintf(stderr, "%s (recompiled): unimplemented syscall %u\n", guest_name, num);
        err(G_EINVAL);
    }
    (void)arg;
}
#endif

/* ---- startup ------------------------------------------------------------ */
static void cleanup_tmp(void) {
    if (own_tmp && getpid() == tmp_owner) {
        char cmd[4096];
        snprintf(cmd, sizeof cmd, "rm -rf '%s'", tmpdir);
        if (system(cmd)) {}
    }
}

static char *dir_up(const char *path, int levels) {
    char *p = realpath(path, NULL);
    if (!p) p = strdup(path);
    for (int i = 0; i < levels; i++) { char *s = strrchr(p, '/'); if (s) *s = 0; }
    return p;
}

int main(int argc, char **argv) {
    extern char **environ;
    mem = mmap(NULL, 1ull << 32, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANON | MAP_NORESERVE, -1, 0);
    if (mem == MAP_FAILED) { perror("mmap guest memory"); return 127; }

    root = getenv("IRIX4_ROOT");
    native = getenv("IRIX4_NATIVE");
    if (!native) {
        /* binaries live at $IRIX4_NATIVE/<guest path>; guess from our own path depth */
        const char *g = guest_name;
        int depth = 0;
        for (const char *c = g; *c; c++) depth += *c == '/';
        native = dir_up(argv[0], depth);
        setenv("IRIX4_NATIVE", native, 1);
    }
    if (!root) { fprintf(stderr, "%s (recompiled): set IRIX4_ROOT to the compiler sysroot\n", guest_name); return 127; }
    tmpdir = getenv("IRIX4_TMP");
    if (!tmpdir) {
        char tmpl[] = "/tmp/irix4cc-XXXXXX";
        tmpdir = strdup(mkdtemp(tmpl));
        setenv("IRIX4_TMP", tmpdir, 1);
        own_tmp = 1;
        tmp_owner = getpid();
        atexit(cleanup_tmp);
    }

    for (uint32_t i = 0; i < guest_section_count; i++) {
        const struct section_image *s = &guest_sections[i];
        memcpy(mem + s->vaddr, s->words, (size_t)s->nwords * 4);
    }
    cur_brk = guest_image_end;

    /* stack: argc, argv[], 0, envp[], 0 -- guest environment = minimal IRIX one */
    const char *env[] = {"PATH=/usr/bin:/bin", "TMPDIR=/tmp"};
    int nenv = 2;
    uint32_t strp = STACK_TOP - 0x10000, ptrs[4096];
    int np = 0;
    for (int i = 0; i < argc; i++) {
        ptrs[np++] = strp;
        to_guest(strp, argv[i], strlen(argv[i]) + 1);
        strp += (uint32_t)strlen(argv[i]) + 1;
    }
    for (int i = 0; i < nenv; i++) {
        ptrs[np++] = strp;
        to_guest(strp, env[i], strlen(env[i]) + 1);
        strp += (uint32_t)strlen(env[i]) + 1;
    }
    uint32_t nvec = 1 + (uint32_t)argc + 1 + (uint32_t)nenv + 1;
    uint32_t sp = (STACK_TOP - 0x10000 - 4 * nvec - 64) & ~15u;
    uint32_t k = 0;
    MEM32(sp + 4 * k++) = (uint32_t)argc;
    for (int i = 0; i < argc; i++) MEM32(sp + 4 * k++) = ptrs[i];
    MEM32(sp + 4 * k++) = 0;
    for (int i = 0; i < nenv; i++) MEM32(sp + 4 * k++) = ptrs[argc + i];
    MEM32(sp + 4 * k++) = 0;
    gr[29] = sp;
    (void)environ;

    uint32_t pc = guest_entry;
    for (;;) pc = dispatch(pc);
}
