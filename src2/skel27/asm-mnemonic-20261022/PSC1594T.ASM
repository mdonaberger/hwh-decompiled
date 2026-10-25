; PSC1594T.ASM - TASM ladder cell: PoseCtor [0x1594,0x160c) 120 B of
; MAIN16.DLL seg 27 (session 15, the g1-plus5 reconciliation). Replaces
; the BCC PSC1594.OBJ whose render carried FOUR named ladder classes
; that the +2/+5 shift hid from positional compare (found by this
; session's aligned simulation): pop-cx @0x15b3 (target add sp,2), the
; or-test @0x15bc (target `or ax,dx / je` vs cand's cmp-dword re-test,
; +5 B), the ss-prefix @0x15fc (target `66 36 ff 06 10 00`), and the
; stamped-vt literal @0x15d7 (target 1E37h = &_PoseMethods[2] vs the
; cand's own-layout 1D96h) - the whole set is the M1/M3 cell law.
;
; RECORDS (6 of target 7): sel DGROUP @0x1595; chkstk @0x15a1
; (seg1:0x4106); @FarAlloc$qus @0x15af (seg1:0x402a - REAL, datum
; target-equal); @BaseInit$qnv @0x15c7 (EXT27 stub today, target
; 29:0x18d0 - masked-clean, G2 stub-debt); OFFSET _PoseMethods @0x15d5
; (27:0x1e2f - the PSDT stamped-vt precedent, datum target-equal);
; @ListCtor$qnv @0x15e7 (EXT27 stub today, target 28:0x2e2 - G2
; stub-debt). PARKED (G2 literal-debt 1): the PoseReset PTR32 @0x15f5
; (27:0x1698 = PSR1698.OBJ's @PoseReset$qn8PoseNode - same-seg, a
; bound lcall would TLINK-rewrite to 90 0e e8; the old OBJ's
; @PoseReset$qnv EXTRN is DROPPED per the session-13 EXTDEF-migration
; law - it only ever reached the EXT27 stub).
; The 1E37h store @0x15d7 is a LITERAL both sides (target carries no
; record - the GE160C &entry[2] stamp law).
; PUBLIC: @PoseCtor$qn8PoseNode (the old OBJ's spelling verbatim).
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @BaseInit$qnv:FAR
        EXTRN   @ListCtor$qnv:FAR
        EXTRN   _PoseMethods:NEAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @PoseCtor$qn8PoseNode
        ASSUME  cs:SEG27

@PoseCtor$qn8PoseNode:
        mov     ax, DGROUP             ; 0x1594 b8 +st2@0x1595
        inc     bp                     ; 0x1597
        push    bp                     ; 0x1598
        mov     bp, sp                 ; 0x1599
        push    ds                     ; 0x159b
        mov     ds, ax                 ; 0x159c
        xor     ax, ax                 ; 0x159e
        call    FAR PTR F_CHKSTK@      ; 0x15a0 9a +st3@0x15a1
        cmp     dword ptr [bp+6], 0    ; 0x15a5 66 83 7e 06 00
        jne     L15C0                  ; 0x15aa 75 14
        push    2Bh                    ; 0x15ac 6a 2b
        call    FAR PTR @FarAlloc$qus  ; 0x15ae 9a +st3@0x15af
        add     sp, 2                  ; 0x15b3 83 c4 02 (NOT pop cx)
        mov     word ptr [bp+8], dx    ; 0x15b6
        mov     word ptr [bp+6], ax    ; 0x15b9
        or      ax, dx                 ; 0x15bc 0b c2 (the or-test)
        je      L15FC                  ; 0x15be 74 3c
L15C0:
        push    word ptr [bp+8]        ; 0x15c0
        push    word ptr [bp+6]        ; 0x15c3
        call    FAR PTR @BaseInit$qnv  ; 0x15c6 9a +st3@0x15c7 (stub; target 29:0x18d0)
        add     sp, 4                  ; 0x15cb
        les     bx, [bp+6]             ; 0x15ce
        mov     word ptr es:[bx+2], OFFSET _PoseMethods ; 0x15d1 26 c7 47 02 +st@0x15d5 (27:0x1e2f)
        mov     word ptr es:[bx], 1E37h ; 0x15d7 26 c7 07 37 1e (literal both sides)
        mov     ax, word ptr [bp+6]    ; 0x15dc 8b 46 06
        add     ax, 5                  ; 0x15df 05 05 00 (the GE160CT 05-form)
        push    word ptr [bp+8]        ; 0x15e2
        push    ax                     ; 0x15e5
        call    FAR PTR @ListCtor$qnv  ; 0x15e6 9a +st3@0x15e7 (stub; target 28:0x2e2)
        add     sp, 4                  ; 0x15eb
        push    word ptr [bp+8]        ; 0x15ee
        push    word ptr [bp+6]        ; 0x15f1
        db      09Ah, 0FFh, 0FFh, 000h, 000h ; 0x15f4 lcall 27:0x1698 @PoseReset PARKED (target PTR32; G2 literal-debt row)
        add     sp, 4                  ; 0x15f9
L15FC:
        inc     dword ptr ss:[0010h]   ; 0x15fc 66 36 ff 06 10 00 (ss-prefix law)
        mov     dx, word ptr [bp+8]    ; 0x1602
        mov     ax, word ptr [bp+6]    ; 0x1605
        pop     ds                     ; 0x1608
        pop     bp                     ; 0x1609
        dec     bp                     ; 0x160a
        retf                           ; 0x160b cb
SEG27   ENDS
        END
