#include "common.h"

extern signed char D_BFC0DDB1[]; /* character class table (_ctype + 1) */

int toupper(int c)
{
    c = (signed char)c;
    if (D_BFC0DDB1[(unsigned char)c] & 2)
        c = (signed char)((unsigned char)c - 0x20);
    return c;
}

int tolower(int c)
{
    c = (signed char)c;
    if (D_BFC0DDB1[(unsigned char)c] & 1)
        c = (signed char)((unsigned char)c + 0x20);
    return c;
}
