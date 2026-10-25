; GE160CT.ASM - TASM ladder cell 7: PoseCreateE [0x160c,0x1698) 140 B
; of MAIN16.DLL seg 27 (session-11 stragglers). Replaces the BCC
; GE160C.OBJ (137 B, the -3).
;
; THE -3 (render classes): add sp,2 vs pop cx; or ax,dx null test vs
; the 66 83 dword cmp; the two stamped-vt word stores vs the fused
; dword store; the MISSING ss: prefix on inc dword [0x10]; and the
; 0x14/0x15 arg-slot byte (a source-level off-by-one in the render).
;
; RECORDS (8 in target): EMITTED 7 - sel DGROUP @0x160d, chkstk @0x1619,
; @FarAlloc (1,0x404a) @0x1627, @BaseInit (29,0x18d0) @0x163f,
; @ListOpen28 (28,0x2e2) @0x165f, @PoseReset (27,0x1698) @0x166d
; (in-seg far to the NEXT fn - EXT27A scaffold today), @MenuAppendAll
; (27,0x17c7 = MAA17C7) @0x1681. LITERAL 1 - sel (27,0x1e37) @0x164d
; (the in-band vt selector; seg-27 vt region unlanded, G2 ledger).
;
; PUBLIC: @PoseCreateE$qnvusus (old spelling).
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @BaseInit$qnv:FAR
        EXTRN   @ListOpen28$qnv:FAR
        EXTRN   @PoseReset$qnv:FAR
        EXTRN   @MenuAppendAll$qnvusus:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @PoseCreateE$qnvusus
        ASSUME  cs:SEG27

@PoseCreateE$qnvusus:
        mov     ax, DGROUP             ; 0x160c b8 +st2@0x160d
        inc     bp                     ; 0x160f
        push    bp                     ; 0x1610
        mov     bp, sp                 ; 0x1611
        push    ds                     ; 0x1613
        mov     ds, ax                 ; 0x1614
        xor     ax, ax                 ; 0x1616 (frame 0)
        call    FAR PTR F_CHKSTK@      ; 0x1618 9a +st3@0x1619
        cmp     dword ptr [bp+6], 0    ; 0x161d 66 83 7e 06 00
        jne     GELIVE                 ; 0x1622 75 14
        push    2Bh                    ; 0x1624 6a 2b (43)
        call    FAR PTR @FarAlloc$qus  ; 0x1626 +st3@0x1627
        add     sp, 2                  ; 0x162b
        mov     word ptr [bp+8], dx    ; 0x162e
        mov     word ptr [bp+6], ax    ; 0x1631
        or      ax, dx                 ; 0x1634 0b c2
        je      GELRET                 ; 0x1636 74 50
GELIVE: push    word ptr [bp+8]        ; 0x1638
        push    word ptr [bp+6]        ; 0x163b
        call    FAR PTR @BaseInit$qnv  ; 0x163e +st3@0x163f
        add     sp, 4                  ; 0x1643
        les     bx, [bp+6]             ; 0x1646
        mov     word ptr es:[bx+2], 0  ; 0x1649 (sel 27:0x1e37 - literal)
        mov     word ptr es:[bx], 1E37h ; 0x164f 26 c7 07 37 1e
        mov     ax, word ptr [bp+6]    ; 0x1654
        add     ax, 5                  ; 0x1657 05 05 00
        push    word ptr [bp+8]        ; 0x165a
        push    ax                     ; 0x165d
        call    FAR PTR @ListOpen28$qnv ; 0x165e +st3@0x165f
        add     sp, 4                  ; 0x1663
        push    word ptr [bp+8]        ; 0x1666
        push    word ptr [bp+6]        ; 0x1669
        call    FAR PTR @PoseReset$qnv ; 0x166c +st3@0x166d
        add     sp, 4                  ; 0x1671
        push    word ptr [bp+0Ch]      ; 0x1674
        push    word ptr [bp+0Ah]      ; 0x1677
        push    word ptr [bp+8]        ; 0x167a
        push    word ptr [bp+6]        ; 0x167d
        call    FAR PTR @MenuAppendAll$qnvusus ; 0x1680 +st3@0x1681
        add     sp, 8                  ; 0x1685
GELRET: inc     dword ptr ss:[0010h]   ; 0x1688 66 36 ff 06 10 00
        mov     dx, word ptr [bp+8]    ; 0x168e
        mov     ax, word ptr [bp+6]    ; 0x1691
        pop     ds                     ; 0x1694
        pop     bp                     ; 0x1695
        dec     bp                     ; 0x1696
        retf                          ; 0x1697 cb

SEG27   ENDS
        END
