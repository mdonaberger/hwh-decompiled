/*
 * VE120C.CPP - MAIN16.DLL gid 0x1128 ord 38 @ 0x120c - the VarElem
 * family, tag 0x1649 (4 functions, 0x120c..0x1482)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord38.bin
 * (6947 B, MD5 ff3d367806f36c7f49224855847bdc6c), capstone CS_MODE_16,
 * base 0x11280000.
 *
 * Per-function census:
 *   48 [0x120c,0x1288) 124 VarElemBuild  decomp FUN_1128_120c (CHK(0)
 *      0x1216; if !p: alloc 0x40 0x1224; init(p) 0x1238; tag cells
 *      0x1246-0x1253 ([2]=0, [0]=0x1649); list inits this+0x20 and
 *      this+0x30 0x1254-0x1275 (add sp,4 each); tally++ 0x1278;
 *      return p)
 *   49 [0x1288,0x1321) 153 VarElemDtor (CHK(0) 0x1294; si=flag;
 *      tally-- 0x129d; if p: tag cells 0x12aa-0x12b7; vt[+4] dispose
 *      of this+0x20 0x12be-0x12cd (add sp,4); release(this+0x30, 2)
 *      add sp,6 0x12d0-0x12e1; release(this+0x20, 2) add sp,6
 *      0x12e4-0x12f5; release(this, 0) add sp,6 0x12f8-0x1305;
 *      flag&1 free 0x1308-0x1319)
 *   50 [0x1345,0x1482) 317 VarSetData (EH: registration 0x135c-0x1366,
 *      state [bp-0x18] ladder 0xe/6; CHK(0x2c) 0x134f; di = [bp+0xa]
 *      0x1359; this->[8] = di 0x1367; init(this, name, 0, di)
 *      add sp,0xc 0x136e-0x1380; count = fetch(this) add sp,4
 *      0x1383-0x138e -> this+0xe via (this+0xe) add sp,8 store
 *      0x1391-0x13a2; cnt2 = fetch(this) 0x13a5-0x13b0 -> this->[0x1e]
 *      0x13b3-0x13b9; loop si over [0x1e]: elem = alloc 0x10
 *      0x13bf; if elem: ARM 0xe 0x13d3; h(this pair) add sp,4
 *      0x13d8; h(elem-pair, res) add sp,8 0x13e6-0x13f3; tally -= 4
 *      0x13f6; DISARM 6 0x13fd; park res [bp-0x28]; append to
 *      this+0x20 0x1410-0x142d; c = fetch(this) 0x1430-0x143b;
 *      store ss:&[bp-0x2e] into this+0x30 list 0x1441-0x1455;
 *      end: release(this, ?) add sp,4 0x1464)
 *   51 [0x1482,0x14f6) 116 VarFindByName (CHK(4) 0x148c; di = key
 *      0x1496; loop si over this->[0x1e]: item = fetch(this+0x30,
 *      movsx si) add sp,8 0x14a5-0x14ba; if *item == key (es:[bx]
 *      word cmp 0x14c1): res = fetch(this, si) add sp,6 0x14c6-0x14d2,
 *      break 0x14db; return res dword)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);        /* FUN_1000_402a */
extern void far farFree(void far *p);
extern void far varInit(void far *p);
                             /* the (p) add sp,4 init 0x1238 */
extern void far varListInit(void far *lst);
                             /* the (ofs) add sp,4 list init 0x1254 */
extern void far varRelease2(void far *lst, WORD two);
                             /* the (lst, 2) add sp,6 release */
extern WORD far varFetch(void far *p);
                             /* the (p) add sp,4 word fetch 0x1383 */
extern void far varNameInit(void far *p, void far *name, LONG zero,
                            WORD len);
                             /* 0x136e-0x1380 (name-pair, 0, di, p)
                              * add sp,0xc */
extern void far varElemInit(void far *elem, void far *res);
                             /* 0x13e6-0x13f3 (elem, res) add sp,8 */
extern void far varListPut(void far *lst, WORD val);
                             /* 0x1441-0x1455 (lst, ss:&local) add sp,8
                              * - the ss-relative store cell */
extern void far arrRaise(void far *msg);
                             /* the ds:0x28ee class-raise lcall (fn64's
                              * sibling; masked) */

#define gInstCount (*(LONG near *)0x10)

void far * far VarElemBuild(void far *p)         /* fn48, FUN_1128_120c */
{
    /* CHK(0) 0x1216 */
    if (p == (void far *)0L) {                   /* 0x121d */
        p = FarAlloc(0x40);                      /* 0x1224 */
        if (p == (void far *)0L)                 /* 0x1234 */
            return p;                            /* 0x1278 tail */
    }
    varInit(p);                                  /* 0x1238 */
    *(WORD far *)((char far *)p + 2) = 0;        /* 0x1249 */
    *(WORD far *)((char far *)p) = 0x1649;       /* 0x124f */
    varListInit((char far *)p + 0x20);           /* 0x1254 */
    varListInit((char far *)p + 0x30);           /* 0x1266 */
    gInstCount += 1;                             /* 0x1278 */
    return p;                                    /* 0x127e */
}

void far VarElemDtor(void far *p, WORD flag)     /* fn49 */
{
    register WORD si = flag;                     /* 0x129a */

    /* CHK(0) 0x1294 */
    gInstCount -= 1;                             /* 0x129d */
    if (p != (void far *)0L) {                   /* 0x12a3 */
        *(WORD far *)((char far *)p + 2) = 0;    /* 0x12ad */
        *(WORD far *)((char far *)p) = 0x1649;   /* 0x12b3 */
        varRelease2((char far *)p + 0x20, 2);    /* 0x12be shape (the
            * real form is the vt[+4] call es:[bx+4] 0x12c2-0x12cd) */
        varRelease2((char far *)p + 0x30, 2);    /* 0x12d0 */
        varRelease2((char far *)p + 0x20, 2);    /* 0x12e4 */
        varRelease2(p, 0);                       /* 0x12f8 */
        if (si & 1)                              /* 0x1308 */
            farFree(p);                          /* 0x130e */
    }
}

/* fn50 - VarSetData (EH). */
void far VarSetData(void far *p, WORD len, void far *name)
{
    void far *elem;           /* [bp-6] pair; parks [bp-0x28]/[bp-0x2e] */
    WORD state;               /* [bp-0x18] */
    WORD cnt, i;
    register WORD di = len;                      /* 0x1359 */

    /* CHK(0x2c) 0x134f; EH registration 0x135c */
    *(WORD far *)((char far *)p + 8) = di;       /* 0x1367 */
    varNameInit(p, name, 0L, di);                /* 0x136e */
    cnt = varFetch(p);                           /* 0x1383 */
    varListPut((char far *)p + 0xe, cnt);        /* 0x1391 shape */
    *(WORD far *)((char far *)p + 0x1e) = varFetch(p);  /* 0x13a5 */
    for (i = 0; ; i += 1) {                      /* 0x13ba/0x1459 */
        WORD more;
        more = *(WORD far *)((char far *)p + 0x1e) > i;
        if (!more)                               /* 0x145c */
            break;
        elem = FarAlloc(0x10);                   /* 0x13bf */
        if (elem != (void far *)0L) {            /* 0x13cf */
            state = 0xe;                         /* 0x13d3 */
            varFetch(p);                         /* 0x13d8 */
            varElemInit(elem, p);                /* 0x13e6 */
            gInstCount -= 4;                     /* 0x13f6 */
            state = 6;                           /* 0x13fd */
        }
        varListPut((char far *)p + 0x20,
                   (WORD)(unsigned long)(void far *)elem); /* 0x1410 */
        varFetch(p);                             /* 0x1430 */
        varListPut((char far *)p + 0x30, i);     /* 0x1441 */
    }
    varFetch(p);                                 /* 0x1464 */
}

/* fn51 - VarFindByName (116 B). */
void far * far VarFindByName(void far *p, WORD key)
{
    void far *res;            /* [bp-6] */
    WORD i;
    register WORD di = key;                      /* 0x1496 */

    /* CHK(4) 0x148c */
    res = (void far *)0L;                        /* 0x1499 */
    for (i = 0; ; i += 1) {                      /* 0x14a1/0x14de */
        WORD it;
        if (*(WORD far *)((char far *)p + 0x1e) <= i)  /* 0x14de */
            break;
        it = varFetch((char far *)p + 0x30);     /* 0x14a5 (movsx idx;
                                      * real form: fetch(this+0x30, si)) */
        if (it == di) {                          /* 0x14c1 */
            res = (void far *)varFetch(p);       /* 0x14c6 */
            break;                               /* 0x14db */
        }
    }
    return res;                                  /* 0x14e7 */
}
