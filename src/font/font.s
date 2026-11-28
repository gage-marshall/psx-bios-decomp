/*
 * The ROM font, read in place (ROM 0x64000-0x80000): the kanji ROM (Krom2RawAdd, kernel/krom.c)
 * and the shell's fonts. The shell reads the ROM version text from 0xBFC7FF32, inside the font
 * area, where it was written over glyph data. font_a.inc and font_b.inc are the glyphs before
 * and after it (made by tools/shell/assets.py --font).
 */
#include "version.h"

#define ROM_VERSION_TEXT	"System ROM Version 3.0 11/18/96 A"
#define ROM_COPYRIGHT_TEXT	"Copyright 1993-1996 (C) Sony Computer Entertainment Inc."

	.text
	.globl	rom_font
rom_font:
#include "font_a.inc"
	.asciiz	ROM_VERSION_TEXT	/* 0xBFC7FF32 */
	.asciiz	ROM_COPYRIGHT_TEXT
#include "font_b.inc"
