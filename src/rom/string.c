/*
 * WIP: replaces asm/rom/text_3190.s. Compile with: -O2 -G 0 -signed
 * 15/16 functions match. strpbrk: 12 instructions off (start/char register swap: ROM keeps
 * start in $v0 and the current char in $v1).
 * BSS owner: strtok_buf/strtok_next are statics at 0xA0009030 (bss.yaml).
 */
#include "common.h"

static char strtok_buf[256]; /* 0xA0009030 */
static char *strtok_next;    /* 0xA0009130 */

char *strcat(char *dst, char *src)
{
    char *ret;

    if (dst == NULL || src == NULL)
        return NULL;
    ret = dst;
    while (*dst++)
        ;
    dst--;
    while (*dst++ = *src++)
        ;
    return ret;
}

char *strncat(char *dst, char *src, int n)
{
    char *ret;

    if (dst == NULL || src == NULL)
        return NULL;
    ret = dst;
    while (*dst++)
        ;
    dst--;
    while (*dst++ = *src++) {
        if (--n < 0) {
            *--dst = '\0';
            break;
        }
    }
    return ret;
}

int strcmp(char *s1, char *s2)
{
    if (s1 == NULL || s2 == NULL) {
        if (s1 == s2)
            return 0;
        if (s1 == NULL)
            return -1;
        return 1;
    }
    while (*s1 == *s2++) {
        if (*s1++ == '\0')
            return 0;
    }
    return *s1 - *--s2;
}

int strncmp(char *s1, char *s2, int n)
{
    if (s1 == NULL || s2 == NULL) {
        if (s1 == s2)
            return 0;
        if (s1 == NULL)
            return -1;
        return 1;
    }
    while (--n >= 0 && *s1 == *s2++) {
        if (*s1++ == '\0')
            return 0;
    }
    return (n < 0) ? 0 : *s1 - *--s2;
}

char *strcpy(char *dst, char *src)
{
    char *ret;

    if (dst == NULL || src == NULL)
        return NULL;
    ret = dst;
    while (*dst++ = *src++)
        ;
    return ret;
}

char *strncpy(char *dst, char *src, int n)
{
    char *ret;
    int i;

    if (dst == NULL || src == NULL)
        return NULL;
    ret = dst;
    for (i = 0; i < n; i++) {
        if ((*dst++ = *src++) == '\0') {
            while (++i < n)
                *dst++ = '\0';
            return ret;
        }
    }
    return ret;
}

int strlen(char *s)
{
    int n = 0;

    if (s == NULL)
        return 0;
    while (*s++)
        n++;
    return n;
}

char *index(char *s, int c)
{
    c = (char)c;
    if (s == NULL)
        return NULL;
    do {
        if (*s == c)
            return s;
    } while (*s++);
    return NULL;
}

char *rindex(char *s, int c)
{
    char *start;

    c = (char)c;
    if (s == NULL)
        return NULL;
    start = s;
    while (*s++)
        ;
    s--;
    do {
        if (*s == c)
            return s;
    } while (start < s--);
    return NULL;
}

char *strchr(char *s, int c)
{
    c = (char)c;
    if (s == NULL)
        return NULL;
    do {
        if (*s == c)
            return s;
    } while (*s++);
    return NULL;
}

char *strrchr(char *s, int c)
{
    char *start;

    c = (char)c;
    if (s == NULL)
        return NULL;
    start = s;
    while (*s++)
        ;
    s--;
    do {
        if (*s == c)
            return s;
    } while (start < s--);
    return NULL;
}

/* NON_MATCHING: start/current char in $v0/$v1 swapped; one extra move (one word longer) */
char *strpbrk(char *s, char *set)
{
    char *start = s;
    char *q;

    for (; *s; s++) {
        for (q = set; *q; q++)
            if (*q == *s)
                return s;
    }
    if (start == s)
        start = NULL;
    return start;
}

int strspn(char *s, char *set)
{
    char *start = s;
    char *q;

    for (; *s; s++) {
        for (q = set; *q; q++)
            if (*q == *s)
                break;
        if (*q == '\0')
            break;
    }
    return s - start;
}

int strcspn(char *s, char *set)
{
    char *start = s;
    char *q;

    for (; *s; s++) {
        for (q = set; *q; q++)
            if (*q == *s)
                break;
        if (*q != '\0')
            break;
    }
    return s - start;
}

char *strtok(char *s, char *delim)
{
    char *p, *tok, *q;

    if (s == NULL) {
        p = strtok_next;
    } else {
        strcpy(strtok_buf, s);
        p = strtok_buf;
    }
    tok = p;
    for (; *p; p++) {
        for (q = delim; *q; q++)
            if (*q == *p)
                goto found;
    }
    if (tok == p) {
        strtok_next = p;
        return NULL;
    }
found:
    for (; *p; p++) {
        for (q = delim; *q; q++)
            if (*q != *p)
                goto end;
        *p = '\0';
    }
    if (*p == '\0' && tok == p) {
        strtok_next = p;
        return NULL;
    }
end:
    *p++ = '\0';
    strtok_next = p;
    return tok;
}

char *strstr(char *s, char *sub)
{
    int matching;
    char *p;
    char *start;

    matching = 0;
    p = sub;
    start = s;
    for (; *s; s++) {
        if (*s == *p) {
            if (*++p == '\0')
                return start;
            if (!matching) {
                start = s;
                matching = 1;
            }
        } else {
            p = sub;
            matching = 0;
        }
    }
    return NULL;
}
