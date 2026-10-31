/*
 * SF0772.CPP - MAIN16.DLL gid 0x1128 ord 38 @ 0x0772 - the Script /
 * SndFolder family (5 functions, 0x0772..0x09d6)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord38.bin
 * (6947 B, MD5 ff3d367806f36c7f49224855847bdc6c), capstone CS_MODE_16,
 * base 0x11280000.
 *
 * Per-function census:
 *   21 [0x0772,0x088f) 285 ScriptCtor   decomp FUN_1128_0772 (EH:
 *      registration 0x0785-0x078f, state [bp-0x18], ladder 0xe/6;
 *      CHK(0x2a) 0x077c) - the atlas name (util/module_utility.cpp
 *      1128:0772)
 *   22 [0x088f,0x0914) 133 SndFolderDtor (tag 0xa40 at 0x08ba; the
 *      vt+4 dispose through [bp+6]+6 0x08c5-0x08d4; the (2, this+6)
 *      add sp,6 release 0x08d7-0x08e8; h(this,0) 0x08eb-0x08f8;
 *      flag&1 free 0x08fb-0x090c; tally-- 0x08a4)
 *   23 [0x0914,0x094c)  56 ListHead   decomp FUN_1128_0914 (CHK(4)
 *      0x091e; movsx arg 0x0926; (this+6, (long)a) add sp,8
 *      0x092f-0x0942; returns the list ptr)
 *   24 [0x094c,0x0968)  28 VarLookup  decomp FUN_1128_094c (return
 *      *(WORD*)(this+4): les bx,[bp+6]; mov ax,es:[bx+4])
 *   25 [0x0968,0x09d6) 110 ScriptFind (CHK(8) 0x0972; di = key
 *      0x097c; loop si over this->[4]: h(this+?, si) near 0x0914
 *      (ListHead, add sp,6) then h(res, key) add sp,6 0x099f-0x09ab;
 *      break on nonzero 0x09b4-0x09bb; return the found dword)
 * Data runs consumed: run36b [0x074e,0x0772) 36-B EH block (type-desc
 * 8720, state 6/5/7) precedes fn21; run182 [0x09d6,0x0a8c) = the
 * type-name tables "DynRefArray<SndFolder>" + "SndList" (0x7710
 * masked cells) serve this band - compiler-emitted, not authored.
 * [0x0aa1,0x0ac5) run36c precedes fn27 (WB0AC5.CPP).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);        /* FUN_1000_402a */
extern void far farFree(void far *p);
extern void far scriptInit10(void far *p);
                             /* the FUN_10e0_18d0 init (decomp: the
                              * 0x07ad lcall (p) add sp,4) */
extern WORD far nameCount(void);
                             /* FUN_1128_1552 (0x07db lcall 0-arg) */
extern void far listInit6(void far *p, WORD ofs);
                             /* the (this+6) list init 0x07cf-0x07d8:
                              * push this-seg; push this+6; lcall;
                              * add sp,4 */
extern void far elemInit(void far *elem, WORD idx, LONG tag, WORD zero);
                             /* the vt[+4] elem ctor 0x082c-0x0845:
                              * (0, 'sndF', i, elem-pair) add sp,0xc */
extern void far listAppend6(void far *lst, void far *elem);
                             /* the (this+6, elem) add sp,8 append
                              * 0x0850-0x0865 */
extern WORD far listAt6(void far *lst, WORD i);
                             /* the FUN_1020_095b fetch 0x0?? per decomp
                              * (this+3 pair) - FUN_1128_0914 twin */

#define gInstCount (*(LONG near *)0x10)

#define SCRIPT_VT 0x798           /* fn22's? no - the 0x798 stamp is
                                   * ord-39's; fn22's tag = 0xa40 */

void far * far ScriptCtor(void far *p)           /* fn21, FUN_1128_0772 */
{
    void far *elem;           /* [bp-6] pair; park [bp-0x28] */
    WORD state;               /* [bp-0x18] */
    WORD n, i;
    register WORD si = 0;     /* 0x07e7 */

    /* CHK(0x2a) 0x077c; EH registration 0x0785 */
    if (p == (void far *)0L) {                   /* 0x0790 */
        p = FarAlloc(0x16);                      /* 0x0797 */
        if (p == (void far *)0L)                 /* 0x07a7 */
            goto done;                           /* 0x0874 */
    }
    scriptInit10(p);                             /* 0x07ad */
    *(WORD far *)((char far *)p + 2) = 0;        /* 0x07be */
    *(WORD far *)((char far *)p) = 0xa40;        /* 0x07c4 */
    listInit6(p, 6);                             /* 0x07c9-0x07d8 */
    n = nameCount();                             /* 0x07db */
    *(WORD far *)((char far *)p + 4) = n;        /* 0x07e0-0x07e5 */
    for (i = 0; i < n; i += 1) {                 /* 0x07e9-0x0870 */
        elem = FarAlloc(0x40);                   /* 0x07eb */
        if (elem != (void far *)0L) {            /* 0x07fb */
            state = 0xe;                         /* 0x07ff */
            scriptInit10(elem);                  /* 0x0804 shape */
            gInstCount -= 0x13;                  /* 0x0812 */
            state = 6;                           /* 0x0819 */
        }
        elemInit(elem, i, 0x46646e73L, 0);       /* 0x082c 'sndF' */
        listAppend6((char far *)p + 6, elem);    /* 0x0850 */
    }
done:
    gInstCount += 1;                             /* 0x0874 */
    return p;                                    /* 0x0881 */
}

void far SndFolderDtor(void far *p, WORD flag)   /* fn22 */
{
    register WORD si = flag;                     /* 0x08a1 */

    /* CHK(0) 0x089b */
    gInstCount -= 1;                             /* 0x08a4 */
    if (p != (void far *)0L) {                   /* 0x08aa */
        *(WORD far *)((char far *)p + 2) = 0;    /* 0x08b4 */
        *(WORD far *)((char far *)p) = 0xa40;    /* 0x08ba */
        /* dispose the [bp+6]+6 list via its vt[+4] */
        listAppend6((char far *)p + 6, (void far *)2);  /* shape:
            * the real form is vt-call es:[bx+4] with (2, this+6)
            * 0x08d7-0x08e8 - compile-window vtable cell */
        listAppend6((char far *)p + 6, (void far *)0);  /* 0x08eb */
        if (si & 1)                              /* 0x08fb */
            farFree(p);                          /* 0x0901 */
    }
}

void far * far ListHead(void far *p, int a, int c)  /* fn23, FUN_1128_0914 */
{
    LONG idx;  /* [bp-6] */
    /* CHK(4) 0x091e */
    idx = (LONG)a;                               /* 0x0926 movsx */
    return (void far *)listAt6((char far *)p + 6, (WORD)idx);
                                     /* 0x092f-0x0942: (this+6, idx)
                                      * add sp,8; returns dx:ax */
}

WORD far VarLookup(void far *p)                  /* fn24, FUN_1128_094c */
{
    /* CHK(0) 0x0958; return *(WORD far*)(p+4) 0x095d-0x0964 */
    return *(WORD far *)((char far *)p + 4);
}

void far * far ScriptFind(void far *p, WORD key) /* fn25 */
{
    void far *res;            /* [bp-6] */
    WORD i;
    register WORD di = key;                      /* 0x097c */

    /* CHK(8) 0x0972 */
    res = (void far *)0L;                        /* 0x097f */
    for (i = 0; ; i += 1) {                      /* 0x0987/0x09bd */
        if (*(WORD far *)((char far *)p + 4) <= i)   /* 0x09be */
            break;                               /* 0x09c5 */
        res = (void far *)listAt6((char far *)p, i);  /* 0x098b-0x0996
                                      * near call 0x0914 (ListHead) */
        res = (void far *)listAt6(res, di);      /* 0x099f-0x09ab */
        if (res != (void far *)0L)               /* 0x09b4 */
            break;                               /* 0x09bb */
    }
    return res;                                  /* 0x09c7 */
}
