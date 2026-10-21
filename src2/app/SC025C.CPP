/*
 * SC025C.CPP - MAIN16.DLL gid 0x10f0 ord 31 @ 0x025c - the thing-tag
 * dispatch (decomp FUN_10f0_025c) + its switch tables (run42)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord31.bin
 * (3763 B, MD5 d756d71ec357785f155247785b597978), capstone CS_MODE_16,
 * base 0x10f00000.
 *
 * Bytes [0x025c,0x038d) 305 B, decomp FUN_10f0_025c
 * (main16_raw.c:18442; the ONLY 10f0 defs are 025c + 04c1). Params:
 * 6 - LONG tag [bp+6], then 5 words ([bp+a]/[bp+c]/[bp+e] passed
 * through; si=[bp+0xa], di=[bp+0xc] cached 0x0270-0x0275).
 * App band, NON-EH (no state cell, no registration trio).
 *
 * Flow: FarAlloc(4) 0x0266-0x0285 -> the 4-B result cell; null ->
 * report(ds:0x210a) lcall 0x0295-0x029e (add sp,4); tag = [bp+6]
 * dword 0x02a1-0x02a7; 7-way tag scan: cx=7, bx=0x38d (the TABLE at
 * run42), `mov eax,cs:[bx]; cmp eax,[bp-0x12]` loop 0x02a9-0x02bc;
 * hit -> `add cx,cx; add bx,cx; jmp cs:[bx+0xe]` 0x02c0-0x02c7 (the
 * arm table at run42+0x1c = 7 words fa/f0/e6/d2/dc/c8/0304, all
 * inside this fn). Arms 0x02c8..0x030c: ret = the 7 globals
 * [0x5068]/[0x506c]/[0x5070]/[0x5074]/[0x5078]/[0x507c]/[0x5080]
 * ('ACTR','ROLE','SCNE','POSE','ACTN','EXPR','HBBY' tag order per
 * run42); miss -> ret = 0 0x030e.
 * ret != 0 -> the shared dispatch: push [bp+0x12],[bp+0x10],[bp+e],
 * di,si,dword[bp+6]; lcall es:[bx+0x4a8] via word [0x4f0c]
 * 0x031f-0x0336 (add sp,0xe - 6 args + the dword tag = 14 B; the
 * ord-25 AD1730 dispatch cell); store dx:ax -> the result cell
 * 0x033a-0x0341; if cell != 0: helper(cell, 0) lcall 0x0353-0x035f
 * (add sp,8 - 2 dwords). ret == 0 -> the SAME dispatch again
 * 0x0369-0x0381 (the byte-real doubled dispatch, both arms emit).
 * Return ax (the result word) 0x0384 tail; pop di/si epilogue.
 *
 * DATA [0x038d,0x03b7) 42 B (run42, all compiler-emitted): 7 tag
 * dwords 'ROLE','SCNE','POSE','ACTN','EXPR','ACTR','HBBY' at 0x038d
 * + 7 arm words (fa 02 f0 02 e6 02 d2 02 dc 02 c8 02 04 03) at
 * 0x03a9. Emits from this module's switch tables - not authored data.
 *
 * FLAG (the TT025C NO-PLACEMENT class, probecompile-2026-10-21 §4):
 * the target's tag match is a LINEAR COMPARE-LOOP (cx=7; `mov eax,
 * cs:[bx]`/cmp/`loop` 0x02a9-0x02bc; hit -> add cx,cx + jmp
 * cs:[bx+0xe]), NOT a BCC switch jump table. The C `switch` below
 * renders the same tag->arm mapping but expects the collapse mode
 * TT025C showed (switch emitted as a table jump, 894 vs 561 B, no
 * placement); the byte-right source shape is the open cell.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(fp))
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif

extern void far * far FarAlloc(WORD cb);   /* FUN_1000_402a */
extern void far farReport4(void far *msg);
                             /* (ds:0x210a) 2-dword lcall 0x0295;
                              * add sp,4 (?-name, the null-alloc
                              * reporter cell) */
extern WORD far thingHelper8(void far *a1, void far *a2);
                             /* 0x034b-0x035f: copies [bp-0xa] pair to
                              * [bp-0xe], then pushes words f4/f2/fc/fa
                              * (two far values: the [bp-0xa] cell pair
                              * and its copy); add sp,8; (?-name, the
                              * exact p1/p2 split is a frame-map cell
                              * for the compile window) */
extern WORD far api4a8(WORD a2, WORD a3, WORD a4, WORD a5, WORD a6,
                       LONG tag);
                             /* the [0x4f0c]+0x4a8 dispatch cell
                              * 0x031f-0x0336/0x0369-0x0381; callee
                              * pops 0xe (rendered __pascal - the
                              * no-add-sp spelling) */

/* the 7 thing globals (raw DS offsets; the DGROUP base is fixup-masked
 * in the target). The run42 arm table maps tags to slots NON-sequentially
 * (byte-cited: arms fa/f0/e6/d2/dc/c8/0304 for ROLE/SCNE/POSE/ACTN/
 * EXPR/ACTR/HBBY), so the names are offsets, not tags. */
#define g5068 (*(void far * far *)0x5068)   /* 0x02c8: 'ACTR' arm */
#define g506c (*(void far * far *)0x506c)   /* 0x02d2: 'ACTN' arm */
#define g5070 (*(void far * far *)0x5070)   /* 0x02dc: 'EXPR' arm */
#define g5074 (*(void far * far *)0x5074)   /* 0x02e6: 'POSE' arm */
#define g5078 (*(void far * far *)0x5078)   /* 0x02f0: 'SCNE' arm */
#define g507c (*(void far * far *)0x507c)   /* 0x02fa: 'ROLE' arm */
#define g5080 (*(void far * far *)0x5080)   /* 0x0304: 'HBBY' arm */

WORD far ThingDispatch(LONG tag, WORD a2, WORD a3, WORD a4, WORD a5,
                       WORD a6)
{
    void far *cell;               /* [bp-0xa]/[bp-8] = the 4-B cell */
    void far *ret;                /* [bp-6] dword 0x0276 */
    WORD     arm;

    /* CHK(0x10) frame @ 0x0266 (the 4-B cell + 2 si/di saves) */
    cell = FarAlloc(4);                        /* 0x0266-0x0285 */
    if (cell == (void far *)0L)                /* 0x028e */
        farReport4(MK_FP(0, 0x210a));          /* 0x0295-0x029e */
    arm = 0;
    switch (tag) {                             /* 0x02a9-0x02c7 */
    case 0x454c4f52: ret = g507c; break;       /* 'ROLE' -> 0x02fa */
    case 0x454e4353: ret = g5078; break;       /* 'SCNE' -> 0x02f0 */
    case 0x45534f50: ret = g5074; break;       /* 'POSE' -> 0x02e6 */
    case 0x4e544341: ret = g506c; break;       /* 'ACTN' -> 0x02d2 */
    case 0x52505845: ret = g5070; break;       /* 'EXPR' -> 0x02dc */
    case 0x52544341: ret = g5068; break;       /* 'ACTR' -> 0x02c8 */
    case 0x59524248: ret = g5080; break;       /* 'HBBY' -> 0x0304 */
    default:         ret = (void far *)0L; break;  /* 0x030e */
    }
    (void)arm;
    if (ret != (void far *)0L) {               /* 0x0318 */
        api4a8(a2, a3, a4, a5, a6, tag);       /* 0x031f-0x0336 */
        *(void far * far *)cell = ret;         /* 0x033a-0x0341 */
        if (cell != (void far *)0L)            /* 0x0344 */
            return thingHelper8(cell, ret);    /* 0x034b-0x035f (see the
                                                * extern note) */
    } else {
        api4a8(a2, a3, a4, a5, a6, tag);       /* 0x0369-0x0381 */
    }
    return 0;               /* the epilogue's ax rides the last call */
}
