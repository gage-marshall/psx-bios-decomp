/*
 * rom/header: the ROM header after the reset code, part of the first objects in ROM (0x80): 16
 * constant bytes, then at 0x100 the build date (BCD) and a version word, the maker and the
 * model/author string. v2.1 on start the second string word-aligned; the boot code follows at
 * the next 16-byte boundary.
 */
#include "version.h"

#if defined(BIOS_DTLH2000)
#define ROM_DATE	0x19940728
#define ROM_VERSION	0x2000
#define ROM_MODEL	"DTL-H2000"
#elif defined(ROM_V1)
#define ROM_DATE	0x19940922
#define ROM_VERSION	3
#define ROM_MODEL	"CEX-1000 KT-3  by S.O."
#elif defined(ROM_V21)
#define ROM_DATE	0x19940922
#define ROM_VERSION	3
#define ROM_MODEL	"CEX-3000 KT-3  by K.S."
#elif defined(BIOS_SCPH7000)
#define ROM_DATE	0x19970529
#define ROM_VERSION	3
#define ROM_MODEL	"CEX-7000/-7001 by K.S.    "
#else
#define ROM_DATE	0x19951204
#define ROM_VERSION	3
#define ROM_MODEL	"CEX-3000/1001/1002 by K.S."
#endif

	.text
	.byte	0x00, 0x08, 0x3C, 0x00, 0x34, 0x08, 0x35, 0x00		/* (the same in every BIOS) */
	.byte	0x1F, 0x01, 0x3C, 0x00, 0x10, 0x28, 0xAC, 0x00
	.space	0x70
	.globl	rom_header
rom_header:				/* GetSystemInfo(0), (1) */
	.word	ROM_DATE
	.word	ROM_VERSION
	.asciiz	"Sony Computer Entertainment Inc."
#if !defined(BIOS_DTLH2000) && !defined(ROM_V1)	/* (a label in .text is word-aligned) */
	.align	2
	.globl	rom_banner
rom_banner:				/* GetSystemInfo(2), from v2.1 on */
#endif
	.asciiz	ROM_MODEL
