/*
 * shell/libmcrd: Sony's memory card library (libmcrd, MemCard*), linked into the v4.x shells.
 * The card functions start a small state machine (one step per VSync, _mcrd_vsync) and the caller
 * polls MemCardSync or gets MemCardCallback's function called; the file functions work
 * synchronously through the BIOS file calls. The card's events: four "software" ones for the
 * BIOS card driver (0xF4000001) and four "hardware" ones (0xF0000011).
 *
 * Built with the MIPS compiler like the shell (2.x code: one object; the shell's own card code
 * and the sound scope sit around it). Its card initialisation is shared with the card manager
 * (menu_card_lib_ready).
 */
#include "common.h"

extern int VSyncCallback();
extern int func_8005A950();             /* printf */
extern int func_8005A990();             /* memcpy */
extern int func_8005A9A0();             /* InitCARD2 */
extern int func_8005A9B0();             /* StartCARD2 */
extern int func_8005A9C0();             /* ChangeClearPAD */
extern int func_8005A9D0();             /* _bu_init */
extern int func_8005A9E0();             /* _card_auto */
extern int func_8005AA10();             /* OpenEvent */
extern int func_8005AA20();             /* EnableEvent */
extern int func_8005AA40();             /* TestEvent */
extern int SYS_ExitCriticalSection();
extern int A_strcpy();
extern int func_8005AA70();             /* firstfile2 */
extern int func_8005AA80();             /* nextfile */
extern int func_8005AA90();             /* strcat */
extern int SYS_EnterCriticalSection();
extern int B_erase();
extern int func_8005AAF0();             /* open */
extern int func_8005AB00();             /* read */
extern int func_8005AB10();             /* close */
extern int func_8005AB20();             /* write */
extern int func_8005AB40();             /* _new_card */
extern int func_8005AB50();             /* _card_info */
extern int func_8005AB70();             /* CloseEvent */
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

/* this object's .data starts with two unreferenced words (0x800792D0 in v4.0J) */
static long mcrd_unused_2d0[2] = { 0x13187350, 0x5037DAE3 };

/* this object's .bss (0x800B8A70 in v4.0J) */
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
static long mcrd_unused_b24, mcrd_unused_b28, mcrd_unused_b2c;     /* unreferenced */
static long mcrd_step_state[4][4];
static long (*mcrd_step_func[4])();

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

/* NON_MATCHING: one instruction pair: the ROM hoists the next call's lui above the
 * mcrd_ctl.done store (as1 doesn't move it across the source line here) */
long MemCardExist(chan)
    long chan;
{
    if (mcrd_now.cmd != 0) {
        func_8005A950("Access Denied. : event multipul open\n");
        return 0;
    }
    mcrd_now.cmd = 1;
    mcrd_now.result = 0;
    mcrd_ctl.done = 0;
    mcrd_ctl.chan = chan;
    _mcrd_push_step(_mcrd_exist_step);
    return 1;
}

/* NON_MATCHING: mcrd_known stays in memory in the ROM (reloaded per use); ours keeps it in a register for the function (4 bytes longer) */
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
        func_8005AB50(mcrd_ctl.chan);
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

/* NON_MATCHING: one instruction pair: the ROM hoists the next call's lui above the
 * mcrd_ctl.done store (as1 doesn't move it across the source line here) */
long MemCardAccept(chan)
    long chan;
{
    if (mcrd_now.cmd != 0) {
        func_8005A950("Access Denied. : event multipul open\n");
        return 0;
    }
    mcrd_now.cmd = 2;
    mcrd_now.result = 0;
    mcrd_ctl.done = 0;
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
        func_8005A950("Access Denied. : file already open.\n");
        return -1;
    }
    _mcrd_path(chan, mcrd_file);
    func_8005AA90(mcrd_file, file);
    mcrd_ctl.chan = chan;
    for (;;) {
        if ((mcrd_fd = func_8005AAF0(mcrd_file, flag | 0x8000)) >= 0)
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
        func_8005AB10(mcrd_fd);
        mcrd_fd = -1;
    }
}

long MemCardReadData(adrs, ofs, bytes)
    long *adrs;
    long ofs;
    long bytes;
{
    if (mcrd_fd < 0) {
        func_8005A950("Access Denied. : file not open.\n");
        return 0;
    }
    if (mcrd_now.cmd != 0) {
        func_8005A950("Access Denied. : event multipul open\n");
        return 0;
    }
    if (bytes % 128 != 0) {
        func_8005A950("Access Denied. : invalid data size ( not 128bytes unit\n");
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
        while (func_8005AB00(mcrd_fd, mcrd_io.adrs, mcrd_io.bytes) != 0)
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
        func_8005A950("Access Denied. : file not open.\n");
        return 0;
    }
    if (mcrd_now.cmd != 0) {
        func_8005A950("Access Denied. : event multipul open\n");
        return 0;
    }
    if (bytes % 128 != 0) {
        func_8005A950("Access Denied. : invalid data size\n");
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
        while (func_8005AB20(mcrd_fd, mcrd_io.adrs, mcrd_io.bytes) != 0)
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
        func_8005A950("Access Denied. : system busy\n");
        return 0;
    }
    if (bytes % 128 != 0) {
        func_8005A950("Access Denied. : invalid data size\n");
        return 0;
    }
    _mcrd_path(chan, mcrd_file);
    func_8005AA90(mcrd_file, file);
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

/* NON_MATCHING: the end: the ROM stores the result before loading the file handle for close (an extra load-delay nop); ours schedules the store into the call's delay slot */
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
        if ((mcrd_fd = func_8005AAF0(mcrd_file, 0x8001)) < 0) {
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
        while (func_8005AB00(mcrd_fd, mcrd_io.adrs, mcrd_io.bytes) != 0)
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
        func_8005AB10(mcrd_fd);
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
        func_8005A950("Access Denied. : system busy\n");
        return 0;
    }
    if (bytes % 128 != 0) {
        func_8005A950("Access Denied. : invalid data size\n");
        return 0;
    }
    _mcrd_path(chan, mcrd_file);
    func_8005AA90(mcrd_file, file);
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

/* NON_MATCHING: as _mcrd_readfile_step */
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
        if ((mcrd_fd = func_8005AAF0(mcrd_file, 0x8001)) < 0) {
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
        while (func_8005AB20(mcrd_fd, mcrd_io.adrs, mcrd_io.bytes) != 0)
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
        func_8005AB10(mcrd_fd);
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
        func_8005A950("Access Denied. : system busy\n");
        return -1;
    }
    _mcrd_path(chan, path);
    func_8005AA90(path, name);
    end = ofs + max;
    mcrd_known |= 1 << mcrd_ctl.chan;
    retry = 0;
    rslt = 0;
    n = 0;
    for (i = 0; i < end; i++) {
        if (i == 0) {
            while (func_8005AA70(path, ent) == 0) {
                _mcrd_hold_callback();
                MemCardAccept(chan);
                MemCardSync(0, 0, &rslt);
                _mcrd_restore_callback();
                if (rslt == 0)
                    goto found;
                if (++retry >= 0x10)
                    return rslt;
            }
        } else if (func_8005AA80(ent) == 0) {
            break;
        }
    found:
        if (i >= ofs && dir != 0) {
            func_8005A990(dir + n++ * 0x28, ent, 0x28);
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
        func_8005A950("Access Denied. : system busy\n");
        return -1;
    }
    _mcrd_path(chan, path);
    func_8005AA90(path, file);
    mcrd_known |= 1 << mcrd_ctl.chan;
    if ((fd = func_8005AAF0(path, 1)) >= 0) {
        func_8005AB10(fd);
        return 6;
    }
    for (;;) {
        if ((fd = func_8005AAF0(path, (blocks << 16) | 0x200)) >= 0)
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
    func_8005AB10(fd);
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
        func_8005A950("Access Denied. : system busy\n");
        return -1;
    }
    _mcrd_path(chan, path);
    func_8005AA90(path, file);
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
        func_8005A950("Access Denied. : system busy\n");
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
        func_8005A950("Access Denied. : system busy\n");
        return -1;
    }
    for (i = 0; i < 0x80; i++)
        buf[i] = 0xFF;
    for (i = 0; i != 0xF; i++) {
        _mcrd_clear_events();
        func_8005AB40();
        B__card_write(chan, i, buf);
        if (_mcrd_wait_hw() != 0)
            return 0;
    }
    return 1;
}

/* NON_MATCHING: the ROM keeps the result in $v1 although the default case leaves it unset; ours gives it a stack slot */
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
        func_8005A9A0();
        func_8005A9B0();
        func_8005A9C0(0);
        func_8005A9D0();
        func_8005A9E0(1);
        menu_card_lib_ready = 1;
    }
    return 0;
}

void _mcrd_open_events()
{
    long crit;

    crit = SYS_EnterCriticalSection();
    mcrd_ev_sw_ioe = func_8005AA10(0xF4000001, 4, 0x1000, _mcrd_sw_ioe);
    mcrd_ev_sw_error = func_8005AA10(0xF4000001, 0x8000, 0x1000, _mcrd_sw_error);
    mcrd_ev_sw_timeout = func_8005AA10(0xF4000001, 0x100, 0x1000, _mcrd_sw_timeout);
    mcrd_ev_sw_newcard = func_8005AA10(0xF4000001, 0x2000, 0x1000, _mcrd_sw_newcard);
    mcrd_ev_hw_ioe = func_8005AA10(0xF0000011, 4, 0x1000, _mcrd_hw_ioe);
    mcrd_ev_hw_error = func_8005AA10(0xF0000011, 0x8000, 0x1000, _mcrd_hw_error);
    mcrd_ev_hw_timeout = func_8005AA10(0xF0000011, 0x100, 0x1000, _mcrd_hw_timeout);
    mcrd_ev_hw_newcard = func_8005AA10(0xF0000011, 0x2000, 0x1000, _mcrd_hw_newcard);
    func_8005AA20(mcrd_ev_sw_ioe);
    func_8005AA20(mcrd_ev_sw_error);
    func_8005AA20(mcrd_ev_sw_timeout);
    func_8005AA20(mcrd_ev_sw_newcard);
    func_8005AA20(mcrd_ev_hw_ioe);
    func_8005AA20(mcrd_ev_hw_error);
    func_8005AA20(mcrd_ev_hw_timeout);
    func_8005AA20(mcrd_ev_hw_newcard);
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
    func_8005AB70(mcrd_ev_sw_ioe);
    func_8005AB70(mcrd_ev_sw_error);
    func_8005AB70(mcrd_ev_sw_timeout);
    func_8005AB70(mcrd_ev_sw_newcard);
    func_8005AB70(mcrd_ev_hw_ioe);
    func_8005AB70(mcrd_ev_hw_error);
    func_8005AB70(mcrd_ev_hw_timeout);
    func_8005AB70(mcrd_ev_hw_newcard);
    if (crit == 1)
        SYS_ExitCriticalSection();
}

void _mcrd_clear_events()
{
    func_8005AA40(mcrd_ev_sw_ioe);
    func_8005AA40(mcrd_ev_sw_error);
    func_8005AA40(mcrd_ev_sw_timeout);
    func_8005AA40(mcrd_ev_sw_newcard);
    func_8005AA40(mcrd_ev_hw_ioe);
    func_8005AA40(mcrd_ev_hw_error);
    func_8005AA40(mcrd_ev_hw_timeout);
    func_8005AA40(mcrd_ev_hw_newcard);
    mcrd_sw_ioe = mcrd_sw_error = mcrd_sw_timeout = mcrd_sw_newcard = 0;
    mcrd_hw_ioe = mcrd_hw_error = mcrd_hw_timeout = mcrd_hw_newcard = 0;
}

long _mcrd_wait_sw()
{
    long r;

    do {
        r = mcrd_sw_ioe + mcrd_sw_error * 2 + mcrd_sw_timeout * 4 + mcrd_sw_newcard * 8;
    } while (r == 0);
    func_8005AA40(mcrd_ev_hw_ioe);
    func_8005AA40(mcrd_ev_hw_error);
    func_8005AA40(mcrd_ev_hw_timeout);
    func_8005AA40(mcrd_ev_hw_newcard);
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
    func_8005AA40(mcrd_ev_sw_ioe);
    func_8005AA40(mcrd_ev_sw_error);
    func_8005AA40(mcrd_ev_sw_timeout);
    func_8005AA40(mcrd_ev_sw_newcard);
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

static long mcrd_unused_584 = 0;        /* unreferenced */
static long mcrd_unused_588 = 0;
static long mcrd_unused_58c = 0;
static long mcrd_step = -1;             /* the top of the step stack */

void _mcrd_reset_steps()
{
    mcrd_step = -1;
}

void _mcrd_push_step(func)
    long (*func)();
{
    int i;

    if (mcrd_step >= 3) {
        func_8005A950("libmcrd: event overflow\n");
        return;
    }
    mcrd_step++;
    mcrd_step_func[mcrd_step] = func;
    for (i = 0; i < 4; i++)
        mcrd_step_state[mcrd_step][i] = 0;
}

void _mcrd_run_step()
{
    if (mcrd_step >= 0) {
        if (mcrd_step_func[mcrd_step](mcrd_step_state[mcrd_step]) != 0)
            mcrd_step--;
    }
}

long _mcrd_steps_done()
{
    long r;

    if (mcrd_step < 0)
        r = 1;
    else
        r = 0;
    return r;
}
