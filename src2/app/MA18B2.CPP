/*
 * MA18B2.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-D draft — MenuAppend @ 10d0:18b2 (FUN_10d0_18b2)
 *
 *   span [0x18b2,0x1944)  146 B  (0x1944..0x1968 is the EH-table zone)
 *   pilot:  src/sprite/actor_manager.cpp:1123-1139
 *   decomp: decomp/main16_raw.c:17602-17623 (FUN_10d0_18b2, __cdecl16far)
 *   bytes:  /tmp/main16_seg27.bin 0x18b2..0x1943 (prologue..retf)
 *   EH:     src2/target/eh-shape-2026-10-20.md (the NEW-3 derivation)
 *
 * EH SHAPE (NEW-3, eh-shape-2026-10-20): the target opens with BCC 4.52
 * exception-handling machinery — the registration sequence
 *   mov ax,off <shared EH block> ; mov bx,seg <per-fn table> ;
 *   lcall ___InitExceptBlock          (0x18c4-0x18ce; 3 fixups; callee
 *                                      resolves to seg55:0 in the target,
 *                                      an unresolved EXTDEF in our link)
 * the state stores `mov word [bp-0x18],0xe` / `,6` wrapping the protected
 * region (0x18e3/0x1903), and the EH tail `mov ax,[bp-0x24];
 * mov ss:[0x14],ax` (0x1936-0x1939) that pops the except-frame chain
 * (DGROUP:0x14 = the chain head; [bp-0x24] = this frame's park slot,
 * written by the registration call). The shape is produced by a local
 * class with a nontrivial destructor driven through operator new —
 * the INSERT1.OBJ proof (our own -xc tuple emits this exact machinery
 * for a ctor/dtor class; see the derivation report):
 *   - `new MenuEntry(entry)`  ->  FarAlloc(0x10); or ax,dx; je (the
 *     operator-new null test, 0x18cf-0x18e1); ARM 0xe; ctor; count;
 *     DISARM 6 (the armed region covers the protected block).
 *   - the [bp-0x24]->ss:[0x14] tail is COMPILER-EMITTED — the old
 *     draft's `*(WORD near *)0x14 = FP_OFF(fresh)` render is RETIRED
 *     (it was the EH park restore all along, not app logic).
 *   - the 20-byte per-function descriptor table + the shared block are
 *     compiler-emitted into _TEXT (the 0x1944..0x1968 zone in the
 *     target; PADZ1 is seg-1's sibling zone).
 *
 * RESOLVED (the bytes settled the EntryInit10 flag, round 1): the call
 * at 0x18e8-0x18f4 pushes, in order (first pushed = deepest = last arg):
 *   push [bp+0xc] (entry seg), push [bp+0xa] (entry off),
 *   push [bp-4] (fresh seg), push [bp-6] (fresh off)
 * i.e. (freshOff, freshSeg, entryOff, entrySeg) — the ctor form
 * (this, entry) with this = fresh far pointer. EntryInit10
 * (FUN_1108_0fa8) IS the MenuEntry constructor; the draft declares it
 * as such. The decomp's `EntryInit10(param_3, param_4)` reuses the
 * param slots to carry the fresh pointer (the frame-garble artifact).
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

typedef struct {
    WORD tag;        /* +0x00 = 0x1e37 */
    WORD methodOff;  /* +0x02 = 0x1e47 */
    BYTE mode;       /* +0x04 */
    WORD dataOff;    /* +0x05 interior RefArrayBase header */
    WORD dataSeg;    /* +0x07 */
    LONG count;      /* +0x09 */
    BYTE _0d[8];     /* +0x0d..+0x14 — ROUND-1 FIX (appc 2026-10-20):
                         8 bytes sit between count and popupId; the
                         target stores +0x15/+0x21/+0x23/+0x27, all +8
                         over the draft layout */
    WORD popupId;    /* +0x15 */
    WORD popupSeg;   /* +0x17 */
    WORD labels[4];  /* +0x19..+0x1f */
    WORD selection;  /* +0x21 */
    WORD cbOff;      /* +0x23 */
    WORD cbSeg;      /* +0x25 */
    WORD argOff;     /* +0x27 */
    WORD argSeg;     /* +0x29 */
} PoseNode;
typedef PoseNode far *POSENODE;

/* cross-module surface (FUN_ ids are the permanent crosswalk) */
extern void  far * far FarAlloc(WORD cb);          /* FUN_1000_402a */
extern void  far   EntryInit10(void far *fresh, void far *entry);
                             /* FUN_1108_0fa8 — the MenuEntry ctor:
                              * the bytes push (this, entry) */
extern void  far   RefArrayAppend(WORD listOff, WORD listSeg,
                                  WORD entryOff, WORD entrySeg);
                             /* FUN_1020_095b — the bytes push
                              * listOff(node+5), listSeg, entryOff,
                              * entrySeg (two far pointers) */

/* MenuEntry — the EH-carrying class (NEW-3 shape). Minimal in-file
 * declaration per the standalone-TU convention: the ctor and the
 * allocator resolve to the app's own functions (seg34:0xfa8 and
 * seg1:0x402a in the target — EntryInit10 and FarAlloc); the virtual
 * dtor is what forces BCC 4.52 to emit the registration + state
 * machinery around the construction (INSERT1.OBJ proof). sizeof must
 * be 0x10 — that is the word pushed ahead of the allocator call
 * (0x18cf: push 0x10). The dtor itself is never called in this
 * function's body (the fresh entry is handed to the list); it is
 * declared virtual because the family's delete path (MCD1968) goes
 * through vtable slot 0. */
class MenuEntry {
public:
    MenuEntry(void far *entry);              /* = EntryInit10 */
    ~MenuEntry();                            /* ROUND-1 (vm-windows):
                                                NON-virtual in this TU's
                                                view — the target MA
                                                module carries NO
                                                __RefDestructorCount
                                                call and no vtable/RTTI
                                                blob; the dtor only has
                                                to be nontrivial to arm
                                                the new-expression EH */
    void far * far operator new(unsigned cb); /* = FarAlloc; returns
                                              * NULL on exhaustion —
                                              * hence the new's null
                                              * test in the target */
private:
    BYTE _body[0x10];  /* no vptr in this view — sizeof 0x10 = the
                        * word pushed ahead of the allocator call
                        * (0x18cf: push 0x10) */
};

/* MenuAppend @ 10d0:18b2 (FUN_10d0_18b2) — menu append: the new
 * expression allocates 0x10 through the app allocator, null-tests
 * (or ax,dx / je at 0x18df-0x18e1), arms the EH state (0xe at
 * 0x18e3), constructs (EntryInit10 = the MenuEntry ctor at 0x18e8),
 * tallies the live count −4 (0x18fc), disarms (6 at 0x1903), then
 * RefArrayAppend(node+5, fresh) through the compiler's copy slots
 * (0x190a-0x1933). The [bp-0x24]->ss:[0x14] store at 0x1936 is the
 * EH tail (compiler-emitted); there is NO source statement for it.
 *
 * ROUND-1 FIX retained (appc 2026-10-20): the live count is the
 * direct near-cast idiom (target: sub dword ss:[0x10],4).
 *
 * COMPILE-WINDOW ACCEPTANCE (eh-shape-2026-10-20 §5): the module must
 * open mov ax,0x2a / lcall F_CHKSTK / mov ax,off / mov bx,seg /
 * lcall ___InitExceptBlock (3 fixups), then 6a 10 9a....83 c4 02 /
 * 89 56 fc / 89 46 fa / 0b c2 / 74 xx / c7 46 e8 0e 00, and close
 * 8b 46 dc / 36 a3 14 00 / 8d 66 fe / 1f 5d 4d cb.
 *
 * ROUND R1-R2 VERDICT (appc 2026-10-20, vm-windows; 3 boots): the
 * machinery LANDS (registration, {0xe,6}@[bp-0x18], 20-B table, park
 * geometry) but the target's static in-arm tally slot is occupied by
 * BCC's own `lcall @__RefDestructorCount$qv / mov bx,ax / mov es,dx /
 * dec dword es:[bx]` construction bookkeeping — the −4 tally falls
 * OUTSIDE the arm, the tail is `push [bp-0x24]; call
 * ___ExitExceptBlocks` (not the inline restore). Module 187B with the
 * EH-TUPLE refinement (no -Vs: kills the 82B RTTI/type-string blobs,
 * G5 no-op law; -Vf: far vptr → alloc push 0x10) vs 269B under the
 * plain tuple.
 *
 * NEW-5 VERDICT (app-window2 2026-10-20, 4 boots, refined tuple):
 * recompiled + re-measured 64.49% hard (89/138) on the extended
 * extent [0x188e,0x1944) — the r2 number reproduces exactly under the
 * main16x walk (pre-anchor: the zone head [0x188e,tl) has no module
 * counterpart and counts as comparable-missed). The ranked levers are
 * ALL byte-inert or refuted: (a) operator-new PRIVATE + friend —
 * byte-identical module; (a') class operator delete declared —
 * byte-identical; (a'') dtor PRIVATE + friend — byte-identical;
 * (c) nested TallyGuard guard object with the −4 tally in an inlined
 * dtor — REFUTED (77B module, machinery lost, no on-target anchor);
 * -WE and -WDE diagnostic cells — byte-identical to EACH OTHER
 * (177B, 39.34%) and BOTH still emit the `push [bp-x]; lcall
 * ___ExitExceptBlocks` tail ⇒ the TOOLCHAIN S-family-vs-no-S flag
 * correlation [INFERENCE] is REFUTED for this shape; -O1 cell —
 * REFUTED (191B, +4B si/di ring, 62.69%, no EH delta). The three
 * NEW-5 residuals (RefCount call+dec in the tally slot, MCD's
 * GetPolymorphicDTC pre-arm block, the call-form tail) are BCC 4.52
 * codegen CONSTANTS for this class shape — no source lever found in
 * the ranked classes; NEW-5 stays OPEN as a codegen-constant class.
 * Remaining known classes in the divs: B-class pop-cx cleanup
 * (0x18d6), the je-displacement drift, the +4B RefCount block shift. */
void far MenuAppend(POSENODE node, void far *entry)
{
    MenuEntry far *fresh;

    if ((fresh = new MenuEntry(entry)) != NULL)
        (*(long near *)0x10) -= 4;
    RefArrayAppend(FP_OFF(node) + 5, FP_SEG(node),
                   FP_OFF(fresh), FP_SEG(fresh));
}
