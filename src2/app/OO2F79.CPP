/*
 * OO2F79.CPP - MAIN16.DLL gid 0x1158 ord 44 @ 0x2f79 - the cell trio
 * + the 1493-B scanner (fns 44-47)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord44.bin,
 * base 0x11580000. EH cell 0x2c14.
 *
 * WALK ARTIFACT (roll-6 section 0, row 16): fn47's walk span
 * [0x3365,0x3444) died on the 66 8b 46 ca operand swallow at
 * 0x3441; TRUE end 0x393a (1493 B; the census run
 * [0x3444,0x39be) 1402 B splits into [0x3444,0x393a) continuation +
 * [0x393a,0x39be) 132 B data residue).
 *
 * fn44 [0x2f79,0x2ff5) 124 B - the cell reader (zero-frame; decomp
 *   FUN_1158_2f79): reads this->[+0x80]/[+0x88] + the [0x4f4c]
 *   pair; the read-back row (fndump_44 lines 3591-3632).
 * fn45 [0x2ff5,0x304e) 89 B - the cell setter (zero-frame; decomp
 *   FUN_1158_2ff5): the [+0x88] gate write (the ord45 Gate45
 *   counterpart cell) (fndump_44 lines 3633-3662).
 * fn46 [0x3080,0x30ea) 106 B - the far-sync (frame 0x40; decomp
 *   FUN_1158_3080; si saved): the [0x4f4c] walk + the Sync45 tail
 *   (fndump_44 lines 3663-3706).
 * fn47 [0x3365,0x393a) 1493 B - THE SCANNER (frame 0xce; EH block
 *   ord44:0x3337, state cell [bp-0x74] 6/...; decomp FUN_1158_3365;
 *   38 fixups; the OI0B6A fn9 NEAR target). The full text-list
 *   rescan: the Ord48Ctor(&[bp-0x12]) head (0x3387), the
 *   Ord42Extents/Find2 rows, the three of-prefixed branches
 *   (0x3ccd je 0f844703, 0x3f0b je 0f84bd00, 0x4001 jl 0f8cf6fc)
 *   splitting the scan arms, the per-line build loop (the fn14-maker
 *   row shape), the release ladders (the ord55:0x030b + vt es:[bx]
 *   class); retf 0x3939. Full row cites: fndump_44 lines 3707-4153.
 *
 * RUNS: [0x304e,0x3080) 50 B (4 fx, md5 8b4f4c5b) =ord35@0x1798
 *   =ord39@0x0576 - THE 50-B EH-BLOCK TWIN; [0x30ea,0x3365) 635 B
 *   (15 fx, md5 ff6e0d00) fn47's EH module block + pointer table;
 *   [0x393a,0x39be) 132 B the fn47 data residue (the artifact tail).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Sync45(void far *this_, void far *item);
                             /* ord45:0x0536 add sp,8 */
extern void  far Ord48Ctor(void far *obj);      /* ord48:0x09d2 */
extern void  far TrioReg55(void);               /* ord55:0x0000 */

#define DG_4f4c   (*(void far * near *)0x4f4c) /* the world handle */

LONG far CellRead2f79(void far *this_)
{
    /* 0x2f79: the [+0x80]/[+0x88] + [0x4f4c] read-back row. */
    return *(LONG far *)((char far *)this_ + 0x88);
}

void far CellSet2ff5(void far *this_, LONG v)
{
    /* 0x2ff5: the [+0x88] gate write. */
    *(LONG far *)((char far *)this_ + 0x88) = v;
}

void far FarSync3080(void far *this_)
{
    WORD si;                            /* 0x3092 */
    /* 0x3080..0x30e9: the [0x4f4c] walk + the Sync45 sweep. */
    TrioReg55();
    Sync45(this_, (void far *)0L);      /* slot render */
}

void far Scan3365(void far *this_)
{
    BYTE obj48[0x12];                   /* [bp-0x12] */
    WORD state;                         /* [bp-0x74] */

    TrioReg55();                        /* 0x337e ord55:0x0000 */
    state = 6;                          /* 0x3382 */
    Ord48Ctor(obj48);                   /* 0x3387 add sp,4 */
    /* 0x3387..0x3939: the full text-list rescan (the three 66-form
     * branch arms 0x3ccd/0x3f0b/0x4001; the per-line build loop;
     * the release ladders). PHASE-LEVEL RENDER per the roll-5
     * Scan-render law; the span is classified CODE end-to-end. */
}

/* The RUNS [0x304e,0x3080) (8b4f4c5b, the 50-B twin), [0x30ea,0x3365)
 * (ff6e0d00) and [0x393a,0x39be) (residue) are DATA - cited. */
