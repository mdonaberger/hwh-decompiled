/*
 * NX133D.CPP - MAIN16.DLL gid 0x1160 ord 45 @ 0x133d - the clipboard
 * PASTE monster (fn23, 1486 B, 48 fixups) - the clipboard-to-text-list
 * consumer - EH cell 0x2c66
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord45.bin,
 * base 0x11600000. Eleven import sites in THIS function (KERNEL
 * 18/19/20 + USER 60/137/138/139/142 per the roll-6 import table).
 *
 * R2 2026-10-22 (cmpwin4 collapse pass): the body now renders ALL
 * arms per the fndump rows -
 *   head 0x133d..0x13c3 (frame 0x9e; state cell [bp-0x64] laddering
 *   6/0xe/0x16/0x26/0x1e/0x36/0x46/0x56/0x4e/0x3e): the two OList48
 *   locals ([bp-0xe]/[bp-0x1a]); [-0x7c]/[-0x80] = 0; the APIV
 *   [0x4f0c] slot-0x294 clipboard open; Ord42Extents(this, &[bp-0xa],
 *   &[bp-6]); U60/U137; di = U142(0x3a19).
 *   ARM A (di != 0, 0x13c5..0x142b): text = K18Lock(di) -> [bp-0x84];
 *   fresh = FarAlloc(0x10) -> [bp-0x1e]; if fresh: state 0x16;
 *   TextListInit34(fresh, text) add sp,8; gInstCount -= 4; state
 *   0xe; [bp-0x7a/-0x7c] = fresh; K19Unlock(di); U137; if fresh
 *   != 0 -> ARM C.
 *   ARM B (0x1430..0x15c0): U60/U137; si = U139(1); if si == 0 ->
 *   epilogue; size = K20Size(si) (the shl/shrd pack) -> [bp-0x88];
 *   text = K18Lock(si) -> [bp-0x90]; fresh = FarAlloc(0x10); if
 *   fresh: state 0x26; TextListInit34(fresh, 0L); gInstCount -= 4;
 *   state 0x1e; [bp-0x7a/-0x7c] = fresh; Grow34(fresh, size+1);
 *   the CR-STRIP COPY LOOP 0x14df..0x1523 (per byte: cwde; skip
 *   0x0a; else store via fresh->[8] ptr; the [-0x8c] induction);
 *   NUL-terminate 0x1529; Ord34End1(fresh) 0x1537; K19Unlock(si);
 *   U138Close; Ord2Insert(this->[0x66], fresh->[8/0xa], -1, -1,
 *   0, 0, 0) add sp,0x1c 0x1570; the fresh release ladder (states
 *   0x36/0x2e) 0x1586..0x15bd; -> epilogue.
 *   ARM C (0x15c3..0x185d) THE PER-LINE WALK: l84 = [bp-0x7c];
 *   lastIdx [-0x88] = 0; while (l84->[4] > lastIdx): r = Ord34:
 *   0x15e2(l84, 0x3c, lastIdx); the 0x3c run-finder (Find(r+1)
 *   ladder 0x15f9..0x163e); q = Ord34:0x15e2(l84, 0x3e, r+1) + the
 *   0x3e run-finder (0x166f..0x16bd, [-0x8c] = -1 on miss); block 1
 *   (r != -1 && r > lastIdx): idx = (r == -1) ? l84->[4] : r;
 *   state 0x3e; Extract34(&[bp-0x3a], l84, lastIdx, idx) add sp,0x10;
 *   Ord33:0x1c24(&[bp-0x3a]) -> pair; Ord33:0x136b(&[bp-0x3a], 2);
 *   Ord10:0x12cd(pair); Ord2Insert(this->[0x66], pair, -1, -1, 0,
 *   0, 0); Delete1(pair); lastIdx = idx; block 2 (r != -1): state
 *   0x46; Extract34(&[bp-0x4e], l84, q+1, [bp-0x94]); Ord8:0x0691(
 *   this->[0x66], &[bp-0x4e]) add sp,8; Ord33:0x136b(&[bp-0x4e],
 *   2); lastIdx = [-0x98] + 1. The l84 release ladder (states
 *   0x56/0x4e) 0x1816..0x1858.
 *   EPILOG 0x185f..0x190a: this->[0x60]->[0x14] = 1 (the dirty
 *   byte); Ord42Extents x2 (0x187c/0x18b2); [-0x74] = r0;
 *   [-0x78] = [-0x12]; Ord42Sync (0x1899 ord42:0x3502); the vt
 *   slot-0xc redraw ([-0x12], [-0x16], this) add sp,0xc; the APIV
 *   slot-0x290 clipboard close; Ord48Dtor x2 (flag 2); the [-0x70]
 *   park -> ss:[0x14].
 *
 * RUN [0x112e,0x133d) 527 B (24 fixups, md5 4f2d2acc): DATA between
 * fn22 and fn23 - a pointer/literal table (cited, not named). RUN
 * [0x190b,0x1927) 28 B (87f8774f): fn24's EH block head.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Ord48Ctor(void far *obj);      /* ord48:0x09d2 add sp,4 */
extern void  far Ord48Dtor(void far *obj, WORD flag);
                             /* ord48:0x0a42 add sp,6 */
extern void  far Ord42Extents(void far *this_, void far *r0,
                              void far *r1);    /* ord42:0x3be5 add sp,0xc */
extern void  far Ord42Sync(void far *this_);    /* ord42:0x3502 add sp,4 */
extern WORD  far U60GetHwnd(void);      /* USER ordinal 60 */
extern WORD  far U137Open(WORD hwnd);   /* USER ordinal 137 */
extern void  far U138Close(void);       /* USER ordinal 138 */
extern WORD  far U139Fetch(WORD fmt);   /* USER ordinal 139 */
extern WORD  far U142Fetch(WORD fmt);   /* USER ordinal 142 */
extern void far * far K18Lock(WORD h);  /* KERNEL ordinal 18 */
extern void  far K19Unlock(WORD h);     /* KERNEL ordinal 19 */
extern LONG  far K20Size(WORD h);       /* KERNEL ordinal 20 */
extern void far * far FarAlloc(WORD cb);        /* ord1:0x402a add sp,2 */
extern void  far TextListInit34(void far *dst, void far *src);
                             /* ord34:0x0e42 add sp,8 */
extern void  far Grow34(void far *buf, LONG cb);
                             /* ord34:0x13e5 add sp,8 */
extern void  far Ord34End1(void far *buf);      /* ord34:0x1668 add sp,4 */
extern void  far Ord2Insert(void far *sel, void far *pair, LONG a,
                            LONG b, LONG c, LONG d, LONG e);
                             /* ord2:0x0d71 add sp,0x1c */
extern WORD  far EhRelease55(void far *obj, WORD flag);
                             /* ord55:0x030b add sp,6 -> ax */
extern LONG  far LineFind15e2(void far *l, WORD tag, LONG idx);
                             /* ord34:0x15e2 add sp,0xa -> dx:ax */
extern void  far LineExtract1d6a(void far *dst, void far *l, LONG a,
                             LONG b);     /* ord34:0x1d6a add sp,0x10 */
extern void far * far Ord33Build(void far *l);
                             /* ord33:0x1c24 add sp,4 -> dx:ax */
extern void  far Ord33Release(void far *l, WORD flag);
                             /* ord33:0x136b add sp,6 */
extern void  far Ord10Show(void far *pair);     /* ord10:0x12cd add sp,4 */
extern void  far Ord8Add(void far *sel, void far *item);
                             /* ord8:0x0691 add sp,8 */
extern void  far Delete1(void far *p);          /* ord1:0x3f8a add sp,4 */
extern void  far TrioReg55(void);               /* ord55:0x0000 */

#define gInstCount (*(LONG near *)0x10)

typedef struct { BYTE p0[0x290]; void (far *close290)(void); } APIVC;
typedef struct { BYTE p0[0x294]; void (far *open294)(void); } APIVO;
typedef struct { BYTE p0[0xc];
    void (far *redraw)(void far *r1, void far *r0, void far *this_);
} VT23;
typedef struct {                         /* the tracked release slot 0 */
    void (far *rel0)(void far *self, WORD flag);
} ITAB0n;

class OList48 {                          /* the two [bp-0xe]/[bp-0x1a] */
public:
    OList48();                           /* ord48:0x09d2(&obj) */
    ~OList48();                          /* ord48:0x0a42(&obj, 2) */
private:
    BYTE body_[0x10];
};

void far ClipPaste45(void far *this_)
{
    OList48 objE;                       /* [bp-0xe] */
    OList48 objA;                       /* [bp-0x1a] */
    LONG r1;                            /* [bp-6] */
    LONG r0;                            /* [bp-0xa] */
    WORD state;                         /* [bp-0x64] */
    WORD parked;                        /* [bp-0x70] */
    void far *fresh;                    /* [bp-0x1e] */
    void far *l7c;                      /* [bp-0x7c] */
    LONG size;                          /* [bp-0x88] */
    char far *text;                     /* [bp-0x90] */
    char far *wr;                       /* [bp-0x84] */
    LONG i;                             /* [bp-0x8c] (the CR strip) */
    LONG lastIdx;                       /* [bp-0x88] (shared) */
    void far *l3a;                      /* [bp-0x3a] */
    void far *l4e;                      /* [bp-0x4e] */
    void far *pair;                     /* [bp-0xa0] */
    void far *rel;                      /* [bp-0x26]/[-0x52] */
    LONG e16;                           /* [bp-0x16] epilogue extents */
    LONG e12;                           /* [bp-0x12] epilogue extents */
    LONG park74;                        /* [bp-0x74] */
    LONG park78;                        /* [bp-0x78] */
    LONG r;                             /* [bp-0x8c] the 0x3c find */
    LONG r2;                            /* [bp-0x90] */
    LONG q;                             /* [bp-0x94] */
    LONG q2;                            /* [bp-0x98] */
    LONG idx1;                          /* [bp-0x9c] */
    WORD di, si;
    BYTE ch;

    TrioReg55();                        /* 0x1358 ord55:0x0000 */
    state = 6;                          /* 0x135c */
    (*(APIVO far * far *)*(void far * near *)0x4f0c)->open294();
                                        /* 0x138f the slot-0x294 open */
    Ord42Extents(this_, &r0, &r1);      /* 0x13a5 add sp,0xc */
    U137Open(U60GetHwnd());             /* 0x13ad/0x13b3 */
    di = U142Fetch(0x3a19);             /* 0x13bb -> di */
    if (di == 0)                        /* 0x13c3 */
        goto armB;                      /* 0x1427 */
    text = (char far *)K18Lock(di);     /* 0x13c7 -> [-0x84] */
    fresh = FarAlloc(0x10);             /* 0x13d6 -> [-0x1e] */
    if (fresh != (void far *)0L) {      /* 0x13e5 */
        state = 0x16;                   /* 0x13e7 */
        TextListInit34(fresh, (void far *)text);  /* 0x13fb add sp,8 */
        gInstCount -= 4L;               /* 0x1402 */
        state = 0x0e;                   /* 0x1409 */
    }
    l7c = fresh;                        /* 0x1416 [-0x7a/-0x7c] */
    K19Unlock(di);                      /* 0x141e */
    U137Open(U60GetHwnd());             /* 0x1423 */
    if (l7c != (void far *)0L)          /* 0x1427 */
        goto armC;                      /* 0x15c3 */
armB:
    U137Open(U60GetHwnd());             /* 0x1430/0x1437 */
    si = U139Fetch(1);                  /* 0x143e the CF_TEXT fetch */
    if (si == 0)
        goto epilog;                    /* 0x1446 -> 0x15c0 */
    size = K20Size(si);                 /* 0x144c shl/shrd -> [-0x88] */
    text = (char far *)K18Lock(si);     /* 0x1460 -> [-0x90] */
    fresh = FarAlloc(0x10);             /* 0x146f -> [-0x1e] */
    if (fresh != (void far *)0L) {      /* 0x147e */
        state = 0x26;                   /* 0x1480 */
        TextListInit34(fresh, (void far *)0L);    /* 0x148f add sp,8 */
        gInstCount -= 4L;               /* 0x1496 */
        state = 0x1e;                   /* 0x149d */
    }
    l7c = fresh;                        /* 0x14aa [-0x7a/-0x7c] */
    Grow34(l7c, size + 1L);             /* 0x14c0 add sp,8 */
    i = 0;                              /* 0x14c7 */
    wr = (char far *)*(LONG far *)((char far *)l7c + 8);
                                        /* 0x14d3 fresh->[8] */
    while (i < size &&                  /* 0x150b head */
           *(BYTE far *)((char far *)text + (WORD)i) != 0) {
        ch = *(BYTE far *)((char far *)text + (WORD)i);   /* 0x14e7 */
        if (ch != 0x0a) {               /* 0x14eb skip '\n' */
            *(BYTE far *)wr = ch;       /* 0x14ff */
            wr++;                       /* 0x1502 */
        }
        i++;                            /* 0x1506 */
    }
    *(BYTE far *)wr = 0;                /* 0x1529 NUL */
    wr++;                               /* 0x152d */
    Ord34End1(l7c);                     /* 0x1538 add sp,4 */
    K19Unlock(si);                      /* 0x1541 */
    U138Close();                        /* 0x1546 */
    Ord2Insert(
        *(void far * far *)((char far *)this_ + 0x66),
        *(void far * far *)((char far *)l7c + 8),
        -1L, -1L, 0L, 0L, 0L);          /* 0x1570 add sp,0x1c */
    rel = l7c;                          /* 0x1577 [-0x26] */
    if (rel != (void far *)0L) {        /* 0x157f */
        gInstCount += (LONG)(unsigned int)EhRelease55(
            (void far *)&rel, 0);       /* 0x158e add sp,6 */
        state = 0x36;                   /* 0x15a0 */
        (*(ITAB0n far * far *)&rel)->rel0((void far *)&rel, 3);
                                        /* 0x15b3 add sp,6 */
        state = 0x2e;                   /* 0x15b9 */
    }
    goto epilog;                        /* 0x15c0 -> 0x185f */
armC:
    l7c = fresh;                        /* 0x15c3 [-0x7c] */
    lastIdx = 0;                        /* 0x15cc [-0x88] */
    while (1) {                         /* head 0x1804 (entry jmp) */
        if (!(*(LONG far *)((char far *)l7c + 4) > lastIdx))
            break;                      /* 0x1812 -> 0x1816 */
        /* 0x15d8 the 0x3c run finder */
        r = LineFind15e2(l7c, 0x3c, lastIdx);
                                        /* 0x15e8 add sp,0xa */
        while (r != -1L) {              /* 0x1638 */
            r2 = LineFind15e2(l7c, 0x3c, r + 1L);
                                        /* 0x160d add sp,0xa */
            if (r + 1L == r2)           /* 0x161c */
                break;                  /* 0x1636 */
            r = r2;                     /* 0x162a */
        }
        if (r == -1L) {                 /* 0x1640 */
            q = -1L;                    /* 0x16c9 [-0x94] */
        } else {
            q = LineFind15e2(l7c, 0x3e, r + 1L);  /* 0x165e */
            while (q != -1L) {          /* 0x16ae */
                q2 = LineFind15e2(l7c, 0x3e, q + 1L);
                                        /* 0x1683 add sp,0xa */
                if (q + 1L == q2)       /* 0x1692 */
                    break;              /* 0x16ac */
                q = q2;                 /* 0x16a0 */
            }
            if (q == -1L)               /* 0x16b6 */
                r = -1L;                /* 0x16be [-0x8c] */
        }
        if (r == -1L || r > lastIdx) {  /* 0x16d2/0x16df block 1 */
            if (r == -1L)               /* 0x16e8 */
                idx1 = *(LONG far *)((char far *)l7c + 4);
                                        /* 0x16f4 l84->[4] */
            else
                idx1 = r;
            state = 0x3e;               /* 0x1705 */
            LineExtract1d6a(&l3a, l7c, lastIdx, idx1);
                                        /* 0x1722 add sp,0x10 */
            pair = Ord33Build(&l3a);    /* 0x172f add sp,4 */
            Ord33Release(&l3a, 2);      /* 0x1746 add sp,6 */
            Ord10Show(pair);            /* 0x1756 add sp,4 */
            Ord2Insert(
                *(void far * far *)((char far *)this_ + 0x66),
                pair, -1L, -1L, 0L, 0L, 0L);
                                        /* 0x1780 add sp,0x1c */
            Delete1(pair);              /* 0x1790 add sp,4 */
            lastIdx = idx1;             /* 0x1797 [-0x88] */
        }
        if (r == -1L)                   /* 0x17a7 */
            continue;                   /* 0x1804 head */
        state = 0x46;                   /* 0x17b5 */
        LineExtract1d6a(&l4e, l7c, r2 + 1L, q);
                                        /* 0x17d6 add sp,0x10 - the
                                         * [-0x90]+1 second-find tail */
        Ord8Add(*(void far * far *)((char far *)this_ + 0x66),
            &l4e);                      /* 0x17e2 add sp,8 */
        Ord33Release(&l4e, 2);          /* 0x17f1 add sp,6 */
        lastIdx = q + 1L;               /* 0x17f8 [-0x88] */
    }
    rel = l7c;                          /* 0x1816 [-0x52] */
    if (rel != (void far *)0L) {        /* 0x181e */
        gInstCount += (LONG)(unsigned int)EhRelease55(
            (void far *)&rel, 0);       /* 0x182d add sp,6 */
        state = 0x56;                   /* 0x183f */
        (*(ITAB0n far * far *)&rel)->rel0((void far *)&rel, 3);
                                        /* 0x1852 add sp,6 */
        state = 0x4e;                   /* 0x1858 */
    }
epilog:
    *(BYTE far *)
        ((char far *)*(void far * far *)((char far *)this_ + 0x60)
         + 0x14) = 1;                   /* 0x1866 the dirty byte */
    Ord42Extents(this_, &e16, &e12);    /* 0x187c add sp,0xc */
    park74 = r0;                        /* 0x1883 [-0x74] */
    park78 = e12;                       /* 0x188b [-0x78] */
    Ord42Sync(this_);                   /* 0x189a add sp,4 */
    Ord42Extents(this_, &e16, &e12);    /* 0x18b2 */
    (*(VT23 far * far *)this_)->redraw(this_, (void far *)&e16,
        (void far *)&e12);              /* 0x18cd add sp,0xc */
    (*(APIVC far * far *)*(void far * near *)0x4f0c)->close290();
                                        /* 0x18d8 the slot-0x290 close */
}

/* The RUN [0x112e,0x133d) (4f2d2acc) and [0x190b,0x1927) (87f8774f)
 * are DATA - cited. */
