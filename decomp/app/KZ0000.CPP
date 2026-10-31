/*
 * KZ0000.CPP - MAIN16.DLL gid 0x1118 ord 36 @ 0x0000 - the list-core
 * module (fns 0-7; CHK twin + dtor + has + fwd + free-all + assign +
 * add-raw + 5-word fwd) - EH cell 0x23f8 (the ord-35 TU's cell; this
 * segment's list core IS the ord-35 TU's sibling placement)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord36.bin
 * (2000 B, NE file off 0x57800, MD5 42458f54fa6020ca060c585ffab0ad75,
 * 89 fixups), base 0x11180000.
 *
 * fn0 [0x0000,0x0015) 21 B - the bare CHK stub twin (DGROUP cell
 *   0x23f8 - this TU's EH base; lcall seg1:0x4106). -w-par law.
 * fn1 [0x0015,0x006e) 89 B - ListDtor(this, flag): dec gInstCount
 *   ss:[0x10] (66 36 ff 0e 1000); if this: tag 0x21ea raw at +0, vt
 *   offset FX ord35:0x21e2 at +2 (the efbecc9e 12-B vt cell's ord-35
 *   placement); ListOp7e8(0, this) 0x004e add sp,6; if flag&1:
 *   FarFree(this) 0x0062 add sp,4. NON-EH bytes (no ladder).
 * fn2 [0x006e,0x00b9) 75 B - ListHas(this, key LONG) (twin
 *   ord28@0x92/ord33@0x92/ord38@0x39/ord38@0xac5): Find5(lst, key)
 *   0x0095 add sp,8; the 66 shl/shrd eax pack 0x0099-0x009d; != -1.
 * fn3 [0x00b9,0x00e2) 41 B - fwd Find5(lst, key) 0x00d7 add sp,8
 *   (twin ord28@0xdd family - the 41-B accessor law).
 * fn4 [0x00e2,0x0141) 95 B - FreeAll(this) (twin ord24@0xe62): loop
 *   items[i] (les bx,es:[bx+8]; shl ax,2), FarFree(item) 0x0115 add
 *   sp,4; count = 0 at end.
 * fn5 [0x0141,0x0219) 216 B - ListAssign(dst, src) (twin
 *   ord28@0x1b6/ord33@0x1b6/ord38@0x15d/ord38@0xbe9): if src == dst
 *   skip (66 cmp, the 0f84ab00 je FLAG row 0x015c); grow dst->count
 *   via FarFree(old block) 0x018e + FarRealloc(new) 0x01a1 (seg1:
 *   0x4080, the 2-word form); copy items word-pairs; dst->count =
 *   src->count; returns dst in dx:ax.
 * fn6 [0x0219,0x024c) 51 B - ListAddRaw(this, item LONG) (twin
 *   ord28@0x505/ord38@0xd41 = DynArrayAddB): push dword item; fwd
 *   lcall seg24:0x0f0e 0x023e (RG0F0E - the ord-24 band's add slot),
 *   add sp,8.
 * fn7 [0x024c,0x0279) 45 B - fwd ListOp9c9(this, a, b LONG, c LONG)
 *   0x026e add sp,0xc (twin ord28@0x2b5 family - the 5-word form).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern LONG       far Find5(void far *lst, LONG key);
                             /* seg5:0x0b5b */
extern void       far ListOp7e8(void far *a, void far *lst);
                             /* seg5:0x07e8 (0, this) add sp,6 */
extern void       far ListOp9c9(void far *lst, LONG a, LONG b, LONG c);
                             /* seg5:0x09c9 add sp,0xc */
extern void       far ListAddRaw24(void far *lst, LONG item);
                             /* seg24:0x0f0e (RG0F0E) add sp,8 */
extern void       far FarFree(void far *p);
                             /* seg1:0x3f8a */
extern void far * far FarRealloc(WORD cb);
                             /* seg1:0x4080 (the 2-word form) */

#define gInstCount (*(LONG near *)0x10)   /* ss:[0x10] - the DGROUP
                                           * instance-count cell */

void far ListStub0(void)
{
    /* fn0: the bare CHK stub (DGROUP 0x23f8), -w-par law */
}

void far ListDtor36(void far *lst, WORD flag)
{
    WORD keep = flag;                   /* si */

    gInstCount -= 1L;                   /* 0x002a dec ss:[0x10] */
    if (lst != (void far *)0L) {        /* 0x0030 */
        *(WORD far *)((char far *)lst) = 0x21ea;        /* 0x0040 tag */
        *(WORD far *)((char far *)lst + 2) =
            (WORD)0x21e2;               /* 0x003a FX ord35:0x21e2 - the
                                         * vt offset (loader-fixed) */
        ListOp7e8((void far *)0L, lst); /* 0x004e add sp,6 */
    }
    if (keep & 1)                       /* 0x0055 test si,1 */
        FarFree(lst);                   /* 0x0062 add sp,4 */
}

WORD far ListHas36(void far *lst, LONG key)
{
    if (Find5(lst, key) != -1L)         /* 0x0095, 66-pack 0x0099 */
        return 1;                       /* 0x00ab */
    return 0;                           /* 0x00b0 */
}

void far ListFwd3(void far *lst, LONG key)
{
    Find5(lst, key);                    /* 0x00d7 add sp,8 */
}

void far FreeAll36(void far *lst)
{
    LONG i = 0;                         /* [bp-6] */

    while (*(LONG far *)((char far *)lst + 4) > i) {   /* 0x0120 */
        void far *item = *(void far * far *)
            ((char far *)(*(void far * far *)((char far *)lst + 8))
                + (WORD)(i * 4));       /* 0x00fe-0x0111 */
        FarFree(item);                  /* 0x0115 add sp,4 */
        i += 1L;                        /* 0x011c */
    }
    *(LONG far *)((char far *)lst + 4) = 0L;           /* 0x0131 */
}

void far * far ListAssign36(void far *dst, void far *src)
{
    LONG i;                             /* [bp-6] */

    if ((char far *)src == (char far *)dst)          /* 0x015c FLAG */
        return src;                     /* 0x020b (dx:ax = src) */
    if (*(LONG far *)((char far *)src + 0xc) >
        *(LONG far *)((char far *)dst + 0xc)) {      /* 0x0170 jbe */
        *(LONG far *)((char far *)dst + 0xc) =
            *(LONG far *)((char far *)src + 0xc);    /* 0x017d */
        FarFree(*(void far * far *)((char far *)dst + 8));
                                        /* 0x018e add sp,4 */
        *(void far * far *)((char far *)dst + 8) =
            FarRealloc((WORD)(*(WORD far *)((char far *)dst + 0xc) * 4));
                                        /* 0x01a1 add sp,2 */
    }
    *(LONG far *)((char far *)dst + 4) =
        *(LONG far *)((char far *)src + 4);          /* 0x01be */
    for (i = 0L; *(LONG far *)((char far *)dst + 4) > i; i += 1L) {
                                        /* 0x01fd */
        WORD far *from = (WORD far *)
            ((char far *)(*(void far * far *)((char far *)src + 8))
                + (WORD)(i * 2));       /* 0x01e4 */
        WORD far *to = (WORD far *)
            ((char far *)(*(void far * far *)((char far *)dst + 8))
                + (WORD)(i * 2));       /* 0x01ec */
        *to = *from;                    /* 0x01f2 */
    }
    return dst;                         /* 0x020b dx:ax */
}

void far ListAddRaw36(void far *lst, LONG item)
{
    ListAddRaw24(lst, item);            /* 0x023e add sp,8 */
}

void far ListOp9c9w(void far *lst, LONG a, LONG b, LONG c)
{
    ListOp9c9(lst, a, b, c);            /* 0x026e add sp,0xc */
}
