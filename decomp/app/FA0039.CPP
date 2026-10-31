/*
 * FA0039.CPP - MAIN16.DLL gid 0x10d8 ord 28 @ 0x0039 - the sprite
 * list family part 1 (fns 1-7); fn00 = the bare CHK stub @ 0x0000
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord28.bin
 * (5060 B, NE file off 0x44800, MD5 be7496098f1ee49338f6a8b330d44a0c,
 * 309 fixups), base 0x10d80000.
 *
 * fn00 [0x0000,0x0015) 21 B = the CHK stub twin (ord38@0x0000
 *   byte-equal; -w-par law). Data run [0x0015,0x0039) 36 B =
 *   ord38@0x0015 byte-equal (the F-class 36-B EH block, 1 fixup).
 * fn01 [0x0039,0x0092)  89 B - SpriteListDtor(this, flag) (decomp
 *   FUN_10d8_0039): si=flag; gInstCount dec 0x004e; vt reset +2 =
 *   seg(fix seg0x1b@0x1e1f), = 0x1e27 literal 0x005b..0x0068 (the
 *   vt LIVES in the seg-27 band at 0x1e1f - the list class's vt);
 *   ListDtor(this, 0) lcall seg5:0x7e8 (FUN_1020_07e8) 0x0069..
 *   0x0076 (add sp,6); test si,1 -> FarFree 0x007f..0x008a.
 * fn02 [0x0092,0x00dd)  75 B - ListHas(this, item LONG) -> BYTE
 *   (== ord38@0x39 byte-equal, the DynArrayHasB render): local =
 *   [bp+a]; ListFind(this, local) lcall seg5:0xb5b (FUN_1020_0b5b)
 *   NO add-sp (callee pops 8); THE 66-FORM PACK: shl eax,0x10;
 *   shrd eax,edx,0x10 (66 c1 e0 10 / 66 0f ac d0 10) 0x00bd..0x00c6;
 *   cmp eax,-1 je fail 0x00c9; return 1/0. FLAG (66-form class).
 * fn03 [0x00dd,0x0106)  41 B - ListPoke(this, item LONG): forward
 *   lcall seg5:0xb5b, add sp,8 (the twin of ord38@0x84 - 10 sites).
 * fn04 [0x0106,0x01b6) 176 B - ListDrain(this) (== ord38@0xad):
 *   CHK(0x26); EH ON (bx=0x23 registration, the tag-0x2023 trio
 *   render's first register); loop over es:[bx+8] dwords: ObjDrop
 *   seg55:0x30b + tally += + vcall es:[bx] 0x0150..0x0183; count
 *   = 0 0x019f. (The WA0039 fn03 render with THIS segment's own
 *   EH table.)
 * fn05 [0x01b6,0x028e) 216 B - ListAssign(this, src LONG) (==
 *   ord38@0x15d/0xbe9): CHK(4); si saved; self != src (0f 84 ab
 *   00 at 0x01d1); the +0xc capacity grow (cmp/jbe; FarFree old;
 *   FarAllocW(cap*4) 0x01f7..0x021a); count copy + the dword loop
 *   (shl ax,2 / shl si,2 word-index forms) 0x0228..0x027e.
 * fn06 [0x028e,0x02b5)  39 B - ListApp1(this, item LONG): forward
 *   lcall seg5:0xaa1 (FUN_1020_0aa1), add sp,8 (twin ord38@0x28e).
 * fn07 [0x02b5,0x02e2)  45 B - ListApp2(this, a LONG, b LONG):
 *   forward lcall seg5:0x9c9 (FUN_1020_09c9), add sp,0xc (twin
 *   ord38@0x2b5).
 *
 * RUN LAW: fn01 is THIS segment's own variant of the ord38 run
 * head (89 B vs ord38's 75 B fn01 - the dtor slot the A-TU did
 * not emit, byte-DISTINCT from every ord38 fn; the census flags
 * it NEW). fns 2-7 == ord38's fns byte-equal at the masked level.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far ListDtor(void far *lst, WORD flag);
                             /* seg5:0x07e8 (FUN_1020_07e8) */
extern LONG       far ListFind(void far *lst, LONG item);
                             /* seg5:0x0b5b (FUN_1020_0b5b); callee
                              * pops 8 (the fn02 no-add-sp site) */
extern WORD       far ListApp1x(void far *lst, LONG item);
                             /* seg5:0x0aa1 (FUN_1020_0aa1) */
extern void       far ListApp2x(void far *lst, WORD a, WORD b,
                                LONG c);
                             /* seg5:0x09c9 (FUN_1020_09c9); fn07's true
                              * callee: pushes 66 ff 76 0e (dword c,
                              * deepest), [bp+0xc], [bp+0xa], [bp+8],
                              * [bp+6] = add sp,0xc - the R1 draft
                              * recursed into ITSELF here */
extern void far * far FarAllocW(WORD cb);  /* FUN_1000_4080 */
extern void       far FarFree(void far *p);/* FUN_1000_3f8a */
extern WORD       far ObjDrop(void far *p, WORD flag);
                             /* seg55:0x030b; the result movzx'd into
                              * the tally (0x0160) */

#define gInstCount (*(LONG near *)0x10)

void far SpriteListDtor(void far *lst, WORD flag)
{
    register WORD f = flag;             /* si 0x004b */
    gInstCount -= 1;                    /* 0x004e */
    if (lst == (void far *)0L)          /* 0x0054 je 0x8d */
        return;
    *(WORD far *)((char far *)lst + 2) = 0;     /* 0x005b */
    *(WORD far *)((char far *)lst) = 0x1e27;    /* vt seg27:0x1e1f */
    ListDtor(lst, 0);                   /* 0x0069 */
    if (f & 1)
        FarFree(lst);                   /* 0x007f */
}

BYTE far ListHas(void far *lst, LONG item)
{
    LONG local = item;                  /* [bp-6] */
    LONG r;

    r = ListFind(lst, local);           /* 0x00b8, no add sp */
    if (r == -1L)                       /* 0x00c9 (the 66-form pack) */
        return 0;
    return 1;
}

void far ListPoke(void far *lst, LONG item)
{
    ListFind(lst, item);                /* 0x00fa, add sp,8 */
}

/* the vtable-object class for the freed-item dtor vcalls (slot 0,
 * the es:[bx] form at 0x017d) */
class RecVt {
public:
    virtual void far v00(WORD flag);
};

void far ListDrain(void far *lst)
{
    LONG i;                             /* [bp-0x28] */
    void far *item;                     /* [bp-6]: the loaded slot pair */
    LONG  tally;                        /* the ss:[0x10] adds ride here */

    /* top-tested: the target emits i=0 then `jmp guard` (0x012b) with
     * the body below - the classic BCC for-loop shape */
    for (i = 0; i < *(LONG far *)((char far *)lst + 4); i++) {
                             /* guard 0x018e: eax = lst->[4]; cmp; ja */
        item = *(void far * far *)
               ((char far *)*(void far * far *)((char far *)lst + 8)
                + (WORD)(i * 4));       /* 0x012d shl ax,2 -> [bp-6] */
        if (item != (void far *)0L) {   /* 66 83 7e fa 00 */
            tally += (LONG)(unsigned)ObjDrop(item, 0);
                             /* 0x0150; add sp,6; movzx; add [0x10] */
            ((RecVt far *)item)->v00(3);    /* 0x0177 the es:[bx]
                                             * vcall; add sp,6 */
        }
    }
    *(LONG far *)((char far *)lst + 4) = 0;   /* 0x019f (66 c7) */
}

void far ListAssign(void far *dst, LONG src)
{
    void far *s = *(void far * far *)&src;
    LONG i;
    WORD cap;

    if (dst == s)                       /* 0x01cd je 0x280 */
        return;
    if (*(LONG far *)((char far *)s + 0xc) >
        *(LONG far *)((char far *)dst + 0xc)) {       /* 0x01e5 */
        cap = (WORD)*(LONG far *)((char far *)s + 0xc);
        *(LONG far *)((char far *)dst + 0xc) =
            *(LONG far *)((char far *)s + 0xc);
        FarFree(*(void far * far *)((char far *)dst + 8));
        *(void far * far *)((char far *)dst + 8) =
            FarAllocW(cap * 4);         /* shl ax,2 0x0211 */
    }
    *(LONG far *)((char far *)dst + 4) =
        *(LONG far *)((char far *)s + 4);             /* 0x0228 */
    for (i = 0; i < *(LONG far *)((char far *)dst + 4); i++) {
        *(void far * far *)
            ((char far *)*(void far * far *)((char far *)dst + 8)
             + (WORD)(i * 4)) =
        *(void far * far *)
            ((char far *)*(void far * far *)((char far *)s + 8)
             + (WORD)(i * 4));          /* 0x0242..0x0272 */
    }
}

WORD far ListApp1(void far *lst, LONG item)
{
    return ListApp1x(lst, item);        /* 0x02a9 forwarder */
}

void far ListApp2(void far *lst, WORD a, WORD b, LONG c)
{
    ListApp2x(lst, a, b, c);            /* 0x02d6 forwarder (add
                                         * sp,0xc) - the R1 draft
                                         * recursed into ITSELF */
}
