/*
 * IA0039.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x0039 - the DynArray
 * core ops (fns 1-5)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin
 * (7496 B, NE file off 0x4f400, MD5 70c9bfd28c5d425107145d9e2e3cddb5,
 * 356 fixups), base 0x11000000.
 *
 * fn01 [0x0039,0x0092) 89 B - DARelease(this, flag): si=flag;
 *   gInstCount dec 0x004e; null skip (74 32); vt reset {0x1968,
 *   sel(seg32:0x1960 pair - the ord-32 vt table's 0x1968 cell)}
 *   0x005b..0x0068; Op(seg5:0x7e8)(this, 0) 0x0069..0x0076 (add
 *   sp,6); test si,1 -> FarFree seg1:0x3f8a 0x007f..0x08a. NON-EH.
 * fn02 [0x0092,0x00dd) 75 B - DAFindNot(this, key) -> WORD: r =
 *   Find(seg5:0xb5b)(this, key LONG) 0x00ac..0x00bd; the 66-PACK
 *   return idiom (shl eax,0x10; shrd eax,edx,0x10 0x00bd..0x00c6 -
 *   the dword-pack class); eax == -1 -> 0 else 1 (0x00c9..0x00d4).
 *   NON-EH.
 * fn03 [0x00dd,0x0106) 41 B - DAOp3(this, a, b): push 4 words ->
 *   lcall seg5:0xb5b (add sp,8) 0x00ee..0x00ff. NON-EH. TWIN
 *   ord28@0x00dd == ord38 family (the masked-level 41-B law).
 * fn04 [0x0106,0x01b6) 176 B - DAClear(this): CHK(0x26); EH ON
 *   (cell [bp-0x18], states 6/0xe; the ax=seg33/bx=0x23 pair +
 *   lcall seg55:0 0x0118..0x0122); loop i < this->+4 (0f 87 91 ja):
 *   ent = this->+8[i<<2] dword 0x012d..0x0148; null skip (74 3a);
 *   PushFree(seg55:0x30b)(ent, 0) 0x0150..0x015d (add sp,6);
 *   gInstCount += (WORD)ax 0x0160..0x0164; ladder 0xe: vcall
 *   es:[bx+0] arg 3 (the vt slot-0 release) 0x016f..0x0180 (add
 *   sp,6); ladder 6; tail: this->+4 = 0 0x019c..0x01a7; [0x14] =
 *   [bp-0x24]. TWIN ord28@0x0106 == ord38@0x00ad.
 * fn05 [0x01b6,0x028e) 216 B - DAAssign(this, src): CHK(4); this ==
 *   src skip (0f 84 ab 00 je 0x280 - the 386-branch row); src->+0xc
 *   > this->+0xc (jbe 0x228): grow: this->+0xc = src->+0xc; Free
 *   (seg1:0x3f8a)(this->+8) 0x01fa..0x0207; HAlloc(seg1:0x4080)
 *   (count*4) 0x020a..0x021a -> this->+8; copy loop i < src->+4:
 *   this->+8[i<<2] = src->+8[i<<2] 0x0242..0x026e; return this.
 *   TWIN ord28@0x01b6 == ord38@0x015d. EH band.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far FarFree(void far *p);
                             /* seg1:0x3f8a */
extern void far * far HAlloc1(WORD cb);
                             /* seg1:0x4080 */
extern LONG far DAOp5(void far *lst, void far *key);
                             /* seg5:0x0b5b */
extern void       far DAOps5(void far *lst, void far *key);
                             /* seg5:0x07e8 */
extern WORD far PushFree55(void far *p, WORD flag);
                             /* seg55:0x030b (add sp,6) */

#define gInstCount (*(LONG near *)0x10)
#define DA_VT      ((void far *)0x1968L)  /* = seg32:0x1968 (SELF pair) */

void far DARelease(void far *p, WORD flag)
{
    register WORD f = flag;

    gInstCount -= 1;                    /* 0x004e */
    if (p == (void far *)0L)            /* 0x0054 */
        return;
    *(void far * far *)p = DA_VT;       /* 0x005b */
    DAOps5(p, (void far *)0L);          /* 0x0069 */
    if (f & 1)                          /* 0x0079 */
        FarFree(p);                     /* 0x007f */
}

WORD far DAFindNot(void far *lst, void far *key)
{
    LONG r;                             /* [bp-6] */

    r = DAOp5(lst, key);                /* 0x00ac */
    if (r == -1L)                       /* 0x00c9 */
        return 0;
    return 1;
}

void far DAOp3(void far *lst, void far *a, void far *b)
{
    DAOp5(lst, a);                      /* 0x00ee (b ignored: the 4-word
                                           push form) */
    (void)b;
}

void far DAClear(void far *lst)
{
    LONG i;                             /* [bp-0x28] */
    void far *ent;                      /* [bp-6] */
    LONG tally;                         /* [bp-0x18] */

    for (i = 0; i < *(LONG far *)((char far *)lst + 4); i++) {
        ent = *(void far * far *)
            ((char far *)*(void far * far *)((char far *)lst + 8)
             + ((WORD)i << 2));         /* 0x012d */
        if (ent == (void far *)0L)      /* 0x0149 */
            continue;
        gInstCount += (LONG)(WORD)PushFree55(ent, 0);   /* 0x0150 */
        ((void(far *)(WORD))
            *(void far * far *)*(void far * far *)ent)(3);
    }
    *(LONG far *)((char far *)lst + 4) = 0;       /* 0x019c */
}

void far * far DAAssign(void far *dst, void far *src)
{
    register WORD si;
    LONG i;                             /* [bp-6] */

    if (dst == src)                     /* 0x01cd (0f 84) */
        return dst;
    if (*(LONG far *)((char far *)src + 0xc)
        > *(LONG far *)((char far *)dst + 0xc)) {     /* 0x01e5 */
        *(LONG far *)((char far *)dst + 0xc) =
            *(LONG far *)((char far *)src + 0xc);     /* 0x01e7 */
        FarFree(*(void far * far *)((char far *)dst + 8));
        *(void far * far *)((char far *)dst + 8) =
            HAlloc1((WORD)(*(LONG far *)((char far *)dst + 0xc) << 2));
    }
    *(LONG far *)((char far *)dst + 4) =
        *(LONG far *)((char far *)src + 4);           /* 0x0228 */
    for (i = 0; i < *(LONG far *)((char far *)dst + 4); i++) {
        *(void far * far *)
            ((char far *)*(void far * far *)((char far *)dst + 8)
             + ((WORD)i << 2)) =
        *(void far * far *)
            ((char far *)*(void far * far *)((char far *)src + 8)
             + ((WORD)i << 2));         /* 0x0242 */
    }
    return dst;
}
