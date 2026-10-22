; GF1DA8T.ASM - TASM ladder cell: CommitForward [0x1da8,0x1dcb) 35 B of
; MAIN16.DLL seg 27 (session 15, the g1-plus5 reconciliation). Replaces
; the BCC GF1DA8.OBJ (content 34/35 right, ONE site wrong - see below).
;
; WHY A CELL (the BCC OBJ was 100% at the byte level in its OWN image):
; the OBJ's `9a 0000:0000` + EXTDEF-PTR fixup for CommitDispatch gets
; TLINK-REWRITTEN to `90 0e e8 rel16` at link (same-segment far-call
; optimization - TOOLCHAIN flags-pin law, REBUILD session-5; boot-proven
; again at session-14 first-div 0x1cb9 in FS1C99T). The 1996 target
; keeps `9a` + PTR32 record (27:0x1dcb) - an explicit-segment fixup
; class BCC never emits. The cell parks the call as literals (the
; POP/PSD/MAA PTR32 literal-debt convention) -> G1 clean, G2 row.
;
; RECORDS (2 of target 3): sel DGROUP @0x1da9, chkstk @0x1db5
; (seg1:0x4106) - EMITTED, target-equal. PARKED (G2 literal-debt 1):
; the CommitDispatch PTR32 @0x1dc0 (27:0x1dcb).
; EXTRNs: F_CHKSTK@ (used); @CommitDispatch$qnv documented parked-unused
; (satisfied by GF1DCBT.OBJ's public - the G2 re-bind surface).
; PUBLIC: @CommitForward$qnvt1 (the old OBJ's spelling verbatim).
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   @CommitDispatch$qnv:FAR ; PARKED-UNUSED: the 0x1dbf call
        ; parks as literals (same-seg PTR32; TLINK rewrites bound lcalls
        ; to 90 0e e8); GF1DCBT.OBJ satisfies this EXTDEF. G2 re-binds.

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @CommitForward$qnvt1
        ASSUME  cs:SEG27

@CommitForward$qnvt1:
        mov     ax, DGROUP             ; 0x1da8 b8 +st2@0x1da9
        inc     bp                     ; 0x1dab
        push    bp                     ; 0x1dac
        mov     bp, sp                 ; 0x1dad
        push    ds                     ; 0x1daf
        mov     ds, ax                 ; 0x1db0
        xor     ax, ax                 ; 0x1db2 (frame 0)
        call    FAR PTR F_CHKSTK@      ; 0x1db4 9a +st3@0x1db5
        push    word ptr [bp+0Ch]      ; 0x1db9 ff 76 0c
        push    word ptr [bp+0Ah]      ; 0x1dbc ff 76 0a
        db      09Ah, 0FFh, 0FFh, 000h, 000h ; 0x1dbf lcall 27:0x1dcb @CommitDispatch PARKED (target PTR32; G2 literal-debt row)
        add     sp, 4                  ; 0x1dc4 83 c4 04
        pop     ds                     ; 0x1dc7
        pop     bp                     ; 0x1dc8
        dec     bp                     ; 0x1dc9
        retf                           ; 0x1dca cb
SEG27   ENDS
        END
