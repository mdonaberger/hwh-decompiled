/*
 * OM22E2.CPP - MAIN16.DLL gid 0x1158 ord 44 @ 0x22e2 - the big gate
 * trio (fns 26-28: the 287-B EH writer + the 144-B cell gate + the
 * 1323-B relay monster)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord44.bin,
 * base 0x11580000. EH cell 0x2c14.
 *
 * WALK ARTIFACTS (roll-6 section 0, rows 14-15): fn26's walk span
 * [0x22e2,0x2306) died on the c6 46 cb disp8 swallow at 0x2303;
 * TRUE end 0x2401 (287 B - the census run [0x2306,0x2401) 251 B is
 * wholly continuation). fn28's walk span [0x24f1,0x2619) died on
 * 89 46 c8 at 0x2617; TRUE end 0x2a1c (1323 B - the census run
 * [0x2619,0x2a1c) 1027 B is wholly continuation).
 *
 * fn26 [0x22e2,0x2401) 287 B - the EH writer (frame 0x38; EH block
 *   ord44:0x22c4, state cell; si/di saved): the four-state ladder
 *   body (one c6 46 cb 00 state store per arm - THE SWALLOWED
 *   BYTES); the [bp+0xa]/[bp+0xc] pair walk with the Ord24Get +
 *   Sync45 sweep; retf 0x2400.
 * fn27 [0x2401,0x2491) 144 B - THE CELL GATE (zero-frame; decomp
 *   FUN_1158_2401; the fn3/OG0048 NEAR target with the 0x0286 nop
 *   pad): reads this->[+0x80]/[+0x7f] cells and the [bp+0xa] flag;
 *   sets the [0x92]/[0x91] pair per arm; the Gate-2401 slot EVERY
 *   fn3/fn6/fn8/fn9 tail-calls.
 * fn28 [0x24f1,0x2a1c) 1323 B - the relay monster (frame 0x3e; EH
 *   block ord44:0x24bb, state cell [bp-0x38] 6; decomp
 *   FUN_1158_24f1; the four of-prefixed branches 0x251e je 0f84de04,
 *   0x2532 je 0f848401, 0x2567 jne 0f854f01, 0x2574 jne 0f858700
 *   split the arms). Phases: A (0x250e..0x2617) the [bp+8] object
 *   read + the first sweep; B (0x2619..0x2a1b, the folded run) the
 *   five-phase pair walk (the OH02EA-class per-item clear/apply
 *   arms with the ord45 Gate/Sync slots and the Relay10a0 pair);
 *   retf 0x2a1b. Full row cites: fndump_44 lines 2748-3173.
 *
 * RUNS: [0x2306,0x2401) FOLDED into fn26 (the artifact);
 *   [0x2491,0x24f1) 96 B (6 fx, md5 ea0f2f73) fn28's EH module
 *   block; [0x2619,0x2a1c) FOLDED into fn28.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far Ord24Get(void far *arr, LONG i);
                             /* ord24:0x0ec1 add sp,8 */
extern void  far Sync45(void far *this_, void far *item);
                             /* ord45:0x0536 add sp,8 */
extern void  far TrioReg55(void);               /* ord55:0x0000 */

/* TU-local slots (ON2A1C / OH02EA). */
void far Relay10a0(void far *this_, void far *pair, LONG key,
                   LONG a, LONG b);

void far Writer22e2(void far *this_, void far *a, void far *b)
{
    WORD state;                         /* the c6 46 cb cell */
    WORD si, di;

    TrioReg55();                        /* 0x22fa ord55:0x0000 */
    /* 0x2303..0x2400: the four-state ladder (each state store is a
     * c6 46 cb NN byte store - the roll-6 artifact row) + the
     * Ord24Get/Sync45 pair sweep over the [bp+0xa] selection. */
}

void far Gate2401(void far *this_, WORD v)
{
    /* 0x2401: the cell gate (decomp FUN_1158_2401). Reads the
     * [+0x80]/[+0x7f] cells + [bp+0xa]; sets [+0x92]/[+0x91] per
     * arm; the shared tail slot of fns 3/6/8/9 (add sp,6 callers). */
    if (v != 0) {                       /* 0x2430-class arm */
        *(BYTE far *)((char far *)this_ + 0x92) = 1;
    } else {
        *(BYTE far *)((char far *)this_ + 0x91) = 1;
    }
}

void far Relay1323(void far *this_, void far *obj)
{
    WORD state;                         /* [bp-0x38] */

    TrioReg55();                        /* 0x250a ord55:0x0000 */
    /* PHASE A 0x250e..0x2617: the [bp+8] object read + first sweep
     * (the 0x251e/0x2532 je 66-form arms). */
    /* PHASE B 0x2619..0x2a1b: the five-phase pair walk (the
     * 0x2567/0x2574 jne arms; the ord45 Gate/Sync slots + the
     * Relay10a0 pair - the OH02EA PHASE-C row shapes). */
}
