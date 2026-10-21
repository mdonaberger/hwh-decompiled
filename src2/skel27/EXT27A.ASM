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
        PUBLIC  F_CHKSTK@
        PUBLIC  @__RefDestructorCount$qv
        PUBLIC  ___InitExceptBlocks
        PUBLIC  ___ExitExceptBlocks
F_CHKSTK@:
        DB 0CBh                         ; retf - inert (scaffold)
@__RefDestructorCount$qv:
        DB 0CBh                         ; retf - inert (scaffold)
___InitExceptBlocks:
        DB 0CBh                         ; retf - inert (scaffold)
___ExitExceptBlocks:
        DB 0CBh                         ; retf - inert (scaffold)
_TEXT   ENDS
        END
