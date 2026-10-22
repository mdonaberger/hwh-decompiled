; EXT27A.ASM - the F_CHKSTK@ lib-pull stub (seg27-link-run-2026-10-21
; §7 recipe, sixth of six). Every band TU compiles -N and demands the
; stack-check helper as EXTDEF "F_CHKSTK@"; the trailing '@' is not a
; C++ identifier character, so this one public is emitted at assembly
; level (Borland's own RTL sources define the same name via TASM).
; The segment merges into the ord-1 CRT band (_TEXT name/class/combine
; match C0DL + EXT27's -zC_TEXT contribution): zero extra physicals.
; Body inert: -N callers pass the locals size in AX and the helper
; only probes the stack; the gate windows never execute the band.
; Also carries the three publics BCC's front end will not let a C++
; TU define (boot-2/3/4 findings; STAGED, UNVERIFIED as a set):
;   @__RefDestructorCount$qv - front-end builtin, every C++ definition
;     redeclares with a type mismatch;
;   ___InitExceptBlocks / ___ExitExceptBlocks - the band EXTDEFs are
;     bare 3-underscore names; extern "C" gains a cdecl '_' prefix
;     (3-underscore source -> 4-underscore public, boot-3) and the
;     2-underscore builtin names reject extern "C" outright (boot-4:
;     "Only one of a set of overloaded functions can be C").
        .286

_TEXT   SEGMENT WORD PUBLIC 'CODE'
        PUBLIC  @__RefDestructorCount$qv
        PUBLIC  ___InitExceptBlocks
        PUBLIC  ___ExitExceptBlocks
        PUBLIC  @MenuEntry@$bctr$qnv
        PUBLIC  @MenuEntry@$bdtr$qv
        EXTRN   @MenuEntry@0$bctr$qnv:FAR
        EXTRN   @MenuEntry@0$bdtr$qv:FAR
; M4 chkstk swap (g1-chain 2026-10-22, eh-td decision section 4): the
; inert F_CHKSTK@ retf scaffold is DROPPED here — the band TUs' F_CHKSTK@
; EXTDEFs now resolve to the real RTL8 body staged as HCHK27G.ASM
; (in-gate TASM product H_CHKSTK.OBJ, added to the S27CUT RSPs; M4
; acceptance = the fix_census chkstk sub-row flips stub->real, 52 records
; single-t2, and _stkovrmsg lands in DGROUP — the G2 spine cell, priced 0
; against ord-27).
@__RefDestructorCount$qv:
        DB 0CBh                         ; retf - inert (scaffold)
___InitExceptBlocks:
        DB 0CBh                         ; retf - inert (scaffold)
___ExitExceptBlocks:
        DB 0CBh                         ; retf - inert (scaffold)
; gc0cdat ladder (2026-10-22, session 10): the creator's seg55:0x18c9
; ErrBox2 lcall needs a scaffold public until EHCORE lands (the T3
; law: seg55 targets ride the ord-1 scaffold today - the
; ___InitExceptBlocks precedent). Stub public count 43 -> 44, +1 B
; ord-1 physical (recorded).
        PUBLIC  @ErrBox2$qnvt1t1
@ErrBox2$qnvt1t1:
        DB 0CBh                         ; retf - inert (scaffold)
; eh-mach 2026-10-21: the -Vs TypeDescriptor tail demands the PLAIN
; ctor/dtor spellings (no vtable-adjust @0); EXT27.CPP's stub class
; carries the virtual-dtor @0 forms. Far-jmp aliases bind the plain
; spellings to the same code (+10 B ord-1 physical, recorded).
@MenuEntry@$bctr$qnv:
        jmp     FAR PTR @MenuEntry@0$bctr$qnv
@MenuEntry@$bdtr$qv:
        jmp     FAR PTR @MenuEntry@0$bdtr$qv
; 001-r1 bank adjudication: the landing TUs' local classes (TLBuf /
; TLKey / SpriteObj) demand the PLAIN ctor/dtor spellings through
; their EH registrations; undefined, TLINK 7.1 synthesizes dtor
; thunks + TypeDescriptors INTO SEG26C/SEG28C (+138/+220). Same
; alias law as MenuEntry: plain publics bind to the @0 forms
; EXT27.CPP's virtual-dtor stub classes emit (map proof:
; __tpdsc__[menuentry] in-set, never synthesized).
        PUBLIC  @TLBuf@$bctr$qnv
        PUBLIC  @TLBuf@$bdtr$qv
        PUBLIC  @TLKey@$bctr$qnvt1
        PUBLIC  @TLKey@$bdtr$qv
        PUBLIC  @SpriteObj@$bctr$qus
        PUBLIC  @SpriteObj@$bdtr$qv
        EXTRN   @TLBuf@0$bctr$qnv:FAR
        EXTRN   @TLBuf@0$bdtr$qv:FAR
        EXTRN   @TLKey@0$bctr$qnvt1:FAR
        EXTRN   @TLKey@0$bdtr$qv:FAR
        EXTRN   @SpriteObj@0$bctr$qus:FAR
        EXTRN   @SpriteObj@0$bdtr$qv:FAR
@TLBuf@$bctr$qnv:
        jmp     FAR PTR @TLBuf@0$bctr$qnv
@TLBuf@$bdtr$qv:
        jmp     FAR PTR @TLBuf@0$bdtr$qv
@TLKey@$bctr$qnvt1:
        jmp     FAR PTR @TLKey@0$bctr$qnvt1
@TLKey@$bdtr$qv:
        jmp     FAR PTR @TLKey@0$bdtr$qv
@SpriteObj@$bctr$qus:
        jmp     FAR PTR @SpriteObj@0$bctr$qus
@SpriteObj@$bdtr$qv:
        jmp     FAR PTR @SpriteObj@0$bdtr$qv
_TEXT   ENDS
        END
