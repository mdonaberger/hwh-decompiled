/*
 * PI0D7C.CPP - MAIN16.DLL gid 0x1178 ord 48 @ 0x0d7c - the 0x46-class
 * sprite (vt 0x10ff/0x1107) + the 446-B loader + the count/insert pair
 * (fns 18-24, decomp defs at 0x105f/0x108d) - EH cell DGROUP 0x2cfa
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord48.bin
 * (7666 B, NE file off 0x75800, MD5 per census6, 416 fixups), base
 * 0x11780000.
 *
 * fn18 [0x0d7c,0x0e04) 136 B - ctor(this, n): if !p: p = New(0x46)
 *   0x0d97 (push 0x46); Ord7Add(p) 0x0daf (ord7:0x0ca8 add sp,4); vt
 *   set ([p+2] = ord48:0x10ff (the vt run [0x10ff,0x1160) 97 B
 *   =ord27@0x131f), [p] = 0x1107 0x0db9-0x0dc3); Concat34(p+0x2e, 0L)
 *   0x0dd2 (ord34:0x0e42); [p+0x24] = [p+0x2a] = [p+0x2c] = 0xffff
 *   (0x0ddc-0x0df0); inc gInstCount; return p.
 * fn19 [0x0e04,0x0e71) 109 B - dtor(this, flags): si = flags; dec
 *   gInstCount; vt reset; Cmp34(p+0x2e, 2) 0x0e41 (ord34:0x0f3c);
 *   Ord7Rel(p, 0L) 0x0e51 (ord7:0x0d36 add sp,6); if flags&1: Delete1.
 * fn20 [0x0e71,0x102f) 446 B - THE LOADER (this, n, rec, flag): si = n
 *   (0x0e84); [p+8] = si (0x0e8a); Ord7Load(p, rec dword, si, [bp+0x10]
 *   byte) 0x0e9e (ord7:0x0dcf add sp,0xc); [p+0x1e] = Ord7Get(p) 0x0eac
 *   (ord7:0x0e5e add sp,4); [p+0x20] = Ord7Get(p) 0x0ec1; [p+0x22] =
 *   Ord7Get(p) 0x0ed6; [p+0x24] = Ord7Get(p) 0x0eeb; [p+0x26] = ax
 *   (0x0efc); [p+0x28] = Ord7Get(p) 0x0f07; more Ord7Get (0x0f1c) ->
 *   [bp-4]; f = ([bp-4] != 0) (0x0f34-0x0f41); Ord7Get (0x0f4b);
 *   r = Ord7Pair(p) 0x0f59 (ord7:0x0f37 -> dx:ax); Xfer34(p+0xe, r)
 *   0x0f6d (ord34:0x10a6); r2 = Ord7Pair(p) 0x0f7b; Xfer34(p+0x2e, r2)
 *   0x0f8f; [p+0x3e] = Ord7Get(p) 0x0f9d; [p+0x40] = Ord7Get 0x0fb2;
 *   [p+0x42] = Ord7Get 0x0fc7; [p+0x44] = Ord7Get 0x0fdc; Ord7Seek(p)
 *   0x0ff1 (ord7:0x0da3); [p+0x2a] = [p+8]*0xa (0x0fff imul 0xa);
 *   [p+0x2c] = 1 (0x100c); if f: [p+0x2c] = [p+0x2a]+1 (0x101b-0x1023).
 * fn21 [0x102f,0x1044) 21 B - CHK stub (the 36-placement family).
 * fn22 [0x1044,0x105f) 27 B - the -1L getter (mov dx,0xffff/mov
 *   ax,0xffff; the ord27@0x1221 family twin).
 * fn23 [0x105f,0x108d) 46 B (decomp FUN_1178_105f) - rel(this, flag):
 *   push flag byte; push 2; push this; push [0x4f46]; push [0x4f44];
 *   Ord24Ins 0x1082 (ord24:0x07a5 add sp,0xa). NON-EH.
 * fn24 [0x108d,0x10ff) 114 B (decomp FUN_1178_108d) - count (frame 4):
 *   di = 0; LOOP si (0x10a5-0x10f2): n = Ord24Node([0x5078], (LONG)si)
 *   0x10be (ord24:0x0ec1 add sp,8; the DGROUP list head at
 *   [0x5078]/[0x507a]); di += Ord24Find([n+0]/[n+2], 2) 0x10da (ord24:
 *   0x0727 add sp,0xa); while si < [[0x5078]+4] (0x10e9 66-form jb);
 *   return di.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void far * far New(WORD cb);
extern void  far Delete1(void far *p);
extern void  far Ord7Add(void far *p);  /* ord7:0x0ca8 add sp,4 */
extern void  far Ord7Rel(void far *p, LONG n);  /* ord7:0x0d36 add sp,6 */
extern void  far Ord7Load(void far *p, LONG rec, WORD n, BYTE f);
                                        /* ord7:0x0dcf add sp,0xc */
extern WORD  far Ord7Get(void far *p);  /* ord7:0x0e5e add sp,4 */
extern LONG  far Ord7Pair(void far *p); /* ord7:0x0f37 -> dx:ax */
extern void  far Ord7Seek(void far *p); /* ord7:0x0da3 add sp,4 */
extern void  far Concat34(void far *buf, LONG src);
                                        /* ord34:0x0e42 add sp,8 */
extern void  far Cmp34(void far *buf, WORD mode);
                                        /* ord34:0x0f3c add sp,6 */
extern void  far Xfer34(void far *buf, LONG src);
                                        /* ord34:0x10a6 add sp,8 */
extern void  far Ord24Ins(WORD a, WORD b, void far *item, BYTE f);
                                        /* ord24:0x07a5 add sp,0xa */
extern WORD  far Ord24Find(WORD a, WORD b);     /* ord24:0x0727 add sp,0xa */
extern void far * far Ord24Node(void far *lst, LONG idx);
                                        /* ord24:0x0ec1 add sp,8 */

#define gInstCount (*(LONG near *)0x10)     /* ss:[0x10] */
#define DG_4f44   (*(WORD near *)0x4f44)
#define DG_4f46   (*(WORD near *)0x4f46)
#define DG_5078   (*(void far * near *)0x5078)

void far * far Ord48Ctor18(void far *p, WORD n)
{
    if (p == (void far *)0L) {              /* 0x0d8d 66-form cmp */
        p = New(0x46);                      /* 0x0d97 add sp,2 */
        if (p == (void far *)0L)            /* 0x0da4 */
            return (void far *)0L;          /* 0x0da6 je 0xdf4 */
        Ord7Add(p);                         /* 0x0daf add sp,4 */
        /* 0x0db6-0x0dc3: [p+2] = vt 0x10ff; [p] = 0x1107 */
        Concat34((char far *)p + 0x2e, 0L); /* 0x0dd2 add sp,8 */
        *(WORD far *)((char far *)p + 0x24) = (WORD)-1;     /* 0x0ddc */
        *(WORD far *)((char far *)p + 0x2a) = (WORD)-1;     /* 0x0de2 */
        *(WORD far *)((char far *)p + 0x2c) = (WORD)-1;     /* 0x0dee */
        gInstCount += 1L;                   /* 0x0df4 66-form inc */
    }
    return p;
}

void far Ord48Dtor19(void far *p, WORD flags)
{
    WORD si = flags;
    gInstCount -= 1L;
    if (p == (void far *)0L)
        return;                             /* 0x0e24 je 0xe6c */
    Cmp34((char far *)p + 0x2e, 2);         /* 0x0e41 add sp,6 */
    Ord7Rel(p, 0L);                         /* 0x0e51 add sp,6 */
    if (si & 1)
        Delete1(p);                         /* 0x0e65 add sp,4 */
}

void far Ord48Load20(void far *p, WORD n, void far *rec, BYTE flag)
{
    BYTE f;                                 /* [bp-5] */
    LONG r;

    *(WORD far *)((char far *)p + 8) = n;   /* 0x0e8a */
    Ord7Load(p, *(LONG far *)&rec, n, flag);        /* 0x0e9e */
    *(WORD far *)((char far *)p + 0x1e) = Ord7Get(p);   /* 0x0eac */
    *(WORD far *)((char far *)p + 0x20) = Ord7Get(p);   /* 0x0ec1 */
    *(WORD far *)((char far *)p + 0x22) = Ord7Get(p);   /* 0x0ed6 */
    *(WORD far *)((char far *)p + 0x24) = Ord7Get(p);   /* 0x0eeb */
    *(WORD far *)((char far *)p + 0x26) =
        *(WORD far *)((char far *)p + 0x24);        /* 0x0efc */
    *(WORD far *)((char far *)p + 0x28) = Ord7Get(p);   /* 0x0f07 */
    f = (Ord7Get(p) != 0) ? 1 : 0;          /* 0x0f1c-0x0f41 */
    Ord7Get(p);                             /* 0x0f4b */
    r = Ord7Pair(p);                        /* 0x0f59 -> dx:ax */
    Xfer34((char far *)p + 0xe, r);         /* 0x0f6d add sp,8 */
    r = Ord7Pair(p);                        /* 0x0f7b */
    Xfer34((char far *)p + 0x2e, r);        /* 0x0f8f add sp,8 */
    *(WORD far *)((char far *)p + 0x3e) = Ord7Get(p);   /* 0x0f9d */
    *(WORD far *)((char far *)p + 0x40) = Ord7Get(p);   /* 0x0fb2 */
    *(WORD far *)((char far *)p + 0x42) = Ord7Get(p);   /* 0x0fc7 */
    *(WORD far *)((char far *)p + 0x44) = Ord7Get(p);   /* 0x0fdc */
    Ord7Seek(p);                            /* 0x0ff1 add sp,4 */
    *(WORD far *)((char far *)p + 0x2a) =
        *(WORD far *)((char far *)p + 8) * 0xa;     /* 0x0fff imul */
    *(WORD far *)((char far *)p + 0x2c) = 1;        /* 0x100c */
    if (f)
        *(WORD far *)((char far *)p + 0x2c) =
            *(WORD far *)((char far *)p + 0x2a) + 1;    /* 0x101b */
}

void far Ord48Chk21(void)
{
    Chkstk1(0);
}

LONG far Ord48Neg22(void)
{
    return -1L;                             /* 0x1055/0x1058 */
}

void far Ord48Rel23(void far *p, BYTE flag)
{
    Ord24Ins(2, 0xc, p, flag);              /* 0x1082 add sp,0xa
                             * (push flag byte; 2; [bp+6]; [0x4f46];
                              * [0x4f44]) */
}

WORD far Ord48Count24(void)
{
    WORD si, di = 0;
    void far *n;

    for (si = 0; si < *(WORD far *)((char far *)DG_5078 + 4); si++) {
        n = Ord24Node(DG_5078, (LONG)si);   /* 0x10be add sp,8 */
        di += Ord24Find(*(WORD far *)n,
            *(WORD far *)((char far *)n + 2));
                                            /* 0x10da add sp,0xa */
    }
    return di;
}
