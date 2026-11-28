#ifndef VERSION_H
#define VERSION_H

/*
 * Which BIOS is being built. configure.py defines BIOS_<ID> (BIOS_SCPH5501, BIOS_DTLH2000, ...).
 *
 * The ROM code and kernel (ROM 0x0-0x18000) were built only a few times, and each build was
 * then shipped with several shells:
 *   DTL-H2000          the development board's ROM (BIOS_DTLH2000)
 *   ROM_V1             v1.0J, v1.1J, v2.0A, v2.0E (the same bytes in all four)
 *   ROM_V21            v2.1A, v2.1E, v2.1J: SCPH-5501's code but for v1.0's RAM_SIZE setup
 *   (none of these)    v2.2 to v4.5, e.g. SCPH-5501 (v3.0J and v4.0J differ in reset only)
 * Code that differs between these builds tests the macros below.
 */
#if defined(BIOS_SCPH1000) || defined(BIOS_SCPH3000) || defined(BIOS_SCPH1001_V20) || \
    defined(BIOS_SCPH1002_V20)
#define ROM_V1
#endif
#if defined(BIOS_SCPH1001_V21) || defined(BIOS_SCPH1002_V21) || defined(BIOS_SCPH3500)
#define ROM_V21
#endif

/*
 * Which shell (ROM 0x18000 on: the boot logos, menus, memory card manager and CD player). Each
 * BIOS has its own build of it, but several share one (identical bytes); SCPH-5501's is the
 * default (none of these).
 */
#if defined(BIOS_SCPH1001_V21) || defined(BIOS_SCPH1001_V22)
#define SHELL_US21      /* US v2.1/v2.2 */
#endif
#if defined(BIOS_SCPH1002_V21) || defined(BIOS_SCPH1002_V22)
#define SHELL_EU21      /* European v2.1/v2.2 */
#endif
#if defined(BIOS_SCPH5502)
#define SHELL_EU30      /* European v3.0 */
#endif
#if defined(BIOS_SCPH1002_V20)
#define SHELL_EU20      /* European v2.0 */
#endif
#if defined(SHELL_EU21) || defined(SHELL_EU30) || defined(SHELL_EU20)
#define SHELL_EU        /* the European shells: the language-free icon menu */
#endif
#if defined(BIOS_SCPH1001_V20)
#define SHELL_US20      /* US v2.0 */
#endif
/*
 * The v2.0 shells (US and European): the older libraries (libcd without cd_ack_irq_flags to
 * cd_cmd_readtoc, libgpu rcsid 1.2), the frame queue on root counter 1, the PAL screen set inside
 * the PAL branch only, mc_continue_copy passing mc_copy_file_step no block count.
 */
#if defined(SHELL_US20) || defined(SHELL_EU20)
#define SHELL_V20
#endif
#if defined(BIOS_SCPH5903)
#define SHELL_VCD22     /* SCPH-5903, v2.2 Video CD model (the shell is at ROM 0x80000) */
#endif
#if defined(BIOS_SCPH3500) || defined(BIOS_SCPH5000)
#define SHELL_JP21      /* Japanese v2.1/v2.2 */
#endif
#if defined(BIOS_DTLH1100)
#define SHELL_DTLH1100  /* v2.2 debugging station (the Japanese v2.2 shell, a few words changed) */
#endif
#if defined(BIOS_SCPH5500)
#define SHELL_JP30      /* Japanese v3.0 */
#endif
/*
 * The Japanese shells (to v3.0): no mouse pointer (no pointer.c), Japanese-text menu images, the
 * green v1 cursor, the "not a PlayStation disc" screen as one 256x226 atlas, the intro model
 * stored as a TMD (compared against the disc's in the strict license check).
 */
#if defined(BIOS_SCPH1000)
#define SHELL_JP10      /* Japanese v1.0 */
#endif
#if defined(BIOS_SCPH3000)
#define SHELL_JP11      /* Japanese v1.1 */
#endif
/*
 * The v1.x shells (Japanese only): older libraries (libgpu sys.c 1.16, libetc intr.c 1.21 and
 * pad.c 1.10, an older libsnd), no genimage.c, the kanji width table before its last corrections.
 */
#if defined(SHELL_JP10) || defined(SHELL_JP11)
#define SHELL_V1X
#endif
#if defined(SHELL_JP21) || defined(SHELL_DTLH1100) || defined(SHELL_JP30) || defined(SHELL_V1X)
#define SHELL_JP
#endif
/*
 * The v4.x shells (stored packed in the ROM): v4.0J, v4.1 (US/Europe; the Net Yaroze's has the
 * same code), v4.3J, v4.4 and v4.5 (PS one). They add Sony's libmcrd (memory card library).
 */
#if defined(BIOS_SCPH7001) || defined(BIOS_SCPH7002) || defined(BIOS_SCPH7000W)
#define SHELL_V41       /* v4.1 USA/Europe */
#endif
#if defined(BIOS_SCPH7000)
#define SHELL_V40       /* Japanese v4.0 */
#endif
#if defined(BIOS_SCPH100)
#define SHELL_V43       /* Japanese v4.3 (PS one) */
#endif
#if defined(BIOS_SCPH101_V44) || defined(BIOS_SCPH102_V44)
#define SHELL_V44       /* v4.4 USA/Europe (PS one) */
#endif
#if defined(BIOS_SCPH101_V45) || defined(BIOS_SCPH102_V45)
#define SHELL_V45       /* v4.5 USA/Europe (PS one) */
#endif
#if defined(SHELL_V43) || defined(SHELL_V44) || defined(SHELL_V45)
#define SHELL_PSONE     /* the PS one shells (one layout; v4.3J 0x20 lower, v4.5 0x10 higher than v4.4) */
#endif
#if defined(SHELL_V41) || defined(SHELL_V43) || defined(SHELL_V44) || defined(SHELL_V45)
#define SHELL_V41ON     /* v4.1 and the PS one shells: the PAL screen's offsets, the new VRAM split */
#endif
#if defined(SHELL_V40) || defined(SHELL_V41ON)
#define SHELL_V4X       /* any v4.x shell: libgte with ratan2 */
#endif
/*
 * Behaviours several shells share (v2.x builds, before SCPH-5501's changes):
 *   SHELL_CDHOOKS_ONCE  the CD player's hook pointer advanced once at install, removed in order
 *   SHELL_FQ_NOFLAG     the frame queue's event in bss, no active flag
 *   SHELL_MC_COPY_WAIT  mc_continue_copy waits a frame on every other step (strict license check)
 */
#if defined(SHELL_US21) || defined(SHELL_JP) || defined(SHELL_V20) || defined(SHELL_EU21)
#define SHELL_CDHOOKS_ONCE
#define SHELL_FQ_NOFLAG
#endif
#if defined(SHELL_US21) || defined(SHELL_JP21) || defined(SHELL_DTLH1100) || defined(SHELL_VCD22) || \
    defined(SHELL_US20)
#define SHELL_MC_COPY_WAIT
#endif

#endif
