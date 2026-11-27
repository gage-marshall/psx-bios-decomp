/*
 * printf: formats to stdout through doprnt (the BIOS's _doprnt).
 */
extern int doprnt();

/* Spill the register arguments to their home slots so they can be walked as a list. The ROM's
 * code only reproduces this way (only fmt is homed by the prologue; a, b, c are stored here):
 * probably the expansion of an old MIPS varargs macro. */
#define VA_SPILL(a, b, c) { int *p_ = &(a); *p_++ = (a); *p_++ = (b); *p_ = (c); }

void printf(fmt, a, b, c)
    char *fmt;
    int a, b, c;
{
    VA_SPILL(a, b, c);
    doprnt(1, fmt, &a);
}
