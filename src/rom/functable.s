/*
 * rom/functable: the A(nn) function table, ROM copy. copy_a_table (rom/vectors.s) copies
 * a_table_rom..a_table_rom_end to RAM 0x200, where the A0 dispatcher (0xA0) finds A(nn) at
 * 0x200 + 4*nn; AdjustA0Table (kernel/entry.s) then patches the file-I/O entries.
 *
 * Builds: DTL-H2000's table ends at A(9Fh) and has its monitor's and the full libcd's functions
 * in some slots; v1.0-v2.0 (ROM_V1) leave A(AFh)-A(B4h) empty; from v2.1 on the copy runs to
 * A(C0h). Slots holding A_4F etc. point at a stub that calls the same A(nn) (unused: it would
 * loop); dev_ok slots are empty entries.
 */
#include "version.h"

	.set	noreorder
	.text
	.globl	a_table_rom
a_table_rom:
	.word	dev_ok		/* A(00h) */
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok		/* A(08h) */
	.word	dev_ok
	.word	todigit
	.word	atof
	.word	strtoul
	.word	strtol
	.word	abs
	.word	labs
	.word	atoi		/* A(10h) */
	.word	atol
	.word	atob
	.word	setjmp
	.word	longjmp
	.word	strcat
	.word	strncat
	.word	strcmp
	.word	strncmp		/* A(18h) */
	.word	strcpy
	.word	strncpy
	.word	strlen
	.word	index
	.word	rindex
	.word	strchr
	.word	strrchr
	.word	strpbrk		/* A(20h) */
	.word	strspn
	.word	strcspn
	.word	strtok
	.word	strstr
	.word	toupper
	.word	tolower
	.word	bcopy
	.word	bzero		/* A(28h) */
	.word	bcmp
	.word	memcpy
	.word	memset
	.word	memmove
	.word	memcmp
	.word	memchr
	.word	rand
	.word	srand		/* A(30h) */
	.word	qsort
	.word	strtod
	.word	malloc
	.word	free
	.word	lsearch
	.word	bsearch
	.word	calloc
	.word	realloc		/* A(38h) */
	.word	InitHeap
#ifdef BIOS_DTLH2000
	.word	cmd_exit		/* A(3Ah) */
#else
	.word	_exit		/* A(3Ah) */
#endif
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	printf
#ifdef BIOS_DTLH2000
	.word	mon_exception		/* A(40h) */
#else
	.word	SystemErrorUnresolvedException		/* A(40h) */
#endif
	.word	LoadTest
	.word	Load
	.word	Exec
	.word	FlushCache
	.word	init_a0_b0_c0_vectors
	.word	GPU_dw
	.word	gpu_send_dma
	.word	SendGP1Command		/* A(48h) */
	.word	GPU_cw
	.word	GPU_cwp
	.word	send_gpu_linked_list
	.word	gpu_abort_dma
	.word	GetGPUStatus
	.word	gpu_sync
	.word	A_4F
	.word	A_50		/* A(50h) */
	.word	LoadExec
#ifdef BIOS_DTLH2000
	.word	A_52		/* A(52h) */
	.word	mon_set_jmpbuf
#else
	.word	GetSysSp		/* A(52h) */
	.word	A_53
#endif
	.word	_96_init
#ifdef BIOS_DTLH2000
	.word	A_70		/* A(55h) */
#else
	.word	_bu_init		/* A(55h) */
#endif
	.word	_96_remove
	.word	dev_ok
	.word	dev_ok		/* A(58h) */
	.word	dev_ok
	.word	dev_ok
#ifdef BIOS_DTLH2000
	.word	atcons_init		/* A(5Bh) */
	.word	atcons_open
	.word	atcons_inout
	.word	atcons_ioctl
#else
	.word	dev_tty_init		/* A(5Bh) */
	.word	dev_tty_open
	.word	dev_tty_in_out
	.word	dev_tty_ioctl
#endif
	.word	dev_cd_open
	.word	dev_cd_read		/* A(60h) */
	.word	dev_cd_close
	.word	dev_cd_firstfile
	.word	dev_cd_nextfile
	.word	dev_cd_chdir
#ifdef BIOS_DTLH2000
	.word	A_65		/* A(65h) */
	.word	A_66
	.word	A_67
	.word	A_68		/* A(68h) */
	.word	A_69
	.word	A_6A
	.word	A_6B
	.word	A_6C
	.word	A_6D
	.word	A_6E
	.word	A_6F
	.word	A_70		/* A(70h) */
#else
	.word	dev_card_open		/* A(65h) */
	.word	dev_card_read
	.word	dev_card_write
	.word	dev_card_close		/* A(68h) */
	.word	dev_card_firstfile
	.word	dev_card_nextfile
	.word	dev_card_erase
	.word	dev_card_undelete
	.word	dev_card_format
	.word	dev_card_rename
	.word	dev_card_ok
	.word	_bu_init		/* A(70h) */
#endif
	.word	_96_init
	.word	_96_remove
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	CdAsyncSeekL		/* A(78h) */
#ifdef BIOS_DTLH2000
	.word	CdAsyncSeekP		/* A(79h) */
	.word	CdAsyncGetLocL
	.word	CdAsyncGetLocP
#else
	.word	dev_ok		/* A(79h) */
	.word	dev_ok
	.word	dev_ok
#endif
	.word	CdAsyncGetStatus
#ifdef BIOS_DTLH2000
	.word	CdAsyncGetParam		/* A(7Dh) */
#else
	.word	dev_ok		/* A(7Dh) */
#endif
	.word	CdAsyncReadSector
#ifdef BIOS_DTLH2000
	.word	CdAsyncReadSector2		/* A(7Fh) */
	.word	CdAsyncGetSector		/* A(80h) */
#else
	.word	dev_ok		/* A(7Fh) */
	.word	dev_ok		/* A(80h) */
#endif
	.word	CdAsyncSetMode
#ifdef BIOS_DTLH2000
	.word	CdAsyncStandby		/* A(82h) */
	.word	CdAsyncPause
	.word	CdAsyncResume
	.word	CdAsyncStop
	.word	CdAsyncMute
	.word	CdAsyncDemute
	.word	CdMix		/* A(88h) */
	.word	CdAsyncGetToc
	.word	CdAsyncGetToc2
	.word	CdAsyncForward
	.word	CdAsyncBackward
	.word	CdAsyncPlay
	.word	CdAsyncXfer		/* A(8Eh): the DTL disc-image upload (nocash: CdAsyncGetStatSpecial) */
	.word	CdAsyncXferEnd
#else
	.word	dev_ok		/* A(82h) */
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok		/* A(88h) */
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
	.word	dev_ok
#endif
	.word	CdromIoIrqFunc1		/* A(90h) */
	.word	CdromDmaIrqFunc1
	.word	CdromIoIrqFunc2
	.word	CdromDmaIrqFunc2
	.word	CdromGetInt5errCode
	.word	CdInitSubFunc
	.word	AddCDROMDevice
#ifdef BIOS_DTLH2000
	.word	A_97		/* A(97h) */
	.word	add_atcons_driver		/* A(98h) */
#else
	.word	AddMemCardDevice		/* A(97h) */
	.word	AddDuartTtyDevice		/* A(98h) */
#endif
	.word	add_nullcon_driver
#ifdef BIOS_DTLH2000
	.word	add_mwin_driver		/* A(9Ah) */
	.word	AddPCDevice
#else
	.word	A_9A		/* A(9Ah) */
	.word	A_9B
#endif
	.word	SetConf
	.word	GetConf
	.word	SetCdromIrqAutoAbort
	.word	SetMem
#ifdef BIOS_DTLH2000
	.globl	a_table_rom_end
a_table_rom_end:		/* the DTL-H2000 table ends at A(9Fh) */
#else
	.word	_boot		/* A(A0h) */
	.word	SystemError
	.word	EnqueueCdIntr
	.word	DequeueCdIntr
	.word	CdGetLbn
	.word	CdReadSector
	.word	CdGetStatus
	.word	bufs_cb_0
	.word	bufs_cb_1		/* A(A8h) */
	.word	bufs_cb_2
	.word	bufs_cb_3
	.word	_card_info
	.word	_card_load
	.word	_card_auto
	.word	bufs_cb_4
#ifdef ROM_V1		/* card_write_test, ioabort_raw and GetSystemInfo came with v2.1 */
	.word	0		/* A(AFh) */
	.word	0		/* A(B0h) */
	.word	0
	.word	0
	.word	0
	.word	0
#else
	.word	card_write_test		/* A(AFh) */
	.word	dev_ok		/* A(B0h) */
	.word	dev_ok
	.word	ioabort_raw
	.word	dev_ok
	.word	GetSystemInfo
#endif
#ifdef ROM_V1
	.word	0
	.word	0
	.word	0
	.word	0		/* A(B8h) */
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.globl	a_table_rom_end
a_table_rom_end:		/* v1.0: the copy ends after A(BEh) */
	.word	0
#else
	.word	0
	.word	0
	.word	0
	.word	0		/* A(B8h) */
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0		/* A(C0h) */
	.globl	a_table_rom_end
a_table_rom_end:		/* the copy ends after A(C0h) */
	.word	0
	.word	0
	.word	0
#endif
#endif
