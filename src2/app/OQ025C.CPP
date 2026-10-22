/*
 * OQ025C.CPP - MAIN16.DLL gid 0x1168 ord 46 @ 0x025c - the 0x56-class
 * ctor + dtor + assign (fns 3-5) - EH cell DGROUP 0x2c66 (trio 1 TU)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord46.bin
 * (3371 B, NE file off 0x71400, MD5 per census6, 213 fixups), base
 * 0x11680000.
 *
 * BYTE-IDENTITY: fns 0-2 are the Z-trio twin ([0x0048,0x00de) head +
 * [0x011a,0x019d) + [0x01d9,0x025c), 33-placement family; EH cell
 * DGROUP 0x2c66, registration args ax = ord46:0x0000,
 * bx = ord46:0x002a / 0x0104 / 0x01c3) - rendered by reference to the
 * PROVEN GA0048/ZX0048 trio render. Trio states 6/0xe/0x16, the
 * ord34 string trio (0x0fa8/0x1486/0x0e42/0x0f3c), and the
 * [bp-0x16] += 4 (66-form [bp-0x14] adc) tail are trio-verbatim.
 * RUN [0x0000,0x0048) 72 B TRIO-MODULE-BLK (=ord31 head);
 * BLK60 x2 [0x00de,0x011a) / [0x019d,0x01d9) 341d1577.
 *
 * OBJECT LAW (the 0x56 class): [obj+0x00] = 0x894 (class id),
 * [obj+0x02] = ord46:0x088c (vtable; the 188-B pointer-table run
 * [0x088c,0x0948) 30 fx = THE VTABLE); embedded pair [obj+0x18] =
 * 0x8f0 id / [obj+0x1a] = ord46:0x088c vt; [obj+0x44] = payload word;
 * [obj+0x46] = embedded string buffer (the trio assign target).
 *
 * fn3 [0x025c,0x0334) 216 B (decomp FUN_1168_025c) - ctor(this, dtor?):
 *   if !p: p = New86(0x56) 0x0277; if still 0 -> 0x0321 (return p).
 *   0x028c call fn8 (0x70b, returns 1); cwde; push eax; Find21(p, 5,
 *   1L) 0x029c add sp,0xa (ord21:0x1884); vt set ([p+2]=vt 0x088c,
 *   [p]=0x894 0x02a7-0x02b1; [p+0x1a]=vt, [p+0x18]=0x8f0 0x02b5-0x2bf);
 *   Concat34(p+0x46, 0L) 0x02ce (ord34:0x0e42, push 0 imm32 66-form);
 *   [p+0x44] = arg (0x02dc); Lookup46([p+0x44]) 0x02e8 (fn18, this
 *   segment 0x0cb3) -> [bp-6]; q = [bp-6]+0xe (0x02fb add dx,0xe);
 *   Xfer34(p+0x46, [q+8]) 0x031a (ord34:0x10a6, q pair pushed +8/+0xa);
 *   0x0321 inc gInstCount (66-form ss:[0x10]); return dx:ax = p.
 * fn4 [0x0334,0x03b0) 124 B - dtor(this, flags): push si; si = flags
 *   (0x0346); dec gInstCount (0x0349 66-form); if !p -> 0x03ab pop si;
 *   vt reset ([p+2]=vt, [p]=0x894; [p+0x1a]=vt, [p+0x18]=0x8f0
 *   0x0359-0x372); Cmp34(p+0x46, 2) 0x037f (ord34:0x0f3c add sp,6);
 *   Rel21(p, 0L) 0x0390 (ord21:0x18fa add sp,6); if flags&1:
 *   Delete1(p) 0x03a4 (ord1:0x3f8a add sp,4).
 * fn5 [0x03d4,0x0480) 172 B - assign(dst, src: LONG): EH cell 0x2c66
 *   (frame 0x26, reg args ax = ord46:0x0000, bx = ord46:0x03be); if
 *   !src: r = New86(0x56) 0x03fa; if r: Ctor(this = r via call 0x25c
 *   0x041f add sp,6 with [dst+0x44] as dtor arg; gInstCount -= 0x11
 *   0x0425 66-form; state 0xe->6); else r = src (0x0441 66-form mov);
 *   Add21(dst, r) 0x0456 (ord21:0x1962 add sp,8); [r+0x44] =
 *   [dst+0x44] (0x045d-0x46a); return dx:ax = r; bx = [bp-0x24] ->
 *   ss:[0x14] (the EH cell restore 0x0474).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);      /* ord1:0x4106 */
extern void far * far New86(WORD cb);   /* ord1:0x402a (cb in ax) */
extern void  far Delete1(void far *p);  /* ord1:0x3f8a add sp,4 */
extern void  far TrioReg55(void);       /* ord55:0x0000 */
extern void far * far Find21(void far *lst, LONG key, WORD mode);
                                        /* ord21:0x1884 add sp,0xa */
extern void  far Rel21(void far *lst, LONG key);
                                        /* ord21:0x18fa add sp,6 */
extern void  far Add21(void far *lst, void far *item);
                                        /* ord21:0x1962 add sp,8 */
extern void  far Concat34(void far *buf, LONG src);
                                        /* ord34:0x0e42 add sp,8 */
extern void  far Cmp34(void far *buf, WORD mode);
                                        /* ord34:0x0f3c add sp,6 */
extern void  far Xfer34(void far *buf, LONG src);
                                        /* ord34:0x10a6 add sp,8 */
extern WORD  far Ord46SelfId(void);     /* ord46:0x070b (returns 1) */
extern void far * far Ord46Lookup(WORD key);    /* ord46:0x0cb3 */

#define gInstCount (*(LONG near *)0x10)     /* ss:[0x10] */
#define DG_4f44   (*(WORD near *)0x4f44)    /* list head lo */
#define DG_4f46   (*(WORD near *)0x4f46)    /* list head hi */

/* ---- fns 0-2: the Z-trio twin (see header) ---- */

void far * far Ord46Ctor(void far *p, WORD dtor_arg)
{
    if (p == (void far *)0L) {              /* 0x026e 66-form cmp */
        p = New86(0x56);                    /* 0x0277 add sp,2 */
        if (p == (void far *)0L)            /* 0x0285 or ax,dx */
            return p;                       /* 0x0287 0f 84 je 0x321 */
    }
    Find21(p, 5L, (WORD)Ord46SelfId());     /* 0x029c add sp,0xa
                             * 0x028c call fn8 (cwde push eax 0x0290) */
    /* 0x02a4-0x02bf: [p+2]=vt 0x088c; [p]=0x894; [p+0x1a]=vt;
     * [p+0x18]=0x8f0 */
    Concat34((char far *)p + 0x46, 0L);     /* 0x02ce add sp,8 */
    *(WORD far *)((char far *)p + 0x44) = dtor_arg;   /* 0x02dc */
    {
        void far *q = Ord46Lookup(dtor_arg);    /* 0x02e8 call fn18 */
        q = (char far *)q + 0xe;            /* 0x02fb add dx,0xe */
        Xfer34((char far *)p + 0x46,
               *(LONG far *)((char far *)q + 8));   /* 0x031a add sp,8 */
    }
    gInstCount += 1L;                       /* 0x0321 66-form inc */
    return p;                               /* 0x0327 mov dx:ax */
}

void far Ord46Dtor(void far *p, WORD flags)
{
    WORD si = flags;                        /* 0x0346 */
    gInstCount -= 1L;                       /* 0x0349 66-form dec */
    if (p == (void far *)0L)                /* 0x034f 66-form cmp */
        return;                             /* 0x0354 je 0x3ab */
    /* 0x0356-0x0372: vt reset ([p+2]=0x088c, [p]=0x894;
     * [p+0x1a]=0x088c, [p+0x18]=0x8f0) */
    Cmp34((char far *)p + 0x46, 2);         /* 0x037f add sp,6 */
    Rel21(p, 0L);                           /* 0x0390 add sp,6 */
    if (si & 1)                             /* 0x0397 test si,1 */
        Delete1(p);                         /* 0x03a4 add sp,4 */
}

void far * far Ord46Assign(void far *dst, LONG src)
{
    void far *r;

    TrioReg55();                            /* 0x03ec ord55:0x0000 */
    if (src == 0L) {                        /* 0x03f1 66-form cmp */
        r = New86(0x56);                    /* 0x03fa add sp,2 */
        if (r != (void far *)0L) {          /* 0x0408 or ax,dx */
            Ord46Ctor(r,
                *(WORD far *)((char far *)dst + 0x44));
                                        /* 0x041f call 0x25c add sp,6 */
            gInstCount -= 0x11L;        /* 0x0425 66-form sub */
        }
    } else {
        r = (void far *)src;                /* 0x0441 66-form mov */
    }
    Add21(dst, r);                          /* 0x0456 add sp,8 */
    *(WORD far *)((char far *)r + 0x44) =
        *(WORD far *)((char far *)dst + 0x44);      /* 0x045d-0x046a */
    return r;                               /* 0x046b mov dx:ax */
}
