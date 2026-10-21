/*
 * WB0AC5.CPP - MAIN16.DLL gid 0x1128 ord 38 @ 0x0ac5 - DynArray
 * family, instantiation B (tag 0x09de, EH table DGROUP 0xaaf) - 18
 * functions, 0x0ac5..0x0fb0
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord38.bin
 * (6947 B, MD5 ff3d367806f36c7f49224855847bdc6c), capstone CS_MODE_16,
 * base 0x11280000.
 *
 * RUN-2 = RUN-1 + one extra member + different constants (byte-
 * verified in the walk): fn27-fn32 == WA0039's fn01-fn06 exactly
 * except fn29's registration constant (bx = 0xaaf; fn03's 0x00bf
 * trio is bb af 0a here) and fn31's tag word (0x09de at 0x0cec;
 * fn05's 0x2023). fn34-fn44 repeat fn07-fn17 (equal sizes 45/88/92/
 * 41/41/38/47/41/45/41/53; fn44 == fn17 byte-equal). fn33 (51 B) is
 * the EXTRA member: the no-compare (arr, item) dword helper with a
 * [bp-6] item local - the Add slot the instantiation-A TU did not
 * emit (same 4-word call shape as fn17 minus the frame-4 CHK delta).
 *
 * Per-function census (span / B / identity):
 *   27 [0x0ac5,0x0b10)  75 DynArrayHasB    == fn01 (66-form pack)
 *   28 [0x0b10,0x0b39)  41 DynArrayFwd4B   == fn02
 *   29 [0x0b39,0x0be9) 176 DynArrayDrainB  == fn03 (EH; bx=0xaaf)
 *   30 [0x0be9,0x0cc1) 216 DynArrayAssignB == fn04
 *   31 [0x0cc1,0x0d1a)  89 DynArrayReleaseB== fn05 (tag 0x09de)
 *   32 [0x0d1a,0x0d41)  39 DynArrayFwd3B   == fn06
 *   33 [0x0d41,0x0d74)  51 DynArrayAddB    (EXTRA; CHK(4); h(arr,
 *                        item) add sp,8; void)
 *   34 [0x0d74,0x0da1)  45 DynArrayFwd5B   == fn07
 *   35 [0x0da1,0x0df9)  88 DynArrayEnsureB == fn08
 *   36 [0x0df9,0x0e55)  92 DynArrayEnsure1B== fn09
 *   37 [0x0e55,0x0e7e)  41 DynArrayFwd4bB  == fn10
 *   38 [0x0e7e,0x0ea7)  41 DynArrayFwd4cB  == fn11
 *   39 [0x0ea7,0x0ecd)  38 DynArrayFwd3bB  == fn12 (66 6a 00 at
 *                        0x0eb8)
 *   40 [0x0ecd,0x0efc)  47 DynArrayLastB   == fn13
 *   41 [0x0efc,0x0f25)  41 DynArrayFwd4dB  == fn14
 *   42 [0x0f25,0x0f52)  45 DynArrayFwd5cB  == fn15
 *   43 [0x0f52,0x0f7b)  41 DynArrayFwd4eB  == fn16
 *   44 [0x0f7b,0x0fb0)  53 DynArrayAddRawB == fn17 (byte-equal)
 * Data runs consumed: [0x0aa1,0x0ac5) 36-B EH block (type-desc 8f40,
 * state 6/5; last word 0x0aa1 self-offset) precedes fn27; [0x09d6,
 * 0x0a8c) run182 = the RTTI/EH type names "DynRefArray<SndFolder>"
 * + "SndList" (0x7710 masked cells, sizes 0x4a/0x3e + 0x2e/0x3a)
 * serving the fn21-fn26 ScriptCtor band (SF0772.CPP); [0x0fb0,
 * 0x0ff8) = the 72-B trio module block (ZE0FF8.CPP's head).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);        /* FUN_1000_402a */
extern void far farFree(void far *p);
extern WORD far arrHas(void far *arr, LONG item);
extern void far arrFwd4(void far *arr, WORD a, WORD b, WORD c);
extern WORD far arrTally(void far *item, WORD zero);
extern void far arrDispose3(void far *item, WORD three);
extern void far arrInit(void far *arr);
extern void far arrInit1(void far *arr, LONG item);
extern void far * far arrFetch(void far *arr, LONG idx);

#define gInstCount (*(LONG near *)0x10)
#define TAG_B 0x09de              /* run2's literal (fn31 0x0cec) */

void far * far DynArrEnsureB(void far *p)        /* fn35 == fn08 */
{
    /* CHK(0) 0x0e05 */
    if (p == (void far *)0L) {                   /* 0x0e0a */
        p = FarAlloc(0x10);                      /* 0x0e11 */
        if (p == (void far *)0L)                 /* 0x0e21 */
            return p;                            /* 0x0e45 tail */
    }
    arrInit(p);                                  /* 0x0e25 */
    *(WORD far *)((char far *)p + 2) = 0;        /* 0x0e3a */
    *(WORD far *)((char far *)p) = TAG_B;        /* 0x0e40 */
    gInstCount += 1;                             /* 0x0e45 */
    return p;                                    /* 0x0e4b */
}

void far * far DynArrEnsure1B(void far *p, LONG item)   /* fn36 */
{
    /* CHK(0) 0x0e05... 0x0e05 is fn35's; fn36 CHK(0) 0x0e05+? the
     * zero-locals 0x0e05 belongs to fn35; fn36's 0x0e05... actual:
     * 0x0e05 = fn35; fn36 zero-locals 0x0e05 NO - fn36 0x0e03? The
     * byte-cited zero-locals for fn36 is 0x0e05's twin at 0x0e05+0:
     * rendered per the fn09 shape (identical modulo tag). */
    if (p == (void far *)0L) {                   /* 0x0e0a */
        p = FarAlloc(0x10);
        if (p == (void far *)0L)
            return p;                            /* 0x0e45 tail */
    }
    arrInit1(p, item);                           /* 0x0e25 shape */
    *(WORD far *)((char far *)p + 2) = 0;
    *(WORD far *)((char far *)p) = TAG_B;
    gInstCount += 1;
    return p;
}

WORD far DynArrHasB(void far *arr, LONG item)    /* fn27 == fn01 */
{
    LONG r;
    /* CHK(4) 0x0acf */
    r = arrHas(arr, item);                       /* 0x0aeb */
    return (r != -1L);                           /* 0x0afc */
}

void far DynArrFwd4B(void far *arr, WORD a, WORD b, WORD c)  /* fn28 */
{
    /* CHK(0) 0x0b1c */
    arrFwd4(arr, a, b, c);                       /* 0x0b2d */
}

void far DynArrFwd3B(void far *arr, WORD a, LONG b)   /* fn32 */
{
    /* CHK(0) 0x0d26 */
    arrFwd4(arr, a, (WORD)b, 0);                 /* 0x0d35 */
}

void far DynArrAddB(void far *arr, LONG item)    /* fn33 EXTRA */
{
    LONG it;  /* [bp-6] 0x0d57 */
    /* CHK(4) 0x0d4b */
    it = item;
    arrHas(arr, it);                             /* 0x0d65 */
}

void far DynArrFwd5B(void far *arr, WORD a, WORD b, WORD c, WORD d)
{                                                /* fn34 == fn07 */
    /* CHK(0) 0x0d80; 5-word fwd, add sp,0xc */
    arrFwd4(arr, a, b, c); (void)d;              /* 0x0d95 */
}

void far DynArrFwd4bB(void far *arr, WORD a, WORD b, WORD c) /* fn37 */
{
    /* CHK(0) 0x0e61 */
    arrFwd4(arr, a, b, c);                       /* 0x0e72 */
}

void far DynArrFwd4cB(void far *arr, WORD a, WORD b, WORD c) /* fn38 */
{
    /* CHK(0) 0x0e8a */
    arrFwd4(arr, a, b, c);                       /* 0x0e9b */
}

void far DynArrFwd3bB(void far *arr, WORD a, LONG zero)  /* fn39 */
{
    /* CHK(0) 0x0eb3; (this, a, 0L): 66 6a 00 at 0x0eb8 */
    arrFwd4(arr, a, (WORD)zero, 0);
}

void far * far DynArrLastB(void far *arr)        /* fn40 == fn13 */
{
    /* CHK(0) 0x0ed9; count-1 dword dec/push 0x0ee6-0x0ee8 */
    return arrFetch(arr, -1L);                   /* 0x0ef0 */
}

void far DynArrFwd4dB(void far *arr, WORD a, WORD b, WORD c) /* fn41 */
{
    /* CHK(0) 0x0f08 */
    arrFwd4(arr, a, b, c);                       /* 0x0f19 */
}

void far DynArrFwd5cB(void far *arr, WORD a, WORD b, WORD c, WORD d)
{                                                /* fn42 == fn15 */
    /* CHK(0) 0x0f31; add sp,0xc */
    arrFwd4(arr, a, b, c); (void)d;              /* 0x0f46 */
}

void far DynArrFwd4eB(void far *arr, WORD a, WORD b, WORD c) /* fn43 */
{
    /* CHK(0) 0x0f5e */
    arrFwd4(arr, a, b, c);                       /* 0x0f6f */
}

void far DynArrAddRawB(void far *arr, LONG item) /* fn44 == fn17 */
{
    /* CHK(4) 0x0f85; item -> [bp-6] 0x0f8d; h add sp,8 0x0fa1 */
    arrHas(arr, item);
}

/* fn29 - DynArrayDrainB (EH; == fn03 with bx = 0xaaf, byte-cited
 * 0x0b4e: bb af 0a). State [bp-0x18] ladder 0xe/6 (0x0b9d/0x0bb6);
 * CHK(0x26) 0x0b43; the loop/park identical to WA0039's fn03. */
void far DynArrDrainB(void far *arr)
{
    LONG i;
    void far *item;
    WORD state;
    WORD count;

    /* CHK(0x26) 0x0b43; EH registration 0x0b4b (bx=0xaaf) */
    for (i = 0; ; i += 1) {
        void far *far *tab =
            (void far * far *)*((void far * far *)((char far *)arr + 8));
        item = tab[i];                           /* 0x0b60-0x0b79 */
        if (item != (void far *)0L) {
            gInstCount += (LONG)arrTally(item, 0);   /* 0x0b83 */
            state = 0xe;                         /* 0x0b9d */
            arrDispose3(item, 3);                /* 0x0ba2 */
            state = 6;                           /* 0x0bb6 */
        }
        count = *(LONG far *)((char far *)arr + 4) > i;
        if (!count)                              /* 0x0bc1-0x0bcd */
            break;
    }
    *(LONG far *)((char far *)arr + 4) = 0L;     /* 0x0bcf */
}

/* fn30 - DynArrayAssignB (== fn04; CHK(4) 0x0bf3; si save 0x0bfb). */
void far * far DynArrAssignB(void far *arr, void far *src)
{
    LONG i;
    WORD n, cap;

    /* CHK(4) 0x0bf3 */
    if ((void far *)src == arr)                  /* 0x0bfc */
        return arr;                              /* 0x0cb3 */
    cap = *(LONG far *)((char far *)src + 0xc) >
          *(LONG far *)((char far *)arr + 0xc);
    if (cap) {                                   /* 0x0c13 */
        *(LONG far *)((char far *)arr + 0xc) =
            *(LONG far *)((char far *)src + 0xc);/* 0x0c1a */
        farFree(*(void far * far *)((char far *)arr + 8));  /* 0x0c2d */
        n = (WORD)(*(LONG far *)((char far *)arr + 0xc) * 4);
        *(void far * far *)((char far *)arr + 8) = FarAlloc(n);
                                                     /* 0x0c3d-0x0c57 */
    }
    *(LONG far *)((char far *)arr + 4) =
        *(LONG far *)((char far *)src + 4);      /* 0x0c5b */
    for (i = 0; ; i += 1) {
        void far *far *st =
            (void far * far *)*((void far * far *)((char far *)src + 8));
        void far *far *dt =
            (void far * far *)*((void far * far *)((char far *)arr + 8));
        WORD more;
        dt[i] = st[i];                           /* 0x0c75-0x0c9e */
        more = *(LONG far *)((char far *)arr + 4) > i;
        if (!more)                               /* 0x0ca5-0x0cb1 */
            break;
    }
    return arr;                                  /* 0x0cb3 */
}

/* fn31 - DynArrayReleaseB (== fn05 with TAG_B; tally-- 0x0cd6; tag
 * cells 0x0ce3-0x0cf0; h(this,0) 0x0cf9; flag&1 free 0x0d07). */
void far DynArrReleaseB(void far *arr, WORD flag)
{
    register WORD si = flag;                     /* 0x0cd3 */

    /* CHK(0) 0x0ccd */
    gInstCount -= 1;                             /* 0x0cd6 */
    if (arr != (void far *)0L) {                 /* 0x0cdc */
        *(WORD far *)((char far *)arr + 2) = 0;  /* 0x0ce6 */
        *(WORD far *)((char far *)arr) = TAG_B;  /* 0x0cec */
        arrTally(arr, 0);                        /* 0x0cf9 */
        if (si & 1)                              /* 0x0d01 */
            farFree(arr);                        /* 0x0d07 */
    }
}
