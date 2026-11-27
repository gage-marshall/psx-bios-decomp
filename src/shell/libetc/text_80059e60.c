/*
 * shell/libetc: SIO (pad/memory-card serial port) control-register helpers from Sony's libetc,
 * plus the small wrappers that start/read the pad. Three ports (0..2): D_80079CF4 points at an
 * array of 0x10-byte port records; D_80079CF0 at the SIO register block.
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

extern void func_8005A090();
extern void func_8005A920();
extern void func_8005A9C0();
extern void func_8005ABF0();
extern void func_8005AC00();

extern struct SioRegs *D_80079CF0;
extern struct Port *D_80079CF4;
extern int D_80079CF8[];
extern int D_80079F70;
extern int D_800DEF10;
extern int D_800DEF14;

/* NON_MATCHING: ROM compares the masked port with slti after a different mask/branch layout (flag logic reproduced, 34/42 words differ) */
int func_80059E60(port, baud, flags)
    int port;
    int baud;
    int flags;
{
    struct Port *p;
    int ctrl;

    port &= 0xFFFF;
    baud &= 0xFFFF;
    if (port >= 3) {
        return 0;
    }
    p = &D_80079CF4[port];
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

unsigned short func_80059F08(port)
    int port;
{
    port &= 0xFFFF;
    if (port >= 3) {
        return 0;
    }
    return D_80079CF4[port].stat;
}

/* NON_MATCHING: ROM evaluates the SIO pointer first (lui $2 before the andi); operand order/registers differ (10/17) */
int func_80059F40(port)
    int port;
{
    port &= 0xFFFF;
    D_80079CF0->ctrl = D_80079CF0->ctrl | D_80079CF8[port];
    if (port >= 3) {
        return 0;
    }
    return 1;
}

/* NON_MATCHING: same as func_80059F40 (10/13) */
int func_80059F84(port)
    int port;
{
    port &= 0xFFFF;
    D_80079CF0->ctrl = D_80079CF0->ctrl & ~D_80079CF8[port];
    return 1;
}

int func_80059FB8(port)
    int port;
{
    port &= 0xFFFF;
    if (port >= 3) {
        return 0;
    }
    D_80079CF4[port].stat = 0;
    return 1;
}

void func_80059FF0(arg)
    int arg;
{
    D_80079F70 = arg;
    D_800DEF14 = 0;
    D_800DEF10 = -1;
    func_8005A090();
    func_8005A920(0x20000001, &D_800DEF10);
    func_8005A9C0(0);
}

int func_8005A044(arg)
    int arg;
{
    func_8005ABF0();
    return ~D_800DEF10;
}

void func_8005A06C()
{
    func_8005AC00();
}
