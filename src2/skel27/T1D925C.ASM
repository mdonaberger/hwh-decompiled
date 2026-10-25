; T1D925C.ASM - MAIN16 ord-39 FN3 [0x01d9,0x025c) = 131 B: the
; 2-word-arg + node EntryState ladder (armed-entry fn 3), DB-verbatim
; period TASM (ticket 003-task-ord39, org run 20261022-1903). WIRED
; 20261022 (ticket 006-task-megawire).
;
; FIXUP LEDGER (7 in-span + 1 seam rider): EMITTED 2 - @Op1_4106$qnv
; @0x01e7, @EntryRelease$qnvus @0x0238. DEBT 5 - armed st2 (57,0x2944)
; @0x01da; ST2-IMM (39,0x0000) @0x01ec + ST5-IMM (39,0x01c3) @0x01ef
; (block-load pair); 9a (55,0x0000) @0x01f2; 9a (34,0x0e42) @0x0207.
; SEAM RIDER 1 - T19D1D9's st5 @0x01d7 completes at [0x01d9,0x01db).
; Zero-record near call e8 @0x021d -> 0x0048 (FN0048).
;
; PARITY: start 0x01d9 ODD, 131 B, end 0x025c even; SEGDEF BYTE (the odd-start law - TLINK pads WORD segdefs to even).
        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @EntryRelease$qnvus:FAR

SEG39C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG39C

FN01D9:
                                        ; 0x01d9 armed entry (b8 ff ff + 45 55 8b ec 1e 8e d8; e8-called class)
        DB 0B8h, 0FFh, 0FFh                      ; 0x01d9 mov ax, 0xffff | st2@0x01da armed-mov imm-literal debt (57,0x2944) 
        DB 45h                                   ; 0x01dc inc bp
        DB 55h                                   ; 0x01dd push bp
        DB 8Bh, 0ECh                             ; 0x01de mov bp, sp
        DB 1Eh                                   ; 0x01e0 push ds
        DB 8Eh, 0D8h                             ; 0x01e1 mov ds, ax
        DB 0B8h, 2Eh, 00h                        ; 0x01e3 mov ax, 0x2e
        CALL    FAR PTR @Op1_4106$qnv          ; 0x01e6 9a +st3@0x01e7 -> (1,0x4106) EMITTED
        DB 0B8h, 0FFh, 0FFh                      ; 0x01eb mov ax, 0xffff | st2@0x01ec ST2-RAW self debt (39,0x0), G2 rebind
        DB 0BBh, 0FFh, 0FFh                      ; 0x01ee mov bx, 0xffff | st5@0x01ef ST5-RAW chain debt (39,0x1c3) self anch
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x01f1 lcall 0, 0xffff | st3@0x01f2 9a/data debt (55,0x0) @Op55_0$qnv - pr
        DB 0C7h, 46h, 0DCh, 06h, 00h             ; 0x01f6 mov word ptr [bp - 0x24], 6
        DB 0FFh, 76h, 10h                        ; 0x01fb push word ptr [bp + 0x10]
        DB 0FFh, 76h, 0Eh                        ; 0x01fe push word ptr [bp + 0xe]
        DB 16h                                   ; 0x0201 push ss
        DB 8Dh, 46h, 0EEh                        ; 0x0202 lea ax, [bp - 0x12]
        DB 50h                                   ; 0x0205 push ax
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x0206 lcall 0, 0xffff | st3@0x0207 9a/data debt (34,0x0e42) @Op34_e42$qnv
        DB 83h, 0C4h, 08h                        ; 0x020b add sp, 8
        DB 52h                                   ; 0x020e push dx
        DB 50h                                   ; 0x020f push ax
        DB 0FFh, 76h, 0Ch                        ; 0x0210 push word ptr [bp + 0xc]
        DB 0FFh, 76h, 0Ah                        ; 0x0213 push word ptr [bp + 0xa]
        DB 0FFh, 76h, 08h                        ; 0x0216 push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x0219 push word ptr [bp + 6]
        DB 0Eh                                   ; 0x021c push cs
        DB 0E8h, 28h, 0FEh                       ; 0x021d call 0x48
        DB 83h, 0C4h, 0Ch                        ; 0x0220 add sp, 0xc
        DB 8Bh, 56h, 08h                         ; 0x0223 mov dx, word ptr [bp + 8]
        DB 8Bh, 46h, 06h                         ; 0x0226 mov ax, word ptr [bp + 6]
        DB 0C7h, 46h, 0DCh, 0Eh, 00h             ; 0x0229 mov word ptr [bp - 0x24], 0xe
        DB 52h                                   ; 0x022e push dx
        DB 50h                                   ; 0x022f push ax
        DB 6Ah, 02h                              ; 0x0230 push 2
        DB 16h                                   ; 0x0232 push ss
        DB 8Dh, 46h, 0EEh                        ; 0x0233 lea ax, [bp - 0x12]
        DB 50h                                   ; 0x0236 push ax
        CALL    FAR PTR @EntryRelease$qnvus    ; 0x0237 9a +st3@0x0238 -> (34,0xf3c) EMITTED
        DB 83h, 0C4h, 06h                        ; 0x023c add sp, 6
        DB 0C7h, 46h, 0DCh, 06h, 00h             ; 0x023f mov word ptr [bp - 0x24], 6
        DB 83h, 46h, 0EAh, 04h                   ; 0x0244 add word ptr [bp - 0x16], 4
        DB 83h, 56h, 0ECh, 00h                   ; 0x0248 adc word ptr [bp - 0x14], 0
        DB 8Bh, 46h, 0D0h                        ; 0x024c mov ax, word ptr [bp - 0x30]
        DB 36h, 0A3h, 14h, 00h                   ; 0x024f mov word ptr ss:[0x14], ax
        DB 58h                                   ; 0x0253 pop ax
        DB 5Ah                                   ; 0x0254 pop dx
        DB 8Dh, 66h, 0FEh                        ; 0x0255 lea sp, [bp - 2]
        DB 1Fh                                   ; 0x0258 pop ds
        DB 5Dh                                   ; 0x0259 pop bp
        DB 4Dh                                   ; 0x025a dec bp
        DB 0CBh                                  ; 0x025b retf 

SEG39C  ENDS
        END
