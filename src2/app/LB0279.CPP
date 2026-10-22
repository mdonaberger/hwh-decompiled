/*
 * LB0279.CPP - MAIN16.DLL gid 0x1118 ord 36 @ 0x0279 - the object
 * module (fns 8-18: the two NEW ctors FUN_1118_0279/0x02d1 + the
 * accessor twins + fn18 CHK twin) - EH cell 0x23f8 throughout
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord36.bin,
 * base 0x11180000.
 *
 * fn8 [0x0279,0x032d) 88 B - ObjNew(this in/out) (decomp
 *   FUN_1118_0279, NEW body): if !this: this = FarAlloc(0x10)
 *   0x0294 add sp,2; if !this return 0; ListInit5(this) 0x02ac add
 *   sp,4; tag 0x21ea raw at +0 0x02bc, vt offset FX ord35:0x21e2 at
 *   +2 0x02b6; inc gInstCount ss:[0x10] 0x02c1; return this (dx:ax).
 * fn9 [0x02d1,0x032d) 92 B - ObjNewCopy(this in/out, src LONG)
 *   (NEW body): same alloc; ListCopy5(this, src) 0x0308 add sp,8
 *   (seg5:0x075a); stamp; inc gInstCount; return this.
 * fn10 [0x032d,0x0356) 41 B - fwd ListOp841(lst, a) 0x034b add sp,8
 *   (twin ord28@0xdd family; seg5:0x0841).
 * fn11 [0x0356,0x037f) 41 B - fwd ListOp90e(lst, a) 0x0374 add sp,8
 *   (twin; seg5:0x090e; intra-twin of fn10's shape).
 * fn12 [0x037f,0x03a5) 38 B - ListGet0(lst): push 0; ListFetch5(lst)
 *   0x039a add sp,8 (twin ord28@0x538 family).
 * fn13 [0x03a5,0x03d4) 47 B - ListLast(lst): eax = count-1 (66 8b/
 *   66 48) push; ListFetch5(lst) 0x03c9 add sp,8 (twin
 *   ord28@0x3e8/ord33@0x3ba/ord38@0x40e).
 * fn14 [0x03d4,0x03fd) 41 B - fwd ListOpC72(lst, a) 0x03f2 add sp,8
 *   (twin; seg5:0x0c72).
 * fn15 [0x03fd,0x042a) 45 B - fwd ListOpCd2(lst, a, b) 0x041f add
 *   sp,0xc (twin; seg5:0x0cd2 - the 5-word form).
 * fn16 [0x042a,0x0453) 41 B - fwd ListOpD30(lst, a) 0x0448 add sp,8
 *   (twin; seg5:0x0d30).
 * fn17 [0x0453,0x0488) 53 B - ListHas2(lst, key LONG) (twin
 *   ord28@0x496/ord33@0x468/ord38@0x4bc): local = key (66 8b/89);
 *   Find5(lst, local) 0x047a add sp,8 (value dropped - the
 *   void-returning has).
 * fn18 [0x0488,0x049d) 21 B - the bare CHK stub twin (DGROUP cell
 *   0x23f8). -w-par law.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far ListInit5(void far *lst);
                             /* seg5:0x06cc add sp,4 */
extern void       far ListCopy5(void far *lst, void far *src);
                             /* seg5:0x075a add sp,8 */
extern LONG       far Find5(void far *lst, LONG key);
                             /* seg5:0x0b5b */
extern LONG       far ListFetch5(void far *lst, LONG idx);
                             /* seg5:0x0aa1 add sp,8 */
extern void       far ListOp841(void far *lst, LONG a);
                             /* seg5:0x0841 */
extern void       far ListOp90e(void far *lst, LONG a);
                             /* seg5:0x090e */
extern void       far ListOpC72(void far *lst, LONG a);
                             /* seg5:0x0c72 */
extern void       far ListOpCd2(void far *lst, LONG a, LONG b);
                             /* seg5:0x0cd2 add sp,0xc */
extern void       far ListOpD30(void far *lst, LONG a);
                             /* seg5:0x0d30 */
extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a add sp,2 */

#define gInstCount (*(LONG near *)0x10)   /* ss:[0x10] */

void far * far ObjNew36(void far *obj)
{
    if ((char far *)obj == (char far *)0L) {         /* 0x028a */
        obj = FarAlloc(0x10);           /* 0x0294 add sp,2 */
        if ((char far *)obj == (char far *)0L)
            return (void far *)0L;      /* 0x02a3 */
    }
    ListInit5(obj);                     /* 0x02ac add sp,4 */
    *(WORD far *)((char far *)obj) = 0x21ea;         /* 0x02bc tag */
    *(WORD far *)((char far *)obj + 2) = (WORD)0x21e2;
                                        /* 0x02b6 FX ord35:0x21e2 */
    gInstCount += 1L;                   /* 0x02c1 inc ss:[0x10] */
    return obj;                         /* 0x02c7 dx:ax */
}

void far * far ObjNewCopy36(void far *obj, void far *src)
{
    if ((char far *)obj == (char far *)0L) {         /* 0x02e2 */
        obj = FarAlloc(0x10);           /* 0x02ec add sp,2 */
        if ((char far *)obj == (char far *)0L)
            return (void far *)0L;      /* 0x02fb */
    }
    ListCopy5(obj, src);                /* 0x0308 add sp,8 */
    *(WORD far *)((char far *)obj) = 0x21ea;         /* 0x0318 tag */
    *(WORD far *)((char far *)obj + 2) = (WORD)0x21e2;
                                        /* 0x0316 FX ord35:0x21e2 */
    gInstCount += 1L;                   /* 0x031d */
    return obj;                         /* 0x0323 dx:ax */
}

void far ListOp841w(void far *lst, LONG a)  { ListOp841(lst, a); }
                             /* 0x034b add sp,8 */

void far ListOp90ew(void far *lst, LONG a)  { ListOp90e(lst, a); }
                             /* 0x0374 add sp,8 */

LONG far ListGet0(void far *lst)
{
    return ListFetch5(lst, 0L);         /* 0x039a add sp,8 */
}

LONG far ListLast(void far *lst)
{
    return ListFetch5(lst,
        *(LONG far *)((char far *)lst + 4) - 1L);    /* 0x03c9 */
}

void far ListOpC72w(void far *lst, LONG a)  { ListOpC72(lst, a); }
                             /* 0x03f2 add sp,8 */

void far ListOpCd2w(void far *lst, LONG a, LONG b)
{
    ListOpCd2(lst, a, b);               /* 0x041f add sp,0xc */
}

void far ListOpD30w(void far *lst, LONG a)  { ListOpD30(lst, a); }
                             /* 0x0448 add sp,8 */

void far ListHas2(void far *lst, LONG key)
{
    LONG local = key;                   /* [bp-6] 66 8b/89 */

    Find5(lst, local);                  /* 0x047a add sp,8 */
}

void far ListStub18(void)
{
    /* fn18: the bare CHK stub (DGROUP 0x23f8), -w-par law */
}
