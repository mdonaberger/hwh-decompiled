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
