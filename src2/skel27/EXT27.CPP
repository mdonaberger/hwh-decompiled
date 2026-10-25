/*
 * EXT27.CPP - seg-27 full-segment link scaffold: the extern-resolution
 * stub TU. Every public below is a cross-segment callee the drafted
 * seg-27 TUs reference but whose home segments are NOT in this gate
 * link (they land in later Phase D windows). Bodies are inert far
 * functions - the gate measures the band's drafted bytes, never calls
 * these. Compiled -zC_TEXT: merges into the ord-1 CRT band so the
 * stubs contribute ZERO ordinal or in-band bytes.
 *
 * Prototype text is copied VERBATIM from the drafts (each file's own
 * extern block) so BCC's C++ mangling produces exactly the EXTDEF
 * strings the modules reference - verified against the cached compile-
 * window OBJs (src2/skel27/s27_extdefs.py). Two publics are deliberate
 * mangled-name SHADOWS of intra-set functions whose drafts disagree on
 * signature (documented class; retires when the declarations unify):
 *   PoseReset       PSC1594 externs (void far*)  [$qnvt1]
 *                   vs PSR1698 defines (PoseNode far*) [$qn8PoseNode]
 *   MenuCreateDrain PSD1706 externs (void far*)  [$qnvt1]
 *                   vs MCD1968 defines (PoseNode far*) [$qn8PoseNode]
 *
 * Lib-pull closers (seg27-link-run-2026-10-21 §7 recipe): the six
 * CWL/CRTLDLL demands - F_CHKSTK@, ___InitExceptBlocks,
 * ___ExitExceptBlocks, @__RefDestructorCount$qv,
 * @__GetPolymorphicDTCfar$qnvui, @$bdele$qnv - are defined IN-SET so
 * TLINK never searches the libs: pulled lib segments always append
 * POST-band (the boot-4 _TEXTB/_TEXTC class), which is what pushed the
 * band off ord 27. Final split after the boot-1..4 builtin findings
 * (closer-compile-2026-10-21 §3): TWO live here as C++ definitions
 * (@$bdele$qnv - proven; @__GetPolymorphicDTCfar$qnvui - unsigned
 * return per the builtin) and FOUR are literal TASM publics in
 * EXT27A.ASM (@__RefDestructorCount$qv is a front-end builtin no C++
 * definition can redeclare; the bare 3-underscore EH pair is unreachable
 * through extern "C" - cdecl '_'-prefixing and C++-linkage builtin
 * collisions both refute it). Fresh-OBJ mangle law: (void far*) =
 * $qnv, pointer-type repeat = t1, unsigned int = ui; return types are
 * never mangled. ColorIndex resolves intra-set (MCI0CC2 defines it;
 * TLINK applies the 9a -> 90 0e e8 rewrite). The APIVTBL 0x4f0c
 * dispatch needs NO public: the drafts render it as ds-absolute near
 * casts, which carry no fixups.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* seg-1 band (RTL family) */
void far * far FarAlloc(WORD cb) { return (void far *)0L; }   /* 1000:402a */
void far FarFree(void far *node) { }                          /* FarFree   */
int  far Fstrcmp(char far *a, char far *b) { return 0; }      /* 1000:0ef4 */

/* seg-9 (EntryBase) + seg-12 (EntryBoundedGet 1058:0bb1) */
void far EntryBaseCtor(WORD nodeOff, WORD nodeSeg, WORD thingOff,
                       WORD thingSeg, WORD what, LONG colorIdx) { }
LONG far EntryBoundedGet(LONG thing, WORD idx) { return 0L; }

/* seg-34 family (EntryInit10 0xfa8, EntryQuery 0x1486,
 * EntryRelease 0xf3c, TextListInit 0xe42) */
void far EntryInit10(void far *fresh, void far *entry) { }
void far * far EntryQuery(void far *obj, void far *key)
    { return (void far *)0L; }
void far EntryRelease(void far *obj, WORD flag) { }
void far * far TextListInit(void far *buf, void far *src)
    { return (void far *)0L; }

/* list family (ListCtor/ListDtor 10d8, BaseInit 10e0:18d0,
 * ListFinalize) */
void far BaseInit(void far *node) { }
void far ListCtor(void far *list) { }
void far ListDtor(void far *list, WORD tag) { }
void far ListFinalize(void far *list, WORD extra) { }

/* ref-array family (Fetch 10b8:0ec1, FetchAt 10b8:0f0e, Append
 * 1020:095b, RemoveAt) */
void far * far RefArrayFetch(void far *list, LONG idx)
    { return (void far *)0L; }
void far * far RefArrayFetchAt(void far *list, LONG idx)
    { return (void far *)0L; }
void far * far RefArrayRemoveAt(void far *list, LONG idx)
    { return (void far *)0L; }
void far RefArrayAppend(WORD listOff, WORD listSeg,
                        WORD entryOff, WORD entrySeg) { }

/* misc app family */
WORD far TallyFree(WORD entryOff, WORD entrySeg, WORD extra) { return 0; }
void far ReportError(char far *msg) { }

/* mangled-name shadows (see header comment) */
void far PoseReset(void far *node) { }
void far MenuCreateDrain(void far *node) { }

/* MenuEntry - the EH-carrying app class. Declaration covers all four
 * EH TUs' views (MA18B2/MAA17C7/MEI1382-style ctor(void far*),
 * MEI1380's empty inline ctor still needs the out-of-line $qnv public
 * in its older cached shape, MCD1968's virtual-dtor view: defining the
 * dtor out-of-line HERE is also where BCC parks the class vtable, so
 * MCD's vtable reference resolves). */
class MenuEntry {
public:
    MenuEntry(void far *entry);
    MenuEntry();
    virtual ~MenuEntry();
    void far * far operator new(unsigned cb);
};
MenuEntry::MenuEntry(void far *) { }
MenuEntry::MenuEntry() { }
MenuEntry::~MenuEntry() { }
void far * far MenuEntry::operator new(unsigned) { return (void far *)0L; }

/* ---- the C++ lib-pull closers (see header). Bodies inert: the gate
 * measures the band's drafted bytes, never executes the stubs.
 * boot-4 finding (STAGED FIX, UNVERIFIED - boot budget spent): the EH
 * pair cannot be C++-defined at all - __InitExceptBlocks redeclares
 * fine as extern "C" but __ExitExceptBlocks hits "Only one of a set of
 * overloaded functions can be \"C\"" (BCC's front-end builtins own the
 * 2-underscore names with mixed linkage), and the cdecl '_'-prefix on
 * any extern "C" spelling breaks the 3-underscore band EXTDEFs anyway
 * (boot-3: 3-underscore source -> 4-underscore public). Both publics
 * are therefore literal TASM strings in EXT27A.ASM, same as
 * F_CHKSTK@/@__RefDestructorCount$qv (both proven in-set by boot 3's
 * LINK-OK). */
/* boot-2+3 finding: __RefDestructorCount is a BCC FRONT-END BUILTIN
 * (no header declares it; every return-type spelling redeclared with a
 * type mismatch). Its public now lives in EXT27A.ASM as a literal TASM
 * string - the mangle @__RefDestructorCount$qv is fixed by the band's
 * EXTDEF, return types are not mangled (EntryQuery precedent). */

/* mangles to @__GetPolymorphicDTCfar$qnvui (return types are not
 * mangled). boot-4 finding (STAGED FIX, UNVERIFIED): the front-end
 * builtin is `unsigned __GetPolymorphicDTCfar(void far*, unsigned)` -
 * the void* return redeclared with a type mismatch (boot-3's third
 * int param produced $qnvuii and missed the demand). */
unsigned far __GetPolymorphicDTCfar(void far *obj, unsigned slot)
    { return 0; }

/* mangles to @$bdele$qnv: the MenuEntry vtable's deleting-dtor path
 * parks global operator delete as a band demand (EXT27's own EXTDEF
 * until this definition) */
void far operator delete(void far *node) { }

/* 001-r1 boot-3 finding: the descriptor-preemption stubs' VIRTUAL
 * dtors complete -Vf vtables, and the completion demands the global
 * allocator pair - undefined, TLINK pulled CWL's operator new +
 * operator delete[] (the +29 KB _TEXT merge; the no-pull law).
 * Defined HERE the demands resolve in-set like operator delete. */
void far * far operator new(unsigned cb) { return (void far *)0L; }
void far operator delete[](void far *p) { }

/* ---- gap-draft stubs (gate-window 2026-10-21; gap-tickets §5.7
 * class-C list). Prototypes copied VERBATIM from the 12 gap drafts'
 * extern blocks so the C++ mangles match the drafts' EXTDEFs exactly
 * (machine-checked: s27_extdefs.py over work/GAP/OBJ + check_gap_exts).
 * Bodies inert far functions. ListAppendStr is TWO publics by design:
 * GA025C renders (void far*, void far*) and GD10A4 (void far*, LONG) —
 * both spell seg34:0x10a6 in the target; the overloads coexist until
 * the declarations unify (the PoseReset/MenuCreateDrain shadow class).
 * _PoseClassMethods[7] is NOT stubbed here: it has a legal in-band home
 * at a module boundary and PCM27.ASM provides it at the cutover
 * (duplicate-public law). ZUnitMethods[6] retired from here at the
 * cutover: ZUM27.ASM provides the real table IN-BAND (zum-ticket
 * 2026-10-21; the stub is the only provider). */

/* seg-34 ListAppendStr 0x10a6 + seg-7 pose family (PoseInit7 0x25c,
 * PoseCleanup7 0x303, PoseField7 0x4db, PoseMode7 0x584) — GA025C */
void far ListAppendStr(void far *list, void far *str) { }
LONG far PoseInit7(void far *node, WORD kind, WORD a, WORD b, WORD c)
    { return 0L; }
void far PoseCleanup7(void far *node, WORD flag) { }
void far PoseField7(void far *node, WORD idx, void far *field) { }
void far PoseMode7(void far *node, WORD mode, WORD val) { }

/* seg-9 MenuAssign9, seg-1 FormatLabel 0x2bdf, error boxes — GA04C4 */
void far MenuAssign9(void far *node, void far *r) { }
WORD far FormatLabel(void far *buf, void far *str, WORD a, WORD b,
                     WORD c) { return 0; }
void far ErrBox1(void far *buf, ...) { }
void far ErrBox2(void far *a, void far *b) { }

/* seg-9 MenuCleanup9 — GB07E5; seg-45:0x9a8 + seg-44:0x2b79 popup
 * dispatches — GB0BE1/GB0C18 */
void far MenuCleanup9(void far *node, WORD flag) { }
void far PopupRemove45(void far *vtbl, LONG thing, WORD w48) { }
void far PopupHideThing44(void far *vtbl, LONG thing) { }

/* seg-1 LookupFmt 0x2c65, seg-12:0x0641 ThingFetch12, MenuInit9,
 * error boxes — GC0CDA */
void far MenuInit9(void far *node, WORD a, LONG b) { }
WORD far LookupFmt(void far *str, LONG key, WORD far *outA,
                   WORD far *outB, void far *field) { return 0; }
void far ErrBox54(void far *buf, void far *a) { }
LONG far ThingFetch12(WORD arg) { return 0L; }

/* seg-7 7b pose-rec family (PoseInit7b 0xca8, PoseCleanup7b 0xd36,
 * PoseSet7 0xdcf, PoseGet7 0xe5e, PosePair7 0xf37, PoseDone7 0xda3),
 * seg-29:0x1963 Warn29, seg-24:0x727/0x7a5 dispatchers, the second
 * ListAppendStr render — GD10A4 */
LONG far PoseInit7b(void far *node) { return 0L; }
void far PoseCleanup7b(void far *node, WORD flag) { }
void far PoseSet7(void far *node, WORD w, LONG v, WORD z) { }
WORD far PoseGet7(void far *node) { return 0; }
LONG far PosePair7(void far *node) { return 0L; }
void far ListAppendStr(void far *list, LONG v) { }
void far Warn29(void far *str) { }
void far PoseDone7(void far *node) { }
WORD far RefArrayCall727(void far *vtbl, WORD slot, LONG item)
    { return 0; }
                             /* item is a LONG value in MEI1380A's
                              * deref-call render (the target pushes
                              * es:[bx+2]/es:[bx] word pair); the stub
                              * follows the caller's mangled name */
void far RefArrayDrop7(void far *vtbl, WORD w, WORD a, WORD b) { }

/* seg-28:0x02e2 ListOpen28 + MenuAppendAll — GE160C */
void far ListOpen28(void far *field) { }
void far MenuAppendAll(void far *node, WORD a, WORD b) { }

/* ---- the cutover data public (cutover-prep 2026-10-21; RETIRED
 * zum-ticket 2026-10-21) ---- ZUnitMethods[6] used to be zero-fill
 * defined HERE (the ord-1 stub TU) because no legal in-band position
 * existed. The MEI1380 split + ZUM27.ASM now provide the real table
 * IN-BAND at [0x131f,0x1338) — the duplicate-public law retires this
 * definition; the stub is the only provider. _PoseClassMethods is NOT
 * here either: it has a legal in-band home at a module boundary and
 * PCM27.ASM provides it (same law). */

/* ---- the ords-26/28 landing stubs (band-absorb 2026-10-21 §4.1/§5.1;
 * 001-r1). The EC1354/FD07BA -Vf renders demand 17 cross-segment
 * callees whose home segments (ords 21/25/31/34/54/55) are NOT in
 * this link. Prototypes copied VERBATIM from the two drafts' extern
 * blocks so the C++ mangles match the demands exactly (fresh-OBJ
 * law: (void far*) = $qnv, pointer repeat = t1, unsigned short = us,
 * UNSIGNED long = ul - both drafts' LONG is `unsigned long`, so the
 * ul-carrying spellings write it out longhand; the stub TU's own
 * LONG is the signed `long` and must NOT shadow them). Bodies inert
 * far functions: the gate measures the landings' drafted bytes,
 * never calls these. */

/* EC1354 (ord 26, gid 0x10c8) - the cast family: seg34
 * adopt/purge/dtor cells + seg21 (FUN_10a0_1884/18fa/1962). fn18's
 * count getter (SIGNED int: the GA04C4 ColorIndex cwde law) is NOT
 * stubbed here any more: the @CastCount$qv stub RETIRED at the ord-26
 * wiring (ticket 002, org 20261022-1217) - CASTTU.ASM defines the real
 * public IN-BAND (SEG26C) and EC1354.OBJ's EXTDEF binds it there
 * (the stub duplicated that public = the TLINK duplicate-public fatal). */
void far EntryAdopt(void far *dst, void far *src) { }
void far CastBind(void far *dup, void far *src) { }
void far CastDrop(void far *p, WORD flag) { }
void far DynListDtor(void far *lst, WORD flag) { }
void far DynListPurge(void far *lst) { }
void far CastInit(void far *p, WORD tag, unsigned long n) { }

/* ---- the ord-26 CASTTU scaffold stubs (ladder-ord26 wiring, ticket
 * 002 org 20261022-1217; T3 law). CASTTU.ASM (TU-EG: fn18+fn25)
 * demands 15 cross-segment callees; 10 resolve from the standing
 * stubs above/EXT27A/H_CHKSTK, these FIVE had no provider anywhere in
 * the link (the session-12 plan staged the cell unwired and never
 * linked it - found by the s27_extdefs.py resolution sweep this
 * window). Prototypes copied VERBATIM from the priced renders' own
 * extern blocks (EG1CA2.CPP / EF1AB7.CPP) so BCC's mangling produces
 * exactly the EXTDEF strings CASTTU.OBJ references - machine-proven
 * against the cached probe OBJs (CMPWIN4/EG1CA2.OBJ EXTDEFs
 * @ScanFields$qulnvt2t2t2 / @DynListFetch$qnv / @ObjDrop$qnvus /
 * @RecFail10$...; CMPWIN/EF1AB7.OBJ @IsAlpha$quc / @IsDigit$quc).
 * The draft LONG is unsigned long - written LONGHAND here (the
 * EC1354/FD07BA law: this TU's own LONG is the signed long and must
 * NOT shadow it). Bodies inert far functions: the gate measures the
 * ord-26 cells' drafted bytes, never calls these. */
void far * far DynListFetch(void far *lst) { return (void far *)0L; }
WORD far ScanFields(unsigned long key, void far *fmt, void far *out,
                    void far *ra, void far *rb) { return 0; }
WORD far ObjDrop(void far *p, WORD flag) { return 0; }
BYTE far IsAlpha(BYTE c) { return 0; }
BYTE far IsDigit(BYTE c) { return 0; }

/* ---- the ord-26 TUEB26 binding stubs (ladder-ord26-session13 wiring,
 * ticket 004 org 20261022-1320; T3 law). TUEB26.ASM (TU-EB: fn@0x25c +
 * fn09) far-calls eight names with NO provider anywhere in the link
 * (found by the s27_extdefs.py resolution sweep this window - the
 * session-13 five-stub class). The demand strings are TUEB26's EXTRNs
 * VERBATIM: G2 binding names, no prior render - the EB0B10V1/V3 draft
 * extern blocks spell OLDER shapes (CMPWIN4/OBJ/EB0B10.OBJ EXTDEFs:
 * @RecSeek$qnvt1usus, @RecCtor$qnvululult1, @RecIsEmpty$qnv,
 * @ThingRefAdd$qnv, @CachePut$qnv, @EntryAddCh$qnvus,
 * @RecRead$qususnvululululul, @RecFind$qususululul), each binding name
 * adding the leading far handle pointer. Mangle proof host-side: the
 * fresh-OBJ law of this file (void far* = nv, far ptr to T = n+mangle(T)
 * - machine-proven @queryBuf$qususususnus/@KeyScan$qnult1nuc,
 * pointer-type repeat = t<index> - @ScanFields$qulnvt2t2t2 +
 * @LookupFmt$qnvlnust3t1, repeated pointers EACH spell t1 -
 * @Sort2Far$qnust1t1, scalars never compress, return types never
 * mangled) was calibrated against 17 quoted BCC-product EXTDEFs and
 * reproduces every demand string from the prototypes below (ticket 004
 * readout). FIRST fresh BCC compile happens in the CEO's window (no
 * host BCC); the MAIN16.MAP row check closes it (the session-13
 * five-stub precedent). Bodies inert far functions: the gate measures
 * the ord-26 cells' drafted bytes, never calls these. */
void far * far FarAllocW(WORD cb) { return (void far *)0L; }
unsigned long far RecSeek(void far *a, void far *b, void far *c,
                          WORD d, WORD e) { return 0UL; }
unsigned long far RecRead(WORD far *hlo, WORD hhi, WORD far *rec,
                          unsigned long pos, unsigned long hi2,
                          unsigned long z1, unsigned long z2,
                          unsigned long z3) { return 0UL; }
unsigned long far RecFind(WORD far *hlo, WORD hhi, unsigned long pos,
                          unsigned long neg1, unsigned long zero)
    { return 0UL; }
void far RecCtor(void far *rec, void far *stage, unsigned long z1,
                 unsigned long z2, unsigned long z3, void far *buf) { }
BYTE far RecIsEmpty(void far *rec, void far *end) { return 0; }
void far CachePut(void far *cell, void far *key) { }
void far EntryAddCh(void far *list, void far *buf, WORD ch) { }

/* ---- the LIVE-name drift overloads (same window; the sweep caught
 * these four too - TUEB26 EXTRNs the draft-binding spellings while the
 * in-link providers below spell older mangles; C++ overloading carries
 * BOTH strings, the ListAppendStr law, until the declarations unify):
 * @FarFree$qnv keeps 6 in-link EXTDEF consumers (EC1354/FD07BA/GA025CT/
 * GB07E5T/MEI1380A/PSD1706) - the 2-arg overload adds TUEB26's
 * @FarFree$qnvt1. @PoseInit7$qnvusususus keeps GA025CT.OBJ's EXTDEF -
 * the 5-arg (ptr,ptr,us,us,us) overload adds @PoseInit7$qnvt1ususus.
 * @Warn29$qnv keeps MEI1380A.OBJ's EXTDEF - the 2-arg overload adds
 * TUEB26's @Warn29$qnvt1. @PoseCreate$qnvusus is GA025CT.ASM's REAL
 * in-band public - the 4-arg mangled-name SHADOW below (the
 * PoseReset/MenuCreateDrain documented class) carries TUEB26's
 * @PoseCreate$qnvt1usus binding; retires when the declarations
 * unify. */
void far FarFree(void far *node, void far *aux) { }
LONG far PoseInit7(void far *node, void far *entry, WORD a, WORD b,
                   WORD c) { return 0L; }
void far Warn29(void far *lit, void far *aux) { }
LONG far PoseCreate(void far *a, void far *b, WORD c, WORD d)
    { return 0L; }

/* FD07BA (ord 28, gid 0x10d8) - the sprite family: seg9
 * (FUN_1040_09ac/0a50/0b32) + fn28's class getter + seg1:0x2bdf
 * RecFmt (12-B ABI) + the seg54/55 errFmt interleave pair (errFmt1
 * 4-B call; RecFail10 the 13-WORD errFmt2-family ABI, PL0FF3 law) */
void far SpriteInit(void far *p, WORD tag, unsigned long n) { }
void far SpriteDrop(void far *p, WORD flag) { }
void far SpriteBind(void far *dup, void far *src) { }
int  far SpriteClass(void) { return 0; }
void far RecFmt(void far *buf, void far *fmt, WORD a, WORD b) { }
void far errFmt1(void far *rec) { }
void far RecFail10(void far *rec, WORD z1, WORD lit,
                   unsigned long z2, WORD ffff, WORD z3, WORD five,
                   WORD z4, WORD z5, unsigned long z6) { }

/* the SpriteObj trio (FD07BA's new-expression arm, the MA18B2 law):
 * class shape copied VERBATIM from FD07BA's decl. -Vf member law:
 * the class renders the @0 spellings the arm demands - ctor(WORD) =
 * $bctr$qus, operator new(size_t==unsigned int) = $bnew$qui, dtor =
 * $bdtr$qv. sizeof rides FD07BA's own TU (_body[0x46] = the
 * push-0x46 allocator arg); the stub only carries the three
 * publics. 001-r1 BANK ADJUDICATION: the dtor is VIRTUAL (the
 * MenuEntry stub law) - the virtual vtable parks the class Type-
 * Descriptor HERE so TLINK never synthesizes __tpdsc__[spriteobj]
 * into SEG28C (the non-virtual stub emitted the trio but NO
 * descriptor - the clean-link MAP proof). */
class SpriteObj {
public:
    SpriteObj(WORD tag);
    virtual ~SpriteObj();
    void far * far operator new(unsigned cb);
private:
    BYTE _body[0x46];                    /* sizeof 0x46 */
};
SpriteObj::SpriteObj(WORD) { }
SpriteObj::~SpriteObj() { }
void far * far SpriteObj::operator new(unsigned)
    { return (void far *)0L; }

/* ---- the descriptor-preemption stubs (001-r1 bank adjudication;
 * band-absorb §6): the clean link still realized SEG26C/28C =
 * 1114/1208 - TLINK 7.1 synthesized the EH machinery for the
 * LANDING TUs' local classes into their own -zC segments
 * (__tpdsc__[tlbuf] + tlbuf::~tlbuf() into SEG26C; __tpdsc__[tlkey]
 * + tlkey::~tlkey() + __tpdsc__[spriteobj] + the spriteobj far*
 * descriptor into SEG28C). The bytes exist in NO input OBJ/lib and
 * NO target slice (byte-proven both boots). MenuEntry precedent
 * (this MAP): when the stub TU defines the class with a VIRTUAL
 * dtor, BCC emits __tpdsc__[<class>] HERE (in _TEXT, ord 1) and
 * TLINK never synthesizes the near form; the plain spellings are
 * EXT27A.ASM far-jmp aliases (same as MenuEntry's). Stubs mirror
 * the landing decls; bodies inert. The far*-FORM descriptors have
 * no in-set emitter anywhere in the tree (even MenuEntry's
 * __tpdsc__[menuentry far*] is synthesized - SEG27 absorbed it at
 * 0x17e2) - priced residual if synthesis survives this boot. */
class TLBuf {
public:
    TLBuf(void far *src);
    virtual ~TLBuf();
private:
    BYTE _pad[14];                       /* sizeof 14 = the cell */
};
TLBuf::TLBuf(void far *) { }
TLBuf::~TLBuf() { }

class TLKey {
public:
    TLKey(void far *fmt, void far *k1);
    virtual ~TLKey();
private:
    BYTE _pad[14];                       /* sizeof 14 = the cell */
};
TLKey::TLKey(void far *, void far *) { }
TLKey::~TLKey() { }

/* ---- the ord-50 farm stubs (pq0e6e-farm 2026-10-22; the
 * band-absorb 2026-10-21 section 5.1 / gap-tickets section 5.7 class-C
 * law). PQ0E6E lands its OWN physical (SEG50C via -zCSEG50C, the
 * S27EC/S27FD own-segment idiom) and demands 67 cross-segment callees
 * whose home segments (ords 4/10/12/16/17/29/37/40/42/47/48/49/51/54)
 * are NOT in this link. Prototypes copied VERBATIM from
 * PQ0E6E.CPP's extern block (the CMPWIN5 OBJ's 68 EXTDEFs = these 67 +
 * F_CHKSTK@, which resolves in-set from H_CHKSTK.OBJ), so the C++
 * mangles match the demands exactly. The farm draft's LONG is
 * `unsigned long` - written longhand HERE (the stub TU's own LONG is
 * the signed long and must NOT shadow it; the EC1354/FD07BA law).
 * Bodies inert far functions: the gate measures the landing's drafted
 * bytes, never calls these. Machine check: the bc5m1_fixups.py
 * EXTDEF list over work/CMPWIN5/OBJ/PQ0E6E.OBJ vs these spellings. */
void  far Ord29StrDtor(void far *cell) { }
void  far Ord29Stamp(void far *cell, WORD v) { }
void  far Ord29Guard(void far *cell) { }
void far * far Ord40Get2(void far *h) { return (void far *)0L; }
void  far Ord40Rel(void far *h, unsigned long i) { }
void  far Ord42Sync2(void far *h) { }
void  far Ord40Tail(void far *h) { }
void  far Ord48SwapW(void far *p, WORD a, WORD b) { }
void  far O16_08b1(void far *t, WORD w) { }
void  far O16_08e1(void far *t, WORD w) { }
WORD  far O16_063d(void far *t, WORD a, WORD b, WORD c) { return 0; }
void  far O37_1c81(void far *t, WORD w) { }
void  far O4_2790(void far *t, WORD w) { }
void  far O29_0951(void far *t, WORD w) { }
void  far O47_0a60(void far *t, WORD w) { }
void  far O54_0c38(void far *t, WORD w) { }
void  far O37_1ccc(void far *t, WORD w) { }
void  far O4_27c0(void far *t, WORD w) { }
void  far O29_0a51(void far *t, WORD w) { }
void  far O47_0b88(void far *t, WORD w) { }
void  far O54_0c60(void far *t, WORD w) { }
void far * far Ord12Q(void far *p) { return (void far *)0L; }
void far * far Ord49Q(void far *p) { return (void far *)0L; }
WORD  far O17_0785(void far *t, WORD a, WORD b) { return 0; }
WORD  far O17_08af(void far *t, WORD a, WORD b) { return 0; }
WORD  far O17_09d3(void far *t, WORD a, WORD b) { return 0; }
void  far O10_12cd(WORD a, WORD b) { }
void  far O51_03fc(void) { }
void  far O51_041f(void) { }
WORD  far O37_10bd(void far *t, WORD a, WORD b, WORD c, WORD d)
    { return 0; }
WORD  far O37_1348(void far *t, WORD w) { return 0; }
WORD  far O37_13a1(void far *t, WORD w) { return 0; }
WORD  far O37_13fa(void far *t, WORD w) { return 0; }
WORD  far O37_1436(void far *t, WORD w) { return 0; }
WORD  far O37_098c(void far *t, WORD w) { return 0; }
WORD  far O4_0daa(void far *t, WORD w) { return 0; }
WORD  far O37_0d84(void far *t, WORD a, WORD b, WORD c) { return 0; }
WORD  far O4_0f2b(void far *t, WORD a, WORD b, WORD c) { return 0; }
WORD  far O4_1274(void far *t, WORD a, WORD b, WORD c) { return 0; }
WORD  far O29_10ec(void far *t, BYTE b, WORD c) { return 0; }
WORD  far O54_0ab9(void far *t, BYTE b, WORD c) { return 0; }
WORD  far O4_196a(void far *t, BYTE b, WORD c) { return 0; }
WORD  far O37_189b(void far *t, WORD a, WORD b) { return 0; }
WORD  far O37_194d(void far *t, WORD a, WORD b) { return 0; }
WORD  far O54_0a20(void far *t, WORD a, WORD b, WORD c) { return 0; }
WORD  far O37_19c6(void far *t, WORD a, WORD b, WORD c) { return 0; }
WORD  far O37_1254(void far *t, WORD a, WORD b, WORD c, WORD d,
                    WORD e) { return 0; }
WORD  far O37_1058(void far *t, WORD a, WORD b, WORD c) { return 0; }
WORD  far O37_12bd(void far *t, WORD a, WORD b, WORD c, WORD d)
    { return 0; }
WORD  far O4_166e(void far *t, WORD a, WORD b) { return 0; }
WORD  far O37_11f1(void far *t, WORD a, WORD b, WORD c, WORD d)
    { return 0; }
WORD  far O37_1194(void far *t, WORD a, WORD b, WORD c) { return 0; }
WORD  far O37_1137(void far *t, WORD a, WORD b, WORD c) { return 0; }
WORD  far O37_1ace(void far *t, WORD a, WORD b, WORD c, WORD d)
    { return 0; }
void  far O48_1dad(void far *t) { }
WORD  far O37_1ba1(void far *t) { return 0; }
void  far O54_0c0d(void far *t) { }
WORD  far O37_1996(void far *t, WORD a, WORD b) { return 0; }
WORD  far O54_0c9d(void far *t, WORD a, WORD b) { return 0; }
WORD  far O4_130d(void far *t, WORD a, WORD b, WORD c) { return 0; }
WORD  far O4_17bc(void far *t, WORD a, WORD b, WORD c) { return 0; }
WORD  far O4_16b2(void far *t, WORD a, WORD b, WORD c) { return 0; }
WORD  far O37_1ebc(void far *t, WORD a, WORD b, WORD c) { return 0; }
WORD  far O47_0f8f(void far *t, WORD w) { return 0; }
WORD  far O4_187e(void far *t, WORD a, WORD b, WORD c) { return 0; }
WORD  far O37_1f74(void far *t, WORD a, WORD b, WORD c) { return 0; }
WORD  far O4_190b(void far *t, WORD a, WORD b, WORD c) { return 0; }

/* ---- the ord-26 T349A64 binding stubs (ord26-gaps wiring, ticket 001
 * org 20261022-1540; T3 law). T349A64.ASM (the mid-fns span
 * [0x0349,0x0a64)) far-calls seventeen names with NO provider anywhere
 * in the link (found by the s27_extdefs.py resolution sweep this
 * window - the session-13 five-stub / session-13-eighteen class). The
 * demand strings are the cell's EXTRNs VERBATIM (G2 binding names, no
 * prior render): the DX025C/DY0432/DZ05C4/EA06C5 draft extern blocks
 * spell OLDER shapes for three of them - @DynListOp$qnvt1us and
 * @DynListAdd$qnvt1ususus each add the leading far handle pointer
 * (the documented TUEB26 binding-name class; the drafts'
 * (lst, op, ...) / (lst, op, a, b, buf) spellings ride as the
 * SEPARATE overloads below), and strlen1's draft const-pointee drops
 * the const token (the mangle carries none). Mangles below derive by
 * the fresh-OBJ law of this file (scalars always inline; far pointer
 * first use n<target>, repeat t<index> over ALL types in
 * first-appearance order - machine-checked against the cell EXTRNs by
 * this window's sweep script; FIRST fresh BCC compile happens in the
 * CEO's window, the session-13 precedent). ONE of the cell's 18
 * demands is deliberately NOT here: @ScenePair6$qnvt1t2t3 is
 * BCC-mangle-impossible (t2/t3 repeats with no first-use introduction
 * in the string - no C++ prototype can emit it; the draft's 4x void
 * far* shape mangles $qnvt1t1t1), so it joins EXT27A.ASM's literal
 * TASM publics (the F_CHKSTK@/__RefDestructorCount class) and rides
 * BOTH links. @CastNew$qululul is also NOT here BY DESIGN: it is
 * EC1354L.ASM's live public (26,0x1354) since session 17's ruling (b)
 * retired EC1354.OBJ (before that it was EC1354.OBJ's) - a stub would
 * duplicate-public-fatal BOTH links (the @CastCount$qv law), and the
 * in-cell public is what retires the A-only T349A64 deviation: the
 * cell rides S27CUT-B.RSP again. The ul-carrying spellings
 * write unsigned long LONGHAND (this TU's own LONG stays signed; the
 * EC1354/FD07BA law). Bodies inert far functions: the gate measures
 * the ord-26 cells' drafted bytes, never calls these. */
WORD far DynListOp(void far *lst, WORD op) { return 0; }
WORD far DynListOp(void far *h, void far *key, WORD op) { return 0; }
WORD far DynListFill(void far *lst, WORD op, WORD v) { return 0; }
void far DynListSet(void far *h, WORD a, WORD b) { }
void far DynListAdd(void far *h, void far *lst, WORD op, WORD a,
                    WORD b) { }
void far * far SceneGet(void far *h) { return (void far *)0L; }
void far SceneReset(void far *h) { }
void far SceneApply(void far *sc, void far *cmd) { }
WORD far strlen1(BYTE far *s) { return 0; }
WORD far strlen2(char far *s) { return 0; }
void far Op51_1be4(unsigned long key, void far *h) { }
void far Op51_06a4(void far *h) { }
void far Op10_14df(void far *h, void far *lst) { }
void far Op10_1599(BYTE c) { }
void far Op2_0ef8(void far *h, unsigned long a, unsigned long b) { }
void far Op2_10f9(void far *h, void far *lst, unsigned long v) { }
void far Op42_3b4b(void far *h, void far *lst, unsigned long v) { }

/* ---- the ord-26 TU1724 binding stubs (the straddle ruling (b)
 * wiring, ticket 001 org 20261022-1613). TU1724.ASM (the re-sliced
 * [0x16be,0x19c1) span) carries two NEW Op-law names with NO provider
 * anywhere in the link (the s27_extdefs sweep class; the names were
 * staged in the cell's EXTRN list at authoring, session 16):
 *   @Op34_1a28$qnvt1 - ED1814's two (34,0x1a28) field probes (the
 *     +0x44/+0x54 sites @0x183c/0x1854): far-ptr in / far-ptr out
 *     (the DynListFetch $qnv shape + t1; per-site pushes cited in the
 *     cell header).
 *   @Op54_0f2e$qnv - the errFmt1-family 4-B-frame twin @0x193e
 *     (CASTTU's (54,0xeeb) @errFmt1$qnv family; GA04C4T left its site
 *     DB-debt - this spelling was adopted at the cell's authoring).
 * Bodies inert far functions (the gate measures the ord-26 cells'
 * drafted bytes, never calls these). */
void far * far Op34_1a28(void far *fld) { return (void far *)0L; }
void far Op54_0f2e(void far *rec) { }
