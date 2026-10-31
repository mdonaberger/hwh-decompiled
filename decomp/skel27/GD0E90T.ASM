; GD0E90T.ASM - the GD0E90 ladder cell: the unit-3 zone [0x0e44,0x10a4)
; = 608 B of MAIN16.DLL seg 27, authored as period TASM (ticket
; 001-slow-ga04c4-family, 2026-10-22). Replaces the BCC -Vs GD0E90.OBJ
; (610 B) at its S27CUT slot; the +2 overshoot closes.
;
; STRUCTURE: the GA48T zone's byte-twin with a 4-B dtor-pointer head cell
; (verified: init3/initlist3/initkey3 are BYTE-IDENTICAL to the proven
; GA48T fns modulo fixup sites):
;   [0x0e44,0x0e48)   4 B  DD FAR PTR @MenuEntryDtor (st3 EMITTED; the
;                          DT27 cross-seg law)
;   [0x0e48,0x0e90)  72 B  module block (3 TD cells + tail + 3 chains;
;                          the trio SEG cell points at 0x0e48 = GDTD1)
;   [0x0e90,0x0f26) 150 B  MenuEntryInit3
;   [0x0f26,0x0f62)  60 B  mid-block
;   [0x0f62,0x0fe5) 131 B  MenuEntryInitList3
;   [0x0fe5,0x1021)  60 B  mid-block
;   [0x1021,0x10a4) 131 B  MenuEntryInitKey3
;
; RECORDS (40 in target): EMITTED 21 = the DD cell + st2 DGROUP x3 +
;   st2 SELF x3 + st3 chkstk x3 + st3 ___InitExceptBlocks x3 + st3 seg34
;   x8 + st3 @EntryBoundedGet? no - seg34 set only. DEBT 19 = st5 self
;   x10 + st3 seg4 TD x9. [001-r1: the 3 st2 DGROUP rows RESTORED to
;   literal b8 ff ff - image law L9; records re-filed -> EMITTED 18].
;
; PUBLICS/EXTRNs: the GD0E90.OBJ spellings; .386 + USE16. 608 B even.
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @EntryInit10$qnvt1:FAR
        EXTRN   @EntryQuery$qnvt1:FAR
        EXTRN   @EntryRelease$qnvus:FAR
        EXTRN   @TextListInit$qnvt1:FAR
        EXTRN   @MenuEntryDtor$qnvus:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @MenuEntryInit3$qnvt1t1
        PUBLIC  @MenuEntryInitList3$qnvt1t1
        PUBLIC  @MenuEntryInitKey3$qnvt1t1
        ASSUME  cs:SEG27
GDBLK LABEL WORD
; -- the dtor-pointer cell [0x0e44,0x0e48) (st3 EMITTED)
        DD  FAR PTR @MenuEntryDtor$qnvus
GDTD1:
; -- module block [0x0e48,0x0e90) 72 B (TD cells + tail + chains; st5/st3-seg4 DEBT)
        DB 0FFh, 0FFh, 000h, 000h, 004h, 000h   ; 0x0e48 [st3 t1=4 t2=0x2908 DEBT]
        DB 0EEh, 0FFh, 000h, 000h, 000h, 000h   ; 0x0e4e
        DB 000h, 000h, 0FFh, 0FFh, 000h, 000h   ; 0x0e54 [st3 t1=4 t2=0x294a DEBT]
        DB 094h, 000h, 006h, 000h, 000h, 000h   ; 0x0e5a
        DB 000h, 000h, 000h, 000h, 0FFh, 0FFh   ; 0x0e60 [st3 t1=4 t2=0x294a DEBT]
        DB 000h, 000h, 0B4h, 000h, 006h, 000h   ; 0x0e66
        DB 000h, 000h, 000h, 000h, 000h, 000h   ; 0x0e6c
        DB 000h, 000h, 000h, 000h, 0D0h, 0FFh   ; 0x0e72
        DB 000h, 000h, 005h, 000h, 000h, 000h   ; 0x0e78
        DB 0FFh, 0FFh, 006h, 000h, 005h, 000h   ; 0x0e7e [st5 t1=27 t2=0x0e48 DEBT]
        DB 004h, 000h, 0FFh, 0FFh, 00Eh, 000h   ; 0x0e84 [st5 t1=27 t2=0x0e56 DEBT]
        DB 005h, 000h, 004h, 000h, 0FFh, 0FFh   ; 0x0e8a [st5 t1=27 t2=0x0e64 DEBT]
@MenuEntryInit3$qnvt1t1:
        DB      0B8h,0FFh,0FFh                          ; 0x0e90 armed-mov imm-literal debt (57,0x1f94) RESTORED 001-r1 (image law: the mov form renders LEDATA b8 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        inc     bp                                   ; 0x0e93
        push    bp                                   ; 0x0e94
        mov     bp, sp                               ; 0x0e95
        push    ds                                   ; 0x0e97
        mov     ds, ax                               ; 0x0e98
        mov     ax, 2Eh                              ; 0x0e9a
        call    FAR PTR F_CHKSTK@                    ; 0x0e9d +st3 t1=1 t2=0x4106
        mov     ax, SEG GDTD1                        ; 0x0ea2 +st2 SELF ->0x0e48
; 0x0ea5 DEBT: mov bx, 0xffff [st5 t1=27 t2=0x0e72]
        DB 0BBh, 0FFh, 0FFh   ; 0x0ea5 [st5 t1=27 t2=0x0e72 DEBT]
        call    FAR PTR ___InitExceptBlocks          ; 0x0ea8 +st3 t1=55 t2=0x0000
        mov     word ptr [bp-24h], 6                 ; 0x0ead
        push    word ptr [bp+0Ch]                    ; 0x0eb2
        push    word ptr [bp+0Ah]                    ; 0x0eb5
        push    ss                                   ; 0x0eb8
        lea     ax, [bp-12h]                         ; 0x0eb9
        push    ax                                   ; 0x0ebc
        call    FAR PTR @EntryInit10$qnvt1           ; 0x0ebd +st3 t1=34 t2=0x0fa8
        add     sp, 8                                ; 0x0ec2
        mov     word ptr [bp-24h], 0Eh               ; 0x0ec5
        push    word ptr [bp+10h]                    ; 0x0eca
        push    word ptr [bp+0Eh]                    ; 0x0ecd
        push    ss                                   ; 0x0ed0
        lea     ax, [bp-12h]                         ; 0x0ed1
        push    ax                                   ; 0x0ed4
        call    FAR PTR @EntryQuery$qnvt1            ; 0x0ed5 +st3 t1=34 t2=0x1486
        add     sp, 8                                ; 0x0eda
        push    dx                                   ; 0x0edd
        push    ax                                   ; 0x0ede
        push    word ptr [bp+8]                      ; 0x0edf
        push    word ptr [bp+6]                      ; 0x0ee2
        call    FAR PTR @EntryInit10$qnvt1           ; 0x0ee5 +st3 t1=34 t2=0x0fa8
        add     sp, 8                                ; 0x0eea
        mov     dx, word ptr [bp+8]                  ; 0x0eed
        mov     ax, word ptr [bp+6]                  ; 0x0ef0
        mov     word ptr [bp-24h], 16h               ; 0x0ef3
        push    dx                                   ; 0x0ef8
        push    ax                                   ; 0x0ef9
        push    2                                    ; 0x0efa
        push    ss                                   ; 0x0efc
        lea     ax, [bp-12h]                         ; 0x0efd
        push    ax                                   ; 0x0f00
        call    FAR PTR @EntryRelease$qnvus          ; 0x0f01 +st3 t1=34 t2=0x0f3c
        add     sp, 6                                ; 0x0f06
        mov     word ptr [bp-24h], 0Eh               ; 0x0f09
        add     word ptr [bp-16h], 4                 ; 0x0f0e
        adc     word ptr [bp-14h], 0                 ; 0x0f12
        mov     ax, word ptr [bp-30h]                ; 0x0f16
        mov     word ptr ss:[0014h], ax              ; 0x0f19
        pop     ax                                   ; 0x0f1d
        pop     dx                                   ; 0x0f1e
        lea     sp, [bp-2]                           ; 0x0f1f
        pop     ds                                   ; 0x0f22
        pop     bp                                   ; 0x0f23
        dec     bp                                   ; 0x0f24
        retf                                         ; 0x0f25
GDB2:
; -- block [0x0f26,0x0f62) 60 B
        DB 0FFh, 0FFh, 000h, 000h, 004h, 000h   ; 0x0f26 [st3 t1=4 t2=0x2908 DEBT]
        DB 0EEh, 0FFh, 000h, 000h, 0FFh, 0FFh   ; 0x0f2c [st3 t1=4 t2=0x294a DEBT]
        DB 000h, 000h, 094h, 000h, 006h, 000h   ; 0x0f32
        DB 000h, 000h, 000h, 000h, 000h, 000h   ; 0x0f38
        DB 0FFh, 0FFh, 000h, 000h, 0B4h, 000h   ; 0x0f3e [st3 t1=4 t2=0x294a DEBT]
        DB 006h, 000h, 000h, 000h, 000h, 000h   ; 0x0f44
        DB 000h, 000h, 000h, 000h, 000h, 000h   ; 0x0f4a
        DB 0D0h, 0FFh, 000h, 000h, 005h, 000h   ; 0x0f50
        DB 000h, 000h, 0FFh, 0FFh, 006h, 000h   ; 0x0f56 [st5 t1=27 t2=0x0f26 DEBT]
        DB 005h, 000h, 004h, 000h, 0FFh, 0FFh   ; 0x0f5c [st5 t1=27 t2=0x0f3e DEBT]
@MenuEntryInitList3$qnvt1t1:
        DB      0B8h,0FFh,0FFh                          ; 0x0f62 armed-mov imm-literal debt (57,0x1f94) RESTORED 001-r1 (image law; record re-filed to the G2 ledger)
        inc     bp                                   ; 0x0f65
        push    bp                                   ; 0x0f66
        mov     bp, sp                               ; 0x0f67
        push    ds                                   ; 0x0f69
        mov     ds, ax                               ; 0x0f6a
        mov     ax, 2Eh                              ; 0x0f6c
        call    FAR PTR F_CHKSTK@                    ; 0x0f6f +st3 t1=1 t2=0x4106
        mov     ax, SEG GDTD1                        ; 0x0f74 +st2 SELF ->0x0e48
; 0x0f77 DEBT: mov bx, 0xffff [st5 t1=27 t2=0x0f4c]
        DB 0BBh, 0FFh, 0FFh   ; 0x0f77 [st5 t1=27 t2=0x0f4c DEBT]
        call    FAR PTR ___InitExceptBlocks          ; 0x0f7a +st3 t1=55 t2=0x0000
        mov     word ptr [bp-24h], 6                 ; 0x0f7f
        push    word ptr [bp+10h]                    ; 0x0f84
        push    word ptr [bp+0Eh]                    ; 0x0f87
        push    word ptr [bp+0Ch]                    ; 0x0f8a
        push    word ptr [bp+0Ah]                    ; 0x0f8d
        push    ss                                   ; 0x0f90
        lea     ax, [bp-12h]                         ; 0x0f91
        push    ax                                   ; 0x0f94
        call    FAR PTR @TextListInit$qnvt1          ; 0x0f95 +st3 t1=34 t2=0x0e42
        add     sp, 8                                ; 0x0f9a
        push    dx                                   ; 0x0f9d
        push    ax                                   ; 0x0f9e
        push    word ptr [bp+8]                      ; 0x0f9f
        push    word ptr [bp+6]                      ; 0x0fa2
        push    cs                                   ; 0x0fa5
        call    NEAR PTR @MenuEntryInit3$qnvt1t1     ; 0x0fa6
        add     sp, 0Ch                              ; 0x0fa9
        mov     dx, word ptr [bp+8]                  ; 0x0fac
        mov     ax, word ptr [bp+6]                  ; 0x0faf
        mov     word ptr [bp-24h], 0Eh               ; 0x0fb2
        push    dx                                   ; 0x0fb7
        push    ax                                   ; 0x0fb8
        push    2                                    ; 0x0fb9
        push    ss                                   ; 0x0fbb
        lea     ax, [bp-12h]                         ; 0x0fbc
        push    ax                                   ; 0x0fbf
        call    FAR PTR @EntryRelease$qnvus          ; 0x0fc0 +st3 t1=34 t2=0x0f3c
        add     sp, 6                                ; 0x0fc5
        mov     word ptr [bp-24h], 6                 ; 0x0fc8
        add     word ptr [bp-16h], 4                 ; 0x0fcd
        adc     word ptr [bp-14h], 0                 ; 0x0fd1
        mov     ax, word ptr [bp-30h]                ; 0x0fd5
        mov     word ptr ss:[0014h], ax              ; 0x0fd8
        pop     ax                                   ; 0x0fdc
        pop     dx                                   ; 0x0fdd
        lea     sp, [bp-2]                           ; 0x0fde
        pop     ds                                   ; 0x0fe1
        pop     bp                                   ; 0x0fe2
        dec     bp                                   ; 0x0fe3
        retf                                         ; 0x0fe4
GDB3:
; -- block [0x0fe5,0x1021) 60 B
        DB 0FFh, 0FFh, 000h, 000h, 004h, 000h   ; 0x0fe5 [st3 t1=4 t2=0x2908 DEBT]
        DB 0EEh, 0FFh, 000h, 000h, 0FFh, 0FFh   ; 0x0feb [st3 t1=4 t2=0x294a DEBT]
        DB 000h, 000h, 094h, 000h, 006h, 000h   ; 0x0ff1
        DB 000h, 000h, 000h, 000h, 000h, 000h   ; 0x0ff7
        DB 0FFh, 0FFh, 000h, 000h, 0B4h, 000h   ; 0x0ffd [st3 t1=4 t2=0x294a DEBT]
        DB 006h, 000h, 000h, 000h, 000h, 000h   ; 0x1003
        DB 000h, 000h, 000h, 000h, 000h, 000h   ; 0x1009
        DB 0D0h, 0FFh, 000h, 000h, 005h, 000h   ; 0x100f
        DB 000h, 000h, 0FFh, 0FFh, 006h, 000h   ; 0x1015 [st5 t1=27 t2=0x0fe5 DEBT]
        DB 005h, 000h, 004h, 000h, 0FFh, 0FFh   ; 0x101b [st5 t1=27 t2=0x0ffd DEBT]
@MenuEntryInitKey3$qnvt1t1:
        DB      0B8h,0FFh,0FFh                          ; 0x1021 armed-mov imm-literal debt (57,0x1f94) RESTORED 001-r1 (image law; record re-filed to the G2 ledger)
        inc     bp                                   ; 0x1024
        push    bp                                   ; 0x1025
        mov     bp, sp                               ; 0x1026
        push    ds                                   ; 0x1028
        mov     ds, ax                               ; 0x1029
        mov     ax, 2Eh                              ; 0x102b
        call    FAR PTR F_CHKSTK@                    ; 0x102e +st3 t1=1 t2=0x4106
        mov     ax, SEG GDTD1                        ; 0x1033 +st2 SELF ->0x0e48
; 0x1036 DEBT: mov bx, 0xffff [st5 t1=27 t2=0x100b]
        DB 0BBh, 0FFh, 0FFh   ; 0x1036 [st5 t1=27 t2=0x100b DEBT]
        call    FAR PTR ___InitExceptBlocks          ; 0x1039 +st3 t1=55 t2=0x0000
        mov     word ptr [bp-24h], 6                 ; 0x103e
        push    word ptr [bp+10h]                    ; 0x1043
        push    word ptr [bp+0Eh]                    ; 0x1046
        push    ss                                   ; 0x1049
        lea     ax, [bp-12h]                         ; 0x104a
        push    ax                                   ; 0x104d
        call    FAR PTR @TextListInit$qnvt1          ; 0x104e +st3 t1=34 t2=0x0e42
        add     sp, 8                                ; 0x1053
        push    dx                                   ; 0x1056
        push    ax                                   ; 0x1057
        push    word ptr [bp+0Ch]                    ; 0x1058
        push    word ptr [bp+0Ah]                    ; 0x105b
        push    word ptr [bp+8]                      ; 0x105e
        push    word ptr [bp+6]                      ; 0x1061
        push    cs                                   ; 0x1064
        call    NEAR PTR @MenuEntryInit3$qnvt1t1     ; 0x1065
        add     sp, 0Ch                              ; 0x1068
        mov     dx, word ptr [bp+8]                  ; 0x106b
        mov     ax, word ptr [bp+6]                  ; 0x106e
        mov     word ptr [bp-24h], 0Eh               ; 0x1071
        push    dx                                   ; 0x1076
        push    ax                                   ; 0x1077
        push    2                                    ; 0x1078
        push    ss                                   ; 0x107a
        lea     ax, [bp-12h]                         ; 0x107b
        push    ax                                   ; 0x107e
        call    FAR PTR @EntryRelease$qnvus          ; 0x107f +st3 t1=34 t2=0x0f3c
        add     sp, 6                                ; 0x1084
        mov     word ptr [bp-24h], 6                 ; 0x1087
        add     word ptr [bp-16h], 4                 ; 0x108c
        adc     word ptr [bp-14h], 0                 ; 0x1090
        mov     ax, word ptr [bp-30h]                ; 0x1094
        mov     word ptr ss:[0014h], ax              ; 0x1097
        pop     ax                                   ; 0x109b
        pop     dx                                   ; 0x109c
        lea     sp, [bp-2]                           ; 0x109d
        pop     ds                                   ; 0x10a0
        pop     bp                                   ; 0x10a1
        dec     bp                                   ; 0x10a2
        retf                                         ; 0x10a3

SEG27   ENDS
        END
