/*
 * WIP: replaces asm/rom/text_18e0.s (printf wrapper). Closest: K&R with 4 params, &a passed;
 * the ROM homes a1/a2 through temps and puts the a3 store in the jal delay slot, probably
 * from an older (RISC/os-style) <varargs.h> or varargs handling in the BIOS compiler.
 */
extern int func_BFC00DA0();

/* NON_MATCHING: argument homing order (the ROM copies a1/a2 through $3/$8, a3 store in the jal delay slot) */
void printf(fmt, a, b, c)
    char *fmt;
    long a, b, c;
{
    func_BFC00DA0(1, fmt, &a);
}
