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
 *
 * BOOT-13 (CMPWIN6 boot-5 gate, iteration 6, readout 033-bccpilot-6):
 * boot-5 = the pure-C FLOOR, and it is measured, not assumed: fn1 96 /
 * fn2 0 / fn3 117 / fn4 19 = 232 pair-walk (27 blocks), of which the
 * REAL family sites are 4 (fn1) + 0 (fn2) + 9 (fn3) + 2 (fn4); the
 * rest is positional drift downstream of the -4/-22/-36 length
 * deltas.  All four residual families are C-unreachable under BOTH
 * rows (boot-4 CO-obj, readout 023): A1/A2 call cleanups render
 * pop-cx either way; H's per-arm `add sp,N; jmp` tails cross-jump
 * into shared stubs either way (-22 B); G's ten constant arms fold
 * to 3 either way (-36 B); I's case9 leak (vendor 04/0a, BCC exact
 * 06/08) has no C spelling.  fn2 is the one closed-C function (0
 * diffs).  This iteration therefore ports the PROVEN corridor render
 * (A-obj boot-5: rc=0, LEDATA 652, pair-walk 0) into this TU:
 * fn1/fn2/fn3/fn4 take the A-file code verbatim - opaque asm blocks
 * with vendor literals, the C switch keeping dispatch + the
 * [epi][tbl] placement, fn4's `jmp LCOMMON` short displacements
 * BCC-computed.  fn2's dec goes literal too: -O renders the __ss
 * cast WITH the SS prefix (boot-5 C-obj fn2 = 0 diffs measured) but
 * -O- renders it prefix-free (A boot-10) - the literal byte is
 * row-free.  The DS4F4C/4E/50/52 macros are gone; the literal
 * cluster 0x4f4c/0x4f4e/0x4f50/0x4f52 now lives in the fn3 arm
 * bytes.  Row-independence evidence on the boot-5 products (host
 * diff C-obj vs A-obj): fn1 prologue+test [0,0x017), fn2 whole,
 * fn3 dispatch (30 B), fn4 dispatch (25 B) IDENTICAL across -O and
 * -O-; fixup sets 50/50, differing only by the fn1/fn3/fn4 length
 * deltas.  PREDICTION: all four products (C -O+Vs / CO -O-+Vs /
 * CB -O- / A -O-) render identical LEDATA 652, rc=0, pair-walk 0,
 * 7 blocks (1 diff = the self-call form-check window + 6 linkres).
 * Lattice isolation on a falsified boot: CB vs A = transcription;
 * CO vs CB = the -Vs delta; C vs CO = the -O delta.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;   /* windows.h LONG: signed long (the dword args) */
/* BOOT-13 removals: the gCnt macro, the ULONG typedef and the
 * DS4F4C/4E/50/52 macros are gone with the C counter ops and the C
 * fn3 arms - fn1/fn2's counter bytes are literal asm now (fn1 tail
 * INC = 66 36 ff 06 10 00, fn2 DEC = 66 36 ff 0e 10 00; gCnt = the
 * ss:[0x10] instance counter, boot-9/boot-11), and the DS literal
 * cluster 0x4f4c/0x4f4e/0x4f50/0x4f52 lives in the fn3 arm bytes
 * (ff 36 4e 4f / ff 36 4c 4f = [0x4f4e] then [0x4f4c], ff 36 52 4f /
 * ff 36 50 4f = [0x4f52] then [0x4f50]). */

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

void far Op53Mode(WORD n);  /* fn4 (void: the return value rides AX via the
                               asm common; fn1 calls it through asm), defined
                               LAST so BCC emits it at 0x047d */

/* THE SEAT STRIP (035 §3.2, T3 wiring): the 1,025-zero _DATA anchor
 * moved OUT to the dedicated seat TU O53T25CZ.C [0x38cc,0x3ccd) -
 * a non-empty pilot _DATA mid-wave resolves every later-in-wave
 * 0-len frame >=0x3ccd and breaks the 27 post-pilot anchors (035
 * §3).  The pilot's own _DATA is now 0-LEN: its four ->57:38cc
 * prologue rows ride the seat law (first non-empty _DATA in the
 * DGROUP stream = the seat TU).  The prologue species (loc2,
 * GRPDEF frame, target own-_DATA segdef) is UNCHANGED at OMF
 * level: the 0-len segdef mints fine and link-resolves to the
 * seat base.  Former rows: */
/* static char O53T25CZ[1025] = { 0 };  (now in O53T25CZ.C) */

/*
 * fn1 @0x025c (148 B) - alloc-fill ctor: null this -> FarAlloc(0x1b),
 * 10-word call (p as hi,lo, 0L, a, b, c, d), vt pair write
 * (+2 = SEG O53_09a7 with the st2+add SEG fixup, +0 = 0x09af literal),
 * +0x19 = e, Op53Mode(field@0x19) -> cwde -> +0x10 (dword), +0x14 = 0,
 * gCnt += 1 (BOOT-11 INC ff /0), return p.  gCnt (66 36 ff 06 10 00)
 * = the ss:[0x10] instance counter; the jz on alloc failure shares
 * the tail.
 *
 * BOOT-13 port (readout 033): families A1/A2 are C-unreachable (boot-4:
 * BCC's cleanup for a consumed-result call renders `pop cx` under -O
 * AND -O-; the vendor = `add sp,2`), so this fn takes the A-file
 * corridor text verbatim.
 */
void far Op53New(LONG p, WORD a, WORD b, LONG c, LONG d, WORD e)
{
    if (p == 0L) {
        /* boot-4 measured: BCC's C cleanup for a consumed-result call
         * renders `pop cx` under every flag row; the vendor = `add
         * sp,2`.  The whole vendor sequence as one asm block - bytes
         * exact by construction (6a 1b / 9a + fixup / 83 c4 02 / 89 56
         * 08 / 89 46 06 / 0b c2 / 74 58).  Boot-5: BC++ inline asm
         * cannot see C goto-labels, so the vendor jz is emitted as its
         * literal bytes `db 074h,058h` - the displacement is the
         * measured vendor byte (band 0x2a -> +0x58 = the tail dec at
         * 0x84), position-correct because every preceding byte is
         * vendor-exact.  Boot-6: `push word ptr 27` parses as a MEMORY
         * push (ff 36 1b 00, the +2) and BC++ canonicalizes or ax,dx
         * to 09 d0 - both are literal db bytes below.  Boot-7 law: NO
         * `;` comments inside BC++ inline-asm blocks - the `;` is a
         * statement separator and the prose tokenizes as instructions
         * (Undefined symbol 'd0'/'form'); explanations live in C
         * comments outside the braces. */
        asm {
            db 06ah, 01bh
            call far ptr FarAlloc
            add  sp,2
            mov  [bp+8],dx
            mov  [bp+6],ax
            db 00bh, 0c2h
            db 074h, 058h
        }
    }
    O52_025c((void far *)p, 0L, a, b, c, d);
    *(void far * far *)((char far *)p) = &O53_09a7;   /* vt: seg fixup(st2+add) + off -> 0x09af at link */
    /* the +0x19 store, the Op53Mode call, the cwde and the +0x10 dword
     * store as literal bytes: boot-8 measured BCC's cleanup for the
     * call after the asm block = pop cx (1 B) vs the vendor add sp,2,
     * and the WORD return was reloaded from a stack slot - the block
     * owns the whole region byte-exactly (c4 5e 06 / 8b 46 16 / 26 89
     * 47 19 / c4 5e 06 / 26 ff 77 19 / 9a + fixup / 83 c4 02 / 66 98 /
     * c4 5e 06 / 66 26 89 47 10). */
    asm {
        db 0c4h, 05eh, 006h
        db 08bh, 046h, 016h
        db 026h, 089h, 047h, 019h
        db 0c4h, 05eh, 006h
        db 026h, 0ffh, 077h, 019h
        call far ptr Op53Mode
        db 083h, 0c4h, 002h
        db 066h, 098h
        db 0c4h, 05eh, 006h
        db 066h, 026h, 089h, 047h, 010h
    }
    *(BYTE far *)((char far *)p + 0x14) = 0;
LTAIL:
    /* the tail as literal bytes: boot-10 measured the C dec as
     * prefix-free (`66 ff 0e 10 00` - the __ss cast is ignored by
     * BC++) vs the vendor SS-prefixed `66 36 ff 06 10 00`, and the C
     * return grew a `jmp +0` to the shared epilog (eb 00).  VOID fn +
     * asm tail = both dead; the far result rides dx:ax and the BCC
     * epilog (1f 5d 4d cb) follows.  BOOT-11 decode: the vendor fn1
     * counter op = ff /0 = INC (the ctor counts UP; fn2's = ff /1
     * DEC). */
    asm {
        db 066h, 036h, 0ffh, 006h, 010h, 000h
        db 08bh, 056h, 008h
        db 08bh, 046h, 006h
    }
}

/*
 * fn2 @0x02f0 (89 B) - release: register flag = f (push si), gCnt -= 1
 * (the literal asm bytes below - BOOT-13: -O renders the __ss cast
 * WITH the SS prefix but -O- prefix-free, so the literal is the
 * row-free spelling of the same measured bytes 66 36 ff 0e 10 00),
 * DWORD null test on p (66 83 7e 06 00 - BOOT-12), the same vt pair
 * write, O52_0325(p, 0) with a WORD zero (6a 00, cleanup add sp,6 -
 * BOOT-12), FarFree(p) iff flag & 1 (test si,1; the jz
 * shares the pop-si epilogue, skipping the add sp,4).
 */
void far Op53Free(void far *p, WORD f)
{
    register WORD flag = f;

    asm { db 066h, 036h, 0ffh, 00eh, 010h, 000h }   /* gCnt -= 1: ff /1 = DEC (boot-11: fn1 = ff 06 INC, fn2 = ff 0e DEC) */
    if (p != 0L) {                   /* the vendor test = the DWORD form 66 83 7e 06 00 (boot-11 decode) */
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
 * add sp,0xa after the outer).
 *
 * BOOT-13 port (readout 033): families H and I are C-unreachable from
 * the C-arm switch (boot-4 CO-obj: the per-arm `add sp,N; jmp` tails
 * cross-jump into shared stubs under -O AND -O-, -22 B, and BCC cleans
 * the case9 calls exactly 06/08 vs the vendor's leaked 04/0a), so the
 * arms take the A-file corridor text verbatim: opaque asm with vendor
 * literals.  The C switch still owns the dispatch AND the table
 * placement (BCC seats the cs table AFTER the epilogue = the vendor
 * order [epi][tbl]; C-obj and CO-obj both measured so) - the flat-asm
 * variant pinned the table before the epilogue and is retired.  Every
 * displacement byte below is the vendor's measured literal -
 * position-exact because fn1/fn2 are vendor-exact above, seating fn3
 * at band 0xed = seg 0x349, so e9/eb targets land on the vendor's own
 * epilogue chain (arm1 e9 ce 00 -> 0x209, the eb 00 -> retf).  The DS
 * literal cluster rides in the bytes: ff 36 4e 4f / ff 36 4c 4f =
 * [0x4f4e] then [0x4f4c], ff 36 52 4f / ff 36 50 4f = [0x4f52] then
 * [0x4f50] (the BOOT-12 L law; macros retired).  Boot-7 law: NO `;`
 * comments inside the asm braces.
 */
void far Op53Switch(void far *p)
{
    switch (*(WORD far *)((char far *)p + 0x19) - 1) {
    case 0:
        asm {
            db 0c4h, 05eh, 006h
            db 026h, 0ffh, 077h, 010h
            db 06ah, 001h
            db 0ebh, 009h
        }
    case 1:
        asm {
            db 0c4h, 05eh, 006h
            db 026h, 0ffh, 077h, 010h
            db 06ah, 000h
            db 0ffh, 036h, 04eh, 04fh
            db 0ffh, 036h, 04ch, 04fh
            call far ptr O50_1657
            db 083h, 0c4h, 008h
            db 0e9h, 0ceh, 000h
        }
    case 2:
        asm {
            db 0c4h, 05eh, 006h
            db 026h, 0ffh, 077h, 010h
            db 0ffh, 036h, 04eh, 04fh
            db 0ffh, 036h, 04ch, 04fh
            call far ptr O50_0c38
            db 083h, 0c4h, 006h
            db 0e9h, 0b4h, 000h
        }
    case 3:
        asm {
            db 0ffh, 036h, 052h, 04fh
            db 0ffh, 036h, 050h, 04fh
            call far ptr O40_25e6
            db 083h, 0c4h, 004h
            db 0e9h, 0a1h, 000h
        }
    case 4:
        asm {
            db 0ffh, 036h, 052h, 04fh
            db 0ffh, 036h, 050h, 04fh
            call far ptr O40_260d
            db 083h, 0c4h, 004h
            db 0e9h, 08eh, 000h
        }
    case 7:
        asm {
            db 0c4h, 05eh, 006h
            db 026h, 0ffh, 077h, 010h
            db 0ffh, 036h, 04eh, 04fh
            db 0ffh, 036h, 04ch, 04fh
            call far ptr O50_11e5
            db 083h, 0c4h, 006h
            db 0ebh, 075h
        }
    case 8:
        asm {
            db 0c4h, 05eh, 006h
            db 026h, 0ffh, 077h, 010h
            db 0ffh, 036h, 04eh, 04fh
            db 0ffh, 036h, 04ch, 04fh
            call far ptr O50_1220
            db 083h, 0c4h, 006h
            db 0ebh, 05ch
        }
    case 5:
        asm {
            db 0c4h, 05eh, 006h
            db 026h, 0ffh, 077h, 010h
            db 0ffh, 036h, 04eh, 04fh
            db 0ffh, 036h, 04ch, 04fh
            call far ptr O50_125b
            db 083h, 0c4h, 006h
            db 0ebh, 043h
        }
    case 6:
        asm {
            db 0c4h, 05eh, 006h
            db 026h, 0ffh, 077h, 010h
            db 0ffh, 036h, 04eh, 04fh
            db 0ffh, 036h, 04ch, 04fh
            call far ptr O50_12a0
            db 083h, 0c4h, 006h
            db 0ebh, 02ah
        }
    case 9:
        asm {
            call far ptr O10_0895
            db 050h
            db 0ffh, 036h, 052h, 04fh
            db 0ffh, 036h, 050h, 04fh
            call far ptr O40_0cad
            db 083h, 0c4h, 004h
            db 052h
            db 050h
            db 0ffh, 036h, 04eh, 04fh
            db 0ffh, 036h, 04ch, 04fh
            call far ptr O50_1419
            db 083h, 0c4h, 00ah
            db 0ebh, 000h
        }
    }
}

/*
 * fn4 @0x047d (87 B, defined last) - near-called from Op53New only
 * (push-cs/call-near after TLINK's same-seg rewrite).  Ten DISTINCT
 * arms in source order 0,1,2,3,4,7,8,5,6,9 (the vendor arm chain is
 * unmerged); dx values from the fn4 jump table [0x04d4,0x04e8):
 * case->dx = 0:3 1:3 2:3 3:0 4:0 5:2 6:2 7:3 8:3 9:2.  The default
 * (ja 0x4ce) returns whatever dx holds at entry.
 *
 * BOOT-13 port (readout 033): family G is C-unreachable (boot-3/4:
 * BCC folds identical constant arms under -O AND -O-, to 3 arms /
 * -36 B; the vendor's ten unmerged `mov dx,imm / jmp common` arms
 * need opaque asm - the ioerror.cas precedent), so this fn takes the
 * A-file corridor text verbatim: `mov dx,imm` literal bytes +
 * explicit `jmp LCOMMON` (BCC computes the short displacements = the
 * vendor eb-chain), the common = `mov ax,dx`, the fn returns via AX
 * with no C return (the epilogue stays BCC-generated).
 */
void far Op53Mode(WORD n)
{
    switch (n - 1) {
    case 0: asm { db 0bah, 003h, 000h
                  jmp LCOMMON }
    case 1: asm { db 0bah, 003h, 000h
                  jmp LCOMMON }
    case 2: asm { db 0bah, 003h, 000h
                  jmp LCOMMON }
    case 3: asm { db 033h, 0d2h
                  jmp LCOMMON }
    case 4: asm { db 033h, 0d2h
                  jmp LCOMMON }
    case 7: asm { db 0bah, 003h, 000h
                  jmp LCOMMON }
    case 8: asm { db 0bah, 003h, 000h
                  jmp LCOMMON }
    case 5: asm { db 0bah, 002h, 000h
                  jmp LCOMMON }
    case 6: asm { db 0bah, 002h, 000h
                  jmp LCOMMON }
    case 9: asm { db 0bah, 002h, 000h
                  db 0ebh, 000h }    /* BOOT-12: the vendor's last arm
                                      * carries its own jmp +0 to the
                                      * common (ba 02 00 eb 00) - the
                                      * A-obj boot-4 walk missed it and
                                      * every arm's jmp LCOMMON came out
                                      * -2 (eb 29.. vs vendor eb 2b..);
                                      * BCC recomputes all of them once
                                      * this byte exists. */
    }
LCOMMON:
    asm { db 08bh, 0c2h }    /* mov ax,dx: the arms write the real DX and
                                the common copies it to AX - no C variable
                                (boot-8: a declared WORD dx lands in a
                                stack slot and the return reads garbage) */
}
