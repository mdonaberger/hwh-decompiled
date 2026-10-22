; FS1C99T.ASM - TASM ladder cell 17: MenuOpen + FindSelect
; [0x1c36,0x1ce0) 170 B of MAIN16.DLL seg 27 (org run 20261022-1320,
; ticket 002 POP/FS lane). Replaces the BCC FS1C99.OBJ (161 B; the
; -9 = MenuOpen 99 vs 93 (NEW-2: the target INLINES the miss-path
; epilogue at 0x1c5b where the cand jmps a shared tail, +3; the
; CountCommit id push as the les-cached word pairs, +2; +1 else) and
; FindSelect 71 vs 68 (NEW-2: both epilogues inline with the MenuOpen
; call block duplicated; the cand's -O subsumption merges one tail -
; the documented no-source-lever class).
;
; RE-ATTRIBUTION VERDICT (ticket item 2, ANSWERED): no function-set
; move is needed. The census's 439/71 POP/FS split anchored "FS1C99"
; at FindSelect's public (0x1c99); the physical contribution boundary
; is 0x1c36 (PopupCommit | MenuOpen) - the target is TWO contributions:
; PopupCommit [0x1ae2,0x1c36) and MenuOpen+FindSelect [0x1c36,0x1ce0),
; exactly our POP1AE2.CPP | FS1C99.CPP slots. Near-call closure: the
; only direct call in the stretch is 0x1cd5 `push cs; call 0x1c36`
; (FindSelect -> MenuOpen, intra-TU by BCC law); PopupCommit has none
; (pure APIV indirect dispatch). The eh-mach2 "*POP stretch carries
; FS1C99's block" note described the tiling artifact, not a TU move.
;
; STRUCTURE (zone base 0x1c36):
;   MenuOpen   @0x1c36  99 B  (public rel 0x000; miss/success
;                              epilogues both INLINE)
;   FindSelect @0x1c99  71 B  (public rel 0x063; push cs; call near
;                              MenuOpen at 0x1cd5)
;
; RECORDS (7 in zone): EMITTED 4 - st2 DGROUP @0x1c37/@0x1c9a (t1=57),
; chkstk @0x1c43/@0x1ca6 (seg1:0x4106). SESSION-15: the MenuFind call
; @0x1cb7 (target PTR32 27:0x1ce0) is now PARKED AS LITERALS — a BOUND
; same-seg lcall gets TLINK-rewritten to 90 0e e8 (the boot-proven
; session-14 first-div 0x1cb9 cand read); record -> G2 literal-debt.
; The MenuOpen near call @0x1cd5 (0e e8) carries no record
; (intra-contribution label).
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   @MenuFind$qn8PoseNodenc:FAR      ; PARKED-UNUSED (0x1cb7 parks as literals; MCD/PSDT session-15 law) - the G2 re-bind surface

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @MenuOpen$qn8PoseNodei
        PUBLIC  @FindSelect$qn8PoseNodenc
        ASSUME  cs:SEG27

@MenuOpen$qn8PoseNodei:
MNUOPEN:
        mov     ax, DGROUP             ; 0x1c36 b8 +st2@0x1c37
        inc     bp                     ; 0x1c39
        push    bp                     ; 0x1c3a
        mov     bp, sp                 ; 0x1c3b
        push    ds                     ; 0x1c3d
        mov     ds, ax                 ; 0x1c3e
        xor     ax, ax                 ; 0x1c40
        call    FAR PTR F_CHKSTK@      ; 0x1c42 9a +st3@0x1c43
        push    si                     ; 0x1c47
        mov     si, word ptr [bp+0Ah]  ; 0x1c48
        db      066h, 00fh, 0bfh, 0c6h ; 0x1c4b movsx eax,si
        les     bx, [bp+6]             ; 0x1c4f
        cmp     eax, dword ptr es:[bx+9] ; 0x1c52
        jb      MNUSET                 ; 0x1c57 72 07
        mov     al, 0                  ; 0x1c59
MNURET: pop     si                     ; 0x1c5b
        pop     ds                     ; 0x1c5c
        pop     bp                     ; 0x1c5d
        dec     bp                     ; 0x1c5e
        retf                           ; 0x1c5f
MNUSET:
        les     bx, [bp+6]             ; 0x1c60
        mov     word ptr es:[bx+21h], si ; 0x1c63
        les     bx, [bp+6]             ; 0x1c67
        cmp     dword ptr es:[bx+15h], 0 ; 0x1c6a
        je      MNUAL1                 ; 0x1c70 74 20
        les     bx, [bp+6]             ; 0x1c72
        mov     ax, word ptr es:[bx+21h] ; 0x1c75
        inc     ax                     ; 0x1c79
        push    ax                     ; 0x1c7a
        les     bx, [bp+6]             ; 0x1c7b
        push    word ptr es:[bx+17h]   ; 0x1c7e
        push    word ptr es:[bx+15h]   ; 0x1c82
        db      0c4h, 01eh, 00ch, 04fh ; 0x1c86 les bx,[0x4f0c]
        db      026h, 0ffh, 09fh, 050h, 002h ; 0x1c8a lcall es:[bx+0x250] CountCommit
        add     sp, 6                  ; 0x1c8f
MNUAL1: mov     al, 1                  ; 0x1c92
MNUTAIL:
        pop     si                     ; 0x1c94
        pop     ds                     ; 0x1c95
        pop     bp                     ; 0x1c96
        dec     bp                     ; 0x1c97
        retf                           ; 0x1c98

@FindSelect$qn8PoseNodenc:
        mov     ax, DGROUP             ; 0x1c99 b8 +st2@0x1c9a
        inc     bp                     ; 0x1c9c
        push    bp                     ; 0x1c9d
        mov     bp, sp                 ; 0x1c9e
        push    ds                     ; 0x1ca0
        mov     ds, ax                 ; 0x1ca1
        xor     ax, ax                 ; 0x1ca3
        call    FAR PTR F_CHKSTK@      ; 0x1ca5 9a +st3@0x1ca6
        push    si                     ; 0x1caa
        push    word ptr [bp+0Ch]      ; 0x1cab
        push    word ptr [bp+0Ah]      ; 0x1cae
        push    word ptr [bp+8]        ; 0x1cb1
        push    word ptr [bp+6]        ; 0x1cb4
        db      09Ah, 0FFh, 0FFh, 000h, 000h ; 0x1cb7 lcall 27:0x1ce0 @MenuFind PARKED (target PTR32; G2 literal-debt row)
        add     sp, 8                  ; 0x1cbc
        mov     si, ax                 ; 0x1cbf
        cmp     si, -1                 ; 0x1cc1
        jne     FSOK                   ; 0x1cc4 75 07
        mov     al, 0                  ; 0x1cc6
FSRET:  pop     si                     ; 0x1cc8
        pop     ds                     ; 0x1cc9
        pop     bp                     ; 0x1cca
        dec     bp                     ; 0x1ccb
        retf                           ; 0x1ccc
FSOK:   push    si                     ; 0x1ccd
        push    word ptr [bp+8]        ; 0x1cce
        push    word ptr [bp+6]        ; 0x1cd1
        push    cs                     ; 0x1cd4
        call    NEAR PTR MNUOPEN       ; 0x1cd5 e8 (no rec)
        add     sp, 6                  ; 0x1cd8
        pop     si                     ; 0x1cdb
        pop     ds                     ; 0x1cdc
        pop     bp                     ; 0x1cdd
        dec     bp                     ; 0x1cde
        retf                           ; 0x1cdf

SEG27   ENDS
        END
