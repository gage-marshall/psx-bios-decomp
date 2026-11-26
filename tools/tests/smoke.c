int g;

int strlen_(const char *s)
{
    int n = 0;
    while (*s++)
        n++;
    return n;
}

void foo(int *p, int x)
{
    if (x > 3)
        *p = g + x;
    else
        *p = x * 7;
}
