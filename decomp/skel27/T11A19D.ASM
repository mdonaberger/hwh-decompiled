; T11A19D.ASM - MAIN16 ord-39 FN2 [0x011a,0x019d) = 131 B: the
; 4-word-arg EntryState ladder (armed-entry fn 2), DB-verbatim period
; TASM (ticket 003-task-ord39, org run 20261022-1903). WIRED 20261022 (ticket 006-task-megawire).
;
; FIXUP LEDGER (7 in-span + 1 seam rider): EMITTED 2 - @Op1_4106$qnv
; @0x0128, @EntryRelease$qnvus @0x0179. DEBT 5 - armed st2 (57,0x2944)
; @0x011b; ST2-IMM (39,0x0000) @0x012d + ST5-IMM (39,0x0104) @0x0130
; (the block-load pair, straddles into the 9a at 0x0132); 9a (55,0x0000)
; @0x0133; 9a (34,0x0e42) @0x014e. SEAM RIDER 1 - T0DE11A's st5
; @0x0118 completes at [0x011a,0x011c). Zero-record near call e8 @0x015e
; -> 0x0048 (FN0048; TLINK-resolved, intra-segment).
;
; PARITY: start 0x011a even, 131 B, end 0x019d ODD; SEGDEF WORD (the odd-start law - TLINK pads WORD segdefs to even).
        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @EntryRelease$qnvus:FAR

SEG39C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG39C

FN011A:
                                        ; 0x011a armed entry (b8 ff ff + 45 55 8b ec 1e 8e d8; e8-called class)
        DB 0B8h, 0FFh, 0FFh                      ; 0x011a mov ax, 0xffff | st2@0x011b armed-mov imm-literal debt (57,0x2944) 
        DB 45h                                   ; 0x011d inc bp
        DB 55h                                   ; 0x011e push bp
        DB 8Bh, 0ECh                             ; 0x011f mov bp, sp
        DB 1Eh                                   ; 0x0121 push ds
        DB 8Eh, 0D8h                             ; 0x0122 mov ds, ax
        DB 0B8h, 2Eh, 00h                        ; 0x0124 mov ax, 0x2e
        CALL    FAR PTR @Op1_4106$qnv          ; 0x0127 9a +st3@0x0128 -> (1,0x4106) EMITTED
        DB 0B8h, 0FFh, 0FFh                      ; 0x012c mov ax, 0xffff | st2@0x012d ST2-RAW self debt (39,0x0), G2 rebind
        DB 0BBh, 0FFh, 0FFh                      ; 0x012f mov bx, 0xffff | st5@0x0130 ST5-RAW chain debt (39,0x104) self anch
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x0132 lcall 0, 0xffff | st3@0x0133 9a/data debt (55,0x0) @Op55_0$qnv - pr
        DB 0C7h, 46h, 0DCh, 06h, 00h             ; 0x0137 mov word ptr [bp - 0x24], 6
        DB 0FFh, 76h, 10h                        ; 0x013c push word ptr [bp + 0x10]
        DB 0FFh, 76h, 0Eh                        ; 0x013f push word ptr [bp + 0xe]
        DB 0FFh, 76h, 0Ch                        ; 0x0142 push word ptr [bp + 0xc]
        DB 0FFh, 76h, 0Ah                        ; 0x0145 push word ptr [bp + 0xa]
        DB 16h                                   ; 0x0148 push ss
        DB 8Dh, 46h, 0EEh                        ; 0x0149 lea ax, [bp - 0x12]
        DB 50h                                   ; 0x014c push ax
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x014d lcall 0, 0xffff | st3@0x014e 9a/data debt (34,0x0e42) @Op34_e42$qnv
        DB 83h, 0C4h, 08h                        ; 0x0152 add sp, 8
        DB 52h                                   ; 0x0155 push dx
        DB 50h                                   ; 0x0156 push ax
        DB 0FFh, 76h, 08h                        ; 0x0157 push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x015a push word ptr [bp + 6]
        DB 0Eh                                   ; 0x015d push cs
        DB 0E8h, 0E7h, 0FEh                      ; 0x015e call 0x48
        DB 83h, 0C4h, 0Ch                        ; 0x0161 add sp, 0xc
        DB 8Bh, 56h, 08h                         ; 0x0164 mov dx, word ptr [bp + 8]
        DB 8Bh, 46h, 06h                         ; 0x0167 mov ax, word ptr [bp + 6]
        DB 0C7h, 46h, 0DCh, 0Eh, 00h             ; 0x016a mov word ptr [bp - 0x24], 0xe
        DB 52h                                   ; 0x016f push dx
        DB 50h                                   ; 0x0170 push ax
        DB 6Ah, 02h                              ; 0x0171 push 2
        DB 16h                                   ; 0x0173 push ss
        DB 8Dh, 46h, 0EEh                        ; 0x0174 lea ax, [bp - 0x12]
        DB 50h                                   ; 0x0177 push ax
        CALL    FAR PTR @EntryRelease$qnvus    ; 0x0178 9a +st3@0x0179 -> (34,0xf3c) EMITTED
        DB 83h, 0C4h, 06h                        ; 0x017d add sp, 6
        DB 0C7h, 46h, 0DCh, 06h, 00h             ; 0x0180 mov word ptr [bp - 0x24], 6
        DB 83h, 46h, 0EAh, 04h                   ; 0x0185 add word ptr [bp - 0x16], 4
        DB 83h, 56h, 0ECh, 00h                   ; 0x0189 adc word ptr [bp - 0x14], 0
        DB 8Bh, 46h, 0D0h                        ; 0x018d mov ax, word ptr [bp - 0x30]
        DB 36h, 0A3h, 14h, 00h                   ; 0x0190 mov word ptr ss:[0x14], ax
        DB 58h                                   ; 0x0194 pop ax
        DB 5Ah                                   ; 0x0195 pop dx
        DB 8Dh, 66h, 0FEh                        ; 0x0196 lea sp, [bp - 2]
        DB 1Fh                                   ; 0x0199 pop ds
        DB 5Dh                                   ; 0x019a pop bp
        DB 4Dh                                   ; 0x019b dec bp
        DB 0CBh                                  ; 0x019c retf 

SEG39C  ENDS
        END
