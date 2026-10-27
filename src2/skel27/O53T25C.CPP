/*
 * O53T25C.CPP - MAIN16.DLL ord-53 band-ladder PILOT TU (ticket
 * 002-m16-tu exact-resume step 3, org run 20261024-1800, lane BccPilot).
 * The O53_025C cell span [0x025c,0x04d4) (632 B, iso md5 of the span
 * b810be44073d2b1b4154ef628b08c339) + fn4's cs jump table
 * [0x04d4,0x04e8) (20 B = the O53_04D4 cell head, emitted because fn4's
 * switch lives here).  Byte truth: src2/skel27/O53_025C.ASM (obj_gate
 * 0-drift) + iso seg 53; this TU is the BCC -WD re-render of that
 * band, compiled via the CMPWIN6 window and dry-gated host-side by
 * o53_band_gate.py BEFORE any CUT link.
 *
 * THE FOUR MISSING ROWS (fixdiff --ord 53, span-filtered):
 *   soff=0x025d/0x02f1/0x034a/0x047e  OFFSET alg=0 add=0 tgt=57:38cc
 * - the -WD prologue DS-load imm of each fn.  OBJ species (measured on
 * PERROR.OBJ, the boot-validated law): FIXUPP loc=2 (16-bit base),
 * frame=GRPDEF(DGROUP), target=own-_DATA SEGDEF; LEDATA imm = 00 00;
 * TLINK renders NE st=OFFSET alg=0 add=0 -> (DGROUP, own _DATA base),
 * img ff ff.  Vendor anchor 57:38cc = the ZC1+1 zero-array anchor
 * (DG38CBT: exclusive src ord-53 consumers, 31 rows), i.e. the owning
 * vendor TU's _DATA BASE IN DGROUP.  This TU therefore defines
 * O53T25CZ (1025 zero bytes = the exclusive span [0x38cc,0x3ccd)) as
 * its _DATA so the same law resolves the anchor; the CUT-link wiring
 * that seats this _DATA at DGROUP 0x38cc (DG38CBT shrink [0x38cb,0x38cc)
 * + RSP order before DG3CCDT) is the CEO-owned tranche and is NOT
 * staged here.
 *
 * CALLING CONVENTION LAW (bytes-measured): far calls, CDECL push order
 * (right-to-left; far-ptr args = hi,lo word pair), caller-cleans
 * (add sp,N after every call).  The DS-relative literal loads
 * (ff 36 4e 4f etc.) carry no prefix = __ds, while the instance
 * counter (66 36 ff 06 10 00) is ss-relative = plain near under -ml.
 *
 * THE SAME-SEG CALL: Op53New -> Op53Mode compiles as 9a + POINTER
 * fixup (span 4) against the callee pubdef; TLINK's same-segment
 * rewrite renders the target form 90 0e e8 + rel16 (-1 B), which is
 * what the iso shows at 0x02c6.  The dry gate simulates this single
 * transformation.
 *
 * THE VT STORE LAW (boot-2 measured): FP_SEG-style decomposition
 * materializes the far const as a loc2+loc5 pair - the vendor bytes
 * are a DIRECT far-pointer-constant store (seg = the st2+add base
 * fixup, off = the offset fixup that TLINK link-resolves to the
 * literal 0x09af, i.e. the definer's seg-53 offset; the tranche seats
 * O53_09a7's definer accordingly).  Both vt writes are therefore the
 * plain assignment `*(void far * far *)p = &O53_09a7;`.
 *
 * THE -O- ROW (boot-2 measured): under -O BCC merges fn4's ten
 * constant switch arms into 3 (and shrinks the band); the vendor's
 * ten UNMERGED arms say this TU compiled WITHOUT -O.  The window
 * compiles BOTH tuples in one boot (the TU48 A/B pattern):
 * O53T25C.OBJ (main -O tuple) and O53T25CO.OBJ (-O-); the gate runs
 * on whichever matches.
 *
 * Extern spellings follow the draft-corpus convention O<seg>_<off>
 * (EXT27.CPP law).  FarAlloc/FarFree resolve to the existing stub
 * publics; the remaining O* externs are the documented stub-set
 * extension for the tranche lane.  The two m16tail-minted publics
 * (@Op53_02f0$qnv / @Op53_0349$qnv) are NOT emitted here: the mint
 * demand came from the TASM cells' EXTRN cross-references, which this
 * TU replaces (absolute seg:off records need no publics); any still-
 * live consumer re-binds via the tranche.
 *
 * BOOT-12 (CMPWIN6 boot-4 gate, fn-anchored walk, all rc=1 cited in
 * readout 023-bccpilot-4): four C-reachable families closed here.
 *   C  fn1 gCnt -= 1 -> += 1      (ff /1 vs vendor ff /0, INC law)
 *   L  DS4C4F -> DS4F4C (0x4f4c)  (7 push sites, 2 B swap each)
 *   C2 fn2 (WORD)p -> p != 0L     (83 7e 06 00 vs vendor 66 83 ...;
 *                                  A-obj fn2 = 0 diffs proves form)
 *   D  O52_0325 0L -> 0 (WORD)    (66 6a 00/add sp,8 -> 6a 00/
 *                                  add sp,6, incl. jz disp 33->32)
 * Net length delta 0 (C2 +1, D -1).  Families UNREACHABLE from C,
 * left untouched here: A (pop cx vs add sp,2 cleanups, boot-4: every
 * flag row), H (fn3 per-arm `add sp,N; jmp` tails - BCC cross-jumps
 * them under -O AND -O-, CO-obj measured), G (fn4 constant-arm fold,
 * boot-3: both rows), I (case9 arg-temp leak 04/0a vs exact 06/08).
 * The -O flag STAYS: -O- loses the fn1 jz form (75 02 eb 56) and
 * grows an eb 00 the vendor lacks (CO-obj), while H/G merge either
 * way.  The A-file carries the asm corridor for A/H/G/I.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;   /* windows.h LONG: signed long (the dword args) */
typedef unsigned long  ULONG;

#define gCnt    (*(ULONG __ss *)0x10)   /* boot-9: the vendor dec = 66 36 ff (SS-prefixed); plain near rendered prefix-free (DS) */
/* BOOT-12 (CMPWIN6 boot-4 gate, fn-anchored walk): the vendor's second
 * DS literal is 0x4f4c, NOT 0x4c4f - the old DS4C4F spelling was a
 * digit transposition.  Vendor pushes, all seven sites (arms 0/1 tail,
 * 2, 7, 8, 5, 6, case9): ff 36 4e 4f / ff 36 4c 4f = [0x4f4e] then
 * [0x4f4c]; the literal cluster is the consecutive word run
 * 0x4f4c/0x4f4e/0x4f50/0x4f52.  Byte-identical length (2 B swap). */
#define DS4F4C  (*(WORD __ds *)0x4f4c)
#define DS4F4E  (*(WORD __ds *)0x4f4e)
#define DS4F50  (*(WORD __ds *)0x4f50)
#define DS4F52  (*(WORD __ds *)0x4f52)

extern void far * far FarAlloc(WORD cb);            /* 1000:402a */
extern void       far FarFree(void far *p);         /* 1000:3f8a */
extern void       far O52_025c(void far *p, LONG z, WORD a, WORD b,
                               LONG c, LONG d);     /* 1034:025c */
extern void       far O52_0325(void far *p, WORD z);/* 1034:0325 (boot-8/boot-12: the vendor pushes WORD 0 = 6a 00, not a dword; cleanup = add sp,6) */
extern void       far O50_1657(WORD w4, WORD w3, WORD k, WORD f10);
extern void       far O50_0c38(WORD w3, WORD w2, WORD f10);
extern void       far O50_11e5(WORD w3, WORD w2, WORD f10);
extern void       far O50_1220(WORD w3, WORD w2, WORD f10);
extern void       far O50_125b(WORD w3, WORD w2, WORD f10);
extern void       far O50_12a0(WORD w3, WORD w2, WORD f10);
extern void       far O40_25e6(WORD w2, WORD w1);
extern void       far O40_260d(WORD w2, WORD w1);
extern void far * far O40_0cad(WORD w3, WORD w2, WORD w1);
extern WORD       far O10_0895(void);
extern void far * far O50_1419(WORD w2, WORD w1, void far *r);
extern void       far O53_09a7(void);               /* the vt SEG target */

WORD far Op53Mode(WORD n);  /* fn4, defined LAST so BCC emits it at 0x047d */

/* the DGROUP _DATA anchor: the exclusive zero span [0x38cc,0x3ccd) */
static char O53T25CZ[1025] = { 0 };

/*
 * fn1 @0x025c (148 B) - alloc-fill ctor: null this -> FarAlloc(0x1b),
 * 10-word call (p as hi,lo, 0L, a, b, c, d), vt pair write
 * (+2 = SEG O53_09a7 with the st2+add SEG fixup, +0 = 0x09af literal),
 * +0x19 = e, Op53Mode(field@0x19) -> cwde -> +0x10 (dword), +0x14 = 0,
 * gCnt += 1, return p.  gCnt (66 36 ff 06 10 00) = the ss:[0x10]
 * instance counter; the jz on alloc failure shares the tail.
 */
void far * far Op53New(LONG p, WORD a, WORD b, LONG c, LONG d, WORD e)
{
    if (p == 0L) {
        if ((p = (LONG)FarAlloc(0x1b)) == 0L)
            goto tail;               /* or ax,dx / jz tail - the vendor layout */
    }
    O52_025c((void far *)p, 0L, a, b, c, d);
    *(void far * far *)((char far *)p) = &O53_09a7;   /* vt: seg fixup(st2+add) + off -> 0x09af at link */
    *(WORD far *)((char far *)p + 0x19) = e;
    *(ULONG far *)((char far *)p + 0x10) =
        (ULONG)(int)Op53Mode(*(WORD far *)((char far *)p + 0x19));
    *(BYTE far *)((char far *)p + 0x14) = 0;
tail:
    gCnt += 1;   /* BOOT-12 (boot-11 law applied here): the vendor fn1
                  * counter op = ff /0 = INC (the ctor counts UP);
                  * `-= 1` rendered ff /1 (66 36 ff 0e 10 00), one
                  * mod-reg byte off the vendor 66 36 ff 06 10 00. */
    return (void far *)p;
}

/*
 * fn2 @0x02f0 (89 B) - release: register flag = f (push si), gCnt -= 1,
 * DWORD null test on p (66 83 7e 06 00 - BOOT-12), the same vt pair
 * write, O52_0325(p, 0) with a WORD zero (6a 00, cleanup add sp,6 -
 * BOOT-12), FarFree(p) iff flag & 1 (test si,1; the jz
 * shares the pop-si epilogue, skipping the add sp,4).
 */
void far Op53Free(void far *p, WORD f)
{
    register WORD flag = f;

    gCnt -= 1;
    /* BOOT-12: the vendor null test = the DWORD form `66 83 7e 06 00`
     * (boot-11 decode, A-obj fn2 = 0 diffs with this spelling); the
     * old `(WORD)p` cast rendered the WORD form 83 7e 06 00 (one byte
     * short).  The O52_0325 zero rides as WORD (`6a 00`, cleanup
     * add sp,6) per the boot-8 law - `0L` pushed a dword (66 6a 00 +
     * add sp,8). */
    if (p != 0L) {                   /* jz epilog when null - the vendor polarity */
        *(void far * far *)((char far *)p) = &O53_09a7;   /* vt: seg fixup(st2+add) + off -> 0x09af at link */
        O52_0325(p, 0);
        if (flag & 1)
            FarFree(p);
    }
}

/*
 * fn3 @0x0349 (288 B + the 20-B cs table at 0x0469) - dispatch:
 * switch (field@0x19 - 1), ten cases, default -> epilogue.  Arm source
 * order 0,1,2,3,4,7,8,5,6,9; arms 0/1 share the push-f10 + call tail
 * (the eb 09 over the push-0).  case9 is the nested far-call arg:
 * O50_1419(w, w, O40_0cad(w, w, (WORD)O10_0895())) - the vendor bytes
 * leak one word of the inner call's arg temp (add sp,4 after the inner,
 * add sp,0xa after the outer); if this render does not reproduce the
 * leak, that is a gate diff, not a re-derivation.
 */
void far Op53Switch(void far *p)
{
    switch (*(WORD far *)((char far *)p + 0x19) - 1) {
    case 0:
        O50_1657(DS4F4C, DS4F4E, 1,
                 *(WORD far *)((char far *)p + 0x10));
        break;
    case 1:
        O50_1657(DS4F4C, DS4F4E, 0,
                 *(WORD far *)((char far *)p + 0x10));
        break;
    case 2:
        O50_0c38(DS4F4C, DS4F4E,
                 *(WORD far *)((char far *)p + 0x10));
        break;
    case 3:
        O40_25e6(DS4F50, DS4F52);
        break;
    case 4:
        O40_260d(DS4F50, DS4F52);
        break;
    case 7:
        O50_11e5(DS4F4C, DS4F4E,
                 *(WORD far *)((char far *)p + 0x10));
        break;
    case 8:
        O50_1220(DS4F4C, DS4F4E,
                 *(WORD far *)((char far *)p + 0x10));
        break;
    case 5:
        O50_125b(DS4F4C, DS4F4E,
                 *(WORD far *)((char far *)p + 0x10));
        break;
    case 6:
        O50_12a0(DS4F4C, DS4F4E,
                 *(WORD far *)((char far *)p + 0x10));
        break;
    case 9:
        O50_1419(DS4F4C, DS4F4E,
                 O40_0cad(DS4F50, DS4F52, (WORD)O10_0895()));
        break;
    }
}

/*
 * fn4 @0x047d (87 B, defined last) - near-called from Op53New only
 * (push-cs/call-near after TLINK's same-seg rewrite).  Ten DISTINCT
 * arms in source order 0,1,2,3,4,7,8,5,6,9 (the vendor arm chain is
 * unmerged); dx values from the fn4 jump table [0x04d4,0x04e8):
 * case->dx = 0:3 1:3 2:3 3:0 4:0 5:2 6:2 7:3 8:3 9:2.  The default
 * (ja 0x4ce) returns whatever dx holds at entry.
 */
WORD far Op53Mode(WORD n)
{
    WORD dx;

    switch (n - 1) {
    case 0: dx = 3; break;
    case 1: dx = 3; break;
    case 2: dx = 3; break;
    case 3: dx = 0; break;
    case 4: dx = 0; break;
    case 7: dx = 3; break;
    case 8: dx = 3; break;
    case 5: dx = 2; break;
    case 6: dx = 2; break;
    case 9: dx = 2; break;
    }
    return dx;
}
