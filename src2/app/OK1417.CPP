/*
 * OK1417.CPP - MAIN16.DLL gid 0x1158 ord 44 @ 0x1417 - the scan
 * monster + the delta walker (fns 17-18)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord44.bin,
 * base 0x11580000. EH cell 0x2c14.
 *
 * fn17 [0x1417,0x1c24) 2061 B, 49 fixups - THE SCAN (frame 0xde; EH
 *   state cell [bp-0xb0] laddering 6/0xe/0x16/0x1e/0x26/0x2e/0x36/
 *   0x3e/0x46/0x56/0x5e/0x66/0x6e/0x76/0x86/0x8e; NON-EH body beyond
 *   the ladder - no ord55 re-registration beyond the head).
 *   R2 2026-10-22 (cmpwin4 collapse pass): the four literal sentence-
 *   marker arms (0x160e/0x166b/0x16c8/0x1725 - chars 0xdddd / 0x22 21
 *   3f 2e / 0x2c 3a 3b 2c / 0x20202020), each its own armed armbuf
 *   ([bp-0x5e]/[-0x6e]/[-0x7e]/[-0x8e]) + its own Delta441 cs-call +
 *   flag-2 release (the RP0667 no-factoring law; four simultaneous
 *   live locals), the CR-count sweep 0x1794..0x17dd, the copy sweep
 *   0x1842..0x186e, the add-line block 0x1870..0x1952 (InsertLine34 +
 *   Alloc34 + the sub sp,0x10 arg-area temp + Ord52:0x0f1c 17-word
 *   call + gInstCount -= 7 x3 + Ord5Put), the mode-1 entry/drain
 *   arms 0x1996..0x1a71 and the mode-2 arm 0x1b25..0x1bc4, the
 *   Xfer34 storebacks and the four-object release tail 0x1bc7..0x1c10.
 * fn18 [0x1c24,0x1ddd) 441 B - the delta walker (frame 0xe; called
 *   cs-near from fn17's four arms, 14-word ABI). R2: the body is the
 *   literal backward walk - FOUR separate fetch+compare arms against
 *   [bp+0x1a..0x20] (0x1c64/0x1c8d/0x1cb6/0x1cdf - NO || folding,
 *   each its own At() vcall), the ord10:0x0db0 word-char test +
 *   ord10:0x0e98 separator test (0x1d08..0x1d5b), the 0x4c-window
 *   loop head 0x1d71, the orig-restore/f1 tail 0x1d91..0x1ddc.
 *
 * PRICED residual (not source-reachable): the EH state-cell stores
 * ride destructor-arming of the class locals (the PL0FF3 cause-3
 * family); the ds:0x2c14 armed-init pairs, the cs-call push-cs forms
 * (7 sites, -1..2 B each) and the arg-area temp init-in-place (3
 * sites, +~20 B each) are the named classes.
 *
 * RUN [0x1ddd,0x1e01) 36 B (2 fixups, md5 d593f239): THE F-CLASS
 *   36-B EH BLOCK (=ord24@0x551 family) serving fn19 (0x1e01).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(unsigned long)(void far *)(fp))
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif

extern void far * far AllocCopy4080(WORD cb);
                             /* ord1:0x4080 add sp,2 -> dx:ax */
extern void far * far FarAlloc(WORD cb);        /* ord1:0x402a add sp,2 */
extern void  far FarFree1(void far *p); /* ord1:0x3fa4 add sp,4 */
extern void  far TrioReg55(void);       /* ord55:0x0000 */
extern void  far TextListInit34(void far *dst, void far *src);
                             /* ord34:0x0e42 add sp,8 (armed when the
                              * dst is a tracked local: the ds/0x2c14
                              * pair stages across the call) */
extern void  far EntryRelease34(void far *obj, WORD flag);
                             /* ord34:0x0f3c add sp,6 */
extern void  far EntryInit34(void far *dst, void far *src);
                             /* ord34:0x0fa8 add sp,8 */
extern void  far EntryQuery34(void far *a, void far *b);
                             /* ord34:0x1486 add sp,8 */
extern void  far InsertLine34(void far *l12, LONG idx, void far *l3e);
                             /* ord34:0x1907 add sp,0xc */
extern void  far AppendChar34(void far *l, WORD ch);
                             /* ord34:0x11fd add sp,6 */
extern void  far Xfer34(void far *dst, void far *src);
                             /* ord34:0x10a6 add sp,8 */
extern void  far OL41Init(void far *obj);       /* ord41:0x0dc4 add sp,4 */
extern void  far OL41Done(void far *obj, WORD flag);
                             /* ord41:0x0ab5 add sp,6 */
extern void  far OL48Init(void far *obj);       /* ord48:0x09d2 add sp,4 */
extern void  far OL48Done(void far *obj, WORD flag);
                             /* ord48:0x0a42 add sp,6 */
extern void  far Ord42Extents(void far *this_, void far *r0,
                              void far *r1);    /* ord42:0x3be5 add sp,0xc */
extern void  far Ord2Ins66(void far *sel, LONG a, LONG e, LONG z1,
                           LONG z2, LONG z3, void far *scratch);
                             /* ord2:0x0bde add sp,0x1c (14 words) */
extern void  far FarFree10(void far *p);        /* ord10:0x0f50 add sp,4 */
extern BYTE  far IsWordCh10(BYTE c);    /* ord10:0x0db0 add sp,2 */
extern BYTE  far IsSepCh10(BYTE c);     /* ord10:0x0e98 add sp,2 */
extern void  far Ord5Put(void far *l, LONG v);  /* ord5:0x095b add sp,8 */
extern void  far Ord5Cut(void far *l, LONG v);  /* ord5:0x0aa1 add sp,8 */
extern void far * far Ord24Get(void far *arr, LONG i);
                             /* ord24:0x0ec1 add sp,8 */
extern void  far AddFresh94(void far *this_, void far *x, WORD cs);
                             /* ord44:0xeec cs-near add sp,0xa - the
                              * third word is the pushed-cs VALUE */
extern void  far FarSync3080(void far *l);
                             /* ord44:0x3080 cs-near add sp,4 (OO2F79) */

#define gInstCount (*(LONG near *)0x10)
#define DG_2c22    ((void far *)0x2c22L)  /* ds:0x2c22 storeback cell */
#define DG_2c23    ((void far *)0x2c23L)  /* ds:0x2c23 (arm-1 init dst) */
#define CS_GID     ((WORD)0x1158)         /* the push-cs VALUE */

typedef struct { BYTE b[0x10]; } TMP16;   /* the sub sp,0x10 temp */

extern void  far Ord52Add(void far *fresh, LONG z, TMP16 t, LONG s1,
                          LONG s2, WORD w);
                             /* ord52:0x0f1c add sp,0x22 (17 words: the
                              * 16-B arg-area temp is params 3..10) */
extern BYTE  far Probe51(void far *l);  /* ord51:0x0442 -> al */
                             /* (the probe result rides al) */

/* the tracked locals (destructor-carrying - the arming classes): */
class TList12 {                          /* [bp-0x12]; armed init */
public:
    TList12();                           /* ord34:0x0e42(&obj) */
    ~TList12();                          /* ord34:0x0f3c(&obj, 2) */
private:
    BYTE body_[0x12];
};
class OList41 {                          /* [bp-0x22] */
public:
    OList41();                           /* ord41:0x0dc4(&obj) */
    ~OList41();                          /* ord41:0x0ab5(&obj, 2) */
private:
    BYTE body_[0x10];
};
class OList48 {                          /* [bp-0x2e] */
public:
    OList48();                           /* ord48:0x09d2(&obj) */
    ~OList48();                          /* ord48:0x0a42(&obj, 2) */
private:
    BYTE body_[0x10];
};
class ListHolder {                       /* fn18's [bp+0x16] view */
public:
    virtual ~ListHolder();               /* slot 0 */
    virtual void far *At(LONG idx);      /* slot 4: the lcall es:[bx+4] */
private:
    BYTE body_[4];
};

/* TU-local: fn13's add/remove pair (OI0B6A @0xeec) already externed. */
BYTE far Delta441(LONG far *cursor, LONG start, LONG from, LONG limit,
                  void far *list, BYTE c1, BYTE c2, BYTE c3, BYTE c4);
                             /* fn18 @0x1c24: the cs-near 14-word arm
                              * matcher called by Scan2061's four arms */

void far Scan2061(void far *this_, LONG a, LONG e, WORD mode)
{
    TList12 obj12;                      /* [bp-0x12] the armed list */
    OList41 obj22;                      /* [bp-0x22] the pending list */
    OList48 obj48;                      /* [bp-0x2e] */
    LONG r1;                            /* [bp-0x26] */
    LONG r0;                            /* [bp-0x2a] */
    void far *l3e;                      /* [bp-0x3e] the line list */
    void far *buf4e;                    /* [bp-0x4e] */
    void far *buf5e;                    /* [bp-0x5e] ARM 1 */
    void far *buf6e;                    /* [bp-0x6e] ARM 2 */
    void far *buf7e;                    /* [bp-0x7e] ARM 3 */
    void far *buf8e;                    /* [bp-0x8e] ARM 4 */
    WORD lineCount;                     /* [bp-0xbe] */
    WORD parked;                        /* [bp-0xbc] */
    LONG diff;                          /* [bp-0xc6] */
    void far *copy;                     /* [bp-0xc8]/[bp-0xca] */
    BYTE probe;                         /* [bp-0xcb] */
    BYTE f;                             /* [bp-0xcc] */
    LONG start;                         /* [bp-0xd0] */
    LONG cur;                           /* [bp-0xd4] */
    LONG d;                             /* [bp-0xd8] */
    WORD lastSi;                        /* [bp-0xda] */
    void far *fresh1;                   /* [bp-0x90]/[bp-0x92] */
    void far *fresh2;                   /* [bp-0x94]/[bp-0x96] */
    void far *fresh3;                   /* [bp-0x98]/[bp-0x9a] */
    void far *fresh4;                   /* [bp-0x9c]/[bp-0x9e] */
    void far *freshc;                   /* [bp-0xc0]/[bp-0xc2] */
    LONG putv;                          /* [bp-0xde]/[bp-0xe0] */
    WORD di, si;

    TrioReg55();                        /* 0x1431 */
    lineCount = 0;                      /* 0x144d */
    TextListInit34(&obj12, (void far *)0L);
                                        /* 0x1445 the ARMED init */
    OL41Init(&obj22);                   /* 0x1458 add sp,4 */
    if (e - a > 0x9c4)                  /* 0x1460 */
        e = a + 0x9c4;                  /* 0x1474 */
    diff = e - a;                       /* 0x147e */
    copy = AllocCopy4080((WORD)(diff + 1));
                                        /* 0x1491 add sp,2 */
    OL48Init(&obj48);                   /* 0x14a6 add sp,4 */
    Ord42Extents(this_, &r0, &r1);      /* 0x14be add sp,0xc */
    if (a < r0)                         /* 0x14c6 */
        a = r0;                         /* 0x14d0 */
    if (e > r1)                         /* 0x14d8 */
        e = r1;                         /* 0x14e2 */
    Ord2Ins66(*(void far * far *)((char far *)this_ + 0x66),
              a, e, 0L, 0L, 0L, copy);  /* 0x150e add sp,0x1c */
    FarFree10(copy);                    /* 0x151e add sp,4 */
    TextListInit34(copy, &l3e);         /* 0x1533 add sp,8 */
    FarSync3080(&l3e);                  /* 0x1542 cs-near */
    probe = Probe51(&l3e);              /* 0x154d -> al */
    if (mode == 1) {                    /* 0x1559 */
        if (probe != 0) {               /* 0x1561 */
            f = 0;                      /* 0x1580 */
            start = a;                  /* 0x1585 */
            cur = a;                    /* 0x158e */
            d = cur - start;
            lastSi = (WORD)cur;
            while (cur < e) {           /* head 0x1989 (entry jmp 0x15b3) */
                cur = e - 1;            /* 0x15b6 */
                d = cur - start;
                if (d >= 0x4c)          /* 0x15d0 */
                    cur = start + 0x4b;
                d = cur - start;
                if (e - 1 == cur)       /* 0x15f5 */
                    f = 1;
                if (f == 0) {           /* ARM 1 0x160e */
                    TextListInit34(&buf5e, copy);
                                        /* 0x1629 add sp,8 */
                    f = Delta441(&cur, start, a, e, buf5e,
                                 0xd, 0xd, 0xd, 0xd);
                                        /* 0x164b cs-near add sp,0x1c */
                    EntryRelease34(&buf5e, 2);    /* 0x165c add sp,6 */
                }
                if (f == 0) {           /* ARM 2 0x166b */
                    TextListInit34(&buf6e, copy);
                    f = Delta441(&cur, start, a, e, buf6e,
                                 0x2e, 0x3f, 0x21, 0x22);
                                        /* 0x16a8 */
                    EntryRelease34(&buf6e, 2);
                }
                if (f == 0) {           /* ARM 3 0x16c8 */
                    TextListInit34(&buf7e, copy);
                    f = Delta441(&cur, start, a, e, buf7e,
                                 0x2c, 0x3b, 0x3a, 0x2c);
                                        /* 0x1705 */
                    EntryRelease34(&buf7e, 2);
                }
                if (f == 0) {           /* ARM 4 0x1725 */
                    TextListInit34(&buf8e, copy);
                    f = Delta441(&cur, start, a, e, buf8e,
                                 0x20, 0x20, 0x20, 0x20);
                                        /* 0x1764 */
                    EntryRelease34(&buf8e, 2);
                }
                lastSi = (WORD)cur;     /* 0x177e */
                cur = start;            /* 0x1786 */
                di = 0;                 /* 0x1790 */
                while (1) {             /* head 0x17bf */
                    if (!(cur < e && d < 0x4c && d >= 0 && di < 2))
                        break;
                    if (*(BYTE far *)
                            ((char far *)copy + (cur - a)) == 0x0d)
                        di++;           /* 0x17aa */
                    cur++;              /* 0x17ab */
                    d = cur - start;
                }
                if (di >= 2) {          /* 0x17df */
                    cur--;              /* 0x17e4 */
                    if ((LONG)(int)lastSi <= cur)
                        cur = (LONG)(int)lastSi;
                    d = cur - start;
                } else {
                    cur = (LONG)(int)lastSi;      /* 0x1819 */
                    d = cur - start;
                }
                d = cur - start;        /* 0x1833 */
                for (si = (WORD)start; (LONG)(int)si <= cur; si++) {
                                        /* 0x1842 the copy sweep */
                    AppendChar34(&buf4e, *(BYTE far *)
                        ((char far *)copy + (si - (WORD)a)));
                                        /* 0x185c add sp,6 */
                }
                if (Probe51(&buf4e) != 0) {   /* 0x1870 or al,al */
                    InsertLine34(&obj12,
                        start - a + lineCount *
                        *(LONG far *)((char far *)&obj12 + 4),
                        &l3e);          /* 0x18a6 add sp,0xc */
                    lineCount++;        /* 0x18ae */
                    fresh1 = FarAlloc(0x2b);      /* 0x18b4 add sp,2 */
                    if (fresh1 != (void far *)0L) {
                        TMP16 t16;
                        EntryInit34(&t16, &buf4e);
                                        /* 0x18ee add sp,8 */
                        Ord52Add(fresh1, 0L, t16, start, start, 3);
                                        /* 0x1907 add sp,0x22 */
                        gInstCount -= 7L;         /* 0x190f */
                    }
                    freshc = fresh1;    /* 0x192e pair copy */
                    putv = *(LONG far *)&freshc;
                    Ord5Put(&obj22, putv);        /* 0x194d add sp,8 */
                }
                Xfer34(DG_2c22, &buf4e);          /* 0x195e add sp,8 */
                cur++;                  /* 0x1966 */
                start = cur;            /* 0x196b */
                d = cur - start;
                f = 0;                  /* 0x1984 */
            }                           /* head 0x1989 */
            EntryQuery34(&obj12, &l3e); /* 0x19a0 add sp,8 */
            fresh2 = FarAlloc(0x2b);    /* 0x19aa */
            if (fresh2 != (void far *)0L) {
                TMP16 t16;
                EntryInit34(&t16, &l3e);          /* 0x19e2 */
                Ord52Add(fresh2, 0L, t16, a, e, 1);
                                        /* 0x19fb add sp,0x22 */
                gInstCount -= 7L;       /* 0x1a03 */
            }
            freshc = fresh2;            /* 0x1a22 */
            AddFresh94(this_, freshc, CS_GID);    /* 0x1a3b add sp,0xa */
            while (*(LONG far *)((char far *)&obj22 + 4) > 0) {
                                        /* 0x1a74 the drain */
                void far *item = Ord24Get(&obj22, 0L);
                                        /* 0x1a4d add sp,8 */
                AddFresh94(this_, item, CS_GID);  /* 0x1a5e add sp,0xa */
                Ord5Cut(&obj22, 0L);    /* 0x1a6d add sp,8 */
            }
            fresh3 = FarAlloc(0x2b);    /* 0x1a7d */
            if (fresh3 != (void far *)0L) {
                TMP16 t16;
                TextListInit34(DG_2c23, &t16);    /* 0x1ab4 add sp,8 */
                Ord52Add(fresh3, 0L, t16, e, e, 3);
                                        /* 0x1acd add sp,0x22 */
                gInstCount -= 7L;       /* 0x1ad5 */
            }
            freshc = fresh3;            /* 0x1af4 */
            AddFresh94(this_, freshc, CS_GID);    /* 0x1b0d add sp,0xa */
            EntryRelease34(&buf4e, 2);  /* 0x1b1a add sp,6 */
        }
        goto tail;                      /* 0x1b22 jmp 0x1bc7 */
    }
    if (mode != 2)                      /* 0x1b25 */
        goto tail;
    fresh4 = FarAlloc(0x2b);            /* 0x1b2f */
    if (fresh4 != (void far *)0L) {
        TMP16 t16;
        EntryInit34(&t16, &l3e);        /* 0x1b68 add sp,8 */
        Ord52Add(fresh4, 0L, t16, a, e, mode);
                                        /* 0x1b81 add sp,0x22 */
        gInstCount -= 7L;               /* 0x1b89 */
    }
    freshc = fresh4;                    /* 0x1ba8 */
    AddFresh94(this_, freshc, CS_GID);  /* 0x1bc1 add sp,0xa */
tail:
    FarFree1(copy);                     /* 0x1bcf add sp,4 */
    EntryRelease34(&l3e, 2);            /* 0x1bde add sp,6 */
    OL48Done(&obj48, 2);                /* 0x1bee add sp,6 */
    OL41Done(&obj22, 2);                /* 0x1bfc add sp,6 */
    EntryRelease34(&obj12, 2);          /* 0x1c0c add sp,6 */
    *(WORD near *)0x14 = parked;        /* 0x1c17 the ss:[0x14] park */
}

#define DG_2c23 ((void far *)0x2c23L)   /* ds:0x2c23 (arm-1 init dst) */

BYTE far Delta441(LONG far *cursor, LONG start, LONG from, LONG limit,
                  void far *list, BYTE c1, BYTE c2, BYTE c3, BYTE c4)
{
    LONG cur;                           /* [bp-6] */
    BYTE f1 = 0;                        /* [bp-7] */
    BYTE f2 = 0;                        /* [bp-8] */
    LONG orig;                          /* [bp-0xc] */
    LONG d;                             /* [bp-0x10] */
    BYTE ch;

    cur = *cursor;                      /* 0x1c36 les/dword read */
    d = cur - start;                    /* 0x1c49 */
    orig = cur;                         /* 0x1c55 */
    f2 = 0;
    while (1) {                         /* head 0x1d71 (entry jmp 0x1c61) */
        if (cur >= limit || d >= 0x4c || d < 0 || f2 != 0)
            break;
        ch = *(BYTE far *)((ListHolder far *)list)->At(cur - from);
                                        /* 0x1c74 add sp,8 */
        if (ch == c1)                   /* 0x1c88 */
            goto match;
        ch = *(BYTE far *)((ListHolder far *)list)->At(cur - from);
                                        /* 0x1c9d - the literal arm */
        if (ch == c2)                   /* 0x1cb1 */
            goto match;
        ch = *(BYTE far *)((ListHolder far *)list)->At(cur - from);
                                        /* 0x1cc6 */
        if (ch == c3)                   /* 0x1cda */
            goto match;
        ch = *(BYTE far *)((ListHolder far *)list)->At(cur - from);
                                        /* 0x1cef */
        if (ch != c4)                   /* 0x1d03 */
            goto step;
match:
        if (!IsWordCh10(c1))            /* 0x1d0c add sp,2 */
            f2 = 1;                     /* 0x1d5d */
        else if (cur - from + 1 >= limit)
            f2 = 1;                     /* 0x1d26 jge */
        else if (IsSepCh10(*(BYTE far *)
                ((ListHolder far *)list)->At(cur - from + 1)))
            f2 = 1;                     /* 0x1d40 + 0x1d4f add sp,2 */
step:
        cur--;                          /* 0x1d61 */
        d = cur - start;
    }
    if (f2 != 0) {                      /* 0x1d91 */
        cur++;                          /* 0x1d97 */
        d = cur - start;
    }
    if (d <= 0) {                       /* 0x1da7 */
        cur = orig;                     /* 0x1dae */
        d = cur - start;
    } else {
        f1 = 1;                         /* 0x1dc4 */
    }
    *cursor = cur;                      /* 0x1dc8 les/dword store */
    return f1;
}

/* The RUN [0x1ddd,0x1e01) is DATA (fn19's F-class EH block) - cited. */
