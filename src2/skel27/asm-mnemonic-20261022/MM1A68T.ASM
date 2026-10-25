; MM1A68T.ASM - TASM ladder cell 8: MenuMode [0x1a68,0x1ae2) 122 B
; of MAIN16.DLL seg 27 (session 12). Replaces the BCC MM1A68.OBJ
; (114 B + wrong bytes: fused-dword pushes, three wrong struct
; offsets, les-elisions).
;
; RECORDS (2): sel DGROUP @0x1a69, chkstk @0x1a75 - both EMITTED.
; The two lcall es:[bx+0x238/0x23c] are INDIRECT (APIV table, no
; records). EXTRN: F_CHKSTK@ only. PUBLIC:
; @MenuMode$qn8PoseNodeuc (old spelling).
        .386

        EXTRN   F_CHKSTK@:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @MenuMode$qn8PoseNodeuc
        ASSUME  cs:SEG27

@MenuMode$qn8PoseNodeuc:
        mov     ax, DGROUP             ; 0x1a68 b8 +st2@0x1a69
        inc     bp                     ; 0x1a6b
        push    bp                     ; 0x1a6c
        mov     bp, sp                 ; 0x1a6d
        push    ds                     ; 0x1a6f
        mov     ds, ax                 ; 0x1a70
        xor     ax, ax                 ; 0x1a72 (frame 0)
        call    FAR PTR F_CHKSTK@      ; 0x1a74 9a +st3@0x1a75
        les     bx, [bp+6]             ; 0x1a79 c4 5e 06
        cmp     dword ptr es:[bx+15h], 0 ; 0x1a7c 66 26 83 7f 15 00
        je      MMEND                  ; 0x1a82 74 50
        cmp     byte ptr [bp+0Ah], 0   ; 0x1a84 80 7e 0a 00
        je      MMELSE                 ; 0x1a88 74 23
        les     bx, [bp+6]             ; 0x1a8a
        cmp     byte ptr es:[bx+4], 0  ; 0x1a8d 26 80 7f 04 00
        jne     MMELSE                 ; 0x1a92 75 19
        les     bx, [bp+6]             ; 0x1a94
        push    word ptr es:[bx+17h]   ; 0x1a97 26 ff 77 17
        push    word ptr es:[bx+15h]   ; 0x1a9b 26 ff 77 15
        les     bx, ds:[04F0Ch]        ; 0x1a9f c4 1e 0c 4f (APIV)
        call    DWORD PTR es:[bx+238h] ; 0x1aa3 26 ff 9f 38 02
        add     sp, 4                  ; 0x1aa8
        jmp     MMEND                  ; 0x1aab eb 27
MMELSE: les     bx, [bp+6]             ; 0x1aad
        cmp     byte ptr es:[bx+4], 0  ; 0x1ab0
        je      MMEND                  ; 0x1ab5 74 1d
        cmp     byte ptr [bp+0Ah], 0   ; 0x1ab7
        jne     MMEND                  ; 0x1abb 75 17
        les     bx, [bp+6]             ; 0x1abd
        push    word ptr es:[bx+17h]   ; 0x1ac0
        push    word ptr es:[bx+15h]   ; 0x1ac4
        les     bx, ds:[04F0Ch]        ; 0x1ac8
        call    DWORD PTR es:[bx+23Ch] ; 0x1acc 26 ff 9f 3c 02
        add     sp, 4                  ; 0x1ad1
MMEND:  les     bx, [bp+6]             ; 0x1ad4
        mov     al, byte ptr [bp+0Ah]  ; 0x1ad7 8a 46 0a
        mov     byte ptr es:[bx+4], al ; 0x1ada 26 88 47 04
        pop     ds                     ; 0x1ade
        pop     bp                     ; 0x1adf
        dec     bp                     ; 0x1ae0
        retf                          ; 0x1ae1 cb

SEG27   ENDS
        END
