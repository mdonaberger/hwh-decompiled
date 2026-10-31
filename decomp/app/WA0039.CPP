/*
 * WA0039.CPP - MAIN16.DLL gid 0x1128 ord 38 @ 0x0039 - DynArray
 * family, instantiation A (tag 0x2023, EH table DGROUP 0x23) - 17
 * functions, 0x0039..0x04f1
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord38.bin
 * (6947 B, NE file off 0x5b000, shift 9, MD5
 * ff3d367806f36c7f49224855847bdc6c), capstone CS_MODE_16, base
 * 0x11280000.
 *
 * RUN-1/RUN-2 LAW (byte-verified): fn01-fn06 here are IDENTICAL to
 * fn27-fn32 of WB0AC5.CPP (run2) except fn03's EH-registration
 * constant (bx = 0x23 here, 0xaaf there) and fn05's class tag
 * (0x2023 here, 0x09de there). Run2 additionally carries fn33 (51 B,
 * the no-compare Add) between the 39-B and 45-B slots and fn34-fn44
 * repeat fn07-fn17 byte-for-byte WHERE SIZED EQUAL (45/88/92/41/41/
 * 38/47/41/45/41/53 all equal; the 53-B fn44 == fn17 exactly).
 * So run2 = this run + one extra member + different tag/EH-table.
 *
 * All 17: -WD prologue `b8 ffff | 45 55 8b ec | 1e 8e d8`; the
 * zero-locals `33 c0` CHK(0) on all but fn01/fn03/fn04/fn17 (frame
 * 4/0x26/4/4); terminators plain cb. App band except fn03 = EH
 * (registration trio 0x00bf-0x00c9 ax=ffff/bx=0x23, state [bp-0x18],
 * ladder 0xe/6; the same class as ord-24's DR080C).
 *
 * Per-function census (span / B / identity):
 *   01 [0x0039,0x0084)  75 DynArrayHas      (helper dword; != -1L;
 *                        the 66 shl eax,0x10/shrd pack = 66-FORM
 *                        FLAG row, the -3 dword-return idiom)
 *   02 [0x0084,0x00ad)  41 DynArrayFwd4     (4-arg fwd, add sp,8)
 *   03 [0x00ad,0x015d) 176 DynArrayDrain    (EH; dispose loop;
 *                        tally += h(item,0) movzx; item->vt[0](3);
 *                        arr->[4] = 0)
 *   04 [0x015d,0x0235) 216 DynArrayAssign   (cap grow at [0xc];
 *                        free [8]; alloc [0xc]*4; copy; [4]=src[4];
 *                        returns this)
 *   05 [0x0235,0x028e)  89 DynArrayRelease  (tally--; tag 0x2023;
 *                        h(this,0) add sp,6; flag&1 -> free)
 *   06 [0x028e,0x02b5)  39 DynArrayFwd3     (3-arg fwd, add sp,8)
 *   07 [0x02b5,0x02e2)  45 DynArrayFwd5     (5-arg fwd, add sp,0xc)
 *   08 [0x02e2,0x033a)  88 DynArrayEnsure   (if !p: alloc 0x10;
 *                        init(p); tag cells; tally++; return p)
 *   09 [0x033a,0x0396)  92 DynArrayEnsure1  (same + init(p, dword))
 *   10 [0x0396,0x03bf)  41 DynArrayFwd4b
 *   11 [0x03bf,0x03e8)  41 DynArrayFwd4c
 *   12 [0x03e8,0x040e)  38 DynArrayFwd3b    ((this, a, 0L): the
 *                        66 6a 00 dword-0 push 0x03f9 - marshal law)
 *   13 [0x040e,0x043d)  47 DynArrayLast     (fetch(this, count-1);
 *                        the 66 48/66 50 dec/push eax dword forms)
 *   14 [0x043d,0x0466)  41 DynArrayFwd4d
 *   15 [0x0466,0x0493)  45 DynArrayFwd5b
 *   16 [0x0493,0x04bc)  41 DynArrayFwd4e
 *   17 [0x04bc,0x04f1)  53 DynArrayAddRaw   (h(this, item); void;
 *                        frame 4; the run2 twin fn44 is byte-equal)
 * Data runs consumed: [0x0015,0x0039) 36-B EH block (type-desc 8f40,
 * state 6/5/0x15) = fn01's block slot per the ord-25 convention
 * (36-B block precedes its function; attributed fn01); fn03 owns its
 * own registration/state in-body. [0x04f1,0x053a) = 0x00 pad byte +
 * the 72-B trio module block (ZD053A.CPP's head).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);        /* FUN_1000_402a */
extern void far farFree(void far *p);
                             /* the (p) add sp,4 free lcall (masked) */
extern WORD far arrHas(void far *arr, LONG item);
                             /* the (arr, item) add sp,8 dword-return
                              * lcall (masked; fn01 0x005f-0x0064) */
extern void far arrFwd4(void far *arr, WORD a, WORD b, WORD c);
                             /* 4-arg masked fwd, add sp,8 (fn02) */
extern WORD far arrTally(void far *item, WORD zero);
                             /* the (item, 0) add sp,6 word lcall the
                              * drain tallies (fn03 0x00ff-0x0104) */
extern void far arrDispose3(void far *item, WORD three);
                             /* item->vt[0](3) 0x0116-0x0127 */
extern void far arrInit(void far *arr);
                             /* the (arr) add sp,4 init lcall (fn08) */
extern void far arrInit1(void far *arr, LONG item);
                             /* the (arr, item) add sp,8 init lcall
                              * (fn09 0x0366-0x0375) */
extern void far * far arrFetch(void far *arr, LONG idx);
                             /* the masked fetch lcall (fn13 0x0431) */
extern void far arrGrowCap(void far *arr, void far *src);
                             /* the assign-side helper pair fn04
                              * 0x01a9-0x01bc renders as free+alloc */

#define gInstCount (*(LONG near *)0x10)

/* the class tag stamps (raw DS word writes; the es:[] cells) */
#define TAG_A 0x2023              /* run1's literal (fn05 0x0260) */

void far * far DynArrEnsureA(void far *p)        /* fn08 */
{
    /* CHK(0) 0x0298 */
    if (p == (void far *)0L) {                   /* 0x02f3 */
        p = FarAlloc(0x10);                      /* 0x02fa */
        if (p == (void far *)0L)                 /* 0x030a */
            return p;                            /* 0x032a tail */
    }
    arrInit(p);                                  /* 0x030e */
    *(WORD far *)((char far *)p + 2) = 0;        /* 0x031f */
    *(WORD far *)((char far *)p) = TAG_A;        /* 0x0325 */
    gInstCount += 1;                             /* 0x032a */
    return p;                                    /* 0x0330 */
}

void far * far DynArrEnsure1A(void far *p, LONG item)   /* fn09 */
{
    /* CHK(0) 0x0346 */
    if (p == (void far *)0L) {                   /* 0x034b */
        p = FarAlloc(0x10);                      /* 0x0352 */
        if (p == (void far *)0L)                 /* 0x0362 */
            return p;                            /* 0x0386 tail */
    }
    arrInit1(p, item);                           /* 0x0366 */
    *(WORD far *)((char far *)p + 2) = 0;        /* 0x037b */
    *(WORD far *)((char far *)p) = TAG_A;        /* 0x0381 */
    gInstCount += 1;                             /* 0x0386 */
    return p;                                    /* 0x038c */
}

WORD far DynArrHasA(void far *arr, LONG item)    /* fn01 */
{
    LONG r;   /* [bp-6] */
    /* CHK(4) 0x0043 */
    r = arrHas(arr, item);                       /* 0x005f */
    return (r != -1L);                           /* 0x0070 */
}

void far DynArrFwd4A(void far *arr, WORD a, WORD b, WORD c)  /* fn02 */
{
    /* CHK(0) 0x0090 */
    arrFwd4(arr, a, b, c);                       /* 0x00a1 */
}

void far DynArrFwd3A(void far *arr, WORD a, LONG b)   /* fn06 */
{
    /* CHK(0) 0x029a */
    /* the 3-arg masked fwd; add sp,8 */
    arrFwd4(arr, a, (WORD)b, 0);   /* shape fwd; cleanup 8 0x02a9 */
}

void far DynArrFwd5A(void far *arr, WORD a, WORD b, WORD c, WORD d)
{                                                /* fn07 */
    /* CHK(0); 5-word masked fwd; add sp,0xc 0x02d6 */
    arrFwd4(arr, a, b, c); (void)d;              /* shape fwd */
}

void far DynArrFwd4bA(void far *arr, WORD a, WORD b, WORD c) /* fn10 */
{
    /* CHK(0) 0x03a2; fwd, add sp,8 */
    arrFwd4(arr, a, b, c);                       /* 0x03b3 */
}

void far DynArrFwd4cA(void far *arr, WORD a, WORD b, WORD c) /* fn11 */
{
    /* CHK(0) 0x03cb; fwd, add sp,8 */
    arrFwd4(arr, a, b, c);                       /* 0x03dc */
}

void far DynArrFwd3bA(void far *arr, WORD a, LONG zero)  /* fn12 */
{
    /* CHK(0) 0x03f4; (this, a, 0L): the 66 6a 00 dword-0 push
     * 0x03f9 then a, this; add sp,8 */
    arrFwd4(arr, a, (WORD)zero, 0);              /* shape fwd */
}

void far * far DynArrLastA(void far *arr)        /* fn13 */
{
    /* CHK(0) 0x041a; fetch(arr, count-1): count dword read at
     * 0x041f-0x0427 (66 26 8b 47 04; 66 48 dec; 66 50 push) */
    return arrFetch(arr, -1L);   /* shape; the count-1 arg is the
                                  * caller-side dword dec 0x0429 */
}

void far DynArrFwd4dA(void far *arr, WORD a, WORD b, WORD c) /* fn14 */
{
    /* CHK(0) 0x0449; fwd, add sp,8 */
    arrFwd4(arr, a, b, c);                       /* 0x045a */
}

void far DynArrFwd5bA(void far *arr, WORD a, WORD b, WORD c, WORD d)
{                                                /* fn15 */
    /* CHK(0) 0x0472; 5-word fwd, add sp,0xc */
    arrFwd4(arr, a, b, c); (void)d;
}

void far DynArrFwd4eA(void far *arr, WORD a, WORD b, WORD c) /* fn16 */
{
    /* CHK(0) 0x049f; fwd, add sp,8 */
    arrFwd4(arr, a, b, c);                       /* 0x04b0 */
}

void far DynArrAddRawA(void far *arr, LONG item) /* fn17 */
{
    /* CHK(4) 0x04c6; item -> [bp-6] 0x04ce; h(arr, item) add sp,8
     * 0x04e2-0x04e7; void return */
    arrHas(arr, item);                           /* 0x04e2 */
}

/* fn03 - DynArrayDrainA (EH). Registration trio 0x00bf-0x00c9
 * (ax=ffff shared block, bx=0x23 this module's table); state [bp-0x18]
 * ladder 0xe/6; CHK(0x26) 0x00b7. Loop [bp-0x28] over arr->[4]
 * (dword 66-form reads 0x0135-0x0141); item = arr->[8][i*4] via
 * les/les 0x00d4-0x00ed; if item: tally += (LONG)arrTally(item,0)
 * movzx 0x00f7-0x010f; ARM 0x0111; arrDispose3(item, 3) vt[0]
 * 0x0116-0x0127; DISARM 0x012a. Tail: arr->[4] = 0L (66-form store
 * 0x0143-0x014e); park [bp-0x24] -> ss:[0x14] 0x014f. */
void far DynArrDrainA(void far *arr)
{
    LONG i;                   /* [bp-0x28] */
    void far *item;           /* [bp-6] pair */
    WORD state;               /* [bp-0x18] */
    WORD count;               /* the arr->[4] dword low word */

    /* CHK(0x26) 0x00b7; EH registration 0x00bf (bx=0x23) */
    for (i = 0; ; i += 1) {                      /* 0x00ca/0x0131 */
        void far *far *tab =
            (void far * far *)*((void far * far *)((char far *)arr + 8));
        item = tab[i];                           /* 0x00d4-0x00ed */
        if (item != (void far *)0L) {            /* 0x00f0 */
            gInstCount += (LONG)arrTally(item, 0);   /* 0x00f7 */
            state = 0xe;                         /* 0x0111 */
            arrDispose3(item, 3);                /* 0x0116 */
            state = 6;                           /* 0x012a */
        }
        count = *(LONG far *)((char far *)arr + 4) > i;
        if (!count)                              /* 0x0135-0x0141 */
            break;
    }
    *(LONG far *)((char far *)arr + 4) = 0L;     /* 0x0143 */
}

/* fn04 - DynArrayAssignA (216 B, NON-EH). CHK(4) 0x0167; si save.
 * if (src == this) return this 0x017c-0x018b. If src->[0xc] (dword)
 * > this->[0xc]: this->[0xc] = src->[0xc] 0x018e-0x019d; free
 * this->[8] pair 0x01a1-0x01ae; alloc [0xc]*4 (the shl 2 word push
 * 0x01b8) -> this->[8] 0x01c4-0x01cb. Copy: this->[4] = src->[4]
 * 0x01cf-0x01da; loop [bp-6] copying src->[8][i] -> this->[8][i]
 * (les/les dwords, 0x01e9-0x0215). Return this 0x0227. */
void far * far DynArrAssignA(void far *arr, void far *src)
{
    LONG i;                   /* [bp-6] */
    WORD n, cap;

    /* CHK(4) 0x0167 */
    if ((void far *)src == arr)                  /* 0x017c */
        return arr;                              /* 0x0227 */
    cap = *(LONG far *)((char far *)src + 0xc) >
          *(LONG far *)((char far *)arr + 0xc);
    if (cap) {                                   /* 0x0187-0x018c */
        *(LONG far *)((char far *)arr + 0xc) =
            *(LONG far *)((char far *)src + 0xc);/* 0x018e */
        farFree(*(void far * far *)((char far *)arr + 8));  /* 0x01a1 */
        n = (WORD)(*(LONG far *)((char far *)arr + 0xc) * 4);
        *(void far * far *)((char far *)arr + 8) = FarAlloc(n);
                                                     /* 0x01b1-0x01cb */
    }
    *(LONG far *)((char far *)arr + 4) =
        *(LONG far *)((char far *)src + 4);      /* 0x01cf */
    for (i = 0; ; i += 1) {                      /* 0x01df/0x0215 */
        void far *far *st =
            (void far * far *)*((void far * far *)((char far *)src + 8));
        void far *far *dt =
            (void far * far *)*((void far * far *)((char far *)arr + 8));
        WORD more;
        dt[i] = st[i];                           /* 0x01e9-0x0212 */
        more = *(LONG far *)((char far *)arr + 4) > i;
        if (!more)                               /* 0x0219-0x0225 */
            break;
    }
    return arr;                                  /* 0x0227 */
}

/* fn05 - DynArrayReleaseA (89 B, NON-EH). CHK(0) 0x0241; si = flag
 * ([bp+0xa]) 0x0247; tally-- (66 36 ff 0e 1000) 0x024a; if this:
 * tag cells 0x0257-0x0264 (word [2]=0, [0]=0x2023); h(this, 0)
 * add sp,6 0x0265-0x0272; if (flag & 1): free(this) 0x0275-0x0286. */
void far DynArrReleaseA(void far *arr, WORD flag)
{
    register WORD si = flag;                     /* 0x0247 */

    /* CHK(0) 0x0241 */
    gInstCount -= 1;                             /* 0x024a */
    if (arr != (void far *)0L) {                 /* 0x0250 */
        *(WORD far *)((char far *)arr + 2) = 0;  /* 0x025a */
        *(WORD far *)((char far *)arr) = TAG_A;  /* 0x0260 */
        arrTally(arr, 0);                        /* 0x026d shape */
        if (si & 1)                              /* 0x0275 */
            farFree(arr);                        /* 0x027b */
    }
}
