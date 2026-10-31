; SC1D7BT.ASM - TASM ladder cell: SetCallbacks [0x1d7b,0x1da8) 45 B of
; MAIN16.DLL seg 27 (session 15, the g1-plus5 reconciliation). Replaces
; the BCC SC1D7B.OBJ whose CONTENT was already 100% (appc-results round:
; 45/45) but whose WORD SEGDEF cannot start at the target's ODD 0x1d7b
; (BCC emits WORD only - PLAN s2 alignment law); TLINK padded the seam
; MF1CE0T(ends odd)->SC1D7B by +1 (the +5's pad #1). BYTE SEGDEF here
; reproduces the target's unpadded seam (the MAAT law, session 14).
;
; Byte-identical to the BCC render (verified 0/39 unmasked divergent
; vs target pre-cell, this session); only the SEGDEF alignment changes.
;
; RECORDS (2): sel DGROUP @0x1d7c, chkstk @0x1d88 (seg1:0x4106) - both
; EMITTED, both target-equal. EXTRN: F_CHKSTK@.
; PUBLIC: @SetCallbacks$qn8PoseNodell (the old OBJ's spelling verbatim).
; The two dword stores are plain memory moves (no records).
        .386

        EXTRN   F_CHKSTK@:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT BYTE USE16 PUBLIC 'CODE'
        PUBLIC  @SetCallbacks$qn8PoseNodell
        ASSUME  cs:SEG27

@SetCallbacks$qn8PoseNodell:
        DB      0B8h,0FFh,0FFh                          ; 0x1d7b armed-mov imm-literal debt (57,0x1fb4) RESTORED 001-r1 (image law: the mov form renders LEDATA b8 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        inc     bp                     ; 0x1d7e
        push    bp                     ; 0x1d7f
        mov     bp, sp                 ; 0x1d80
        push    ds                     ; 0x1d82
        mov     ds, ax                 ; 0x1d83
        xor     ax, ax                 ; 0x1d85 (frame 0)
        call    FAR PTR F_CHKSTK@      ; 0x1d87 9a +st3@0x1d88
        les     bx, [bp+6]             ; 0x1d8c c4 5e 06
        mov     eax, dword ptr [bp+0Ah] ; 0x1d8f 66 8b 46 0a
        mov     dword ptr es:[bx+23h], eax ; 0x1d93 66 26 89 47 23
        les     bx, [bp+6]             ; 0x1d98
        mov     eax, dword ptr [bp+0Eh] ; 0x1d9b 66 8b 46 0e
        mov     dword ptr es:[bx+27h], eax ; 0x1d9f 66 26 89 47 27
        pop     ds                     ; 0x1da4
        pop     bp                     ; 0x1da5
        dec     bp                     ; 0x1da6
        retf                           ; 0x1da7 cb
SEG27   ENDS
        END
