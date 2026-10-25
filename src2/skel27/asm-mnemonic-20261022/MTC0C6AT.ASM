; MTC0C6AT.ASM - TASM ladder cell 10: EntryMatches
; [0x0c6a,0x0cc2) 88 B of MAIN16.DLL seg 27 (session-13 residuals).
; Replaces the BCC MTC0C6A.OBJ (84 B; the -4 = the fused-dword push
; [0x0c86: 66 26 ff 77 44 vs the target's two word pushes 26 ff 77 46
; + 26 ff 77 44] and the epilogue [target lea sp,[bp-2] vs the render's
; pop cx / pop cx]).
;
; RECORDS (3 in target): EMITTED 3 - st2 DGROUP @0x0c6b (`mov ax,
; DGROUP`), chkstk @0x0c78 (seg1:0x4106), @EntryBoundedGet (0x0c8f ->
; seg12:0x0bb1). PUBLIC: @EntryMatches$qn13MenuEntryNodell (old
; spelling). EH: NONE (zone trio-free, records carry no EH classes).
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   @EntryBoundedGet$qlus:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @EntryMatches$qn13MenuEntryNodell
        ASSUME  cs:SEG27

@EntryMatches$qn13MenuEntryNodell:
        mov     ax, DGROUP             ; 0x0c6a b8 +st2@0x0c6b
        inc     bp                     ; 0x0c6d
        push    bp                     ; 0x0c6e
        mov     bp, sp                 ; 0x0c6f
        push    ds                     ; 0x0c71
        mov     ds, ax                 ; 0x0c72
        mov     ax, 4                  ; 0x0c74 (frame 4: [bp-6..bp-3])
        call    FAR PTR F_CHKSTK@      ; 0x0c77 9a +st3@0x0c78
        les     bx, [bp+6]             ; 0x0c7c c4 5e 06
        push    word ptr es:[bx+48h]   ; 0x0c7f 26 ff 77 48
        les     bx, [bp+6]             ; 0x0c83
        push    word ptr es:[bx+46h]   ; 0x0c86 26 ff 77 46 (NOT fused)
        push    word ptr es:[bx+44h]   ; 0x0c8a 26 ff 77 44
        call    FAR PTR @EntryBoundedGet$qlus ; 0x0c8e +st3@0x0c8f
        add     sp, 6                  ; 0x0c93
        mov     word ptr [bp-4], dx    ; 0x0c96 89 56 fc
        mov     word ptr [bp-6], ax    ; 0x0c99 89 46 fa
        les     bx, [bp+6]             ; 0x0c9c
        mov     eax, dword ptr es:[bx+44h] ; 0x0c9f 66 26 8b 47 44
        cmp     eax, dword ptr [bp+0Eh] ; 0x0ca4 66 3b 46 0e
        jne     EMNO                   ; 0x0ca8 75 0f
        mov     eax, dword ptr [bp+0Ah] ; 0x0caa 66 8b 46 0a
        cmp     eax, dword ptr [bp-6]  ; 0x0cae 66 3b 46 fa
        jne     EMNO                   ; 0x0cb2 75 05
        mov     ax, 1                  ; 0x0cb4
        jmp     EMOUT                  ; 0x0cb7 eb 02
EMNO:   xor     ax, ax                 ; 0x0cb9 33 c0
EMOUT:  lea     sp, [bp-2]             ; 0x0cbb 8d 66 fe (NOT pop cx x2)
        pop     ds                     ; 0x0cbe
        pop     bp                     ; 0x0cbf
        dec     bp                     ; 0x0cc0
        retf                          ; 0x0cc1 cb

SEG27   ENDS
        END
