; RECPRBA.ASM - record-debt probe, code-forms cell (ticket 004-record-probe,
; src2/tools/recprobe harness).  TASM /ml /t.  Throwaway scaffolding: stages
; ONLY into .vm/work/RECPRB/**, linked into RECPRB.DLL (a scratch /Twd DLL
; on the probe/ pattern) - link A and link B of the kit are untouched.
;
; QUESTION PER ROW (rows named A1..A8; the OBJ-level predictions live in
; predictions.json, the NE-level pass/fail in measure_recforms.py):
;   A1  cross-seg CALL FAR PTR @ext      T0000E8 control: st3 record +
;                                       image ff ff 00 00, NO rewrite.
;   A2  same-seg CALL FAR PTR @local     L8 control: TLINK rewrites
;                                       90 0e e8 rel16, record dropped.
;   A3  DB 09Ah + DD FAR PTR @local      L8 falsified frame-0 form:
;                                       same rewrite (in-probe control).
;   A4  4x same-seg call, one target     THREAD-encoding exhaustion row:
;                                       does a THREAD-framed fixup survive?
;   A5  CALL FAR PTR GETMODULEHANDLE     S1DYNBND import control: st3 alg1
;                                       KERNEL!47, image ff ff 00 00.
;   A6  cross-seg JMP FAR PTR @ext       ea-flavor cross-seg: record + no
;                                       rewrite expected (L8 is same-seg).
;   A7  same-seg JMP FAR PTR @local      ea rewrite control (0x1ffa
;                                       precedent: 90 90 e9 rel16).
;   A8  DB 0B8h + DW OFFSET @near-ext    the armed-row form (L9 class):
;                                       OBJ should carry loc1 fd 0x56;
;                                       NE image 00 00 vs target ff ff is
;                                       THE drift measurement.
;   D2   RBSELFDD DD FAR PTR RB1PUB      same-seg DD-in-code (the TD-island
;                                       self-ptr class, T0000E8 @0x9b /
;                                       DG2C90T TD pool): local public ->
;                                       fd 0x54 pointer32 expected; NE st3
;                                       tuple (RBTEXT1,0) + image?
;
; Provider publics: RB1PUB (offset 0), RB1MID (offset 3), both PUBLIC,
; consumed by RECPRBD (NEAR-typed EXTRN) and in-module rows above.

        .286

        EXTRN   GETMODULEHANDLE:FAR             ; IMPORT.LIB KERNEL!47
        EXTRN   RB2PUB:FAR                      ; RECPRBB RBTEXT2+0
        EXTRN   RB2PUB2:NEAR                    ; RECPRBB RBTEXT2+2 (A8 only)

RBTEXT1 SEGMENT WORD USE16 PUBLIC 'CODE'
        ASSUME  cs:RBTEXT1

        PUBLIC  RB1PUB
        PUBLIC  RB1MID
RB1PUB:                                         ; 0x0000
        nop                                     ; 90
        nop                                     ; 90
        nop                                     ; 90
RB1MID:                                         ; 0x0003 (non-zero on purpose)

A1:     call    FAR PTR RB2PUB                  ; cross-seg (control)
A2:     call    FAR PTR RB1MID                  ; same-seg (L8 control)
A3:     DB      09Ah                            ; frame-0 call form
        DD      FAR PTR RB1MID
A4:     call    FAR PTR RB1MID                  ; thread-trigger run x4
        call    FAR PTR RB1MID
        call    FAR PTR RB1MID
        call    FAR PTR RB1MID
A5:     call    FAR PTR GETMODULEHANDLE         ; import (control)
A6:     jmp     FAR PTR RB2PUB                  ; cross-seg ea
A7:     jmp     FAR PTR RB1MID                  ; same-seg ea (L8)
A8:     DB      0B8h                            ; armed imm16 head
        DW      OFFSET RB2PUB2                  ; + loc1? fixup (L9 class)
RBSELFDD DD     FAR PTR RB1PUB                  ; D2 same-seg DD-in-code

RBTEXT1 ENDS
        END
