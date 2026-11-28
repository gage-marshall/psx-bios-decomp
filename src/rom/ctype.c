#include "common.h"

signed char ctype[] = {                 /* character classes (see the header) */
#include "ctype_table.h"
};
#define ctype_1 (ctype + 1)             /* indexed by character */

int toupper(int c)
{
    c = (signed char)c;
    if (ctype_1[(unsigned char)c] & 2)
        c = (signed char)((unsigned char)c - 0x20);
    return c;
}

int tolower(int c)
{
    c = (signed char)c;
    if (ctype_1[(unsigned char)c] & 1)
        c = (signed char)((unsigned char)c + 0x20);
    return c;
}
