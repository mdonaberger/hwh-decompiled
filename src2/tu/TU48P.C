/*
 * TU48P.C - the ord-48 +18 in-frame-temp probe TU (ticket 003-tuscope,
 * org run 20261024-1000, lane TUScope).  STAGED OUT OF THE MAIN LINKS:
 * nothing here is listed by S27CUT-A.RSP; the file compiles only inside
 * the TU48 standalone mini-link (src2/tu/README.md = the full spec).
 * One source, four RSPs, four suffix-renamed OBJs (the CMPW2V* variant
 * pattern): TU48P.OBJ (the main tuple), TU48Z.OBJ (-Z), TU48O.OBJ
 * (-O-), TU48G.OBJ (-G).
 *
 * THE QUESTION (001-wire36 root cause, ledgered permanent-with-
 * mechanism in src2/app/O48TW9N.C): the target's TW9 allocates BCC's
 * unnamed int->double conversion temp IN-FRAME at [bp-0x0c] between
 * the doubles and folds store->fild (direct `9b df 46 f4`, frame
 * 0x22); our BCC (-O -Z-, both 4.02 and 4.52) allocates the temp
 * BELOW-FRAME at [bp-frame-2] and re-spills every conversion
 * (`mov ax,[bp-0xc]` / `mov [bp-0x26],ax` / `fild [bp-0x26]`,
 * 3 x +6 B, frame 0x24 -> the +18).  Every reachable lever is
 * tool/boot-disproven or law-refused; the ledger re-opens only on a
 * NEW compile-flag datum (O48Iterate round 1 = -Z, predicted floor
 * +9, unbooted) or the round-2 in-frame-temp investigation - which is
 * what this probe IS: six source shapes x four flag rows in ONE boot.
 *
 * ROWS (each fn is one shape; measurements are per-fn, OBJ-side):
 *   P0  CONTROL - the exact TW9 FP-band microcosm: named int cvt
 *       between the doubles, the three conversion idioms (diff store,
 *       named reload, far-field reload + fdivp/ftol).  Prediction
 *       (main tuple): 3 spill triples `8b 46 xx / 89 46 xx / 9b df
 *       46 xx`, temp at [bp-frame-2], frame byte ~0x16; replicates
 *       the session-35 verdict at micro scale (the A/B anchor).
 *   P1  UNNAMED - no cvt local; conversions direct from expressions.
 *       Prediction: same below-frame temp, the slot-drift class
 *       (session-34 law at micro scale; second anchor).
 *   P2  BLOCK-SCOPE - cvt inside a nested block between the doubles'
 *       uses.  THE round-2 candidate: BCC's scope-aware allocation is
 *       unmeasured in this repo; ANY in-frame fild here is the datum.
 *   P3  CVT-LAST - cvt declared after both doubles (reverse-decl puts
 *       it at the frame bottom, adjacent to where the below-frame
 *       temp goes).  Tests the adjacency-fusion hypothesis class.
 *   P4  CVT-FIRST - cvt declared before the doubles.  Tests whether
 *       the temp slot tracks the conversion SITE vs the decl run.
 *   P5  SINGLE-USE - cvt written once, read once.  Tests whether the
 *       redundancy/dead-store class (not the allocator) is the
 *       elision's gate.
 * FLAG ROWS (same source recompiled; gate only the P0-class fn):
 *   TU48Z.RSP  -Z   : class-E law - reload suppressed, store remains;
 *                     predicted 3 x `89 46 xx / 9b df 46 xx` (+9 floor).
 *   TU48O.RSP  -O-   : the -O/-O1/-O- MO1C36 A/B showed tiny deltas on
 *                     a C++ TU; this is the cheap C-TU elision test.
 *   TU48G.RSP  -G    : speed-codegen datum; never measured in-repo
 *                     (the ledger's "NEW compile-flag datum" class).
 *
 * EMISSION LAW (the parks-refusal corollary): every FP op under -f
 * must keep its FI*RQQ hint row.  Gate: hint count + t1 multiset
 * unchanged across ALL rows; any loss = INVALID, never a verdict.
 * t1 law (boot-proven, O48F3N/O48TW9N): ss:[bp+d8] ops -> t1=5,
 * ES:[bx+d8] stores -> t1=4, the NOP-FWAIT pads -> t1=6.
 *
 * PREDICTIONS (OBJ-side, main tuple unless stated):
 *   - every fn: F_CHKSTK@ st3 call (-N), locals>0; P0..P5 all cast
 *     (int)<-double -> F_FTOL@ st3 calls; the FI*RQQ family extdefs
 *     per the addressing law above; segs=1 per OBJ (TUCODA only;
 *     the S27CUT seg_test gate) - _DATA never materializes (-zR_DATA,
 *     no data); NO st2/st5 records anywhere in the probe (no address
 *     constants - keeps the NE census one-class).
 *   - P0: spill3 x3, frame b8 16 00 (boot-adjudicated; the pad byte
 *     may flip 0x16/0x18 - the SHAPE predicates gate, not the byte).
 *   - P1: spill3 x3 with the temp slot below a +2-drifted named run.
 *   - P2..P5: OPEN - that is the measurement.
 *   - TU48Z: spill2 x3, frame unchanged vs P0.
 *   - TU48O/TU48G: OPEN.
 * VERDICT (README.md): any row rendering DIRECT filds (spill3=0,
 * spill2=0, `9b df 46 xx` x3, hints intact) = CLOSE-FOUND -> the
 * lever graduates to a full-TW9 A/B; all rows spilling = NO-LEVER
 * (round-2 closes negative with boot evidence); missing OBJs / hint
 * loss / segs!=1 = INVALID.
 *
 * RENAMING: fns are named via the TUV* macros so the four RSPs can
 * link side by side without duplicate publics; symbol strings differ,
 * code bytes do not.  The suffix convention: P* = main tuple, Z* =
 * -Z, O* = -O-, G* = -G (e.g. TU48Z.OBJ carries Z0..Z5).
 */

#if defined(TUVZ)
#define FN(n) Z##n
#elif defined(TUVO)
#define FN(n) O##n
#elif defined(TUVG)
#define FN(n) G##n
#else
#define FN(n) P##n
#endif

void far FN(0)(int a, int b, int c, int far *out)
{
    double dx;
    int cvt;
    double dy;
    int r;

    cvt = b - a;            /* site 1: the named diff store */
    dx = cvt;               /* conversion 1 (reload idiom) */
    cvt = c;                /* site 2: named store */
    dy = cvt;               /* conversion 2 */
    cvt = *out;             /* site 3: far-field load */
    r = (int)(dx / cvt);    /* conversion 3 + fdivp + ftol */
    out[1] = r;
}

void far FN(1)(int a, int b, int c, int far *out)
{
    double dx;
    double dy;
    int r;

    dx = b - a;             /* conversions direct from expressions */
    dy = c;
    r = (int)(dx / (*out)); /* far read feeds conversion 3 */
    out[1] = r;
}

void far FN(2)(int a, int b, int c, int far *out)
{
    double dx;
    double dy;
    int r;

    {
        int cvt;            /* block-scoped between the doubles' uses */

        cvt = b - a;
        dx = cvt;
        cvt = c;
        dy = cvt;
        cvt = *out;
        r = (int)(dx / cvt);
    }
    out[1] = r;
}

void far FN(3)(int a, int b, int c, int far *out)
{
    double dx;
    double dy;
    int r;
    int cvt;                /* declared LAST: reverse-decl frame bottom */

    cvt = b - a;
    dx = cvt;
    cvt = c;
    dy = cvt;
    cvt = *out;
    r = (int)(dx / cvt);
    out[1] = r;
}

void far FN(4)(int a, int b, int c, int far *out)
{
    int cvt;                /* declared FIRST: top slot */
    double dx;
    double dy;
    int r;

    cvt = b - a;
    dx = cvt;
    cvt = c;
    dy = cvt;
    cvt = *out;
    r = (int)(dx / cvt);
    out[1] = r;
}

void far FN(5)(int a, int b, int c, int far *out)
{
    double dx;
    double dy;
    int cvt;
    int r;

    cvt = b - a;            /* the only write; conversion 1 the only read */
    dx = cvt;
    dy = c;                 /* conversions 2/3 read no named slot */
    r = (int)(dx / (*out));
    out[1] = r;
}
