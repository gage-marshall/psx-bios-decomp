extern long A[4], B[4], C[4];
extern void call0(void);
extern void call2(int, void *);
extern long Q1, Q2;
extern volatile long *S;
extern char *buf, *head;

/* index scaling across statements: ROM recomputes i*4 per statement */
void t_cross(int i)
{
    A[i] = 0;
    B[i] = 0;
    C[i] = 0;
}

/* within one statement: ROM shares */
struct pair { long x, y, z; };
extern struct pair P[4];
void t_within(int i)
{
    P[i].x = P[i].y = P[i].z;
}

/* expression reused across statements: ROM recomputes n*28 */
extern long N1, N2;
void t_expr(int n)
{
    N1 = n * 28;
    call0();
    N2 = n * 28;
}

/* parameter live across calls: ROM reloads it from its home slot */
void t_param(int ch)
{
    call0();
    A[ch] = 1;
    call0();
    B[ch] = 2;
}

/* constant 4-iteration loop: ROM keeps a one-pass unrolled loop */
void t_unroll(void)
{
    int i;
    for (i = 0; i < 4; i++)
        *(volatile int *)0 = i;
}

/* dead copy: ROM keeps q in $v0 */
void t_dead(void)
{
    long *q;
    q = &Q1;
    call2(0, q);
    q = &Q2;
    call2(0, q);
}

/* constant test in a loop: ROM keeps the never-true test */
int t_const(void)
{
    int i = 0x100000;
    while (!(*S & 0x04000000)) {
        if (i == 0)
            return -1;
    }
    return 0;
}

/* ROM keeps p + 1 >= end; 2.10 rewrites to p >= end - 1 */
void t_p1(int c)
{
    char *p, *next;
    p = head;
    next = (p + 1 >= buf + 256) ? buf : p + 1;
    if (next != buf)
        *p = c;
}
