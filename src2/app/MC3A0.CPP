/*
 * MC3A0.CPP - HH16.EXE seg 12 (gid 0x1058), the token family - the
 * crosswalk region (19 functions after R4 (TokenSpanTail retired - the
 * span is one function; was 20), 0x03a0..0x1a24)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-E draft - the actor_manager.cpp TU's contribution to HH16.EXE's
 * seg 12 (the pilot's 34 authored defs; the HH16 build emits 20 of them
 * here + the 18 owned Module* in M0.CPP). The crosswalk functions are
 * the token family as compiled into HH16 (the pilot's offsets are
 * MAIN16.DLL-owned; the shapes come from the pilot, the bytes from
 * HH16 - the ownership law: each FUN_ is defined in exactly one
 * binary's exports).
 *
 * Spans (bytes /tmp/hh16_1058.bin, capstone CS_MODE_16, base
 * 0x10580000; segment 6693 B = 0x1a25; 38 retf boundaries in the whole
 * segment - 18 owned + 20 crosswalk + a 1-byte inter-function gap (0x00)
 * at 0x039f between the owned head and the crosswalk start; every span
 * verified prologue-stub to retf):
 *   03a0 40 / 03c8 85 / 041d 42 / 0447 581 / 068c 48 / 06bc 434 /
 *   086e 543 / 0a8d 69 / 0ad2 43 / 0afd 383 / 0c7c 80 / 0ccc 255 /
 *   0dcb 159 / 0e8a 77 / 0ed7 96 / 0f2f 20 / 0f43 2110 / 1781 232 /
 *   1869 168 / 1911 276
 * decomp: NONE of the crosswalk region is in hh16_raw.c (the decomp's
 * function list ends at FUN_1058_036f; the ownership law - these are
 * MAIN16.DLL-owned crosswalks whose bytes were copied into the HH16
 * build). Byte-walked; every assertion below is byte-cited.
 *
 * TU GROUPING (the NEW-1 near-call law, byte-verified): the push-cs
 * call-ptr idiom (same-TU linkage) at 0x06ed and 0x08ea -> 0x0447,
 * 0x0af3 -> 0x0a8d, 0x0cbf -> 0x0afd, 0x0ecd -> 0x0dcb. Chains:
 * 0447-068b (fn21 + fn23/fn24), 0afd-0ccc (fn27 + fn28), 0dcb-0ed6
 * (fn30 + fn31). The file keeps offset order so the appc_zone rows
 * read the OBJ through the in/pre anchor.
 *
 * CLEAN (12/20): 03a0 03c8 041d 068c 0a8d 0ad2 0dcb 0e8a 0ed7 1781 1869
 * 1911 (0ed7 the span predicate).
 * AUTHORED 2026-10-20 (the crosswalk-fill pass; was FLAGGED 8/20): 0447
 * TokenEval 581 B, 06bc TokenCommit 434 B, 086e TokenDispose 543 B,
 * 0afd TokenRaise 383 B, 0c7c TokenDrop 80 B, 0ccc TokenPopup 255 B,
 * 0f2f TokenSpanTail 20 B (the split tail - bytes CORRECTED, see the
 * function header), 0f43 TokenMenu 2110 B. All 20/20 now carry bodies,
 * in offset order. TWIN VERDICT: no decompiled MAIN16 twins exist -
 * main16_raw.c's 1058 family has ONE gap [0x0be0,0x1145) (functions
 * 0x0c1e/0x0ce3/0x0ff0, sizes 0xc5/0x30d/0x158 - none match any
 * flagged span) and the family's distinctive `push 0xfe20; push
 * 0xfd80` literal (0x08c2/0x0bb4) appears in NO MAIN16.DLL segment
 * (all 57 scanned) - so the p1-draft's "pilot twin 0x1176/0x1148"
 * guesses are retired (those MAIN16 offsets are 13-line accessors).
 * Shapes are byte-driven from HH16 with the pilot TU's C++ front-end
 * conventions (66-forms + dword pushes throughout = the marshal law,
 * src2/TOOLCHAIN.md). See src2/target/crosswalk-fill-2026-10-20.md.
 *
 * FAR-POINTER LAYOUT (byte-verified 0dfb/0e5a/0ab3): BCC stores a
 * `WORD far *` in 2 WORD locals (seg at the higher offset, off at the
 * lower); a `push dword [bp-6]` of such a local pushes SEG first (the
 * deeper stack slot) - so the callee's 1st arg is the seg. The far
 * table pair [0x631a]/[0x631c] is (off/seg) like the api bases.
 *
 * R3 ROUND (author roll 2026-10-21; the diffuse-delta closure push -
 * every fix byte-cited from today's fresh capstone decode of the
 * ord-12 segment, all 9 divergent functions re-rendered):
 *   DELTA CLASS 1 - THE POINT-ARRAY/66-FORM IDIOM (Eval -12, Commit
 *   +19, Dispose +21, Raise +18, part of Menu +73): the view/ptr
 *   locals are WORD[2] ARRAYS, not MK_FP-built far* locals. Target:
 *   ONE 66-form dword load from the near-abs pair (`66 a1 ea 62`
 *   0x0499/0x06fa/0x08a8/0x0b56, `66 a1 18 13` 0x0461, `66 a1 24 13`
 *   0x0f5d) + ONE `66 89 46 xx` store; the arms/entries take the
 *   array's ss:& (push ss; lea ax,[bp-x]; push ax), the
 *   verifies/entries take its dword VALUE (one `66 ff 76 xx`). Staged:
 *   vPt[2]/tokPair[2]/menuPtr[2] arrays + the *62eaL/*1318L/*1324L
 *   dword macros; tokenRec8Verify/tokenViewOk/tokenContains/
 *   tokenCommitEntry3/tokenDisposeEntry3 now take the LONG by value;
 *   tokenDisposeMove2's first arg is &outA (the 0x09c6 ss:lea), not
 *   the value; Raise's zero pair is the chained `hasPost = hasCur =
 *   0` (the b0 00 + two-store commoning @ 0x0b70-0x0b75).
 *   DELTA CLASS 2 - THE ARG-SHAPE FORWARDERS (Fwd14 -35, Fwd14b -13):
 *   both frames were wrong-shaped guesses. Byte-true: Fwd14 = 19
 *   slots (fp, c, LONG z, d..i, LONG lg, j..o) with a 0-arg open
 *   (0x0de4) ONLY on the fp arm, a 4-arg attach (res pair FIRST,
 *   0x0def), a 3-arg table fetch + deref+2 on the else arm
 *   (0x0e05-0x0e26), the 19-slot big call (res pair params 1-2 pushed
 *   last, z split into two words, lg ONE dword push, literal 0 at p17)
 *   returning a BYTE spilled to [bp-0xb], and the 2-arg result call
 *   on the fp arm (0x0e72). Fwd14b = 15 slots (a1..a7, LONG a8,
 *   b1..b6) forwarding b6..b1, dword a8, a7..a2, LONG 0 (-> z), a1,
 *   LONG 0 (-> fp = NULL).
 *   DELTA CLASS 3 - THE LES-PER-ACCESS SORTS (Sort3Far -74,
 *   Sort2Far -35): the sort helpers walk their args FAR - every
 *   access re-les's (`c4 5e 06 | 26 ..` per access). Sort3Far: `int
 *   far *` (SIGNED - jge/jle @ 0x192f/0x1959/0x1985/0x19da) with the
 *   TRUE six arms (p1 v p0, p1 v p2, p2 v p3 | p1 v p0, p1 v p2,
 *   p1 v p0 - the old render's 4 arms (1,0)/(3,2)x2 were wrong);
 *   Sort2Far: the two-round 4-word local array form with the ss:&v
 *   verify arg (the old render was an FP_OFF/near mangle).
 *   DELTA CLASS 4 - THE MENU DELTA PROTO (rest of Menu +73):
 *   tokenMenuDelta's rect is PARAM 1, not param 3 (the far pair sits
 *   at [bp+6]/[bp+8] at every site: 0x11a6-0x11aa, 0x1289-0x128d,
 *   0x149e-0x14a3); all 7 call sites reordered. The 0x128e site
 *   subtracts the spY/spX SLOTS ([bp-0x50]/[bp-0x52] @ 0x127e/0x1285),
 *   NOT mKeep - the old render's mKeep spelling was the
 *   uninitialized-slot misread. menuPtr is a WORD[2] array (66 a1 24
 *   13 @ 0x0f5d). The setup spans park their subtractions in named
 *   temps (dY/dX -> [bp-0x7a]/[bp-0x7c] @ 0x0f95/0x0fb4).
 *   NAMED CONSTANTS STANDING (not iterated - generation cells, per
 *   the recovery window Part B + crosswalk open question 7): the abs
 *   idiom cdq;xor;sub (0x0f9b/0x0fba/0x1671/0x1686-class) vs the
 *   ternary's jcc form; the TokenMenu twin-lcall fold (FLAG b,
 *   0x10f1-0x1116); the no-cleanup call idiom (FLAG a); the exit-run
 *   doubled &obj (byte-real); the head cell.
 *   MODULE PREDICTION: the 9 flagged deltas collapse toward 0 - the
 *   acceptance is per-function size-exact; the compile window reads
 *   the per-function rows through the in/pre anchor as before.
 *
 * R4 ROUND (owner-shapes 2026-10-21 - the compile-window OBJ decode;
 * every fix byte-cited from the CC24 WS OBJ vs the ord-12 target;
 * the R3 "+177 with ~every byte diverging" was CUMULATIVE-DRIFT
 * misalignment - re-anchored per function the rows are 31-99% hard):
 *   DELTA CLASS 0 - THE EXPLICIT CHK (all 20 rows): the -N tuple
 *   already emits `mov ax,<frame>; lcall F_CHKSTK@` (xor ax,ax when
 *   the frame is empty); the R3 renders' explicit CHK(n) calls
 *   DUPLICATED it (`push n; lcall; pop cx`, +8 B each) at 11 of 20
 *   functions. ALL CHK calls removed; the macro is gone.
 *   DELTA CLASS 1 - THE PUSH-ORDER LAW (first-pushed = LAST C arg):
 *   the R3 renders wrote C arg lists in PUSH order - reversed at
 *   Fwd3/Fwd5 (the 0-literals must be the LAST C args), Init2 (both
 *   calls), Commit (the TokenEval forward rides si/di; select2/
 *   select3), Dispose (tagged call), Raise (tagged call, contains,
   moveTagged, nudge), Popup (both table fetches), Eval (result2/
 *   query3), Query (the whole 6-call sequence - re-rendered from the
 *   target), the shared tokenTableFetch (KEY is param 1 at every
 *   target site), Fwd7/Fwd3b (re-shaped around the LONG zero).
 *   DELTA CLASS 2 - THE OBJECT SIZES (Eval/Commit/Dispose): the local
 *   object blocks are 8 B (TOKREC8) and 36-38 B (the R3 WORD[1]
 *   shrank the frames to 0x28/0x24/0x2c vs the target 0x50/0x4c/0x50);
 *   declaration ORDER re-staged to the target slot maps.
 *   DELTA CLASS 3 - THE REC8 SITES (the cx=8 calls, 6 sites): the
 *   target runs the DOUBLE les (rec local + es:[bx+2]) then pushes
 *   (q[1], q[0]+2) - the C is tokenRec8Init(&rec, q[0]+2, q[1]) with
 *   q = *(WORD far * far *)((char far *)rec + 2); the R3 TOKREC8
 *   struct-assign rendered ONE les with [bx+2]/[bx+4] reads.
 *   DELTA CLASS 4 - THE 66-FORM/SPILL LAWS: LONG args push as ONE
 *   dword (66 6a 00 / 66 ff 76 xx); LONG params passed as word halves
 *   go via *(WORD far *)&x aliases (Fwd7/Fwd3b/Fwd14/Raise-place);
 *   `x = x - y` renders mov/sub/mov where `x -= y` renders
 *   sub [mem],ax (Eval vPt, Menu r0); the direct local-dword test
 *   *(LONG far *)&pair where through-the-pointer renders les+es-cmp
 *   (Commit/Dispose rec tests); abs() IS the cdq;xor;sub idiom
 *   (Span/Menu - the named generation cell is closed as
 *   source-reachable via #include <stdlib.h>).
 *   DELTA CLASS 5 - THE SPAN MERGE: the target [0ed7,0f43) is ONE
 *   108-B function (do-tail loop; the 0x0f2f block is its condition
 *   call + return-0 arm, jne 0x0eed re-enters the body) -
 *   TokenSpanTail is DELETED and TokenSpan re-rendered in the
 *   goto-tail form (entry jmp L2 / body / ret-1 / L2 tail).
 *   NAMED RESIDUALS (not source-reachable, priced): the pop-fusion
 *   cell (4.52 emits `pop cx` for 1-word call cleanups + small-frame
 *   epilogues where the target always emits `add sp,n` / lea forms -
 *   19 sites, ~38 B; the target has ZERO pop-cx sites; A/B lever:
 *   -O2 or -Z in the window) and the auto-register-var cell (the
 *   target reads params from memory where 4.52 grabs SI/DI - Query/
 *   Fwd3b/Dispose/Raise/Menu; lever: -r- -rd, which keeps the
 *   explicit `register` si/di of Eval/Commit working). Both levers
 *   are tuple-level (work/CC24 RSPs), not source-level.
 *   MODULE PREDICTION (R4): the 20-row delta collapses from +129 to
 *   the pop-fusion residual (~-38 once the levers land; without them
 *   ~+91 after this round's fixes land exact-minus-pop-cx). The
 *   per-row predictions are in src2/target/owner-shapes-2026-10-21.md.
 *
 * R5 ROUND (band-fixes 2026-10-21 - the probecompile §3.1 regression
 * revert; the R4 staged renders on THREE rows backfired and are
 * reverted to their R3 source forms, byte-exact from the CC24/SRC
 * staging copy md5 887cdd94):
 *   TokenRaise: R4 411 vs R3 385 (+26) - reverted: the tokenContains
 *     (LONG, WORD, WORD) q-law proto + both call sites, the
 *     tokenMoveTagged (WORD, LONG) reversal, the tokenNudge d14/d16
 *     order, the cursor[2] array, the tagged-call reversal, and the
 *     a7 word-halves spelling all go back to R3.
 *   TokenPopup: R4 271 vs R3 261 (+10) - reverted: modeL -> the R3
 *     `WORD far *mode` + MK_FP pair, both table fetches back to
 *     (seg, off, key), both recA/recB copies back to the TOKREC8
 *     struct-assign, and the entry arg back to *(LONG far *)mode.
 *   TokenMenu: R4 2179 vs R3 2169 (+10) - reverted: abs(dY)/abs(dX)
 *     back to the ternaries, the tokenMenuObjCtor/Query/Open explicit
 *     far casts dropped, the r0 copy back to the TOKREC8 assign, and
 *     the four r0.w[i] -= compound forms restored.
 *   KEPT (the R4 classes that LANDED and are orthogonal to the three
 *   rows): DELTA CLASS 0 (the CHK removal - measured -8 on every row
 *   it touched: Swap 46->38, Drop 85->77, Sort2Far 176->168; the
 *   reverted rows carry the R4 removal-comment where the R3 CHK(n)
 *   call used to be) and the shared tokenTableFetch
 *   `extern ...(WORD key, WORD off, WORD seg)` prototype (the
 *   reverted bodies call it with R3 argument ORDER - all-WORD args,
 *   so the prototype stays out of the way; the R5 verdict measures
 *   the spelling, not the prototype name).
 *   MODULE PREDICTION (R5): Raise 385-8 = 377, Popup 261-8 = 253,
 *   Menu 2169-8 = 2161 (each = the R3 measurement minus the verified
 *   -8 CHK class); module 5880 - 46 = 5834 vs target 5765 (+69, the
 *   named seven-class residual: Eval +3, Commit +9, Dispose +8,
 *   Init2 -4, Query -9, Drop -3, Span +1, Fwd7 -1 - all unchanged by
 *   this round).
 *
 * DGROUP globals (byte offsets):
 *   [0x1316] token off (the [0x1316]/[0x1318] far pair; [0x1316] also
 *   the token-size bound at 0f09/0f1e), [0x131c]/[0x131e] a far ptr
 *   (the 0a9f read), [0x631a]/[0x631c] a far table pair.
 */

#include <stddef.h>
#include <stdlib.h>
#include <dos.h>

/* host-parse shim (the TT025C/RP0667/PL0FF3 convention): real BCC gets
 * MK_FP/FP_OFF/FP_SEG from DOS.H and knows __pascal natively; the host
 * shim dos.h is empty and g++ has no pascal keyword. R5 (band-fixes):
 * added so the mandated `g++ -fsyntax-only -std=c++98 -Dfar= -Dnear=
 * -D__cdecl16far= -I/tmp/hhshim` pass runs clean on this TU. */
#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(unsigned long)(void far *)(fp))
                             /* the (unsigned long) hop keeps the host
                              * parse legal (no pointer->smaller-int
                              * direct cast); unused under real BCC,
                              * whose DOS.H wins the #ifndef */
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif
#ifndef __TURBOC__
#define __pascal
#endif

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;
                     /* app-window4 follow-up 2026-10-20: the new bodies
                      * use LONG/DWORD; BCC needs the typedefs (W5-class
                      * front-end acceptance, semantics unchanged). */
typedef unsigned long  DWORD;

/* the DGROUP far pairs (off/seg). R2 FIX (recovery window 2026-10-20):
 * the draft declared these as extern WORDs - that renders every access
 * `mov ax,[0x1316]`-class WITH a module displacement FIXUP, but the
 * target's cells are LITERAL (byte-verified: 29 DGROUP-disp operand
 * bytes in the crosswalk band, ZERO NE-fixup-masked). The M0.CPP
 * near-absolute-cast idiom keeps them unmasked and comparable. */
#define gTokenOff       (*(WORD near *)0x1316) /* (the token off; size bound 0f09) */
#define table631aOff    (*(WORD near *)0x631a) /* (the [0x631a]/[0x631c] far pair) */
#define table631aSeg    (*(WORD near *)0x631c)
#define tokenPtr131cOff (*(WORD near *)0x131c) /* (the 0a9f far-ptr local) */
#define tokenPtr131cL   (*(LONG near *)0x131c) /* (the 0a9f dword view - R4: ONE 66-form load) */
#define tokenPtr131cSeg (*(WORD near *)0x131e)
/* the flagged-family additions (byte-cited; see the per-function
 * headers below):
 *   [0x1318]/[0x131a] a far pair read as one dword in TokenEval
 *     (0x0461 `66 a1 18 13`) and TokenMenu reads [0x1324]/[0x1326]
 *     (0x0f5d) and [0x1320]/[0x1322] in TokenPopup (0x0ce2);
 *   [0x62ea]/[0x62ec] the per-call view dword (0x0499/0x06fa/0x08a8/
 *     0x0b56) - every flagged body opens with it;
 *   [0x2b5e] a word flag tested once in TokenEval (0x05e8);
 *   [0x62d2]/[0x62d4] and [0x6316]/[0x6318] two more far table pairs
 *     (TokenMenu 0x1067/0x10e1/0x1302; TokenPopup never touches them). */
#define tokenSeg1318Off (*(WORD near *)0x1318) /* (the dword-read far pair) */
#define tokenSeg1318Seg (*(WORD near *)0x131a)
#define view62eaOff     (*(WORD near *)0x62ea) /* (the view dword) */
#define view62eaSeg     (*(WORD near *)0x62ec)
#define gFlag2b5e       (*(WORD near *)0x2b5e) /* (the TokenEval branch word) */
#define mode1320Off     (*(WORD near *)0x1320) /* (TokenPopup dword read) */
#define mode1320Seg     (*(WORD near *)0x1322)
#define menu1324Off     (*(WORD near *)0x1324) /* (TokenMenu dword read) */
#define menu1324Seg     (*(WORD near *)0x1326)
#define pair62d2Off     (*(WORD near *)0x62d2) /* (the far table pair) */
#define pair62d2Seg     (*(WORD near *)0x62d4)
#define pair6316Off     (*(WORD near *)0x6316) /* (the far table pair) */
#define pair6316Seg     (*(WORD near *)0x6318)
/* R3 (author roll 2026-10-21): the DWORD views of the far pairs - the
 * target loads them with the 66-form dword read (`66 a1 18 13` @ Eval
 * 0x0461, `66 a1 ea 62` @ 0x0499/Commit 0x06fa/Dispose 0x08a8/Raise
 * 0x0b56, `66 a1 24 13` @ Menu 0x0f5d) and stores the pair with ONE
 * `66 89 46 xx`. The word-pair MK_FP construction renders different
 * bytes - the point/ptr locals are WORD[2] arrays filled by one dword
 * assign from these macros. */
#define tokenSeg1318L   (*(LONG near *)0x1318) /* (the dword-read pair) */
#define view62eaL       (*(LONG near *)0x62ea) /* (the view dword) */
#define mode1320L       (*(LONG near *)0x1320) /* (TokenPopup dword read) */
#define menu1324L       (*(LONG near *)0x1324) /* (TokenMenu dword read) */

/* the shared [0x631a] table fetch: (key, off, seg) -> far; SHARED -
 * byte-identical at 0x050a/0x0567 (Eval), 0x0767 (Commit), 0x095e
 * (Dispose), 0x0b85 (Raise), 0x0cee/0x0d01 (Popup), 0x10e1 (Menu) -
 * add sp,6 each. R4 C-order law: every target site pushes
 * ([0x631c], [0x631a], key) - first-pushed = LAST arg, so the KEY is
 * param 1 (the R3 (seg, off, key) spelling reversed every site).
 * Declared here, ahead of every user. */
extern void far * far tokenTableFetch(WORD key, WORD off, WORD seg);

extern BYTE far tokenViewOk(LONG viewPair);
                             /* 0x0b5e (Raise), 0x08b0 (Dispose):
                              * (the view dword BY VALUE - the target
                              * pushes ONE dword, `66 ff 76 fa` @ Raise
                              * 0x0b5e/Dispose-pass 0x08b0; add sp,4)
                              * -> al. R3: was (WORD far *). */
extern void far tokenTaggedCall(WORD tagHi, WORD tagLo, WORD seg,
                                WORD off);
                             /* 0x0bc0 (Raise), 0x08c2 (Dispose):
                              * (0xfe20, 0xfd80, [bp+8], [bp+6]) -
                              * result unused */
/* the 8-byte record copy unit: the cx=8 helper calls (0x053b/0x0795/
 * 0x098c/0x0d34/0x0d53/0x112d/0x15c4) are the cx=8 INIT entries -
 * R4 law (owner-shapes 2026-10-21): the target at every site runs
 * les [rec-local] + les es:[bx+2] (the DOUBLE les) then pushes
 * (q[1], q[0]+2) with cx=8 - i.e. tokenRec8Init(&rec, q[0]+2, q[1])
 * where q = *(WORD far * far *)((char far *)rec + 2). The helper
 * cleans its own args (retf N; callee-pops, FLAG a) - declared
 * __pascal, the only spelling that omits the caller add sp. The R3
 * TOKREC8 struct-assign rendered ONE les with [bx+2]/[bx+4] reads -
 * different bytes at every site. */
typedef struct { WORD w[4]; } TOKREC8;

extern void far __pascal tokenRec8Init(TOKREC8 far *dst, WORD w0, WORD w1);

/* R4 NOTE on the frame check: the -N tuple already emits
 * `mov ax,<frame>; lcall F_CHKSTK@` per function (xor ax,ax when the
 * frame is empty) - the R3 renders' explicit CHK(n) calls DUPLICATED
 * it at every function (`push n; lcall; pop cx`, +8 B each). All CHK
 * calls are removed this round; the chkstk decl stays (the M0 band's
 * link surface references it). */
void far chkstk(WORD n);

/* ?TokenSwap @ 1058:03a0 (the first crosswalk function; the token-cache
 * off swap) - swap the [0x1316] token off with the arg, return the old.
 * (bytes 03a0-03c7; 40 B; the mov-ax dance at 03b2-03c1.) */
WORD far TokenSwap(WORD w)
{
    WORD old;
    old = gTokenOff;
    gTokenOff = w;
    return old;
}

/* ?TokenInit2 @ 1058:03c8 (the 2-call token init) - 4-locals frame;
 * les the arg far ptr, call a 2-arg entry with the arg seg/off
 * (03e6-03ec; the seg is the 1st arg per the push order), then call a
 * 5-arg entry with the arg's +0x14/+0x16 words + the arg seg/off + the
 * first call's result off (the es:[bx] read at 0408-040b; the result
 * is stored as a far-pair local, seg at bp-4/off at bp-6). (bytes
 * 03c8-041c; 85 B.) */
void far TokenInit2(WORD far *tok, WORD p2, WORD p3)
{
    extern WORD far * far tokenEntryA(WORD off, WORD seg);   /* @ 03ec */
    extern void far tokenEntryB(WORD, WORD, WORD, WORD, WORD); /* 040e */
    WORD r[2];
                             /* R4 decode (owner-shapes 2026-10-21): the
                              * target's 2-arg call is (OFF, SEG) -
                              * first-pushed = LAST arg: pushes [bp+8]
                              * then [bp+6] = C f([bp+6],[bp+8]) - and
                              * its dx:ax result is DISCARDED (no store
                              * at 0x03f1); the R3 render pushed
                              * (seg, off) and stored r. The [bp+0xa]/
                              * [bp+0xc] reads are params 2-3. The 5-arg
                              * call: a1 = *(WORD far *)r (les [bp-6] +
                              * es:[bx] @ 0x0408), a4/a5 = tok+0x16/
                              * tok+0x14 (les [bp+6] @ 0x03fb/0x03f4 -
                              * pushed FIRST, i.e. the trailing args),
                              * so the C list is (r->[0], p2, p3,
                              * tok+0x16, tok+0x14). r = the tok+0xc
                              * dword (66 load @ 0x03dd). */
    (void)tokenEntryA(FP_OFF(tok), FP_SEG(tok));
    *(LONG far *)r = *(LONG far *)((char far *)tok + 0xc);
    tokenEntryB(*(WORD far *)r, p2, p3,
                *(WORD far *)((char far *)tok + 0x16),
                *(WORD far *)((char far *)tok + 0x14));
}

/* ?TokenFwd3 @ 1058:041d (the 5-word forwarder) - pushes 0,0 (the 2
 * null words) + the 3 word args to a 5-arg entry. (bytes 041d-0446;
 * 42 B; the 2x push 0 at 042e/0430.) */
void far TokenFwd3(WORD a, WORD b, WORD c)
{
    extern void far tokenEntry5(WORD, WORD, WORD, WORD, WORD);
                             /* R4: the two literal zeros are the LAST
                              * C args (target pushes them FIRST at
                              * 0x042e/0x0430 - first-pushed = last
                              * arg); the R3 render had them first. */
    tokenEntry5(a, b, c, 0, 0);
}

/* ?TokenEval @ 1058:0447 (the 581-byte token eval; the chain head of
 * the 0447-086b near-call region - TokenCommit near-calls it at
 * 0x06ed, TokenDispose at 0x08ea) - 0x50-locals frame (CHK(0x50)
 * 0x0451); pushes si AND di (0x0459/0x045a).
 *
 * CROSSWALK NOTE (supersedes the p1-draft twin guess): the pilot twin
 * is NOT MAIN16 0x1176 (RosterPtrGetAlt, a 13-line accessor). No
 * decompiled twin exists - see the TokenRaise header for the evidence
 * (MAIN16 1058's decomp gap 0x0be0-0x1145 + the HH16-only
 * 0xfe20/0xfd80 signature). Byte-driven render; the si/di register
 * args the p1 report flagged are si=[bp+8] arg2 / di=[bp+0xa] arg3
 * (0x045b/0x045e) - di doubles as the 10-vs-15-word arm discriminator
 * (0x04b7) and the table-fetch key (0x0512).
 *
 * Args (5 words): a1 [bp+6], a2 [bp+8] = si, a3 [bp+0xa] = di,
 * a4 [bp+0xc], a5 [bp+0xe].
 *
 * Locals: tokPtr = [bp-0xe]/[bp-0xc] (the [0x1318] dword, 0x0461);
 * outA = [bp-0xa]/[bp-8] (filled THROUGH ss:&[bp-0xa] by the
 * arm calls - first-pushed, i.e. the trailing param); viewPt =
 * [bp-6]/[bp-4] (the [0x62ea] dword, 0x0499 - a POINT: the /2 scale
 * subtracts from BOTH words at 0x05ab-0x05d0); r = [bp-0x12]/[bp-0x10]
 * (the 0x04a9 find, dx:ax); rec8 = [bp-0x1e..-0x17] (the cx=8 copy,
 * 0x0521/0x057e); res = [bp-0x20] (the return word, 0x0469);
 * flag = [bp-0x2d] (the verify gate, 0x04e4/0x0555/0x055b);
 * obj2c/obj52 = the two local objects (0x046e ctor; the 0x0480/0x048b
 * pair; the 0x0659-0x067f exit run).
 *
 * FLAG (open cells): (a) the 0x0480 open has NO caller cleanup (2
 * words ride to the epilogue) - rendered as a callee-pops (__pascal-
 * style) extern, the only source spelling that omits add sp; the
 * 0x048b query takes 3 words + add sp,6 (cdecl). (b) the exit run is
 * term(&obj52), term(&obj2c), term(&obj52) - the DOUBLED &bp-0x52 is
 * byte-real (0x065a/0x0674) and recurs in Commit (0x083c/0x0856,
 * &bp-0x4e) and Dispose (0x0a5c/0x0a76, &bp-0x52); rendered literally,
 * the source shape is an open cell. (c) the two arm entries and the
 * three result queries are fixup-masked; named by role. */
extern WORD far tokenEvalObjOpen(WORD far *obj);
                             /* 0x0480: (&obj52) -> ax; NO caller
                              * cleanup (the callee pops - FLAG a) */
extern BYTE far tokenEvalObjQuery(WORD far *obj, WORD open);
                             /* 0x048b: (&obj52, open) -> al;
                              * add sp,6 */
extern void far tokenEvalObjCtor(WORD far *obj);
                             /* 0x0473: (&obj2c); add sp,4 */
extern WORD far * far tokenEvalFind(WORD far *obj, WORD a1);
                             /* 0x04a9: (&obj2c, a1) -> dx:ax pair;
                              * add sp,6 */
extern void far tokenEvalArm15(WORD si, WORD far *viewPt, LONG z1,
                               LONG z2, LONG tokPair, WORD rOff,
                               WORD rSeg, WORD a4, WORD a5,
                               WORD far *outA);
                             /* 0x04dc: the 15-word arm (add sp,0x1e);
                              * the two LONG zeros = the 66 6a 00 pair
                              * at 0x04d0/0x04d3; the tokPair dword
                              * rides ONE dword push (66 ff 76 f2 @
                              * 0x04cc) - R3: was WORD far * */
extern void far tokenEvalArm10(WORD si, WORD di, WORD far *viewPt,
                               WORD rOff, WORD rSeg, WORD a4, WORD a5,
                               WORD far *outA);
                             /* 0x0502: the 10-word arm (add sp,0x14);
                              * viewPt arrives as ss:&[bp-6]
                              * (0x04fb-0x04ff) - the array decay */
extern BYTE far tokenRec8Verify(TOKREC8 far *rec, LONG viewPair);
                             /* 0x0549/0x05d8: (&rec8, the view dword
                              * BY VALUE - ONE dword push `66 ff 76 fa`
                              * at 0x0545/0x05d8) -> al; add sp,8 - SAME
                              * entry both sites. R3: was two WORDs. */
extern WORD far * far tokenEvalResult2(WORD word0, LONG outAL);
                             /* 0x05f9: R4 C list (r->[0], the outA
                              * dword BY VALUE - ONE dword push
                              * `66 ff 76 f6`) -> far (bx:es = dx:ax);
                              * add sp,6. R3: was (LONG, WORD). */
extern LONG far tokenEvalQuery3(LONG outAL, WORD a1);
                             /* 0x0615: R4 C list (the outA dword, a1)
                              * -> dword [bp-0x24]; add sp,6.
                              * R3: was (WORD, LONG). */
extern void far tokenEvalArm3(WORD resOff, WORD resSeg, WORD one);
                             /* 0x0651: (resLw[0], resLw[1], 1);
                              * add sp,6 */
extern void far tokenObjTerm(WORD far *obj);
                             /* the exit-run entry (0x0659/0x0666/
                              * 0x0673: (&obj52), (&obj2c), (&obj52));
                              * add sp,4 each - SHARED with Commit/
                              * Dispose */

WORD far TokenEval(WORD a1, WORD a2, WORD a3, WORD a4, WORD a5)
{
    WORD vPt[2];         /* [bp-6] (the [0x62ea] POINT - the [bp-6]
                          * slot is the target's TOP local; `66 a1 ea
                          * 62` @ 0x0499; the arms take ss:&[bp-6]
                          * (0x04d6/0x04fb), the verifies its dword
                          * value) */
    WORD outA[2];        /* [bp-0xa] (the arm-filled point; the two
                          * result calls ride its DWORD value -
                          * `66 ff 76 f6` @ 0x05ef/0x0611) */
    WORD tokPair[2];     /* [bp-0xe] (the [0x1318] dword load
                          * `66 a1 18 13` @ 0x0461; arm15 arg = ONE
                          * dword push @ 0x04cc) */
    WORD far *r;         /* [bp-0x12] (the find) */
    WORD far *r3;        /* [bp-0x16] (the [0x631a] fetch results -
                          * a DISTINCT local per the target slots
                          * 0x051b/0x0578; the R3 render reused
                          * temporaries) */
    TOKREC8 rec8;        /* [bp-0x1e..-0x17] (the cx=8 copy) */
    WORD res;            /* [bp-0x20] (the return word, 0x0469) */
    BYTE flag;           /* the verify gate 0x04e4/0x0555/0x055b -
                          * the target keeps it as a SPILL at [bp-0x2d]
                          * (inside obj52's dead span), not a declared
                          * slot; the slot choice is BCC's (named
                          * cell) */
    WORD resLw[2];       /* [bp-0x24]/[bp-0x22] (the query3 dword;
                          * tested as `66 83 7e dc 00` @ 0x0623 - the
                          * LONG view via *(LONG far *)resLw) */
    TOKREC8 obj2c;       /* [bp-0x2c] (8 B - the target lea's
                          * [bp-0x2c]; the R3 WORD[1] shrank the frame
                          * to 0x28 vs the target 0x50) */
    BYTE obj52[38];      /* [bp-0x52..-0x2d] (38 B; the frame sums to
                          * the target `mov ax,0x50` @ 0x0451) */
    register WORD si, di;
    LONG half;

                             /* R4: CHK(0x50) REMOVED - the -N frame
                              * check already emits the target's
                              * `mov ax,0x50; lcall` head (0x0451-58);
                              * the explicit call duplicated it (+8 B). */
    si = a2;                                       /* 0x045b */
    di = a3;                                       /* 0x045e */
    *(LONG far *)tokPair = tokenSeg1318L;          /* 0x0461 */
    res = 0;                                       /* 0x0469 */
    tokenEvalObjCtor((WORD far *)&obj2c);                       /* 0x0473 */
    if (tokenEvalObjQuery((WORD far *)obj52, tokenEvalObjOpen((WORD far *)obj52)) != 0)
        goto exit;                                 /* 0x0493-0x0495 */
                             /* the 0x0480 open has no caller cleanup
                              * (FLAG a); the query's al decides */
    *(LONG far *)vPt = view62eaL;                  /* 0x0499 */
    r = tokenEvalFind((WORD far *)&obj2c, a1);                  /* 0x04a9 */
    if (di == 0) {                                 /* 0x04b7 */
        tokenEvalArm15(si, vPt, 0L, 0L, *(LONG far *)tokPair,
                       FP_OFF(r), FP_SEG(r), a4, a5, outA);
                             /* 0x04bb-0x04e1: p2 = ss:&[bp-6] (the
                              * array decay, 0x04d6-0x04da); p5 = the
                              * tokPair dword BY VALUE (66 ff 76 f2,
                              * 0x04cc) */
        flag = 1;                                  /* 0x04e4 */
    } else {
        tokenEvalArm10(si, di, vPt, FP_OFF(r), FP_SEG(r),
                       a4, a5, outA);              /* 0x0502 */
        r3 = (WORD far *)tokenTableFetch(di, table631aOff,
                                        table631aSeg);
                             /* 0x050a-0x051e: R4 (key, off, seg) */
        {
            WORD far *q = *(WORD far * far *)((char far *)r3 + 2);
            tokenRec8Init(&rec8, q[0] + 2, q[1]);
        }          /* 0x0521-0x053b: the R4 rec8 law */
        flag = tokenRec8Verify(&rec8, *(LONG far *)vPt) ? 0 : 1;
                             /* 0x0540-0x055b: the view dword rides ONE
                              * push (66 ff 76 fa @ 0x0545); al != 0 ->
                              * flag 0 */
    }
    if (flag == 0)                                 /* 0x055f */
        goto exit;
    r3 = (WORD far *)tokenTableFetch(si, table631aOff,
                                        table631aSeg);
                             /* 0x0567-0x057b: the si fetch */
    {
        WORD far *q = *(WORD far * far *)((char far *)r3 + 2);
        tokenRec8Init(&rec8, q[0] + 2, q[1]);
    }                       /* 0x057e-0x0598: the R4 rec8 law */
    half = *(LONG far *)((char far *)r + 0xc);     /* 0x059d */
    vPt[0] = vPt[0] - (WORD)(half / 2);            /* 0x05ab-0x05b5:
                            * R4 - the target computes the sub in a
                            * register (`mov dx,[bp-6]; sub dx,ax;
                            * mov [bp-6],dx`), the `-=` spelling
                            * renders `sub word [bp-x],ax` */
    half = *(LONG far *)((char far *)r + 0x10);    /* 0x05b8 */
    vPt[1] = vPt[1] - (WORD)(half / 2);            /* 0x05c6-0x05d0 */
    if (!tokenRec8Verify(&rec8, *(LONG far *)vPt))
        goto exit;                                 /* 0x05e6 (the
                            * 0x05d8 dword push) */
    if (gFlag2b5e == 0) {                          /* 0x05e8 */
        res = *(WORD far *)((char far *)
              tokenEvalResult2(*(WORD far *)r,
                               *(LONG far *)outA) + 8);
                             /* 0x05ef-0x060c: R4 - target pushes
                              * (66:[bp-0xa], es:[bx]) so the C list is
                              * (r->[0], outAL); bx:es = the far
                              * result; res = es:[bx+8] */
        goto exit;
    }
    *(LONG far *)resLw = tokenEvalQuery3(*(LONG far *)outA, a1);
                             /* 0x060e-0x0622: R4 - target pushes
                              * ([bp+6], 66:[bp-0xa]) so the C list is
                              * (outAL, a1); the dword result into
                              * the [bp-0x24] pair */
    if (*(LONG far *)resLw == 0L) {                /* 0x0623 */
        res = *(WORD far *)((char far *)
              tokenEvalResult2(*(WORD far *)r,
                               *(LONG far *)outA) + 8);
                             /* 0x062a-0x0644 (the shared shape, R4
                              * order) */
        goto exit;                                 /* 0x0647 */
    }
    tokenEvalArm3(resLw[0], resLw[1], 1);
                             /* 0x0649-0x0656: R4 - target pushes
                              * (1, [bp-0x22], [bp-0x24]) so the C list
                              * is (resLw[0], resLw[1], 1) with DIRECT
                              * slot pushes; the R3 (WORD)resL /
                              * shr-extraction rendered the
                              * `66 8b 46 / 66 c1 e8 10` dance */
exit:
    tokenObjTerm((WORD far *)obj52);                           /* 0x0659 */
    tokenObjTerm((WORD far *)&obj2c);                           /* 0x0666 */
    tokenObjTerm((WORD far *)obj52);                           /* 0x0673 */
    return res;                                    /* 0x0680 */
}

/* ?TokenFwd5 @ 1058:068c (the 7-word forwarder) - pushes 0,0 (the 2
 * null words) + the 5 word args to a 7-arg entry. (bytes 068c-06bb;
 * 48 B; the 2x push 0 at 069d/069f.) */
void far TokenFwd5(WORD a, WORD b, WORD c, WORD d, WORD e)
{
    extern void far tokenEntry7(WORD, WORD, WORD, WORD, WORD, WORD, WORD);
                             /* R4: zeros are the LAST C args (target
                              * pushes them first, 0x069d/0x069f). */
    tokenEntry7(a, b, c, d, e, 0, 0);
}

/* ?TokenCommit @ 1058:06bc (the 434-byte token commit; fn23 of the
 * 0447-068b chain - near-calls TokenEval at 0x06ed, the push-cs
 * call-ptr idiom 0x06ec/0x06ed, add sp,0xa) - 0x4c-locals frame
 * (CHK(0x4c) 0x06c6); pushes si AND di (0x06ce/0x06cf).
 *
 * Args (7 words): a1 [bp+6] = si, a2 [bp+8], a3 [bp+0xa] = di,
 * a4 [bp+0xc] (the mode word - the 0/else branch at 0x06db), a5
 * [bp+0xe], a6 [bp+0x10], a7 [bp+0x12].
 *
 * Locals: viewPt = [bp-0x18] pair (the [0x62ea] dword, 0x06fa);
 * p28 = [bp-0xc] pair (the 0x0733 fetch); rec8 = [bp-0x14] (the
 * cx=8 copy, 0x077e); rec = [bp-8]/[bp-6] (the 0x077b fetch AND the
 * 0x07df entry3 - reused slot); key2 = [bp-0x20] pair (the 0x07bf
 * fetch); out1c = [bp-0x1c] pair (the big-call out, 0x075b); res =
 * [bp-4] (0x06d6, the return); flag = [bp-0x29] (0x06f6/0x07b2);
 * obj28 = [bp-0x28], obj4e = [bp-0x4e] (0x0702 ctor + the 0x0714/
 * 0x071f pair; the 0x083b-0x085f exit run = term(&4e), term(&28),
 * term(&4e) - the doubled &4e at 0x083c/0x0856, FLAG as in Eval).
 *
 * The early arm (a4 == 0): forwards (a1, a2, a3, a6, a7) to
 * TokenEval (skipping a4/a5 - the forward skips the mode word it
 * branched on), DROPS the result, returns res = 0 (0x06f3 jmp
 * 0x0862). */
extern WORD far tokenCommitObjOpen(WORD far *obj);
                             /* 0x0714: (&obj4e) -> ax; NO caller
                              * cleanup (FLAG a, as Eval) */
extern BYTE far tokenCommitObjQuery(WORD far *obj, WORD open);
                             /* 0x071f: (&obj4e, open) -> al;
                              * add sp,6 */
extern void far tokenCommitObjCtor(WORD far *obj);
                             /* 0x0707: (&obj28); add sp,4 */
extern WORD far * far tokenCommitFetch28(WORD far *obj, WORD si);
                             /* 0x0733: (&obj28, si) -> dx:ax;
                              * add sp,6 */
extern void far tokenCommitEntry8(WORD a2, WORD di, WORD far *viewPt,
                                  WORD off28, WORD seg28, WORD a6,
                                  WORD a7, WORD far *out1c);
                             /* 0x075b: the 10-word entry
                              * (add sp,0x14) */
extern WORD far * far tokenCommitFetchC(WORD a4);
                             /* 0x07bf: (a4) -> dx:ax; add sp,2 */
extern WORD far * far tokenCommitEntry3(WORD off2, WORD seg2,
                                        LONG viewPair);
                             /* 0x07d7: (key2 off, key2 seg, the view
                              * dword BY VALUE) -> dx:ax; add sp,8 - the
                              * dword view rides ONE long push
                              * (66 ff 76 e8 @ 0x07cd). R3: was 4 WORDs */
extern void far tokenCommitSelect(WORD si, WORD word0);
                             /* 0x07f3: (si, *(WORD far *)rec);
                              * add sp,4 - result unused */
extern void far tokenCommitSelect2(WORD si, WORD res);
                             /* 0x0816: R4 (si, res); add sp,4 */
extern void far tokenCommitSelect3(WORD si, LONG out1c);
                             /* 0x0825: R4 (si, dword out1c);
                              * add sp,6 - the dword rides one long
                              * push (66 ff 76 f6) */
extern void far tokenCommitRelease(WORD off2, WORD seg2);
                             /* 0x0833: (key2 off, key2 seg);
                              * add sp,4 */

WORD far TokenCommit(WORD a1, WORD a2, WORD a3, WORD a4, WORD a5,
                     WORD a6, WORD a7)
{
    WORD far *p28;       /* [bp-0xc] pair */
    WORD far *rec;       /* [bp-8] pair (two lives, see header) */
    WORD far *key2;      /* [bp-0x20] pair */
    WORD out1c[2];       /* [bp-0x1c] pair (the big-call out) */
    TOKREC8 rec8;        /* [bp-0x14] */
    WORD res;            /* [bp-4] */
    BYTE flag;           /* [bp-0x29] */
    TOKREC8 obj28;       /* [bp-0x28] (8 B - R4 resize) */
    BYTE obj4e[36];      /* [bp-0x4e..-0x2b] (36 B - R4 resize; the
                          * frame sums to the target `mov ax,0x4c`
                          * @ 0x06c6) */
    WORD vPt[2];         /* [bp-0x18] pair (R3: the [0x62ea] POINT as a
                          * WORD[2] array - `66 a1 ea 62` @ 0x06fa; the
                          * entry8 arg is ss:&[bp-0x18] @ 0x0752, the
                          * entry3/verify args its dword value) */
    register WORD si, di;

                             /* R4: CHK(0x4c) REMOVED - the -N frame
                              * check already emits the target's
                              * `mov ax,0x4c; lcall` head (0x06c6-0x06cd);
                              * the explicit call duplicated it (+8 B,
                              * `push 0x4c; lcall; pop cx`). */
    si = a1;                                       /* 0x06d0 */
    di = a3;                                       /* 0x06d3 */
    res = 0;                                       /* 0x06d6 */
    if (a4 == 0) {                                 /* 0x06db */
        TokenEval(si, a2, di, a6, a7);
                             /* 0x06e1-0x06f0: R4 - the target pushes
                              * (a7, a6, di, [bp+8], si), so the C list
                              * is (si, a2, di, a6, a7): the params
                              * ride the SI/DI register copies (0x06d0/
                              * 0x06d3), NOT memory reloads - the R3
                              * render spelled a1/a3 and got `ff 76 06/
                              * ff 76 0a` pushes. The result is
                              * dropped. */
        return res;                                /* 0x06f3 -> 0x0862 */
    }
    flag = 1;                                      /* 0x06f6 */
    *(LONG far *)vPt = view62eaL;                  /* 0x06fa */
    tokenCommitObjCtor((WORD far *)&obj28);                     /* 0x0707 */
    if (tokenCommitObjQuery((WORD far *)obj4e,
                            tokenCommitObjOpen((WORD far *)obj4e)) != 0)
        goto exit;                                 /* 0x0729 */
    p28 = tokenCommitFetch28((WORD far *)&obj28, si);           /* 0x0733 */
    tokenCommitEntry8(a2, di, vPt, FP_OFF(p28), FP_SEG(p28),
                      a6, a7, out1c);              /* 0x075b */
    if (di != 0) {                                 /* 0x0763 */
        rec = (WORD far *)tokenTableFetch(di, table631aOff,
                                          table631aSeg);
                             /* R4: the target pushes ([0x631c],
                              * [0x631a], di) @ 0x0767-0x076f, so the C
                              * list is (key, off, seg) - the KEY is
                              * param 1 (first-pushed = LAST arg). The
                              * shared decl changes with this; Eval/
                              * Dispose/Popup sites agree. */
        {
            WORD far *q = *(WORD far * far *)((char far *)rec + 2);
                             /* R4 rec8 law (all six cx=8 sites): the
                              * target runs les [rec-local] + les
                              * es:[bx+2] (0x0783/0x0786) then pushes
                              * (q[1], q[0]+2) with cx=8 - so the call
                              * is tokenRec8Init(&rec8, q[0]+2, q[1]),
                              * NOT a TOKREC8 struct-assign (the R3
                              * assignment rendered ONE les with
                              * [bx+2]/[bx+4] reads). */
            tokenRec8Init(&rec8, q[0] + 2, q[1]);
        }
        if (tokenRec8Verify(&rec8, *(LONG far *)vPt))
            flag = 0;                              /* 0x07ae-0x07b2 */
    }
    if (flag != 0) {                               /* 0x07b6 */
        key2 = tokenCommitFetchC(a4);              /* 0x07bf */
        rec = tokenCommitEntry3(FP_OFF(key2), FP_SEG(key2),
                                *(LONG far *)vPt);
                             /* 0x07d7; the byte push order is
                              * (key2 off, key2 seg, viewL) - the view
                              * rides ONE dword push @ 0x07cd */
        if (*(LONG far *)&rec != 0L) {             /* 0x07e5: R4 - the
                              * target compares the LOCAL dword
                              * directly (`66 83 7e f8 00` @ 0x07e5);
                              * deref-through-the-pointer rendered
                              * les+es-cmp. */
            tokenCommitSelect(si, *(WORD far *)rec);
                             /* 0x07ec-0x07f8; result unused */
            res = *(WORD far *)rec;                /* 0x07fb */
        } else if (a5 != 0) {                      /* 0x0806 */
            res = a5;                              /* 0x080c */
            tokenCommitSelect2(si, res);           /* 0x0812: R4 - the
                              * target pushes ([bp-4], si), so the C
                              * list is (si, res). */
        } else {
            tokenCommitSelect3(si, *(LONG far *)out1c);
                             /* 0x0820-0x082a: R4 - target pushes
                              * (66:[bp-0x1c], si), C list (si,
                              * out1cL). */
        }
        tokenCommitRelease(FP_OFF(key2), FP_SEG(key2));
                             /* 0x082d-0x0838 */
    }
exit:
    tokenObjTerm((WORD far *)obj4e);                           /* 0x083b */
    tokenObjTerm((WORD far *)&obj28);                           /* 0x0848 */
    tokenObjTerm((WORD far *)obj4e);                           /* 0x0855 */
    return res;                                    /* 0x0862 */
}

/* ?TokenDispose @ 1058:086e (the 543-byte token dispose; fn24 of the
 * 0447-086b chain - near-calls TokenEval at 0x08ea, the push-cs
 * call-ptr idiom 0x08e9/0x08ea, add sp,0xa) - 0x50-locals frame
 * (CHK(0x50) 0x0878); pushes si (0x0880) and CLEARS di (0x0885 - the
 * return register: every early exit returns 0, the success arms
 * return di = a word lifted from a fetched record).
 *
 * Args (5 words): rec far ([bp+6]/[bp+8], les'd 0x0887), a4 [bp+0xa],
 * a5 [bp+0xc] = si (the mode word - the 0/else branch at 0x08d6),
 * a6 [bp+0xe] (the fetch key), a7 [bp+0x10].
 *
 * Locals: w14 = [bp-0xc] (the word AT rec->[0x14]'s target, 0x088e);
 * w1a = [bp-0xe] (rec->[0x1a], 0x0897); w18 = [bp-0x10]
 * (rec->[0x18], 0x08a1); viewPair = [bp-6]/[bp-4] (the [0x62ea]
 * dword, 0x08a8); outA = [bp-0xa]/[bp-8] (the big-call out AND the
 * 0x09c6 pass-through); r28 = [bp-0x20]/[bp-0x1e] (the 0x092a
 * fetch); rec8 = [bp-0x18] (the cx=8 copy, 0x0975); rec2 =
 * [bp-0x1c]/[bp-0x1a] (the si fetch 0x0967 AND the 0x09e5 entry3 -
 * reused slot, as in Commit); r3 = [bp-0x24]/[bp-0x22] (the 0x09bb
 * fetch); flag = [bp-0x2d] (0x08f3/0x09a9); obj2c = [bp-0x2c],
 * obj52 = [bp-0x52] (0x08f7 ctor + the 0x0909/0x0914 pair; the
 * 0x0a5b-0x0a7f exit run = term(&52), term(&2c), term(&52)). */
extern WORD far tokenDisposeObjOpen(WORD far *obj);
                             /* 0x0909: (&obj52) -> ax; NO caller
                              * cleanup (FLAG a, as Eval) */
extern BYTE far tokenDisposeObjQuery(WORD far *obj, WORD open);
                             /* 0x0914: (&obj52, open) -> al;
                              * add sp,6 */
extern void far tokenDisposeObjCtor(WORD far *obj);
                             /* 0x08fc: (&obj2c); add sp,4 */
extern WORD far * far tokenDisposeFind2(WORD far *obj, WORD w14);
                             /* 0x092a: (&obj2c, w14) -> dx:ax;
                              * add sp,6 */
extern void far tokenDisposeArm10(WORD a4, WORD si, WORD far *viewPair,
                                  WORD off28, WORD seg28, WORD w1a,
                                  WORD w18, WORD far *outA);
                             /* 0x094f: the 10-word entry
                              * (add sp,0x14) */
extern WORD far * far tokenDisposeFetchE(WORD a6);
                             /* 0x09bb: (a6) -> dx:ax; add sp,2 */
extern void far tokenDisposeMove2(WORD far *outPt, LONG v);
                             /* 0x09d3: (ss:&outA - the ADDRESS, pushed
                              * 0x09c6-0x09ca; the dword at r28's target
                              * +0x14 = 66 26 ff 77 14 @ 0x09ce); add
                              * sp,8. R3: was (LONG, LONG) - the first
                              * arg is the &outA far ptr, not the value */
extern WORD far * far tokenDisposeEntry3(WORD off3, WORD seg3,
                                         LONG viewPair);
                             /* 0x09e5: (r3 off, r3 seg, the view dword
                              * BY VALUE - ONE dword push @ 0x09db)
                              * -> dx:ax; add sp,8. R3: was 4 WORDs */
extern void far tokenDisposeDo4(WORD off, WORD seg, WORD outA1,
                                WORD outA0);
                             /* 0x0a06/0x0a41: (rec off, rec seg,
                              * outA[1], outA[0]); add sp,8 - SAME
                              * entry both arms */
extern void far tokenDisposeDo4b(WORD off, WORD seg, WORD w1a,
                                 WORD w18);
                             /* 0x0a28: (rec off, rec seg, w1a, w18);
                              * add sp,8 */
extern void far tokenDisposeRelease(WORD off3, WORD seg3);
                             /* 0x0a4f: (r3 off, r3 seg); add sp,4 */

WORD far TokenDispose(WORD far *rec, WORD a4, WORD a5, WORD a6, WORD a7)
{
    WORD far *r28;       /* [bp-0x20] pair */
    WORD far *rec2;      /* [bp-0x1c] pair */
    WORD far *r3;        /* [bp-0x24] pair */
    WORD outA[2];        /* [bp-0xa] pair */
    TOKREC8 rec8;        /* [bp-0x18] */
    WORD w14, w1a, w18;  /* [bp-0xc]/[bp-0xe]/[bp-0x10] */
    BYTE flag;           /* [bp-0x2d] */
    TOKREC8 obj2c;       /* [bp-0x2c] (8 B - R4 resize, as Eval) */
    BYTE obj52[38];      /* [bp-0x52..-0x2d] (38 B - R4 resize; the
                          * frame sums to the target `mov ax,0x50`
                          * @ 0x0878) */
    WORD vPt[2];         /* [bp-6] pair (R3: the [0x62ea] POINT as a
                          * WORD[2] array - `66 a1 ea 62` @ 0x08a8; the
                          * arm10 arg is ss:&[bp-6] @ 0x0949, the
                          * viewOk/verify/entry3 args its dword value) */
    register WORD si, di;
    LONG dl;

                             /* R4: CHK(0x50) REMOVED - the -N frame
                              * check already emits the target's
                              * `mov ax,0x50; lcall` head (0x0878-87f);
                              * obj2c/obj52 resize to TOKREC8/38 B (the
                              * R3 WORD[1] shrank the frame to 0x2c).
                              * R4 reg-order law: the target loads
                              * si = a5 FIRST then di = 0 (0x0882/85) -
                              * the first `register` declared gets SI;
                              * the R3 render assigned di first. */
    si = a5;                                       /* 0x0882 */
    di = 0;                                        /* 0x0885 */
                             /* R4 double-les law: the target runs
                              * les [bp+6] + les es:[bx+0x14] (0x0887/
                              * 0x088a) and reads the word AT the
                              * target (0x088e) - the R3 render stored
                              * the dword to a local then deref'd. */
    w14 = *(WORD far *)*(WORD far * far *)((char far *)rec + 0x14);
                                                   /* 0x0887-0x0892 */
    w1a = *(WORD far *)((char far *)rec + 0x1a);   /* 0x0894 */
    w18 = *(WORD far *)((char far *)rec + 0x18);   /* 0x089e */
    *(LONG far *)vPt = view62eaL;                  /* 0x08a8 */
    if (!tokenViewOk(*(LONG far *)vPt))            /* 0x08b0 */
        return di;                                 /* 0x0a82 (0) */
    tokenTaggedCall(FP_OFF(rec), FP_SEG(rec), 0xfd80, 0xfe20);
                             /* 0x08c2-0x08d3 (Raise's shared helper);
                              * R4 - target pushes (0xfe20, 0xfd80,
                              * [bp+8], [bp+6]) so the C list is
                              * (rec.off, rec.seg, 0xfd80, 0xfe20); the
                              * R3 render reversed all four */
    if (a6 == 0) {                                 /* 0x08d6 */
        TokenEval(w14, a4, si, w1a, w18);
                             /* 0x08dc-0x08ed: the NEAR call, 5 words;
                              * result dropped */
        return di;                                 /* 0x08f0 -> 0x0a82 */
    }
    flag = 1;                                      /* 0x08f3 */
    tokenDisposeObjCtor((WORD far *)&obj2c);                    /* 0x08fc */
    if (tokenDisposeObjQuery((WORD far *)obj52,
                             tokenDisposeObjOpen((WORD far *)obj52)) != 0)
        goto exit;                                 /* 0x091e */
    r28 = tokenDisposeFind2((WORD far *)&obj2c, w14);           /* 0x092a */
    tokenDisposeArm10(a4, si, vPt, FP_OFF(r28), FP_SEG(r28),
                      w1a, w18, outA);             /* 0x094f */
    if (si != 0) {                                 /* 0x095a */
        WORD far *q;
        rec2 = (WORD far *)tokenTableFetch(si, table631aOff,
                                           table631aSeg);
                             /* 0x095e-0x096c: R4 (key, off, seg) */
        q = *(WORD far * far *)((char far *)rec2 + 2);
        tokenRec8Init(&rec8, q[0] + 2, q[1]);
                             /* 0x0975-0x098f: the R4 rec8 law */
        if (tokenRec8Verify(&rec8, *(LONG far *)vPt))
            flag = 0;                              /* 0x09a5-0x09a9 */
    }
    if (flag == 0) {                               /* 0x09ad */
        di = si;                                   /* 0x0a59 */
        goto exit;
    }
    r3 = tokenDisposeFetchE(a6);                   /* 0x09bb */
    tokenDisposeMove2(outA,
                      *(LONG far *)((char far *)r28 + 0x14));
                             /* 0x09c6-0x09d8: (ss:&outA, the dword at
                              * r28's target +0x14); add sp,8 */
    rec2 = tokenDisposeEntry3(FP_OFF(r3), FP_SEG(r3),
                              *(LONG far *)vPt);
                             /* 0x09db-0x09f0 */
    if (*(LONG far *)&rec2 != 0L) {                /* 0x09f3: R4 - the
                              * target compares the LOCAL dword
                              * directly (`66 83 7e e4 00`) */
        tokenDisposeDo4(FP_OFF(rec), FP_SEG(rec), outA[1], outA[0]);
                             /* 0x09fa-0x0a0b */
        di = *(WORD far *)rec2;                    /* 0x0a0e */
    } else if (a7 != 0) {                          /* 0x0a16 */
        tokenDisposeDo4b(FP_OFF(rec), FP_SEG(rec), w1a, w18);
                             /* 0x0a1c-0x0a2d */
        di = a7;                                   /* 0x0a30 */
    } else {
        tokenDisposeDo4(FP_OFF(rec), FP_SEG(rec), outA[1], outA[0]);
                             /* 0x0a35-0x0a46 */
    }
    tokenDisposeRelease(FP_OFF(r3), FP_SEG(r3));
                             /* 0x0a49-0x0a57; falls into the exit run */
exit:
    tokenObjTerm((WORD far *)obj52);                           /* 0x0a5b */
    tokenObjTerm((WORD far *)&obj2c);                           /* 0x0a68 */
    tokenObjTerm((WORD far *)obj52);                           /* 0x0a75 */
    return di;                                     /* 0x0a82 */
}

/* ?TokenFwd7 @ 1058:0a8d (the 12-word forwarder) - 4-locals frame;
 * reads the [0x131c] far pair into the v local (the 0a9f 66-form dword
 * load), pushes (a6, a5, 66:v, 0L, 0L, a4, a3, a2, a1) to the 9-arg
 * entry (12 words: 2 word args + THREE dword args + 4 word args;
 * add sp,0x18). (bytes 0a8d-0ad1; 69 B.) */
void far TokenFwd7(WORD a1, WORD a2, LONG z, WORD a3, WORD a4)
{
    extern void far tokenEntry9(WORD a1, WORD a2, LONG z1, LONG z2,
                                LONG v, WORD a3, WORD a4, WORD a5,
                                WORD a6);
    LONG v;   /* [bp-6]: ONE 66-form load (66 a1 1c 13 @ 0x0a9f) + ONE
               * dword push (66 ff 76 fa @ 0x0ab3). R4 C-order decode:
               * first-pushed = LAST arg, so the C list is (a1, a2,
               * 0L, 0L, v, z.lo, z.hi, a3, a4) - the z-halves ride as
               * direct [bp+0xa]/[bp+0xc] word pushes (0x0aa7/0x0aaa),
               * spelled *(WORD *)&z / ((WORD far *)&z)[1]. The R3
               * render pushed the [0x131c] pair as two words and word
               * zeros at the FRONT - different bytes at every site. */
    v = tokenPtr131cL;
    tokenEntry9(a1, a2, 0L, 0L, v, *(WORD far *)&z,
                ((WORD far *)&z)[1], a3, a4);
}

/* ?TokenFwd3b @ 1058:0ad2 (the 4-arg near forwarder to TokenFwd7) -
 * pushes [bp+c] (a4), 0 (null), [bp+a] (a3), [bp+8] (a2), [bp+6] (a1)
 * to TokenFwd7 (the push-cs near call-ptr idiom at 0af2-0af3). (bytes
 * 0ad2-0afc; 43 B.) */
void far TokenFwd3b(WORD a1, WORD a2, WORD a3, WORD a4)
{
                             /* R4 decode: the target pushes (a4, a3,
                              * 66 6a 00 = LONG 0, a2, a1) then the
                              * push-cs near call - first-pushed = LAST
                              * arg, so the C list is (a1, a2, 0L, a3,
                              * a4): a1 ONCE (the R3 render passed a1
                              * twice, which tripped si register
                              * allocation the target does not have),
                              * and the zero is a LONG (66 6a 00),
                              * not a word - matching TokenFwd7's
                              * (WORD, WORD, LONG, WORD, WORD) shape. */
    TokenFwd7(a1, a2, 0L, a3, a4);
}

/* ?TokenRaise @ 1058:0afd (the 383-byte token raise; the chain head of
 * the 0afd-0ccc near-call region - fn28 = TokenDrop near-calls it at
 * 0x0cbf) - 0x1c-locals frame (CHK(0x1c) 0x0b07); pushes si only
 * (0x0b0f; NO di - unlike Eval/Commit/Dispose/Menu).
 *
 * CROSSWALK NOTE (supersedes the p1-draft twin guess): the pilot twin
 * is NOT MAIN16 0x1176 (RosterPtrGetAlt, a 13-line accessor). The
 * flagged family has no decompiled twin anywhere: MAIN16.DLL seg 1058
 * (ord 12, 8139 B, extracted /tmp/main16_1058.bin) decompiles as 35
 * functions with ONE gap [0x0be0,0x1145) holding 0x0c1e/0x0ce3/0x0ff0
 * (CHK 8/0xb8/0x30 - sizes 0xc5/0x30d/0x158, none matching 383 B);
 * and this family's distinctive literal pair `push 0xfe20; push
 * 0xfd80` (0x0bb4/0x0bb7 here and in TokenDispose 0x08c2/0x08c5)
 * appears in NO MAIN16.DLL segment (all 57 scanned). Shapes are
 * byte-driven from HH16 with the pilot TU's C++ front-end marshal
 * (66-forms + dword pushes throughout, per TOOLCHAIN.md's marshal
 * law).
 *
 * Args (12 words; every cite = this span):
 *   [bp+6]/[bp+8] rec far (les'd at 0x0b13)
 *   [bp+0xa],[bp+0xc] a word pair passed through (0x0be6/0x0be3)
 *   [bp+0xe],[bp+0x10] two words passed through (0x0be0/0x0bdd)
 *   [bp+0x12] a LONG passed through as one dword (66 ff 76 12 0x0bd9)
 *   [bp+0x14] inside that long (never read separately)
 *   [bp+0x16],[bp+0x18],[bp+0x1a] three words (0x0bfa/0x0bf7/0x0bf4)
 *   [bp+0x1c] si (0x0b10)
 *
 * Locals: viewPair=[bp-6]/[bp-4] (the [0x62ea] dword, 0x0b56);
 * recPair=[bp-0x14]/[bp-0x12] (rec->[0x14] dword, 0x0b16); w18/w16
 * = [bp-0x18]/[bp-0x16] (rec->[0x18]/[0x1a], 0x0b22/0x0b2c); done
 * byte [bp-0x19] (0x0b33); hasCur byte [bp-0xc], hasPost byte
 * [bp-0xb] (0x0b70/0x0b72); curPair = [bp-0x10]/[bp-0xe] (the
 * [0x631a] table fetch, 0x0b8d); cursor = [bp-0x1e]/[bp-0x1c]
 * (rec+0x24 when rec->[0x2c] else 0:0, 0x0b37-0x0b53); outPt =
 * [bp-0xa]/[bp-8] (written THROUGH ss:&[bp-0xa] by the 0x0bfd
 * placement entry - the callee fills it, then the epilogue arms
 * read it).
 *
 * FLAG (the no-cleanup cell): the 0x0bfd entry cleans its 19 words
 * (add sp,0x26) but the two cx=8 deref-compare calls (0x0ba9/0x0c22)
 * and the struct-copy helpers leave their words to the `lea
 * sp,[bp-2]` epilogue - the module-wide idiom (same in Eval 0x053b,
 * Commit 0x0795, Dispose 0x098f, Popup 0x0d34/0x0d53, Menu
 * 0x11c5/0x15c4); rendered as struct assignments (the BCC helper
 * call) + flag bytes. The 0x0c39/0x0c69 arms' exact callees are
 * fixup-masked; named by role. */
extern BYTE far tokenContains(WORD far *inner, LONG viewPair);
                             /* 0x0ba9/0x0c22: (deref(cur)+2 far, the
                              * view dword BY VALUE - ONE dword push
                              * `66 ff 76 fa` @ 0x0ba5/0x0c1e) -> al,
                              * add sp,8; NOTE the callee's inner arg
                              * arrives as the dword push of cur+2's
                              * far VALUE. R3: was two WORDs.
                              * R5 REVERT: the R4 (LONG, WORD, WORD)
                              * q-law spelling measured +26 vs R3
                              * (385 -> 411, probecompile §3.1); the R3
                              * form is the better scorer. */
extern BYTE far tokenPlace(WORD w16lo, WORD w16hi, WORD a8, WORD curOff,
                           WORD curSeg, WORD far *viewPair, WORD resOff,
                           WORD resSeg, WORD a4, WORD a5, LONG a6,
                           WORD off14, WORD seg14, WORD w16, WORD w18,
                           WORD far *outPt);
                             /* 0x0bfd: the 19-word placement entry;
                              * params listed right-to-left (cdecl:
                              * first-pushed = last param, so the
                              * trailing WORD far * is the &[bp-0xa]
                              * the target pushes FIRST; the &[bp-6]
                              * far local rides position 6); returns
                              * the done al */
extern void far tokenMoveTagged(LONG pt, WORD id);
                             /* 0x0c43: (dword outPt, *(WORD far *)
                              * recPair) - add sp,6. R5 REVERT: the R4
                              * (WORD, LONG) reversal backfired (+26). */
extern void far tokenNudge(WORD far *rec, WORD dy, WORD dx);
                             /* 0x0c69: (rec, [bp-8]-cur->[0x16],
                              * [bp-0xa]-cur->[0x14]) - add sp,8. R5
                              * REVERT: the R4 d14/d16 order backfired. */

BYTE far TokenRaise(WORD far *rec, WORD resOff, WORD resSeg, WORD a4,
                    WORD a5, LONG a6, LONG a7, WORD a8, WORD a9)
{
    WORD far *recPair;   /* [bp-0x14] pair (rec->[0x14] dword) */
    WORD curOff, curSeg; /* [bp-0x1e]/[bp-0x1c] (rec+0x24 or 0:0).
                          * R5 REVERT: the R4 cursor[2] array attempt
                          * still registerized (Raise 411 vs R3 385). */
    WORD w18, w16;       /* [bp-0x18]/[bp-0x16] (rec->[0x18]/[0x1a]) */
    WORD far *cur;       /* [bp-0x10] pair (the [0x631a] fetch) */
    WORD outPt[2];       /* [bp-0xa]/[bp-8] (callee-filled point) */
    WORD vPt[2];         /* [bp-6] pair (R3: the [0x62ea] POINT as a
                          * WORD[2] array - `66 a1 ea 62` @ 0x0b56; the
                          * place arg is ss:&[bp-6] @ 0x0be9, the
                          * viewOk/contains args its dword value) */
    BYTE done, hasCur, hasPost;
    register WORD si;

                             /* R4: CHK(0x1c) REMOVED - the -N frame
                              * check already emits the target's
                              * `mov ax,0x1c; lcall` head (0x0b07-0x0b0e);
                              * the explicit call duplicated it (+8 B),
                              * and the local set above restores the
                              * target frame (module was 0x1a). */
    si = a9;                                       /* 0x0b10 */
    recPair = (WORD far *)*(LONG far *)((char far *)rec + 0x14);
    w16 = *(WORD far *)((char far *)rec + 0x1a);   /* 0x0b22 */
    w18 = *(WORD far *)((char far *)rec + 0x18);   /* 0x0b2c */
    done = 0;                                      /* 0x0b33 */
    if (*(BYTE far *)((char far *)rec + 0x2c)) {   /* 0x0b3a */
        curOff = FP_OFF(rec) + 0x24;               /* 0x0b41-0x0b47 */
        curSeg = FP_SEG(rec);
    } else {
        curOff = 0;                                /* 0x0b4c */
        curSeg = 0;
    }
    *(LONG far *)vPt = view62eaL;                  /* 0x0b56 */
    if (!tokenViewOk(*(LONG far *)vPt))            /* 0x0b5e, or al */
        return done;                               /* 0x0c71 (al=0) */
    hasPost = hasCur = 0;                          /* 0x0b70-0x0b75:
                            * ONE `mov al,0` + two stores (b0 00 /
                            * 88 46 f5 / 88 46 f4) - the chained-assign
                            * store commoning */
    if (si != 0) {                                 /* 0x0b78 */
        cur = (WORD far *)tokenTableFetch(table631aSeg, table631aOff, si);
                             /* R5 REVERT: back to the R3 (seg, off, key)
                              * spelling - the R4 (key, off, seg) render
                              * grew the row (+26 vs R3). */
        hasPost = tokenContains(
            (WORD far *)*(LONG far *)((char far *)cur + 2),
            *(LONG far *)vPt);                     /* 0x0ba9, al */
    }
    tokenTaggedCall(0xfe20, 0xfd80, FP_SEG(rec), FP_OFF(rec));
                             /* 0x0bb4-0x0bc5. R5 REVERT: the R4 reversal
                              * (rec.off, rec.seg, 0xfd80, 0xfe20)
                              * backfired with the rest of the round. */
    done = tokenPlace((WORD)a7, (WORD)((DWORD)a7 >> 16), a8,
                      curOff, curSeg, vPt, resOff, resSeg,
                      a4, a5, a6,
                      FP_OFF(recPair), FP_SEG(recPair), w16, w18,
                      outPt);                      /* 0x0bfd, al. R5
                            * REVERT: the R3 shr-extraction spelling
                            * scored 385; the R4 word-halves form was
                            * part of the +26. */
    if (si != 0)                                   /* 0x0c08 */
        hasCur = tokenContains(
            (WORD far *)*(LONG far *)((char far *)cur + 2),
            *(LONG far *)vPt);                     /* 0x0c22, al */
    if (!hasCur) {                                 /* 0x0c2d */
        if (hasPost)                               /* 0x0c33 */
            tokenMoveTagged(*(LONG far *)outPt,
                            *(WORD far *)recPair); /* 0x0c39 */
        else
            tokenNudge(rec,
                       (WORD)(outPt[1] -
                              *(WORD far *)((char far *)recPair + 0x16)),
                       (WORD)(outPt[0] -
                              *(WORD far *)((char far *)recPair + 0x14)));
                             /* 0x0c4d-0x0c69: the +0x14/+0x16 reads go
                              * through recPair's TARGET (les bx,
                              * [bp-0x14] twice); push order: the
                              * +0x16 delta first = the LAST param.
                              * R5 REVERT: R4 order backfired. */
    }
    return done;                                   /* 0x0c71 al=[bp-0x19] */
}

/* ?TokenDrop @ 1058:0c7c (the 80-byte token drop; fn28 of the
 * 0afd-0ccc chain - near-calls TokenRaise at 0x0cbf, push-cs idiom
 * 0x0cbe/0x0cbf, add sp,0x18 cleans its 12 words) - 4-locals frame
 * (CHK(4) 0x0c86); no si/di.
 *
 * Args (9 words): rec far ([bp+6]/[bp+8]), key [bp+0xa] (the lookup
 * arg), w [bp+0xc], w [bp+0xe], LONG [bp+0x10] (one dword,
 * 66 ff 76 10), w [bp+0x14], w [bp+0x16].
 *
 * Body: res = lookup(key) (0x0c8e: 1 word, result dx:ax into the
 * [bp-6] pair, add sp,2); TokenRaise(rec, resOff, resSeg, w_c, w_e,
 * long, 0L, w_14, w_16) - the 0 dword rides ONE dword push (66 6a 00
 * 0x0ca5) = TokenRaise's second LONG; the res pair rides two word
 * pushes (0x0cb5/0x0cb2), NOT a dword - so the two WORD args. */
extern void far * far tokenDropLookup(WORD key);  /* 0x0c8e */

void far TokenDrop(WORD far *rec, WORD key, WORD a3, WORD a4, LONG a5,
                   WORD a6, WORD a7)
{
    WORD far *res;

                             /* R4: CHK(4) REMOVED - the -N frame check
                              * already emits the target's `mov ax,4;
                              * lcall` head (0x0c86-0x08cd); the explicit
                              * call duplicated it (+8 B). */
    res = (WORD far *)tokenDropLookup(key);                    /* 0x0c8e */
    TokenRaise(rec, FP_OFF(res), FP_SEG(res), a3, a4, a5, 0L, a6, a7);
                             /* 0x0c9f-0x0cc2: the 12 words, cited in
                              * the header above */
}

/* ?TokenPopup @ 1058:0ccc (the 255-byte token popup) - 0x22-locals
 * frame (CHK(0x22) 0x0cd6); pushes si only (0x0cde).
 *
 * Args (10 words): key2 [bp+6] (the second fetch's key), key1
 * [bp+8] = si, then eight words [bp+0xa]..[bp+0x18] passed through
 * the big call (word pushes at 0x0d8b-0x0d70).
 *
 * Locals: mode = [bp-0x22]/[bp-0x20] (the [0x1320] dword, 0x0ce2);
 * r1 = [bp-6]/[bp-4] (fetch si, 0x0cf3); r2 = [bp-0xa]/[bp-8]
 * (fetch [bp+6], 0x0d0c); recA = [bp-0x12..-0x0b] (the r1 deref
 * copy, 0x0d1a); recB = [bp-0x1a..-0x13] (the r2 deref copy,
 * 0x0d39); diff = [bp-0x1e]/[bp-0x1c] (the 0x0d62 compare of the
 * two records); ok byte [bp-0x23] (the big call's al, 0x0daf).
 *
 * FLAG (open cells for the compile window): (a) the cx=8 copies
 * carry NO caller cleanup (the helper's retf N - see TOKREC8);
 * (b) the big call's three dword-0 pushes (0x0d92/0x0d95/0x0d9e)
 * are LONG params per the marshal law; (c) the 0x0d62 callee is
 * fixup-masked - named tokenDiff8 by role. */
extern WORD far * far tokenDiff8(TOKREC8 far *a, TOKREC8 far *b);
                             /* 0x0d62: (&recA, &recB) -> dx:ax pair,
                              * add sp,8 */
extern BYTE far tokenPopupEntry(WORD resOff, WORD resSeg, LONG z1,
                                WORD a, WORD c, LONG z2, LONG z3,
                                LONG mode, WORD e, WORD ten, WORD twelve,
                                WORD fourteen, WORD flag, WORD sixteen,
                                WORD eighteen);
                             /* 0x0da7: the 19-word entry (add sp,
                              * 0x26); params right-to-left; the mode
                              * dword = one LONG push (66 ff 76 de
                              * 0x0d8e) */
extern void far tokenPairRelease(WORD off, WORD seg);
                             /* 0x0db8: (diff off, diff seg) - add
                              * sp,4; the final release */

BYTE far TokenPopup(WORD key2, WORD key1, WORD a, WORD c, WORD e,
                    WORD ten, WORD twelve, WORD fourteen, WORD sixteen,
                    WORD eighteen)
{
    WORD far *r1, *r2;      /* [bp-6]/[bp-0xa] pairs */
    WORD far *mode;         /* [bp-0x22] pair (the [0x1320] dword).
                             * R5 REVERT: the R4 LONG modeL render grew
                             * Popup +10 vs R3 (261 -> 271, probecompile
                             * §3.1); back to the R3 form. */
    TOKREC8 recA, recB;     /* [bp-0x12]/[bp-0x1a] copies */
    WORD far *diff;         /* [bp-0x1e] pair */
    BYTE ok;                /* the [bp-0x23] spill */
    register WORD si;

                             /* R4: CHK(0x22) REMOVED - the -N frame
                              * check already emits the target's
                              * `mov ax,0x22; lcall` head (0x0cd6-0x0cdd);
                              * the explicit call duplicated it (+8 B). */
    si = key1;                                       /* 0x0cdf */
    mode = (WORD far *)MK_FP(mode1320Seg, mode1320Off);
                             /* R5 REVERT: R3 form; modeL backfired. */
    r1 = (WORD far *)tokenTableFetch(table631aSeg, table631aOff, si);
                             /* 0x0cea-0x0cf8. R5 REVERT: the R4
                              * (key, off, seg) order grew the row. */
    r2 = (WORD far *)tokenTableFetch(table631aSeg, table631aOff, key2);
                             /* 0x0d01-0x0d11. R5 REVERT: R3 order. */
    *(TOKREC8 far *)&recA =
        *(TOKREC8 far *)((char far *)*(LONG far *)((char far *)r1 + 2)
                         + 2);                       /* 0x0d1a-0x0d34.
                              * R5 REVERT: the R4 rec8 q-law render was
                              * part of the Popup +10 backfire. */
    *(TOKREC8 far *)&recB =
        *(TOKREC8 far *)((char far *)*(LONG far *)((char far *)r2 + 2)
                         + 2);                       /* 0x0d39-0x0d53 */
    diff = tokenDiff8(&recB, &recA);                 /* 0x0d62 */
    ok = tokenPopupEntry(FP_OFF(diff), FP_SEG(diff), 0L, a, c, 0L, 0L,
                         *(LONG far *)mode, e, ten, twelve, fourteen,
                         (WORD)(si != 0), sixteen, eighteen);
                             /* 0x0d70-0x0dac; the flag is the si?1:0
                              * materialization at 0x0d76-0x0d81 */
    tokenPairRelease(FP_OFF(diff), FP_SEG(diff));    /* 0x0db2 */
    return ok;                                       /* 0x0dc0 al */
}

/* ?TokenFwd14 @ 1058:0dcb (the 14-word far forwarder) - 10-locals
 * frame (CHK(0xa) 0x0dd5; res pair [bp-0xa]/[bp-8], the else-arm temp
 * pair [bp-6]/[bp-4], the al spill [bp-0xb]). (bytes 0dcb-0e8a; 191 B.)
 * R3 RE-RENDER (author roll 2026-10-21; was -35, the old render's
 * arm/call shapes were guesses): the bytes show
 *   1. a 0-arg open whose dx:ax pair parks in res (0x0de4-0x0dec) -
 *      ONLY on the fp arm;
 *   2. fp != NULL (`66 83 7e 06 00` dword null test @ 0x0ddd): a 4-arg
 *      attach entry with (res off, res seg, fp off, fp seg) - the res
 *      pair FIRST (0x0def-0x0dfb, add sp,8);
 *      else: a 3-arg table entry ([bp+0xa], [0x631a], [0x631c]) whose
 *      dx:ax parks in the [bp-6] pair (0x0e05-0x0e1b), then the dword
 *      AT that pair's target +2 into res (`les bx,[bp-6];
 *      mov eax,es:[bx+2]` 0x0e1e-0x0e26);
 *   3. the 19-slot big call (0x0e2a-0x0e65, add sp,0x26): (res off,
 *      res seg, [bp+0xc]..[bp+0x1a] nine words, LONG [bp+0x1c] as ONE
 *      dword push (66 ff 76 1c @ 0x0e3e), [bp+0x20]..[bp+0x26], a
 *      literal 0 (6a 00 @ 0x0e30), [bp+0x28], [bp+0x2a]) - returns a
 *      BYTE spilled to [bp-0xb] (0x0e68);
 *   4. if fp != NULL, a 2-arg result entry with the res pair
 *      (0x0e72-0x0e7d, add sp,4); return the spilled al.
 * Own args (19 slots): fp far [bp+6]/[bp+8], c [bp+0xa], LONG z
 * [bp+0xc]/[bp+0xe], d..i [bp+0x10]..[bp+0x1a], LONG lg
 * [bp+0x1c]/[bp+0x1e], j..o [bp+0x20]..[bp+0x2a]. */
BYTE far TokenFwd14(WORD far *fp, WORD c, LONG z, WORD d, WORD e,
                    WORD f, WORD g, WORD h, WORD i, LONG lg, WORD j,
                    WORD k, WORD l, WORD m, WORD n, WORD o)
{
    extern WORD far * far fwd14Open(void);         /* 0x0de4, 0-arg */
    extern WORD far * far fwd14Attach(WORD resOff, WORD resSeg,
                                      WORD fpOff, WORD fpSeg);
                             /* 0x0dfb: add sp,8 */
    extern WORD far * far fwd14Table(WORD a, WORD off, WORD seg);
                             /* 0x0e10: ([bp+0xa], [0x631a], [0x631c]);
                              * add sp,6 */
    extern BYTE far fwd14Big(WORD resOff, WORD resSeg, WORD zLo,
                             WORD zHi, WORD d, WORD e, WORD f, WORD g,
                             WORD h, WORD i, LONG lg, WORD j, WORD k,
                             WORD l, WORD m, WORD zero, WORD n, WORD o);
                             /* 0x0e60: the 19-slot entry; add sp,0x26;
                              * the literal 0 rides p17 (6a 00 @
                              * 0x0e30, BETWEEN m and n) */
    extern void far fwd14Result(WORD off, WORD seg);  /* 0x0e78 */
    WORD far *res;       /* [bp-0xa] pair (the fp-arm open + the
                          * else-arm deref result) */
    WORD far *t3;        /* [bp-6] pair (the else-arm table pair) */
    BYTE r;

                             /* R4: CHK(4) REMOVED - the -N frame check
                              * already emits the target's `mov ax,4;
                              * lcall` head (0x0c86-0x08cd); the explicit
                              * call duplicated it (+8 B). The 1-word
                              * fetch cleanup `pop cx` vs the target's
                              * `add sp,2` (0x0c96) is the named
                              * pop-fusion cell (owner-shapes §tuples).
                              */
    if (fp != NULL) {                              /* 0x0ddd */
        res = fwd14Open();                         /* 0x0de4-0x0dec */
        fwd14Attach(FP_OFF(res), FP_SEG(res),
                    FP_OFF(fp), FP_SEG(fp));       /* 0x0def-0x0e00 */
    } else {
        t3 = fwd14Table(c, table631aOff, table631aSeg);
                             /* 0x0e05-0x0e1b: dx:ax -> [bp-6]/[bp-4] */
        res = (WORD far *)*(LONG far *)((char far *)t3 + 2);
                             /* 0x0e1e-0x0e26: the dword at t3+2 */
    }
    r = fwd14Big(FP_OFF(res), FP_SEG(res),
                 *(WORD far *)&z, ((WORD far *)&z)[1],
                 d, e, f, g, h, i, lg, j, k, l, m, 0, n, o);
                             /* 0x0e2a-0x0e68: the [bp-0x8]/[bp-0xa]
                              * res pair pushed LAST (deepest = params
                              * 1-2); R4 - the z halves ride DIRECT
                              * [bp+0xc]/[bp+0xe] pushes (0x0e54/0x0e57):
                              * the (WORD)z / shr-extraction spelling
                              * rendered the `66 8b 46 .. / 66 c1 e8 10`
                              * dance; lg as ONE dword push (0x0e3e);
                              * al -> [bp-0xb] @ 0x0e68 */
    if (fp != NULL)                                /* 0x0e6b */
        fwd14Result(FP_OFF(res), FP_SEG(res));     /* 0x0e72-0x0e7d */
    return r;                                      /* 0x0e80-0x0e89 */
}

/* ?TokenFwd14b @ 1058:0e8a (the 15-slot near forwarder to TokenFwd14)
 * - 0-locals frame (33 c0 @ 0x0e94). (bytes 0e8a-0ed6; 77 B.)
 * R3 RE-RENDER (author roll 2026-10-21; was -13, the old render had a
 * 10-word frame): own args = 15 slots: a1..a7 [bp+6]..[bp+0x12], LONG
 * a8 [bp+0x14]/[bp+0x16], b1..b6 [bp+0x18]..[bp+0x22]. The forward
 * pushes 19 slots (0x0e9b-0x0ec9, add sp,0x26): b6..b1, LONG a8 as ONE
 * dword push (66 ff 76 14 @ 0x0ead), a7..a2, LONG 0 (66 6a 00 @
 * 0x0ec3 -> Fwd14's z = [bp+0xc]/[bp+0xe]), a1, LONG 0 (66 6a 00 @
 * 0x0ec9 -> Fwd14's fp = NULL). The call is the push-cs NEAR idiom
 * (0x0ecc/0x0ecd); the result rides al back with NO spill
 * (add sp,0x26; pop ds; pop bp; dec bp; retf). */
BYTE far TokenFwd14b(WORD a1, WORD a2, WORD a3, WORD a4, WORD a5,
                     WORD a6, WORD a7, LONG a8, WORD b1, WORD b2,
                     WORD b3, WORD b4, WORD b5, WORD b6)
{
    return TokenFwd14((WORD far *)0L, a1, 0L, a2, a3, a4, a5, a6, a7,
                      a8, b1, b2, b3, b4, b5, b6);
}
                             /* pushes (0x0e9b-0x0ec9): b6,b5,b4,b3,b2,
                              * b1, dword a8, a7,a6,a5,a4,a3,a2, 0L,
                              * a1, 0L - fp NULL always (the final
                              * 66 6a 00 = Fwd14's [bp+6]/[bp+8]) */

/* ?TokenSpan @ 1058:0ed7 (the span predicate) - 4-locals frame
 * (CHK(4) 0x0ee1); pushes si AND di (0x0ee9/0x0eea). THE SPLIT-TAIL
 * LOOP: the entry jmps straight to the out-of-line loop head at
 * 0x0f2f (0x0eeb: eb 42), whose call re-enters the body at 0x0eed -
 * the BCC function-split; see TokenSpanTail below. Args (2 words):
 * lo [bp+6], hi [bp+8]. Local: pt = [bp-6]/[bp-4], filled THROUGH
 * ss:&[bp-6] by the 0x0ef2 fetch (the callee writes the pair).
 *
 * Byte flow: si = pt[1] - hi; if |si| >= [0x1316] -> 0x0f24 return 1
 * (0x0efa-0x0f0d, the cdq/xor/sub abs idiom); di = pt[0] - lo;
 * if |di| < [0x1316] -> jmp 0x0f2f (the loop back-edge, 0x0f22);
 * else fall into 0x0f24 return 1. The first fetched point outside
 * EITHER span bound ends the walk with 1; the iterator's exhaustion
 * returns 0 (the split tail's mov al,0). */
extern BYTE far spanIterate(void);
                             /* 0x0f2f: the split tail's 0-arg call;
                              * nonzero = a point was fetched */
extern void far spanFetch(WORD far *pt);
                             /* 0x0ef2: (&pt) fills the pair;
                              * add sp,4 */

BYTE far TokenSpan(WORD lo, WORD hi)
{
    WORD pt[2];          /* [bp-6]/[bp-4] */
    register WORD si, di;

                             /* R4 (owner-shapes 2026-10-21): the
                              * target [0x0ed7,0x0f43) is ONE 108-B
                              * function with a do-tail LOOP - the entry
                              * jmps OVER the body to the condition call
                              * at 0x0f2f whose `jne 0x0eed` re-enters
                              * the body; there is NO separate
                              * TokenSpanTail function (the census split
                              * the span at 0x0f2f mid-function). The
                              * R4 goto-tail spelling lays the blocks in
                              * target order: entry jmp L2 / L1 body /
                              * return-1 arm / L2 tail with `mov al,0`.
                              * The R3 for(;;) form laid the condition
                              * FIRST (no entry jmp) + jumped to the
                              * CHK call, and rendered the abs via the
                              * ternary (neg/jmp) - the target's
                              * `cwd / xor ax,dx / sub ax,dx` IS the
                              * abs() intrinsic. TokenSpanTail is
                              * DELETED below. */
    goto L2;
L1:
    spanFetch(pt);             /* 0x0eed-0x0ef7 */
    si = pt[1] - hi;           /* 0x0efa-0x0f00 */
    if (abs(si) >= gTokenOff)  /* 0x0f02-0x0f0d (the abs intrinsic) */
        return 1;              /* 0x0f24 */
    di = pt[0] - lo;           /* 0x0f0f-0x0f15 */
    if (abs(di) < gTokenOff)   /* 0x0f17-0x0f22 */
        goto L2;               /* 0x0f22 -> 0x0f2f (the back-edge) */
    return 1;                  /* 0x0f24-0x0f2e */
L2:
    if (spanIterate())         /* 0x0f2f-0x0f37 */
        goto L1;               /* 0x0f36 jne 0xeed */
    return 0;                  /* 0x0f38 mov al,0 */
}

/* ?TokenSpanTail @ 1058:0f2f - RETIRED (R4): the span is ONE function;
 * the [0x0f2f,0x0f43) bytes are its loop tail, not a split function.
 * The old standalone render cost a full prologue + chkstk + call
 * (+28 B) and measured 0%. */

/* ?TokenMenu @ 1058:0f43 (the 2110-byte token menu; the biggest
 * crosswalk function) - 0x102-locals frame (CHK(0x102) 0x0f4d);
 * pushes si AND di (0x0f55/0x0f56). The token-layout walk: fetch
 * points from an iterator, measure/place them against the recE/recP
 * rects, and stop when the walked position leaves the [0x1316]
 * token-size span (the SAME bound TokenSpan tests) - then write the
 * end position through the out arg.
 *
 * CROSSWALK NOTE: no decompiled twin exists anywhere (see the
 * TokenRaise header); the p1-draft's "pilot twin 0x1148" is retired
 * (MAIN16 0x1148 = StopSound, a 5-line stage forward). Byte-driven
 * render.
 *
 * Args (19 words): rec far ([bp+6]/[bp+8], les'd 0x1132); argFar far
 * ([bp+0xa]/[bp+0xc], the 0x15b5 copy source + the 0x15ae dword
 * test); recE far ([bp+0xe]/[bp+0x10], les'd 0x0f83/0x1054/0x1148/
 * 0x1332); rec12 far ([bp+0x12]/[bp+0x14], dword-tested
 * 0x1006/0x104d/0x1051/0x10c0/0x1296/0x134c/0x13e0/0x143c/0x1747);
 * w16 [bp+0x16]; w18 [bp+0x18]; w1a LONG ([bp+0x1a], ONE dword push
 * 66 ff 76 1a at 0x12a2); siArg [bp+0x22] = si; diArg [bp+0x24] =
 * di; doneB [bp+0x26] (byte, tested 0x16b6); outFar far
 * ([bp+0x28]/[bp+0x2a], les'd 0x173c/0x176a - the OUT position).
 *
 * Locals (the [bp-x] map): menuPtr = [bp-0x5a]/[bp-0x58] (the
 * [0x1324] dword, 0x0f5d - READ, never used further in-span: the
 * 0x1781 query family's input); cur = [bp-0x54]/[bp-0x56] (the
 * walking point, init si/di 0x0fc2/0x0fc5, advanced 0x1756-0x1767);
 * spY/spX = [bp-0x50]/[bp-0x52] (the abs spans, 0x0f83-0x0fbf);
 * obj70/F6/104/62/6a/E8 = [bp-0x70]/[bp-0xf6]/[bp-0x104]/[bp-0x62]/
 * [bp-0x6a]/[bp-0xe8] (the six local objects + the 2-call pair on
 * E8 whose al gates the whole body, 0x1034-0x1036 jne 0x16c9);
 * pair16 = [bp-0x74]/[bp-0x72] (the 0x1111 product, released 0x111f
 * and 0x16de); r0 = [bp-0x42..-0x3b] (the rec-deref cx=8 copy,
 * 0x112d-0x1143, then the four span adjustments 0x1148-0x118f and
 * the two incs 0x11b3/0x11b6); r1 = [bp-0x3a..-0x33] (zeroed
 * 0x109e/0x10a3, the doubled recP words 0x10a8-0x10de, filled by
 * the 0x1104-0x1116 copy - FLAG b); mPrev = [bp-0x4a], mCur =
 * [bp-0x46..-0x43] (the LONG measure parked TWICE at 0x11d6/0x11da,
 * re-measured 0x1332-0x1349); mKeep = [bp-0x4e] (0x12cc); p2 =
 * [bp-0x80]/[bp-0x7e] (recP with the halves SWAPPED +0xc, 0x11e6 -
 * byte-real, recurs 0x1217 for rec12); w4/w6 = [bp-4]/[bp-6] (p2's
 * [4]/[0], 0x11f5-0x1205); w24/w26 = [bp-0x24]/[bp-0x26] (p12's);
 * cur2 = [bp-0x12..-0xc], cur3 = [bp-0x1a..-0x14], w20 =
 * [bp-0x22..-0x1c] (the working-rect trio, copied at
 * 0x124b-0x1268/0x12b4-0x12e9/0x139f-0x13b6/0x163f-0x1654); w32 =
 * [bp-0x32..-0x2c] (the rec12 rect, 0x129d); b0 = [bp-0xb0..-0xaa],
 * r98 = [bp-0x98..-0x92], a0 = [bp-0xa0..-0x9a], a8 =
 * [bp-0xa8..-0xa2], r90 = [bp-0x90..-0x8a], b8 = [bp-0xb8..-0xb2],
 * recC4 = [bp-0xc4..-0xbd] (the inner-loop rects); neg86/neg88 =
 * [bp-0x86]/[bp-0x88] (-r98[1]/-r98[0], 0x1482-0x1492); flags:
 * more = [bp-0x75] ((si|di)==0 at 0x0f65-0x0f74, the RETURN),
 * got = [bp-0x76] (the latch), wasGot = [bp-0x77], armGot =
 * [bp-0x78].
 *
 * STRUCTURE: setup (0x0f43-0x1319) falls into the LOOP TAIL 0x1699;
 * the tail's iterate (0-arg lcall) re-enters the body at 0x131f
 * while it returns nonzero OR while got != 0 (0x169e-0x16a8); two
 * stops end the walk (push 2 lcall 0x16ac; the 0x16bc final call
 * when doneB); the exit run 0x16c9-0x1733 releases objE8, pair16
 * (when set), obj62, obj6a (rec12 only), obj104, objF6, obj70 - in
 * that byte order; the result store (0x1736-0x1774) writes cur2
 * through outFar when more, ELSE advances cur by recP->[0x16]/
 * [0x14] and writes cur; returns more (al, 0x1775).
 *
 * The body's INNER RETRY LOOP (0x1423-0x1505): the 0x14ac triple
 * returns al; al == 0 with got set clears got and retries (jmp
 * 0x1423); al == 0 with got clear releases b0 (0x14d6), runs the
 * 0x62d2-pair placement (0x14e4) and resumes at 0x1637.
 *
 * FLAG (open cells): (a) the 0x101a/0x102b pair idiom (open, no
 * cleanup + query add sp,6) as Eval/Commit/Dispose; (b) the TWIN
 * LCALL 0x110c/0x1111 (`9a..9a..83 c4 0e`): two back-to-back
 * lcalls, then add sp,0xe against 3 stray words (dx,ax,ax pushed at
 * 0x10f1/0x1103) - an 8-byte surplus; folded into tokenMenuPair2
 * with the raw sequence cited; (c) the 0-arg lcalls 0x12ec/0x131f/
 * 0x1353/0x1699 (results in al, the iterator/probe family); (d)
 * [bp+0x12]-class far args re-passed as TWO word pushes (0x12a6/
 * 0x12a9, 0x1568/0x156b) where a far param would dword-push -
 * rendered as explicit FP_OFF/FP_SEG words; (e) the halves-swapped
 * p2 construction (see above) is verbatim. */
extern WORD far tokenMenuObjOpen(WORD far *obj);
                             /* 0x101a: (&objE8) -> ax; NO caller
                              * cleanup (FLAG a, as Eval) */
extern BYTE far tokenMenuObjQuery(WORD far *obj, WORD open);
                             /* 0x102b: (&objE8, open) -> al;
                              * add sp,6 */
extern void far tokenMenuObjCtor(WORD far *obj);
                             /* the plain ctors: 0x0fce (obj70),
                              * 0x0fdb (objF6), 0x0fe9 (obj104),
                              * 0x0ffe (obj62), 0x1012 (obj6a);
                              * add sp,4 each */
extern void far tokenMenuPlaceP(WORD offP, WORD segP, WORD far *obj);
                             /* 0x1045: ([bp+0x1e],[bp+0x20],&obj62);
                              * add sp,8 */
extern void far tokenMenuPlace12(WORD off12, WORD seg12, WORD far *obj);
                             /* 0x105a: ([bp+0x12],[bp+0x14],&obj6a);
                              * add sp,8 */
extern void far tokenMenuSet70(WORD d2, WORD d4, WORD far *obj);
                             /* 0x106f: ([0x62d2],[0x62d4],&obj70);
                              * add sp,8 */
extern void far tokenMenuSetF6(WORD off, WORD seg, WORD far *obj);
                             /* 0x1082: ([bp+6],[bp+8],&objF6);
                              * add sp,8 */
extern void far tokenMenuSet104(WORD far *obj);
                             /* 0x1096: (&obj104); add sp,4 */
extern void far tokenMenuStart12(WORD offP, WORD segP, LONG cur,
                                 WORD far *rect);
                             /* 0x1245: ([bp+0x1e],[bp+0x20],
                              * dword [bp-0x56],&cur2); add sp,0xc */
extern void far tokenMenuRect12(WORD off12, WORD seg12, LONG w1a,
                                WORD far *rect);
                             /* 0x129d: ([bp+0x12],[bp+0x14],the w1a
                              * dword,&w32); add sp,0xc */
extern WORD far * far tokenMenuFetch(WORD d2, WORD d4);
                             /* 0x10e9: ([0x6318],[0x6316]) -> dx:ax;
                              * add sp,4 - the 2-WORD shape, no key
                              * (unlike the shared 3-arg fetch) */
extern WORD far * far tokenMenuPair2(WORD far *t16, WORD d2, WORD d4);
                             /* 0x10f1-0x1116 (FLAG b): the saved
                              * dx:ax, the [0x6316] table, the pushed
                              * ax, the twin lcall; -> dx:ax */
extern LONG far tokenMenuMeasure(WORD far *h, WORD far *rect);
                             /* 0x11bf/0x133e: (dword recE->[0],&r0)
                              * -> dx:ax (the shl/shrd LONG park);
                              * add sp,8 */
extern void far tokenMenuDelta(WORD far *rect, WORD d1, WORD d2);
                             /* (far rect FIRST, then d1, d2) add sp,8 -
                              * R3 PROTO FIX: the bytes put the rect
                              * pair at [bp+6]/[bp+8] at every site
                              * (0x11a6-0x11aa lea&off topmost @ 0x11ab,
                              * 0x1289-0x128d, 0x149e-0x14a3) = param 1;
                              * the d words follow: d1 = [bp+0xa],
                              * d2 = [bp+0xc]. SIX sites: 0x11ab
                              * (rect=&r0, d1=-(recP->[0x16]),
                              * d2=-(recP->[0x14])), 0x128e (rect=&cur2,
                              * d1=LO(mCur)-[bp-0x50], d2=HI(mCur)
                              * -[bp-0x52]), 0x14a4/0x155a/0x159a/0x15d1
                              * (rect=&a0/&a8/&r90/&recC4,
                              * d1=neg86, d2=neg88) */
extern void far tokenMenuAdvance(WORD d2, WORD d4, WORD offP,
                                 WORD segP, WORD far *rect, WORD aOff,
                                 WORD aSeg);
                             /* 0x12f7/0x14e9: ([0x62d2],[0x62d4],
                              * [bp+0x1e],[bp+0x20],&cur2,[bp+0xa],
                              * [bp+0xc]); add sp,0x10 */
extern void far tokenMenuMode7(void);
                             /* 0x1314: push 7; lcall; add sp,2 */
extern void far tokenMenuMode2(void);
                             /* 0x16ae: push 2; lcall; add sp,2 */
extern BYTE far tokenMenuIterate(void);
                             /* 0x1699: the 0-arg tail iterate */
extern BYTE far tokenMenuProbe(void);
                             /* 0x12ec/0x131f/0x1353: the 0-arg probes
                              * (al consumed only at 0x1358) */
extern WORD far * far tokenMenuStep(WORD offE, WORD segE);
                             /* 0x132a: ([bp+0xe],[bp+0x10]) -> dx:ax;
                              * add sp,4; RESULT UNUSED (0x132f) */
extern BYTE far tokenMenuAdjust(WORD w16, WORD w18, WORD far *h);
                             /* 0x1369: ([bp+0x16],[bp+0x18],
                              * dword recE->[0]) -> al; add sp,8 */
extern BYTE far tokenMenuRect3(WORD far *x, WORD far *y, WORD far *z);
                             /* the 3-far rect ops (add sp,0xc):
                              * 0x13fd (p1=&cur3,p2=&w32,p3=&b0),
                              * 0x1429 (p1=&b0,p2=&cur2,p3=&r98),
                              * 0x144f (p1=&r98,p2=&w32,p3=&r98),
                              * 0x14b3 (p1=&b0,p2=&cur2,p3=&b8 - the
                              * al consumed at 0x14c7) */
extern void far tokenMenuPairOp(WORD d2, WORD d4, WORD seg16,
                                WORD off16, WORD far *b, WORD far *a);
                             /* 0x1518: ([0x6316],[0x6318],[bp-0x74],
                              * [bp-0x72],&r98,&a0); add sp,0x10 */
extern void far tokenMenuPair12A(WORD off16, WORD seg16, WORD off12,
                                 WORD seg12, WORD far *obj);
                             /* 0x1574: ([bp-0x74],[bp-0x72],
                              * [bp+0x12],[bp+0x14],&a8); add sp,0xc */
extern void far tokenMenuPair12B(WORD off16, WORD seg16, WORD far *a,
                                 WORD far *b);
                             /* 0x162f: ([bp-0x74],[bp-0x72],&a0,
                              * &r98); add sp,0xc */
extern void far tokenMenuFinish(WORD off16, WORD seg16, WORD offP,
                                WORD segP, WORD far *r, WORD far *c4);
                             /* 0x15f7: ([bp-0x74],[bp-0x72],
                              * [bp+0x1e],[bp+0x20],&r90,&recC4);
                              * add sp,0x10 */
extern void far tokenMenuFinish5(WORD off16, WORD seg16, WORD offP,
                                 WORD segP, WORD far *r);
                             /* 0x160f: ([bp-0x74],[bp-0x72],
                              * [bp+0x1e],[bp+0x20],&r90); add sp,0xc */
extern void far tokenMenuFinal(WORD far *rect);
                             /* 0x16c1: (&cur2); add sp,4 (doneB arm) */
extern void far tokenObjTerm(WORD far *obj);
                             /* the shared exit-run entry */

BYTE far TokenMenu(WORD far *rec, WORD far *argFar, WORD far *recE,
                   WORD far *rec12, WORD w16, WORD w18, LONG w1a,
                   WORD far *recP, WORD siArg, WORD diArg, BYTE doneB,
                   WORD far *outFar)
{
    WORD far *pair16;    /* [bp-0x74] pair */
    WORD far *p2;        /* [bp-0x80] pair (the swapped recP) */
    WORD far *p12;       /* [bp-0x84] pair (the swapped rec12) */
    TOKREC8 r0;          /* [bp-0x42..-0x3b] */
    WORD r1[4];          /* [bp-0x3a..-0x33] */
    WORD cur[2];         /* [bp-0x54]/[bp-0x56] */
    WORD cur2[4];        /* [bp-0x12..-0xc] */
    WORD cur3[4];        /* [bp-0x1a..-0x14] */
    WORD w20[4];         /* [bp-0x22..-0x1c] */
    WORD w32[4];         /* [bp-0x32..-0x2c] */
    WORD b0[4];          /* [bp-0xb0..-0xaa] */
    WORD b8[4];          /* [bp-0xb8..-0xb2] */
    WORD r98[4];         /* [bp-0x98..-0x92] */
    WORD a0[4];          /* [bp-0xa0..-0x9a] */
    WORD a8[4];          /* [bp-0xa8..-0xa2] */
    WORD r90[4];         /* [bp-0x90..-0x8a] */
    TOKREC8 recC4;       /* [bp-0xc4..-0xbd] */
    int spY, spX;        /* [bp-0x50]/[bp-0x52] (signed abs) */
    WORD w4, w6;         /* [bp-4]/[bp-6] */
    WORD w24, w26;       /* [bp-0x24]/[bp-0x26] */
    WORD neg86, neg88;   /* [bp-0x86]/[bp-0x88] */
    LONG mPrev, mCur, mKeep;  /* [bp-0x4a]/[bp-0x46]/[bp-0x4e] */
    WORD obj70[1], objF6[1], obj104[1], obj62[1], obj6a[1], objE8[1];
    WORD menuPtr[2];     /* [bp-0x5a] pair (R3: the [0x1324] dword as a
                          * WORD[2] array - `66 a1 24 13` @ 0x0f5d) */
    BYTE more, got, wasGot, armGot, ok;
    register WORD si, di;
    int d, d2;
    int dY, dX;          /* R3: the [bp-0x7a]/[bp-0x7c] park locals -
                          * the target stores each span subtraction
                          * before the abs (0x0f95/0x0f98, 0x0fb4/
                          * 0x0fb7), i.e. the source has a NAMED temp
                          * per span, not a folded expression */

                             /* R4: CHK(0x102) REMOVED - the -N frame
                              * check already emits the target's
                              * `mov ax,0x102; lcall` head (0x0f4d-54);
                              * the explicit call duplicated it (+8 B).
                              * R4 si/di law: the target loads si FIRST
                              * (0x0f55: [bp+0x22]) then di - the first
                              * `register` declared gets SI; under the
                              * CC24 tuple the auto-registerizer also
                              * swapped them (the named lever is -r-
                              * -rd, owner-shapes §tuples). */
    si = siArg;                                    /* 0x0f57 */
    di = diArg;                                    /* 0x0f5a */
    *(LONG far *)menuPtr = menu1324L;              /* 0x0f5d */
    more = (BYTE)((si == 0) && (di == 0));         /* 0x0f65-0x0f74 */
    got = 0;                                       /* 0x0f77 */
    wasGot = 0;                                    /* 0x0f7b */
    armGot = 0;                                    /* 0x0f7f */
    dY = (int)(*(WORD far *)((char far *)recE + 2) -
               (*(WORD far *)((char far *)recP + 0x16) + si));
                             /* 0x0f83-0x0f95: the park at [bp-0x7a] */
    spY = (WORD)((dY < 0) ? -dY : dY);             /* 0x0f98-0x0fa0.
                            * R5 REVERT: the R4 abs() intrinsic form was
                            * part of the Menu +10 backfire (2169 ->
                            * 2179); the R3 ternary scored 2169. */
    dX = (int)(*(WORD far *)recE -
               (*(WORD far *)((char far *)recP + 0x14) + di));
                             /* 0x0fa3-0x0fb4: the park at [bp-0x7c] */
    spX = (WORD)((dX < 0) ? -dX : dX);             /* 0x0fb7-0x0fbf.
                            * R5 REVERT: R3 ternary form. */
    cur[0] = si;                                   /* 0x0fc2 */
    cur[1] = di;                                   /* 0x0fc5 */
    tokenMenuObjCtor(obj70);                       /* 0x0fce */
    tokenMenuObjCtor(objF6);                       /* 0x0fdb */
    tokenMenuObjCtor(obj104);                      /* 0x0fe9 */
    tokenMenuObjCtor(obj62);                       /* 0x0ffe */
    if (rec12 != NULL)
        tokenMenuObjCtor(obj6a);                   /* 0x100d-0x1017 */
    if (tokenMenuObjQuery(objE8,
                          tokenMenuObjOpen(objE8)) != 0)
        goto exitrun;                              /* 0x1034-0x1036.
                            * R5 REVERT: the R4 explicit (WORD far *)
                            * casts rode the backfired round; R3 decay
                            * form scored 2169. */
    tokenMenuPlaceP(FP_OFF(recP), FP_SEG(recP), obj62);   /* 0x1045 */
    if (rec12 != NULL)
        tokenMenuPlace12(FP_OFF(rec12), FP_SEG(rec12), obj6a);
                                                   /* 0x105a-0x1064 */
    tokenMenuSet70(pair62d2Off, pair62d2Seg, obj70);      /* 0x106f */
    tokenMenuSetF6(FP_OFF(rec), FP_SEG(rec), objF6);      /* 0x1082 */
    tokenMenuSet104(obj104);                       /* 0x1096 */
    r1[1] = 0;                                     /* 0x109e ([bp-0x38]) */
    r1[0] = 0;                                     /* 0x10a3 ([bp-0x3a]) */
    r1[3] = (WORD)(*(WORD far *)((char far *)recP + 0x10) * 2);
                             /* 0x10a8-0x10b1: the [bp-0x34] doubled */
    r1[2] = (WORD)(*(WORD far *)((char far *)recP + 0xc) * 2);
                             /* 0x10b4-0x10bd: the [bp-0x36] doubled */
    if (rec12 != NULL) {                           /* 0x10c0 */
        r1[3] = (WORD)(r1[3] +
                       *(WORD far *)((char far *)rec12 + 0x10));
        r1[2] = (WORD)(r1[2] +
                       *(WORD far *)((char far *)rec12 + 0xc));
                             /* 0x10c7-0x10de */
    }
    pair16 = tokenMenuPair2(tokenMenuFetch(pair6316Off, pair6316Seg),
                            pair6316Off, pair6316Seg);
                             /* 0x10e1-0x1116 (FLAG b) */
    tokenPairRelease(FP_OFF(pair16), FP_SEG(pair16));    /* 0x111f */
    *(TOKREC8 far *)&r0 = *(TOKREC8 far *)MK_FP(
        *(WORD far *)((char far *)rec + 2),
        *(WORD far *)rec + 2);
                             /* 0x112d-0x1143: the cx=8 copy from rec's
                              * far field +2 into [bp-0x42]. R5 REVERT:
                              * the R4 tokenRec8Init q-law render was
                              * part of the Menu +10 backfire; the R3
                              * TOKREC8 assign scored 2169. */
    r0.w[1] -= si - *(WORD far *)((char far *)recE + 2);
                             /* 0x1148-0x1151 ([bp-0x40]) */
    r0.w[3] -= *(WORD far *)((char far *)recP + 0x10) +
               (si - *(WORD far *)((char far *)recE + 2));
                             /* 0x1154-0x116b ([bp-0x3c]) */
    r0.w[0] -= di - *(WORD far *)recE;
                             /* 0x116e-0x1176 ([bp-0x42]) */
    r0.w[2] -= *(WORD far *)((char far *)recP + 0xc) +
               (di - *(WORD far *)recE);
                             /* 0x1179-0x118f ([bp-0x3e]). R5 REVERT: the
                              * R4 x = x - y spellings rode the +10. */
    tokenMenuDelta((WORD far *)&r0,
                   -(int)*(WORD far *)((char far *)recP + 0x16),
                   -(int)*(WORD far *)((char far *)recP + 0x14));
                             /* 0x1192-0x11b0: the negated pair (R3:
                              * rect is param 1 - the &r0 pair is
                              * topmost at 0x11a6-0x11aa; d1 = the
                              * [bp+0xa] slot = -(0x16), d2 = -(0x14)) */
    r0.w[3] += 1;                                  /* 0x11b3 */
    r0.w[2] += 1;                                  /* 0x11b6 */
    mCur = tokenMenuMeasure((WORD far *)*(LONG far *)recE,
                            (WORD far *)&r0);
    mPrev = mCur;                                  /* 0x11d6/0x11da */
    p2 = (WORD far *)MK_FP(FP_OFF(recP) + 0xc, FP_SEG(recP));
                             /* 0x11e6-0x11f2: the halves swap +0xc
                              * (FLAG e) */
    w4 = *(WORD far *)((char far *)p2 + 4);        /* 0x11f5-0x11fc */
    w6 = *(WORD far *)p2;                          /* 0x11ff-0x1205 */
    w24 = 0;                                       /* 0x120f */
    w26 = 0;                                       /* 0x1211 */
    if (rec12 != NULL) {
        p12 = (WORD far *)MK_FP(FP_OFF(rec12) + 0xc, FP_SEG(rec12));
                             /* 0x1217-0x1237 (the swap again) */
        w24 = *(WORD far *)((char far *)p12 + 4);  /* 0x1228-0x1230 */
        w26 = *(WORD far *)p12;                    /* 0x1233-0x123a */
    }
    if (si != 0 || di != 0) {                      /* 0x123d-0x1243 */
        tokenMenuStart12(FP_OFF(recP), FP_SEG(recP),
                         *(LONG far *)cur, (WORD far *)cur2);
                             /* 0x1245-0x1259: (offP, segP,
                              * dword cur, &cur2); add sp,0xc */
    } else {
        cur2[0] = w26;                             /* 0x125e-0x1261 */
        cur2[1] = w24;                             /* 0x1264-0x1267 */
        cur2[2] = w6;                              /* 0x126a-0x126d */
        cur2[3] = w4;                              /* 0x1270-0x1273 */
        tokenMenuDelta((WORD far *)cur2,
                       (WORD)mCur - spY,
                       (WORD)((DWORD)mCur >> 16) - spX);
                             /* 0x1276-0x1293 (R3: rect = param 1; the
                              * bytes subtract the [bp-0x50]/[bp-0x52]
                              * spans, NOT mKeep - `sar eax,0x10;
                              * sub ax,[bp-0x52]` @ 0x127a-0x127e and
                              * `sub ax,[bp-0x50]` @ 0x1285; mKeep's
                              * [bp-0x4e] store at 0x12cc comes LATER.
                              * The old render's mKeep spelling was the
                              * uninitialized-slot misread) */
    }
    if (rec12 != NULL)
        tokenMenuRect12(FP_OFF(rec12), FP_SEG(rec12), w1a,
                        (WORD far *)w32);
                             /* 0x129d-0x12b1: (off12, seg12, the w1a
                              * dword, &w32); add sp,0xc */
    w20[0] = cur2[0];                              /* 0x12b4-0x12c9 */
    w20[1] = cur2[1];
    w20[2] = cur2[2];
    w20[3] = cur2[3];
    mKeep = mCur;                                  /* 0x12cc-0x12d3 */
    cur3[0] = cur2[0];                             /* 0x12d4-0x12e9 */
    cur3[1] = cur2[1];
    cur3[2] = cur2[2];
    cur3[3] = cur2[3];
    tokenMenuProbe();                              /* 0x12ec */
    tokenMenuAdvance(pair62d2Off, pair62d2Seg, FP_OFF(recP),
                     FP_SEG(recP), (WORD far *)cur2,
                     FP_OFF(argFar), FP_SEG(argFar));
                             /* 0x12f1-0x130f */
    tokenMenuMode7();                              /* 0x1312-0x1319 */
    for (;;) {
        tokenMenuProbe();                          /* 0x131f */
        tokenMenuStep(FP_OFF(recE), FP_SEG(recE));
                             /* 0x1324-0x132f; result dropped */
        mCur = tokenMenuMeasure((WORD far *)*(LONG far *)recE,
                                (WORD far *)&r0);
                             /* 0x1332-0x1349 */
        if (rec12 != NULL) {                       /* 0x134c */
            if (tokenMenuProbe() != 0) {           /* 0x1353-0x135a */
                got = tokenMenuAdjust(w16, w18,
                                      (WORD far *)*(LONG far *)recE)
                      ? 1 : 0;
                             /* 0x135c-0x137b */
                armGot = got;                      /* 0x137f-0x1382 */
            } else {
                got = 0;                           /* 0x1387 */
            }
        }
        if (mCur == mPrev && got == wasGot)        /* 0x138b-0x139b */
            goto tail;
        cur2[0] = w20[0];                          /* 0x139f-0x13b6 */
        cur2[1] = w20[1];
        cur2[2] = w20[2];
        cur2[3] = w20[3];
        tokenMenuDelta((WORD far *)cur2,
                       (WORD)(mCur - mKeep),
                       (WORD)(((DWORD)mCur >> 16) -
                              ((DWORD)mKeep >> 16)));
                             /* 0x13b7-0x13dd (R3: rect = param 1; the
                              * mKeep read IS right here - the 0x12cc
                              * store precedes the loop) */
        if (rec12 != NULL && wasGot != 0)          /* 0x13e0-0x13eb */
            tokenMenuRect3((WORD far *)cur3, (WORD far *)w32,
                           (WORD far *)b0);
                             /* 0x13ed-0x1402 */
        else {
            b0[0] = cur3[0];                       /* 0x1407-0x141f */
            b0[1] = cur3[1];
            b0[2] = cur3[2];
            b0[3] = cur3[3];
        }
        for (;;) {                                 /* 0x1423 */
            tokenMenuRect3((WORD far *)b0, (WORD far *)cur2,
                           (WORD far *)r98);
                             /* 0x1429-0x1439 */
            if (rec12 != NULL && got != 0)         /* 0x143c-0x1447 */
                tokenMenuRect3((WORD far *)r98, (WORD far *)w32,
                               (WORD far *)r98);
                             /* 0x1449-0x145f */
            a0[0] = r98[0];                        /* 0x1462-0x147e */
            a0[1] = r98[1];
            a0[2] = r98[2];
            a0[3] = r98[3];
            neg86 = (WORD)-r98[1];                 /* 0x1482-0x1488 */
            neg88 = (WORD)-r98[0];                 /* 0x148c-0x1492 */
            tokenMenuDelta((WORD far *)a0, neg86, neg88);
                             /* 0x1496-0x14a9 (R3: rect = param 1) */
            ok = tokenMenuRect3((WORD far *)b0, (WORD far *)cur2,
                                (WORD far *)b8);
                             /* 0x14ac-0x14c2; the al */
            if (ok != 0)                           /* 0x14c7 */
                break;                             /* -> 0x1508 */
            if (got != 0) {                        /* 0x14c9 */
                got = 0;                           /* 0x14cf */
                continue;                          /* 0x14d3 -> 0x1423 */
            }
            tokenObjTerm((WORD far *)b0);          /* 0x14d6-0x14e1 */
            tokenMenuAdvance(pair62d2Off, pair62d2Seg, FP_OFF(recP),
                             FP_SEG(recP), (WORD far *)cur2,
                             FP_OFF(argFar), FP_SEG(argFar));
                             /* 0x14e4-0x1502 */
            break;                                 /* -> 0x1637 */
        }
        if (ok == 0)
            goto resume;                           /* 0x1505 */
                             /* inner_done (0x1508): */
        tokenMenuPairOp(pair6316Off, pair6316Seg, FP_SEG(pair16),
                        FP_OFF(pair16), (WORD far *)r98,
                        (WORD far *)a0);
                             /* 0x1508-0x1527 */
        if (got != 0) {                            /* 0x152a */
            a8[0] = w32[0];                        /* 0x1530-0x1548 */
            a8[1] = w32[1];
            a8[2] = w32[2];
            a8[3] = w32[3];
            tokenMenuDelta((WORD far *)a8, neg86, neg88);
                             /* 0x154c-0x155f (R3: rect = param 1) */
            tokenMenuPair12A(FP_OFF(pair16), FP_SEG(pair16),
                             FP_OFF(rec12), FP_SEG(rec12),
                             (WORD far *)a8);
                             /* 0x1562-0x1579 */
        }
        r90[0] = cur2[0];                          /* 0x157c-0x1594 */
        r90[1] = cur2[1];
        r90[2] = cur2[2];
        r90[3] = cur2[3];
        tokenMenuDelta((WORD far *)r90, neg86, neg88);
                             /* 0x1598-0x15ab (R3: rect = param 1) */
        if (*(LONG far *)&argFar != 0L) {          /* 0x15ae */
            recC4 = *(TOKREC8 far *)argFar;        /* 0x15b5-0x15c4 */
            tokenMenuDelta((WORD far *)&recC4, neg86, neg88);
                             /* 0x15c9-0x15dc (R3: rect = param 1) */
            tokenMenuFinish(FP_OFF(pair16), FP_SEG(pair16),
                            FP_OFF(recP), FP_SEG(recP),
                            (WORD far *)r90, (WORD far *)&recC4);
                             /* 0x15df-0x15fc */
        } else {
            tokenMenuFinish5(FP_OFF(pair16), FP_SEG(pair16),
                             FP_OFF(recP), FP_SEG(recP),
                             (WORD far *)r90);
                             /* 0x1603-0x161a */
        }
        tokenMenuPair12B(FP_OFF(pair16), FP_SEG(pair16),
                         (WORD far *)a0, (WORD far *)r98);
                             /* 0x161d-0x1634 */
resume:
        mPrev = mCur;                              /* 0x1637-0x163b */
        cur3[0] = cur2[0];                         /* 0x163f-0x1654 */
        cur3[1] = cur2[1];
        cur3[2] = cur2[2];
        cur3[3] = cur2[3];
        wasGot = got;                              /* 0x1657-0x165a */
        if (more == 0) {                           /* 0x165d */
            d = (WORD)(cur[0] - cur2[1]);          /* 0x1663-0x1669 */
            d = (WORD)((d < 0) ? -d : d);
            if (d < gTokenOff) {                   /* 0x166d-0x167a */
                d2 = (WORD)(cur[1] - cur2[0]);     /* 0x167c-0x1682 */
                d2 = (WORD)((d2 < 0) ? -d2 : d2);
                if (d2 >= gTokenOff)               /* 0x1686-0x1693 */
                    more = 1;                      /* 0x1695 */
            }
        }
tail:
        if (tokenMenuIterate() != 0)               /* 0x1699-0x16a0 */
            continue;                              /* -> 0x131f */
        if (got != 0)                              /* 0x16a4-0x16a8 */
            continue;                              /* -> 0x131f */
        tokenMenuMode2();                          /* 0x16ac-0x16b3 */
        if (doneB != 0)                            /* 0x16b6 */
            tokenMenuFinal((WORD far *)cur2);      /* 0x16bc-0x16c6 */
        break;
    }
exitrun:
    tokenObjTerm(objE8);                           /* 0x16c9-0x16d4 */
    if (*(LONG far *)&pair16 != 0L)                /* 0x16d7 */
        tokenPairRelease(FP_OFF(pair16), FP_SEG(pair16));
                             /* 0x16de-0x16e9 */
    tokenObjTerm(obj62);                           /* 0x16ec-0x16f7 */
    if (rec12 != NULL)
        tokenObjTerm(obj6a);                       /* 0x16f9-0x170a */
    tokenObjTerm(obj104);                          /* 0x170d-0x1718 */
    tokenObjTerm(objF6);                           /* 0x171b-0x1726 */
    tokenObjTerm(obj70);                           /* 0x1729-0x1733 */
    if (more != 0) {                               /* 0x1736 */
        *(LONG far *)outFar = *(LONG far *)cur2;
                             /* 0x173c-0x1745: the cur2 store */
        if (rec12 != NULL)                         /* 0x1747 */
            more = armGot;                         /* 0x174e-0x1751 */
    } else {
        cur[0] += *(WORD far *)((char far *)recP + 0x16);
                             /* 0x1756-0x175d */
        cur[1] += *(WORD far *)((char far *)recP + 0x14);
                             /* 0x1760-0x1767 */
        *(LONG far *)outFar = *(LONG far *)cur;
                             /* 0x176a-0x1771: the cur store */
    }
    return more;                                   /* 0x1775 */
}

/* ?TokenQuery @ 1058:1781 (the 6-call token query) - 16-locals frame;
 * two 2-arg 0-state calls (0x1793/0x179e) return far pairs into
 * locals; a 4-arg entry with the 1st result pair + the 2nd (the
 * 0x17a9-0x17b5 push order = seg2,off2,seg1,off1); the same 4-arg
 * call again (0x17bd-0x17c9); a 6-arg entry with ss:bp-0xa (a near
 * ptr to a 2-word local buffer) + the arg pair + the 1st result pair
 * (0x17f6-0x17fc; returns a BYTE, the 0x1804 test); if the BYTE is
 * clear, the 6-arg entry again (0x1819); a 4-arg entry with the
 * buffer + the 1st result pair (0x182c); then the 4-arg entry with
 * the 2nd result pair twice (0x183a/0x1846); returns the 2nd result
 * pair in dx:ax. (bytes 1781-1868; 232 B.) */
WORD far *TokenQuery(WORD a1, WORD a2, WORD a3, WORD a4)
{
    extern WORD far * far queryState(WORD, WORD);      /* 0x1793/0x179e */
    extern void far queryPair(WORD, WORD, WORD, WORD); /* 0x17b5/0x17c9 */
    extern BYTE far queryVerify(WORD, WORD, WORD, WORD, WORD,
                                WORD);                 /* 0x17e3/0x1846 */
    extern BYTE far queryBuf(WORD, WORD, WORD, WORD,
                             WORD far *);              /* 0x17fc/0x1819 */
    extern void far queryCommit(WORD, WORD,
                                WORD far *);           /* 0x182c */
    extern void far queryFin(WORD, WORD);              /* 0x1854 */
    WORD far *r1;        /* [bp-0xe] pair (off/seg) */
    WORD far *r2;        /* [bp-0x12] pair */
    WORD buf[4];         /* [bp-0xa] (8 B: [bp-0xa]..[bp-3] - the frame
                          * is 0x10 = r1(4) + r2(4) + buf(8)) */
                             /* R4 re-render (owner-shapes 2026-10-21):
                              * the R2/R3 render NEVER matched this row
                              * - the S12B and CC24 modules both carry
                              * the same broken shape (frame 0xc, si/di
                              * auto-register vars, an explicit CHK,
                              * reversed arg lists); the recovery
                              * window's "100% (263/263)" walked zone
                              * [1781,1888) and the arg-permutation
                              * resynced through it. Byte-true C-order
                              * list (first-pushed = LAST arg):
                              *   0x17a9: queryPair(r2.off, r2.seg,
                              *           a1, a2)
                              *   0x17bd: queryPair(r1.off, r1.seg,
                              *           a3, a4)
                              *   0x17e3: queryVerify(r1.off, r1.seg,
                              *           r2.off, r2.seg, r2.off,
                              *           r2.seg) -> BYTE (or al,al)
                              *   0x17eb: queryBuf(a1, a2, a3, a4,
                              *           &buf) -> BYTE (ss:lea far
                              *           arg, add sp,0xc)
                              *   0x182c: queryCommit(r1.off, r1.seg,
                              *           &buf) (add sp,8)
                              *   0x184e: queryFin(r1.off, r1.seg)
                              *           (add sp,4)
                              * NO explicit CHK (the -N frame check
                              * emits mov ax,0x10; lcall itself), NO
                              * si/di (the target reads a1..a4 from
                              * [bp+6..0xc] every time - with the CC24
                              * tuple the auto-registerizer still may
                              * grab si/di; the named lever is -r- -rd,
                              * see owner-shapes-2026-10-21 §tuples). */
    r1 = queryState(0, 0);
    r2 = queryState(0, 0);
    queryPair(FP_OFF(r2), FP_SEG(r2), a1, a2);
    queryPair(FP_OFF(r1), FP_SEG(r1), a3, a4);
    if (queryVerify(FP_OFF(r1), FP_SEG(r1), FP_OFF(r2), FP_SEG(r2),
                    FP_OFF(r2), FP_SEG(r2)) == 0)
    {
        queryBuf(a1, a2, a3, a4, (WORD far *)buf);
        queryCommit(FP_OFF(r1), FP_SEG(r1), (WORD far *)buf);
        queryVerify(FP_OFF(r1), FP_SEG(r1), FP_OFF(r2), FP_SEG(r2),
                    FP_OFF(r2), FP_SEG(r2));
    }
    queryFin(FP_OFF(r1), FP_SEG(r1));
    return r2;
}

/* ?Sort2Far @ 1058:1869 (the 2-far-pair sort) - 8-locals frame. (bytes
 * 1869-1910; 168 B.)
 * R3 RE-RENDER (author roll 2026-10-21; was -35, the old render was
 * an FP_OFF/near mangle): the bytes are two clean rounds through a
 * 4-word local array - every read re-les's its arg (187b/1884 a[0]/a[2],
 * 188e/1897 b[0]/b[2]; round 2 18c1-18e6 the +2/+6 words), the verify
 * entry takes ONE ss:&v far ptr (push ss; lea ax,[bp-0xa]; push ax @
 * 18a1-18a5, add sp,4), and the writes go through out's far ptr
 * (18ae-18bd out[0]/out[2]; 18f6-1906 out[1]/out[3]). Round 1 sorts
 * the LOW words of each pair's +0/+4 slots, round 2 the +2/+6 words. */
void far Sort2Far(WORD far *a, WORD far *b, WORD far *out)
{
    extern void far sortVerify(WORD far *v);       /* 18a6/18ee */
    WORD v[4];           /* [bp-0xa]..[bp-4] */

                             /* R4: the explicit CHK(8) is REMOVED - the
                              * -N frame check ALREADY emits the
                              * target's `mov ax,8; lcall` head
                              * (0x1873-0x187a); the explicit call
                              * duplicated it (`push 8; lcall; pop cx`,
                              * +8 B) and is the row's entire delta. */
    v[0] = a[0];         /* 187b-1881 */
    v[1] = a[2];         /* 1884-188b */
    v[2] = b[0];         /* 188e-1894 */
    v[3] = b[2];         /* 1897-189e */
    sortVerify(v);       /* 18a1-18ab: ss:&v, add sp,4 */
    out[0] = v[1];       /* 18ae-18b4 */
    out[2] = v[2];       /* 18b7-18bd */
    v[0] = a[1];         /* 18c1-18c8 */
    v[1] = a[3];         /* 18cb-18d2 */
    v[2] = b[1];         /* 18d5-18dc */
    v[3] = b[3];         /* 18df-18e6 */
    sortVerify(v);       /* 18e9-18f3 */
    out[1] = v[1];       /* 18f6-18fc */
    out[3] = v[2];       /* 18ff-1906 */
}

/* ?Sort3Far @ 1058:1911 (the far-word sort) - 0-locals frame; sorts
 * the far words at +0x00/+0x02/+0x04/+0x06 of the arg far ptr. (bytes
 * 1911-1a24; 276 B.)
 * R3 RE-RENDER (author roll 2026-10-21; was -74): the pointer walks
 * FAR - EVERY access re-les's the arg (`c4 5e 06 | 26 ..` per access:
 * compare arms 1922/1929, 194b/1955, 1977/1981, 19a3/19ad, 19cc/19d6,
 * 19f8/1a02; swap arms 4x les each) - so `p` is an `int far *`, not a
 * near-aliased `WORD *` (the old render collapsed all les's = -74).
 * The comparisons are SIGNED (`jge` @ 0x192f, `jle` @ 0x1959/0x1985/
 * 0x19da - int, not WORD). The true arm sequence (the old render's
 * 4 arms (1,0)/(3,2)x2 were WRONG - the bytes show SIX arms):
 *   pass 1: (p[1]<p[0] swap 0/2) (p[1]>p[2] swap 2/4) (p[2]>p[3] swap 4/6)
 *   pass 2: (p[1]<p[0]) (p[1]>p[2]) (p[1]<p[0])
 * The swap is `t = p[0]; p[0] = p[1]; p[1] = t;` per statement (each
 * operand re-read: mov dx,es:[bx] / mov ax,es:[bx+2] / mov es:[bx],ax /
 * mov es:[bx+2],dx @ 0x1931-0x1947). */
void far Sort3Far(int far *w)
{
    int t;
    /* R4 (owner-shapes 2026-10-21): the R3 `int far *p = (int far *)w;`
     * LOCAL is REMOVED - the target has a 0-locals frame (xor ax,ax
     * chkstk head, no epilogue cleanup) and re-les's the ARG slot
     * [bp+6] at EVERY access (`c4 5e 06` per access); the local alias
     * forced `mov ax,4` + a dword copy + `pop cx; pop cx` epilogue
     * (+11 B). The param IS the `int far *` (signed compares below). */
    /* pass 1 */
    if (w[1] < w[0]) { t = w[0]; w[0] = w[1]; w[1] = t; }
    if (w[1] > w[2]) { t = w[1]; w[1] = w[2]; w[2] = t; }
    if (w[2] > w[3]) { t = w[2]; w[2] = w[3]; w[3] = t; }
    /* pass 2 */
    if (w[1] < w[0]) { t = w[0]; w[0] = w[1]; w[1] = t; }
    if (w[1] > w[2]) { t = w[1]; w[1] = w[2]; w[2] = t; }
    if (w[1] < w[0]) { t = w[0]; w[0] = w[1]; w[1] = t; }
}
