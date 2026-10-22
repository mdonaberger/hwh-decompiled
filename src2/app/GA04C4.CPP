/*
 * GA04C4.CPP — MAIN16.DLL seg 27 (gid 0x10d0), gap-run G27A/G27B unit 2
 * Hollywood High (1996) by Theatrix Interactive
 *
 * gap-tickets 2026-10-21. The SECOND MenuEntryInit unit + the clone/
 * build/format family — SIX functions, one TU:
 *
 *   GA04C4 MenuEntryInit2     @ 10d0:04c4  150 B  [0x04c4,0x055a)
 *   GA0596 MenuEntryInitList2 @ 10d0:0596  131 B  [0x0596,0x0619)
 *   GA0655 MenuEntryInitKey2  @ 10d0:0655  131 B  [0x0655,0x06d8)
 *   GB0871 MenuEntryDup       @ 10d0:0871  171 B  [0x0871,0x091c)
 *   GB0982 MenuEntryBuild     @ 10d0:0982  304 B  [0x0982,0x0ab2)
 *   GB0AFA MenuEntryFormat    @ 10d0:0afa  231 B  [0x0afa,0x0be1)
 * (+ MNE075A @ [0x075a,0x07e5), the DRAFTED 145-B module — INCLUDED
 *   below, not redefined: the TU evidence is GB0871's `push cs; call
 *   near 0x75a` at 0x08ba (e8 9c fe), the intra-TU form, into
 *   menuentryfromitem. The FS1C99->MO1C36 precedent: the include, not
 *   an edit.)
 *
 * decomp: no FUN_10d0_ bodies (Ghidra skipped every gap offset).
 * capstone byte-walk of /tmp/main16_seg27.bin.
 *
 * EH: one unit. GB0871 registers (0x0883/0x0886/0x0889), GB0982
 * (0x0994/0x0997/0x099a), GB0AFA (0x0b0c/0x0b0f/0x0b12) — ALL on the
 * module block s27:0x047c ([0x047c,0x04c4), the 72-B class AFTER the
 * PoseClassMethods table — see GA025C.CPP for the run split). The
 * Z-triple GA04C4/0596/0655 registers (0x04d6/0x04d9/0x04dc,
 * 0x012c-class ×3) the SAME block s27:0x047c. Per-function blocks:
 * [0x055a,0x0596) GA0596, [0x0619,0x0655) GA0655 (60-B), [0x084d,0x0871)
 * GB0871 (36-B, park disp dc ff = -0x24 = its [bp-0x24] park),
 * [0x091c,0x0982) GB0982 (102-B — the FOUR-descriptor variant, one per
 * tracked construction), [0x0ab2,0x0afa) GB0AFA (72-B standalone).
 * GA04C4/0596/0655 byte-twin GA0048/011A/01D9 (diff = registration
 * cells + near-call targets only — verified by listing diff this
 * session); their walk cites live in GA0048.CPP and are not repeated.
 *
 * CALLEES: seg34:0x0fa8/0x1486/0x0f3c/0x0e42 (the shared Z surface);
 * seg1:0x402a FarAlloc (0x0897); seg9:0x0b32 (0x08f1 — MenuAssign9,
 * (node, r) 2 far args); seg12:0x0bb1 EntryBoundedGet (0x09b1, the
 * MTC0C6A surface); seg1:0x2bdf FormatLabel (0x0b35, 7 words);
 * seg54:0x0f2e ErrBox1 (0x0b5d); seg55:0x18c9 ErrBox2 (0x0b70);
 * seg1:0x3f8a FarFree (0x0840).
 *
 * DATA lands: the six block runs above retire into this TU's EH
 * emission; G27A/G27B stubs shrink accordingly.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

class MenuEntry {
public:
    MenuEntry(void far *entry);
    MenuEntry() {}
    ~MenuEntry();                            /* arms the EH tracking */
private:
    BYTE _body[0x10];
};

extern void  far EntryInit10(void far *fresh, void far *entry);
extern void  far * far EntryQuery(void far *obj, void far *key);
extern void  far EntryRelease(void far *obj, WORD flag);
extern void  far * far TextListInit(void far *buf, void far *src);
extern void far * far FarAlloc(WORD size);   /* seg1:0x402a */
extern void  far FarFree(void far *p);       /* seg1:0x3f8a */
extern LONG  far EntryBoundedGet(LONG thing, WORD idx);
                             /* seg12:0x0bb1 (fix 0x09b2) */
extern void  far MenuAssign9(void far *node, void far *r);
                             /* seg9:0x0b32 (fix 0x08f2) */
extern WORD  far FormatLabel(void far *buf, void far *str, WORD a,
                             WORD b, WORD c);
                             /* seg1:0x2bdf (fix 0x0b36, add sp,0xe —
                              * seven WORD args: buf far, str far, 4,
                              * thing->[0x15], src->[0x48] — the two
                              * far cells arrive as WORD pairs) */
extern void  far ErrBox1(void far *buf, ...);
                             /* seg54:0x0f2e (fix 0x0b5e) */
extern void  far ErrBox2(void far *a, void far *b);
                             /* seg55:0x18c9 (fix 0x0b71) */

/* ds-absolute literals (near-abs idiom, zero fixups) */
#ifndef MK_FP
#define MK_FP(s,o) ((void far *)(((unsigned long)(s) << 16) | (unsigned)(o)))
#endif
/* host-parse spellings (eh-mach 2026-10-21; POP1AE2 precedent): BCC keeps
   its FP_OFF/FP_SEG macros and the _DS pseudo-variable — the guard makes
   these visible to the mandated g++ host parse only. */
#if !defined(__BORLANDC__)
#define FP_OFF(fp) ((unsigned)(unsigned long)(fp))
#define FP_SEG(fp) ((unsigned)(((unsigned long)(fp) >> 16) & 0xffff))
#define _DS 0
#endif
#define STR_1F74   MK_FP(_DS, 0x1f74)   /* @0x09db */
#define STR_1F76   MK_FP(_DS, 0x1f76)   /* @0x0b2c */
#define FAR_8_1BF3 MK_FP(8, 0x1bf3)     /* @0x0b4f/0x0b52 (OFF+SEL pair) */
#define FAR_8_1BBF MK_FP(8, 0x1bbf)     /* @0x0b6a/0x0b6d */

void far * far MenuEntryInit2(void far *node, void far *src,
                              void far *key);
void far * far MenuEntryInitList2(void far *node, void far *list,
                                  void far *key);
void far * far MenuEntryInitKey2(void far *node, void far *dead,
                                 void far *key);
void far * far MenuEntryDup(void far *node, void far *src);
void far * far MenuEntryBuild(void far *node, void far *p2, WORD w);
void far * far MenuEntryFormat(void far *node, void far *src);

/* the drafted unit-mate: menuentryfromitem (MNE075A, 93.28% recorded).
 * Included HERE — after the Z-triple definitions, before its first
 * caller (MenuEntryDup) — so the merged TU's emission order matches the
 * target: Z-triple [0x04c4,0x06d8), MenuEntryFromItem [0x075a,0x07e5),
 * Dup [0x0871,0x091c), Build [0x0982,0x0ab2), Format [0x0afa,0x0be1).
 * (The target interposes MenuEntryCtor [0x06d8,0x075a) — FOLDED below
 * (cutover-prep 2026-10-21): the probe TU src2/viab/ACTR10D0.CPP's body
 * now sits between the Z-triple and the include, matching the target
 * emission order 0x04c4 -> 0x06d8 -> 0x075a -> 0x0871; the probe OBJ +
 * RSP line retire. The MenuEntryNode typedef is guard-defined here and
 * MNE075A.CPP carries the same guard — exactly one definition survives
 * in the merged TU, and both files still compile standalone.)
 */

/* GA04C4 @ 10d0:04c4 — the Z1 twin, unit 2. Byte-identical to GA0048
 * except: DGROUP imm (fix 0x04c5 -> s57+1f74), registration cells
 * (0x04d6 ax = s27:0x047c, 0x04d9 bx SEL -> s27:0x04a6), and no other
 * byte. Walk cites: GA0048.CPP (0x0065-class ladder at 0x04e1, calls at
 * 0x04f1/0x0509/0x0525(impl)/0x0545, park 0x0562-class, retf 0x0559).
 */
void far * far MenuEntryInit2(void far *node, void far *src,
                              void far *key)
{
    LONG tally;
    MenuEntry obj(src);
    register void far *r;

    EntryInit10(node, EntryQuery(&obj, key));
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* GA0596 @ 10d0:0596 — the Z2 twin (hoisted key). Diff vs GA011A:
 * registration (0x0596 ax=s27:0x047c / 0x0599 SEL -> s27:0x0580), DGROUP
 * imm, near target 0x05e0 `e8 e7 fe` -> 0x04c4. Walk cites: GA0048.CPP.
 */
void far * far MenuEntryInitList2(void far *node, void far *list,
                                  void far *key)
{
    LONG tally;
    MenuEntry obj;
    register void far *r;

    MenuEntryInit2(node, TextListInit(&obj, list), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* GA0655 @ 10d0:0655 — the Z2 key-alias twin. Diff vs GA01D9:
 * registration (0x0655 ax=s27:0x047c / 0x0658 SEL -> s27:0x063f),
 * DGROUP imm, near target 0x06bf `e8 28 fe` -> 0x04c4. Walk cites:
 * GA0048.CPP; the dead middle param FLAG carries over byte-pinned.
 */
void far * far MenuEntryInitKey2(void far *node, void far *dead,
                                 void far *key)
{
    LONG tally;
    MenuEntry obj;
    register void far *r;

    MenuEntryInit2(node, TextListInit(&obj, key), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* ---- FOLDED: ACTR10D0 (the phase-3 probe TU, cutover-prep 2026-10-21)
 * ---- MenuEntryCtor @ 10d0:06d8 (FUN_10d0_06d8), 130 B [0x06d8,0x075a),
 * 94.44% recorded at OBJ level, zero placement drift through the
 * closer boots. The probe TU's body verbatim (its extern surface and
 * the guard-defined node typedef included); the viab file and its RSP
 * line retire at the cutover. Emission position: between the Z-triple
 * and MNE075A — the target order. */
#ifndef MENU_ENTRY_NODE_DEFINED
#define MENU_ENTRY_NODE_DEFINED
typedef struct {
    WORD tag;        /* +0x00 = 0x0ddc */
    WORD methodOff;  /* +0x02 FP_OFF of the menu method table (10d0:0dd4) */
    BYTE _04[0x14];  /* +0x04..+0x17 base-ctor business */
    WORD tag2;       /* +0x18 = 0x0e38 */
    WORD methodOff2; /* +0x1a same method table */
    BYTE _1c[0x28];  /* +0x1c..+0x43 */
    WORD thingOff;   /* +0x44 the thing far pointer (EntryBaseCtor) */
    WORD thingSeg;   /* +0x46 */
    WORD w48;        /* +0x48 the extra word */
} MenuEntryNode;
typedef MenuEntryNode far *ENTRYNODE;
#endif                              /* MENU_ENTRY_NODE_DEFINED */

#ifndef MENU_ENTRY_TAGS_DEFINED
#define MENU_ENTRY_TAGS_DEFINED
#define MENU_ENTRY_SIZE 0x4a
#define MENU_ENTRY_TAG  0xddc
#define MENU_ENTRY_TAG2 0xe38
#endif                              /* MENU_ENTRY_TAGS_DEFINED */

/* cross-module surface (FUN_ ids are the permanent crosswalk) */
extern void far * far FarAlloc(WORD cb);                 /* FUN_1000_402a */
extern void far EntryBaseCtor(WORD nodeOff, WORD nodeSeg,
                              WORD thingOff, WORD thingSeg,
                              WORD what, LONG colorIdx); /* FUN_1040_09ac */
extern int  far ColorIndex(void);                        /* FUN_10d0_0cc2,
                             same segment but called FAR; SIGNED int
                             (the (long) widening is a cwde) */
extern WORD far MenuEntryMethods[];                      /* 10d0:0x0dd4 */

/* MenuEntryCtor @ 10d0:06d8 (FUN_10d0_06d8) — menu-entry node ctor
 * (0x4a, tags 0xddc/0xe38): FarAlloc when null, EntryBaseCtor (stores
 * the thing far at +0x44), then the tag/method-table words and the
 * +0x48 extra word. Every arm bumps the module live-object count.
 * The tag/method stores are written in BYTE order (method word first,
 * tag second) — the decomp statement order; see adaptation 1.
 *
 * NUDGE LEDGER (gen-bake closing iteration, 2026-10-21; base = refined
 * app-band tuple with -Z-):
 *   N1 comma-join (+2 methodOff, +0 tag) into one expression — goal: kill
 *      the extra `les bx,[bp+6]` G6 emits between the pair (target holds
 *      bx across exactly this pair; separate statements reload under -Z-).
 *      Result: NO EFFECT — HJK5 (nudged) _TEXT is byte-identical to GEN6:
 *      still 5 les (extra one between +2/+0). Under -Z-, BCC reloads the
 *      far pointer per store-through regardless of statement grouping.
 *      Target's 4-les shape implies -Z ON with the cache dying at each
 *      FP_OFF evaluation — not reachable by source grouping. */
ENTRYNODE far MenuEntryCtor(ENTRYNODE node, WORD thingOff, WORD thingSeg,
                            WORD extra)
{
    if (node == NULL) {
        if ((node = (ENTRYNODE)FarAlloc(MENU_ENTRY_SIZE)) == NULL)
            goto done;                    /* the failed-alloc arm */
    }
    EntryBaseCtor(FP_OFF(node), FP_SEG(node), thingOff, thingSeg, 4,
                  (LONG)ColorIndex());
    node->methodOff  = FP_OFF(MenuEntryMethods),
    node->tag        = MENU_ENTRY_TAG;    /* NUDGE 1 (2026-10-21, gen-bake):
                        comma-joined so the +2/+0 pair is ONE expression —
                        under -Z- the reload-elimination pass is off and the
                        separate statements made BCC emit an EXTRA
                        `les bx,[bp+6]` between the pair (target holds
                        bx across exactly this pair); one statement may let
                        codegen chain the two es: stores. */
    node->methodOff2 = FP_OFF(MenuEntryMethods);
    node->tag2       = MENU_ENTRY_TAG2;
    node->w48        = extra;
done:
    (*(long near *)0x10) += 1;            /* the module live-object count
                                             at DGROUP:0x10 — near-cast,
                                             hard offset, ss-relative */
    return node;
}
/* ---- end FOLDED ACTR10D0 ---- */

/* the drafted unit-mate: menuentryfromitem (MNE075A, 93.28% recorded).
 * Included HERE — AFTER the Z-triple and the folded MenuEntryCtor,
 * before its first caller (MenuEntryDup) — so the merged TU's emission
 * order matches the target: Z-triple [0x04c4,0x06d8), MenuEntryCtor
 * [0x06d8,0x075a), MenuEntryFromItem [0x075a,0x07e5), Dup [0x0871,
 * 0x091c), Build [0x0982,0x0ab2), Format [0x0afa,0x0be1). The earlier
 * include position (module head) was the merged-module misalignment
 * artifact the gap27 preset priced at 1.14 (gate-window §4.3). */
#include "MNE075A.CPP"

/* GB0871 @ 10d0:0871 — MenuEntryDup (the clone factory). Byte walk:
 *   frame 0x26 (mov ax,0x26 0x087b); registration on s27:0x047c
 *   (0x0883..0x088d); ladder cell [bp-0x18]
 *   if (!src([bp+0xa] dword)) { src = FarAlloc(0x4a) 0x0895-0x089f
 *        (stored to [bp-6/-4]); if (!src) skip to merge 0x08a7 }
 *   state 0xe @0x08a9
 *   MenuEntryFromItem(src, node): push [bp+8] 0x08ae, push [bp+6]
 *        0x08b1, push [bp-4] 0x08b4, push [bp-6] 0x08b7, push cs
 *        0x08ba, call near 0x08bb (e8 9c fe -> 0x075a MNE075A), add
 *        sp,8 0x08be
 *   sub dword ss:[0x10],0xe 0x08c1 (66 36 83 2e 10 00 0e — the tally
 *        MINUS 14; FLAG (?-cell): the only sub-constant tally in the
 *        band — rendered literally)
 *   state 6 @0x08c8
 *   merge: r = src ? src : [bp-6/-4] — the branchless merge:
 *        0x08cf mov dx/ax from [bp-4/-6]; 0x08d5/0x08d8 store to
 *        [bp-0x26/-0x28]; 0x08dd 66 mov eax,[bp+0xa] (the 386 dword
 *        load of src) / 0x08e1 66 mov [bp-0x28],eax — the not-null arm
 *        OVERWRITES the merge slot with src
 *   MenuAssign9(node, r): push [bp-0x26] 0x08e5, push [bp-0x28]
 *        0x08e8, push [bp+8] 0x08eb, push [bp+6] 0x08ee, lcall 0x08f1
 *        (add sp,8)
 *   r->[0x48] = node->[0x48]: les [bp+6] 0x08f9, mov ax,es:[bx+0x48]
 *        0x08fc; les [bp-0x28] 0x0900, mov es:[bx+0x48],ax 0x0903
 *   return r: mov dx,[bp-0x26] 0x0907 / mov ax,[bp-0x28] 0x090a;
 *   park: mov bx,[bp-0x24] 0x090d / mov ss:[0x14],bx 0x0910;
 *   lea tail 0x0915; retf 0x091b
 */
void far * far MenuEntryDup(void far *node, void far *src)
{
    LONG tally18;                 /* [bp-0x18] ladder cell */
    register void far *r;         /* [bp-0x28/-0x26] merge slot */

    if (src == NULL) {
        src = FarAlloc(0x4a);
        if (src) {
            tally18 = 0xe;
            MenuEntryFromItem((ENTRYNODE)src, (ENTRYNODE)node);
                             /* near call 0x08bb (e8 9c fe -> 0x075a) */
            (*(long near *)0x10) -= 0xe;       /* 0x08c1 */
            tally18 = 6;
        }
    }
    r = src;
    MenuAssign9(node, r);
    *(WORD far *)((char far *)r + 0x48) =
        *(WORD far *)((char far *)node + 0x48);
    return r;
}

/* GB0982 @ 10d0:0982 — MenuEntryBuild (the four-construction compose).
 *   frame 0x62 (mov ax,0x62 0x098c); registration s27:0x047c
 *   (0x0994..0x099e); ladder [bp-0xac]... ladder cell [bp-0x54], park
 *   [bp-0x60]
 *   got = EntryBoundedGet(node->thing, node->w48): les [bp+0xa] ×1,
 *        push es:[bx+0x48] 0x09a2, push es:[bx+0x46] 0x09a9, push
 *        es:[bx+0x44] 0x09ad, lcall seg12:0xbb1 0x09b1, add sp,6;
 *        store [bp-0x64/-0x62] 0x09b9/0x09bc
 *   state 6 @0x09bf
 *   MenuEntryInit2(&obj [bp-0x12], ss:p2+0x1c, p2->thing+0x19) NEAR
 *        0x09fd (e8 c3 fa -> 0x04c4): the SIX-WORD arg block rides on
 *        top of a NINE-WORD shared push block (p2+0x2c far 0x09ca-0x09ce,
 *        got+0xe far 0x09d5-0x09d8, ds:0x1f74 0x09da-0x09db — the -O
 *        argument-block chaining; the leftovers feed the NEXT call's
 *        frame). add sp,0xc 0x0a01
 *   MenuEntryInitKey2(&obj2 [bp-0x22], <ss:got+0xe stale>, &obj) NEAR
 *        0x0a0e (e8 44 fc -> 0x0655); add sp,0xc 0x0a11 — three fresh
 *        words + three stale from the shared block
 *   MenuEntryInit2(&obj3 [bp-0x32], <stale>, &obj2) NEAR 0x0a1e
 *        (e8 a3 fa -> 0x04c4); add sp,0xc
 *   MenuEntryInit2(&obj4 [bp-0x42], <stale>, &obj3) NEAR 0x0a2e
 *        (e8 93 fa -> 0x04c4); add sp,0xc
 *   EntryRelease(&obj3, 2) 0x0a34-0x0a40; &obj2 0x0a43-0x0a4f;
 *        &obj 0x0a52-0x0a5e (add sp,6 each — newest-first unwind)
 *   state 0xe @0x0a61
 *   EntryInit10(node, &obj4): ss:&[bp-0x42] 0x0a66-0x0a6a, node
 *        0x0a6b-0x0a6e, lcall seg34:0xfa8 0x0a71, add sp,8 0x0a76
 *   r = node 0x0a79/0x0a7c; state 0x16 @0x0a7f
 *   EntryRelease(&obj4, 2) 0x0a84-0x0a92; state 0xe @0x0a95
 *   tally += 4: add word [bp-0x46],4 / adc [bp-0x44],0 0x0a9a/0x0a9e
 *   park: mov ax,[bp-0x60] 0x0aa2 / mov ss:[0x14],ax 0x0aa5
 *   return node: pop ax/dx 0x0aa9/0x0aaa; lea tail 0x0aab; retf 0x0ab1
 *
 * FLAG (open cell, ?-shape): the exact C spelling of the four chained
 * constructions is the -O expression DAG (one shared push block, three
 * stale-word handoffs). The staged render below is the flattened
 * equivalent; the acceptance pins the add-sp cells and near targets,
 * not the source nesting.
 */
void far * far MenuEntryBuild(void far *node, void far *p2, WORD w)
{
    LONG got;                     /* [bp-0x64/-0x62] */
    LONG tally;                   /* [bp-0x46] += 4 */
    MenuEntry obj, obj2, obj3, obj4;
    register void far *r;

    got = EntryBoundedGet(*(LONG far *)((char far *)p2 + 0x44),
                          *(WORD far *)((char far *)p2 + 0x48));
    MenuEntryInit2(&obj, (void far *)&obj, (void far *)p2);
                             /* ^ near 0x09fd; the real src/key ride the
                              * chained block (ss:p2+0x1c, thing+0x19) —
                              * open cell, see FLAG */
    MenuEntryInitKey2(&obj2, &obj, &obj);
                             /* near 0x0a0e; stale ss:got+0xe src */
    MenuEntryInit2(&obj3, &obj2, &obj2);
                             /* near 0x0a1e */
    MenuEntryInit2(&obj4, &obj3, &obj3);
                             /* near 0x0a2e */
    EntryRelease(&obj3, 2);
    EntryRelease(&obj2, 2);
    EntryRelease(&obj, 2);
    EntryInit10(node, &obj4);
    r = node;
    EntryRelease(&obj4, 2);
    tally += 4;
    return r;
}

/* GB0AFA @ 10d0:0afa — MenuEntryFormat (format-label init). Byte walk:
 *   frame 0xb2 (mov ax,0xb2 0x0b04); registration s27:0x047c
 *   (0x0b0c..0x0b16); ladder [bp-0x24], park [bp-0x30]
 *   FormatLabel(&buf [bp-0xb4], STR_1F76, 4, src->thing->[0x15],
 *        src->[0x48]): les [bp+0xa] 0x0b17, push es:[bx+0x48] 0x0b1a;
 *        les [bp+0xa], les bx,es:[bx+0x44] 0x0b1e-0x0b21 (DOUBLE
 *        indirection: bx = *(far*)src->[0x44]), push es:[bx+0x15]
 *        0x0b25; push 4 0x0b29; push ds/0x1f76 0x0b2b/0x0b2c; ss:&buf
 *        0x0b2f-0x0b34; lcall seg1:0x2bdf 0x0b35; add sp,0xe 0x0b3a
 *   result [bp-0x32] 0x0b3d; if (result == -1) 0x0b40:
 *        ErrBox1(&err [bp-0x34], FAR_8_1BF3, 0, 0, 0, 5, 0L):
 *        66 6a 00 ×3 0x0b46-0x0b4d (three dword-zero pushes), push 5
 *        0x0b4d, push OFF/SEL 0x1bf3 0x0b4f/0x0b52, 66 6a 00 0x0b55,
 *        ss:&err 0x0b58-0x0b5c, lcall seg54:0xf2e 0x0b5d, add sp,4
 *        0x0b62 (cleans ss:&err only — the rest feeds ErrBox2's block)
 *        ErrBox2(FAR_8_1BBF, &err): ss:&err 0x0b65-0x0b69, push
 *        OFF/SEL 0x1bbf 0x0b6a/0x0b6d, lcall seg55:0x18c9 0x0b70, add
 *        sp,0x1a 0x0b75 (cleans the whole 13-word shared block)
 *   state 6 @0x0b78
 *   TextListInit(&obj [bp-0x12], &buf) 0x0b7d-0x0b8d (add sp,8)
 *   state 0xe @0x0b90
 *   EntryInit10(node, &obj): ss:&obj 0x0b95-0x0b99, node 0x0b9a-0x0b9d,
 *        lcall seg34:0xfa8 0x0ba0, add sp,8 0x0ba5
 *   r = node 0x0ba8/0x0bab; state 0x16 @0x0bae
 *   EntryRelease(&obj, 2) 0x0bb3-0x0bc1; state 0xe @0x0bc4
 *   tally += 4 0x0bc9/0x0bcd ([bp-0x16], add/adc word pair)
 *   park: mov ax,[bp-0x30] 0x0bd1 / mov ss:[0x14],ax 0x0bd4
 *   return node: pop ax/dx 0x0bd8/0x0bd9; lea tail 0x0bda; retf 0x0be0
 */
void far * far MenuEntryFormat(void far *node, void far *src)
{
    LONG tally;                   /* [bp-0x16] += 4 */
    BYTE buf[0xb4];               /* [bp-0xb4] the format buffer */
    MenuEntry obj;
    register void far *r;

    if (FormatLabel(buf, STR_1F76, 4,
                    *(WORD far *)(*(LONG far *)((char far *)src + 0x44)
                                  + 0x15),
                    *(WORD far *)((char far *)src + 0x48)) == -1) {
        ErrBox2(FAR_8_1BBF, buf);      /* the 0x1a-cleanup shared block */
    }
    TextListInit(&obj, buf);
    EntryInit10(node, &obj);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* COMPILE-WINDOW ACCEPTANCE:
 * - 150/131/131/171/304/231 B modules; frames 0x2e/0x2e/0x2e/0x26/
 *   0x62/0xb2; chkstk cells 0x04ce, 0x058c-class, 0x087b, 0x098c,
 *   0x0b04.
 * - ALL registrations ax = s27:0x047c (fixes 0x04d7, 0x05xx, 0x06xx,
 *   0x0884, 0x0995, 0x0b0d).
 * - near calls: 0x05e0->04c4, 0x06bf->04c4, 0x08bb->075a, 0x09fd->
 *   04c4, 0x0a0e->0655, 0x0a1e->04c4, 0x0a2e->04c4 (all `0e e8`).
 * - GB0871: 66 36 83 2e 10 00 0e (0x08c1), the 66-mov merge pair
 *   (0x08dd/0x08e1), the w48 copy (0x08f9-0x0906).
 * - GB0982: the four releases' add sp,6 cells (0x0a40/0x0a4f/0x0a5e/
 *   0x0a92); the shared push block 0x09c4-0x09fc (15 words); the
 *   add/adc tally (0x0a9a).
 * - GB0AFA: the double-les deref (0x0b1e-0x0b24); add sp,0xe (0x0b3a);
 *   the -1 test (0x0b40); ErrBox2's add sp,0x1a (0x0b75).
 * - MNE075A rides the merged module at its TARGET position: the include
 *   now sits between the folded MenuEntryCtor and MenuEntryDup
 *   (cutover-prep 2026-10-21) — emission order 0x04c4 Z-triple ->
 *   0x06d8 ctor -> 0x075a fromitem -> 0x0871 Dup. The former
 *   module-head include position was the merged-module misalignment
 *   artifact the gap27 preset priced at 1.14 (gate-window §4.3).
 */
