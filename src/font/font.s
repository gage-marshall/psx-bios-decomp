/*
 * The ROM font, read in place (ROM 0x64000-0x80000): the kanji ROM (Krom2RawAdd, kernel/krom.c)
 * and the shell's fonts. The same glyphs in every BIOS (font_[a-e].inc, made by
 * tools/shell/assets.py --font); the Japanese shells' data run past 0x64000, so their font piece
 * starts at 0x66000.
 *
 * The shell reads the ROM version text from 0xBFC7FF32, inside the font area: the version and
 * copyright strings in a zero-filled 0x60-byte block written over the glyphs there (v1.0J has no
 * text: the glyphs show). v3.0J's longer copyright needed 0x70 bytes, and v4.0J's block was
 * written over v3.0J's: its tail still holds v3.0J's "Inc." (documented garbage, like the
 * v1.0-v2.0 images' stale bytes).
 */
#include "version.h"

#define COPYRIGHT_95	"Copyright 1993,1994,1995 (C) Sony Computer Entertainment Inc."
#define COPYRIGHT_96	"Copyright 1993-1996 (C) Sony Computer Entertainment Inc."
#define COPYRIGHT_97	"Copyright 1993-1997 (C) Sony Computer Entertainment Inc."
#define COPYRIGHT_00	"Copyright 1993-2000 (C) Sony Computer Entertainment Inc."
/* zeros after the two strings to fill the block (the version strings are all 33 characters) */
#define PAD_95		0
#define PAD_96		5
#define PAD_97		5
#define PAD_00		5

#if defined(BIOS_SCPH1000)
#define FONT_JP
#elif defined(BIOS_SCPH3000)
#define FONT_JP
#define ROM_VERSION_TEXT	"System ROM Version 1.1 01/22/1995"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_95
#define TEXT_PAD		PAD_95
#elif defined(BIOS_SCPH1001_V20)
#define ROM_VERSION_TEXT	"System ROM Version 2.0 05/07/95 A"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_95
#define TEXT_PAD		PAD_95
#elif defined(BIOS_SCPH1002_V20)
#define ROM_VERSION_TEXT	"System ROM Version 2.0 05/10/95 E"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_95
#define TEXT_PAD		PAD_95
#elif defined(BIOS_SCPH1001_V21)
#define ROM_VERSION_TEXT	"System ROM Version 2.1 07/17/95 A"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_95
#define TEXT_PAD		PAD_95
#elif defined(BIOS_SCPH1002_V21)
#define ROM_VERSION_TEXT	"System ROM Version 2.1 07/17/95 E"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_95
#define TEXT_PAD		PAD_95
#elif defined(BIOS_SCPH3500)
#define FONT_JP
#define ROM_VERSION_TEXT	"System ROM Version 2.1 07/17/95 J"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_95
#define TEXT_PAD		PAD_95
#elif defined(BIOS_SCPH1001_V22)
#define ROM_VERSION_TEXT	"System ROM Version 2.2 12/04/95 A"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_95
#define TEXT_PAD		PAD_95
#elif defined(BIOS_DTLH1100)
#define FONT_JP
#define ROM_VERSION_TEXT	"System ROM Version 2.2 03/06/96 D"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_95
#define TEXT_PAD		PAD_95
#elif defined(BIOS_SCPH1002_V22)
#define ROM_VERSION_TEXT	"System ROM Version 2.2 12/04/95 E"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_95
#define TEXT_PAD		PAD_95
#elif defined(BIOS_SCPH5000) || defined(BIOS_SCPH5903)
#define FONT_JP
#define ROM_VERSION_TEXT	"System ROM Version 2.2 12/04/95 J"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_95
#define TEXT_PAD		PAD_95
#elif defined(BIOS_SCPH5501)
#define ROM_VERSION_TEXT	"System ROM Version 3.0 11/18/96 A"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_96
#define TEXT_PAD		PAD_96
#elif defined(BIOS_SCPH5502)
#define ROM_VERSION_TEXT	"System ROM Version 3.0 01/06/97 E"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_97
#define TEXT_PAD		PAD_97
#elif defined(BIOS_SCPH5500)
#define FONT_JP
#define ROM_VERSION_TEXT	"System ROM Version 3.0 09/09/96 J"
#define ROM_COPYRIGHT_TEXT	"Copyright 1993,1994,1995,1996 (C) Sony Computer Entertainment Inc."
#define TEXT_PAD		11			/* to 0x70 bytes: the text needs more than 0x60 */
#elif defined(BIOS_SCPH7000)
#define FONT_JP
#define ROM_VERSION_TEXT	"System ROM Version 4.0 08/18/97 J"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_97
#define TEXT_PAD		PAD_97
#define TEXT_BLOCK_OVER_30J			/* written over v3.0J's block */
#elif defined(BIOS_SCPH7001)
#define ROM_VERSION_TEXT	"System ROM Version 4.1 12/16/97 A"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_97
#define TEXT_PAD		PAD_97
#elif defined(BIOS_SCPH7002)
#define ROM_VERSION_TEXT	"System ROM Version 4.1 12/16/97 E"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_97
#define TEXT_PAD		PAD_97
#elif defined(BIOS_SCPH7000W)
#define ROM_VERSION_TEXT	"System ROM Version 4.1 11/14/97 A"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_97
#define TEXT_PAD		PAD_97
#elif defined(BIOS_SCPH100)
#define ROM_VERSION_TEXT	"System ROM Version 4.3 03/11/00 J"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_00
#define TEXT_PAD		PAD_00
#elif defined(BIOS_SCPH101_V44)
#define ROM_VERSION_TEXT	"System ROM Version 4.4 03/24/00 A"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_00
#define TEXT_PAD		PAD_00
#elif defined(BIOS_SCPH102_V44)
#define ROM_VERSION_TEXT	"System ROM Version 4.4 03/24/00 E"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_00
#define TEXT_PAD		PAD_00
#elif defined(BIOS_SCPH101_V45)
#define ROM_VERSION_TEXT	"System ROM Version 4.5 05/25/00 A"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_00
#define TEXT_PAD		PAD_00
#elif defined(BIOS_SCPH102_V45)
#define ROM_VERSION_TEXT	"System ROM Version 4.5 05/25/00 E"
#define ROM_COPYRIGHT_TEXT	COPYRIGHT_00
#define TEXT_PAD		PAD_00
#endif

	.text
	.globl	rom_font
rom_font:
#ifndef FONT_JP
#include "font_a.inc"
#endif
#include "font_b.inc"
#ifndef ROM_VERSION_TEXT
#include "font_c.inc"
#include "font_d.inc"
#else
	.asciiz	ROM_VERSION_TEXT		/* 0xBFC7FF32 (no label: as0 would word-align it) */
	.asciiz	ROM_COPYRIGHT_TEXT
#if TEXT_PAD
	.space	TEXT_PAD
#endif
#ifndef BIOS_SCPH5500			/* (v3.0J's block covers font_d) */
#ifdef TEXT_BLOCK_OVER_30J
	.asciiz	"Inc."				/* the end of v3.0J's copyright */
	.space	11
#else
#include "font_d.inc"
#endif
#endif
#endif
#include "font_e.inc"
