/*
 * shell: "please insert a PlayStation disc" (NotPS) screen. Replaces asm/shell/text_271c0.s
 * (not linked yet). See docs/shell.md.
 *
 * func_8003F898 matches with NEWS-OS 2.11 (also IRIX 2.10 with -signed; IRIX's default
 * unsigned char gives lbu where the ROM has lb).
 * func_8003F414: the ROM divides constants at run time (li $v1,1; li $t7,0x122; div): the
 * divisor is a resolution scale `(hires ? 1 : 2)` with hires a constant local (text_284c0 has
 * the same scale with a real flag); uopt substitutes the constant but keeps the divide. The
 * divides now match; the remaining difference is register allocation.
 * func_8003F1C0: sets up the two draw/display environments and fades the screen in.
 */
extern void func_80043290();    /* render a string into a buffer (kanji) */
extern void func_80044320();    /* sprite from TIM */
extern void func_80044824();    /* sprite position */
extern void func_8005A980();    /* free */

extern void func_8003F898();
extern void func_80044A88();    /* sprite colour */
extern void func_800449B8();    /* sprite size/offset */
extern int func_8005A960();     /* strlen */
extern int D_80079E2C;
extern long D_80066FA0[], D_80067F80[], D_80068F60[];   /* TIMs */
extern char D_800ED0E8[];       /* message */
extern char D_80068FF0[], D_80068FF4[], D_80079F1C[];
extern char D_80138208[2][12][0x70];    /* sprites, double-buffered */

extern void func_8004ED4C();
extern void func_80043F40();
extern void func_8005157C();    /* SetDefDrawEnv */
extern void func_8005161C();    /* SetDefDispEnv */
extern int func_800476D0();     /* current buffer index */
extern void func_80047748();    /* end of frame */
extern void func_8003FC0C();
extern void func_80044B54();    /* play SPU sound on sprite */
extern int D_80079E20, D_80079E64;
extern int D_8005AE5C;
extern char D_800EA8A8[], D_800EBCC8[], D_800EA904[], D_800EBD24[];
extern short D_800EA90C, D_800EA90E, D_800EA910, D_800EA912;
extern short D_800EBD2C, D_800EBD2E, D_800EBD30, D_800EBD32;
extern char D_800EA916, D_800EBD36;

void func_8003F1C0()
{
    int fade, frame, i, buf;

    func_8004ED4C(3);
    func_80043F40(1);
    func_8005157C(D_800EA8A8, 0, 2, 0x280, 0x1DE);
    func_8005157C(D_800EBCC8, 0, 2, 0x280, 0x1DE);
    func_8005161C(D_800EA904, 0, 2, 0x280, 0x1DE);
    func_8005161C(D_800EBD24, 0, 2, 0x280, 0x1DE);
    if (D_80079E20) {
        D_800EBD2C = 3;
        D_800EA90C = 3;
        D_800EBD2E = 0x1B;
        D_800EA90E = 0x1B;
        D_800EBD30 = 0;
        D_800EA910 = 0;
        D_800EBD36 = 1;
        D_800EA916 = 1;
    }
    D_800EBD32 = 0xEF;
    D_800EA912 = 0xEF;
    for (fade = 0, frame = 0; frame < 0x1E; frame++) {
        buf = func_800476D0();
        D_80079E64 = buf;
        func_80044A88(D_80138208[buf][0], fade, fade, fade);
        for (i = 0; i < 8; i++) {
            if ((i == 1 || i == 2) && *D_80079F1C == 0x20)
                continue;
            func_80044B54(D_8005AE5C + 0x84, D_80138208[D_80079E64][i]);
        }
        func_80047748();
        func_8003FC0C();
        fade += 5;
    }
}

/* NON_MATCHING: register allocation (ROM keeps a/b/c in s5-s7 and spills the three D_80138208 row addresses; we do the reverse); the divides now match; 245/289 instrs differ, size 0x498 vs 0x484 */
void func_8003F414(int show)
{
    char str[80];
    int i, n, k;
    int hires = 1;              /* resolution scale flag: always hi-res here (cf. text_284c0's arg0 ? 1 : 2) */
    char *a, *b, *c;

    a = D_80138208[0][0];
    b = D_80138208[0][1];
    c = D_80138208[0][2];
    for (k = 0; k < 2; k++) {
        i = 0;
        func_80044320(a, D_80079E2C ? D_80066FA0 : D_80067F80, 1);
        func_80044320(b, D_80068F60, 1);
        func_80044A88(a, 0x80, 0x80, 0x80);
        func_80044A88(b, 0x80, 0x80, 0x80);
        func_80044824(a, 0x148, 0x122 / (hires ? 1 : 2));
        func_800449B8(a, 0xC8, 0x26 / (hires ? 1 : 2));
        func_80044824(b, 0x16C, 0x193 / (hires ? 1 : 2));
        func_800449B8(b, 0x14, 8 / (hires ? 1 : 2));
        for (; i < func_8005A960(D_800ED0E8); i++)
            str[i] = D_800ED0E8[i];
        str[i] = '\0';
        if (show) {
            n = 0x16;
            if (func_8005A960(&str[64]) == 3) {
                n = -4;
                func_8003F898(D_80138208[k][7], &str[64], 0x214, 0x168, 0x10);
            } else if (func_8005A960(&str[64]) == 6) {
                n = -0xE;
                func_8003F898(D_80138208[k][7], &str[64], 0x212, 0x168, 0x10);
            } else
                func_8003F898(D_80138208[k][7], D_80068FF0, 0x240, 0x168, 0x10);
            str[64] = '\0';
            func_8003F898(D_80138208[k][6], &str[48], n + 0x1C0, 0x168, 0x10);
            str[48] = '\0';
            func_8003F898(D_80138208[k][5], &str[32], n + 0x104, 0x168, 0x10);
            str[32] = '\0';
            func_8003F898(D_80138208[k][4], &str[16], 0x1CD, 0x154, 0x10);
            str[16] = '\0';
            func_8003F898(D_80138208[k][3], &str[0], 0x15D, 0x154, 0x10);
            func_8003F898(c, D_80079F1C, 0x140, 0x190, 4);
        } else
            func_8003F898(c, D_80068FF4, 0x140, 0x190, 4);
        a += 12 * 0x70;
        b += 12 * 0x70;
        c += 12 * 0x70;
    }
}

void func_8003F898(sprite, str, x, y, size)
    char *sprite;
    char *str;
    int x, y, size;
{
    if (*str != '\0') {
        func_80043290(str, 0x801E0000, 0x280, 0, 0x280, 0x1E0, 0xDAD6, 0, 1);
        func_80044320(sprite, 0x801E0000, 1);
        func_80044824(sprite, x, y);
        func_8005A980(0x801E0000);
    }
}
