/*
 * shell/libetc: SIO (pad/memory-card serial port) control-register helpers from Sony's libetc,
 * plus the small wrappers that start/read the pad. Three ports (0..2): sio_ports points at an
 * array of 0x10-byte port records; sio_intr_regs at the SIO register block.
 */
#include "common.h"

struct Port {
    unsigned short stat;
    short pad2;
    short ctrl;     /* value written to the control register */
    short pad6;
    short baud;
    char pad[6];
};

struct SioRegs {
    int pad0;
    int ctrl;
};

extern void ResetCallback();
extern void func_8005A920();
extern void func_8005A9C0();
extern void func_8005ABF0();
extern void func_8005AC00();

/* this file's .data (ROM 0x61CF0): register block, port records, per-port enable bits */
static struct SioRegs *sio_intr_regs = (struct SioRegs *)0x1F801070;
static struct Port *sio_ports = (struct Port *)0x1F801100;
static int sio_enable_bits[2] = { 0x10, 0x20 };

/* pad.c's data (ROM 0x61D00): two words nothing in the BIOS reads, and its RCS id */
int pad_unused_words[4] = { 0x40, 1, 0, 0 };
static char rcsid[] = "pad.c,v 1.1 1995/02/15 04:57:45 shima Exp";
extern int pad_init_arg;
extern int pad_state;
extern int pad_state_aux;

int sio_init_port(port, baud, flags)
    unsigned short port;
    unsigned short baud;
    int flags;
{
    struct Port *p;
    int ctrl;

    if ((int)port >= 3) {
        return 0;
    }
    p = &sio_ports[port];
    p->ctrl = 0;
    p->baud = baud;
    ctrl = 0x48;
    if (port == 0 || port == 1) {
        if (flags & 0x10) {
            ctrl = 0x49;
        }
        if ((flags & 1) == 0) {
            ctrl |= 0x100;
        }
    } else if (port == 2) {
        if (!(flags & 1)) {
            ctrl = 0x248;
        }
    }
    if (flags & 0x1000) {
        ctrl |= 0x10;
    }
    p->ctrl = ctrl;
    return 1;
}

unsigned short sio_get_status(port)
    int port;
{
    port &= 0xFFFF;
    if (port >= 3) {
        return 0;
    }
    return sio_ports[port].stat;
}

int sio_enable_port(port)
    int port;
{
    port &= 0xFFFF;
    sio_intr_regs->ctrl = sio_intr_regs->ctrl | sio_enable_bits[port];
    if (port >= 3) {
        return 0;
    }
    return 1;
}

int sio_disable_port(port)
    int port;
{
    port &= 0xFFFF;
    sio_intr_regs->ctrl = sio_intr_regs->ctrl & ~sio_enable_bits[port];
    return 1;
}

int sio_clear_status(port)
    int port;
{
    port &= 0xFFFF;
    if (port >= 3) {
        return 0;
    }
    sio_ports[port].stat = 0;
    return 1;
}

void PadInit(arg)
    int arg;
{
    pad_init_arg = arg;
    pad_state_aux = 0;
    pad_state = -1;
    ResetCallback();
    func_8005A920(0x20000001, &pad_state);
    func_8005A9C0(0);
}

int PadRead(arg)
    int arg;
{
    func_8005ABF0();
    return ~pad_state;
}

void PadStop()
{
    func_8005AC00();
}
