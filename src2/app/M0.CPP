/*
 * M0.CPP - HH16.EXE seg 12 (gid 0x1058), the token family - the
 * HH16-owned Module* head (18 functions, 0x0000..0x039e)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-E draft - the module dirty/invalidate/dispatch family. The 18
 * owned functions are HH16.EXE's own exports (the decomp hh16_raw.c
 * defines FUN_1058_0000..FUN_1058_036f; ownership law: each FUN_ is
 * defined in exactly one binary's exports). The 20 crosswalk token
 * family (the actor_manager.cpp TU, the MAIN16.DLL 0x1058 twin)
 * starts at 0x03a0 - see MC3A0.CPP (0x03a0..0x1a24).
 *
 * Spans (bytes /tmp/hh16_1058.bin, capstone CS_MODE_16, base
 * 0x10580000; segment 6693 B = 0x1a25; 38 functions, one retf each,
 * verified prologue-stub to retf; a 1-byte gap (0x00) at 0x039f
 * separates the owned region from the crosswalk start 0x03a0):
 *   0000 43 / 002b 43 / 0056 41 / 007f 43 / 00aa 62 / 00e8 76 /
 *   0134 58 / 016e 50 / 01a0 48 / 01d0 44 / 01fc 95 / 025b 40 /
 *   0283 26 / 029d 44 / 02c9 50 / 02fb 54 / 0331 62 / 036f 48
 * The decomp's FUN_ offsets are post-prologue (+4): the BCC prologue
 * form is the 4-byte alignment stub (mov ax,ss; nop; inc bp) +
 * push bp/mov bp,sp, so FUN_1058_0000 prologues at 0000, FUN_1058_002b
 * at 002b, ...
 * decomp: decomp/hh16_raw.c:10089-10406 (15 of 18 decompiled; 007f/
 *         029d/02c9 are byte-walked - the decomp's function list
 *         skipped those three offsets)
 *
 * FIRST-COMPILE ROUND (app-window4 2026-10-20; every change below is
 * byte-cited from the fresh HH16.EXE ord-12 dump, fixup list from
 * omf_match.ne_seg_with_fixups):
 *
 * 1. DEFINITION ORDER = SPAN ORDER. BCC emits functions in definition
 *    order (the PDP09C1 law); the target order is CheckDirty 0000,
 *    ClearDirty 002b, Invalidate 0056, D1 007f, D2 00aa, D3 00e8,
 *    D4 0134, D1c 016e, D5 01a0, D6 01d0, Tick 01fc, FlagB 025b,
 *    FlagA 0283, D24 029d, D18 02c9, D48 02fb, D4c 0331, D50 036f.
 *    The draft's file order (FlagB/FlagA first) would fragment every
 *    placement.
 *
 * 2. THE CHK(n) MACRO IS GONE - the tuple's -N flag AUTO-INSERTS the
 *    stack check and the target shows exactly one per function:
 *    `33 c0 (xor ax,ax) | 9a ffff0000 [F_CHKSTK]` for 0-locals
 *    functions (000a/00f2/0140/017a/01aa/01da/0265/028d/02a7/02d5/
 *    0305/0379) and `b8 02 00 (mov ax,2) | lcall` for the 2-byte-local
 *    Tick (0206/0209) and D4c (033b/033e). An explicit chkstk(n) call
 *    would double the check (and pass the arg on the stack, not ax).
 *    Evidence: MA18B2 (byte-exact, -N auto form) + PM III's
 *    `-N xor ax/chkstk` cell.
 *
 * 3. THE DISPATCH CALL (byte-verified in all 12 dispatch fns):
 *      push <payload args, right-to-left>
 *      push word [0x6352]        ; base seg
 *      push word [0x6350]        ; base off  (top = FIRST arg)
 *      les bx, [0x6350]          ; the module object far ptr
 *      les bx, es:[bx+1]         ; the dispatch table ptr
 *      lcall es:[bx+SLOT]        ; the entry (slots are 4-aligned)
 *      add sp, N
 *    THE 0x1000 ARG IS NOT REAL - the draft's `(WORD)MODULE_BASE` came
 *    from the decomp's `(**ppcVar1)(0x1000, ...)` frame garble; the
 *    bytes push only (baseOff, baseSeg, payload...). D2: add sp,8 =
 *    off,seg,p(dword) - four words, no 0x1000. THE BYTES WIN.
 *    Render: FARFN table subscript. The DGROUP pair is read through
 *    near-absolute casts (the target's [0x6350]/[0x1312] cells carry
 *    NO NE fixups - extern globals would emit displacement fixups and
 *    mask those cells; the MM1A68 `near *` idiom keeps them literal).
 *    Same-segment far calls (ModuleCheckDirty etc.) render as BCC's
 *    `push cs | e8 rel16` (020e/024d/012c/0166/0329/0361).
 *
 * 4. TICK AND D4c RETURN THE DISPATCH RESULT, not 0x10. The draft's
 *    `return 0x10` was the decomp's register view; the bytes spill the
 *    call's AL across the trailing ModuleCheckDirty and return it:
 *    Tick 024a `mov [bp-3],al` / 0251 `mov al,[bp-3]`; D4c 035e/0365.
 *    The -N operand (mov ax,2) is the 2-byte local. THE BYTES WIN.
 *
 * NAME MAP (atlas names first; the slot->name assignment for the
 * unlisted slots is a HYPOTHESIS - see p1-draft-1058-2026-10-20.md):
 *   ModuleCheckDirty  0000  ModuleClearDirty  002b  ModuleInvalidate 0056
 *   ModuleDispatch1   007f (slot+0x00, 0-arg)
 *   ModuleDispatch2   00aa (slot+0x04, 1 far-pair, A/B-gated)
 *   ModuleDispatch3   00e8 (slot+0x08, 2 fp + 2 w, A/B-gated)
 *   ModuleDispatch4   0134 (slot+0x0c, 2 w + 1 byte)
 *   ModuleDispatch5   01a0 (slot+0x10, 1 byte)
 *   ModuleDispatch6   01d0 (slot+0x14, 0-arg)
 *   ModuleTick        01fc (slot+0x20, table-branched)
 *   ?ModuleDispatch1c 016e (slot+0x1c, 2 w)
 *   ?ModuleDispatch18 02c9 (slot+0x18, 2 w)
 *   ?ModuleDispatch24 029d (slot+0x24, 0-arg)
 *   ?ModuleDispatch48 02fb (slot+0x48, 2 w)
 *   ?ModuleDispatch4c 0331 (slot+0x4c, 1 fp)
 *   ?ModuleDispatch50 036f (slot+0x50, 1 fp)
 *   ModuleFlagB       025b  ModuleFlagA       0283
 *
 * R3 ROUND (author roll 2026-10-21; the +-1-push closure):
 *   - D4/D5 payload params BYTE -> WORD: the target materializes the
 *     byte arg through AL (`8a 46 0a 50` @ D4 0145, `8a 46 06 50` @
 *     D5 01b1, 4 B, garbage-AH); a BYTE own-param made 4.52 push the
 *     slot verbatim (ff 76 xx, 3 B) = -1 each. A WORD own-param into
 *     the BYTE-typed table param (F3/F5) truncates through AL with no
 *     AH op = the target's 4 B. Export ABI unchanged (byte params ride
 *     word slots). Predicted: D4 [0134,016e) exact 58 B, D5
 *     [01a0,01d0) exact 48 B.
 *   - Tick -4 STANDS (named constant, generation class): the target
 *     duplicates `26 c4 5f 01` per arm (0227/022b + 023b/023f) and
 *     shares only the call+cleanup (0243; arm A jmps 022f eb12); BCC
 *     4.52's cross-jump merges the identical second les into the
 *     shared tail. Not source-reachable under 4.52 - the merge is a
 *     backend pass and any byte-spelling change breaks the merge
 *     match. Recorded, not iterated.
 *   - Head cell -0 per function (bytes differ `8c d0 90` vs
 *     `b8 xx xx`, same 3 B): SS-head generation class, CLOSED-NEGATIVE
 *     in the BC31 A/B (recovery window Part B) - NOT this round's
 *     scope.
 *   - Module prediction: 921 -> 923 B (target owned band 927; -4 =
 *     Tick's named constant), 17/18 size-exact.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;   /* far-ptr payload params: the 66-dword
                                * push marshal (R2); MC3A0.CPP defines
                                * its own long LONG */

/* the dispatch table entry: the target's Tick/D4c spill the call's AL
 * (a BYTE result) across the trailing ModuleCheckDirty - the entries
 * return byte results in AL. BCC treats an empty `()` prototype as
 * ZERO parameters (W1: "Extra parameter in call"), so the entries are
 * declared per arity - one typedef per payload shape.
 * R2 FIX (recovery window 2026-10-20): the far-PTR payload params are
 * declared LONG, not `WORD far *` - the target pushes them as 386
 * DWORDS (`66 ff 76 06` @ D2 0x00c9, D3 0x00f4/0x0102-class, D4c
 * 0x0343, D50 0x0379), and BCC 4.52 word-pairs `WORD far *` args (the
 * marshal law). A LONG arg is the dword push; ABI-identical (a far
 * ptr IS a dword on the stack). The BYTE payload params are declared
 * BYTE, not int - the target widens silently (`8a 46 0a 50` @ D4
 * 0x0145, D5 0x01b1: mov al,[bp+x]; push ax, NO `b4 00`), while an
 * int table param makes BCC zero-extend (`8a 46 0a b4 00 50`). */
typedef BYTE (far *F0)(WORD, WORD);
typedef BYTE (far *F1)(WORD, WORD, LONG);
typedef BYTE (far *F2)(WORD, WORD, LONG, LONG, WORD, WORD);
typedef BYTE (far *F3)(WORD, WORD, WORD, WORD, BYTE);
typedef BYTE (far *F4)(WORD, WORD, WORD, WORD);
typedef BYTE (far *F5)(WORD, WORD, BYTE);

/* the DGROUP residents (near-absolute casts: the target's cells carry
 * no fixups, so these stay literal displacements) */
#define API1OFF  (*(WORD near *)0x6350)   /* [0x6350] the base off */
#define API1SEG  (*(WORD near *)0x6352)   /* [0x6352] the base seg */
#define API2OFF  (*(WORD near *)0x62d6)   /* [0x62d6] the 0x62d6 table */
#define API2SEG  (*(WORD near *)0x62d8)   /* [0x62d8] */
#define gFlagA   (*(BYTE near *)0x1312)   /* [0x1312] */
#define gFlagB   (*(BYTE near *)0x1313)   /* [0x1313] */
#define gInvalid (*(BYTE near *)0x1314)   /* [0x1314] */

/* the module object's far ptr lives at [0x6350] (DGROUP dword); the
 * dispatch table's far ptr lives AT (object)+1 (a STORED far ptr the
 * code loads with a second les), and the entries are that table's
 * far-ptr elements (all slots are 4-aligned - slot/4 is the element
 * index).
 * R2 FIX (recovery window 2026-10-20): the old render
 * `((T far *)((char far *)(base) + 1))[slot/4]` folds obj+1 into the
 * CALL displacement (one les + `26 ff 5f 1+slot`). The target does the
 * DOUBLE deref: `26 c4 5f 01` (les bx,es:[bx+1] = the table ptr) then
 * `26 ff 5f SLOT` (call far es:[bx+slot]) on every dispatch site
 * (0x0095/0x00b6/0x00f4/0x0140/0x017a/0x01ac/0x01dc/0x0209-class, all
 * byte-verified) - D1 even keeps the displacement-less `26 ff 1f`. The
 * render is the classic BCC pointer-to-function-table load: deref the
 * far ptr AT obj+1, then subscript it. */
#define API1  (*(char far * near *)0x6350)
#define API2  (*(char far * near *)0x62d6)
#define DISPATCH(T, base, slot) \
    (*(T far * far *)((char far *)(base) + 1))[(slot) / 4]

/* the extern surface (imports; fixup-masked cells). R2 FIX (recovery
 * window 2026-10-20): moduleTrace()/the "import @ 000c" was a DECOMP
 * MISREAD - the target's 0x000c call is the -N auto chkstk (33 c0 |
 * 9a F_CHKSTK, masked). CheckDirty/ClearDirty make NO unconditional
 * extern call; the extern is deleted. */
extern void far moduleInvalidateDriver(void);   /* CheckDirty, in-if */
extern void far moduleClearDriver(void);        /* ClearDirty, in-if */
extern void far invalidateEntry(WORD, WORD, WORD, WORD);

/* --- ModuleCheckDirty @ 1058:0000 (FUN_1058_0000) - if the invalid
 * flag: clear it, run the invalidate driver (the masked call at
 * 0x001d), set the B flag. (decomp 10089-10118; bytes 0000-002a.
 * R2 FIX: the draft's leading moduleTrace() was the 0x000c chkstk
 * misread - the target runs the check FIRST (`33 c0 | 9a` at 000a)
 * and makes no other unconditional call.) --- */
void far ModuleCheckDirty(void)
{
    if (gInvalid)
    {
        gInvalid = 0;
        moduleInvalidateDriver();
        gFlagB = 1;
    }
}

/* --- ModuleClearDirty @ 1058:002b (FUN_1058_002b) - if the A flag:
 * run the clear driver (the masked call at 0x0043, INSIDE the if),
 * clear A, clear B. (decomp 10120-10138; bytes 002b-0055. R2 FIX: the
 * draft's leading moduleTrace() was the 0x0037 chkstk misread.) --- */
void far ModuleClearDirty(void)
{
    if (gFlagA)
    {
        moduleClearDriver();
        gFlagA = 0;
        gFlagB = 0;
    }
}

/* --- ModuleInvalidate @ 1058:0056 (FUN_1058_0056) - the 4-word
 * forwarder to the invalidate entry (import at 0073). (decomp
 * 10140-10154; bytes 0056-007e.) --- */
void far ModuleInvalidate(WORD a, WORD b, WORD c, WORD d)
{
    invalidateEntry(a, b, c, d);
}

/* --- ModuleDispatch1 @ 1058:007f (byte-walked; the decomp's offset
 * list skipped 007f) - slot+0x00, 0-arg (base off/seg only; the
 * lcall es:[bx] has no displacement byte, 00a0). (bytes 007f-00a9.) */
void far ModuleDispatch1(void)
{
    DISPATCH(F0, API1, 0x00)(API1OFF, API1SEG);
}

/* --- ModuleDispatch2 @ 1058:00aa (FUN_1058_00aa) - A/B-gated:
 * slot+0x04 with 1 far-pair payload (the 386 dword push of the p
 * param, 00c9; R2: p is a LONG - the dword push IS the param's
 * marshaling). (decomp 10156-10175; bytes 00aa-00e7.) --- */
void far ModuleDispatch2(LONG p)
{
    if (gFlagA == 0 && gFlagB == 0)
        DISPATCH(F1, API1, 0x04)(API1OFF, API1SEG, p);
}

/* --- ModuleDispatch3 @ 1058:00e8 (FUN_1058_00e8) - A/B-gated:
 * slot+0x08 with 2 far-pairs + 2 words; runs ModuleCheckDirty after.
 * (decomp 10177-10198; bytes 00e8-0133. R2: p1/p2 are LONGs - the
 * target pushes them as 66-dwords after the two word args.) --- */
void far ModuleDispatch3(LONG p1, LONG p2, WORD a, WORD b)
{
    if (gFlagA == 0 && gFlagB == 0)
    {
        DISPATCH(F2, API1, 0x08)(API1OFF, API1SEG, p1, p2, a, b);
        ModuleCheckDirty();
    }
}

/* --- ModuleDispatch4 @ 1058:0134 (FUN_1058_0134) - slot+0x0c with
 * 2 words + a byte payload; runs ModuleCheckDirty after. (decomp
 * 10200-10219; bytes 0134-016d.)
 * R3 FIX (author roll 2026-10-21, the +-1-push class): the payload
 * param is declared WORD, not BYTE. The target materializes the byte
 * arg as `mov al,[bp+0xa]; push ax` (0145-0148, 4 B, garbage-AH push)
 * - the byte-rvalue-in-AL idiom, reached only when the ARG is not
 * already a marshaled byte slot: a WORD own-param passed into the
 * BYTE-typed table param (F3) truncates through AL with no AH op.
 * With a BYTE own-param BCC 4.52 pushes the slot verbatim
 * (`ff 76 0a`, 3 B) - the -1. The export ABI is unchanged (byte
 * params ride word slots either way). --- */
void far ModuleDispatch4(WORD a, WORD b, WORD c)
{
    DISPATCH(F3, API1, 0x0c)(API1OFF, API1SEG, a, b, c);
    ModuleCheckDirty();
}

/* --- ?ModuleDispatch1c @ 1058:016e (FUN_1058_016e) - slot+0x1c with
 * 2 word payload. (decomp 10221-10237; bytes 016e-019f.) --- */
void far Dispatch1c(WORD a, WORD b)
{
    DISPATCH(F4, API1, 0x1c)(API1OFF, API1SEG, a, b);
}

/* --- ModuleDispatch5 @ 1058:01a0 (FUN_1058_01a0) - slot+0x10 with a
 * byte payload (the mov al,[bp+6]; push ax materialization at
 * 01b1-01b4 - R3: WORD own-param into the BYTE table param (F5),
 * same +-1-push class as D4). (decomp 10239-10256; bytes 01a0-01cf.)
 * --- */
void far ModuleDispatch5(WORD b)
{
    DISPATCH(F5, API1, 0x10)(API1OFF, API1SEG, b);
}

/* --- ModuleDispatch6 @ 1058:01d0 (FUN_1058_01d0) - slot+0x14 with no
 * payload (base off/seg only). (decomp 10258-10274; bytes 01d0-01fb.) */
void far ModuleDispatch6(void)
{
    DISPATCH(F0, API1, 0x14)(API1OFF, API1SEG);
}

/* --- ModuleTick @ 1058:01fc (FUN_1058_01fc) - the tick: runs
 * ModuleCheckDirty + ModuleClearDirty, then branches on the B flag: if
 * B set, the 0x62d6 table with a 2 (push imm8, 021d); else the 0x6350
 * table with a 0; slot+0x20 either way; the call's AL spills across
 * the trailing ModuleCheckDirty (024a/0251) and is returned.
 * (decomp 10276-10311; bytes 01fc-025a. THE BYTES WIN: the returned
 * value is the dispatch result, not the draft's 0x10 constant - the
 * decomp's al view.) --- */
WORD far ModuleTick(void)
{
    BYTE r;
    ModuleCheckDirty();
    ModuleClearDirty();
    if (gFlagB)
        r = DISPATCH(F5, API2, 0x20)(API2OFF, API2SEG, (WORD)2);
    else
        r = DISPATCH(F5, API1, 0x20)(API1OFF, API1SEG, (WORD)0);
    ModuleCheckDirty();
    return r;
}

/* --- ModuleFlagB @ 1058:025b (FUN_1058_025b) - the A/B flag arm: if A
 * set, clear A; else set the invalid flag. (decomp 10313-10332; bytes
 * 025b-0282.) --- */
void far ModuleFlagB(void)
{
    if (gFlagA)
        gFlagA = 0;
    else
        gInvalid = 1;
}

/* --- ModuleFlagA @ 1058:0283 (FUN_1058_0283) - set the A flag.
 * (decomp 10334-10348; bytes 0283-029c.) --- */
void far ModuleFlagA(void)
{
    gFlagA = 1;
}

/* --- ?ModuleDispatch24 @ 1058:029d (byte-walked; the decomp's offset
 * list skipped 029d) - slot+0x24 with no payload. (bytes 029d-02c8.) */
void far Dispatch24(void)
{
    DISPATCH(F0, API1, 0x24)(API1OFF, API1SEG);
}

/* --- ?ModuleDispatch18 @ 1058:02c9 (byte-walked; the decomp's offset
 * list skipped 02c9) - slot+0x18 with 2 word payload. (bytes
 * 02c9-02fa.) --- */
void far Dispatch18(WORD a, WORD b)
{
    DISPATCH(F4, API1, 0x18)(API1OFF, API1SEG, a, b);
}

/* --- ?ModuleDispatch48 @ 1058:02fb (FUN_1058_02fb) - slot+0x48 with
 * 2 word payload; runs ModuleCheckDirty after. (decomp 10350-10367;
 * bytes 02fb-0330.) --- */
void far Dispatch48(WORD a, WORD b)
{
    DISPATCH(F4, API1, 0x48)(API1OFF, API1SEG, a, b);
    ModuleCheckDirty();
}

/* --- ?ModuleDispatch4c @ 1058:0331 (FUN_1058_0331) - slot+0x4c with
 * 1 far-pair payload (the 386 dword push, 0343); the call's AL spills
 * across ModuleCheckDirty (035e/0365) and is returned. (decomp
 * 10369-10388; bytes 0331-036e. THE BYTES WIN: the return is the
 * dispatch result, not 0x10. R2: p is a LONG (the 66-dword push at
 * 0x0343).) --- */
WORD far Dispatch4c(LONG p)
{
    BYTE r;
    r = DISPATCH(F1, API1, 0x4c)(API1OFF, API1SEG, p);
    ModuleCheckDirty();
    return r;
}

/* --- ?ModuleDispatch50 @ 1058:036f (FUN_1058_036f) - slot+0x50 with
 * 1 far-pair payload (the 386 dword push, 0379; R2: p is a LONG).
 * (decomp 10390-10406; bytes 036f-039e.) --- */
void far Dispatch50(LONG p)
{
    DISPATCH(F1, API1, 0x50)(API1OFF, API1SEG, p);
}
