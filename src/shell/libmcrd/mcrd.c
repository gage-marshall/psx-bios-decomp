/*
 * shell/libmcrd: Sony's memory card library (libmcrd, MemCard*), linked into the v4.x shells.
 * The card functions start a small state machine (one step per VSync, _mcrd_vsync) and the caller
 * polls MemCardSync or gets MemCardCallback's function called; the file functions work
 * synchronously through the BIOS file calls. The card's events: four "software" ones for the
 * BIOS card driver (0xF4000001) and four "hardware" ones (0xF0000011).
 *
 * Built with the MIPS compiler like the shell (2.x code). Two objects: this one and the step
 * stack (mcrdstep.c); as a library, their sections are padded to 8 bytes, not 16 (the gaps
 * that remain here at 16 are the original's alignment). The card initialisation is shared with
 * the card manager (menu_card_lib_ready).
 */
#include "common.h"

extern int VSyncCallback();
extern int printf();             /* printf */
extern int A_memcpy();             /* memcpy */
extern int B_InitCARD2();             /* InitCARD2 */
extern int B_StartCARD2();             /* StartCARD2 */
extern int ChangeClearPAD();             /* ChangeClearPAD */
extern int _bu_init();             /* _bu_init */
extern int _card_auto();             /* _card_auto */
extern int B_OpenEvent();             /* OpenEvent */
extern int B_EnableEvent();             /* EnableEvent */
extern int B_TestEvent();             /* TestEvent */
extern int SYS_ExitCriticalSection();
extern int A_strcpy();
extern int firstfile2();             /* firstfile2 */
extern int nextfile();             /* nextfile */
extern int strcat();             /* strcat */
extern int SYS_EnterCriticalSection();
extern int B_erase();
extern int B_open();             /* open */
extern int B_read();             /* read */
extern int B_close();             /* close */
extern int B_write();             /* write */
extern int B__new_card();             /* _new_card */
extern int _card_info();             /* _card_info */
extern int B_CloseEvent();             /* CloseEvent */
extern int A_card_write_test();
extern int A__card_load();
extern int B_lseek();
extern int B_format();
extern int B__card_write();
extern int gfx_set_capture_buf();
extern int menu_card_lib_ready;

typedef int (*MCRD_FUNC)();

long MemCardSync();
long (*MemCardCallback())();
long MemCardAccept();
long _mcrd_exist_step();
long _mcrd_accept_step();
long _mcrd_read_step();
long _mcrd_write_step();
long _mcrd_readfile_step();
long _mcrd_writefile_step();
long _mcrd_result();
void _mcrd_vsync();
void _mcrd_path();
long _mcrd_init_card();
void _mcrd_open_events();
void _mcrd_end();
void _mcrd_close_events();
void _mcrd_clear_events();
long _mcrd_wait_sw();
long _mcrd_wait_hw();
long _mcrd_test_sw();
long _mcrd_test_hw();
void _mcrd_reset_steps();
void _mcrd_push_step();
void _mcrd_run_step();
long _mcrd_steps_done();

#ifdef SHELL_V40
/*
 * v4.0J links libmcrd after the PsyQ GCC objects, whose data ends 8 bytes into a 16-byte line
 * (at 0x800792D8; the ROM's libmcrd data starts there). Here every object's data is padded to 16,
 * so those last two words of the GCC data (unreferenced) are kept at the start of this file's.
 * (v4.1 links libmcrd after pointer.c: its data starts on a 16-byte line.)
 */
static long mcrd_gcc_data_tail[2] = { 0x13187350, 0x5037DAE3 };
#endif

/* this object's .bss (0x800B8A70 in v4.0J, 0x800B4D80 in v4.1) */
static long mcrd_ev_sw_ioe, mcrd_ev_sw_error, mcrd_ev_sw_timeout, mcrd_ev_sw_newcard;
static long mcrd_ev_hw_ioe, mcrd_ev_hw_error, mcrd_ev_hw_timeout, mcrd_ev_hw_newcard;
static volatile long mcrd_sw_ioe, mcrd_sw_error, mcrd_sw_timeout, mcrd_sw_newcard;
static volatile long mcrd_hw_ioe, mcrd_hw_error, mcrd_hw_timeout, mcrd_hw_newcard;
static long mcrd_known;                 /* a bit per channel: the card there was seen */
static volatile struct {
    long cmd;                           /* the running command (0: none) */
    long result;
} mcrd_now;
static volatile struct {
    long done;                          /* a command finished (MemCardSync) */
    long chan;
} mcrd_ctl;
static long mcrd_fd;
static long mcrd_ofs;
static struct {
    long bytes;
    long adrs;
} mcrd_io;
static char mcrd_file[0x20];
static long (*mcrd_callback)();
static struct {
    long cmd;                           /* the finished command and its result */
    long result;
} mcrd_last;
static long mcrd_unused_b08;            /* unreferenced */
static long (*mcrd_saved_callback)();
static long mcrd_exist_retry;
static long mcrd_exist_status;
static long mcrd_accept_retry;
static long mcrd_accept_status;
static long mcrd_accept_new;

void _mcrd_hold_callback()
{
    mcrd_saved_callback = MemCardCallback(0);
}

void _mcrd_restore_callback()
{
    MemCardCallback(mcrd_saved_callback);
}

void MemCardInit()
{
    mcrd_known = 0;
    mcrd_callback = 0;
    _mcrd_init_card();
}

void MemCardEnd()
{
    _mcrd_end();
}

void MemCardStart()
{
    _mcrd_reset_steps();
    mcrd_now.cmd = 0;
    mcrd_now.result = 0;
    mcrd_ctl.done = 0;
    mcrd_fd = -1;
    _mcrd_open_events();
    VSyncCallback(_mcrd_vsync);
}

void MemCardStop()
{
    while (mcrd_now.cmd != 0)
        ;
    VSyncCallback(0);
    _mcrd_close_events();
}

long MemCardExist(chan)
    long chan;
{
    if (mcrd_now.cmd != 0) {
        printf("Access Denied. : event multipul open\n");
        return 0;
    }
    mcrd_now.cmd = 1;
    mcrd_now.result = 0;
    *(long *)&mcrd_ctl.done = 0;        /* not volatile, so as1 hoists the call's lui above it */
    mcrd_ctl.chan = chan;
    _mcrd_push_step(_mcrd_exist_step);
    return 1;
}

/* NON_MATCHING: 5/37, 4 bytes longer. The ROM reloads mcrd_known at each use; uopt keeps the static
 * in a register. `static volatile` reloads it but the function grows (123 to 125 words, 9/33), the
 * single `mcrd_known |=` sites in MemCardCreateFile, MemCardDeleteFile, MemCardFormat and
 * MemCardGetDirentry each pick up 4 real diffs, and _mcrd_test_hw (which does not use the flag)
 * shrinks by 2 words. */
long _mcrd_exist_step(step)
    long *step;
{
    switch (*step) {
    case 0:
        mcrd_exist_retry = 0;
        mcrd_exist_status = 0;
        _mcrd_clear_events();
        *step = 10;
    case 10:
        _card_info(mcrd_ctl.chan);
        (*step)++;
        break;
    case 11:
        if (_mcrd_test_sw() == 0)
            break;
        mcrd_exist_status = _mcrd_wait_sw();
        switch (mcrd_exist_status) {
        case 4:
            mcrd_known |= 1 << mcrd_ctl.chan;
            mcrd_now.result = _mcrd_result(mcrd_exist_status);
            return 1;
        case 0:
            if (!(mcrd_known & (1 << mcrd_ctl.chan))) {
                mcrd_known |= 1 << mcrd_ctl.chan;
                mcrd_exist_status = 4;
            }
            mcrd_now.result = _mcrd_result(mcrd_exist_status);
            return 1;
        case 1:
            if (++mcrd_exist_retry < 0x10) {
                *step = 10;
                break;
            }
        default:
            mcrd_known &= ~(1 << mcrd_ctl.chan);
            mcrd_now.result = _mcrd_result(mcrd_exist_status);
            return 1;
        }
        break;
    }
    return 0;
}

long MemCardAccept(chan)
    long chan;
{
    if (mcrd_now.cmd != 0) {
        printf("Access Denied. : event multipul open\n");
        return 0;
    }
    mcrd_now.cmd = 2;
    mcrd_now.result = 0;
    *(long *)&mcrd_ctl.done = 0;        /* not volatile, so as1 hoists the call's lui above it */
    mcrd_ctl.chan = chan;
    _mcrd_push_step(_mcrd_accept_step);
    return 1;
}

/* NON_MATCHING: the case blocks are laid out in another order and the step pointer lives in another register */
long _mcrd_accept_step(step)
    long *step;
{
    switch (*step) {
    case 0:
        mcrd_accept_new = 0;
        mcrd_accept_status = 0;
        mcrd_accept_retry = 0;
        _mcrd_push_step(_mcrd_exist_step);
        *step = 10;
        break;
    case 10:
        if (mcrd_now.result == 0) {
            *step = 30;
            break;
        }
        if (mcrd_now.result != 3)
            return 1;
        mcrd_accept_new = 1;
        _mcrd_clear_events();
        A_card_write_test(mcrd_ctl.chan);
        *step = 21;
        break;
    case 21:
        if (_mcrd_test_hw() == 0)
            break;
        _mcrd_wait_hw();
        *step = 30;
    case 30:
        _mcrd_clear_events();
        A__card_load(mcrd_ctl.chan);
        (*step)++;
        break;
    case 31:
        if (_mcrd_test_sw() == 0)
            break;
        mcrd_accept_status = _mcrd_wait_sw();
        switch (mcrd_accept_status) {
        case 4:
            mcrd_now.result = 4;
            return 1;
        case 0:
            if (mcrd_accept_new != 0)
                mcrd_now.result = 3;
            else
                mcrd_now.result = 0;
            return 1;
        case 1:
            if (++mcrd_accept_retry < 0x10) {
                *step = 0;
                break;
            }
        default:
            mcrd_now.result = _mcrd_result(mcrd_accept_status);
            return 1;
        }
        break;
    }
    return 0;
}

long MemCardOpen(chan, file, flag)
    long chan;
    char *file;
    long flag;
{
    long rslt;
    int retry;

    retry = 0;
    if (mcrd_fd >= 0) {
        printf("Access Denied. : file already open.\n");
        return -1;
    }
    _mcrd_path(chan, mcrd_file);
    strcat(mcrd_file, file);
    mcrd_ctl.chan = chan;
    for (;;) {
        if ((mcrd_fd = B_open(mcrd_file, flag | 0x8000)) >= 0)
            break;
        _mcrd_hold_callback();
        MemCardAccept(chan);
        MemCardSync(0, 0, &rslt);
        _mcrd_restore_callback();
        if (rslt == 3)
            continue;
        if (rslt == 2 && ++retry < 0x10)
            continue;
        if (rslt == 0)
            rslt = 5;
        return rslt;
    }
    return 0;
}

void MemCardClose()
{
    if (mcrd_fd >= 0) {
        B_close(mcrd_fd);
        mcrd_fd = -1;
    }
}

long MemCardReadData(adrs, ofs, bytes)
    long *adrs;
    long ofs;
    long bytes;
{
    if (mcrd_fd < 0) {
        printf("Access Denied. : file not open.\n");
        return 0;
    }
    if (mcrd_now.cmd != 0) {
        printf("Access Denied. : event multipul open\n");
        return 0;
    }
    if (bytes % 128 != 0) {
        printf("Access Denied. : invalid data size ( not 128bytes unit\n");
        return 0;
    }
    mcrd_now.cmd = 5;
    mcrd_now.result = 0;
    mcrd_ctl.done = 0;
    mcrd_ofs = ofs;
    mcrd_io.adrs = (long)adrs;
    mcrd_io.bytes = bytes;
    _mcrd_push_step(_mcrd_read_step);
    return 1;
}

long _mcrd_read_step(step)
    long *step;
{
    static int retry = 0;
    long r;

    switch (*step) {
    case 0:
        *step = 10;
        retry = 0;
    case 10:
        while (B_lseek(mcrd_fd, mcrd_ofs, 0) != mcrd_ofs)
            ;
        *step = 20;
        break;
    case 20:
        _mcrd_clear_events();
        while (B_read(mcrd_fd, mcrd_io.adrs, mcrd_io.bytes) != 0)
            ;
        *step = 30;
        break;
    case 30:
        if (_mcrd_test_sw() == 0)
            break;
        r = _mcrd_wait_sw();
        if (r == 1 && ++retry < 0x10) {
            *step = 10;
            break;
        }
        mcrd_now.result = _mcrd_result(r);
        return 1;
    }
    return 0;
}

long MemCardWriteData(adrs, ofs, bytes)
    long *adrs;
    long ofs;
    long bytes;
{
    if (mcrd_fd < 0) {
        printf("Access Denied. : file not open.\n");
        return 0;
    }
    if (mcrd_now.cmd != 0) {
        printf("Access Denied. : event multipul open\n");
        return 0;
    }
    if (bytes % 128 != 0) {
        printf("Access Denied. : invalid data size\n");
        return 0;
    }
    mcrd_now.cmd = 6;
    mcrd_now.result = 0;
    mcrd_ctl.done = 0;
    mcrd_ofs = ofs;
    mcrd_io.adrs = (long)adrs;
    mcrd_io.bytes = bytes;
    _mcrd_push_step(_mcrd_write_step);
    return 1;
}

long _mcrd_write_step(step)
    long *step;
{
    static int retry = 0;
    long r;

    switch (*step) {
    case 0:
        *step = 10;
        retry = 0;
    case 10:
        while (B_lseek(mcrd_fd, mcrd_ofs, 0) != mcrd_ofs)
            ;
        *step = 20;
        break;
    case 20:
        _mcrd_clear_events();
        while (B_write(mcrd_fd, mcrd_io.adrs, mcrd_io.bytes) != 0)
            ;
        *step = 30;
        break;
    case 30:
        if (_mcrd_test_sw() == 0)
            break;
        r = _mcrd_wait_sw();
        if (r == 1 && ++retry < 0x10) {
            *step = 10;
            break;
        }
        mcrd_now.result = _mcrd_result(r);
        return 1;
    }
    return 0;
}

long MemCardReadFile(chan, file, adrs, ofs, bytes)
    long chan;
    char *file;
    long *adrs;
    long ofs;
    long bytes;
{
    if (mcrd_now.cmd != 0) {
        printf("Access Denied. : system busy\n");
        return 0;
    }
    if (bytes % 128 != 0) {
        printf("Access Denied. : invalid data size\n");
        return 0;
    }
    _mcrd_path(chan, mcrd_file);
    strcat(mcrd_file, file);
    mcrd_now.cmd = 3;
    mcrd_now.result = 0;
    mcrd_ctl.done = 0;
    mcrd_ofs = ofs;
    mcrd_io.adrs = (long)adrs;
    mcrd_io.bytes = bytes;
    mcrd_ctl.chan = chan;
    _mcrd_push_step(_mcrd_readfile_step);
    return 1;
}

/* NON_MATCHING: 2/15, one word short. The ROM stores the result (its own lui) before loading the
 * file handle, and B_close's delay slot is a nop; ours moves that store into the delay slot, so
 * every earlier branch is off by one word. Joining the store onto the close, splitting the call
 * result, and a volatile load of mcrd_fd stay at 2/15 or get worse. */
long _mcrd_readfile_step(step)
    long *step;
{
    static int retry = 0;
    long r;

    switch (*step) {
    case 0:
        retry = 0;
        _mcrd_push_step(_mcrd_exist_step);
        *step = 10;
        break;
    case 10:
        if (mcrd_now.result != 0)
            return 1;
        if ((mcrd_fd = B_open(mcrd_file, 0x8001)) < 0) {
            mcrd_now.result = 5;
            return 1;
        }
    case 11:
        while (B_lseek(mcrd_fd, mcrd_ofs, 0) != mcrd_ofs)
            ;
        *step = 20;
        break;
    case 20:
        _mcrd_clear_events();
        while (B_read(mcrd_fd, mcrd_io.adrs, mcrd_io.bytes) != 0)
            ;
        *step = 30;
        break;
    case 30:
        if (_mcrd_test_sw() == 0)
            break;
        r = _mcrd_wait_sw();
        if (r == 1 && ++retry < 0x10) {
            *step = 11;
            break;
        }
        mcrd_now.result = _mcrd_result(r);
        B_close(mcrd_fd);
        mcrd_fd = -1;
        return 1;
    }
    return 0;
}

long MemCardWriteFile(chan, file, adrs, ofs, bytes)
    long chan;
    char *file;
    long *adrs;
    long ofs;
    long bytes;
{
    if (mcrd_now.cmd != 0) {
        printf("Access Denied. : system busy\n");
        return 0;
    }
    if (bytes % 128 != 0) {
        printf("Access Denied. : invalid data size\n");
        return 0;
    }
    _mcrd_path(chan, mcrd_file);
    strcat(mcrd_file, file);
    mcrd_now.cmd = 4;
    mcrd_now.result = 0;
    mcrd_ctl.done = 0;
    mcrd_ofs = ofs;
    mcrd_io.adrs = (long)adrs;
    mcrd_io.bytes = bytes;
    mcrd_ctl.chan = chan;
    _mcrd_push_step(_mcrd_writefile_step);
    return 1;
}

/* NON_MATCHING: as _mcrd_readfile_step (the same store-into-the-delay-slot, and the same joins do
 * not move it) */
long _mcrd_writefile_step(step)
    long *step;
{
    static int retry = 0;
    long r;

    switch (*step) {
    case 0:
        retry = 0;
        _mcrd_push_step(_mcrd_exist_step);
        *step = 10;
        break;
    case 10:
        if (mcrd_now.result != 0)
            return 1;
        if ((mcrd_fd = B_open(mcrd_file, 0x8001)) < 0) {
            mcrd_now.result = 5;
            return 1;
        }
    case 11:
        while (B_lseek(mcrd_fd, mcrd_ofs, 0) != mcrd_ofs)
            ;
        *step = 20;
        break;
    case 20:
        _mcrd_clear_events();
        while (B_write(mcrd_fd, mcrd_io.adrs, mcrd_io.bytes) != 0)
            ;
        *step = 30;
        break;
    case 30:
        if (_mcrd_test_sw() == 0)
            break;
        r = _mcrd_wait_sw();
        if (r == 1 && ++retry < 0x10) {
            *step = 11;
            break;
        }
        mcrd_now.result = _mcrd_result(r);
        B_close(mcrd_fd);
        mcrd_fd = -1;
        return 1;
    }
    return 0;
}

/* NON_MATCHING: the loop: the ROM tests i < ofs before the copy and keeps i/n in other registers */
long MemCardGetDirentry(chan, name, dir, files, ofs, max)
    long chan;
    char *name;
    char *dir;
    long *files;
    long ofs;
    long max;
{
    char path[0x20];
    char ent[0x28];
    long rslt;
    long end;
    int retry;
    int n, i;

    if (mcrd_now.cmd != 0) {
        printf("Access Denied. : system busy\n");
        return -1;
    }
    _mcrd_path(chan, path);
    strcat(path, name);
    end = ofs + max;
    mcrd_known |= 1 << mcrd_ctl.chan;
    retry = 0;
    rslt = 0;
    n = 0;
    for (i = 0; i < end; i++) {
        if (i == 0) {
            while (firstfile2(path, ent) == 0) {
                _mcrd_hold_callback();
                MemCardAccept(chan);
                MemCardSync(0, 0, &rslt);
                _mcrd_restore_callback();
                if (rslt == 0)
                    goto found;
                if (++retry >= 0x10)
                    return rslt;
            }
        } else if (nextfile(ent) == 0) {
            break;
        }
    found:
        if (i >= ofs && dir != 0) {
            A_memcpy(dir + n++ * 0x28, ent, 0x28);
        }
    }
    if (files != 0)
        *files = n;
    return 0;
}

long (*MemCardCallback(func))()
    long (*func)();
{
    long (*old)();

    old = mcrd_callback;
    mcrd_callback = func;
    return old;
}

long MemCardSync(mode, cmds, rslt)
    long mode;
    long *cmds;
    long *rslt;
{
    long cmd, result;

    if (mcrd_now.cmd == 0 && mcrd_ctl.done == 0)
        return -1;
    cmd = mcrd_now.cmd;
    result = mcrd_now.result;
    if (mode == 0) {
        while (mcrd_ctl.done == 0)
            ;
        if (rslt != 0)
            *rslt = mcrd_last.result;
        if (cmds != 0)
            *cmds = mcrd_last.cmd;
        mcrd_ctl.done = 0;
        return 1;
    }
    if (mcrd_ctl.done == 0) {
        if (rslt != 0)
            *rslt = result;
        if (cmds != 0)
            *cmds = cmd;
        return 0;
    }
    if (rslt != 0)
        *rslt = mcrd_last.result;
    if (cmds != 0)
        *cmds = mcrd_last.cmd;
    mcrd_ctl.done = 0;
    return 1;
}

long MemCardCreateFile(chan, file, blocks)
    long chan;
    char *file;
    long blocks;
{
    int retry;
    long rslt;
    long fd;
    char path[0x20];

    retry = 0;
    if (mcrd_now.cmd != 0) {
        printf("Access Denied. : system busy\n");
        return -1;
    }
    _mcrd_path(chan, path);
    strcat(path, file);
    mcrd_known |= 1 << mcrd_ctl.chan;
    if ((fd = B_open(path, 1)) >= 0) {
        B_close(fd);
        return 6;
    }
    for (;;) {
        if ((fd = B_open(path, (blocks << 16) | 0x200)) >= 0)
            break;
        _mcrd_hold_callback();
        MemCardAccept(chan);
        MemCardSync(0, 0, &rslt);
        _mcrd_restore_callback();
        if (rslt == 0)
            return 7;
        if (rslt == 3)
            continue;
        if (rslt == 2 && ++retry < 0x10)
            continue;
        if (rslt == 0)
            rslt = 5;
        return rslt;
    }
    B_close(fd);
    return 0;
}

long MemCardDeleteFile(chan, file)
    long chan;
    char *file;
{
    long rslt;
    int retry;
    char path[0x20];

    retry = 0;
    if (mcrd_now.cmd != 0) {
        printf("Access Denied. : system busy\n");
        return -1;
    }
    _mcrd_path(chan, path);
    strcat(path, file);
    mcrd_known |= 1 << mcrd_ctl.chan;
    for (;;) {
        if ((rslt = B_erase(path)) != 0)
            break;
        _mcrd_hold_callback();
        MemCardAccept(chan);
        MemCardSync(0, 0, &rslt);
        _mcrd_restore_callback();
        if (rslt == 3)
            continue;
        if (rslt == 2 && ++retry < 0x10)
            continue;
        if (rslt == 0)
            rslt = 5;
        return rslt;
    }
    return 0;
}

long MemCardFormat(chan)
    long chan;
{
    long r;
    char path[0x40];

    if (mcrd_now.cmd != 0) {
        printf("Access Denied. : system busy\n");
        return -1;
    }
    mcrd_known |= 1 << mcrd_ctl.chan;
    _mcrd_path(chan, path);
    _mcrd_clear_events();
    B_format(path);
    r = _mcrd_wait_hw();
    return _mcrd_result(r);
}

long MemCardUnformat(chan)
    long chan;
{
    int i;
    char buf[0x80];

    if (mcrd_now.cmd != 0) {
        printf("Access Denied. : system busy\n");
        return -1;
    }
    for (i = 0; i < 0x80; i++)
        buf[i] = 0xFF;
    for (i = 0; i != 0xF; i++) {
        _mcrd_clear_events();
        B__new_card();
        B__card_write(chan, i, buf);
        if (_mcrd_wait_hw() != 0)
            return 0;
    }
    return 1;
}

/* NON_MATCHING: one epilogue, `addu $v0, $v1`. The default (r >= 5) branches to the last case's
 * `b`, so that case's delay slot `ori $v1, $a0, 0x8000` runs. A declared result, `register`
 * included, is spilled (frame 0x8, 10/9). Returning from each case is five `jr` with the value in
 * $v0 (6/6). Reusing `r` shares the epilogue but keeps the value in $a0, and the default branch
 * lands on the epilogue itself (0/7). */
long _mcrd_result(r)
    long r;
{
    register long ret;

    switch (r) {
    case 0:
        ret = 0;
        break;
    case 1:
        ret = 1;
        break;
    case 2:
        ret = 3;
        break;
    case 3:
        ret = 2;
        break;
    case 4:
        ret = r | 0x8000;
        break;
    }
    return ret;
}

/* NON_MATCHING: the ROM loads the callback before setting the done flag and copies the last command through other registers */
void _mcrd_vsync()
{
    long (*func)();

    gfx_set_capture_buf(0);
    if (_mcrd_steps_done() == 0) {
        _mcrd_run_step();
        if (_mcrd_steps_done() != 0) {
            func = mcrd_callback;
            mcrd_ctl.done = 1;
            mcrd_last.cmd = mcrd_now.cmd;
            mcrd_last.result = mcrd_now.result;
            mcrd_now.cmd = 0;
            mcrd_now.result = 0;
            if (func != 0)
                (*func)(mcrd_last.cmd, mcrd_last.result);
        }
    }
}

void _mcrd_path(chan, path)
    long chan;
    char *path;
{
    A_strcpy(path, "bu00:");
    path[2] = chan / 16 + '0';
    path[3] = chan % 16 + '0';
}

long _mcrd_sw_ioe() { mcrd_sw_ioe = 1; return 0; }
long _mcrd_sw_error() { mcrd_sw_error = 1; return 0; }
long _mcrd_sw_timeout() { mcrd_sw_timeout = 1; return 0; }
long _mcrd_sw_newcard() { mcrd_sw_newcard = 1; return 0; }
long _mcrd_hw_ioe() { mcrd_hw_ioe = 1; return 0; }
long _mcrd_hw_error() { mcrd_hw_error = 1; return 0; }
long _mcrd_hw_timeout() { mcrd_hw_timeout = 1; return 0; }
long _mcrd_hw_newcard() { mcrd_hw_newcard = 1; return 0; }

long _mcrd_init_card()
{
    if (menu_card_lib_ready == 0) {
        B_InitCARD2();
        B_StartCARD2();
        ChangeClearPAD(0);
        _bu_init();
        _card_auto(1);
        menu_card_lib_ready = 1;
    }
    return 0;
}

void _mcrd_open_events()
{
    long crit;

    crit = SYS_EnterCriticalSection();
    mcrd_ev_sw_ioe = B_OpenEvent(0xF4000001, 4, 0x1000, _mcrd_sw_ioe);
    mcrd_ev_sw_error = B_OpenEvent(0xF4000001, 0x8000, 0x1000, _mcrd_sw_error);
    mcrd_ev_sw_timeout = B_OpenEvent(0xF4000001, 0x100, 0x1000, _mcrd_sw_timeout);
    mcrd_ev_sw_newcard = B_OpenEvent(0xF4000001, 0x2000, 0x1000, _mcrd_sw_newcard);
    mcrd_ev_hw_ioe = B_OpenEvent(0xF0000011, 4, 0x1000, _mcrd_hw_ioe);
    mcrd_ev_hw_error = B_OpenEvent(0xF0000011, 0x8000, 0x1000, _mcrd_hw_error);
    mcrd_ev_hw_timeout = B_OpenEvent(0xF0000011, 0x100, 0x1000, _mcrd_hw_timeout);
    mcrd_ev_hw_newcard = B_OpenEvent(0xF0000011, 0x2000, 0x1000, _mcrd_hw_newcard);
    B_EnableEvent(mcrd_ev_sw_ioe);
    B_EnableEvent(mcrd_ev_sw_error);
    B_EnableEvent(mcrd_ev_sw_timeout);
    B_EnableEvent(mcrd_ev_sw_newcard);
    B_EnableEvent(mcrd_ev_hw_ioe);
    B_EnableEvent(mcrd_ev_hw_error);
    B_EnableEvent(mcrd_ev_hw_timeout);
    B_EnableEvent(mcrd_ev_hw_newcard);
    _mcrd_clear_events();
    if (crit == 1)
        SYS_ExitCriticalSection();
}

void _mcrd_end()
{
}

void _mcrd_close_events()
{
    long crit;

    crit = SYS_EnterCriticalSection();
    B_CloseEvent(mcrd_ev_sw_ioe);
    B_CloseEvent(mcrd_ev_sw_error);
    B_CloseEvent(mcrd_ev_sw_timeout);
    B_CloseEvent(mcrd_ev_sw_newcard);
    B_CloseEvent(mcrd_ev_hw_ioe);
    B_CloseEvent(mcrd_ev_hw_error);
    B_CloseEvent(mcrd_ev_hw_timeout);
    B_CloseEvent(mcrd_ev_hw_newcard);
    if (crit == 1)
        SYS_ExitCriticalSection();
}

void _mcrd_clear_events()
{
    B_TestEvent(mcrd_ev_sw_ioe);
    B_TestEvent(mcrd_ev_sw_error);
    B_TestEvent(mcrd_ev_sw_timeout);
    B_TestEvent(mcrd_ev_sw_newcard);
    B_TestEvent(mcrd_ev_hw_ioe);
    B_TestEvent(mcrd_ev_hw_error);
    B_TestEvent(mcrd_ev_hw_timeout);
    B_TestEvent(mcrd_ev_hw_newcard);
    mcrd_sw_ioe = mcrd_sw_error = mcrd_sw_timeout = mcrd_sw_newcard = 0;
    mcrd_hw_ioe = mcrd_hw_error = mcrd_hw_timeout = mcrd_hw_newcard = 0;
}

long _mcrd_wait_sw()
{
    long r;

    do {
        r = mcrd_sw_ioe + mcrd_sw_error * 2 + mcrd_sw_timeout * 4 + mcrd_sw_newcard * 8;
    } while (r == 0);
    B_TestEvent(mcrd_ev_hw_ioe);
    B_TestEvent(mcrd_ev_hw_error);
    B_TestEvent(mcrd_ev_hw_timeout);
    B_TestEvent(mcrd_ev_hw_newcard);
    mcrd_sw_ioe = mcrd_sw_error = mcrd_sw_timeout = mcrd_sw_newcard = 0;
    r >>= 1;
    return r;
}

long _mcrd_wait_hw()
{
    long r;

    do {
        r = mcrd_hw_ioe + mcrd_hw_error * 2 + mcrd_hw_timeout * 4 + mcrd_hw_newcard * 8;
    } while (r == 0);
    B_TestEvent(mcrd_ev_sw_ioe);
    B_TestEvent(mcrd_ev_sw_error);
    B_TestEvent(mcrd_ev_sw_timeout);
    B_TestEvent(mcrd_ev_sw_newcard);
    mcrd_hw_ioe = mcrd_hw_error = mcrd_hw_timeout = mcrd_hw_newcard = 0;
    r >>= 1;
    return r;
}

long _mcrd_test_sw()
{
    long r;

    r = mcrd_sw_ioe + mcrd_sw_error * 2 + mcrd_sw_timeout * 4 + mcrd_sw_newcard * 8;
    return r;
}

long _mcrd_test_hw()
{
    long r;

    r = mcrd_hw_ioe + mcrd_hw_error * 2 + mcrd_hw_timeout * 4 + mcrd_hw_newcard * 8;
    return r;
}
