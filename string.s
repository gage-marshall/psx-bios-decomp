	.verstamp	2 10
	.lcomm	strtok_buf 256
	.lcomm	strtok_next 4
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strcat
	.loc	2 7
 #   7	{
	.ent	strcat 2
strcat:
	.option	O2
	.frame	$sp, 0, $31
	.loc	2 10
 #   8	    char *p;
 #   9	
 #  10	    if (dst == NULL || src == NULL)
	beq	$4, 0, $32
	bne	$5, 0, $33
$32:
	.loc	2 11
 #  11	        return NULL;
	move	$2, $0
	j	$31
$33:
	.loc	2 12
 #  12	    p = dst;
	.loc	2 13
 #  13	    while (*p++)
	lb	$2, 0($4)
	addu	$3, $4, 1
	beq	$2, 0, $35
$34:
	.loc	2 14
 #  14	        ;
	lb	$2, 0($3)
	addu	$3, $3, 1
	bne	$2, 0, $34
$35:
	.loc	2 15
 #  15	    p--;
	addu	$3, $3, -1
	.loc	2 16
 #  16	    while (*p++ = *src++)
	lb	$2, 0($5)
	sb	$2, 0($3)
	addu	$3, $3, 1
	addu	$5, $5, 1
	beq	$2, 0, $37
$36:
	.loc	2 17
 #  17	        ;
	lb	$2, 0($5)
	sb	$2, 0($3)
	addu	$3, $3, 1
	addu	$5, $5, 1
	bne	$2, 0, $36
$37:
	.loc	2 18
 #  18	    return dst;
	move	$2, $4
$38:
	j	$31
	.end	strcat
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strncat
	.loc	2 22
 #  19	}
 #  20	
 #  21	char *strncat(char *dst, char *src, int n)
 #  22	{
	.ent	strncat 2
strncat:
	.option	O2
	.frame	$sp, 0, $31
	.loc	2 25
 #  23	    char *p;
 #  24	
 #  25	    if (dst == NULL || src == NULL)
	beq	$4, 0, $39
	bne	$5, 0, $40
$39:
	.loc	2 26
 #  26	        return NULL;
	move	$2, $0
	j	$31
$40:
	.loc	2 27
 #  27	    p = dst;
	.loc	2 28
 #  28	    while (*p++)
	lb	$2, 0($4)
	addu	$3, $4, 1
	beq	$2, 0, $42
$41:
	.loc	2 29
 #  29	        ;
	lb	$2, 0($3)
	addu	$3, $3, 1
	bne	$2, 0, $41
$42:
	.loc	2 30
 #  30	    p--;
	addu	$3, $3, -1
	.loc	2 31
 #  31	    while (*p++ = *src++) {
	lb	$2, 0($5)
	sb	$2, 0($3)
	addu	$3, $3, 1
	addu	$5, $5, 1
	beq	$2, 0, $45
$43:
	.loc	2 32
 #  32	        if (--n < 0) {
	addu	$6, $6, -1
	bge	$6, 0, $44
	.loc	2 33
 #  33	            p[-1] = '\0';
	sb	$0, -1($3)
	.loc	2 34
 #  34	            break;
	b	$45
$44:
	.loc	2 36
 #  35	        }
 #  36	    }
	.loc	2 36
	lb	$2, 0($5)
	sb	$2, 0($3)
	addu	$3, $3, 1
	addu	$5, $5, 1
	bne	$2, 0, $43
$45:
	.loc	2 37
 #  37	    return dst;
	move	$2, $4
$46:
	j	$31
	.end	strncat
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strcmp
	.loc	2 41
 #  38	}
 #  39	
 #  40	int strcmp(char *s1, char *s2)
 #  41	{
	.ent	strcmp 2
strcmp:
	.option	O2
	.frame	$sp, 0, $31
	.loc	2 42
 #  42	    if (s1 == NULL || s2 == NULL) {
	beq	$4, 0, $47
	bne	$5, 0, $50
$47:
	.loc	2 43
 #  43	        if (s1 == s2)
	bne	$4, $5, $48
	.loc	2 44
 #  44	            return 0;
	move	$2, $0
	j	$31
$48:
	.loc	2 45
 #  45	        if (s1 == NULL)
	bne	$4, 0, $49
	.loc	2 46
 #  46	            return -1;
	li	$2, -1
	j	$31
$49:
	.loc	2 47
 #  47	        return 1;
	li	$2, 1
	j	$31
$50:
	.loc	2 49
 #  48	    }
 #  49	    while (*s1 == *s2++) {
	lb	$2, 0($5)
	addu	$5, $5, 1
	lb	$3, 0($4)
	bne	$2, $3, $53
$51:
	.loc	2 50
 #  50	        if (*s1++ == '\0')
	move	$2, $3
	addu	$4, $4, 1
	bne	$2, 0, $52
	.loc	2 51
 #  51	            return 0;
	move	$2, $0
	j	$31
$52:
	.loc	2 52
 #  52	    }
	.loc	2 52
	lb	$2, 0($5)
	addu	$5, $5, 1
	lb	$3, 0($4)
	beq	$2, $3, $51
$53:
	.loc	2 53
 #  53	    return *s1 - *--s2;
	addu	$5, $5, -1
	lb	$14, 0($5)
	subu	$2, $3, $14
$54:
	j	$31
	.end	strcmp
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strncmp
	.loc	2 57
 #  54	}
 #  55	
 #  56	int strncmp(char *s1, char *s2, int n)
 #  57	{
	.ent	strncmp 2
strncmp:
	.option	O2
	.frame	$sp, 0, $31
	.loc	2 58
 #  58	    if (s1 == NULL || s2 == NULL) {
	beq	$4, 0, $55
	bne	$5, 0, $58
$55:
	.loc	2 59
 #  59	        if (s1 == s2)
	bne	$4, $5, $56
	.loc	2 60
 #  60	            return 0;
	move	$2, $0
	j	$31
$56:
	.loc	2 61
 #  61	        if (s1 == NULL)
	bne	$4, 0, $57
	.loc	2 62
 #  62	            return -1;
	li	$2, -1
	j	$31
$57:
	.loc	2 63
 #  63	        return 1;
	li	$2, 1
	j	$31
$58:
	.loc	2 65
 #  64	    }
 #  65	    while (--n >= 0 && *s1 == *s2++) {
	addu	$6, $6, -1
	blt	$6, 0, $61
	lb	$3, 0($5)
	addu	$5, $5, 1
	lb	$2, 0($4)
	bne	$3, $2, $61
$59:
	.loc	2 66
 #  66	        if (*s1++ == '\0')
	move	$3, $2
	addu	$4, $4, 1
	bne	$3, 0, $60
	.loc	2 67
 #  67	            return 0;
	move	$2, $0
	j	$31
$60:
	.loc	2 68
 #  68	    }
	.loc	2 68
	addu	$6, $6, -1
	blt	$6, 0, $61
	lb	$3, 0($5)
	addu	$5, $5, 1
	lb	$2, 0($4)
	beq	$3, $2, $59
$61:
	.loc	2 69
 #  69	    return (n < 0) ? 0 : *s1 - *--s2;
	bge	$6, 0, $62
	move	$3, $0
	b	$63
$62:
	addu	$5, $5, -1
	lb	$14, 0($4)
	lb	$15, 0($5)
	subu	$3, $14, $15
$63:
	move	$2, $3
$64:
	j	$31
	.end	strncmp
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strcpy
	.loc	2 73
 #  70	}
 #  71	
 #  72	char *strcpy(char *dst, char *src)
 #  73	{
	.ent	strcpy 2
strcpy:
	.option	O2
	.frame	$sp, 0, $31
	.loc	2 76
 #  74	    char *p;
 #  75	
 #  76	    if (dst == NULL || src == NULL)
	beq	$4, 0, $65
	bne	$5, 0, $66
$65:
	.loc	2 77
 #  77	        return NULL;
	move	$2, $0
	j	$31
$66:
	.loc	2 78
 #  78	    p = dst;
	.loc	2 79
 #  79	    while (*p++ = *src++)
	lb	$2, 0($5)
	sb	$2, 0($4)
	addu	$3, $4, 1
	addu	$5, $5, 1
	beq	$2, 0, $68
$67:
	.loc	2 80
 #  80	        ;
	lb	$2, 0($5)
	sb	$2, 0($3)
	addu	$3, $3, 1
	addu	$5, $5, 1
	bne	$2, 0, $67
$68:
	.loc	2 81
 #  81	    return dst;
	move	$2, $4
$69:
	j	$31
	.end	strcpy
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strncpy
	.loc	2 85
 #  82	}
 #  83	
 #  84	char *strncpy(char *dst, char *src, int n)
 #  85	{
	.ent	strncpy 2
strncpy:
	.option	O2
	.frame	$sp, 0, $31
	.loc	2 89
 #  86	    char *p;
 #  87	    int i;
 #  88	
 #  89	    if (dst == NULL || src == NULL)
	beq	$4, 0, $70
	bne	$5, 0, $71
$70:
	.loc	2 90
 #  90	        return NULL;
	move	$2, $0
	j	$31
$71:
	.loc	2 91
 #  91	    p = dst;
	move	$2, $4
	.loc	2 92
 #  92	    for (i = 0; i < n; i++) {
	move	$3, $0
	ble	$6, 0, $76
$72:
	.loc	2 93
 #  93	        if ((*p++ = *src++) == '\0') {
	lb	$7, 0($5)
	sb	$7, 0($2)
	addu	$2, $2, 1
	addu	$5, $5, 1
	bne	$7, 0, $75
	.loc	2 94
 #  94	            while (++i < n)
	addu	$3, $3, 1
	bge	$3, $6, $74
$73:
	.loc	2 95
 #  95	                *p++ = '\0';
	sb	$0, 0($2)
	addu	$2, $2, 1
	addu	$3, $3, 1
	blt	$3, $6, $73
$74:
	.loc	2 96
 #  96	            return dst;
	move	$2, $4
	j	$31
$75:
	.loc	2 98
 #  97	        }
 #  98	    }
	.loc	2 98
	addu	$3, $3, 1
	bne	$3, $6, $72
$76:
	.loc	2 99
 #  99	    return dst;
	move	$2, $4
$77:
	j	$31
	.end	strncpy
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strlen
	.loc	2 103
 # 100	}
 # 101	
 # 102	int strlen(char *s)
 # 103	{
	.ent	strlen 2
strlen:
	.option	O2
	.frame	$sp, 0, $31
	.loc	2 104
 # 104	    int n = 0;
	move	$3, $0
	.loc	2 106
 # 105	
 # 106	    if (s == NULL)
	bne	$4, 0, $78
	.loc	2 107
 # 107	        return 0;
	move	$2, $0
	j	$31
$78:
	.loc	2 108
 # 108	    while (*s++)
	lb	$2, 0($4)
	addu	$4, $4, 1
	beq	$2, 0, $80
$79:
	.loc	2 109
 # 109	        n++;
	addu	$3, $3, 1
	lb	$2, 0($4)
	addu	$4, $4, 1
	bne	$2, 0, $79
$80:
	.loc	2 110
 # 110	    return n;
	move	$2, $3
$81:
	j	$31
	.end	strlen
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	index
	.loc	2 114
 # 111	}
 # 112	
 # 113	char *index(char *s, char c)
 # 114	{
	.ent	index 2
index:
	.option	O2
	.frame	$sp, 0, $31
	sll	$5, $5, 24
	sra	$5, $5, 24
	sll	$5, $5, 24
	sra	$5, $5, 24
	.loc	2 115
 # 115	    if (s == NULL)
	bne	$4, 0, $82
	.loc	2 116
 # 116	        return NULL;
	move	$2, $0
	j	$31
$82:
	.loc	2 118
 # 117	    for (;;) {
 # 118	        if (*s == c)
	lb	$2, 0($4)
	bne	$5, $2, $83
	.loc	2 119
 # 119	            return s;
	move	$2, $4
	j	$31
$83:
	.loc	2 120
 # 120	        if (*s++ == '\0')
	move	$3, $2
	addu	$4, $4, 1
	bne	$3, 0, $82
	.loc	2 121
 # 121	            return NULL;
	move	$2, $0
$84:
	j	$31
	.end	index
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	rindex
	.loc	2 126
 # 122	    }
 # 123	}
 # 124	
 # 125	char *rindex(char *s, char c)
 # 126	{
	.ent	rindex 2
rindex:
	.option	O2
	.frame	$sp, 0, $31
	sll	$5, $5, 24
	sra	$5, $5, 24
	sll	$5, $5, 24
	sra	$5, $5, 24
	.loc	2 129
 # 127	    char *p;
 # 128	
 # 129	    if (s == NULL)
	bne	$4, 0, $85
	.loc	2 130
 # 130	        return NULL;
	move	$2, $0
	j	$31
$85:
	.loc	2 131
 # 131	    p = s;
	.loc	2 132
 # 132	    while (*p++)
	lb	$2, 0($4)
	addu	$3, $4, 1
	beq	$2, 0, $87
$86:
	.loc	2 133
 # 133	        ;
	lb	$2, 0($3)
	addu	$3, $3, 1
	bne	$2, 0, $86
$87:
	.loc	2 134
 # 134	    for (p--; ; p--) {
	addu	$3, $3, -1
$88:
	.loc	2 135
 # 135	        if (*p == c)
	lb	$14, 0($3)
	bne	$5, $14, $89
	.loc	2 136
 # 136	            return p;
	move	$2, $3
	j	$31
$89:
	.loc	2 137
 # 137	        if (p <= s)
	bltu	$4, $3, $90
	.loc	2 138
 # 138	            return NULL;
	move	$2, $0
	j	$31
$90:
	.loc	2 139
 # 139	    }
	.loc	2 139
	addu	$3, $3, -1
	b	$88
$91:
	j	$31
	.end	rindex
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strchr
	.loc	2 143
 # 140	}
 # 141	
 # 142	char *strchr(char *s, char c)
 # 143	{
	.ent	strchr 2
strchr:
	.option	O2
	.frame	$sp, 0, $31
	sll	$5, $5, 24
	sra	$5, $5, 24
	sll	$5, $5, 24
	sra	$5, $5, 24
	.loc	2 144
 # 144	    if (s == NULL)
	bne	$4, 0, $92
	.loc	2 145
 # 145	        return NULL;
	move	$2, $0
	j	$31
$92:
	.loc	2 147
 # 146	    for (;;) {
 # 147	        if (*s == c)
	lb	$2, 0($4)
	bne	$5, $2, $93
	.loc	2 148
 # 148	            return s;
	move	$2, $4
	j	$31
$93:
	.loc	2 149
 # 149	        if (*s++ == '\0')
	move	$3, $2
	addu	$4, $4, 1
	bne	$3, 0, $92
	.loc	2 150
 # 150	            return NULL;
	move	$2, $0
$94:
	j	$31
	.end	strchr
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strrchr
	.loc	2 155
 # 151	    }
 # 152	}
 # 153	
 # 154	char *strrchr(char *s, char c)
 # 155	{
	.ent	strrchr 2
strrchr:
	.option	O2
	.frame	$sp, 0, $31
	sll	$5, $5, 24
	sra	$5, $5, 24
	sll	$5, $5, 24
	sra	$5, $5, 24
	.loc	2 158
 # 156	    char *p;
 # 157	
 # 158	    if (s == NULL)
	bne	$4, 0, $95
	.loc	2 159
 # 159	        return NULL;
	move	$2, $0
	j	$31
$95:
	.loc	2 160
 # 160	    p = s;
	.loc	2 161
 # 161	    while (*p++)
	lb	$2, 0($4)
	addu	$3, $4, 1
	beq	$2, 0, $97
$96:
	.loc	2 162
 # 162	        ;
	lb	$2, 0($3)
	addu	$3, $3, 1
	bne	$2, 0, $96
$97:
	.loc	2 163
 # 163	    for (p--; ; p--) {
	addu	$3, $3, -1
$98:
	.loc	2 164
 # 164	        if (*p == c)
	lb	$14, 0($3)
	bne	$5, $14, $99
	.loc	2 165
 # 165	            return p;
	move	$2, $3
	j	$31
$99:
	.loc	2 166
 # 166	        if (p <= s)
	bltu	$4, $3, $100
	.loc	2 167
 # 167	            return NULL;
	move	$2, $0
	j	$31
$100:
	.loc	2 168
 # 168	    }
	.loc	2 168
	addu	$3, $3, -1
	b	$98
$101:
	j	$31
	.end	strrchr
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strpbrk
	.loc	2 172
 # 169	}
 # 170	
 # 171	char *strpbrk(char *s, char *set)
 # 172	{
	.ent	strpbrk 2
strpbrk:
	.option	O2
	.frame	$sp, 0, $31
	move	$6, $5
	.loc	2 173
 # 173	    char *start = s;
	move	$3, $4
	.loc	2 176
 # 174	    char *q;
 # 175	
 # 176	    for (; *s; s++) {
	lb	$2, 0($4)
	beq	$2, $0, $106
	lb	$7, 0($6)
$102:
	.loc	2 177
 # 177	        for (q = set; *q; q++)
	move	$5, $6
	beq	$7, $0, $105
	lb	$8, 0($5)
$103:
	.loc	2 178
 # 178	            if (*s == *q)
	bne	$8, $2, $104
	.loc	2 179
 # 179	                return s;
	move	$2, $4
	j	$31
$104:
	.loc	2 180
 # 180	    }
	addu	$5, $5, 1
	lb	$8, 0($5)
	bne	$8, $0, $103
$105:
	.loc	2 180
	addu	$4, $4, 1
	lb	$2, 0($4)
	bne	$2, $0, $102
$106:
	.loc	2 181
 # 181	    if (start == s)
	bne	$3, $4, $107
	.loc	2 182
 # 182	        return NULL;
	move	$2, $0
	j	$31
$107:
	.loc	2 183
 # 183	    return start;
	move	$2, $3
$108:
	j	$31
	.end	strpbrk
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strcat
	.loc	2 189
 # 184	}
 # 185	
 # 186	char *strtok_next;    /* 0xA0009130 */
 # 187	
 # 188	char *strcat(char *dst, char *src)
 # 189	{
	.ent	strcat 2
strcat:
	.option	O2
	.frame	$sp, 0, $31
	.loc	2 192
 # 190	    char *p;
 # 191	
 # 192	    if (dst == NULL || src == NULL)
	beq	$4, 0, $109
	bne	$5, 0, $110
$109:
	.loc	2 193
 # 193	        return NULL;
	move	$2, $0
	j	$31
$110:
	.loc	2 194
 # 194	    p = dst;
	.loc	2 195
 # 195	    while (*p++)
	lb	$2, 0($4)
	addu	$3, $4, 1
	beq	$2, 0, $112
$111:
	.loc	2 196
 # 196	        ;
	lb	$2, 0($3)
	addu	$3, $3, 1
	bne	$2, 0, $111
$112:
	.loc	2 197
 # 197	    p--;
	addu	$3, $3, -1
	.loc	2 198
 # 198	    while (*p++ = *src++)
	lb	$2, 0($5)
	sb	$2, 0($3)
	addu	$3, $3, 1
	addu	$5, $5, 1
	beq	$2, 0, $114
$113:
	.loc	2 199
 # 199	        ;
	lb	$2, 0($5)
	sb	$2, 0($3)
	addu	$3, $3, 1
	addu	$5, $5, 1
	bne	$2, 0, $113
$114:
	.loc	2 200
 # 200	    return dst;
	move	$2, $4
$115:
	j	$31
	.end	strcat
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strncat
	.loc	2 204
 # 201	}
 # 202	
 # 203	char *strncat(char *dst, char *src, int n)
 # 204	{
	.ent	strncat 2
strncat:
	.option	O2
	.frame	$sp, 0, $31
	.loc	2 207
 # 205	    char *p;
 # 206	
 # 207	    if (dst == NULL || src == NULL)
	beq	$4, 0, $116
	bne	$5, 0, $117
$116:
	.loc	2 208
 # 208	        return NULL;
	move	$2, $0
	j	$31
$117:
	.loc	2 209
 # 209	    p = dst;
	.loc	2 210
 # 210	    while (*p++)
	lb	$2, 0($4)
	addu	$3, $4, 1
	beq	$2, 0, $119
$118:
	.loc	2 211
 # 211	        ;
	lb	$2, 0($3)
	addu	$3, $3, 1
	bne	$2, 0, $118
$119:
	.loc	2 212
 # 212	    p--;
	addu	$3, $3, -1
	.loc	2 213
 # 213	    while (*p++ = *src++) {
	lb	$2, 0($5)
	sb	$2, 0($3)
	addu	$3, $3, 1
	addu	$5, $5, 1
	beq	$2, 0, $122
$120:
	.loc	2 214
 # 214	        if (--n < 0) {
	addu	$6, $6, -1
	bge	$6, 0, $121
	.loc	2 215
 # 215	            p[-1] = '\0';
	sb	$0, -1($3)
	.loc	2 216
 # 216	            break;
	b	$122
$121:
	.loc	2 218
 # 217	        }
 # 218	    }
	.loc	2 218
	lb	$2, 0($5)
	sb	$2, 0($3)
	addu	$3, $3, 1
	addu	$5, $5, 1
	bne	$2, 0, $120
$122:
	.loc	2 219
 # 219	    return dst;
	move	$2, $4
$123:
	j	$31
	.end	strncat
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strcmp
	.loc	2 223
 # 220	}
 # 221	
 # 222	int strcmp(char *s1, char *s2)
 # 223	{
	.ent	strcmp 2
strcmp:
	.option	O2
	.frame	$sp, 0, $31
	.loc	2 224
 # 224	    if (s1 == NULL || s2 == NULL) {
	beq	$4, 0, $124
	bne	$5, 0, $127
$124:
	.loc	2 225
 # 225	        if (s1 == s2)
	bne	$4, $5, $125
	.loc	2 226
 # 226	            return 0;
	move	$2, $0
	j	$31
$125:
	.loc	2 227
 # 227	        if (s1 == NULL)
	bne	$4, 0, $126
	.loc	2 228
 # 228	            return -1;
	li	$2, -1
	j	$31
$126:
	.loc	2 229
 # 229	        return 1;
	li	$2, 1
	j	$31
$127:
	.loc	2 231
 # 230	    }
 # 231	    while (*s1 == *s2++) {
	lb	$2, 0($5)
	addu	$5, $5, 1
	lb	$3, 0($4)
	bne	$2, $3, $130
$128:
	.loc	2 232
 # 232	        if (*s1++ == '\0')
	move	$2, $3
	addu	$4, $4, 1
	bne	$2, 0, $129
	.loc	2 233
 # 233	            return 0;
	move	$2, $0
	j	$31
$129:
	.loc	2 234
 # 234	    }
	.loc	2 234
	lb	$2, 0($5)
	addu	$5, $5, 1
	lb	$3, 0($4)
	beq	$2, $3, $128
$130:
	.loc	2 235
 # 235	    return *s1 - *--s2;
	addu	$5, $5, -1
	lb	$14, 0($5)
	subu	$2, $3, $14
$131:
	j	$31
	.end	strcmp
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strncmp
	.loc	2 239
 # 236	}
 # 237	
 # 238	int strncmp(char *s1, char *s2, int n)
 # 239	{
	.ent	strncmp 2
strncmp:
	.option	O2
	.frame	$sp, 0, $31
	.loc	2 240
 # 240	    if (s1 == NULL || s2 == NULL) {
	beq	$4, 0, $132
	bne	$5, 0, $135
$132:
	.loc	2 241
 # 241	        if (s1 == s2)
	bne	$4, $5, $133
	.loc	2 242
 # 242	            return 0;
	move	$2, $0
	j	$31
$133:
	.loc	2 243
 # 243	        if (s1 == NULL)
	bne	$4, 0, $134
	.loc	2 244
 # 244	            return -1;
	li	$2, -1
	j	$31
$134:
	.loc	2 245
 # 245	        return 1;
	li	$2, 1
	j	$31
$135:
	.loc	2 247
 # 246	    }
 # 247	    while (--n >= 0 && *s1 == *s2++) {
	addu	$6, $6, -1
	blt	$6, 0, $138
	lb	$3, 0($5)
	addu	$5, $5, 1
	lb	$2, 0($4)
	bne	$3, $2, $138
$136:
	.loc	2 248
 # 248	        if (*s1++ == '\0')
	move	$3, $2
	addu	$4, $4, 1
	bne	$3, 0, $137
	.loc	2 249
 # 249	            return 0;
	move	$2, $0
	j	$31
$137:
	.loc	2 250
 # 250	    }
	.loc	2 250
	addu	$6, $6, -1
	blt	$6, 0, $138
	lb	$3, 0($5)
	addu	$5, $5, 1
	lb	$2, 0($4)
	beq	$3, $2, $136
$138:
	.loc	2 251
 # 251	    return (n < 0) ? 0 : *s1 - *--s2;
	bge	$6, 0, $139
	move	$3, $0
	b	$140
$139:
	addu	$5, $5, -1
	lb	$14, 0($4)
	lb	$15, 0($5)
	subu	$3, $14, $15
$140:
	move	$2, $3
$141:
	j	$31
	.end	strncmp
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strcpy
	.loc	2 255
 # 252	}
 # 253	
 # 254	char *strcpy(char *dst, char *src)
 # 255	{
	.ent	strcpy 2
strcpy:
	.option	O2
	.frame	$sp, 0, $31
	.loc	2 258
 # 256	    char *p;
 # 257	
 # 258	    if (dst == NULL || src == NULL)
	beq	$4, 0, $142
	bne	$5, 0, $143
$142:
	.loc	2 259
 # 259	        return NULL;
	move	$2, $0
	j	$31
$143:
	.loc	2 260
 # 260	    p = dst;
	.loc	2 261
 # 261	    while (*p++ = *src++)
	lb	$2, 0($5)
	sb	$2, 0($4)
	addu	$3, $4, 1
	addu	$5, $5, 1
	beq	$2, 0, $145
$144:
	.loc	2 262
 # 262	        ;
	lb	$2, 0($5)
	sb	$2, 0($3)
	addu	$3, $3, 1
	addu	$5, $5, 1
	bne	$2, 0, $144
$145:
	.loc	2 263
 # 263	    return dst;
	move	$2, $4
$146:
	j	$31
	.end	strcpy
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strncpy
	.loc	2 267
 # 264	}
 # 265	
 # 266	char *strncpy(char *dst, char *src, int n)
 # 267	{
	.ent	strncpy 2
strncpy:
	.option	O2
	.frame	$sp, 0, $31
	.loc	2 271
 # 268	    char *p;
 # 269	    int i;
 # 270	
 # 271	    if (dst == NULL || src == NULL)
	beq	$4, 0, $147
	bne	$5, 0, $148
$147:
	.loc	2 272
 # 272	        return NULL;
	move	$2, $0
	j	$31
$148:
	.loc	2 273
 # 273	    p = dst;
	move	$2, $4
	.loc	2 274
 # 274	    for (i = 0; i < n; i++) {
	move	$3, $0
	ble	$6, 0, $153
$149:
	.loc	2 275
 # 275	        if ((*p++ = *src++) == '\0') {
	lb	$7, 0($5)
	sb	$7, 0($2)
	addu	$2, $2, 1
	addu	$5, $5, 1
	bne	$7, 0, $152
	.loc	2 276
 # 276	            while (++i < n)
	addu	$3, $3, 1
	bge	$3, $6, $151
$150:
	.loc	2 277
 # 277	                *p++ = '\0';
	sb	$0, 0($2)
	addu	$2, $2, 1
	addu	$3, $3, 1
	blt	$3, $6, $150
$151:
	.loc	2 278
 # 278	            return dst;
	move	$2, $4
	j	$31
$152:
	.loc	2 280
 # 279	        }
 # 280	    }
	.loc	2 280
	addu	$3, $3, 1
	bne	$3, $6, $149
$153:
	.loc	2 281
 # 281	    return dst;
	move	$2, $4
$154:
	j	$31
	.end	strncpy
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strlen
	.loc	2 285
 # 282	}
 # 283	
 # 284	int strlen(char *s)
 # 285	{
	.ent	strlen 2
strlen:
	.option	O2
	.frame	$sp, 0, $31
	.loc	2 286
 # 286	    int n = 0;
	move	$3, $0
	.loc	2 288
 # 287	
 # 288	    if (s == NULL)
	bne	$4, 0, $155
	.loc	2 289
 # 289	        return 0;
	move	$2, $0
	j	$31
$155:
	.loc	2 290
 # 290	    while (*s++)
	lb	$2, 0($4)
	addu	$4, $4, 1
	beq	$2, 0, $157
$156:
	.loc	2 291
 # 291	        n++;
	addu	$3, $3, 1
	lb	$2, 0($4)
	addu	$4, $4, 1
	bne	$2, 0, $156
$157:
	.loc	2 292
 # 292	    return n;
	move	$2, $3
$158:
	j	$31
	.end	strlen
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	index
	.loc	2 296
 # 293	}
 # 294	
 # 295	char *index(char *s, char c)
 # 296	{
	.ent	index 2
index:
	.option	O2
	.frame	$sp, 0, $31
	sll	$5, $5, 24
	sra	$5, $5, 24
	sll	$5, $5, 24
	sra	$5, $5, 24
	.loc	2 297
 # 297	    if (s == NULL)
	bne	$4, 0, $159
	.loc	2 298
 # 298	        return NULL;
	move	$2, $0
	j	$31
$159:
	.loc	2 300
 # 299	    for (;;) {
 # 300	        if (*s == c)
	lb	$2, 0($4)
	bne	$5, $2, $160
	.loc	2 301
 # 301	            return s;
	move	$2, $4
	j	$31
$160:
	.loc	2 302
 # 302	        if (*s++ == '\0')
	move	$3, $2
	addu	$4, $4, 1
	bne	$3, 0, $159
	.loc	2 303
 # 303	            return NULL;
	move	$2, $0
$161:
	j	$31
	.end	index
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	rindex
	.loc	2 308
 # 304	    }
 # 305	}
 # 306	
 # 307	char *rindex(char *s, char c)
 # 308	{
	.ent	rindex 2
rindex:
	.option	O2
	.frame	$sp, 0, $31
	sll	$5, $5, 24
	sra	$5, $5, 24
	sll	$5, $5, 24
	sra	$5, $5, 24
	.loc	2 311
 # 309	    char *p;
 # 310	
 # 311	    if (s == NULL)
	bne	$4, 0, $162
	.loc	2 312
 # 312	        return NULL;
	move	$2, $0
	j	$31
$162:
	.loc	2 313
 # 313	    p = s;
	.loc	2 314
 # 314	    while (*p++)
	lb	$2, 0($4)
	addu	$3, $4, 1
	beq	$2, 0, $164
$163:
	.loc	2 315
 # 315	        ;
	lb	$2, 0($3)
	addu	$3, $3, 1
	bne	$2, 0, $163
$164:
	.loc	2 316
 # 316	    for (p--; ; p--) {
	addu	$3, $3, -1
$165:
	.loc	2 317
 # 317	        if (*p == c)
	lb	$14, 0($3)
	bne	$5, $14, $166
	.loc	2 318
 # 318	            return p;
	move	$2, $3
	j	$31
$166:
	.loc	2 319
 # 319	        if (p <= s)
	bltu	$4, $3, $167
	.loc	2 320
 # 320	            return NULL;
	move	$2, $0
	j	$31
$167:
	.loc	2 321
 # 321	    }
	.loc	2 321
	addu	$3, $3, -1
	b	$165
$168:
	j	$31
	.end	rindex
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strchr
	.loc	2 325
 # 322	}
 # 323	
 # 324	char *strchr(char *s, char c)
 # 325	{
	.ent	strchr 2
strchr:
	.option	O2
	.frame	$sp, 0, $31
	sll	$5, $5, 24
	sra	$5, $5, 24
	sll	$5, $5, 24
	sra	$5, $5, 24
	.loc	2 326
 # 326	    if (s == NULL)
	bne	$4, 0, $169
	.loc	2 327
 # 327	        return NULL;
	move	$2, $0
	j	$31
$169:
	.loc	2 329
 # 328	    for (;;) {
 # 329	        if (*s == c)
	lb	$2, 0($4)
	bne	$5, $2, $170
	.loc	2 330
 # 330	            return s;
	move	$2, $4
	j	$31
$170:
	.loc	2 331
 # 331	        if (*s++ == '\0')
	move	$3, $2
	addu	$4, $4, 1
	bne	$3, 0, $169
	.loc	2 332
 # 332	            return NULL;
	move	$2, $0
$171:
	j	$31
	.end	strchr
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strrchr
	.loc	2 337
 # 333	    }
 # 334	}
 # 335	
 # 336	char *strrchr(char *s, char c)
 # 337	{
	.ent	strrchr 2
strrchr:
	.option	O2
	.frame	$sp, 0, $31
	sll	$5, $5, 24
	sra	$5, $5, 24
	sll	$5, $5, 24
	sra	$5, $5, 24
	.loc	2 340
 # 338	    char *p;
 # 339	
 # 340	    if (s == NULL)
	bne	$4, 0, $172
	.loc	2 341
 # 341	        return NULL;
	move	$2, $0
	j	$31
$172:
	.loc	2 342
 # 342	    p = s;
	.loc	2 343
 # 343	    while (*p++)
	lb	$2, 0($4)
	addu	$3, $4, 1
	beq	$2, 0, $174
$173:
	.loc	2 344
 # 344	        ;
	lb	$2, 0($3)
	addu	$3, $3, 1
	bne	$2, 0, $173
$174:
	.loc	2 345
 # 345	    for (p--; ; p--) {
	addu	$3, $3, -1
$175:
	.loc	2 346
 # 346	        if (*p == c)
	lb	$14, 0($3)
	bne	$5, $14, $176
	.loc	2 347
 # 347	            return p;
	move	$2, $3
	j	$31
$176:
	.loc	2 348
 # 348	        if (p <= s)
	bltu	$4, $3, $177
	.loc	2 349
 # 349	            return NULL;
	move	$2, $0
	j	$31
$177:
	.loc	2 350
 # 350	    }
	.loc	2 350
	addu	$3, $3, -1
	b	$175
$178:
	j	$31
	.end	strrchr
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strpbrk
	.loc	2 354
 # 351	}
 # 352	
 # 353	char *strpbrk(char *s, char *set)
 # 354	{
	.ent	strpbrk 2
strpbrk:
	.option	O2
	.frame	$sp, 0, $31
	move	$6, $5
	.loc	2 355
 # 355	    char *start = s;
	move	$3, $4
	.loc	2 358
 # 356	    char *q;
 # 357	
 # 358	    for (; *s; s++) {
	lb	$2, 0($4)
	beq	$2, $0, $183
	lb	$7, 0($6)
$179:
	.loc	2 359
 # 359	        for (q = set; *q; q++)
	move	$5, $6
	beq	$7, $0, $182
	lb	$8, 0($5)
$180:
	.loc	2 360
 # 360	            if (*s == *q)
	bne	$8, $2, $181
	.loc	2 361
 # 361	                return s;
	move	$2, $4
	j	$31
$181:
	.loc	2 362
 # 362	    }
	addu	$5, $5, 1
	lb	$8, 0($5)
	bne	$8, $0, $180
$182:
	.loc	2 362
	addu	$4, $4, 1
	lb	$2, 0($4)
	bne	$2, $0, $179
$183:
	.loc	2 363
 # 363	    if (start == s)
	bne	$3, $4, $184
	.loc	2 364
 # 364	        return NULL;
	move	$2, $0
	j	$31
$184:
	.loc	2 365
 # 365	    return start;
	move	$2, $3
$185:
	j	$31
	.end	strpbrk
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strspn
	.loc	2 369
 # 366	}
 # 367	
 # 368	int strspn(char *s, char *set)
 # 369	{
	.ent	strspn 2
strspn:
	.option	O2
	.frame	$sp, 0, $31
	move	$6, $5
	.loc	2 370
 # 370	    char *start = s;
	move	$3, $4
	.loc	2 373
 # 371	    char *q;
 # 372	
 # 373	    for (; *s; s++) {
	lb	$2, 0($4)
	beq	$2, $0, $189
	lb	$7, 0($6)
$186:
	.loc	2 374
 # 374	        for (q = set; *q; q++)
	move	$5, $6
	beq	$7, $0, $188
	lb	$8, 0($5)
$187:
	.loc	2 375
 # 375	            if (*s == *q)
	beq	$8, $2, $188
	.loc	2 376
 # 376	                break;
	.loc	2 377
 # 377	        if (*q == '\0')
	addu	$5, $5, 1
	lb	$8, 0($5)
	bne	$8, $0, $187
$188:
	lb	$14, 0($5)
	beq	$14, 0, $189
	.loc	2 378
 # 378	            break;
	.loc	2 379
 # 379	    }
	.loc	2 379
	addu	$4, $4, 1
	lb	$2, 0($4)
	bne	$2, $0, $186
$189:
	.loc	2 380
 # 380	    return s - start;
	subu	$2, $4, $3
	j	$31
	.end	strspn
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strcspn
	.loc	2 384
 # 381	}
 # 382	
 # 383	int strcspn(char *s, char *set)
 # 384	{
	.ent	strcspn 2
strcspn:
	.option	O2
	.frame	$sp, 0, $31
	move	$6, $5
	.loc	2 385
 # 385	    char *start = s;
	move	$3, $4
	.loc	2 388
 # 386	    char *q;
 # 387	
 # 388	    for (; *s; s++) {
	lb	$2, 0($4)
	beq	$2, $0, $193
	lb	$7, 0($6)
$190:
	.loc	2 389
 # 389	        for (q = set; *q; q++)
	move	$5, $6
	beq	$7, $0, $192
	lb	$8, 0($5)
$191:
	.loc	2 390
 # 390	            if (*s == *q)
	beq	$8, $2, $192
	.loc	2 391
 # 391	                break;
	.loc	2 392
 # 392	        if (*q != '\0')
	addu	$5, $5, 1
	lb	$8, 0($5)
	bne	$8, $0, $191
$192:
	lb	$14, 0($5)
	bne	$14, 0, $193
	.loc	2 393
 # 393	            break;
	.loc	2 394
 # 394	    }
	.loc	2 394
	addu	$4, $4, 1
	lb	$2, 0($4)
	bne	$2, $0, $190
$193:
	.loc	2 395
 # 395	    return s - start;
	subu	$2, $4, $3
	j	$31
	.end	strcspn
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strtok
	.loc	2 399
 # 396	}
 # 397	
 # 398	char *strtok(char *s, char *delim)
 # 399	{
	.ent	strtok 2
strtok:
	.option	O2
	subu	$sp, 24
	sw	$31, 20($sp)
	.mask	0x80000000, -4
	.frame	$sp, 24, $31
	move	$6, $4
	move	$7, $5
	.loc	2 402
 # 400	    char *tok, *q;
 # 401	
 # 402	    if (s == NULL) {
	bne	$6, 0, $194
	.loc	2 403
 # 403	        s = strtok_next;
	lw	$6, strtok_next
	.loc	2 404
 # 404	    } else {
	b	$195
$194:
	.loc	2 405
 # 405	        strcpy(strtok_buf, s);
	la	$4, strtok_buf
	move	$5, $6
	sw	$7, 28($sp)
	.livereg	0x0C00FF0E,0x00000FFF
	jal	strcpy
	lw	$7, 28($sp)
	.loc	2 406
 # 406	        s = strtok_buf;
	la	$6, strtok_buf
	.loc	2 407
 # 407	    }
$195:
	.loc	2 408
 # 408	    tok = s;
	move	$8, $6
	.loc	2 409
 # 409	    for (; *s; s++) {
	lb	$4, 0($6)
	beq	$4, $0, $199
	lb	$5, 0($7)
$196:
	.loc	2 410
 # 410	        for (q = delim; *q; q++)
	move	$3, $7
	beq	$5, $0, $198
	lb	$2, 0($3)
$197:
	.loc	2 411
 # 411	            if (*s == *q)
	beq	$2, $4, $200
	.loc	2 412
 # 412	                goto found;
	.loc	2 413
 # 413	    }
	addu	$3, $3, 1
	lb	$2, 0($3)
	bne	$2, $0, $197
$198:
	.loc	2 413
	addu	$6, $6, 1
	lb	$4, 0($6)
	bne	$4, $0, $196
$199:
	.loc	2 414
 # 414	    if (tok == s) {
	bne	$8, $6, $200
	.loc	2 415
 # 415	        strtok_next = s;
	sw	$6, strtok_next
	.loc	2 416
 # 416	        return NULL;
	move	$2, $0
	b	$206
$200:
	.loc	2 419
 # 417	    }
 # 418	found:
 # 419	    for (; *s; s++) {
	beq	$4, $0, $204
$201:
	.loc	2 420
 # 420	        for (q = delim; *q; q++)
	move	$3, $7
	lb	$14, 0($7)
	beq	$14, $0, $203
	lb	$2, 0($3)
$202:
	.loc	2 421
 # 421	            if (*s == *q)
	beq	$2, $4, $205
	.loc	2 422
 # 422	                goto end;
	.loc	2 423
 # 423	        *s = '\0';
	addu	$3, $3, 1
	lb	$2, 0($3)
	bne	$2, $0, $202
$203:
	sb	$0, 0($6)
	.loc	2 424
 # 424	    }
	.loc	2 424
	addu	$6, $6, 1
	lb	$4, 0($6)
	bne	$4, $0, $201
$204:
	.loc	2 425
 # 425	    if (*s == '\0' && tok == s) {
	bne	$4, 0, $205
	bne	$8, $6, $205
	.loc	2 426
 # 426	        strtok_next = s;
	sw	$6, strtok_next
	.loc	2 427
 # 427	        return NULL;
	move	$2, $0
	b	$206
$205:
	.loc	2 430
 # 428	    }
 # 429	end:
 # 430	    *s = '\0';
	sb	$0, 0($6)
	.loc	2 431
 # 431	    strtok_next = s + 1;
	addu	$15, $6, 1
	sw	$15, strtok_next
	.loc	2 432
 # 432	    return tok;
	move	$2, $8
$206:
	lw	$31, 20($sp)
	addu	$sp, 24
	j	$31
	.end	strtok
	.text	
	.align	2
	.file	2 "build/wip/string.c"
	.globl	strstr
	.loc	2 436
 # 433	}
 # 434	
 # 435	char *strstr(char *s, char *sub)
 # 436	{
	.ent	strstr 2
strstr:
	.option	O2
	.frame	$sp, 0, $31
	.loc	2 437
 # 437	    char *p = sub;
	move	$2, $5
	.loc	2 438
 # 438	    char *start = s;
	move	$3, $4
	.loc	2 439
 # 439	    int matching = 0;
	move	$6, $0
	.loc	2 441
 # 440	
 # 441	    for (; *s; s++) {
	lb	$7, 0($4)
	beq	$7, $0, $211
$207:
	.loc	2 442
 # 442	        if (*p == *s) {
	lb	$14, 0($2)
	bne	$7, $14, $209
	.loc	2 443
 # 443	            if (*++p == '\0')
	addu	$2, $2, 1
	lb	$15, 0($2)
	bne	$15, 0, $208
	.loc	2 444
 # 444	                return start;
	move	$2, $3
	j	$31
$208:
	.loc	2 445
 # 445	            if (!matching) {
	bne	$6, 0, $210
	.loc	2 446
 # 446	                start = s;
	move	$3, $4
	.loc	2 447
 # 447	                matching = 1;
	li	$6, 1
	.loc	2 448
 # 448	            }
	.loc	2 449
 # 449	        } else {
	b	$210
$209:
	.loc	2 450
 # 450	            p = sub;
	move	$2, $5
	.loc	2 451
 # 451	            matching = 0;
	move	$6, $0
	.loc	2 452
 # 452	        }
$210:
	.loc	2 453
 # 453	    }
	.loc	2 453
	addu	$4, $4, 1
	lb	$7, 0($4)
	bne	$7, $0, $207
$211:
	.loc	2 454
 # 454	    return NULL;
	move	$2, $0
$212:
	j	$31
	.end	strstr
