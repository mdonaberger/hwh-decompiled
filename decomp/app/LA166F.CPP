/*
 * LA166F.CPP - MAIN16.DLL gid 0x1128 ord 38 @ 0x166f - the 0x1635
 * word-array family (9 functions, 0x166f..0x1b23; fn66 carries the
 * 31-B out-of-line loop tail at 0x1943)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord38.bin
 * (6947 B, MD5 ff3d367806f36c7f49224855847bdc6c), capstone CS_MODE_16,
 * base 0x11280000.
 *
 * Per-function census (fields: [4]=count dword, [8]=cap dword,
 * [0xc]=arr far, [0xe]=arr2 far):
 *   61 [0x166f,0x170e) 159 ListElemDtor (CHK(4) 0x167c; si=flag;
 *      tally-- 0x1685; if p: tag 0x1635 cells 0x1692-0x169f; the
 *      0xffff-fill loop over [0xc] (arr[i]=~arr[i], add ax,ax stride)
 *      0x16aa-0x16cd; free [0xe]/[0xc] pair add sp,4 0x16cf-0x16df;
 *      h(this,0) add sp,6 0x16e2-0x16ef; flag&1 free 0x16f2-0x1703)
 *   62 [0x170e,0x1786) 120 ListCapacityGrow decomp FUN_1128_170e
 *      (CHK(0) 0x171a; if !p alloc 0x10 0x1726; ensure(this, 0x10)
 *      add sp,8 0x173a-0x1748; tag cells 0x174b-0x1758; alloc
 *      [8]*2 add sp,2 -> [0xe]/[0xc] 0x1759-0x1772; tally++ 0x1776;
 *      return p)
 *   63 [0x1786,0x1821) 155 ListGrowTo (CHK(8) 0x1790; if idx >= [8]
 *      return 0x179b-0x17a4; alloc idx*2 0x17a6-0x17b1; copy [8]*2
 *      bytes old->new (byte loop, add bx,[bp-0xa]) 0x17c4-0x17ed;
 *      free old pair add sp,4 0x17ef-0x17ff; [0xc]=new 0x1802;
 *      [8]=idx 0x180e)
 *   64 [0x1821,0x1862)  65 ListBoundsCheck decomp FUN_1128_1821
 *      (CHK(0) 0x182d; if idx >= [4]: raise(ds:0x28ee) add sp,4
 *      0x1840-0x1849; return [0xc] + idx*2 dx:ax 0x184c-0x185c)
 *   65 [0x1862,0x1901) 159 ListRemoveAt (CHK(0x10) 0x186c; the
 *      ~arr[idx] dead read 0x1877-0x1885 (byte-real NOT idiom);
 *      shift bytes [2i+2 .. 2(count-i-1)] down 0x1887-0x18f0;
 *      [4]-- 0x18f2-0x18f5; void)
 *   66 [0x1901,0x1962)  97 ListFindValue (CHK(4) 0x190e; i=0
 *      0x1913; loop: arr[i] == *other (es:[bx] cmp 0x192b-0x1934)
 *      -> return i 0x1936-0x1942 EARLY RETF; THE OUT-OF-LINE TAIL
 *      [0x1943,0x1962) 31 B: inc i; cmp i,[4]; ja 0x191b (the
 *      back edge crosses INTO the in-span loop head); miss = return
 *      dx:ax = ffff/ffff (masked); epilogue+cb 0x1961 - the BCC
 *      split-loop-tail idiom (the TokenSpanTail class; FLAG row:
 *      not expressible as one plain C body, the anchor renders both
 *      arms). run31 has ZERO fixups - pure code.
 *   67 [0x1962,0x1a49) 231 DynArrayInsertAt (CHK(0x10) 0x196c;
 *      si save; if idx >= [4]: raise(ds:0x2919) 0x1983-0x198c, jmp
 *      tail 0x198f; if [4] >= [8]: vt[+8] grow (this pair) add sp,4
 *      0x19a4-0x19b4; shift bytes up 2i..2[4] 0x19b7-0x1a1e; [4]++
 *      0x1a20-0x1a23; arr[2i] = *val (the push es/les si/pop es
 *      around the arg fetch 0x1a36-0x1a3d - the word-arg load
 *      idiom))
 *   68 [0x1a49,0x1aaa)  97 DynArrayAppend (CHK(0) 0x1a55; si save;
 *      if [4] >= [8]: vt[+8] grow add sp,4 0x1a6d-0x1a7d; arr[[4]]
 *      = *val (push es/pop es idiom 0x1a87-0x1a99); [4]++
 *      0x1a9d-0x1aa0)
 *   69 [0x1aaa,0x1b23) 121 WordListCreate (CHK(0) 0x1ab6; if !p:
 *      alloc 0x10 0x1ac2; init(p, [bp+0xa] pair) add sp,8
 *      0x1ad6-0x1ae5; tag cells 0x1ae8-0x1af5; alloc [4]*2 add sp,2
 *      -> [0xe]/[0xc] 0x1af6-0x1b0f; tally++ 0x1b13; return p)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);        /* FUN_1000_402a */
extern void far farFree(void far *p);
extern WORD far arrTally(void far *p, WORD zero);
                             /* the (p, 0) add sp,6 release-shape lcall */
extern void far arrEnsure(void far *p, WORD cb);
                             /* the (this, 0x10) add sp,8 ensure 0x173a */
extern void far arrRaise(void far *msg);
                             /* the ds:0x28ee/0x2919 raise lcall */
extern void far arrGrowVt8(void far *p);
                             /* the vt[+8] grow call 0x19ad-0x19b4 /
                              * 0x1a73-0x1a7d (compile-window cell) */
extern void far arrInit2(void far *p, WORD val);
                             /* the (p, pair) add sp,8 init 0x1ad6 */

#define gInstCount (*(LONG near *)0x10)

void far ListElemDtor(void far *p, WORD flag)    /* fn61 */
{
    WORD i;
    WORD n;
    register WORD si = flag;                     /* 0x1682 */

    /* CHK(4) 0x167c */
    gInstCount -= 1;                             /* 0x1685 */
    if (p != (void far *)0L) {                   /* 0x168b */
        *(WORD far *)((char far *)p + 2) = 0;    /* 0x1695 */
        *(WORD far *)((char far *)p) = 0x1635;   /* 0x169b */
        n = *(WORD far *)((char far *)p + 4);    /* [4] low word */
        for (i = 0; i < n; i += 1)               /* 0x16a8-0x16cd */
            *(WORD far *)((char far *)p + 0xc) =
                ~*(WORD far *)((char far *)p + 0xc);  /* shape: the
                 * real form walks arr[i] with the add ax,ax stride
                 * and NOTs it 0x16aa-0x16bb */
        farFree(*(void far * far *)((char far *)p + 0xc));  /* 0x16cf */
        arrTally(p, 0);                          /* 0x16ea */
        if (si & 1)                              /* 0x16f6 */
            farFree(p);                          /* 0x16fc */
    }
}

void far * far ListCapacityGrow(void far *p)  /* fn62, FUN_1128_170e */
{
    /* CHK(0) 0x171a */
    if (p == (void far *)0L) {                   /* 0x171f */
        p = FarAlloc(0x10);                      /* 0x1726 */
        if (p == (void far *)0L)                 /* 0x1736 */
            return p;                            /* 0x1776 tail */
    }
    arrEnsure(p, 0x10);                          /* 0x173a */
    *(WORD far *)((char far *)p + 2) = 0;        /* 0x174e */
    *(WORD far *)((char far *)p) = 0x1635;       /* 0x1754 */
    *(void far * far *)((char far *)p + 0xc) =
        FarAlloc((WORD)(*(WORD far *)((char far *)p + 8) * 2));
                                                 /* 0x1759-0x176b */
    gInstCount += 1;                             /* 0x1776 */
    return p;                                    /* 0x177c */
}

void far ListGrowTo(void far *p, WORD idx)       /* fn63 */
{
    void far *nu;             /* [bp-6] pair */
    WORD i;
    WORD copyn;

    /* CHK(8) 0x1790 */
    if ((LONG)idx >= *(LONG far *)((char far *)p + 8))  /* 0x179b */
        return;                                  /* 0x181a */
    nu = FarAlloc((WORD)(idx * 2));              /* 0x17a6 */
    copyn = *(WORD far *)((char far *)p + 8) * 2;
    for (i = 0; ; i += 1) {                      /* 0x17ba/0x17de */
        WORD more;
        if (i >= copyn)                          /* 0x17e1-0x17ed */
            break;
        ((char far *)nu)[i] =
            ((char far *)*(void far * far *)((char far *)p + 0xc))[i];
                                                 /* 0x17c4-0x17d7 */
        more = *(LONG far *)((char far *)p + 8) * 2 > i;
        (void)more;
    }
    farFree(*(void far * far *)((char far *)p + 0xc));  /* 0x17ef */
    *(void far * far *)((char far *)p + 0xc) = nu;      /* 0x1802 */
    *(WORD far *)((char far *)p + 8) = idx;      /* 0x180e */
}

void far * far ListBoundsCheck(void far *p, WORD idx)  /* fn64,
                                                 * FUN_1128_1821 */
{
    /* CHK(0) 0x182d */
    if ((LONG)idx >= *(LONG far *)((char far *)p + 4)) {  /* 0x1835 */
        arrRaise((void far *)0);                 /* 0x1840 (ds:0x28ee
                                      * masked - "Index out of range
                                      * in DynArray" per the decomp) */
    }
    return (char far *)*(void far * far *)((char far *)p + 0xc)
         + idx * 2;                              /* 0x184c-0x185c */
}

void far ListRemoveAt(void far *p, WORD idx)     /* fn65 */
{
    WORD i;
    /* CHK(0x10) 0x186c */
    /* the ~arr[idx] dead read 0x1877-0x1885 (byte-real NOT; kept
     * byte-faithful as the flagged dead-load cell) */
    i = ~*(WORD far *)((char far *)*(void far * far *)
                       ((char far *)p + 0xc) + idx * 2);
    (void)i;
    {   /* the shift-down byte loop 0x1887-0x18f0 */
        char far *arr = (char far *)*(void far * far *)
                        ((char far *)p + 0xc);
        WORD src = idx * 2 + 2;                  /* [bp-0xa] */
        WORD dst = idx * 2;                      /* [bp-6] */
        WORD n = (*(WORD far *)((char far *)p + 4) - idx - 1) * 2;
        WORD k;                                  /* [bp-0x12] */
        for (k = 0; k < n; k += 1)               /* 0x18be-0x18f0 */
            arr[dst + k] = arr[src + k];
    }
    *(WORD far *)((char far *)p + 4) -= 1;       /* 0x18f2 */
}

/* fn66 - ListFindValue (97 B incl. the 31-B out-of-line tail at
 * 0x1943; FLAG: split-loop-tail). */
WORD far ListFindValue(void far *p, void far *other)
{
    WORD i;                   /* [bp-6] */
    /* CHK(4) 0x190e */
    for (i = 0; ; i += 1) {                      /* 0x191b back edge */
        WORD v = *(WORD far *)((char far *)*(void far * far *)
                    ((char far *)p + 0xc) + i * 2);   /* 0x191d-0x192b */
        if (v == *(WORD far *)other)             /* 0x192e-0x1934 */
            return i;                            /* 0x1936 EARLY cb */
        /* the tail [0x1943,0x1962): inc i (66 ff 46 fa); reload [4]
         * (66 26 8b 47 04); cmp [bp-6] (66 3b 46 fa); ja 0x191b;
         * miss = dx:ax ffff/ffff (masked); epilogue cb 0x1961 */
    }
    return -1;   /* the masked ffff/ffff return 0x1956-0x195d */
}

WORD far DynArrInsertAt(void far *p, WORD idx, void far *val)  /* fn67 */
{
    WORD k;
    WORD n;
    /* CHK(0x10) 0x196c */
    if ((LONG)idx >= *(LONG far *)((char far *)p + 4)) {  /* 0x1978 */
        arrRaise((void far *)0);                 /* 0x1983 (ds:0x2919) */
        return 0;                                /* jmp tail 0x198f */
    }
    if (*(LONG far *)((char far *)p + 4) >=
        *(LONG far *)((char far *)p + 8))        /* 0x1992-0x19a2 */
        arrGrowVt8(p);                           /* 0x19a4 */
    {   /* the shift-up byte loop 0x19b7-0x1a1e */
        char far *arr = (char far *)*(void far * far *)
                        ((char far *)p + 0xc);
        WORD dst = idx * 2 + 2;                  /* [bp-0xa] */
        WORD src = idx * 2;                      /* [bp-6] */
        n = (*(WORD far *)((char far *)p + 4) - idx) * 2;
        for (k = 0; k < n; k += 1)               /* 0x19e4-0x1a1e */
            arr[dst + k] = arr[src + k];
    }
    *(WORD far *)((char far *)p + 4) += 1;       /* 0x1a20 */
    ((WORD far *)*(void far * far *)((char far *)p + 0xc))[idx] =
        *(WORD far *)val;                        /* 0x1a2b-0x1a3e (the
            * push es/les si/pop es arg-load idiom 0x1a36-0x1a3d) */
    return 0;
}

void far DynArrAppend(void far *p, void far *val)  /* fn68 */
{
    /* CHK(0) 0x1a55 */
    if (*(LONG far *)((char far *)p + 4) >=
        *(LONG far *)((char far *)p + 8))        /* 0x1a5e-0x1a6b */
        arrGrowVt8(p);                           /* 0x1a6d */
    ((WORD far *)*(void far * far *)((char far *)p + 0xc))
        [*(WORD far *)((char far *)p + 4)] = *(WORD far *)val;
                                                 /* 0x1a83-0x1a9a */
    *(WORD far *)((char far *)p + 4) += 1;       /* 0x1a9d */
}

void far * far WordListCreate(void far *p, WORD val)   /* fn69 */
{
    /* CHK(0) 0x1ab6 */
    if (p == (void far *)0L) {                   /* 0x1abb */
        p = FarAlloc(0x10);                      /* 0x1ac2 */
        if (p == (void far *)0L)                 /* 0x1ad2 */
            return p;                            /* 0x1b13 tail */
    }
    arrInit2(p, val);                            /* 0x1ad6 */
    *(WORD far *)((char far *)p + 2) = 0;        /* 0x1aeb */
    *(WORD far *)((char far *)p) = 0x1635;       /* 0x1af1 */
    *(void far * far *)((char far *)p + 0xc) =
        FarAlloc((WORD)(*(WORD far *)((char far *)p + 4) * 2));
                                                 /* 0x1af6-0x1b05 */
    gInstCount += 1;                             /* 0x1b13 */
    return p;                                    /* 0x1b19 */
}
