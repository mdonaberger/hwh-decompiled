/*
 * LM1814.CPP - MAIN16.DLL gid 0x1120 ord 37 @ 0x1814 - the finder
 * module (fns 42-47: the decomp FindBy95 (THE push-cs hub every
 * accessor rides), the imul palette row, the fn31 forwarder, the
 * apiSlot2c draw-0, the apiSlot2bc staged call, the CHK twin)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord37.bin,
 * base 0x11200000.
 *
 * fn42 [0x1814,0x189b) 135 B - FindBy95(this, key) (decomp
 *   FUN_1120_1814; THE hub - every fn17-41 accessor push-cs near-
 *   calls 0x1814): [bp-6] = 0; if key != 0: loop i to +0x1c count
 *   0x1880-0x188c: item = ListAddRaw24?(this+0x18, i) 0x1856
 *   (seg24:0x0f0e - the add slot reused as the indexed fetch in
 *   this render; byte law cited); if item->[+0x95 dword] == key
 *   0x186c (the 66 cmp): return item 0x1876; return 0.
 * fn43 [0x189b,0x18ea) 79 B - PalSet(this, idx, w): [bp-4] = idx *
 *   -0x3c (6b c0 c4 - the imul law); apiSlot24([bp-4], this+0x42
 *   pair) 0x18c8 add sp,6; Op48_1cd0w(this, w) 0x18da (push cs,
 *   add sp,6); return 1.
 * fn44 [0x18ea,0x190f) 37 B - Fwd31(this, a, w): Fwd50(this, a) 0x1905
 *   (push cs near call 0x131d, add sp,6) - the 43-B forwarder's
 *   wrapper (drop w).
 * fn45 [0x190f,0x194d) 62 B - DrawTag(this, a): [bp-4] = a;
 *   apiSlot2c([bp-4], 0, 0xffff [FX ord12:0x1dab - the far DGROUP
 *   string arg, the SA0781 class], this+0x42 pair) 0x193f add
 *   sp,0xa (the 5-word push block + slot dispatch).
 * fn46 [0x194d,0x1981) 52 B - SlotCall2bc(this, a, b): apiSlot2bc
 *   (a, ord37:0x1dde [FX 0x1969 - THIS segment's own tail fn!],
 *   ord37:0x0000 [FX 0x1966], b, 0, 1) 0x1972 add sp,0xc (the
 *   6-word push block; the self-segment fn-pointer arg = fn56).
 * fn47 [0x1981,0x1996) 21 B - the bare CHK stub twin (DGROUP cell
 *   0x26f0). -w-par law. (TWIN =ord24@0x8ea family x18.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far Fetch24x(void far *arr, LONG idx);
                             /* seg24:0x0f0e (RG0F0E) add sp,8 */
extern void       far Op48_1cd0w(void far *w, WORD a);
                             /* seg48:0x1cd0 add sp,6 */
extern void       far Op50_1388(LONG key, WORD a);
                             /* seg50:0x1388 add sp,6 */

/* the [0x4f0c] APIVTBL slots (the RR0727 law) */
extern void       far apiSlot24(WORD idx, void far *pair);
                             /* es:[bx+0x24] add sp,6 */
extern void       far apiSlot2c(WORD a, void far *str, void far *pair);
                             /* es:[bx+0x2c] add sp,0xa */
extern void       far apiSlot2bc(WORD a, void far *fnptr, void far *tbl,
                                 WORD b, WORD zero, WORD one);
                             /* es:[bx+0x2bc] add sp,0xc */

#define DG_1dab ((void far *)0x1dabL)  /* ds:0x1dab (ord12 string) */

void far * far FindBy95(void far *w, LONG key)
{
    void far *r = (void far *)0L;       /* [bp-6] */
    LONG i = 0;                         /* [bp-a] */
    void far *item;                     /* [bp-0xc/-e] */

    if (key == 0L)                      /* 0x182e */
        return r;                       /* 0x188e */
    while (*(LONG far *)((char far *)w + 0x1c) > i) { /* 0x1880 */
        item = Fetch24x((char far *)w + 0x18, i);    /* 0x1856 */
        if (*(LONG far *)((char far *)item + 0x95) == key) {
                                        /* 0x186c the 66 cmp */
            r = item;                   /* 0x1876 */
            break;                      /* 0x187a */
        }
        i += 1L;                        /* 0x187c */
    }
    return r;                           /* 0x188e dx:ax */
}

WORD far PalSet(void far *w, WORD idx, WORD a)
{
    WORD off = idx * (WORD)-0x3c;       /* 0x18b0 the imul law */

    apiSlot24(off, *(void far * far *)((char far *)w + 0x42));
                                        /* 0x18c8 add sp,6 */
    Op48_1cd0w(w, a);                   /* 0x18da push cs, add sp,6 */
    return 1;                           /* 0x18e0 */
}

void far Fwd31(void far *w, WORD a, WORD b)
{
    Op50_1388(*(LONG far *)((char far *)w + 4), a);
                                        /* 0x1905 push cs, add sp,6 */
    (void)b;
}

void far DrawTag(void far *w, WORD a)
{
    apiSlot2c(a, DG_1dab,
              *(void far * far *)((char far *)w + 0x42));
                                        /* 0x193f add sp,0xa */
}

void far SlotCall2bc(void far *w, WORD a, WORD b)
{
    apiSlot2bc(a, (void far *)0x1ddeL, (void far *)0x0000L, b, 0, 1);
                                        /* 0x1972 add sp,0xc; FX
                                         * ord37:0x1dde + ord37:0x0000
                                         * (the self-segment fn ptr) */
}

void far ChkStub47(void)
{
    /* fn47: the bare CHK stub (DGROUP 0x26f0), -w-par law */
}
