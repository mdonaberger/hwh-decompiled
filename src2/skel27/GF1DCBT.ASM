; GF1DCBT.ASM - TASM ladder cell 9: CommitDispatch [0x1dcb,0x1e1f)
; 84 B of MAIN16.DLL seg 27 (session 12). Replaces the BCC GF1DCB.OBJ
; (84 B but wrong bytes: a missing push, a stray les, fused stores).
; SESSION-15 (g1-plus5): SEGDEF WORD->BYTE — the target seam at 0x1dcb
; is UNPADDED (GF1DA8 ends odd 0x1dcb, this contribution starts ODD);
; WORD alignment made TLINK insert a 1-B pad there (the +5's 3rd pad).
; The MAAT BYTE-SEGDEF law (session 14) applied to the tail.
;
; RECORDS (2): sel DGROUP @0x1dcc, chkstk @0x1dd8 - both EMITTED.
; The lcall es:[bx+0x254] and es:[bx+0x23] are INDIRECT (no records).
; EXTRN: F_CHKSTK@. PUBLIC: @CommitDispatch$qnv (old spelling).
        .386

        EXTRN   F_CHKSTK@:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT BYTE USE16 PUBLIC 'CODE'
        PUBLIC  @CommitDispatch$qnv
        ASSUME  cs:SEG27

@CommitDispatch$qnv:
        mov     ax, DGROUP             ; 0x1dcb b8 +st2@0x1dcc
        inc     bp                     ; 0x1dce
        push    bp                     ; 0x1dcf
        mov     bp, sp                 ; 0x1dd0
        push    ds                     ; 0x1dd2
        mov     ds, ax                 ; 0x1dd3
        xor     ax, ax                 ; 0x1dd5 (frame 0)
        call    FAR PTR F_CHKSTK@      ; 0x1dd7 9a +st3@0x1dd8
        les     bx, [bp+6]             ; 0x1ddc c4 5e 06
        push    word ptr es:[bx+17h]   ; 0x1ddf 26 ff 77 17
        push    word ptr es:[bx+15h]   ; 0x1de3 26 ff 77 15
        les     bx, ds:[04F0Ch]        ; 0x1de7 c4 1e 0c 4f (APIV)
        call    DWORD PTR es:[bx+254h] ; 0x1deb 26 ff 9f 54 02
        add     sp, 4                  ; 0x1df0
        dec     ax                     ; 0x1df3 48
        les     bx, [bp+6]             ; 0x1df4
        mov     word ptr es:[bx+21h], ax ; 0x1df7 26 89 47 21
        les     bx, [bp+6]             ; 0x1dfb
        cmp     dword ptr es:[bx+23h], 0 ; 0x1dfe 66 26 83 7f 23 00
        je      GDEND                  ; 0x1e04 74 15
        les     bx, [bp+6]             ; 0x1e06
        push    word ptr es:[bx+29h]   ; 0x1e09 26 ff 77 29
        push    word ptr es:[bx+27h]   ; 0x1e0d 26 ff 77 27
        les     bx, [bp+6]             ; 0x1e11
        call    DWORD PTR es:[bx+23h]  ; 0x1e14 26 ff 5f 23
        add     sp, 4                  ; 0x1e18
GDEND:  pop     ds                     ; 0x1e1b
        pop     bp                     ; 0x1e1c
        dec     bp                     ; 0x1e1d
        retf                          ; 0x1e1e cb

SEG27   ENDS
        END
