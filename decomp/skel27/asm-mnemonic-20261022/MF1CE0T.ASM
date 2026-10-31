; MF1CE0T.ASM - TASM ladder cell 10: MenuFind [0x1ce0,0x1d7b) 155 B
; of MAIN16.DLL seg 27 (session 12). Replaces the BCC MF1CE0.OBJ
; (149 B + wrong bytes: the inline early-exit tail vs the render's
; jmp-to-shared-tail, three 1-B opcode/disp errors).
;
; RECORDS (4): sel DGROUP @0x1ce1, chkstk @0x1cee,
; @RefArrayFetch (24,0xec1) @0x1d16, @Fstrcmp (1,0xef4) @0x1d41 -
; all EMITTED. EXTRNs = old EXTDEF surface. PUBLIC:
; @MenuFind$qn8PoseNodenc (old spelling).
;
; The loop: si index, movsx eax compare against es:[bx+9] dword
; count, two lcalls per iteration, early exit returns si.
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   @RefArrayFetch$qnvl:FAR
        EXTRN   @Fstrcmp$qnct1:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @MenuFind$qn8PoseNodenc
        ASSUME  cs:SEG27

@MenuFind$qn8PoseNodenc:
        mov     ax, DGROUP             ; 0x1ce0 b8 +st2@0x1ce1
        inc     bp                     ; 0x1ce3
        push    bp                     ; 0x1ce4
        mov     bp, sp                 ; 0x1ce5
        push    ds                     ; 0x1ce7
        mov     ds, ax                 ; 0x1ce8
        mov     ax, 10h                ; 0x1cea frame 0x10
        call    FAR PTR F_CHKSTK@      ; 0x1ced 9a +st3@0x1cee
        push    si                     ; 0x1cf2 56
        xor     si, si                 ; 0x1cf3 33 f6
        jmp     MFTOP                  ; 0x1cf5 eb 6b
MFBODY: mov     eax, dword ptr [bp+0Ah] ; 0x1cf7 66 8b 46 0a
        mov     dword ptr [bp-6], eax  ; 0x1cfb 66 89 46 fa
        movsx   eax, si                ; 0x1cff 66 0f bf c6
        mov     dword ptr [bp-0Ah], eax ; 0x1d03 66 89 46 f6
        push    dword ptr [bp-0Ah]     ; 0x1d07 66 ff 76 f6
        mov     ax, word ptr [bp+6]    ; 0x1d0b
        add     ax, 5                  ; 0x1d0e 05 05 00
        push    word ptr [bp+8]        ; 0x1d11
        push    ax                     ; 0x1d14
        call    FAR PTR @RefArrayFetch$qnvl ; 0x1d15 +st3@0x1d16
        add     sp, 8                  ; 0x1d1a
        mov     word ptr [bp-0Ch], dx  ; 0x1d1d 89 56 f4
        mov     word ptr [bp-0Eh], ax  ; 0x1d20 89 46 f2
        les     bx, [bp-6]             ; 0x1d23 c4 5e fa
        mov     eax, dword ptr es:[bx+8] ; 0x1d26 66 26 8b 47 08
        mov     dword ptr [bp-12h], eax ; 0x1d2b 66 89 46 ee
        push    word ptr [bp-10h]      ; 0x1d2f ff 76 f0
        push    word ptr [bp-12h]      ; 0x1d32 ff 76 ee
        les     bx, [bp-0Eh]           ; 0x1d35 c4 5e f2
        push    word ptr es:[bx+0Ah]   ; 0x1d38 26 ff 77 0a
        push    word ptr es:[bx+8]     ; 0x1d3c 26 ff 77 08
        call    FAR PTR @Fstrcmp$qnct1 ; 0x1d40 +st3@0x1d41
        add     sp, 8                  ; 0x1d45
        or      ax, ax                 ; 0x1d48 0b c0
        jne     MFZERO                 ; 0x1d4a 75 05
        mov     ax, 1                  ; 0x1d4c b8 01 00
        jmp     MFTEST                 ; 0x1d4f eb 02
MFZERO: xor     ax, ax                 ; 0x1d51 33 c0
MFTEST: or      al, al                 ; 0x1d53 0a c0
        je      MFNEXT                 ; 0x1d55 74 0a
        mov     ax, si                 ; 0x1d57 8b c6 (the early exit)
        pop     si                     ; 0x1d59 5e
        lea     sp, [bp-2]             ; 0x1d5a 8d 66 fe
        pop     ds                     ; 0x1d5d
        pop     bp                     ; 0x1d5e
        dec     bp                     ; 0x1d5f
        retf                          ; 0x1d60 cb
MFNEXT: inc     si                     ; 0x1d61 46
MFTOP:  movsx   eax, si                ; 0x1d62 66 0f bf c6
        les     bx, [bp+6]             ; 0x1d66 c4 5e 06
        cmp     eax, dword ptr es:[bx+9] ; 0x1d69 66 26 3b 47 09
        jb      MFBODY                 ; 0x1d6e 72 87
        mov     ax, 0FFFFh             ; 0x1d70 b8 ff ff
        pop     si                     ; 0x1d73 5e
        lea     sp, [bp-2]             ; 0x1d74 8d 66 fe
        pop     ds                     ; 0x1d77
        pop     bp                     ; 0x1d78
        dec     bp                     ; 0x1d79
        retf                          ; 0x1d7a cb

SEG27   ENDS
        END
