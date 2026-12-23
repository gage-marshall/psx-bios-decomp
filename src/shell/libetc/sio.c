/*
 * shell/libetc: SIO (pad/memory-card serial port) control-register helpers from Sony's libetc.
 * Three ports (0..2): sio_ports points at an array of 0x10-byte port records; sio_intr_regs at the
 * SIO register block. Its own object, next to pad.c: SCPH-5501 links it before pad.c, the Japanese
 * shells after (their data: pad.c's RCS id first, then this file's words).
 */
#include "common.h"

/* (ctrl and baud are volatile: v1.x's sio_init_port keeps the two stores' order against the
 * port comparison only then; the later shells' code is the same either way) */
struct Port {
    unsigned short stat;
    short pad2;
    volatile short ctrl;    /* value written to the control register */
    short pad6;
    volatile short baud;
    char pad[6];
};

struct SioRegs {
    int pad0;
    int ctrl;
};

/* this file's .data (ROM 0x61CF0): register block, port records, per-port enable bits */
static struct SioRegs *sio_intr_regs = (struct SioRegs *)0x1F801070;
static struct Port *sio_ports = (struct Port *)0x1F801100;
static int sio_enable_bits[2] = { 0x10, 0x20 };
int pad_unused_words[4] = { 0x40, 1, 0, 0 };   /* two words nothing in the BIOS reads */

#ifdef SHELL_V1X
/*
 * (v1.x: the ports are compared with root counter specs written without parentheses, so
 * `port == SIO_PORT1` is `(port == SIO_PORT0) | 1`, always true; a 16-bit port never equals
 * SIO_PORT0 itself)
 */
#define SIO_PORT0       0xF2000000
#define SIO_PORT1       SIO_PORT0|1
#define SIO_PORT2       SIO_PORT0|2
#else
#define SIO_PORT0       0
#define SIO_PORT1       1
#define SIO_PORT2       2
#endif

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
    if (port == SIO_PORT0 || port == SIO_PORT1) {
        if (flags & 0x10) {
            ctrl = 0x49;
        }
        if ((flags & 1) == 0) {
            ctrl |= 0x100;
        }
    } else if (port == SIO_PORT2) {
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
