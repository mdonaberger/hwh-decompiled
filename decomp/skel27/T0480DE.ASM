; T0480DE.ASM - MAIN16 ord-39 FN1 [0x0048,0x00de) = 150 B: the
; classlib EntryState ladder (armed-entry fn 1), DB-verbatim period TASM
; (ticket 003-task-ord39, org run 20261022-1903, session 20). WIRED
; 20261022 (ticket 006-task-megawire).
;
; THE ARMED-ENTRY LAW (cell-proven, T25C294): entry b8 ff ff (mov ax,
; 0ffffh; st2 -> (57,0x2944) at the operand, imm-literal debt) + 45 55
; 8b ec 1e 8e d8 (1E frame); epilogue 1f 5d 4d cb. This fn also carries
; the block-load pair: mov ax,0ffffh (st2 -> (39,0x0000), the HEAD48
; block base) + mov bx,0ffffh (st5 -> (39,0x002a), the block anchor)
; + lcall (55,0x0000) - the ord-55 head fragment (typeinfo store); no
; provider exists yet, raw + debt row.
;
; FIXUP LEDGER (9 in-span + 1 seam rider): EMITTED 5 - @Op1_4106$qnv
; @0x0056 (the registering lcall), @EntryInit10$qnvt1 @0x0076/0x009e,
; @EntryQuery$qnvt1 @0x008e, @EntryRelease$qnvus @0x00ba (real seg-34
; classlib names; wired precedent TU1137). DEBT 4 - armed st2 (57);
; ST2-IMM (39,0x0000) @0x005b; ST5-IMM (39,0x002a) @0x005e (straddles
; into the 9a at 0x0060 - render raw); 9a (55,0x0000) @0x0061.
; SEAM RIDER 1 - the HEAD48 st5 @0x0046 span completes at [0x0048,0x004a)
; (these first two bytes are its segment half at load; the armed mov
; renders B8 FF on disk). Near caller: none (far entries only).
;
; PARITY: start 0x0048 even, 150 B, end 0x00de even; SEGDEF WORD (the odd-start law - TLINK pads WORD segdefs to even).
        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @EntryInit10$qnvt1:FAR
        EXTRN   @EntryQuery$qnvt1:FAR
        EXTRN   @EntryRelease$qnvus:FAR

SEG39C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG39C

FN0048:
                                        ; 0x0048 armed entry (b8 ff ff + 45 55 8b ec 1e 8e d8; e8-called class)
        DB 0B8h, 0FFh, 0FFh                      ; 0x0048 mov ax, 0xffff | st2@0x0049 armed-mov imm-literal debt (57,0x2944) 
        DB 45h                                   ; 0x004b inc bp
        DB 55h                                   ; 0x004c push bp
        DB 8Bh, 0ECh                             ; 0x004d mov bp, sp
        DB 1Eh                                   ; 0x004f push ds
        DB 8Eh, 0D8h                             ; 0x0050 mov ds, ax
        DB 0B8h, 2Eh, 00h                        ; 0x0052 mov ax, 0x2e
        CALL    FAR PTR @Op1_4106$qnv          ; 0x0055 9a +st3@0x0056 -> (1,0x4106) EMITTED
        DB 0B8h, 0FFh, 0FFh                      ; 0x005a mov ax, 0xffff | st2@0x005b ST2-RAW self debt (39,0x0), G2 rebind
        DB 0BBh, 0FFh, 0FFh                      ; 0x005d mov bx, 0xffff | st5@0x005e ST5-RAW chain debt (39,0x2a) self ancho
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x0060 lcall 0, 0xffff | st3@0x0061 9a/data debt (55,0x0) @Op55_0$qnv - pr
        DB 0C7h, 46h, 0DCh, 06h, 00h             ; 0x0065 mov word ptr [bp - 0x24], 6
        DB 0FFh, 76h, 0Ch                        ; 0x006a push word ptr [bp + 0xc]
        DB 0FFh, 76h, 0Ah                        ; 0x006d push word ptr [bp + 0xa]
        DB 16h                                   ; 0x0070 push ss
        DB 8Dh, 46h, 0EEh                        ; 0x0071 lea ax, [bp - 0x12]
        DB 50h                                   ; 0x0074 push ax
        CALL    FAR PTR @EntryInit10$qnvt1     ; 0x0075 9a +st3@0x0076 -> (34,0xfa8) EMITTED
        DB 83h, 0C4h, 08h                        ; 0x007a add sp, 8
        DB 0C7h, 46h, 0DCh, 0Eh, 00h             ; 0x007d mov word ptr [bp - 0x24], 0xe
        DB 0FFh, 76h, 10h                        ; 0x0082 push word ptr [bp + 0x10]
        DB 0FFh, 76h, 0Eh                        ; 0x0085 push word ptr [bp + 0xe]
        DB 16h                                   ; 0x0088 push ss
        DB 8Dh, 46h, 0EEh                        ; 0x0089 lea ax, [bp - 0x12]
        DB 50h                                   ; 0x008c push ax
        CALL    FAR PTR @EntryQuery$qnvt1      ; 0x008d 9a +st3@0x008e -> (34,0x1486) EMITTED
        DB 83h, 0C4h, 08h                        ; 0x0092 add sp, 8
        DB 52h                                   ; 0x0095 push dx
        DB 50h                                   ; 0x0096 push ax
        DB 0FFh, 76h, 08h                        ; 0x0097 push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x009a push word ptr [bp + 6]
        CALL    FAR PTR @EntryInit10$qnvt1     ; 0x009d 9a +st3@0x009e -> (34,0xfa8) EMITTED
        DB 83h, 0C4h, 08h                        ; 0x00a2 add sp, 8
        DB 8Bh, 56h, 08h                         ; 0x00a5 mov dx, word ptr [bp + 8]
        DB 8Bh, 46h, 06h                         ; 0x00a8 mov ax, word ptr [bp + 6]
        DB 0C7h, 46h, 0DCh, 16h, 00h             ; 0x00ab mov word ptr [bp - 0x24], 0x16
        DB 52h                                   ; 0x00b0 push dx
        DB 50h                                   ; 0x00b1 push ax
        DB 6Ah, 02h                              ; 0x00b2 push 2
        DB 16h                                   ; 0x00b4 push ss
        DB 8Dh, 46h, 0EEh                        ; 0x00b5 lea ax, [bp - 0x12]
        DB 50h                                   ; 0x00b8 push ax
        CALL    FAR PTR @EntryRelease$qnvus    ; 0x00b9 9a +st3@0x00ba -> (34,0xf3c) EMITTED
        DB 83h, 0C4h, 06h                        ; 0x00be add sp, 6
        DB 0C7h, 46h, 0DCh, 0Eh, 00h             ; 0x00c1 mov word ptr [bp - 0x24], 0xe
        DB 83h, 46h, 0EAh, 04h                   ; 0x00c6 add word ptr [bp - 0x16], 4
        DB 83h, 56h, 0ECh, 00h                   ; 0x00ca adc word ptr [bp - 0x14], 0
        DB 8Bh, 46h, 0D0h                        ; 0x00ce mov ax, word ptr [bp - 0x30]
        DB 36h, 0A3h, 14h, 00h                   ; 0x00d1 mov word ptr ss:[0x14], ax
        DB 58h                                   ; 0x00d5 pop ax
        DB 5Ah                                   ; 0x00d6 pop dx
        DB 8Dh, 66h, 0FEh                        ; 0x00d7 lea sp, [bp - 2]
        DB 1Fh                                   ; 0x00da pop ds
        DB 5Dh                                   ; 0x00db pop bp
        DB 4Dh                                   ; 0x00dc dec bp
        DB 0CBh                                  ; 0x00dd retf 

SEG39C  ENDS
        END
