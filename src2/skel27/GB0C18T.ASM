; GB0C18T.ASM - TASM ladder cell 6: the MenuEntry unlink+hide
; [0x0c18,0x0c6a) 82 B of MAIN16.DLL seg 27 (session-11 stragglers).
; Replaces the BCC GB0C18.OBJ (76 B, the -6 = two fused-dword sites).
;
; RECORDS (5 in target): EMITTED 5 - sel DGROUP @0xc19, chkstk @0xc25,
; @PopupRemove45 (45,0x9a8) @0xc44, @PopupHideThing44 (44,0x2b79)
; @0xc5f. Near-abs ds:[0x4f52]/[0x4f50] pushes carry no records.
;
; PUBLIC: @MenuEntryUnlinkHide$qn13MENUENTRYNODE (old spelling).
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   @PopupRemove45$qnvlus:FAR
        EXTRN   @PopupHideThing44$qnvl:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @MenuEntryUnlinkHide$qn13MENUENTRYNODE
        ASSUME  cs:SEG27

@MenuEntryUnlinkHide$qn13MENUENTRYNODE:
        DB      0B8h,0FFh,0FFh                          ; 0x0c18 armed-mov imm-literal debt (57,0x1f74) RESTORED 001-r1 (image law: the mov form renders LEDATA b8 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        inc     bp                     ; 0x0c1b
        push    bp                     ; 0x0c1c
        mov     bp, sp                 ; 0x0c1d
        push    ds                     ; 0x0c1f
        mov     ds, ax                 ; 0x0c20
        xor     ax, ax                 ; 0x0c22 (frame 0)
        call    FAR PTR F_CHKSTK@      ; 0x0c24 9a +st3@0x0c25
        les     bx, [bp+6]             ; 0x0c29 c4 5e 06
        push    word ptr es:[bx+48h]   ; 0x0c2c 26 ff 77 48
        les     bx, [bp+6]             ; 0x0c30
        push    word ptr es:[bx+46h]   ; 0x0c33 26 ff 77 46
        push    word ptr es:[bx+44h]   ; 0x0c37 26 ff 77 44
        push    word ptr ds:[04F52h]   ; 0x0c3b ff 36 52 4f
        push    word ptr ds:[04F50h]   ; 0x0c3f ff 36 50 4f
        call    FAR PTR @PopupRemove45$qnvlus ; 0x0c43 +st3@0x0c44
        add     sp, 0Ah                ; 0x0c48
        les     bx, [bp+6]             ; 0x0c4b
        push    word ptr es:[bx+46h]   ; 0x0c4e 26 ff 77 46
        push    word ptr es:[bx+44h]   ; 0x0c52 26 ff 77 44
        push    word ptr ds:[04F52h]   ; 0x0c56
        push    word ptr ds:[04F50h]   ; 0x0c5a
        call    FAR PTR @PopupHideThing44$qnvl ; 0x0c5e +st3@0x0c5f
        add     sp, 8                  ; 0x0c63
        pop     ds                     ; 0x0c66
        pop     bp                     ; 0x0c67
        dec     bp                     ; 0x0c68
        retf                          ; 0x0c69 cb

SEG27   ENDS
        END
