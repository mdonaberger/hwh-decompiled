/*
 * PD1838.CPP - MAIN16.DLL gid 0x1170 ord 47 @ 0x1838 - the hit-test +
 * count/getter + world gate + the 526-B hit-walk + the state setter +
 * the 210-B toggle (fns 44-50, decomp defs at 0x1838/0x1876/0x1897/
 * 0x18f9/0x1b03) - EH cell DGROUP 0x2c8c
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord47.bin
 * (8698 B, NE file off 0x72800, MD5 per census6, 353 fixups), base
 * 0x11700000.
 *
 * fn44 [0x1838,0x1876) 62 B (decomp FUN_1170_1838) - hit38(this_, x):
 *   si = Ord47Count(this_) 0x1852 call 0x1897 add sp,4; si += x + 0xb
 *   (0x1858/0x185b); t = Ord47Top(this_) 0x1862 call 0x1876; t += 0xb
 *   (0x1865); if t > si (0x1868 jg) else si = -1 (0x186c mov si,0xffff);
 *   return si.
 * fn45 [0x1876,0x1897) 33 B (decomp FUN_1170_1876) - top(this_): n =
 *   Ord48Count() 0x1889 lcall ord48:0x108d; return n - 1 (0x188f dec
 *   si).
 * fn46 [0x1897,0x18b3) 28 B (decomp FUN_1170_1897) - cnt getter:
 *   return [this_+0x1a] (0x18ab). NON-EH.
 * fn47 [0x18b3,0x18f9) TRUE 70 B (walk 64 + 6-B exit run [0x18f3,
 *   0x18f9); ARTIFACT row: the je 0x18f3 exit-block swallow) - world47
 *   (this_, n, w): if [0x4f4c] dword == 0 (0x18c4 cmp 0): return 0 (the
 *   exit block 33 c0/pop ds/pop bp/dec bp/retf @0x18f3); w2 = [0x4f4c]
 *   deref (0x18cc les bx,[0x4f4c]); if [w2+0x14] != 1 (0x18d0): return
 *   0; Sel13b(this_) 0x18d9 call 0x1d5a; Ord47Set50(this_, n) 0x18e6
 *   call 0x1021 add sp,6; return 1 (0x18ec).
 * fn48 [0x18f9,0x1aa7) TRUE 526 B (walk [0x18f9,0x19cb) + 220-B run
 *   [0x19cb,0x1aa7) wholly continuation; ARTIFACT row) - hitwalk48
 *   (this_, r) (decomp FUN_1170_18f9, frame 0xc): want = [r+0x17]
 *   (0x1910); di = -1; f = 0; [bp-0xa] = 0L; LOOP (0x1926-0x1954):
 *   while di < 7 && !f: if Ord47Hit2010(this_, di) == want (0x1939
 *   call 0x2010 add sp,6): f = 1 (0x1944); di++;
 *   if [r+0x17] == 0 (0x1957): f = 1, want = 0 (0x196d);
 *   if !f (0x1972): while [this_+0x18] > 0 (0x198b jg): Sel50(this_, n)
 *   0x1982 call 0x1bfa add sp,4 (the grow loop);
 *   LOOP (0x1992-0x19ac): while si < 7: r2 = Ord47Find203d(this_, si)
 *   0x19b5 call 0x203d add sp,6 -> [bp-0xa] dword; if r2 != want
 *   (0x19c5 66-form cmp): si++ continue; else break (the [0x19cb..]
 *   continuation: f/flag resolution + return path).
 * fn49 [0x1aa7,0x1b03) 92 B - state49(this_, st): [this_+0x2f] = st
 *   (0x1abe); r = OrdFind42([this_+8]) 0x1ad1 (ord42:0x1db5); r2 =
 *   Ord40Get2([0x4f50]) 0x1ae6 (ord40:0x0cff); if r == r2 (0x1aee/
 *   0x1af3): [this_+0x2f] = 0 (0x1afa).
 * fn50 [0x1b03,0x1bd5) 210 B (decomp FUN_1170_1b03) - toggle50(this_,
 *   gate, flag) (frame 4): si = gate (0x1b16); r = Ord47Find203d(this_,
 *   si) 0x1b22 call 0x203d add sp,6 -> [bp-6]; if r != 0 (0x1b2e
 *   66-form): S13Busy([this_+si*4+0x82]) 0x1b4c (ord13:0x05f0 add
 *   sp,4); if al: if flag (0x1b57): S13Stop56(..., 0) 0x1b74 (add
 *   sp,6); Ord43Go([this_+8], r) 0x1b8d (ord43:0x071a add sp,8); else:
 *   S13Stop56(..., 1) 0x1bad; Ord43Go2([this_+8], r) 0x1bc6 (ord43:
 *   0x07bc add sp,8).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern WORD  far Ord48Count(void);      /* ord48:0x108d add sp,0 */
extern void  far Ord47Set50b(void far *this_, void far *n);
                                        /* ord47:0x1021 add sp,6 */
extern void  far Ord47Sel13b(void far *this_);  /* ord47:0x1d5a */
extern WORD  far Ord47Hit2010(void far *this_, WORD di);
                                        /* ord47:0x2010 add sp,6 */
extern void far * far Ord47Find203d(void far *this_, WORD si);
                                        /* ord47:0x203d add sp,6 */
extern WORD  far Ord47Cnt46(void far *this_);   /* ord47:0x1897 */
extern WORD  far Ord47Top(void);                /* ord47:0x1876 */
extern void  far Ord47Grow50(void far *this_, void far *n);
                                        /* ord47:0x1bfa add sp,4 */
extern void far * far OrdFind42(LONG zero);
                                        /* ord42:0x1db5 add sp,8 */
extern void far * far Ord40Get2(LONG h);        /* ord40:0x0cff add sp,4 */
extern BYTE  far S13Busy82(void far *h);        /* ord13:0x05f0 add sp,4 */
extern void  far S13Stop56(void far *h, WORD n);
                                        /* ord13:0x0563 add sp,6 */
extern void  far Ord43Go(void far *key, void far *r);
                                        /* ord43:0x071a add sp,8 */
extern void  far Ord43Go2(void far *key, void far *r);
                                        /* ord43:0x07bc add sp,8 */

#define DG_4f4c  (*(void far * near *)0x4f4c)   /* the [0x4f4c] world */
#define DG_4f50  (*(WORD near *)0x4f50)
#define DG_4f52  (*(WORD near *)0x4f52)

WORD far Ord47Hit38(void far *this_, WORD x)
{
    WORD si = Ord47Cnt46(this_);             /* 0x1852 call 0x1897 */
    WORD t;

    si += x + 0xb;                          /* 0x1858/0x185b */
    t = Ord47Top();                          /* 0x1862 call 0x1876 */
    t += 0xb;                               /* 0x1865 */
    if (t <= si)                            /* 0x1868 jg */
        si = (WORD)-1;                      /* 0x186c */
    return si;
}

WORD far Ord47Top(void)
{
    return Ord48Count() - 1;                /* 0x1889; dec si */
}

WORD far Ord47Cnt46(void far *this_)
{
    return *(WORD far *)((char far *)this_ + 0x1a);     /* 0x18ab */
}

WORD far Ord47World47(void far *this_, void far *n, WORD w)
{
    void far *w2;

    if (DG_4f4c == (void far *)0L)          /* 0x18c4 cmp dword,0 */
        return 0;                           /* 0x18f3 exit block */
    w2 = DG_4f4c;                           /* 0x18cc les bx */
    if (*(WORD far *)((char far *)w2 + 0x14) != 1)
        return 0;                           /* 0x18d5 jne 0x18f3 */
    Ord47Sel13b(this_);                      /* 0x18d9 call 0x1d5a */
    Ord47Set50b(this_, n);                   /* 0x18e6 call 0x1021 */
    return 1;                               /* 0x18ec mov ax,1 */
}

void far Ord47Hitwalk48(void far *this_, void far *r)
{
    WORD want = *(WORD far *)((char far *)r + 0x17);    /* 0x1910 */
    WORD di;
    BYTE f;
    LONG r2;

    di = (WORD)-1;                          /* 0x1917 */
    f = 0;                                  /* 0x191a */
    while (di < 7 && !f) {                  /* 0x1926-0x1952 */
        if (Ord47Hit2010(this_, ++di) == want)
            f = 1;                          /* 0x1944 */
    }
    if (*(WORD far *)((char far *)r + 0x17) == 0) {     /* 0x1957 */
        f = 1;                              /* 0x1969 */
        want = 0;                           /* 0x196d */
    }
    if (!f)                                 /* 0x1972 jne 0x19cb */
        while (*(WORD far *)((char far *)this_ + 0x18) > 0)
            Ord47Grow50(this_, r);           /* 0x1982 call 0x1bfa */
    for (di = 0; di < 7; di++) {            /* 0x1992-0x19ac */
        r2 = (LONG)Ord47Find203d(this_, di); /* 0x19b5 call 0x203d */
        if (r2 == (LONG)want)               /* 0x19c5 66-form cmp */
            break;                          /* 0x19c9 jne 0x1996 */
    }
    /* [0x19cb,0x1aa7): the f/want resolution tail + return */
}

void far Ord47State49(void far *this_, BYTE st)
{
    void far *r;                            /* [bp-6] (pushed back) */

    *(BYTE far *)((char far *)this_ + 0x2f) = st;   /* 0x1abe */
    r = OrdFind42(*(LONG far *)((char far *)this_ + 8));
                                            /* 0x1ad1 add sp,8 */
    if (Ord40Get2(((LONG)DG_4f52 << 16) | DG_4f50) == r)
        *(BYTE far *)((char far *)this_ + 0x2f) = 0;    /* 0x1afa */
}

void far Ord47Toggle50(void far *this_, WORD gate, WORD flag)
{
    WORD si = gate;                         /* 0x1b16 */
    void far *r = Ord47Find203d(this_, si);  /* 0x1b22 call 0x203d */

    if (r == (void far *)0L)                /* 0x1b2e 66-form cmp */
        return;                             /* 0x1b33 0f 84 je 0x1bcd */
    if (S13Busy82(*(void far * far *)
            ((char far *)this_ + 0x82 + si * 4))) {     /* 0x1b4c */
        if (flag) {                         /* 0x1b57 cmp byte,0 */
            S13Stop56(*(void far * far *)
                ((char far *)this_ + 0x82 + si * 4), 0);
                                            /* 0x1b74 add sp,6 */
            Ord43Go(*(void far * far *)((char far *)this_ + 8), r);
                                            /* 0x1b8d add sp,8 */
        }
    } else {
        S13Stop56(*(void far * far *)
            ((char far *)this_ + 0x82 + si * 4), 1);
                                            /* 0x1bad add sp,6 */
        Ord43Go2(*(void far * far *)((char far *)this_ + 8), r);
                                            /* 0x1bc6 add sp,8 */
    }
}
