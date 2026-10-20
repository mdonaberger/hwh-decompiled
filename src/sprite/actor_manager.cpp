/*
 * MAIN16.DLL — Actor/Character Sprite Management
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Covers segments: 1058, 10b8, 10c0, 10d0, 10d8
 * (plus HH16.EXE segment 10f0, where the actual blit renderer lives —
 *  the only non-MAIN16 section here; its ids are HH16-native and named
 *  from the HH16 laws.)
 *
 * THE PILOT (wave 64): this file is converted from census notes into
 * real 1994 Borland C++ per src/BCPP-STYLE.md §Pilot-file rule — real
 * typedefs with pinned offsets, real bodies wherever a law is decoded,
 * and [UNVERIFIED — census only] stubs where it is not. Mass conversion
 * of the other lanes is wave 65+, gated on the owner's read of this
 * file.
 *
 * Per-binary rule (parent amendment, 2026-10-19): every id below is
 * MAIN16.DLL (raw: decomp/main16_raw.c) except the SEGMENT 10f0
 * renderer pair, which is HH16.EXE (raw: decomp/hh16_raw.c) and is
 * labeled as such. Map candidates were checked against the matching
 * module family (seg1058/seg10d0/popup/maint/db/actn = MAIN16;
 * hh16_* and framebuf/player = HH16).
 *
 * Evidence for the bodies: main16_raw.c:10990-11833 (the 1058 family,
 * read in full), main16_raw.c:17380-18030 (the 10d0 menu family, read
 * in full), hh16_raw.c:33546-33636 (the renderer pair), plus the ledger
 * rows FUN_10f0_3e52/3ef8, FUN_10d0_18b2/1968/1ae2, FUN_10c0_0667 and
 * recomp/target/w60-popup/FINDINGS.md §2-3 (the popup law) and
 * recomp/crates/hwh-host/src/popup.rs + seg10d0.rs (the record layouts).
 *
 * THE LAW this file encodes:
 *   - ActorToken fields +0x41/+0x43 hold a FAR POINTER (offset:segment)
 *     into the character database. Several accessors return DB_offset +
 *     0x40 — byte offset 64 INTO the DB record, not a pixel value (the
 *     old "+64 pixels" reading was wrong).
 *   - The Borland prologue FUN_1000_4106(s_…+9, bp+1) that opens every
 *     MAIN16 body is __stkchk (the stack-check RTL), NOT a trace call —
 *     popup.rs proves it against the raw asm. It is compiler-generated
 *     and appears nowhere in these bodies. The trailing
 *     `*(long *)0x10 ±= n` IS authored code: the module-wide live-object
 *     counter (gLiveObjects) bumped by every ctor/dtor pair — and even
 *     the failed-alloc goto-done arms bump it.
 *   - The engine api (DGROUP:0x4f0c, published through _SCRIPTMAIN) is
 *     called as `les bx,[0x4f0c]; lcall es:[bx+N]` — see w60-popup §1.
 *     This file renders those slots as plain externs. The decomp's
 *     leading `(char *)s_…+N` api-call arguments are the patched-push
 *     reloc garble (popup.rs DECODE-vs-DECOMP); the raw-asm callee
 *     views are what these bodies pass.
 *   - Tag/method-table words: the stored immediates ride NE additive
 *     fixups (stored 0x10d0 -> 10d0:0x0dd4 menu methods / 10d0:0x1e2f
 *     pose methods after load, per seg10d0.rs). The bodies store the
 *     raw words the decomp shows.
 *
 * String references: none in this area. The strings once listed here do
 * NOT belong to these segments — "Actor__getExpression_failed" is
 * referenced by FUN_1190_0f4b (main16_raw.c:34350),
 * "_becomes_visible"/"_becomes_invisible" by FUN_1158_2daa (:30237),
 * "_faces" by FUN_1138_1213 (:22603), and
 * "Pose_type_doesn_t_match_its_ID" by FUN_1148_1e81 (:25429). All four
 * live outside the segments below. (Also crosswalk-only here:
 * FUN_1018_1427 — MAIN16 seg 1018, a DIFFERENT binary's segment-1018
 * from HH16's font/hotspot segment — dereferences RosterPtrGetAlt's
 * result at main16_raw.c:7328-7343.)
 *
 * Raw Ghidra output: decomp/main16_raw.c (MAIN16.DLL),
 *                    decomp/hh16_raw.c   (HH16.EXE)
 */

/* ---- period types -----------------------------------------------------
   Borland C++ 4.x, large model. The __BORLANDC__ branch is what a 1994
   build saw; the fallback keeps the file a clean syntax-check off that
   toolchain. */
#ifndef __BORLANDC__
#define far
#include <stddef.h>
typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  DWORD;
typedef long           LONG;
typedef int            BOOL;
#define TRUE  1
#define FALSE 0
#define LOWORD(l)        ((WORD)(DWORD)(l))
#define HIWORD(l)        ((WORD)((DWORD)(l) >> 16))
#define MAKELONG(lo, hi) ((DWORD)(((DWORD)(WORD)(hi) << 16) | (WORD)(lo)))
#define MK_FP(seg, off)  ((void far *)MAKELONG(off, seg))
#define FP_OFF(fp)       ((WORD)(DWORD)(fp))
#define FP_SEG(fp)       ((WORD)((DWORD)(fp) >> 16))
#endif

/* ---- caps ------------------------------------------------------------- */
#define TOKEN_SIZE       0x59   /* the ActorToken allocation (ActorTokenCtor) */
#define POPUP_SIZE       0x0f   /* the editor popup record (popup.rs) */
#define MENU_ENTRY_SIZE  0x4a   /* menu-entry node (seg10d0.rs) */
#define POSE_NODE_SIZE   0x2b   /* pose-list node (seg10d0.rs) */
#define POPUP_MAX        20     /* HH16 game-popup registry slots (w60 §3.1) */

#define MENU_ENTRY_TAG   0xddc  /* menu-entry node tag, +0x00 */
#define MENU_ENTRY_TAG2  0xe38  /* ...and +0x18 */
#define POSE_TAG         0x1e37 /* pose-node tag, +0x00 */
#define METHODS_RAW      0x10d0 /* stored method-table word; NE additive
                                   fixup -> 10d0:0x0dd4 (menu) /
                                   10d0:0x1e2f (pose) after load */
#define MENU_METHODS     0x0dd4 /* fixed-up menu method table (seg 10d0) */
#define POSE_METHODS     0x1e2f /* fixed-up pose method table (seg 10d0) */
#define POPUP_ERROR_WORD 0x1fc3 /* "Can't get popup..." error word (popup.rs) */
#define POPUP_ID         1      /* the record id PopupShow stores at +0x0c */
#define OFFSTAGE         0xfc19 /* -999: the hidden mouth/eye sentinel */
#define DGROUP_SEG       0x11c0 /* MAIN16 DGROUP (the 11c0:xxxx string band) */
#define SEG10D0          0x10d0 /* runtime segment cite for the 10d0 table */

/* ========================================================================
 * SEGMENT 10f0 (HH16.EXE): the actual renderer
 *
 * The per-actor blit math. Pure translation — there is NO scaling and
 * no StretchBlt anywhere in hh16_raw.c (ledger rows FUN_10f0_3e52/3ef8,
 * FUN_10f0_1651; the scaled variant lives in FUN_1118_0c32).
 * ======================================================================== */

/* The per-sprite cache record laid down by the Im08 parser
 * (FUN_10f0_1ca9, the LoadSpritePtr law). Only the fields the blit laws
 * touch are named; the rest rides the word grid. */
typedef struct {
    WORD w[0x40];           /* +0x00.. word grid; law indices below */
} SpriteCache;

/* Axis law (ledger FUN_10f0_3e52): the caller pushes a QD Point
 * y-first, so the callee's first point word carries ΔY and the second
 * carries ΔX — the callee pairs word@+0 with cache[0x14]. The census's
 * "0x14 = x / 0x0c = width" pairing ignored the transposition; the
 * measured law wins. Mask = scan-span list, NOT a QD Region. */
#define SC_ANCHOR_V    0x14 /* pairs with the y-first point word */
#define SC_ANCHOR_H    0x16 /* pairs with the second point word */
#define SC_EXT_V       0x0c /* vertical extent, whole-sprite blit */
#define SC_EXT_H       0x10 /* horizontal extent, whole-sprite blit */
#define SC_SUB_V       0x18 /* subrect vertical extent */
#define SC_SUB_W       0x1a /* subrect selector/extent: 0 = whole sprite */
#define SC_FRAME_STAMP 0x2c /* queued-frame stamp (animated gate) */
#define SC_DELTA_V0    0x30 /* queued deltas ... */
#define SC_DELTA_H0    0x34
#define SC_DELTA_V1    0x38
#define SC_DELTA_H1    0x3c
#define SC_ANCHOR2_V   0x1c /* ... minus the second anchor pair */
#define SC_ANCHOR2_H   0x20

typedef struct {
    WORD v[4];              /* the engine's rect quad, Ghidra index order */
} BlitRect;

/* HH16 cross-segment callee (entry lives in src/engine/scene_composition.cpp). */
extern DWORD far GetFrameCounter(void);     /* FUN_1020_0000 */

/* BlitDest @ 10f0:3e52 (FUN_10f0_3e52) — dest-rect builder:
 * dest = point + cache anchors VERBATIM, dims = sprite dims (or the
 * subrect); pure translation, no scaling. Body 1:1 from
 * hh16_raw.c:33546-33571 (src-rect twins at 33681-33718). */
void far BlitDest(SpriteCache far *spr, int ptV, int ptH, BlitRect far *dest)
{
    register WORD sub;

    dest->v[0] = spr->w[SC_ANCHOR_V] + ptV;
    dest->v[1] = spr->w[SC_ANCHOR_H] + ptH;
    if (spr->w[SC_SUB_W] == 0) {
        dest->v[3] = dest->v[1] + spr->w[SC_EXT_H];
        sub = spr->w[SC_EXT_V];
    } else {
        dest->v[3] = dest->v[1] + spr->w[SC_SUB_W];
        sub = spr->w[SC_SUB_V];
    }
    dest->v[2] = sub + dest->v[0];
}

/* BlitMasked @ 10f0:3ef8 (FUN_10f0_3ef8) — animated-blit gate: on the
 * queued frame, take the static dest, shift it by the queued deltas
 * minus the second anchor pair, reject-empty then per-edge clamp
 * against the clip (SCENE_CLIP 69,21,571,273 in the recomp), x/y
 * independent. Returns 0x100 to proceed, 0 to skip. Body 1:1 from
 * hh16_raw.c:33609-33636; clip law per ledger row FUN_10f0_3ef8 +
 * RectsIntersect (FUN_1118_0de0). The blit target is the static dest;
 * the queued-delta quad decides visibility and clamps the clip. */
WORD far BlitMasked(SpriteCache far *spr, DWORD pt, BlitRect far *clip)
{
    WORD v = LOWORD(pt);
    WORD h = HIWORD(pt);
    long r0, r1, r2, r3;

    if ((DWORD)GetFrameCounter() != *(DWORD far *)&spr->w[SC_FRAME_STAMP])
        return 0;

    BlitDest(spr, v, h, clip);

    r0 = (long)v + spr->w[SC_DELTA_V0] - spr->w[SC_ANCHOR2_V];
    r1 = (long)h + spr->w[SC_DELTA_H0] - spr->w[SC_ANCHOR2_H];
    r2 = (long)v + spr->w[SC_DELTA_V1] - spr->w[SC_ANCHOR2_V];
    r3 = (long)h + spr->w[SC_DELTA_H1] - spr->w[SC_ANCHOR2_H];

    if (r0 < clip->v[2] && r1 < clip->v[3] &&
        clip->v[1] < r3 && clip->v[0] < r2) {
        if (clip->v[1] < r1) clip->v[1] = (WORD)r1;
        if (clip->v[0] < r0) clip->v[0] = (WORD)r0;
        if (r3 < clip->v[3]) clip->v[3] = (WORD)r3;
        if (r2 < clip->v[2]) clip->v[2] = (WORD)r2;
        return 0x100;
    }
    return 0;
}

/* ========================================================================
 * SEGMENT 1058: Actor Token Management (35 functions)  [MAIN16]
 *
 * The core actor/character representation. Several "property" accessors
 * are actually indexed lookups into far lists owned by the character-DB
 * record at +0x41/+0x43.
 * ======================================================================== */

/* ---- ActorToken --------------------------------------------------------
 * Layout pinned by the decoded bodies (main16_raw.c:10990-11530). The
 * allocation is TOKEN_SIZE = 0x59 and the last law field ends at
 * +0x58 — the size is the layout's checksum. The +0x41/+0x43 far pair
 * is the character-DB record; +0x40 is a byte offset INTO that record
 * where its far lists live (element count at DB+0x44, second list at
 * DB+0x50, mirror words at DB+0x1e..0x2e).
 */
typedef struct ActorTokenLayout {
    WORD vtOff;      /* +0x00 method-table pair (ActorTokenCtor stores
                        0x1279/0x1058; segment rides a BASE reloc) */
    WORD vtSeg;      /* +0x02 */
    BYTE _04[0x11];  /* +0x04..+0x14 — untouched by the decoded bodies */
    WORD id;         /* +0x15 the api record id (StopSound) */
    WORD w17;        /* +0x17 = 0xffff at ctor */
    BYTE _19[0x10];  /* +0x19..+0x28 sub-block (SubBlockInit, magic 0x5a7) */
    WORD dbMirror[6];/* +0x29..+0x33 mirror of DB+0x20..+0x2e */
    WORD eyePos;     /* +0x35 <- DB+0x1e; GetField35 */
    WORD mouthPos;   /* +0x37; GetField37 / SetField37 */
    WORD w39;        /* +0x39 = 0 at ctor; OFFSTAGE when hidden */
    WORD w3b;        /* +0x3b = 0xff38 at ctor; OFFSTAGE when hidden */
    BYTE b3d;        /* +0x3d = 1 at ctor */
    BYTE hidden;     /* +0x3e the hidden byte (HiddenFlag / SetHidden) */
    WORD w3f;        /* +0x3f = 0 at ctor */
    WORD dbOff;      /* +0x41 character-DB record, offset (far) */
    WORD dbSeg;      /* +0x43 character-DB record, segment */
    WORD roleOff;    /* +0x45 role far, offset (RolePtr) */
    WORD roleSeg;    /* +0x47 */
    WORD hobbyOff;   /* +0x49 hobby far, offset (HobbyPtr) */
    WORD hobbySeg;   /* +0x4b */
    WORD titleOff;   /* +0x4d title far, offset (DbFetchTitle) */
    WORD titleSeg;   /* +0x4f */
    WORD selOff;     /* +0x51 cached DB-list entry, offset (SelectEntry) */
    WORD selSeg;     /* +0x53 */
    WORD speedOff;   /* +0x55 cached speed table, offset (SetSpeedTable) */
    WORD speedSeg;   /* +0x57 */
} ActorToken;         /* TOKEN_SIZE = 0x59 */
typedef ActorToken far *ACTORTOK;

/* ---- the editor popup record (PopupMenu; w60-popup §2.2/§3.1) ---------- */

/* The 0xf-byte editor record (popup.rs offsets; +0x04..+0x07 is the
 * FUN_10a8_0a1c init's business and is never read or written by either
 * popup body). +0x00 stores POPUP_ERROR_WORD — the "Can't get popup
 * from engine in PopupMenu::set" datum; seg1058.rs reads the same word
 * as the class pointer, and the two readings are not decidable from the
 * binary (popup.rs [INFERENCE] note). Only the stored words are law,
 * and the asm stores 0 at +0x02 at BOTH sites (the decomp's string-
 * arithmetic render there is fixup garble). */
typedef struct {
    WORD errWord;    /* +0x00 = POPUP_ERROR_WORD (0x1fc3) */
    WORD helpWord;   /* +0x02 = 0 (no help string; asm 1c9b/1d26) */
    WORD _04[2];     /* +0x04..+0x07 the base-init's business */
    WORD popupOff;   /* +0x08 the engine popup far, offset */
    WORD popupSeg;   /* +0x0a ... segment */
    WORD id;         /* +0x0c = POPUP_ID (1) */
    BYTE enabled;    /* +0x0e = 1 */
} PopupRecord;       /* POPUP_SIZE = 0x0f */
typedef PopupRecord far *POPUPREC;

/* ---- cross-segment callees ---------------------------------------------
 * Their entries live in other files; FUN_ ids kept as the crosswalk. */
extern void far * far FarAlloc(WORD cb);                    /* FUN_1000_402a */
extern void far FarFree(void far *p);                       /* FUN_1000_3f8a */
extern int  far  Fstrcmp(const char far *a, const char far *b); /* FUN_1000_0ef4 */
extern long far  gLiveObjects;                              /* DS:0x10 counter */
extern void far BaseInit(void far *obj);                    /* FUN_10e0_18d0 */
extern void far StageRegister(void far *tok);               /* FUN_1028_05a0 */
extern void far StagePlaySound(WORD id);                    /* FUN_1028_06c4 (DAT_11c0_4f48/4f4a) */
extern WORD far StageQuerySound(void);                      /* FUN_1028_0602 */
extern void far StageStopSound(WORD id);                    /* FUN_1028_0e3e */
extern void far SubBlockInit(void far *block, WORD magic);  /* FUN_1090_1518 / FUN_1108_0e42 */
extern WORD far DbFetchRole(void);                          /* FUN_1100_0af5 */
extern WORD far DbFetchHobby(void);                         /* FUN_1088_1d63 */
extern WORD far DbFetchTitle(void);                         /* FUN_1180_0f9c */
extern void far ReportError(const char far *msg);           /* FUN_10e0_1963 */
extern void far ListFinalize(void far *obj, WORD mode);     /* FUN_10e0_191a */
extern void far TallyFree(void far *obj);                   /* FUN_11b0_030b */
extern LONG far SpeedTable(WORD dbOff, WORD dbSeg, WORD idx); /* FUN_1068_10e1 */
extern void far RefArrayAppend(void far *list, void far *entry);  /* FUN_1020_095b */
extern void far * far RefArrayRemoveAt(void far *list, WORD idx); /* FUN_1020_0aa1 */
extern void far * far RefArrayFetch(WORD listOff, WORD listSeg, int idx); /* FUN_10b8_0ec1 */
extern void far EntryInit10(void far *fresh, void far *src);/* FUN_1108_0fa8 */
extern void far PopupBaseInit(POPUPREC rec, WORD p2, WORD p3);  /* FUN_10a8_0a1c */
extern void far PopupBaseFini(POPUPREC rec, WORD mode);     /* FUN_10a8_0a80 */
extern void far EntryBaseCtor(void far *node, WORD seg, WORD thingOff,
                              WORD thingSeg, WORD w, LONG color); /* FUN_1040_09ac */
extern char far * far EntryLabel(void far *entry);          /* the find-compare
                              operand; the 0ec1/0ef4 arg window is garbled
                              (main16_raw.c:17998) */

/* engine api slots (DGROUP:0x4f0c grid; w60-popup §1-2) — in the binary
 * each is `les bx,[0x4f0c]; lcall es:[bx+N]`. Arg shapes are the raw-asm
 * callee views (popup.rs DECODE-vs-DECOMP). */
extern LONG far ApiShowPopup(WORD one, WORD p4, WORD p5);            /* +0x04 -> dx:ax */
extern void far ApiDisposePopup(WORD idOff, WORD idSeg);             /* +0x08, one far arg */
extern void far ApiSetImage(WORD off, WORD seg, WORD w);             /* +0x34 */
extern void far ApiAttachPopup(WORD idOff, WORD idSeg, void far *rec); /* +0x60 */
extern LONG far ApiRecordCreate(WORD p1, WORD p2, WORD p3,            /* +0x360 -> dx:ax */
                                WORD p4, WORD p5, WORD p6);
extern void far ApiRecordDrive(WORD off, WORD seg, BYTE b);          /* +0x368 */
extern void far ApiRecordMode(WORD off, WORD seg, BYTE b);           /* +0x36c */
extern void far ApiPopupShow(WORD idOff, WORD idSeg);                /* +0x238 */
extern void far ApiPopupHide(WORD idOff, WORD idSeg);                /* +0x23c */
extern LONG far ApiPopupCreate(void far *items, WORD zero, char far *help, /* +0x230 -> dx:ax */
                               void far *templateRec, void far *rec,
                               DWORD style);
extern void far ApiPopupDispose(WORD idOff, WORD idSeg);             /* +0x234 */
extern void far ApiPopupAddItem(WORD idOff, WORD idSeg, WORD poseId, WORD w); /* +0x244 */
extern void far ApiPopupCountCommit(WORD idOff, WORD idSeg, WORD n); /* +0x250 */
extern void far ApiCursorHide(WORD off, WORD seg);                   /* +0x70 */
extern WORD far ApiCursorGet(WORD off, WORD seg);                    /* +0x78 */

WORD far ColorIndex(void);   /* defined in the seg-10d0 family below */

/* ---- the 1058 constructor family -------------------------------------- */

/* ActorTokenInit @ 1058:025c (FUN_1058_025c) — fills the DB-driven
 *   fields of a token: role/hobby/title far pairs from the DB fetchers
 *   (pair segment = the DB's segment, main16_raw.c:11019-11052), the
 *   mirror words from DB+0x20..0x2e, and — when loadLists says so — the
 *   two cached far lists (DB+0x40 list, DB+0x50 speed table); then
 *   StageRegister and the live-object bump. (map aliases:
 *   slot_ctor_1058_025c / tts_ctor_1058_025c / cel_base; the census
 *   "constructor [VERIFY]" role kept.) The field fills are 1:1 from
 *   main16_raw.c:10990-11165; the frame/argument head is the garbled
 *   kind and is NOT rendered — hence the loader-flag parameter. */
ActorToken far * far ActorTokenInit(ACTORTOK tok, WORD loadLists)
{
    WORD dbSeg = tok->dbSeg;
    char far *db = (char far *)MK_FP(dbSeg, tok->dbOff);
    void far *fetched;

    tok->dbMirror[0] = *(WORD far *)(db + 0x20);
    tok->dbMirror[1] = *(WORD far *)(db + 0x22);
    tok->dbMirror[2] = *(WORD far *)(db + 0x24);
    tok->dbMirror[3] = *(WORD far *)(db + 0x26);
    tok->dbMirror[4] = *(WORD far *)(db + 0x2c);
    tok->dbMirror[5] = *(WORD far *)(db + 0x2e);

    tok->roleOff  = DbFetchRole();           /* FUN_1100_0af5 */
    tok->roleSeg  = dbSeg;
    tok->hobbyOff = DbFetchHobby();          /* FUN_1088_1d63 */
    tok->hobbySeg = dbSeg;
    tok->titleOff = DbFetchTitle();          /* FUN_1180_0f9c */
    tok->titleSeg = dbSeg;

    if (loadLists == 0) {
        *(long far *)&tok->selOff = 0l;
    } else {
        /* the 0ec1 index argument rides the garbled window (main16_raw.c:11048) */
        fetched = RefArrayFetch(tok->dbOff + 0x40, dbSeg, 0);
        tok->selOff  = FP_OFF(fetched);
        tok->selSeg  = FP_SEG(fetched);
    }
    if (loadLists == 0) {
        *(long far *)&tok->speedOff = 0l;
    } else {
        fetched = RefArrayFetch(tok->dbOff + 0x50, dbSeg, 0);
        tok->speedOff = FP_OFF(fetched);
        tok->speedSeg = FP_SEG(fetched);
    }

    tok->w3b      = 0xff38;
    tok->w39      = 0;
    tok->mouthPos = 0;
    tok->eyePos   = *(WORD far *)(db + 0x1e);
    tok->b3d      = 1;
    tok->w3f      = 0;
    tok->hidden   = 0;

    StageRegister(tok);                      /* FUN_1028_05a0 */
    gLiveObjects += 1;
    return tok;
}

/* ActorTokenCtor @ 1058:054d (FUN_1058_054d) — the allocating ctor:
 *   FarAlloc(TOKEN_SIZE) when handed NULL, base init (FUN_1090_1518),
 *   the method-table word pair, SubBlockInit on the +0x19 sub-block
 *   (magic 0x5a7 via FUN_1108_0e42), stamps +0x17 = 0xffff / +0x3f = 0
 *   / +0x3e = 0, live-object bump — even on the failed-alloc arm.
 *   (the census's "destructor" label was wrong — the body allocates;
 *   the map's bare_ctor_054d wins.) Body 1:1 from
 *   main16_raw.c:11068-11165. */
ActorToken far * far ActorTokenCtor(ACTORTOK tok)
{
    if (tok == NULL) {
        tok = (ACTORTOK)FarAlloc(TOKEN_SIZE);
        if (tok == NULL)
            goto done;                        /* LAB_1058_05c4 */
    }
    SubBlockInit(tok, 0);                     /* FUN_1090_1518 base init */
    tok->vtOff = 0x1279;                      /* stored words; segment via BASE reloc */
    tok->vtSeg = 0x1058;
    SubBlockInit((char far *)tok + 0x19, 0x5a7);  /* FUN_1108_0e42 */
    tok->w17    = 0xffff;
    tok->w3f    = 0;
    tok->hidden = 0;
done:
    gLiveObjects += 1;
    return tok;
}

/* ---- the one-liner accessors -------------------------------------------
 * Every body below is 1:1 from main16_raw.c:11167-11521; each opens
 * with the __stkchk prologue in the binary (not rendered). */

/* RolePtr @ 1058:069c (FUN_1058_069c) — the role far pair's offset
 *   half (+0x45). (map role_ptr_069c.) */
WORD far RolePtrGet(ACTORTOK tok)
{
    return tok->roleOff;
}

/* RolePtrAlt @ 1058:06bc (FUN_1058_06bc) — byte-identical twin of
 *   RolePtrGet (+0x45). The census flagged the duplicate mystery
 *   ("at most one can be a setter, and neither writes anything");
 *   one of the pair is likely a stale/vtable-slot thunk. */
WORD far RolePtrGetAlt(ACTORTOK tok)
{
    return tok->roleOff;
}

/* HobbyPtr @ 1058:06dc (FUN_1058_06dc) — the hobby far pair's offset
 *   half (+0x49). (the census's "get y position" label was wrong — the
 *   body wins; map hobby_ptr_06dc.) */
WORD far HobbyPtrGet(ACTORTOK tok)
{
    return tok->hobbyOff;
}

/* HobbyPtrAlt @ 1058:06fc (FUN_1058_06fc) — byte-identical twin of
 *   HobbyPtrGet (+0x49). (the census's "set y position" label was
 *   wrong — neither twin writes anything; map hobby_ptr_06fc.) */
WORD far HobbyPtrGetAlt(ACTORTOK tok)
{
    return tok->hobbyOff;
}

/* TitlePtr @ 1058:071c (FUN_1058_071c) — dereferences the cached far at
 *   +0x55 and reads +0x24 of that record. (the census's "get z-order"
 *   label was wrong — the body wins; map title_ptr_071c.) */
WORD far TitlePtrGet(ACTORTOK tok)
{
    return *(WORD far *)MK_FP(tok->speedSeg, tok->speedOff + 0x24);
}

/* TitlePtrAlt @ 1058:0740 (FUN_1058_0740) — byte-identical twin of
 *   TitlePtrGet. (map title_ptr_0740.) */
WORD far TitlePtrGetAlt(ACTORTOK tok)
{
    return *(WORD far *)MK_FP(tok->speedSeg, tok->speedOff + 0x24);
}

/* Sel51Ptr @ 1058:0764 (FUN_1058_0764) — the cached DB-list entry far's
 *   offset half (+0x51). (the census's "get orientation" label was
 *   wrong — the body wins; map sel51_ptr_0764.) */
WORD far Sel51PtrGet(ACTORTOK tok)
{
    return tok->selOff;
}

/* Sel51PtrAlt @ 1058:0784 (FUN_1058_0784) — byte-identical twin of
 *   Sel51PtrGet. (map sel51_ptr_0784.) */
WORD far Sel51PtrGetAlt(ACTORTOK tok)
{
    return tok->selOff;
}

/* RosterPtr @ 1058:07a4 (FUN_1058_07a4) — DB_list = *(token+0x41) +
 *   0x40: byte offset 64 INTO the character-DB record, NOT "position +
 *   64 pixels" (the old reading was wrong). Proof: SelectEntry passes
 *   (list+0x40, listSeg, idx) to RefArrayFetch, and FUN_1018_1427
 *   (main16_raw.c:7328-7343) dereferences the result as a list pointer
 *   (element count at +4, elements via RefArrayLoad FUN_10b8_0f0e).
 *   (map roster_ptr_07a4; the bare verb select_07a4 was skipped as a
 *   call-site reading.) */
LONG far RosterPtrGet(ACTORTOK tok)
{
    return (LONG)(tok->dbOff) + 0x40;
}

/* SetSpeedTable @ 1058:0a2e (FUN_1058_0a2e) — guarded fetch: when
 *   +0x17 != 0, SpeedTable (FUN_1068_10e1) walks the DB far pointer
 *   UNBIASED (no +0x40) and the dx:ax far result is cached at
 *   +0x55/+0x57. (the census's "guarded far-list fetch" reading + the
 *   map's set_speed_table agree.) */
void far SetSpeedTable(ACTORTOK tok, WORD idx)
{
    LONG far table;

    if (tok->w17 != 0) {
        table = SpeedTable(tok->dbOff, tok->dbSeg, idx);
        tok->speedOff = LOWORD(table);
        tok->speedSeg = HIWORD(table);
    }
}

/* SelectEntry @ 1058:0ad1 (FUN_1058_0ad1) — stores the index at +0x31
 *   (dbMirror[4]), then RefArrayFetch(dbOff+0x40, dbSeg, idx) and
 *   caches the far result at +0x51/+0x53. This is the proof that
 *   +0x41/+0x43 is a far pointer into the character DB and +0x40 a
 *   byte offset INTO the DB record. (map select_entry_0ad1.) */
void far SelectEntry(ACTORTOK tok, WORD idx)
{
    void far *fetched;

    tok->dbMirror[4] = idx;                                   /* +0x31 */
    fetched = RefArrayFetch(tok->dbOff + 0x40, tok->dbSeg, idx);
    tok->selSeg = FP_SEG(fetched);
    tok->selOff = FP_OFF(fetched);
}

/* SetWords @ 1058:0b27 (FUN_1058_0b27) — writes the far pair to
 *   +0x39/+0x3b and nothing else (the census's correction of the old
 *   "set expression" guess stands; map set_words_0b27). */
void far SetWords(ACTORTOK tok, WORD w1, WORD w2)
{
    tok->w39 = w1;
    tok->w3b = w2;
}

/* HiddenFlag @ 1058:0b95 (FUN_1058_0b95) — reads the +0x3e byte. (the
 *   census's "get visible flag" guess is doubtful: +0x3e is the same
 *   field SetHidden writes; map hidden_flag_0b95.) */
BYTE far HiddenFlagGet(ACTORTOK tok)
{
    return tok->hidden;
}

/* EntryBounded @ 1058:0bb1 (FUN_1058_0bb1) — bounds-checked indexed
 *   DB-list getter: 0 unless 0 <= idx < *(DWORD far *)(dbOff + 0x44);
 *   else RefArrayFetch(dbOff+0x40, dbSeg, idx). The element count lives
 *   at DB_record+0x44 — further confirmation of the DB-record layout.
 *   (the census's correction of the old "set visible flag" label
 *   stands; map entry_bounded_0bb1.) */
WORD far EntryBoundedGet(ACTORTOK tok, int idx)
{
    void far *fetched;

    if (idx < 0)
        return 0;
    if (*(DWORD far *)MK_FP(tok->dbSeg, tok->dbOff + 0x44) < (DWORD)idx)
        return 0;
    fetched = RefArrayFetch(tok->dbOff + 0x40, tok->dbSeg, idx);
    return FP_OFF(fetched);
}

/* StopSound @ 1058:1148 (FUN_1058_1148) — forwards the token's +0x15 id
 *   to the stage object (FUN_1028_0e3e via DAT_11c0_4f48/4f4a). (the
 *   census's "invalidate display" and the map's token_drop/stop_sound
 *   were call-site readings; the stage-forward shape is the body.) */
void far StopSound(ACTORTOK tok)
{
    StageStopSound(tok->id);
}

/* RosterPtrAlt @ 1058:1176 (FUN_1058_1176) — byte-identical twin of
 *   RosterPtrGet: DB_offset + 0x40 (the census's correction of the old
 *   "+64 pixels" annotation stands; map roster_ptr_1176). */
LONG far RosterPtrGetAlt(ACTORTOK tok)
{
    return (LONG)(tok->dbOff) + 0x40;
}

/* GetField37 @ 1058:11df (FUN_1058_11df) — reads +0x37 (speech-bubble
 *   placement per the census role; map get_field37_11df). */
WORD far GetField37(ACTORTOK tok)
{
    return tok->mouthPos;
}

/* GetField35 @ 1058:11fb (FUN_1058_11fb) — reads +0x35 (gaze per the
 *   census role; map get_field35_11fb). */
WORD far GetField35(ACTORTOK tok)
{
    return tok->eyePos;
}

/* SetField37 @ 1058:1217 (FUN_1058_1217) — writes +0x37. (map
 *   set_field37_1217.) */
void far SetField37(ACTORTOK tok, WORD v)
{
    tok->mouthPos = v;
}

/* SetHidden @ 1058:1236 (FUN_1058_1236) — writes the +0x3e byte; when
 *   cleared, resets the mouth/eye words to OFFSTAGE (0xfc19 = -999,
 *   the offstage sentinel). (the census's "set talking state" label
 *   was wrong — the map's set_hidden_1236 and the sentinel value win.) */
void far SetHidden(ACTORTOK tok, BYTE flag)
{
    tok->hidden = flag;
    if (tok->hidden == 0) {
        tok->w3b = OFFSTAGE;
        tok->w39 = OFFSTAGE;
    }
}

/* PlaySound @ 1058:0641 (FUN_1058_0641) — plays the id through the
 *   stage object (FUN_1028_06c4(h48, h4a, id, 1); seg1058.rs:529). (the
 *   census's "get sprite ID" label was wrong — the body wins; map
 *   play_sound_0641.) */
void far PlaySound(WORD id)
{
    StagePlaySound(id);
}

/* SoundQuery @ 1058:066b (FUN_1058_066b) — queries the stage object
 *   (FUN_1028_0602). (the census's "set sprite ID" label was wrong;
 *   map sound_query_066b.) */
WORD far SoundQuery(void)
{
    return StageQuerySound();
}

/* ---- the toggle/enable record family (api slots +0x360/+0x368/+0x36c) */

typedef struct {
    WORD vtOff;      /* +0x00 method-table pair (ctor stores
                        0x1c0b/0x1058; segment rides a BASE reloc) */
    WORD vtSeg;      /* +0x02 */
    LONG id;         /* +0x04/+0x06 the api record id (dx:ax) */
    BYTE modeA;      /* +0x08 */
    BYTE modeB;      /* +0x09 */
} ToggleRecord;      /* 10 bytes (ToggleCtor's allocation) */
typedef ToggleRecord far *TOGGLEREC;

/* forward declarations (ToggleApply/ToggleApplyB dispatch to these) */
void far ToggleDrop(TOGGLEREC rec);
void far ToggleRaise(TOGGLEREC rec);
void far FlagBSet(TOGGLEREC rec);
void far FlagBClear(TOGGLEREC rec);

/* ToggleCtor @ 1058:1986 (FUN_1058_1986) — 10-byte record ctor: base
 *   init, method-table pair, both mode bytes 0, then api +0x360 CREATE
 *   (dx:ax id cached at +0x04) followed by the +0x368/+0x36c drives
 *   with the mode bytes. (the census's "render to scene" label was
 *   wrong — it draws nothing; map toggle_ctor_1986.) Body 1:1 from
 *   main16_raw.c:11536-11583. */
TOGGLEREC far ToggleCtor(TOGGLEREC rec, WORD p2, WORD p3, WORD p4,
                         WORD p5, WORD p6, WORD p7)
{
    if (rec == NULL) {
        rec = (TOGGLEREC)FarAlloc(10);
        if (rec == NULL)
            goto done;                        /* LAB_1058_1a48 */
    }
    BaseInit(rec);
    rec->vtOff = 0x1c0b;                      /* stored words; segment via BASE reloc */
    rec->vtSeg = 0x1058;
    rec->modeA = 0;
    rec->modeB = 0;
    rec->id = ApiRecordCreate(p2, p3, p4, p5, p6, p7);
    ApiRecordDrive(LOWORD(rec->id), HIWORD(rec->id), rec->modeB);  /* +0x368 */
    ApiRecordMode(LOWORD(rec->id), HIWORD(rec->id), rec->modeA);   /* +0x36c */
done:
    gLiveObjects += 1;
    return rec;
}

/* ToggleApply @ 1058:1a58 (FUN_1058_1a58) — dispatcher: flag clear ->
 *   ToggleDrop, else ToggleRaise. (map toggle_apply_1a58.) */
void far ToggleApply(TOGGLEREC rec, BYTE on)
{
    if (on == 0)
        ToggleDrop(rec);
    else
        ToggleRaise(rec);
}

/* ToggleApplyB @ 1058:1a8e (FUN_1058_1a8e) — the B-byte dispatcher:
 *   flag clear -> FlagBClear, else FlagBSet. (map toggle_apply_b_1a8e.) */
void far ToggleApplyB(TOGGLEREC rec, BYTE on)
{
    if (on == 0)
        FlagBClear(rec);
    else
        FlagBSet(rec);
}

/* ToggleRaise @ 1058:1ac4 (FUN_1058_1ac4) — latch modeA on and drive
 *   both api slots (+0x36c with modeA, +0x368 with modeB).
 *   (map toggle_raise_1ac4.) */
void far ToggleRaise(TOGGLEREC rec)
{
    if (rec->modeA == 0) {
        rec->modeA = 1;
        ApiRecordMode(LOWORD(rec->id), HIWORD(rec->id), rec->modeA);
        ApiRecordDrive(LOWORD(rec->id), HIWORD(rec->id), rec->modeB);
    }
}

/* ToggleDrop @ 1058:1b29 (FUN_1058_1b29) — clear modeA and drive
 *   +0x36c. (map toggle_drop_1b29.) */
void far ToggleDrop(TOGGLEREC rec)
{
    if (rec->modeA != 0) {
        rec->modeA = 0;
        ApiRecordMode(LOWORD(rec->id), HIWORD(rec->id), rec->modeA);
    }
}

/* FlagBSet @ 1058:1b6f (FUN_1058_1b6f) — if raised and B clear, drive
 *   +0x368 with 1; set modeB. (map flag_b_set_1b6f.) */
void far FlagBSet(TOGGLEREC rec)
{
    if (rec->modeA != 0 && rec->modeB == 0)
        ApiRecordDrive(LOWORD(rec->id), HIWORD(rec->id), 1);
    rec->modeB = 1;
}

/* FlagBClear @ 1058:1bb9 (FUN_1058_1bb9) — if raised and B set, drive
 *   +0x368 with 0; clear modeB. (map flag_b_clear_1bb9.) */
void far FlagBClear(TOGGLEREC rec)
{
    if (rec->modeA != 0 && rec->modeB != 0)
        ApiRecordDrive(LOWORD(rec->id), HIWORD(rec->id), 0);
    rec->modeB = 0;
}

/* ---- the editor popup pair (w60-popup §2.2) ---------------------------- */

/* PopupShow @ 1058:1c58 (FUN_1058_1c58) — editor record SHOW: allocate
 *   0xf when null, PopupBaseInit (FUN_10a8_0a1c), store the error/help
 *   words, api +0x04 SHOW (callee view (1, p4, p5) -> dx:ax; the
 *   decomp's leading 0x1000 word is the patched push-1 reloc garble per
 *   popup.rs), api +0x60 ATTACH (popup, this), id = 1, enabled = 1.
 *   Ported 1:1 in popup.rs::popup_show_1c58 (the POPUP-LAW view) and
 *   seg1058.rs::popup_ctor_1c58 (the element-record view; same stored
 *   words). Body 1:1 from main16_raw.c:11725-11764. */
POPUPREC far PopupShow(POPUPREC rec, WORD p2, WORD p3, WORD p4, WORD p5)
{
    if (rec == NULL) {
        rec = (POPUPREC)FarAlloc(POPUP_SIZE);
        if (rec == NULL)
            goto done;                        /* LAB_1058_1cf1 */
    }
    PopupBaseInit(rec, p2, p3);
    rec->errWord  = POPUP_ERROR_WORD;
    rec->helpWord = 0;
    *(long far *)&rec->popupOff = ApiShowPopup(1, p4, p5);
    ApiAttachPopup(rec->popupOff, rec->popupSeg, rec);
    rec->id      = POPUP_ID;
    rec->enabled = 1;
done:
    gLiveObjects += 1;
    return rec;
}

/* PopupDtor @ 1058:1d01 (FUN_1058_1d01) — editor record DISPOSE:
 *   decrement the live-object counter FIRST, re-store the error/help
 *   words, api +0x08 DISPOSE (one far arg), PopupBaseFini(this, 0)
 *   (FUN_10a8_0a80), free when mode&1. Ported 1:1 as
 *   popup.rs::popup_dispose_1d01 and seg1058.rs::popup_dtor_1d01.
 *   (the census's "get bounding rect" label was wrong.) Body 1:1 from
 *   main16_raw.c:11766-11801. */
void far PopupDtor(POPUPREC rec, WORD mode)
{
    gLiveObjects -= 1;
    if (rec != NULL) {
        rec->errWord  = POPUP_ERROR_WORD;
        rec->helpWord = 0;
        ApiDisposePopup(rec->popupOff, rec->popupSeg);
        PopupBaseFini(rec, 0);
        if (mode & 1)
            FarFree(rec);
    }
}

/* CursorSave @ 1058:1e34 (FUN_1058_1e34) — once-only (the +0x0e flag
 *   guards): api +0x70 hide, api +0x78 fetch (word cached at +0x0c),
 *   api +0x34 SetImage, set the flag — all over the record's +0x08/+0x0a
 *   far. (the census's "hit test" label was wrong — the map's
 *   cursor_save wins.) Body 1:1 from main16_raw.c:11803-11833. */
void far CursorSave(POPUPREC rec)
{
    if (rec->enabled == 0) {
        ApiCursorHide(rec->popupOff, rec->popupSeg);
        rec->id = ApiCursorGet(rec->popupOff, rec->popupSeg);
        ApiSetImage(rec->popupOff, rec->popupSeg, 1);
        rec->enabled = 1;
    }
}

/* CursorRestore @ 1058:1ea6 (FUN_1058_1ea6) — the mirror arm of
 *   CursorSave. (the census's "serialize to stream" label was wrong —
 *   the map's cursor_restore wins.) [UNVERIFIED — census only] */
void far CursorRestore(POPUPREC rec)
{
    (void)rec;                                /* body not decoded this wave */
}

/* ---- segment 10b8: ActorBase / RefArrayBase (11 functions) ------------- */

/* ActorBaseCtor @ 10b8:0575 (FUN_10b8_0575) — base-class ctor
 *   (~50 lines, census role). [UNVERIFIED — census only]
 * ActorBaseDtor @ 10b8:0727 (FUN_10b8_0727) — base-class dtor.
 *   [UNVERIFIED — census only]
 * ActorBaseGetVtable @ 10b8:07a5 (FUN_10b8_07a5) — vtable getter.
 *   [UNVERIFIED — census only]
 * ActorBaseSetVtable @ 10b8:0ad0 (FUN_10b8_0ad0) — vtable setter.
 *   [UNVERIFIED — census only]
 * ActorBaseAddRef @ 10b8:0c20 (FUN_10b8_0c20) — addref.
 *   [UNVERIFIED — census only]
 * ActorBaseRelease @ 10b8:0c62 (FUN_10b8_0c62) — release.
 *   [UNVERIFIED — census only]
 * ActorBaseGetRefcount @ 10b8:0cba (FUN_10b8_0cba) — refcount getter.
 *   [UNVERIFIED — census only]
 * ActorBaseInitFromResource @ 10b8:0d20 (FUN_10b8_0d20) — loads actor
 *   data from an .RF resource (~25 lines). [UNVERIFIED — census only]
 * ActorBaseDeepCopy @ 10b8:0d78 (FUN_10b8_0d78) — clones actor
 *   properties (~25 lines). [UNVERIFIED — census only]
 *
 * RefArrayBase indexed fetch — the DB-list law's engine side. w60-popup
 * §2.3: FUN_10b8_0ec1/FUN_10b8_0f0e are identical 6-line fetches
 * (main16_raw.c:16788/:16811); bounds fail -> FUN_10e0_1a6d "Bad index
 * for RefArrayBase". The exact 6 lines are not transcribed in this
 * wave's reads, so the stubs below carry only the contract. */

/* RefArrayItem @ 10b8:0ec1 (FUN_10b8_0ec1) — indexed far-list fetch:
 *   (listOffset, listSegment, index) -> far. Consumed by SelectEntry
 *   and EntryBoundedGet with the DB base + 0x40; the db.rs
 *   "FUN_10b8_0ec1 law" (hwh-assets) is the semantic model.
 *   [UNVERIFIED — census only] */
void far * far RefArrayFetch(WORD listOff, WORD listSeg, int idx)
{
    (void)listOff; (void)listSeg; (void)idx;
    return NULL;                              /* stub — see contract above */
}

/* RefArrayLoad @ 10b8:0f0e (FUN_10b8_0f0e) — the identical fetch
 *   (main16_raw.c:16811); consumed by FUN_1018_1427 with the list
 *   pointer returned by RosterPtrGetAlt. [UNVERIFIED — census only] */
void far * far RefArrayLoad(void far *list, int idx)
{
    (void)list; (void)idx;
    return NULL;                              /* stub — see contract above */
}

/* ---- segment 10c0: the editor list-control base (9 functions) ---------- */
/* MAIN16-only (grep-proved absent from hh16_raw.c; w60-popup §2.3 "the
 * editor list control"). HH16's own segment 10c0 is a different binary's
 * popup list control. */

typedef struct {
    WORD vtOff;      /* +0x00 method-table pair */
    WORD vtSeg;      /* +0x02 */
    BYTE rest[0x18]; /* +0x04..+0x1b — the 0x1c-byte base object */
} MenuItemBase;
typedef MenuItemBase far *MENUBASE;

/* MenuItemBaseCtor @ 10c0:025c (FUN_10c0_025c) — menu-item base ctor
 *   (w60-popup §2.3 "025c/02d8 menu-item base ctors"; the census
 *   "CharacterPos: constructor" role kept). [UNVERIFIED — census only] */
MENUBASE far MenuItemBaseCtor(MENUBASE item)
{
    (void)item;
    return NULL;                              /* stub — census only */
}

/* MenuItemDtor @ 10c0:02d8 (FUN_10c0_02d8) — assembly-verified:
 *   decrements the live-object counter at DS:0x10 and conditionally
 *   frees via FarFree; no coordinate math (the census's correction of
 *   the old "get screen coordinates" label stands). Body per
 *   main16_raw.c:16867. */
void far MenuItemDtor(MENUBASE item, WORD mode)
{
    gLiveObjects -= 1;
    if (mode & 1)
        FarFree(item);
}

/* MenuItemCtor @ 10c0:0331 (FUN_10c0_0331) — assembly-verified: 0x1c-
 *   byte ctor, FarAlloc(0x1c) + vtable stores (the census's correction
 *   of the old "set screen coordinates" label stands). The vtable fixup
 *   words are not transcribed this wave. Body per main16_raw.c:16895. */
MENUBASE far MenuItemCtor(MENUBASE item)
{
    if (item == NULL) {
        item = (MENUBASE)FarAlloc(0x1c);
        if (item == NULL)
            return NULL;
    }
    /* +0x00/+0x02 vtable fixup pair (words not transcribed) */
    gLiveObjects += 1;
    return item;
}

/* ResProxyLoad @ 10c0:0667 (FUN_10c0_0667) — ResProxy::load registry
 *   dispatch: 12-fourcc compare chain @10c0:0b5c (VOX snd MOOD ROLE
 *   SCNE POSE sndF ACTN EXPR ACTR AMBT HBBY) + 13-word handler table
 *   @0b8c with 0xffff sentinel; per-type proxy alloc sizes; no-match ->
 *   "Bad proxy type" (ledger row 228, wave-24 capstone; the census's
 *   "interpolate position" label was wrong — the law wins).
 *   [UNVERIFIED — the handlers are ASM-only] */
void far ResProxyLoad(void far *proxy)
{
    (void)proxy;                              /* stub — ASM-only handlers */
}

/* BufInit @ 10c0:0c55 (FUN_10c0_0c55) — (map buf_init_10c0_0c55; the
 *   census's "get facing direction" was name-derived).
 *   [UNVERIFIED — census only]
 * ObjLoad @ 10c0:0dd0 (FUN_10c0_0dd0) — (map obj_load_10c0_0dd0; the
 *   census's "set facing direction" was name-derived).
 *   [UNVERIFIED — census only]
 * BufSave @ 10c0:0e7f (FUN_10c0_0e7f) — (map buf_save_10c0_0e7f_2/_3;
 *   the census's "get movement bounds" was name-derived).
 *   [UNVERIFIED — census only]
 * ProxyLoad @ 10c0:0ff3 (FUN_10c0_0ff3) — (map proxy_load_10c0_0ff3;
 *   the census's "update position" was name-derived).
 *   [UNVERIFIED — census only]
 * ResRelease @ 10c0:136d (FUN_10c0_136d) — (map res_release_10c0_136d;
 *   the census's "snap to grid" was name-derived).
 *   [UNVERIFIED — census only] */

/* ---- segment 10d0: the pose/verb menu family (17 functions) ------------ */
/* THE LAW: recomp/target/w60-popup/FINDINGS.md §2.1/§3 (assembly
 * verified), cross-read body-by-body against main16_raw.c:17380-18030.
 * The census's "create/destroy character", "get sprite frame", "render
 * all actors" labels were name-derived guesses — retired. */

/* Menu-entry node — 0x4a bytes (seg10d0.rs "the two object classes"). */
typedef struct {
    WORD tag;        /* +0x00 = MENU_ENTRY_TAG (0xddc) */
    WORD methodOff;  /* +0x02 stored METHODS_RAW; fixup -> 10d0:0x0dd4 */
    BYTE _04[0x14];  /* +0x04..+0x17 base-ctor business */
    WORD tag2;       /* +0x18 = MENU_ENTRY_TAG2 (0xe38) */
    WORD methodOff2; /* +0x1a stored METHODS_RAW; same fixup */
    BYTE _1c[0x28];  /* +0x1c..+0x43 */
    WORD thingOff;   /* +0x44 the thing far pointer (EntryBaseCtor stores it) */
    WORD thingSeg;   /* +0x46 */
    WORD w48;        /* +0x48 the extra word */
} MenuEntryNode;     /* MENU_ENTRY_SIZE = 0x4a */
typedef MenuEntryNode far *ENTRYNODE;

/* Pose-list node — 0x2b bytes; the popup machinery's container. */
typedef struct {
    WORD tag;        /* +0x00 = POSE_TAG (0x1e37) */
    WORD methodOff;  /* +0x02 stored METHODS_RAW; fixup -> 10d0:0x1e2f */
    BYTE mode;       /* +0x04 the show/hide latch byte */
    WORD dataOff;    /* +0x05 interior RefArrayBase header, far data */
    WORD dataSeg;    /* +0x07 */
    LONG count;      /* +0x09 interior RefArrayBase count */
    WORD popupId;    /* +0x15 committed engine-popup id far, offset */
    WORD popupSeg;   /* +0x17 (0:0 = none) */
    WORD labels[4];  /* +0x19..+0x1f the four-word label block */
    WORD selection;  /* +0x21 selection word */
    WORD cbOff;      /* +0x23 callback far, offset */
    WORD cbSeg;      /* +0x25 */
    WORD argOff;     /* +0x27 argument far, offset */
    WORD argSeg;     /* +0x29 */
} PoseNode;          /* POSE_NODE_SIZE = 0x2b */
typedef PoseNode far *POSENODE;

/* interior RefArrayBase primitives (seg 1020/10d8 family; w60 §2.3) */
extern void far ListCtor(void far *list);              /* FUN_10d8_02e2 */
extern void far ListDtor(void far *list, WORD mode);   /* FUN_10d8_0039 */

/* forward declarations (PoseCtor/PoseDtor/FindSelect dispatch to these) */
void far PoseReset(POSENODE node);
void far MenuCreateDrain(POSENODE node);
int  far MenuFind(POSENODE node, char far *name);
int  far MenuOpen(POSENODE node, int idx);

/* MenuEntryCtor @ 10d0:06d8 (FUN_10d0_06d8) — menu-entry node ctor
 *   (0x4a, tags 0xddc/0xe38): FarAlloc when null, EntryBaseCtor
 *   (FUN_1040_09ac — stores the thing far at +0x44), then the tag/
 *   method-table words and the +0x48 extra word. (the census's "create
 *   character" label was wrong; the w60 §2.1 law names it.) Body 1:1
 *   from main16_raw.c:17380-17412. */
ENTRYNODE far MenuEntryCtor(ENTRYNODE node, WORD thingOff, WORD thingSeg,
                            WORD extra)
{
    if (node == NULL) {
        node = (ENTRYNODE)FarAlloc(MENU_ENTRY_SIZE);
        if (node == NULL)
            goto done;                        /* LAB_10d0_074a */
    }
    EntryBaseCtor(node, FP_SEG(node), thingOff, thingSeg, 4,
                  (LONG)ColorIndex());
    node->tag        = MENU_ENTRY_TAG;
    node->methodOff  = METHODS_RAW;
    node->tag2       = MENU_ENTRY_TAG2;
    node->methodOff2 = METHODS_RAW;
    node->w48        = extra;
done:
    gLiveObjects += 1;
    return node;
}

/* MenuEntryFromItem @ 10d0:075a (FUN_10d0_075a) — menu-entry node from
 *   an existing item: the thing far comes from item+0x44/+0x46 and
 *   +0x48 from item+0x48. Body 1:1 from main16_raw.c:17413-17449. */
ENTRYNODE far MenuEntryFromItem(ENTRYNODE node, ENTRYNODE item)
{
    if (node == NULL) {
        node = (ENTRYNODE)FarAlloc(MENU_ENTRY_SIZE);
        if (node == NULL)
            goto done;                        /* LAB_10d0_07d5 */
    }
    EntryBaseCtor(node, FP_SEG(node), item->thingOff, item->thingSeg, 4,
                  (LONG)ColorIndex());
    node->tag        = MENU_ENTRY_TAG;
    node->methodOff  = METHODS_RAW;
    node->tag2       = MENU_ENTRY_TAG2;
    node->methodOff2 = METHODS_RAW;
    node->w48        = item->w48;
done:
    gLiveObjects += 1;
    return node;
}

/* EntryMatches @ 10d0:0c6a (FUN_10d0_0c6a) — entry matches: fetch
 *   through the node's thing far and compare both the thing (as a
 *   dword) and the fetched word. (the census's "get character by name"
 *   label was wrong.) The 0bb1 call's index argument is frame-garbled
 *   in the decomp; the comparison shape is 1:1 from
 *   main16_raw.c:17450-17476. */
BOOL far EntryMatches(ENTRYNODE node, WORD w, LONG thing)
{
    WORD got;

    got = EntryBoundedGet((ACTORTOK)MK_FP(node->thingSeg, node->thingOff), w);
    if (*(long far *)&node->thingOff == thing && w == got)
        return TRUE;
    return FALSE;
}

/* ColorIndex @ 10d0:0cc2 (FUN_10d0_0cc2) — returns 2. (the census's
 *   "get character by index" label was wrong; map color_index_0cc2.) */
WORD far ColorIndex(void)
{
    return 2;
}

/* MenuId @ 10d0:12da (FUN_10d0_12da) — the menu id formula:
 *   (word@+8 / 100) * 1000 + (word@+0x1e) * 100 + 6. (the census's
 *   "load sprite resource" label was wrong; map menu_id_12da.) */
int far MenuId(ENTRYNODE node)
{
    return (*(int far *)((char far *)node + 8) / 100) * 1000 +
           (*(int far *)((char far *)node + 0x1e) * 100) + 6;
}

/* PoseCtor @ 10d0:1594 (FUN_10d0_1594) — pose-node ctor (0x2b, tag
 *   0x1e37/0x1e2f): FarAlloc when null, BaseInit, the tag/method words,
 *   ListCtor on the interior RefArrayBase at +5, PoseReset. (the
 *   census's "get sprite frame count" label was wrong; map
 *   pose_ctor_1594.) Body 1:1 from main16_raw.c:17507-17534. */
POSENODE far PoseCtor(POSENODE node)
{
    if (node == NULL) {
        node = (POSENODE)FarAlloc(POSE_NODE_SIZE);
        if (node == NULL)
            goto done;                        /* LAB_10d0_15fc */
    }
    BaseInit(node);
    node->tag       = POSE_TAG;
    node->methodOff = METHODS_RAW;
    ListCtor((char far *)node + 5);
    PoseReset(node);
done:
    gLiveObjects += 1;
    return node;
}

/* PoseReset @ 10d0:1698 (FUN_10d0_1698) — clears the node for reuse:
 *   popup id 0:0, latch = 1, selection 0, callback/arg pairs 0, labels
 *   0. (the census's "get sprite frame" label was wrong; map
 *   pose_reset_1698.) Body 1:1 from main16_raw.c:17536-17561. */
void far PoseReset(POSENODE node)
{
    *(long far *)&node->popupId = 0l;
    node->mode = 1;
    node->selection = 0;
    *(long far *)&node->cbOff  = 0l;
    *(long far *)&node->argOff = 0l;
    node->labels[0] = 0;
    node->labels[1] = 0;
    node->labels[2] = 0;
    node->labels[3] = 0;
}

/* PoseDtor @ 10d0:1706 (FUN_10d0_1706) — pose-node dtor (the 10d0:0x1e2f
 *   method-table dtor slot): MenuCreateDrain, then DISPOSE the committed
 *   engine-popup id when set (+0x234), ListDtor on the interior list,
 *   ListFinalize (FUN_10e0_191a), free when mode&1. (the census's "set
 *   animation sequence" label was wrong; map/law pose_dtor_1706.) Body
 *   1:1 from main16_raw.c:17563-17597. */
void far PoseDtor(POSENODE node, WORD mode)
{
    gLiveObjects -= 1;
    if (node != NULL) {
        node->tag       = POSE_TAG;
        node->methodOff = METHODS_RAW;
        MenuCreateDrain(node);
        if (*(long far *)&node->popupId != 0)
            ApiPopupDispose(node->popupId, node->popupSeg);
        ListDtor((char far *)node + 5, 2);
        ListFinalize(node, 0);
        if (mode & 1)
            FarFree(node);
    }
}

/* MenuAppend @ 10d0:18b2 (FUN_10d0_18b2) — menu append: alloc 0x10
 *   (FarAlloc), init via EntryInit10 (FUN_1108_0fa8) and the counter −4
 *   tally when the alloc lands, then RefArrayAppend(node+5, fresh) —
 *   labels ride as far pointers into the source roster (ledger row 230,
 *   wave-61 1:1; the census's "get pose list" label was wrong). Body
 *   1:1 from main16_raw.c:17599-17625. */
void far MenuAppend(POSENODE node, void far *entry)
{
    void far *fresh;

    fresh = FarAlloc(0x10);
    if (fresh != NULL) {
        EntryInit10(fresh, entry);
        gLiveObjects -= 4;
    }
    RefArrayAppend((char far *)node + 5, fresh);
}

/* MenuCreateDrain @ 10d0:1968 (FUN_10d0_1968) — menu create/drain:
 *   while the interior count (+9) is non-zero, RefArrayRemoveAt(list, 0)
 *   and — when something came back — TallyFree (FUN_11b0_030b) and the
 *   entry's own dtor through its vtable slot [0]; finally zero the
 *   selection +0x21 (ledger row 231, wave-61 1:1: the drain loop
 *   re-reads +9 per pass). (the census's "get expression list" label
 *   was wrong.) Body 1:1 from main16_raw.c:17627-17715. */
void far MenuCreateDrain(POSENODE node)
{
    void far *list = (char far *)node + 5;
    void far *entry;
    void far *vtbl;

    while (*(long far *)((char far *)node + 9) != 0) {
        entry = RefArrayRemoveAt(list, 0);
        if (entry != NULL) {
            TallyFree(entry);
            vtbl = *(void far * far *)entry;  /* the entry's vtable */
            ((void (far *)(void))vtbl)();     /* slot [0] = the dtor */
        }
    }
    node->selection = 0;
}

/* SetLabels @ 10d0:1a18 (FUN_10d0_1a18) — set label block +0x19..+0x1f
 *   from the four far words. (map set_labels_1a18.) Body 1:1 from
 *   main16_raw.c:17717-17741. */
void far SetLabels(POSENODE node, WORD far *labels)
{
    node->labels[0] = labels[0];
    node->labels[1] = labels[1];
    node->labels[2] = labels[2];
    node->labels[3] = labels[3];
}

/* MenuMode @ 10d0:1a68 (FUN_10d0_1a68) — THE LATCH: writes the mode
 *   byte +4 and, on the arms, SHOW (+0x238) / HIDE (+0x23c) with the
 *   cached id — the only two show/hide slots the whole editor family
 *   uses (w60-popup §3.4; the census had no entry; map menu_mode_1a68).
 *   Body 1:1 from main16_raw.c:17743-17773. */
void far MenuMode(POSENODE node, BYTE mode)
{
    if (*(long far *)&node->popupId != 0) {
        if (mode == 0 || node->mode != 0) {
            if (node->mode != 0 && mode == 0)
                ApiPopupHide(node->popupId, node->popupSeg);
        } else {
            ApiPopupShow(node->popupId, node->popupSeg);
        }
    }
    node->mode = mode;
}

/* PopupCommit @ 10d0:1ae2 (FUN_10d0_1ae2) — THE COMMIT, the seven steps
 *   of the FINDINGS POPUP TEMPLATE LAW (w60-popup §3.3; ported 1:1 as
 *   seg1058::popup_commit_1ae2; the census's "complex sprite lookup"
 *   label was wrong):
 *     1. gate: label words +0x1d/+0x1f both non-zero, else return.
 *     2. old id != 0:0 -> +0x234 DISPOSE.
 *     3. +0x230 CREATE, 22-byte packet: style dword 4, rec, template
 *        10d0:0x1338, DGROUP help 0x1fb4 (empty string), items =
 *        rec+0x19; dx:ax id cached at +0x15/+0x17.
 *     4. id == 0:0 -> ReportError("Can't get popup from engine in
 *        PopupMenu::set") and return (the string's third site,
 *        main16_raw.c:17862; the decomp's phantom 0x1000 word there is
 *        the patched push 0xffff reloc pair per popup.rs).
 *     5. mode byte +4 == 0 -> +0x23c HIDE (menus start hidden).
 *     6. per entry i < count(+9): fetch, +0x244 ADD ITEM with the
 *        entry's {+8 pose id, +0xa word}.
 *     7. +0x250 COUNT COMMIT (selection+1, u16 wrap).
 *   Body 1:1 from main16_raw.c:17775-17930. */
void far PopupCommit(POSENODE node)
{
    WORD i;
    void far *e;

    if (node->labels[2] == 0 || node->labels[3] == 0)
        return;                                            /* 1 */
    if (*(long far *)&node->popupId != 0)                  /* 2 */
        ApiPopupDispose(node->popupId, node->popupSeg);
    *(long far *)&node->popupId = ApiPopupCreate(          /* 3 */
        MK_FP(FP_SEG(node), FP_OFF(node) + 0x19), 0,
        (char far *)MK_FP(DGROUP_SEG, 0x1fb4),             /* empty help string */
        (char far *)MK_FP(SEG10D0, 0x1338),                /* create template */
        node, 4l);
    if (*(long far *)&node->popupId == 0) {                /* 4 */
        ReportError("Can't get popup from engine in PopupMenu::set");
        return;
    }
    if (node->mode == 0)                                   /* 5 */
        ApiPopupHide(node->popupId, node->popupSeg);
    for (i = 0; node->count > (LONG)i; i++) {              /* 6 */
        e = RefArrayFetch(FP_OFF((char far *)node + 5),
                          FP_SEG((char far *)node + 5), (int)i);
        ApiPopupAddItem(node->popupId, node->popupSeg,
                        *(WORD far *)((char far *)e + 8),
                        *(WORD far *)((char far *)e + 0xa));
    }
    ApiPopupCountCommit(node->popupId, node->popupSeg,     /* 7 */
                        (WORD)(node->selection + 1));
}

/* MenuOpen @ 10d0:1c36 (FUN_10d0_1c36) — select/open: bounds
 *   idx < count(+9); store +0x21; if committed, +0x250 with idx+1 (the
 *   engine side is HH16 10c0:082f: bounds + store + LB_DELETESTRING).
 *   (the census's "get actor at point" label was wrong; map
 *   menu_open_1c36.) The out-of-range return is the asm's AH<<8
 *   garbage-in-register path, kept verbatim. Body 1:1 from
 *   main16_raw.c:17931-17961. */
int far MenuOpen(POSENODE node, int idx)
{
    if ((DWORD)node->count <= (DWORD)idx)
        return (int)((WORD)((BYTE)(idx >> 8)) << 8);
    node->selection = (WORD)idx;
    if (*(long far *)&node->popupId != 0)
        ApiPopupCountCommit(node->popupId, node->popupSeg,
                            (WORD)(node->selection + 1));
    return 1;
}

/* FindSelect @ 10d0:1c99 (FUN_10d0_1c99) — find-by-string + select;
 *   miss returns 0xff00. (map find_select_1c99.) Body 1:1 from
 *   main16_raw.c:17963-17983. */
WORD far FindSelect(POSENODE node, char far *name)
{
    int idx = MenuFind(node, name);

    if (idx == -1)
        return 0xff00;
    return (WORD)MenuOpen(node, idx);
}

/* MenuFind @ 10d0:1ce0 (FUN_10d0_1ce0) — find-by-string: walk the
 *   interior list, Fstrcmp each entry's label, return the index or -1.
 *   (the census's "render all actors" label was wrong.) The fetch +
 *   compare shape is 1:1 (main16_raw.c:17985-18009); the compared field
 *   rides the garbled 0ec1/0ef4 argument window, rendered as
 *   EntryLabel(). */
int far MenuFind(POSENODE node, char far *name)
{
    register int i;
    void far *e;

    for (i = 0; ; i++) {
        if (node->count <= (LONG)(DWORD)i)
            return -1;
        e = RefArrayFetch(FP_OFF((char far *)node + 5),
                          FP_SEG((char far *)node + 5), i);
        if (Fstrcmp(EntryLabel(e), name) == 0)
            break;
    }
    return i;
}

/* SetCallbacks @ 10d0:1d7b (FUN_10d0_1d7b) — two-field setter: the
 *   callback/argument far pairs at +0x23/+0x27. (the census's "sort by
 *   z-order" label was wrong — no sorting; map set_callbacks_1d7b.)
 *   Body 1:1 from main16_raw.c:18011-18029. */
void far SetCallbacks(POSENODE node, LONG callback, LONG argument)
{
    *(long far *)&node->cbOff  = callback;
    *(long far *)&node->argOff = argument;
}

/* ---- segment 10d8: interior list support (3 functions) ----------------- */

/* ListDtor @ 10d8:0039 (FUN_10d8_0039) — interior-list dtor (map
 *   list_dtor_0039; w60-popup §2.3). Consumed by PoseDtor.
 *   [UNVERIFIED — census only]
 * ListCtor @ 10d8:02e2 (FUN_10d8_02e2) — interior-list ctor (map
 *   list_ctor_02e2; consumed by PoseCtor on +5; the census's "load
 *   sprite mask" label was wrong). [UNVERIFIED — census only]
 * CreateSpriteCache @ 10d8:0f96 (FUN_10d8_0f96) — census role
 *   ("create sprite cache", name-derived). [UNVERIFIED — census only] */
