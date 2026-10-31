; POPFST.ASM - TASM ladder cell 16: PopupCommit [0x1ae2,0x1c36) 340 B
; of MAIN16.DLL seg 27 (org run 20261022-1320, ticket 002 POP/FS lane).
; Replaces the BCC POP1AE2.OBJ (317 B; the -23 = the four APIV id args
; pushed as 386 dword-pairs where the target keeps the les-cached
; `push word [bx+0x17]; push word [bx+0x15]` pairs (+12, the ROUND-6
; .C-marshal class), the AddItem entry re-les per arg (+3, ROUND-5),
; and NEW-2: the target INLINES the epilogue at all early returns
; (0x1b08/0x1b7e/0x1b85 - the 1b85 copy unreferenced) keeping the gate
; branches short 74/75 while the -O merged tail makes them long
; (+8, no source lever). R4 DISPOSITION arithmetic = -23 exactly.
;
; FUNCTION: PopupCommit @0x1ae2 340 B (public rel 0x000). NOTE: the
; target entry is 0x1ae2, NOT the census anchor - MM1A68T's retf ends
; at 0x1ae1 and this contribution follows UNPADDED (0x1ae2 even).
;
; RECORDS (6 in zone): EMITTED 3 - st2 DGROUP @0x1ae3 (t1=57), chkstk
; @0x1af0 (seg1:0x4106), the TEMPLATE OFFSET @0x1b3b (t1=27 t2=0x1338 =
; OFFSET __ZUMEND - REAL record; retires the popupcommit cand-extra
; additive row, stamps-session12 sec.5's retire-pending class).
; LITERAL-DEBT 3 (G2 ledger): the template PTR32 @0x1b3e (t1=27
; t2=0x1da8 - the sel-half overlay), sHelp/sErr DGROUP offsets
; 0x1fb4/0x1fb5 (the DGROUP-layout parity class, byte divs only),
; ReportError @0x1b77 (t1=29 t2=0x1963) and RefArrayFetch @0x1bce
; (t1=24 t2=0x0ec1) - unwired segs, emitted as the target's own image
; bytes (seg08-annex class). The APIV les [0x4f0c] + es:[bx+slot]
; lcalls carry no records (the established render).
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   __ZUMEND:BYTE          ; MEIFUSE's public (g1-shaves)

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @PopupCommit$qn8PoseNode
        ASSUME  cs:SEG27

@PopupCommit$qn8PoseNode:
        mov     ax, DGROUP             ; 0x1ae2 b8 +st2@0x1ae3
        inc     bp                     ; 0x1ae5
        push    bp                     ; 0x1ae6
        mov     bp, sp                 ; 0x1ae7
        push    ds                     ; 0x1ae9
        mov     ds, ax                 ; 0x1aea
        mov     ax, 00ch               ; 0x1aec
        call    FAR PTR F_CHKSTK@      ; 0x1aef 9a +st3@0x1af0
        les     bx, [bp+6]             ; 0x1af4
        cmp     word ptr es:[bx+1Dh], 0 ; 0x1af7
        je      PCEX1                  ; 0x1afc 74 0a
        les     bx, [bp+6]             ; 0x1afe
        cmp     word ptr es:[bx+1Fh], 0 ; 0x1b01
        jne     PCBODY                 ; 0x1b06 75 07
PCEX1:  lea     sp, [bp-2]             ; 0x1b08
        pop     ds                     ; 0x1b0b
        pop     bp                     ; 0x1b0c
        dec     bp                     ; 0x1b0d
        retf                           ; 0x1b0e
PCBODY:
        les     bx, [bp+6]             ; 0x1b0f
        cmp     dword ptr es:[bx+15h], 0 ; 0x1b12
        je      PCDOCREATE             ; 0x1b18 74 17
        les     bx, [bp+6]             ; 0x1b1a
        push    word ptr es:[bx+17h]   ; 0x1b1d
        push    word ptr es:[bx+15h]   ; 0x1b21
        db      0c4h, 01eh, 00ch, 04fh ; 0x1b25 les bx,[0x4f0c] (no rec)
        db      026h, 0ffh, 09fh, 034h, 002h ; 0x1b29 lcall es:[bx+0x234] Dispose
        add     sp, 4                  ; 0x1b2e
PCDOCREATE:
        db      066h, 06ah, 004h       ; 0x1b31 push dword 4 (style arg, 66 form)
        push    word ptr [bp+8]        ; 0x1b34
        push    word ptr [bp+6]        ; 0x1b37
        db      068h                   ; 0x1b3a push imm (template off)
        dw      OFFSET __ZUMEND        ; 0x1b3b +st2@0x1b3b (0x1338)
        db      068h, 0ffh, 0ffh       ; 0x1b3d push imm (st5@0x1b3e debt)
        push    ds                     ; 0x1b40
        db      068h, 0b4h, 01fh       ; 0x1b41 push 0x1fb4 (sHelp, parity debt)
        push    000h                   ; 0x1b44
        mov     ax, word ptr [bp+6]    ; 0x1b46
        add     ax, 0019h              ; 0x1b49
        push    word ptr [bp+8]        ; 0x1b4c
        push    ax                     ; 0x1b4f
        db      0c4h, 01eh, 00ch, 04fh ; 0x1b50 les bx,[0x4f0c]
        db      026h, 0ffh, 09fh, 030h, 002h ; 0x1b54 lcall es:[bx+0x230] Create
        add     sp, 016h               ; 0x1b59
        les     bx, [bp+6]             ; 0x1b5c
        mov     word ptr es:[bx+17h], dx ; 0x1b5f
        mov     word ptr es:[bx+15h], ax ; 0x1b63
        les     bx, [bp+6]             ; 0x1b67
        cmp     dword ptr es:[bx+15h], 0 ; 0x1b6a
        jne     PCMODE                 ; 0x1b70 75 1a
        push    ds                     ; 0x1b72
        db      068h, 0b5h, 01fh       ; 0x1b73 push 0x1fb5 (sErr, parity debt)
        db      09ah, 0ffh, 0ffh, 000h, 000h ; 0x1b76 lcall st3@0x1b77 (29:0x1963 ReportError - G2 debt)
        add     sp, 4                  ; 0x1b7b
PCEX2:  lea     sp, [bp-2]             ; 0x1b7e
        pop     ds                     ; 0x1b81
        pop     bp                     ; 0x1b82
        dec     bp                     ; 0x1b83
        retf                           ; 0x1b84
PCEX3:  lea     sp, [bp-2]             ; 0x1b85
        pop     ds                     ; 0x1b88
        pop     bp                     ; 0x1b89
        dec     bp                     ; 0x1b8a
        retf                           ; 0x1b8b
PCMODE:
        les     bx, [bp+6]             ; 0x1b8c
        cmp     byte ptr es:[bx+4], 0  ; 0x1b8f
        jne     PCZCNT                 ; 0x1b94 75 17
        les     bx, [bp+6]             ; 0x1b96
        push    word ptr es:[bx+17h]   ; 0x1b99
        push    word ptr es:[bx+15h]   ; 0x1b9d
        db      0c4h, 01eh, 00ch, 04fh ; 0x1ba1 les bx,[0x4f0c]
        db      026h, 0ffh, 09fh, 03ch, 002h ; 0x1ba5 lcall es:[bx+0x23c] Hide
        add     sp, 4                  ; 0x1baa
PCZCNT: db      066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h ; 0x1bad mov dword [bp-6],0
        jmp     PCTEST                 ; 0x1bb5 eb 4a
PCADDITEM:
        mov     eax, dword ptr [bp-6]  ; 0x1bb7
        db      066h, 089h, 046h, 0f6h ; 0x1bbb mov dword [bp-0ah],eax
        db      066h, 0ffh, 076h, 0f6h ; 0x1bbf push dword [bp-0ah]
        mov     ax, word ptr [bp+6]    ; 0x1bc3
        add     ax, 0005h              ; 0x1bc6
        push    word ptr [bp+8]        ; 0x1bc9
        push    ax                     ; 0x1bcc
        db      09ah, 0ffh, 0ffh, 000h, 000h ; 0x1bcd lcall st3@0x1bce (24:0x0ec1 RefArrayFetch - G2 debt)
        add     sp, 8                  ; 0x1bd2
        mov     word ptr [bp-0Ch], dx  ; 0x1bd5
        mov     word ptr [bp-0Eh], ax  ; 0x1bd8
        les     bx, [bp-0Eh]           ; 0x1bdb
        push    word ptr es:[bx+0Ah]   ; 0x1bde
        push    word ptr es:[bx+8]     ; 0x1be2
        les     bx, [bp+6]             ; 0x1be6
        push    word ptr es:[bx+17h]   ; 0x1be9
        push    word ptr es:[bx+15h]   ; 0x1bed
        db      0c4h, 01eh, 00ch, 04fh ; 0x1bf1 les bx,[0x4f0c]
        db      026h, 0ffh, 09fh, 044h, 002h ; 0x1bf5 lcall es:[bx+0x244] AddItem
        add     sp, 8                  ; 0x1bfa
        db      066h, 0ffh, 046h, 0fah ; 0x1bfd inc dword [bp-6]
PCTEST:
        les     bx, [bp+6]             ; 0x1c01
        mov     eax, dword ptr es:[bx+9] ; 0x1c04
        cmp     eax, dword ptr [bp-6]  ; 0x1c09
        ja      PCADDITEM              ; 0x1c0d 77 a8
        les     bx, [bp+6]             ; 0x1c0f
        mov     ax, word ptr es:[bx+21h] ; 0x1c12
        inc     ax                     ; 0x1c16
        push    ax                     ; 0x1c17
        les     bx, [bp+6]             ; 0x1c18
        push    word ptr es:[bx+17h]   ; 0x1c1b
        push    word ptr es:[bx+15h]   ; 0x1c1f
        db      0c4h, 01eh, 00ch, 04fh ; 0x1c23 les bx,[0x4f0c]
        db      026h, 0ffh, 09fh, 050h, 002h ; 0x1c27 lcall es:[bx+0x250] CountCommit
        add     sp, 6                  ; 0x1c2c
PCDONE: lea     sp, [bp-2]             ; 0x1c2f
        pop     ds                     ; 0x1c32
        pop     bp                     ; 0x1c33
        dec     bp                     ; 0x1c34
        retf                           ; 0x1c35

SEG27   ENDS
        END
