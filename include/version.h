#ifndef VERSION_H
#define VERSION_H

/*
 * Which BIOS is being built. configure.py defines BIOS_<ID> (BIOS_SCPH5501, BIOS_DTLH2000, ...).
 *
 * The ROM code and kernel (ROM 0x0-0x18000) were built only a few times, and each build was
 * then shipped with several shells:
 *   DTL-H2000          the development board's ROM (BIOS_DTLH2000)
 *   ROM_V1             v1.0J, v1.1J, v2.0A, v2.0E (the same bytes in all four)
 *   (neither)          v2.1 to v4.5, e.g. SCPH-5501
 * Code that differs between these builds tests the macros below.
 */
#if defined(BIOS_SCPH1000)
#define ROM_V1
#endif

#endif
