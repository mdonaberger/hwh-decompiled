/*
 * DX025C.CPP - MAIN16.DLL gid 0x10c8 ord 26 @ 0x025c - the
 * DynRefArray<Thing> family: ctor / dtor / field-op (fns 3-5)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord26.bin
 * (8191 B, MD5 7242b0ab9ae193dfa5e61911fa7ec514), base 0x10c80000.
 *
 * fn03 [0x025c,0x0349) 237 B - ThingRefNew(tag LONG, a, b):
 *   CHK(8) 0x0266 (ax=8; F_CHKSTK seg1:0x4106, NON-EH); null this ->
 *   FarAlloc(0x36) 0x0275 (FUN_1000_402a), store back, `or ax,dx`
 *   0x0285, je 0x336 tail (0f 84 ab 00 at 0x0287 - the 386-branch
 *   evidence in this segment); DynListCtor(this, w1, -1, 2, 1)
 *   lcall seg7:0x25c 6 words 0x028b..0x029f; vt pair write:
 *   es:[bx+2]=seg(self, fixup seg0x1a@0x10c0) 0x02a5, es:[bx]=0x10c8
 *   literal 0x02ab (vt @ own [0x0fd3,0x1124) run); DynListCtor
 *   members at +0x16 and +0x26 (lcall seg34:0x0e42 8 words each,
 *   0x02b0..0x02d7); counts 0xe -> +6, 0xd -> +8 0x02da..0x02ea;
 *   dword copies [bp+c] -> [bp-6], [bp+10] -> [bp-a], two-word
 *   payload pushes from each + EntryAdopt(dst=+0x16 / +0x26)
 *   lcall seg34:0x10a6 0x02f4..0x0333; gInstCount (ss:[0x10]) inc
 *   dword 0x0336; return dx:ax = this.
 * fn04 [0x0349,0x03ca) 129 B - ThingRefFree(this, flag): si=flag;
 *   gInstCount dec dword 0x035e; vt reset (+2=seg@0x10c0, =0x10c8);
 *   DynListDtor(+0x26, 2) then (+0x16, 2) lcall seg34:0x0f3c
 *   0x0379..0x039e; DynListDtor(this, 0) lcall seg7:0x303 0x03a1..;
 *   test si,1 -> FarFree(this) (FUN_1000_3f8a) 0x03b7..0x03c2.
 * fn05 [0x03ca,0x0416)  76 B - ThingRefOp(this, op LONG) -> WORD:
 *   DynListOp(this+0x16, this, 4) then (+0x26, this, 5) lcall
 *   seg7:0x4db 10-byte forms 0x03db..0x040c; return ax=1 0x040f.
 *
 * All three NON-EH (no state cell, no registration). The
 * `66 8b/89/3b/83` dword forms throughout (fns 3-5 carry 18 of the
 * segment's 11 0f-prefixed sites' siblings) = the 66-form generation
 * class (proven BCC-emittable; the open ledger row).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far DynListCtor(void far *lst, WORD a, WORD b,
                                  WORD c, WORD d, WORD e);
                             /* seg7:0x025c (FUN_1030_025c) */
extern void       far DynListDtor(void far *lst, WORD flag);
                             /* seg7:0x0303 (FUN_1030_0303) */
extern WORD       far DynListOp(void far *lst, void far *key,
                                WORD op);
                             /* seg7:0x04db (FUN_1030_04db) */
extern void       far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 (Z-trio crosswalk) */
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern void       far EntryAdopt(void far *dst, void far *src);
                             /* seg34:0x10a6 - (src-pair, dst-far)
                              * 4-word call; the Z-trio family's
                              * append cell */
extern void far * far FarAlloc(WORD cb);   /* FUN_1000_402a */
extern void       far FarFree(void far *p);/* FUN_1000_3f8a */

#define gInstCount (*(LONG near *)0x10)

void far * far ThingRefNew(LONG tag, WORD a, WORD b);
void far       far ThingRefFree(void far *p, WORD flag);
WORD           far ThingRefOp(void far *p, LONG op);

void far * far ThingRefNew(LONG tag, WORD a, WORD b)
{
    void far *p;                       /* [bp+6] rebased 0x027f */
    p = (void far *)0L;
    if (p == (void far *)0L) {         /* 0x026e */
        p = FarAlloc(0x36);            /* 0x0275 */
        if (p == (void far *)0L)       /* 0x0285/0x0287 je 0x336 */
            return p;
    }
    DynListCtor(p, a, (WORD)-1, 2, 1, 0);       /* 0x028b..0x029f */
    *(void far * far *)p = (void far *)0x10c8L; /* 0x02a2..0x02ab vt */
    TextListInit((char far *)p + 0x16, (void far *)0L); /* 0x02b0 */
    TextListInit((char far *)p + 0x26, (void far *)0L); /* 0x02c5 */
    *(WORD far *)((char far *)p + 6)  = 0xe;    /* 0x02dd */
    *(WORD far *)((char far *)p + 8)  = 0xd;    /* 0x02e6 */
    EntryAdopt((char far *)p + 0x16, *(void far * far *)&tag);
    EntryAdopt((char far *)p + 0x26, *(void far * far *)&b);
    gInstCount += 1;                            /* 0x0336 */
    return p;
}

void far ThingRefFree(void far *p, WORD flag)
{
    register WORD f = flag;            /* si 0x035b */
    gInstCount -= 1;                   /* 0x035e */
    if (p == (void far *)0L)           /* 0x0364 je 0x3c5 */
        return;
    *(void far * far *)p = (void far *)0x10c8L; /* vt reset */
    DynListDtor((char far *)p + 0x26, 2);       /* 0x0379 */
    DynListDtor((char far *)p + 0x16, 2);       /* 0x038d */
    DynListDtor(p, 0);                          /* 0x03a1 */
    if (f & 1)
        FarFree(p);                             /* 0x03b7 */
}

WORD far ThingRefOp(void far *p, LONG op)
{
    DynListOp((char far *)p + 0x16, p, 4);      /* 0x03db..0x03f2 */
    DynListOp((char far *)p + 0x26, p, 5);      /* 0x03f5..0x040c */
    return 1;                                   /* 0x040f */
}
