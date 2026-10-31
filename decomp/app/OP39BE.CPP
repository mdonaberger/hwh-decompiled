/*
 * OP39BE.CPP - MAIN16.DLL gid 0x1158 ord 44 @ 0x39be - the tail pair
 * (fns 48-49: the 61-B EH writer + the 1078-B render monster) + the
 * 1044-B tail run
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord44.bin,
 * base 0x11580000. EH cell 0x2c14.
 *
 * R2 2026-10-22 (cmpwin4 collapse pass):
 * fn48 [0x39be,0x39fb) 61 B (frame 0x3a; EH block 0x3980): the
 *   Probe51 gate - if (!Probe51(r0)) the [-0x38] park (called
 *   cs-near from OO2F79's fn47 as Writer39be(this, &l1e, &l2e, cur,
 *   sel) - add sp,0x14).
 * fn49 [0x3c10,0x4046) 1078 B (frame 0x64; EH block 0x3bea; state
 *   [bp-0x38]; si/di saved; 21 fixups) - THE RENDER MONSTER, fn17's
 *   twin shape (the census branches 0x3ccd/0x3f0b/0x4001 = the same
 *   probe/Delta441/walk edges): head 0x3c10..0x3ccd (state 6;
 *   TextListInit34(&[bp-0x12], 0L); lineCount = 0; the ds:0x2c2b
 *   ARMED init of [bp-0x22]; cur = 0; sel = Ord1:0x0f52(r0->[8])
 *   movzx'd; the 0x9c4 clamp; diff = sel - cur; Grow34(r1, diff+1);
 *   Probe51(r1) gate); THE WALK 0x3cfb..0x4004: flag [-0x45]; start
 *   [-0x4c]; cur' [-0x50]; the FOUR literal Delta441 arms (cs 0x1c24,
 *   14-word ABI: chars 0xdddd / 0x22 21 3f 2e / 0x2c 3a 3b 2c /
 *   0x20x4, list = r0, limit = sel, from = cur, cursor = &[-0x50]);
 *   the CR-count sweep (r0's slot-4 At() with the (cur'-cur0) idx,
 *   cwde 0x0d compare, the 0x4c window, si<2); the di/lastSi min
 *   arms (0x3e63..0x3ea6); the copy sweep (AppendChar34 into
 *   [bp-0x12]); Probe51(&[bp-0x12]); InsertLine34(&[bp-0x22], start
 *   - cur0 + lineCount*stride([-0x1e]), r1); lineCount++; fresh =
 *   FarAlloc(0x2b); the arg-area temp block (sub sp,0x10 +
 *   EntryInit34(&[bp-0x84], &[bp-0x12]) + Ord52:0x0f1c 17-word +
 *   gInstCount -= 7, states 0x16/0x1e/0x16/0xe); Ord5Put(sel,
 *   freshpair); Xfer34(ds:0x2c39, &[bp-0x12]); cur'++; start = cur'.
 *   tail 0x4005..0x4045: EntryQuery34(&[bp-0x22], r1); the flag-2
 *   releases ([bp-0x22], [bp-0x12]); the [-0x44] park.
 *
 * RUN [0x4046,0x445a) 1044 B (29 fx, md5 3bd4e702): the SEGMENT TAIL
 *   DATA - fn49's EH module block + the pointer/literal tables.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);        /* ord1:0x402a add sp,2 */
extern WORD  far CountOf52(WORD w);     /* ord1:0x0f52 add sp,4 -> ax */
extern void  far TrioReg55(void);               /* ord55:0x0000 */
extern void  far TextListInit34(void far *dst, void far *src);
                             /* ord34:0x0e42 add sp,8 */
extern void  far EntryQuery34(void far *a, void far *b);
                             /* ord34:0x1486 add sp,8 */
extern void  far EntryRelease34(void far *obj, WORD flag);
                             /* ord34:0x0f3c add sp,6 */
extern void  far EntryInit34(void far *dst, void far *src);
                             /* ord34:0x0fa8 add sp,8 */
extern void  far InsertLine34(void far *l22, LONG idx, void far *r1);
                             /* ord34:0x1907 add sp,0xc */
extern void  far AppendChar34(void far *l, WORD ch);
                             /* ord34:0x11fd add sp,6 */
extern void  far Grow34(void far *buf, LONG cb);
                             /* ord34:0x13e5 add sp,8 */
extern void  far Xfer34(void far *dst, void far *src);
                             /* ord34:0x10a6 add sp,8 */
extern BYTE  far Probe51(void far *l);  /* ord51:0x0442 -> al */
extern void  far Ord5Put(void far *l, LONG v);  /* ord5:0x095b add sp,8 */
extern void far * far Ord49Q(void far *p);      /* ord49:0x0ffc add sp,4 */
typedef struct { BYTE b[0x10]; } TMP16t;  /* the sub sp,0x10 temp */
extern void  far Ord52Add(void far *fresh, LONG z, TMP16t t, LONG s1,
                          LONG s2, WORD w);
                             /* ord52:0x0f1c add sp,0x22 (17 words) */
extern BYTE  far Delta441(void far *list, LONG e, LONG a, LONG start,
                          LONG far *cursor, WORD c1, WORD c2, WORD c3,
                          WORD c4);
                             /* ord44:0x1c24 cs-near add sp,0x1c (fn18,
                              * OK1417) - the census arg layout:
                              * cursor [bp+6], start [bp+0xa],
                              * from [bp+0xe], limit [bp+0x12],
                              * list [bp+0x16], chars [bp+0x1a..0x20] */
extern void  far SetPair324(void far *this_, void far *slot,
                            void far *item, LONG z, LONG tag);
                             /* ord45:0x0324 add sp,0x14 */
extern void  far Sync45(void far *this_, void far *item);
                             /* ord45:0x0536 add sp,8 */

#define gInstCount (*(LONG near *)0x10)
#define DG_2c39   ((void far *)0x2c39L)  /* ds:0x2c39 storeback cell */
#define DG_2c2b   ((void far *)0x2c2bL)  /* ds:0x2c2b armed dst */

typedef struct {                         /* the r0 slot-4 At() table */
    BYTE p0[4];
    void far *(far *At)(LONG idx);
} VT49;

void far Writer39be(void far *this_, void far *r0)
{
    WORD parked;                        /* [bp-0x38] */

    TrioReg55();                        /* 0x39d7 */
    if (Probe51(r0) == 0) {             /* 0x39e2 add sp,4 */
        *(WORD near *)0x14 = parked;    /* 0x39f0 the ss:[0x14] park */
    }
}

void far Render3c10(void far *this_, void far *r0, void far *r1,
                    LONG cur, LONG sel)
{
    void far *l12;                      /* [bp-0x12] */
    void far *l22;                      /* [bp-0x22] the armed list */
    WORD lineCount;                     /* [bp-0x48] */
    WORD parked;                        /* [bp-0x44] */
    BYTE flag;                          /* [bp-0x45] */
    LONG start;                         /* [bp-0x4c] */
    LONG curw;                          /* [bp-0x50] */
    LONG d;                             /* [bp-0x54] */
    LONG copyi;                         /* [bp-0x58] */
    BYTE flag2;                         /* [bp-0x59] */
    void far *fresh;                    /* [bp-0x5e]/[-0x5c] */
    LONG diff;                          /* [bp-0x62] */
    LONG putv;                          /* [bp-0x64]/[-0x66] */
    WORD state;                         /* the EH state cell */
    WORD di, si;

    TrioReg55();                        /* 0x3c2b */
    TextListInit34(&l12, (void far *)0L);         /* 0x3c3d add sp,8 */
    lineCount = 0;                      /* 0x3c44 */
    TextListInit34(DG_2c2b, &l22);      /* 0x3c53 the ARMED init */
    cur = 0;                            /* 0x3c5a */
    sel = (LONG)(unsigned)CountOf52(
        *(WORD far *)((char far *)r0 + 8));       /* 0x3c6d add sp,4 */
    if (sel - cur > 0x9c4)              /* 0x3c7d */
        sel = cur + 0x9c4;              /* 0x3c91 */
    diff = sel - cur;                   /* 0x3c9b */
    Grow34(r1, diff + 1L);              /* 0x3cb5 add sp,8 */
    if (Probe51(r1) == 0)               /* 0x3cc3 or al,al */
        goto releases;                  /* 0x3ccd je 0x4018 */
    flag = 0;                           /* 0x3cd1 */
    start = cur;                        /* 0x3cd5 */
    curw = cur;                         /* 0x3cdd */
    d = curw - start;
    di = (WORD)curw;                    /* 0x3cf1 */
    flag2 = 0;                          /* 0x3cf4 */
    while (curw < sel) {                /* head 0x3ff9 (entry jmp) */
        curw = sel - 1L;                /* 0x3cfb */
        d = curw - start;
        if (d >= 0x4c)                  /* 0x3d11 */
            curw = start + 0x4b;
        d = curw - start;
        if (sel - 1L == curw)           /* 0x3d30 */
            flag = 1;
        if (flag == 0) {                /* ARM 1 0x3d46 */
            flag = (BYTE)Delta441(r0, sel, cur, start, &curw,
                                  0xd, 0xd, 0xd, 0xd);
                                        /* 0x3d66 cs add sp,0x1c */
        }
        if (flag == 0) {                /* ARM 2 0x3d75 */
            flag = (BYTE)Delta441(r0, sel, cur, start, &curw,
                                  0x2e, 0x3f, 0x21, 0x22);
                                        /* 0x3d95 */
        }
        if (flag == 0) {                /* ARM 3 0x3da4 */
            flag = (BYTE)Delta441(r0, sel, cur, start, &curw,
                                  0x2c, 0x3b, 0x3a, 0x2c);
                                        /* 0x3dc4 */
        }
        if (flag == 0) {                /* ARM 4 0x3dd3 */
            flag = (BYTE)Delta441(r0, sel, cur, start, &curw,
                                  0x20, 0x20, 0x20, 0x20);
                                        /* 0x3df3 */
        }
        di = (WORD)curw;                /* 0x3dfc */
        curw = start;                   /* 0x3dff */
        si = 0;                         /* 0x3e07 */
        while (1) {                     /* head 0x3e46 */
            if (!(curw < sel && d < 0x4c && d >= 0 && si < 2))
                break;
            if ((WORD)*(BYTE far *)(*(VT49 far * far *)&r0)->At(
                    curw - cur) == 0x0d)      /* 0x3e21 add sp,8 */
                si++;                   /* 0x3e35 */
            curw++;                     /* 0x3e36 */
            d = curw - start;
        }
        if (si >= 2) {                  /* 0x3e63 */
            curw--;                     /* 0x3e68 */
            if ((LONG)(int)di > curw)   /* 0x3e70 */
                ;                       /* keep curw */
            else
                curw = (LONG)(int)di;   /* 0x3e7c */
            d = curw - start;
        } else {
            curw = (LONG)(int)di;       /* 0x3e92 */
            d = curw - start;
        }
        d = curw - start;               /* 0x3ea6 */
        copyi = start;                  /* 0x3eb2 */
        while (copyi <= curw) {         /* head 0x3ef2 */
            AppendChar34(&l12, *(BYTE far *)(*(VT49 far * far *)&r0)->
                At(copyi - cur));       /* 0x3ed2 add sp,8 */
            copyi++;                    /* 0x3eee */
        }
        if (Probe51(&l12) != 0) {       /* 0x3f01 or al,al */
            InsertLine34(&l22,
                start - cur + lineCount *
                *(LONG far *)((char far *)&l22 + 4),
                r1);                    /* 0x3f31 add sp,0xc */
            lineCount++;                /* 0x3f39 */
            fresh = FarAlloc(0x2b);     /* 0x3f3e add sp,2 */
            if (fresh != (void far *)0L) {
                TMP16t tmp;             /* [bp-0x84] */
                EntryInit34(&tmp, &l12);          /* 0x3f72 add sp,8 */
                Ord52Add(fresh, 0L, tmp, start, start, 3);
                                        /* 0x3f88 add sp,0x22 */
                gInstCount -= 7L;       /* 0x3f90 */
            }
            putv = *(LONG far *)&fresh;
            Ord5Put(*(void far * far *)((char far *)&putv + 0),
                putv);                  /* 0x3fc4 add sp,8 - the sel
                                        * pair [bp+0xa] rides arg 1 */
        }
        Xfer34(DG_2c39, &l12);          /* 0x3fd5 add sp,8 */
        curw++;                         /* 0x3fdd */
        start = curw;                   /* 0x3fe1 */
        d = curw - start;
        flag = 0;                       /* 0x3ff5 */
    }
releases:
    EntryQuery34(&l22, r1);             /* 0x4010 add sp,8 */
    EntryRelease34(&l22, 2);            /* 0x401f add sp,6 */
    EntryRelease34(&l12, 2);            /* 0x402e */
    *(WORD near *)0x14 = parked;        /* 0x4039 the ss:[0x14] park */
}

/* The RUN [0x4046,0x445a) (3bd4e702, 29 fixups) is the SEGMENT TAIL
 * DATA - cited for the census. */
