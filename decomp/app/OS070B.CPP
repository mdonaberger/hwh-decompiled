/*
 * OS070B.CPP - MAIN16.DLL gid 0x1168 ord 46 @ 0x070b - the self-id
 * stub + relay + ctor-2 (fns 8-10) + THE VTABLE RUN
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord46.bin
 * (3371 B, NE file off 0x71400, MD5 per census6, 213 fixups), base
 * 0x11680000.
 *
 * fn8 [0x070b,0x0723) 24 B - the self-id stub (TWIN =ord26@0x19c1):
 *   xor ax,ax chkstk 0x0717; return ax = 1 (0x071c). NON-EH.
 * fn9 [0x0723,0x0757) 52 B - the vt relay (TWIN =ord28@0x0bb3):
 *   call fn8 0x0735; cwde; push eax; push [arg+0x44] 0x073f;
 *   push [0x4f52]; push [0x4f50] (the DGROUP handle dword); VtRelay44
 *   0x074c lcall ord44:0x2c56 add sp,0xa (the ord50-handle relay into
 *   the world-handle segment - see roll-6 ON2A1C). NON-EH.
 * fn10 [0x0757,0x088c) 309 B - ctor2(this, src, n) (EH cell 0x2c66,
 *   NON-EH body - no state cell; the walk's 0x088c end = the vtable
 *   run boundary):
 *   if !p: p = New86(0x56) 0x0772; if !p -> 0x0879; call fn8 + cwde +
 *   push eax 0x0786-0x078c; Find21(p, 5, 1L) 0x0797 (ord21:0x1884);
 *   vt set ([p+2]=vt 0x088c, [p]=0x894 0x07a1-0x07ab; [p+0x1a]=vt,
 *   [p+0x18]=0x8f0 0x07b3-0x07b9); Concat34(p+0x46, 0L) 0x07c9
 *   (ord34:0x0e42); q = [src+8] (66-form 0x07d3); StrCtor(this+0x44,
 *   &q, DGROUP 0x2c7f, qdword) 0x07f6 lcall ord1:0x2c65 add sp,0x10
 *   (the named-object string ctor; 0x2c7f = the name cell); h = ax;
 *   if h != 2 (0x0800 cmp 2): THROW PATH 0x0806-0x0835:
 *   ErrFill(&err, 0,0,0, 5, ord8:0x1a05, 0) 0x081e lcall
 *   ord54:0x0eeb add sp,4; Throw55(&err, ord8:0x19d1) 0x0831 lcall
 *   ord55:0x18c9 add sp,0x1a; [p+0x44] -> Lookup46 0x0840 (fn18
 *   0x0cb3) -> [bp-0x10]; q2 = r+0xe (0x0853 add dx,0xe);
 *   Xfer34(p+0x46, [q2+8]) 0x0872 (ord34:0x10a6); 0x0879 inc
 *   gInstCount (66-form); return p.
 * RUN [0x088c,0x0948) 188 B fx30 - THE 0x894-CLASS VTABLE (30 slot
 *   words; every `mov word es:[bx+2],0` + `mov word es:[bx+0x1a],0`
 *   fixup in fns 3/4/10 resolves here). Relocation-bearing data; cited
 *   with md5, not named (the roll-6 pointer-table law).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);      /* ord1:0x4106 */
extern void far * far New86(WORD cb);   /* ord1:0x402a */
extern void far * far Find21(void far *lst, LONG key, WORD mode);
                                        /* ord21:0x1884 add sp,0xa */
extern void  far Concat34(void far *buf, LONG src);
                                        /* ord34:0x0e42 add sp,8 */
extern void  far Xfer34(void far *buf, LONG src);
                                        /* ord34:0x10a6 add sp,8 */
extern void  far StrCtor1(void far *dst, void far *name, void far *cell,
                          LONG n);      /* ord1:0x2c65 add sp,0x10 */
extern void  far ErrFill54b(void far *err, LONG a, LONG b, LONG c,
                            WORD d, LONG e, LONG f);
                                        /* ord54:0x0eeb add sp,4 */
extern void  far Throw55(void far *err, LONG id);
                                        /* ord55:0x18c9 add sp,0x1a */
extern void  far VtRelay44(LONG h, void far *item, LONG flag);
                                        /* ord44:0x2c56 add sp,0xa */
extern WORD  far Ord46SelfId2(void);    /* ord46:0x070b local */
extern void far * far Ord46Lookup(WORD key);    /* ord46:0x0cb3 */

#define gInstCount (*(LONG near *)0x10)     /* ss:[0x10] */
#define DG_4f50   (*(WORD near *)0x4f50)    /* world-handle dword lo */
#define DG_4f52   (*(WORD near *)0x4f52)    /* world-handle dword hi */

WORD far Ord46SelfId(void)
{
    return 1;                               /* 0x071c mov ax,1 */
}

void far Ord46Relay9(void far *arg)
{
    Ord46SelfId2();                         /* 0x0735 call 0x70b */
    VtRelay44(((LONG)DG_4f52 << 16) | DG_4f50,
              (void far *)(LONG)*(WORD far *)((char far *)arg + 0x44),
              1L);                          /* 0x074c add sp,0xa */
}

void far * far Ord46Ctor2(void far *p, void far *src, WORD n)
{
    WORD h;                                 /* [bp-4] */
    void far *q;                            /* [bp-0xa] 66-form */
    char err[0xc];                          /* [bp-0xc] */

    if (p == (void far *)0L) {              /* 0x0769 66-form cmp */
        p = New86(0x56);                    /* 0x0772 add sp,2 */
        if (p == (void far *)0L)            /* 0x0780 or ax,dx */
            return p;                       /* 0x0782 0f 84 je 0x879 */
    }
    Find21(p, 5L, 1L);                      /* 0x0797 add sp,0xa */
    /* 0x079e-0x07b9: vt 0x088c + id 0x894; +0x18 0x8f0/+0x1a vt */
    Concat34((char far *)p + 0x46, 0L);     /* 0x07c9 add sp,8 */
    q = *(void far * far *)((char far *)src + 8);   /* 0x07d3 66-form */
    StrCtor1((char far *)p + 0x44, &q, (void far *)0x2c7f,
             (LONG)q);                      /* 0x07f6 add sp,0x10 */
    h = 0;                                  /* 0x07fd shape (ax) */
    if (h != 2) {                           /* 0x0800 cmp 2 */
        ErrFill54b(err, 0L, 0L, 0L, 5, -1L, 0L);
                                            /* 0x081e add sp,4
                             * (ord8:0x1a05 dword cell 0x0810) */
        Throw55(err, (LONG)(WORD)0x19d1);   /* 0x0831 add sp,0x1a
                             * (ord8:0x19d1 literal id 0x082b) */
    }
    {
        void far *r = Ord46Lookup(
            *(WORD far *)((char far *)p + 0x44));   /* 0x0840 */
        r = (char far *)r + 0xe;            /* 0x0853 add dx,0xe */
        Xfer34((char far *)p + 0x46,
               *(LONG far *)((char far *)r + 8));   /* 0x0872 add sp,8 */
    }
    gInstCount += 1L;                       /* 0x0879 66-form inc */
    return p;                               /* 0x087f mov dx:ax */
}

/* ---- RUN [0x088c,0x0948) 188 B fx30: the 0x894-class vtable
 * (relocation-bearing data; cited with md5, not named) ---- */
