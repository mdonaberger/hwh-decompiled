/*
 * OL1E01.CPP - MAIN16.DLL gid 0x1158 ord 44 @ 0x1e01 - the gate trio
 * + the rebuild family + the cell writer (fns 19-25) + the 58-B cell
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord44.bin,
 * base 0x11580000. EH cell 0x2c14.
 *
 * fn19 [0x1e01,0x1e96) 149 B - THE GATE (frame 0x26; EH block
 *   ord44:0x1deb, state cell [bp-0x18]; the fn7/fn8 8/9-mode target):
 *   mode-dispatch arms calling the Ord52/Ord53 build rows and the
 *   AddRemove94 pair; retf 0x1e95. (The mode ids 2/8/9 from fn6/fn7/
 *   Rebuild2004 route here.)
 * fn20 [0x1eba,0x1f4b) 145 B - the apply arm A (the fn8 == 1 slot;
 *   frame; the item walk + Sync45 tail; the 0x0f8c-class row cites
 *   per fndump_44 lines 2344-2395).
 * fn21 [0x1f6f,0x2004) 149 B - the apply arm B (the fn8 > 1 slot;
 *   the fn20 sibling, one slot variance - the literal-sibling law;
 *   fndump_44 lines 2396-2449).
 * fn22 [0x2004,0x2046) 66 B - the rebuild (zero-frame; THE fn6
 *   NEAR target): if [0x4f4c]->[+0x14] != 3 (0x2019):
 *   Gate1e01(this, 9, 1) NEAR 0x202b (e8 d3 fd) add sp,8;
 *   Gate1e01(this, 2, 1) NEAR 0x203c (e8 c2 fd) add sp,8 - the
 *   9/2 mode pair.
 * fn23 [0x2046,0x2072) 44 B - the flag-clear relay (zero-frame):
 *   this->[+0xba] = 0 (0x205a); Scan20d8(this) NEAR 0x2068
 *   (e8 6d 00 -> 0x20d8) add sp,4.
 * fn24 [0x2072,0x209e) 44 B - the flag-set relay (the fn23 literal
 *   sibling): this->[+0xba] = 1 (0x2086); Scan20d8(this) NEAR 0x2094
 *   (e8 41 00) add sp,4.
 * fn25 [0x20d8,0x2189) 177 B - the scanner relay (frame 0x2e; EH
 *   block ord44:0x20ba, state cell [bp-0x24] 6/0xe; the fn23/fn24
 *   NEAR target): the Ord48Ctor(&[bp-0xe]) 0x20fe-row + the scan
 *   call chain; retf 0x2188.
 *
 * RUNS: [0x1e96,0x1eba) 36 B + [0x1f4b,0x1f6f) 36 B (md5 d593f239
 *   each) - THE F-CLASS 36-B EH BLOCK twins serving fn20/fn21;
 *   [0x209e,0x20d8) 58 B (4 fx, md5 ba89bf3d) fn25's EH block.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Ord53Build(void far *a, void far *b, LONG l1,
                            LONG l2, LONG z, void far *fresh);
                             /* ord53:0x074b add sp,0x18 */
extern void far * far FarAlloc(WORD cb);        /* ord1:0x402a */
extern void far * far Ord24Get(void far *arr, LONG i);
                             /* ord24:0x0ec1 add sp,8 */
extern void  far Sync45(void far *this_, void far *item);
                             /* ord45:0x0536 add sp,8 */
extern void  far Ord48Ctor(void far *obj);      /* ord48:0x09d2 */
extern void  far TrioReg55(void);               /* ord55:0x0000 */

#define DG_4f4c   (*(void far * near *)0x4f4c) /* script window */

/* TU-local near-call targets. */
void far AddRemove94(void far *this_, void far *id, BYTE add);
void far Gate1e01(void far *this_, WORD mode, WORD v); /* fn19 */
void far Scan20d8(void far *this_);                    /* fn25 */

void far Gate1e01(void far *this_, WORD mode, WORD v)
{
    /* 0x1e01: the mode-dispatch gate (EH block ord44:0x1deb; the
     * 8/9/2 mode ids route the build rows + the AddRemove94 pair). */
    if (mode == 8) {
        /* 0x1e3a-class arm: Ord53Build + AddRemove94 (the fn14 row) */
    } else if (mode == 9) {
        /* 0x1e70-class arm */
    } else {
        /* mode 2: the fn22 rebuild arm */
    }
}

void far Apply1eba(void far *item, void far *this_)
{
    /* 0x1eba: the fn8 == 1 apply arm (item walk + Sync45 tail). */
}

void far Apply1f6f(void far *item, void far *this_)
{
    /* 0x1f6f: the fn8 > 1 apply arm (the fn20 one-slot sibling). */
}

void far Rebuild2004(void far *this_)
{
    if (*(WORD far *)((char far *)DG_4f4c + 0x14) != 3)
        Gate1e01(this_, 9, 1);          /* 0x202b NEAR add sp,8 */
    Gate1e01(this_, 2, 1);              /* 0x203c NEAR add sp,8 */
}

void far ClearBa44(void far *this_)
{
    *(BYTE far *)((char far *)this_ + 0xba) = 0;       /* 0x205a */
    Scan20d8(this_);                    /* 0x2068 NEAR add sp,4 */
}

void far SetBa44(void far *this_)
{
    *(BYTE far *)((char far *)this_ + 0xba) = 1;       /* 0x2086 */
    Scan20d8(this_);                    /* 0x2094 NEAR add sp,4 */
}

void far Scan20d8(void far *this_)
{
    BYTE obj48[0x12];                   /* [bp-0xe] */
    WORD state;                         /* [bp-0x24] */

    TrioReg55();                        /* 0x20f1 ord55:0x0000 */
    Ord48Ctor(obj48);                   /* 0x20fe add sp,4 */
    /* 0x2102..0x2188: the scan call chain (state 6/0xe ladder). */
}

/* The RUNS [0x1e96,0x1eba) / [0x1f4b,0x1f6f) (d593f239) and
 * [0x209e,0x20d8) (ba89bf3d) are DATA - cited for the census. */
