; PSDT.ASM - TASM ladder cell 14: PoseDtor [0x1706,0x17a3) 157 B of
; MAIN16.DLL seg 27 (org run 20261022-1320, ticket 002 POP/FS+PSD/MAA).
; Replaces the BCC PSD1706.OBJ (159 B; the cand -2 = the +3 extra les at
; the popupId block - the -Z- les-chaining class, no source lever - and
; the ss-prefix +1 the BCC render drops; both GA025C-family classes,
; closed here by the M1/M3 author-the-bytes law).
;
; FUNCTION: PoseDtor @0x1706 157 B (public rel 0x000, BCC far prologue
; with the 0xc-byte frame). Zone ends at the 0x17a3 seam where MAA's EH
; block starts (MAAT.ASM, BYTE-aligned - the target has NO seam pad here;
; the cand's pad dies with this landing).
;
; RECORDS (7 in zone): EMITTED 5 - st2 DGROUP loader @0x1707 (t1=57),
; chkstk POINTER @0x1713 (seg1:0x4106, F_CHKSTK@), MenuCreateDrain
; POINTER @0x173d (t1=27 t2=0x1968 - REAL, resolves via MCD1968.OBJ's
; public; value converges when the MCD/MA18B2 lanes land),
; FarFree POINTER @0x1797 (seg1:0x3f8a, @FarFree$qnv - the GA025CT
; value). st2 SELF @0x172f (t2=0x1e2f) EMITTED as `OFFSET _PoseMethods`
; (G27FT.OBJ's public - real record, retires the PSD stamp additive row;
; stamps-session12 sec.5's retire-pending class).
; LITERAL-DEBT 2 (G2 ledger): ListFinalize @0x1772 (t1=28 t2=0x0039)
; and ListDtor @0x1782 (t1=29 t2=0x191a) - unwired segs 28/29, emitted
; as the target's own image bytes 9a ff ff 00 00 (the seg08-annex
; class, stamps-session12 sec.5; records land at G2 cutover).
; Near-abs ds pushes / ss:[0x10] / the APIV les [0x4f0c] +
; es:[bx+0x234] slot carry no records (the established render).
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   @FarFree$qnv:FAR
        EXTRN   @MenuCreateDrain$qn8PoseNode:FAR      ; PARKED-UNUSED: the 0x173c call is a same-seg PTR32 (27:0x1968) — TLINK rewrites bound lcalls to 90 0e e8, so the site parks as literals (session-15 law); the EXTRN stays as the G2 re-bind demand surface
        EXTRN   _PoseMethods:NEAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @PoseDtor$qn8PoseNodeus
        ASSUME  cs:SEG27

@PoseDtor$qn8PoseNodeus:
        mov     ax, DGROUP             ; 0x1706 b8 +st2@0x1707
        inc     bp                     ; 0x1709
        push    bp                     ; 0x170a
        mov     bp, sp                 ; 0x170b
        push    ds                     ; 0x170d
        mov     ds, ax                 ; 0x170e
        xor     ax, ax                 ; 0x1710
        call    FAR PTR F_CHKSTK@      ; 0x1712 9a +st3@0x1713
        push    si                     ; 0x1717
        mov     si, word ptr [bp+0Ah]  ; 0x1718
        dec     dword ptr ss:[0010h]   ; 0x171b 66 36 ff 0e 10 00
        cmp     dword ptr [bp+6], 0    ; 0x1721
        je      PSDEND                 ; 0x1726 74 76
        les     bx, [bp+6]             ; 0x1728
        mov     word ptr es:[bx+2], OFFSET _PoseMethods ; 0x172b +st2@0x172f
        mov     word ptr es:[bx], 1E37h ; 0x1731
        push    word ptr [bp+8]        ; 0x1736
        push    word ptr [bp+6]        ; 0x1739
        db      09Ah, 0FFh, 0FFh, 000h, 000h ; 0x173c lcall 27:0x1968 @MenuCreateDrain PARKED (target PTR32 record; G2 literal-debt row)
        add     sp, 4                  ; 0x1741
        les     bx, [bp+6]             ; 0x1744
        cmp     dword ptr es:[bx+15h], 0 ; 0x1747
        je      PSDNOHIDE              ; 0x174d 74 17
        les     bx, [bp+6]             ; 0x174f
        push    word ptr es:[bx+17h]   ; 0x1752
        push    word ptr es:[bx+15h]   ; 0x1756
        db      0c4h, 01eh, 00ch, 04fh ; 0x175a les bx,[0x4f0c] (no rec)
        db      026h, 0ffh, 09fh, 034h, 002h ; 0x175e lcall es:[bx+0x234]
        add     sp, 4                  ; 0x1763
PSDNOHIDE:
        push    2                      ; 0x1766
        mov     ax, word ptr [bp+6]    ; 0x1768
        add     ax, 0005h              ; 0x176b
        push    word ptr [bp+8]        ; 0x176e
        push    ax                     ; 0x1771
        db      09ah, 0ffh, 0ffh, 000h, 000h ; 0x1772 lcall st3@0x1773 (28:0x39 ListFinalize - G2 debt)
        add     sp, 6                  ; 0x1777
        push    0                      ; 0x177a
        push    word ptr [bp+8]        ; 0x177c
        push    word ptr [bp+6]        ; 0x177f
        db      09ah, 0ffh, 0ffh, 000h, 000h ; 0x1782 lcall st3@0x1783 (29:0x191a ListDtor - G2 debt)
        add     sp, 6                  ; 0x1787
        test    si, 1                  ; 0x178a
        je      PSDEND                 ; 0x178e 74 0e
        push    word ptr [bp+8]        ; 0x1790
        push    word ptr [bp+6]        ; 0x1793
        call    FAR PTR @FarFree$qnv   ; 0x1796 +st3@0x1797
        add     sp, 4                  ; 0x179b
PSDEND: pop     si                     ; 0x179e
        pop     ds                     ; 0x179f
        pop     bp                     ; 0x17a0
        dec     bp                     ; 0x17a1
        retf                          ; 0x17a2

SEG27   ENDS
        END
