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
; class BCC never emits. The call was parked as literals (the
; POP/PSD/MAA PTR32 literal-debt convention) until fixpar2 converted it.
;
; RECORDS (3 of target 3, fixpar2): sel DGROUP @0x1da9, chkstk @0x1db5
; (seg1:0x4106) - EMITTED, target-equal. CommitDispatch @0x1dbf
; (27:0x1dcb) - REVERTED 001-r1 (frame-0 negative, law L8; was G2
; literal-debt, re-filed).
; EXTRNs: F_CHKSTK@ (used). The fixpar2 @CommitDispatch demand retired
; with the reverted row.
; PUBLIC: @CommitForward$qnvt1 (the old OBJ's spelling verbatim).
        .386

        EXTRN   F_CHKSTK@:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @CommitForward$qnvt1
        ASSUME  cs:SEG27

@CommitForward$qnvt1:
        DB      0B8h,0FFh,0FFh                          ; 0x1da8 armed-mov imm-literal debt (57,0x1fb4) RESTORED 001-r1 (image law: the mov form renders LEDATA b8 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        inc     bp                     ; 0x1dab
        push    bp                     ; 0x1dac
        mov     bp, sp                 ; 0x1dad
        push    ds                     ; 0x1daf
        mov     ds, ax                 ; 0x1db0
        xor     ax, ax                 ; 0x1db2 (frame 0)
        call    FAR PTR F_CHKSTK@      ; 0x1db4 9a +st3@0x1db5
        push    word ptr [bp+0Ch]      ; 0x1db9 ff 76 0c
        push    word ptr [bp+0Ah]      ; 0x1dbc ff 76 0a
        DB      09Ah,0FFh,0FFh,000h,000h                ; 0x1dbf st3 -> (27,0x1dcb) REVERTED 001-r1 (frame-0 negative, law L8; was PARKED literal-debt, re-filed)
        add     sp, 4                  ; 0x1dc4 83 c4 04
        pop     ds                     ; 0x1dc7
        pop     bp                     ; 0x1dc8
        dec     bp                     ; 0x1dc9
        retf                           ; 0x1dca cb
SEG27   ENDS
        END
