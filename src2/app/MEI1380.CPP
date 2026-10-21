/*
 * MEI1380.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * seg-27-finish derivation — the ZONE-A translation unit (one TU):
 *   MenuEntryInit   @ 10d0:1380 (FUN_10d0_1380)  150 B  [0x1380,0x1416)
 *   MenuEntryInitList  @ 10d0:1452 (FUN_10d0_1452)  131 B  [0x1452,0x14d5)
 *   MenuEntryInitWrap  @ 10d0:1511 (FUN_10d0_1511)  131 B  [0x1511,0x1594)
 * plus MenuId (MID12DA.CPP, #included below) — see "TU EVIDENCE".
 *
 * ROUND-5 (app-compile3 2026-10-20): W1 found the round-4 draft does
 * not compile (Z2's `MenuEntry obj;` needs a default ctor — the
 * declared `MenuEntry(void far *)` suppresses it) and the target
 * decode (0x1380..0x1594, capstone, this round) pins the real shapes:
 *
 *   (1) NO dtor call exists anywhere in the Z-run — the objects'
 *       lifetimes end without scope-exit destruction, so ~MenuEntry is
 *       NOT declared (trivial dtor view; the round-4 declaration would
 *       have emitted an external dtor call in every Z function).
 *   (2) The EH state ladder is BCC bookkeeping AFTER tracked
 *       constructions: Z1 bumps 0xe after obj's ctor (0x13b5) and 0x16
 *       after the construct-at-node call (0x13e3); Z2/Z3 bump 0xe
 *       after the NEAR call into Z1 (0x14a2/0x1561) and disarm 6 after
 *       the release (0x14b8/0x1577). The state stores are NOT emitted
 *       by the extern-call renders of this file — they ride the
 *       tracked-construction model this render cannot fully express;
 *       the residual cells are named in the acceptance block below.
 *   (3) EntryRelease takes TWO arguments (this, flag): every release
 *       block is `push dx; push ax` (the RETURN-VALUE preservation of
 *       the register far pointer r=node across the call), then
 *       `push 2; push ss; lea/push &obj; lcall; add sp,6` (three words
 *       = one far + one word), then `pop ax; pop dx` restores r. The
 *       round-4 3-arg prototype forced a node reload (+4 B) and a
 *       10-word cleanup.
 *   (4) Z2 is ONE chained expression: `MenuEntryInit(node,
 *       TextListInit(&obj, list), key)` — right-to-left evaluation
 *       pushes key FIRST (hoisted into TextListInit's push block,
 *       0x1474-0x147d), then list, then &obj (0x1480-0x1484); the
 *       `add sp,8` cleans TextListInit's 4 words and the key pair
 *       stays for the near call (closed by `add sp,0xc` at 0x1499).
 *       The round-4 two-statement render pushes key AFTER the
 *       TextListInit call — different bytes.
 *   (5) Z3's third argument is the CONSTRUCTOR's dx:ax return
 *       (0x1546-0x1547 push dx/push ax straight after the ctor call
 *       at 0x153e) — BCC commons the just-constructed object's this
 *       return into the address argument.
 *   (6) The near calls to Z1 (`0e e8`, push cs; call near) require
 *       Z1's definition visible in this TU (the FS1C99->MO1C36 law);
 *       Z1 is defined first, matching the target emission order.
 *
 * TU EVIDENCE (why this is one file, and why MID12DA rides in it):
 *   - Z2/Z3 call Z1 with `push cs; call near` (0x1495: 0e e8 e7 fe;
 *     0x1554: 0e e8 28 fe) — BCC emits the intra-segment form only when
 *     the callee's definition is in the same TU.
 *   - The per-function EH descriptor blocks sit BETWEEN the functions
 *     ([0x1416,0x1452) for Z2, [0x14d5,0x1511) for Z3), each chaining
 *     (selector-class fixup, f0=0x05) to the previous block. Z1 chains
 *     to the module's shared block at 0x1338, which sits immediately
 *     after MID12DA's retf (0x131e) and before Z1 (0x1380).
 *   - The unit's function-address table at [0x131f,0x1338) lists four
 *     MORE functions of the same TU (0x1105, 0x115e, 0x120c, 0x1221);
 *     that extension is NOT this ticket's scope.
 *   - NEW-1 (TU-global frame-release mode): MenuId (4 B locals, zero
 *     drift) inherits `lea sp,[bp-2]` from this unit's 0x2e-frame
 *     functions — landed via the #include below; its epilogue must
 *     measure `mov ax,[bp-6]; lea sp,[bp-2]`, not `59 59`.
 */

#include <stddef.h>
#include <dos.h>

/* R4 BOUNDARY NOTE (owner-shapes 2026-10-21): the realized module is
 * 608 B (28-B module-head EH block + 184+183+145+68) vs the target
 * zone 698 ([12da MenuId 69][131f ZUnitMethods 25][1338 block 72]
 * [1380 Z1 150][1416 blk 60][1452 Z2 131][14d5 blk 60][1511 Z3 131]).
 * The -90 decomposes EXACTLY:
 *   functions +99 (Z1 +34, Z2 +52, Z3 +14, MenuId -1) and
 *   tables   -189 (28 emitted vs 217: ZUnitMethods 25 + the 72-B
 *   module block + the two 60-B per-fn blocks).
 * The over-render cells are the ROUND-6 named set (r-spill dword
 * slots, the scope-exit dtor call the target lacks, the park-call
 * `push [bp-0x30]; lcall` the target lacks, the context-call+inc
 * after the registration trio, the {6,0xe,0x16} ladder, the 66-form
 * tally) - the older-generation Z-run codegen class; not
 * source-reachable in 4.52 (host-side verified this round: the Z2
 * +52 = dtor block 12 + r-spill 10 + park-call 8 + context-call/inc
 * 14 + tally -2 + layout ~10).
 * The table runs are NOT BCC-far-static-reachable into the CODE
 * segment (a far static emits into DGROUP under -zR_DATA; the EH
 * blocks are compiler-generated and land in _TEXT, but user arrays
 * do not) - disposition: the [131f,1338) ZUnitMethods + the
 * [1338,1380) block + the two 60-B per-fn blocks stay stub-covered
 * until either an -zRSEG27-class tuple lever lands them (the window's
 * A/B cell) or the G27D/G27F data stubs carry them permanently. No
 * source edit changes the -90 this round; the per-function rows are
 * the standing open cells. The pad disposition (gap-tickets §4)
 * stands unchanged. */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* MenuEntry — the EH-carrying class (NEW-3 shape, see MA18B2.CPP).
 * ROUND-6 (app-compile3 W3): the DTOR DECLARATION STAYS — it is what
 * arms BCC 4.52's EH tracking (the MA18B2 INSERT1 proof); W2's
 * dtor-less view emitted NO machinery at all (no registration, no
 * tables, chkstk 0x18 vs 0x2e — the 24.59% walk). The declared dtor's
 * known cost: scope-exit dtor calls the target does not show (the
 * decoder prices them per function). */
class MenuEntry {
public:
    MenuEntry(void far *entry);              /* = EntryInit10 */
    MenuEntry() {}                           /* empty inline (Z2) */
    ~MenuEntry();                            /* arms the tracking */
private:
    BYTE _body[0x10];
};

/* cross-module surface (FUN_ ids are the permanent crosswalk) */
extern void  far EntryInit10(void far *fresh, void far *entry);
                             /* FUN_1108_0fa8 — the MenuEntry ctor
                              * (fixups 0x13ae, 0x13d6 -> seg34:0xfa8) */
extern void  far * far EntryQuery(void far *obj, void far *key);
                             /* FUN_1108_1486 — (this, key) -> far result
                              * (fixup 0x13c6 -> seg34:0x1486) */
extern void  far EntryRelease(void far *obj, WORD flag);
                             /* FUN_1108_0f3c — ROUND-5: (this, flag)
                              * TWO args (add sp,6 = 3 words); the node
                              * is NOT a parameter — the dx:ax pair the
                              * old render pushed was the register-far
                              * return value being preserved across the
                              * call (0x13e8-0x13e9 push dx/ax,
                              * 0x140d-0x140e pop ax/dx) */
extern void  far * far TextListInit(void far *buf, void far *src);
                             /* FUN_1108_0e42 — the 0x1de3-tag family
                              * factory: null-tests *this, FarAlloc(0x10)
                              * when null, builds the list from src,
                              * `inc dword ss:[0x10]`, returns this
                              * (fixup 0x1485 -> seg34:0xe42) */

void far * far MenuEntryInit(void far *node, void far *src,
                              void far *key);

/* MenuEntryInit @ 10d0:1380 (FUN_10d0_1380) — construct the entry
 * record AT node from a scratch MenuEntry built off src and queried
 * with key:
 *   obj  = MenuEntry(src);                    0x13ad (bump 0xe @0x13b5)
 *   EntryInit10(node, EntryQuery(&obj, key)); 0x13c5/0x13d5
 *   r    = node;                              0x13dd-0x13e0 (dx:ax)
 *   EntryRelease(&obj, 2);                    0x13e8-0x13f1 (r
 *                                             preserved across the
 *                                             call; bump 0x16 @0x13e3)
 *   tally += 4;                               0x13fe-0x1405 ([bp-0x16])
 *   return r;                                 pop ax/pop dx 0x140d-0e
 *
 * FLAG (open cell, not source-reachable in this render): the target's
 * state ladder {6,0xe,0x16,0xe} at [bp-0x24] — the 0x16 bump after the
 * construct-at-node call and the 0xe drop after the release are
 * tracked-construction bookkeeping; this render emits the {6,0xe}
 * pair only. The +4 tallies at [bp-0x16] ARE rendered (tally += 4).
 */
void far * far MenuEntryInit(void far *node, void far *src,
                             void far *key)
{
    LONG tally;   /* [bp-0x16]: add word [bp-0x16],4 / adc [bp-0x14],0 */
    MenuEntry obj(src);
    register void far *r;

    EntryInit10(node, EntryQuery(&obj, key));
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* MenuEntryInitList @ 10d0:1452 (FUN_10d0_1452) — the LIST wrapper.
 * ONE chained expression (ROUND-5 derivation 4); obj is the raw
 * 0x10-byte block TextListInit constructs (empty-inline default ctor
 * = no construction call, untracked). State ladder {6,0xe,6} is the
 * tracked-near-call bookkeeping (open cell, as in Z1). */
void far * far MenuEntryInitList(void far *node, void far *list,
                                 void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x14bd */
    MenuEntry obj;
    register void far *r;

    MenuEntryInit(node, TextListInit(&obj, list), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* MenuEntryInitWrap @ 10d0:1511 (FUN_10d0_1511) — the MEMBER wrapper:
 * obj = MenuEntry(key) (ctor call 0x153e, tracked bump open cell);
 * MenuEntryInit(node, list, &obj) NEAR with &obj taken from the
 * ctor's dx:ax return (0x1546-0x1547); no release of obj here (its
 * obligation is retired through the callee — the wrap's address
 * arrived as MenuEntryInit's `key`). */
void far * far MenuEntryInitWrap(void far *node, void far *list,
                                 void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x157c */
    MenuEntry obj(key);
    register void far *r;

    MenuEntryInit(node, list, &obj);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* COMPILE-WINDOW ACCEPTANCE (seg27-finish §6 + ROUND-5):
 * - EVERY function opens mov ax,DGROUP / 45 55 8b ec / 1e / 8e d8 /
 *   mov ax,0x2e / lcall F_CHKSTK, then the registration trio.
 * - Z1: ctor block push src / push ss / lea ax / push / lcall
 *   (add sp,8), bump cell, query block, EntryInit10 block (add sp,8),
 *   r = node load, release block (dx/ax + 2 + ss:&obj, add sp,6,
 *   pop ax, pop dx), tally += 4, park restore `8b 46 d0 / 36 a3 14 00`,
 *   `8d 66 fe / 1f / 5d / 4d / cb`.
 * - Z2/Z3: `0e e8` near calls, 6-word blocks closed by add sp,0xc.
 * - MID12DA (via the include): `mov ax,[bp-6]; lea sp,[bp-2]` (the
 *   NEW-1 landing — not `59 59`).
 * - OPEN CELLS (named-constant residual candidates): the four ladder
 *   stores this render cannot emit ({0x16,0xe} in Z1; {0xe,6} in
 *   Z2/Z3), Z3's &obj-from-ctor-return commoning (if BCC lea's it
 *   instead: +3 B), and the EH-tail/park class shared with MA18B2.
 *
 * ROUND-6 VERDICTS (app-compile3 2026-10-20, W3-W5 compiles):
 * - MACHINERY: W2's dtor-less view emitted NO machinery (no
 *   registration, no tables, chkstk 0x18, walk 24.59) — the DECLARED
 *   DTOR is what arms BCC 4.52's tracking (MA18B2's INSERT1 proof
 *   re-confirmed). W3+ (dtor declared): registration trio, state
 *   stores (6 after prologue, 0xe after obj's ctor), [bp-0x12] obj
 *   slot, chkstk frame, park tail and the module-head shared block
 *   ALL LAND. Walk 70.47 (pre-anchored, fragmented by the named
 *   residual cells below).
 * - NEW-1 FALSIFIED: MenuId inside this TU STILL closes
 *   `mov ax,[bp-6]; pop cx; pop cx` (+0x25a: 59 59) — the Z functions
 *   are lea-form in the same module, so the lea mode is PER-FUNCTION
 *   (frame-driven), NOT TU-global. The seg-finish §2 (e) hypothesis
 *   ("mode inheritance from >8B TU-mates") is refuted by direct
 *   compile; MenuId's target `lea sp,[bp-2]` tail needs a different
 *   explanation (leading candidate: the Z-run TU is an older codegen
 *   generation — see the tally evidence — where the small-frame
 *   epilogue mode differed). The 90.32 MenuId row stands with the
 *   epilogue as its sole div class.
 * - r-SPILL: `register void far *r` spills to a dword slot
 *   ([bp-0x38], 66-mov pairs) in every render; the target keeps the
 *   return in dx:ax with push dx/push ax preservation across the
 *   release call. BCC 4.52 C++ has no dx:ax forwarding for named
 *   locals (same failure as POP1AE2's register-far, W1). Open.
 * - TALLY FORM: ours `66 83 46 cc 04` (386 dword add); target
 *   `83 46 ea 04 / 83 56 ec 00` (add/adc word pair). The Z-run target
 *   has NO 386 forms at all while MA/MCD (same segment, -3 band) do —
 *   leading hypothesis: the Z-run TU compiled under the older
 *   generation (BC4.0-class codegen; cf. the PADNW 6.02-gen modules).
 *   Untested (no BC40 toolchain in the dosbox mount; window bound).
 */

/* ---- FOLDED: GD10A4 (the Z-UNIT record family, cutover-prep
 * 2026-10-21) ---- the seven pose-record functions [0x10a4,0x12da),
 * EH-free, ride THIS TU per gap-tickets §5.3 (the zone-A function
 * table [0x131f,0x1338) lists four of them; the create/destroy stamps
 * target its &entry[2] = 0x1327). Emission position: ABOVE the
 * MID12DA include — segment order 0x10a4..0x12ae, then 0x12da MenuId,
 * then the table, then Z1. The GD10A4.CPP file and its RSP line
 * retire; ZUnitMethods stays extern here (defined by the cutover's
 * EXT27 data stub until the tuple lever lands it in-band — the R4
 * note's stub-cover disposition stands; there is NO legal interposed
 * -stub position between MenuId and Z1, all one OBJ). */

#include <stddef.h>
#include <dos.h>

#ifndef GDTOOLS_DEFINED
#define GDTOOLS_DEFINED
#define GD_MK_FP(s,o) ((void far *)(((unsigned long)(s) << 16) | (unsigned)(o)))
#define GD_STR_1F94   GD_MK_FP(_DS, 0x1f94)        /* @0x11ee */
#define GD_ARRAY      (*(void far * near *)0x5074) /* ds:[0x5074] dword */
#define GD_VTB1       (*(void far * near *)0x4f44) /* ds:[0x4f44] dword */
#define GD_NODE_W8(n) (*(WORD far *)((char far *)(n) + 8))
#endif                              /* GDTOOLS_DEFINED */

extern void far * far FarAlloc(WORD size);
extern void  far FarFree(void far *p);
extern LONG  far PoseInit7b(void far *node);
                             /* seg7:0x0ca8 (fix 0x10d7) */
extern void  far PoseCleanup7b(void far *node, WORD flag);
                             /* seg7:0x0d36 (fix 0x113e) */
extern void  far PoseSet7(void far *node, WORD w, LONG v, WORD z);
                             /* seg7:0x0dcf (fix 0x1188, add sp,0xc) */
extern WORD  far PoseGet7(void far *node);
                             /* seg7:0x0e5e (fixes 0x1196, 0x11a4) */
extern LONG  far PosePair7(void far *node);
                             /* seg7:0x0f37 (fix 0x11b9) */
extern void  far ListAppendStr(void far *list, LONG v);
                             /* seg34:0x10a6 (fix 0x11cd) */
extern void  far Warn29(void far *str);
                             /* seg29:0x1963 (fix 0x11f2) */
extern void  far PoseDone7(void far *node);
                             /* seg7:0x0da3 (fix 0x1200) */
extern void far * far RefArrayFetch(void far *arr, LONG idx);
                             /* seg24:0x0ec1 (fix 0x126d) */
extern WORD  far RefArrayCall727(void far *vtbl, WORD slot,
                                 void far *item);
                             /* seg24:0x0727 (fix 0x128a, add sp,0xa) */
extern void  far RefArrayDrop7(void far *vtbl, WORD w, WORD a, WORD b);
                             /* seg24:0x07a5 (fix 0x12cf, add sp,0xa) */

/* the Z-unit method table — the cutover's EXT27 data stub defines it
 * (the tuple-lever disposition, R4 note). The stamps take &entry[2]
 * = 0x1327. */
extern void far * far ZUnitMethods[6];

/* GD10A4 @ 10d0:10a4 — PoseRecCreate. Byte walk:
 *   xor ax,ax chkstk 0x10ae-0x10b4 (frame 0)
 *   if (!node) { node = FarAlloc(0x20) 0x10bc-0x0c9; if (!node) goto
 *        done 0x10ce (je 0x10f5 -> the tally) }
 *   PoseInit7b(node) 0x10d0-0x0db (push [bp+8],[bp+6]; add sp,4)
 *   node->classPtr = seg27:0x1327: les [bp+6] 0x10de, mov es:[bx+2],0
 *        <OFF fix 0x10e5> 0x10e1, mov es:[bx],0x1327 0x10e7
 *   node->[0x1e] = 0xffff 0x10ec-0x0f2 (mov word es:[bx+0x1e],0xffff)
 *   done: inc dword ss:[0x10] 0x10f5 (66 36 ff 06)
 *   return node: mov dx,[bp+8] 0x10fb / mov ax,[bp+6] 0x10fe;
 *   pop ds / pop bp / dec bp / retf 0x1104
 */
void far * far PoseRecCreate(void far *node)
{
    if (node == NULL) {
        node = FarAlloc(0x20);
        if (node == NULL)
            goto done;
    }
    PoseInit7b(node);
    *(void far * far *)node =
        (void far *)&ZUnitMethods[2];
    *(WORD far *)((char far *)node + 0x1e) = 0xffff;
done:
    (*(long near *)0x10) += 1;
    return node;
}

/* GD1105 @ 10d0:1105 — PoseRecDestroy. Byte walk:
 *   push si 0x1116; si = [bp+0xa] 0x1117
 *   dec dword ss:[0x10] 0x111a (66 36 ff 0e — tally FIRST)
 *   if (!node) goto out 0x1125 (je 0x1159)
 *   node->classPtr = seg27:0x1327 (re-stamp 0x1127-0x1133)
 *   PoseCleanup7b(node, 0) 0x1135-0x1142 (push 0,[bp+8],[bp+6]; add
 *        sp,6)
 *   if (si & 1) FarFree(node) 0x1145-0x1156
 *   out: pop si 0x1159 / pop ds / pop bp / dec bp / retf 0x115d
 */
void       far PoseRecDestroy(void far *node, WORD flags)
{
    (*(long near *)0x10) -= 1;
    if (node) {
        *(void far * far *)node =
            (void far *)&ZUnitMethods[2];
        PoseCleanup7b(node, 0);
        if (flags & 1)
            FarFree(node);
    }
}

/* GD115E @ 10d0:115e — PoseRecSetup (the table's [3]). Byte walk:
 *   push si 0x116f; si = [bp+0xa] 0x1170
 *   node->[8] = si: les [bp+6] 0x1173, mov es:[bx+8],si 0x1176
 *   PoseSet7(node, si, v([bp+0xc] dword), 0): push 0 0x117a, 66 ff 76
 *        0c 0x117c (the 66-form dword param push), push si 0x1180,
 *        push [bp+8] 0x1181, push [bp+6] 0x1184, lcall 0x1187, add
 *        sp,0xc 0x118c
 *   PoseGet7(node) 0x118f-0x019a (add sp,4) — result DISCARDED
 *   PoseGet7(node) again 0x019d-0x01a8 — ax kept
 *   node->[0x1e] = ax 0x01ab-0x01b1 (mov es:[bx+0x1e],ax)
 *   PosePair7(node) 0x01b2-0x01bd (dword return dx:ax)
 *   ListAppendStr(node+0xe, pair): push dx/ax 0x01c0/0x01c1, node+0xe
 *        0x01c2-0x01cb, lcall 0x01cc, add sp,8 0x01d1
 *   the 100-check: mov ax,es:[bx+8] 0x01d4-0x01db (node->[8]),
 *        mov bx,0x64 0x01db, cdq 0x01de, idiv bx 0x01df (dx =
 *        node->[8] % 100, signed); mov ax,es:[bx+0x1e] 0x01e1-0x01e8
 *        (node->[0x1e]), dec ax 0x01e8; cmp dx,ax 0x01e9; je skip
 *        0x01eb
 *   Warn29(STR_1F94) 0x01ed-0x01f6 (push ds/0x1f94; lcall seg29:0x1963;
 *        add sp,4)
 *   PoseDone7(node) 0x01f9-0x0204 (add sp,4)
 *   pop si 0x0207 / pop ds / pop bp / dec bp / retf 0x020b
 *
 * FLAG (?-semantic): the remainder test `node->[8] % 100 ==
 * node->[0x1e] - 1` with the warn-and-continue mismatch path — the
 * rendered C keeps the warn (no early return: the target falls into
 * PoseDone7 either way).
 */
void       far PoseRecSetup(void far *node, WORD w, LONG v)
{
    WORD rem;                     /* dx after idiv */
    WORD expect;                  /* ax after dec */

    GD_NODE_W8(node) = w;         /* +8 (0x1176) */
    PoseSet7(node, w, v, 0);
    PoseGet7(node);               /* discarded (0x1196) */
    *(WORD far *)((char far *)node + 0x1e) = PoseGet7(node);
    ListAppendStr((char far *)node + 0xe, PosePair7(node));
    /* cdq;idiv 0x64 = SIGNED remainder of node->[8] % 100 (0x11db) */
    rem = (WORD)((int)GD_NODE_W8(node) % 100);
    expect = (WORD)(*(WORD far *)((char far *)node + 0x1e) - 1);
    if (rem != expect)
        Warn29(GD_STR_1F94);
    PoseDone7(node);
}

/* GD120C @ 10d0:120c — PoseRecNoop (the table's [4]). 21 B.
 *   mov ax,DGROUP (fix 0x120d) / 45 55 8b ec / 1e / 8e d8 / xor ax,ax /
 *   lcall F_CHKSTK (fix 0x1219) / pop ds / pop bp / dec bp / retf
 *   0x121d-0x1220. Empty function (GA044A's twin).
 */
void       far PoseRecNoop(void)
{
}

/* GD1221 @ 10d0:1221 — PoseRecGetMinus1 (the table's [5]). 27 B.
 *   prologue + xor-ax chkstk (fix 0x122e); mov dx,0xffff 0x1232; mov
 *   ax,0xffff 0x1235 (BOTH literals — no fixups, not masked cells);
 *   pop ds / pop bp / dec bp / retf 0x1238-0x123b. Returns -1L.
 */
LONG       far PoseRecGetMinus1(void)
{
    return -1L;
}

/* GD123C @ 10d0:123c — PoseRecCount. Byte walk:
 *   frame 4: mov ax,0x4 0x1246; push si 0x124e; push di 0x124f;
 *   di = 0 0x1250 (66 33 ff); si = 0 0x1252, di = 0 again 0x1254
 *   (xor si,si; xor di,di — the double init the -O pass left in)
 *   jmp 0x1294 0x1256 (the loop bottom test first)
 *   loop: movsx eax,si 0x1258 (66 0f bf c6); [bp-6] = eax 0x125c
 *        (66 89 46 fa); push [bp-6] 0x1260 (66 ff 76 fa — the LONG
 *        index); push [0x5076] 0x1264; push [0x5074] 0x1268;
 *        RefArrayFetch(G_ARRAY, i) lcall 0x126c, add sp,8 0x1271;
 *        mov bx,ax 0x1274, mov es,dx 0x1276; push es:[bx+2] 0x1278;
 *        push es:[bx] 0x127c (the item's far — off,seg);
 *        push 8 0x127f; push [0x4f46] 0x1281; push [0x4f44] 0x1285;
 *        RefArrayCall727(G_VTB1, 8, item) lcall 0x1289, add sp,0xa
 *        0x128e; di = ax 0x1291; inc si 0x1293
 *   test: movsx eax,si 0x1294; les bx,[0x5074] 0x1298; cmp eax,
 *        es:[bx+4] 0x129c (66 26 3b 47 04 — the array's dword count at
 *        +4); jb loop 0x12a1
 *   return di: mov ax,di 0x12a3; pop di 0x12a5; pop si 0x12a6;
 *   lea sp,[bp-2] 0x12a7; pop ds / pop bp / dec bp / retf 0x12ad
 *
 * FLAG (?-semantic): the loop keeps only the LAST vtbl result (di = ax
 * per iteration) — a count-of-last or an accumulate-zero idiom; the
 * bytes cannot distinguish; the render returns the last value.
 */
WORD       far PoseRecCount(void)
{
    WORD i;                       /* si */
    WORD last;                    /* di */

    last = 0;
    for (i = 0; (LONG)(int)i < *(LONG far *)((char far *)GD_ARRAY + 4);
         i++) {
        void far *item = RefArrayFetch(GD_ARRAY, (LONG)(int)i);
        last = RefArrayCall727(GD_VTB1, 8, item);
    }
    return last;
}

/* GD12AE @ 10d0:12ae — PoseRecDrop8. Byte walk:
 *   xor ax,ax chkstk 0x12b8-0x12be (frame 0)
 *   RefArrayDrop7(G_VTB1, [bp+6], 8, 0): push 0 0x12bf, push 8 0x12c1,
 *        push [bp+6] 0x12c3, push [0x4f46] 0x12c6, push [0x4f44]
 *        0x12ca, lcall 0x12ce (seg24:0x7a5), add sp,0xa 0x12d3
 *   pop ds / pop bp / dec bp / retf 0x12d6-0x12d9
 * (arg order: (0, 8, w, vtbl) — top = 0.)
 */
void       far PoseRecDrop8(WORD w)
{
    RefArrayDrop7(GD_VTB1, 0, 8, w);
                             /* the target pushes (0, 8, w, vtbl) — the
                              * C arg order is (vtbl, w, 8, 0) read
                              * right-to-left; the extern above is
                              * spelled in target push order — the
                              * window verifies which spelling BCC
                              * keeps (FLAG, byte-pinned 0x12bf..0x12d3). */
}
/* ---- end FOLDED GD10A4 (walk cites + acceptance cells live in
 * src2/app/GD10A4.CPP, retained as the census record) ---- */

#include "MID12DA.CPP"
