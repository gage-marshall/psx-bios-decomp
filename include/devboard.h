#ifndef DEVBOARD_H
#define DEVBOARD_H

/*
 * Development-board (DTL-H2000) hardware that the retail BIOS was built without.
 *
 * The BIOS source evidently supported both: the retail ROM still contains code for
 * the DTL-H2000's boot-mode DIP switch and SCN2681 DUART tty, compiled for hardware
 * that isn't there. On retail the DIP switch address comes out as 0 (code reads the
 * byte at address 0 and nothing calls it).
 *
 * DTL-H2000 addresses are from psx-spx (expansionportpio):
 *   1F802040h  DEV8: DIP switch (boot mode)
 *   1F802020h  DUART (SCN2681) channel A, used by the "tty(s2681)" driver
 * and from the DTL-H2000 ROM itself (configure.py --bios dtlh2000 defines BIOS_DTLH2000):
 *   1F802042h  boot progress (POST) codes; retail writes them to 1F802041h
 */
#ifdef BIOS_DTLH2000
#define DIP_SWITCH_ADDR 0x1F802040
#define POST_ADDR       0x1F802042
#else
#define DIP_SWITCH_ADDR 0
#define POST_ADDR       0x1F802041
#endif

#define DIP_SWITCH (*(volatile unsigned char *)DIP_SWITCH_ADDR)

#endif
