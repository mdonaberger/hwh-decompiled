/*
 * NX133D.CPP - MAIN16.DLL gid 0x1160 ord 45 @ 0x133d - the clipboard
 * PASTE monster (fn23, 1486 B, 48 fixups) - the clipboard-to-text-list
 * consumer - EH cell 0x2c66
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord45.bin,
 * base 0x11600000. Eleven import sites in THIS function (see the
 * roll-6 import table): KERNEL 18/19/20 + USER 60/137/138/139/142.
 *
 * fn23 [0x133d,0x190b) 1486 B (frame 0x9e; own EH block
 *   ord45:0x12df, state cell [bp-0x64] laddering
 *   6/0xe/0x16/0xe/0x26/0x1e/0x36/0x2e/0x46/0x56/0x4e - the
 *   segment's deepest; linear-decoded clean to the retf at 0x190a):
 *   Ord48Ctor(&[bp-0xe]) + Ord48Ctor(&[bp-0x1a]) 0x1367/0x1374;
 *   ApiVtbl ([0x4f0c])->[+0x294] 0x138f (clipboard open);
 *   Ord42Extents(this, &r0, &r1) 0x13a5 add sp,0xc;
 *   USER.60() 0x13ad (hwnd getter); push ax; USER.137(ax) 0x13b3
 *   (clipboard open); push 0x3a19; USER.142(0x3a19) 0x13bb -> di
 *   (the 0x3a19-format fetch);
 *   ARM A (di != 0, 0x13c5): KERNEL.18(di) 0x13c7 -> [bp-0x84] the
 *   text ptr (GlobalLock shape); fresh = FarAlloc(0x10) 0x13d6
 *   (ord1:0x402a); if fresh: state 0x16; TextListInit(&fresh-pair,
 *   [bp-0x84] ptr) 0x13fb add sp,8 (ord34:0x0e42 - binds the text
 *   INTO a new list node); gInstCount -= 4 (0x1402 66-form); state
 *   0xe; KERNEL.19(di) 0x141e (unlock);
 *   ARM B (di == 0, 0x1430): USER.60(); push ax; USER.137(ax)
 *   0x1437; push 1; USER.139(1) 0x143e -> si (the CF_TEXT-fetch
 *   shape, ordinal 139); if si == 0 -> 0x15c0 tail; KERNEL.20(si)
 *   0x144c -> the 66-form shl/shrd pack -> [bp-0x88] the SIZE
 *   (ordinal 20, dword-return shape); KERNEL.18(si) 0x1460 ->
 *   [bp-0x90] the text ptr; fresh = FarAlloc(0x10) 0x146f; if
 *   fresh: state 0x26; TextListInit(&fresh, 0) 0x148f; gInstCount
 *   -= 4; state 0x1e; Grow34(&buf, [bp-0x88] + 1) 0x14c0
 *   (ord34:0x13e5); the CR-STRIP COPY LOOP 0x14df-0x1523 (per byte:
 *   cwde; cmp ax,0xa skip '\n'; else store; the 66-form induction
 *   [bp-0x8c]); NUL-terminate 0x1529; Ord34End(&buf) 0x1538
 *   (ord34:0x1668); KERNEL.19(si) 0x1541 (unlock); USER.138()
 *   0x1546 (clipboard-close shape, ordinal 138);
 *   Ord2Insert(this->[+0x66], [bp-0x88] pair, -1, -1, 0, 0, 0)
 *   0x1570 add sp,0x1c (ord2:0x0d71 - NINE words);
 *   if new [bp-0x26]: EhRelease55 + gInstCount += movzx + state
 *   0x36 + vt es:[bx] 3-word (0x158f-0x15b9) - the release ladder;
 *   0x15c3 ARM C (the per-line walk when the 0x3a19 fetch returned
 *   a list): the [bp-0x84] list walk (0x1804 [bx+4] dword count
 *   induction) calling ord34:0x15e2 x3, ord34:0x1d6a, ord33:0x1c24,
 *   ord33:0x136b, ord8:0x0691 (0x17e1 add sp,8), the 0x46-state
 *   Ord34Find row 0x17d6 add sp,0x10; tail releases via
 *   ord55:0x030b + state 0x56/0x4e (0x182d-0x1858);
 *   EPILOG 0x185f: this->[+0x60]->[+0x14] = 1 (the dirty flag);
 *   Ord42Extents 0x187c; Ord42Sync(this) 0x189a add sp,4
 *   (ord42:0x3502); Ord42Extents 0x18b2; vt this->[+0xc] 5-word
 *   0x18cd add sp,0xc (the redraw slot); ApiVtbl +0x290 0x18d8
 *   (clipboard close); Ord48Dtor(&[bp-0x1a], 2) 0x18e5;
 *   Ord48Dtor(&[bp-0xe], 2) 0x18f4; park [bp-0x70] -> ss:[0x14]
 *   0x18fb; retf 0x190a.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Ord48Ctor(void far *obj);      /* ord48:0x09d2 */
extern void  far Ord48Dtor(void far *obj, WORD flag);
                             /* ord48:0x0a42 */
extern void  far Ord42Extents(void far *this_, void far *r0,
                              void far *r1);    /* ord42:0x3be5 */
extern void  far Ord42Sync(void far *this_);    /* ord42:0x3502 */
extern WORD  far U60GetHwnd(void);      /* USER ordinal 60 */
extern WORD  far U137Open(WORD hwnd);   /* USER ordinal 137 */
extern void  far U138Close(void);       /* USER ordinal 138 */
extern WORD  far U139Fetch(WORD fmt);   /* USER ordinal 139 */
extern WORD  far U142Fetch(WORD fmt);   /* USER ordinal 142 */
extern void far * far K18Lock(WORD h);  /* KERNEL ordinal 18 */
extern void  far K19Unlock(WORD h);     /* KERNEL ordinal 19 */
extern LONG  far K20Size(WORD h);       /* KERNEL ordinal 20 */
extern void far * far FarAlloc(WORD cb);        /* ord1:0x402a */
extern void  far TextListInit34(void far *buf, void far *src);
                             /* ord34:0x0e42 add sp,8 */
extern void  far Grow34(void far *buf, LONG cb);
                             /* ord34:0x13e5 add sp,8 */
extern void  far Ord34End(void far *buf);       /* ord34:0x1668 */
extern void  far Ord2Insert(void far *sel, void far *pair, LONG a,
                            LONG b, LONG c, LONG d, LONG e);
                             /* ord2:0x0d71 add sp,0x1c */
extern void  far EhRelease55(void far *old);    /* ord55:0x030b */
extern void  far TrioReg55(void);               /* ord55:0x0000 */

#define gInstCount (*(LONG near *)0x10)   /* ss:[0x10] */
#define DG_4f0c   (*(void far * near *)0x4f0c) /* the APIVTBL cell */

void far ClipPaste45(void far *this_)
{
    BYTE obj48[0x12], obj48b[0x12];     /* [bp-0xe]/[bp-0x1a] */
    void far *r0, *r1;                  /* [bp-6]/[bp-0xa] */
    WORD di;                            /* the 0x3a19 handle */
    WORD si;                            /* the CF_TEXT handle */
    void far *fresh;                    /* [bp-0x7c] */
    LONG size;                          /* [bp-0x88] */
    char far *text;                     /* [bp-0x90] */
    BYTE buf[0x80];                     /* the grow buffer */
    WORD state;                         /* [bp-0x64] */

    TrioReg55();                        /* 0x1358 ord55:0x0000 */
    Ord48Ctor(obj48);                   /* 0x1367 */
    Ord48Ctor(obj48b);                  /* 0x1374 */
    /* 0x138f: ApiVtbl +0x294 (clipboard open); 0x13a5 Ord42Extents */
    Ord42Extents(this_, &r0, &r1);      /* 0x13a5 add sp,0xc */
    di = U142Fetch(0x3a19);             /* 0x13bb after 60/137 */
    if (di != 0) {                      /* 0x13c3 ARM A */
        text = (char far *)K18Lock(di); /* 0x13c7 */
        fresh = FarAlloc(0x10);         /* 0x13d6 */
        if (fresh != (void far *)0L) {  /* 0x13e5 */
            state = 0x16;               /* 0x13e7 */
            TextListInit34(&fresh, (void far *)text);
                                        /* 0x13fb add sp,8 */
            gInstCount -= 4L;           /* 0x1402 66-form */
            state = 0x0e;               /* 0x1409 */
        }
        K19Unlock(di);                  /* 0x141e */
    } else {                            /* 0x1430 ARM B */
        U137Open(U60GetHwnd());         /* 0x1430/0x1437 */
        si = U139Fetch(1);              /* 0x143e the CF_TEXT fetch */
        if (si == 0)
            return;                     /* 0x1446 -> 0x15c0 tail */
        size = K20Size(si);             /* 0x144c 66-pack -> [bp-0x88] */
        text = (char far *)K18Lock(si); /* 0x1460 */
        fresh = FarAlloc(0x10);         /* 0x146f */
        if (fresh != (void far *)0L) {  /* 0x147e */
            state = 0x26;               /* 0x1480 */
            TextListInit34(&fresh, (void far *)0);     /* 0x148f */
            gInstCount -= 4L;           /* 0x1496 */
            state = 0x1e;               /* 0x149d */
        }
        Grow34(&buf, size + 1L);        /* 0x14c0 */
        /* 0x14df..0x1523: the CR-strip copy (skip '\n', cwde,
         * 66-form induction); 0x1529 NUL; 0x1538 Ord34End */
        Ord34End(&buf);                 /* 0x1538 */
        K19Unlock(si);                  /* 0x1541 */
        U138Close();                    /* 0x1546 */
        Ord2Insert(
            *(void far * far *)((char far *)this_ + 0x66),
            (void far *)(unsigned long)size, -1L, -1L, 0L, 0L, 0L);
                                        /* 0x1570 add sp,0x1c */
    }
    /* 0x15c3..0x185d: ARM C - the per-line walk (ord34:0x15e2 x3,
     * ord8:0x0691, ord33:0x1c24/0x136b, ord34:0x1d6a; the release
     * ladder ord55:0x030b + vt es:[bx] at states 0x36/0x56/0x4e) */
    /* 0x185f: this->[+0x60]->[+0x14] = 1; 0x187c/0x18b2 Extents;
     * 0x189a Ord42Sync; 0x18cd vt [+0xc] redraw; 0x18d8 ApiVtbl
     * +0x290; 0x18e5/0x18f4 Ord48Dtor; 0x18fb park -> ss:[0x14] */
    Ord48Dtor(obj48b, 2);               /* 0x18e5 */
    Ord48Dtor(obj48, 2);                /* 0x18f4 */
}

/* RUN [0x112e,0x133d) 527 B (24 fixups, md5 4f2d2acc): DATA between
 * fn22 and fn23 - a pointer/literal table (relocation-bearing, so a
 * pointer array; cited, not named). RUN [0x190b,0x1927) 28 B
 * (2 fixups, md5 87f8774f = ord44's [0x0dca,0x0de6) cell - the
 * SHARED 28-B cell twin): fn24's EH block head. */
