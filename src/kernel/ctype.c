/*
 * The kernel's copy of the character class table (io.c's isdigit/isxdigit). A data-only object,
 * linked after krom.c.
 */
#include "common.h"

char kctype[] = {
#include "ctype_table.h"
};
