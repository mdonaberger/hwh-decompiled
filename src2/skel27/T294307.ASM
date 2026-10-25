; T294307.ASM - MAIN16 ord-39 FN5 [0x0294,0x0307) = 115 B: the
; node ctor/dispatch member (armed-entry fn 5), DB-verbatim period TASM
; (ticket 003-task-ord39, org run 20261022-1903). WIRED 20261022 (ticket 006-task-megawire).
;
; FIXUP LEDGER (5 records): EMITTED 1 - @Op1_4106$qnv @0x02a1. DEBT 4 -
; armed st2 (57,0x2944) @0x0295; 9a (1,0x402a) @0x02af (the 28-B node
; alloc class; EXT1 unlanded); 9a (7,0x025c) @0x02d0; ST2-SELF-DATA
; (39,0x0790) @0x02de (the es:[bx+2] vtable-slot store; the es:[bx]=0x798
; store beside it is LITERAL, no record). Raw literals: les [004F0Ch] +
; the far dispatch lcall es:[bx+400h] (block-38 API table, raw-DS class,
; no records). Trailing near-entry frame: 8b 56 08 / 8b 46 06 + 1f 5d 4d
; cb. The 66-prefixed inc dword ss:[0010h] counter is the TUEB26-class
; 66-form.
;
; PARITY: start 0x0294 even, 115 B, end 0x0307 ODD; SEGDEF WORD (the odd-start law - TLINK pads WORD segdefs to even).
        .286

        EXTRN   @Op1_4106$qnv:FAR

SEG39C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG39C

FN0294:
                                        ; 0x0294 armed entry (b8 ff ff + 45 55 8b ec 1e 8e d8; e8-called class)
        DB 0B8h, 0FFh, 0FFh                      ; 0x0294 mov ax, 0xffff | st2@0x0295 armed-mov imm-literal debt (57,0x2944) 
        DB 45h                                   ; 0x0297 inc bp
        DB 55h                                   ; 0x0298 push bp
        DB 8Bh, 0ECh                             ; 0x0299 mov bp, sp
        DB 1Eh                                   ; 0x029b push ds
        DB 8Eh, 0D8h                             ; 0x029c mov ds, ax
        DB 33h, 0C0h                             ; 0x029e xor ax, ax
        CALL    FAR PTR @Op1_4106$qnv          ; 0x02a0 9a +st3@0x02a1 -> (1,0x4106) EMITTED
        DB 66h, 83h, 7Eh, 06h, 00h               ; 0x02a5 cmp dword ptr [bp + 6], 0
        DB 75h, 14h                              ; 0x02aa jne 0x2c0
        DB 6Ah, 1Ch                              ; 0x02ac push 0x1c
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x02ae lcall 0, 0xffff | st3@0x02af 9a debt (1,0x402a) @Op1_402a$qnv EXT1 
        DB 83h, 0C4h, 02h                        ; 0x02b3 add sp, 2
        DB 89h, 56h, 08h                         ; 0x02b6 mov word ptr [bp + 8], dx
        DB 89h, 46h, 06h                         ; 0x02b9 mov word ptr [bp + 6], ax
        DB 0Bh, 0C2h                             ; 0x02bc or ax, dx
        DB 74h, 37h                              ; 0x02be je 0x2f7
        DB 6Ah, 0FFh                             ; 0x02c0 push -1
        DB 6Ah, 02h                              ; 0x02c2 push 2
        DB 6Ah, 01h                              ; 0x02c4 push 1
        DB 0FFh, 76h, 0Ah                        ; 0x02c6 push word ptr [bp + 0xa]
        DB 0FFh, 76h, 08h                        ; 0x02c9 push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x02cc push word ptr [bp + 6]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x02cf lcall 0, 0xffff | st3@0x02d0 9a/data debt (7,0x025c) @Op7_25c$qnv
        DB 83h, 0C4h, 0Ch                        ; 0x02d4 add sp, 0xc
        DB 0C4h, 5Eh, 06h                        ; 0x02d7 les bx, ptr [bp + 6]
        DB 26h, 0C7h, 47h, 02h, 00h, 00h         ; 0x02da mov word ptr es:[bx + 2], 0 | st2@0x02de ST2-RAW self debt (39,0x79
        DB 26h, 0C7h, 07h, 98h, 07h              ; 0x02e0 mov word ptr es:[bx], 0x798
        DB 0C4h, 5Eh, 06h                        ; 0x02e5 les bx, ptr [bp + 6]
        DB 26h, 0C7h, 47h, 06h, 0Fh, 00h         ; 0x02e8 mov word ptr es:[bx + 6], 0xf
        DB 0C4h, 5Eh, 06h                        ; 0x02ee les bx, ptr [bp + 6]
        DB 26h, 0C7h, 47h, 08h, 0Dh, 00h         ; 0x02f1 mov word ptr es:[bx + 8], 0xd
        DB 66h, 36h, 0FFh, 06h, 10h, 00h         ; 0x02f7 inc dword ptr ss:[0x10]
        DB 8Bh, 56h, 08h                         ; 0x02fd mov dx, word ptr [bp + 8]
        DB 8Bh, 46h, 06h                         ; 0x0300 mov ax, word ptr [bp + 6]
        DB 1Fh                                   ; 0x0303 pop ds
        DB 5Dh                                   ; 0x0304 pop bp
        DB 4Dh                                   ; 0x0305 dec bp
        DB 0CBh                                  ; 0x0306 retf 

SEG39C  ENDS
        END
