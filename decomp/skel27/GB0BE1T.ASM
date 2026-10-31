; GB0BE1T.ASM - TASM ladder cell 5: the MenuEntry unlink
; [0x0be1,0x0c18) 55 B of MAIN16.DLL seg 27 (session-11 stragglers).
; Replaces the BCC GB0BE1.OBJ (52 B, the -3).
;
; THE -3 (one fused-dword site): the render pushed the far pair
; {es:[bx+0x46], es:[bx+0x44]} as ONE 66 26 ff 77 44 dword push; the
; target uses two word pushes (8 B). Same class as GB0C18's two sites.
;
; RECORDS (3 in target): EMITTED 3 - sel DGROUP @0xbe2, chkstk @0xbee,
; @PopupRemove45 (45,0x9a8) @0xc0d. The ds:[0x4f52]/[0x4f50] absolute
; pushes carry NO records (near-abs DGROUP cells, the header's law).
;
; PUBLIC: @MenuEntryUnlink$qn13MENUENTRYNODE (old spelling).
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   @PopupRemove45$qnvlus:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @MenuEntryUnlink$qn13MENUENTRYNODE
        ASSUME  cs:SEG27

@MenuEntryUnlink$qn13MENUENTRYNODE:
        mov     ax, DGROUP             ; 0x0be1 b8 +st2@0x0be2
        inc     bp                     ; 0x0be4
        push    bp                     ; 0x0be5
        mov     bp, sp                 ; 0x0be6
        push    ds                     ; 0x0be8
        mov     ds, ax                 ; 0x0be9
        xor     ax, ax                 ; 0x0beb (frame 0)
        call    FAR PTR F_CHKSTK@      ; 0x0bed 9a +st3@0x0bee
        les     bx, [bp+6]             ; 0x0bf2 c4 5e 06
        push    word ptr es:[bx+48h]   ; 0x0bf5 26 ff 77 48
        les     bx, [bp+6]             ; 0x0bf9
        push    word ptr es:[bx+46h]   ; 0x0bfc 26 ff 77 46
        push    word ptr es:[bx+44h]   ; 0x0c00 26 ff 77 44
        push    word ptr ds:[04F52h]   ; 0x0c04 ff 36 52 4f
        push    word ptr ds:[04F50h]   ; 0x0c08 ff 36 50 4f
        call    FAR PTR @PopupRemove45$qnvlus ; 0x0c0c +st3@0x0c0d
        add     sp, 0Ah                ; 0x0c11
        pop     ds                     ; 0x0c14
        pop     bp                     ; 0x0c15
        dec     bp                     ; 0x0c16
        retf                          ; 0x0c17 cb

SEG27   ENDS
        END
