; GB07E5T.ASM - TASM ladder cell 4: the MenuEntry dtor [0x07e5,0x084d)
; 104 B of MAIN16.DLL seg 27 (ticket: session-11 stragglers, org run
; 20261022-0500). Replaces the BCC GB07E5.OBJ (92 B, the -12).
;
; THE -12 (render classes the compiler cannot emit):
;   - the si-save prologue/epilogue (push si / mov si,[bp+a] / pop si)
;   - the ss:-prefixed dec dword [0x10] (the render dropped the 36)
;   - the two stamped-vt word stores vs the fused dword store
;   - test si,1 (the render re-derived the flag test differently)
;
; RECORDS (6 in target): EMITTED 4 - sel DGROUP @0x7e6, chkstk @0x7f2,
;   @MenuCleanup9 (9,0xa50) @0x82d, @FarFree (1,0x3f7a) @0x841.
;   LITERAL 2 - sel (27,0x0dd4) @0x80e/0x81c (the stamped-vt selector
;   halves beside the 0xddc/0xe38 offsets; the 0xdd4 module has no
;   public yet - the GC0CDAT precedent, G2 ledger).
;
; PUBLIC: @MenuEntryDtor$qnvus (old PUBDEF spelling). EXTRNs = the
; old EXTDEF surface minus F_CHKSTK@ stays: @MenuCleanup9$qnvus,
; @FarFree$qnv, F_CHKSTK@.
;
; .386 + USE16 (the 66-prefix cmp/dec forms). 104 B even, no pad.
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   @MenuCleanup9$qnvus:FAR
        EXTRN   @FarFree$qnv:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @MenuEntryDtor$qnvus
        ASSUME  cs:SEG27

@MenuEntryDtor$qnvus:
        mov     ax, DGROUP             ; 0x07e5 b8 +st2@0x07e6
        inc     bp                     ; 0x07e8
        push    bp                     ; 0x07e9
        mov     bp, sp                 ; 0x07ea
        push    ds                     ; 0x07ec
        mov     ds, ax                 ; 0x07ed
        xor     ax, ax                 ; 0x07ef 33 c0 (frame 0)
        call    FAR PTR F_CHKSTK@      ; 0x07f1 9a +st3@0x07f2
        push    si                     ; 0x07f6 56
        mov     si, word ptr [bp+0Ah]  ; 0x07f7 8b 76 0a (the flag)
        dec     dword ptr ss:[0010h]   ; 0x07fa 66 36 ff 0e 10 00
        cmp     dword ptr [bp+6], 0    ; 0x0800 66 83 7e 06 00
        je      GBDEND                 ; 0x0805 74 41
        les     bx, [bp+6]             ; 0x0807 c4 5e 06
        mov     word ptr es:[bx+2], 0  ; 0x080a (sel 27:0xdd4 - literal)
        mov     word ptr es:[bx], 0DDCh ; 0x0810 26 c7 07 dc 0d
        les     bx, [bp+6]             ; 0x0815
        mov     word ptr es:[bx+1Ah], 0 ; 0x0818 (sel 27:0xdd4 - literal)
        mov     word ptr es:[bx+18h], 0E38h ; 0x081e 26 c7 47 18 38 0e
        push    0                      ; 0x0824 6a 00
        push    word ptr [bp+8]        ; 0x0826
        push    word ptr [bp+6]        ; 0x0829
        call    FAR PTR @MenuCleanup9$qnvus ; 0x082c +st3@0x082d
        add     sp, 6                  ; 0x0831
        test    si, 1                  ; 0x0834 f7 c6 01 00
        je      GBDEND                 ; 0x0838 74 0e
        push    word ptr [bp+8]        ; 0x083a
        push    word ptr [bp+6]        ; 0x083d
        call    FAR PTR @FarFree$qnv   ; 0x0840 +st3@0x0841
        add     sp, 4                  ; 0x0845
GBDEND: pop     si                     ; 0x0848 5e
        pop     ds                     ; 0x0849
        pop     bp                     ; 0x084a
        dec     bp                     ; 0x084b
        retf                          ; 0x084c cb

SEG27   ENDS
        END
