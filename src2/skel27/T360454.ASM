; T360454.ASM - MAIN16 ord-39 FN7 [0x0360,0x0454) = 244 B: the
; child-walk member (armed-entry fn 7; a RUN_TAIL far-entry target
; (39,0x0360)), DB-verbatim period TASM (ticket 003-task-ord39, org run
; 20261022-1903). WIRED 20261022 (ticket 006-task-megawire).
;
; FIXUP LEDGER (8 records): EMITTED 1 - @Op1_4106$qnv @0x036e. DEBT 7 -
; armed st2 (57,0x2944) @0x0361; 9a (7,0x0584) @0x03af; 9a (38,0x094c)
; @0x03d0; 9a (38,0x0914) @0x03e5; 9a (38,0x15be) @0x03f9; 9a (7,0x0461)
; @0x040e; 9a (7,0x0520) @0x042c. Raw literals: mov byte [005088h],0,
; les [004F50h] (the eax dword fetch 66 26 8b 47 6a), push 02949h, les
; [004F58h]/[004F0Ch] + the es:[bx+400h] dispatch (the FN025C API shape).
; Zero-record near call e8 @0x0442 -> 0x05a8 (FN05A8) via the 90 0e
; push-cs idiom.
;
; PARITY: start 0x0360 even, 244 B, end 0x0454 even; SEGDEF WORD (the odd-start law - TLINK pads WORD segdefs to even).
        .286

        EXTRN   @Op1_4106$qnv:FAR

; wiring 20261022 (ticket 006-task-megawire): the tail far-entry table's
; SELF row (39,0x0360) re-binds to this public at G2 cutover; zero bytes
        PUBLIC  FN0360

SEG39C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG39C

FN0360:
                                        ; 0x0360 armed entry (b8 ff ff + 45 55 8b ec 1e 8e d8; e8-called class)
        DB 0B8h, 0FFh, 0FFh                      ; 0x0360 mov ax, 0xffff | st2@0x0361 armed-mov imm-literal debt (57,0x2944) 
        DB 45h                                   ; 0x0363 inc bp
        DB 55h                                   ; 0x0364 push bp
        DB 8Bh, 0ECh                             ; 0x0365 mov bp, sp
        DB 1Eh                                   ; 0x0367 push ds
        DB 8Eh, 0D8h                             ; 0x0368 mov ds, ax
        DB 0B8h, 08h, 00h                        ; 0x036a mov ax, 8
        CALL    FAR PTR @Op1_4106$qnv          ; 0x036d 9a +st3@0x036e -> (1,0x4106) EMITTED
        DB 56h                                   ; 0x0372 push si
        DB 57h                                   ; 0x0373 push di
        DB 0C6h, 06h, 88h, 50h, 00h              ; 0x0374 mov byte ptr [0x5088], 0
        DB 0C4h, 1Eh, 50h, 4Fh                   ; 0x0379 les bx, ptr [0x4f50]
        DB 66h, 26h, 8Bh, 47h, 6Ah               ; 0x037d mov eax, dword ptr es:[bx + 0x6a]
        DB 66h, 89h, 46h, 0FAh                   ; 0x0382 mov dword ptr [bp - 6], eax
        DB 1Eh                                   ; 0x0386 push ds
        DB 68h, 49h, 29h                         ; 0x0387 push 0x2949
        DB 6Ah, 03h                              ; 0x038a push 3
        DB 0C4h, 1Eh, 58h, 4Fh                   ; 0x038c les bx, ptr [0x4f58]
        DB 26h, 0FFh, 77h, 14h                   ; 0x0390 push word ptr es:[bx + 0x14]
        DB 26h, 0FFh, 77h, 12h                   ; 0x0394 push word ptr es:[bx + 0x12]
        DB 0C4h, 1Eh, 0Ch, 4Fh                   ; 0x0398 les bx, ptr [0x4f0c]
        DB 26h, 0FFh, 9Fh, 00h, 04h              ; 0x039c lcall es:[bx + 0x400]
        DB 83h, 0C4h, 0Ah                        ; 0x03a1 add sp, 0xa
        DB 6Ah, 00h                              ; 0x03a4 push 0
        DB 6Ah, 03h                              ; 0x03a6 push 3
        DB 0FFh, 76h, 08h                        ; 0x03a8 push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x03ab push word ptr [bp + 6]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x03ae lcall 0, 0xffff | st3@0x03af 9a/data debt (7,0x0584) @Op7_584$qnv
        DB 83h, 0C4h, 08h                        ; 0x03b3 add sp, 8
        DB 0C4h, 5Eh, 06h                        ; 0x03b6 les bx, ptr [bp + 6]
        DB 26h, 0C7h, 47h, 1Ah, 0FFh, 0FFh       ; 0x03b9 mov word ptr es:[bx + 0x1a], 0xffff
        DB 0C4h, 5Eh, 06h                        ; 0x03bf les bx, ptr [bp + 6]
        DB 0A1h, 8Ah, 50h                        ; 0x03c2 mov ax, word ptr [0x508a]
        DB 26h, 89h, 47h, 16h                    ; 0x03c5 mov word ptr es:[bx + 0x16], ax
        DB 0FFh, 76h, 0FCh                       ; 0x03c9 push word ptr [bp - 4]
        DB 0FFh, 76h, 0FAh                       ; 0x03cc push word ptr [bp - 6]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x03cf lcall 0, 0xffff | st3@0x03d0 9a debt (38,0x094c) @Op38_94c$qnv
        DB 83h, 0C4h, 04h                        ; 0x03d4 add sp, 4
        DB 8Bh, 0F8h                             ; 0x03d7 mov di, ax
        DB 33h, 0F6h                             ; 0x03d9 xor si, si
        DB 0EBh, 39h                             ; 0x03db jmp 0x416
        DB 56h                                   ; 0x03dd push si
        DB 0FFh, 76h, 0FCh                       ; 0x03de push word ptr [bp - 4]
        DB 0FFh, 76h, 0FAh                       ; 0x03e1 push word ptr [bp - 6]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x03e4 lcall 0, 0xffff | st3@0x03e5 9a debt (38,0x0914) @Op38_914$qnv
        DB 83h, 0C4h, 06h                        ; 0x03e9 add sp, 6
        DB 89h, 56h, 0F8h                        ; 0x03ec mov word ptr [bp - 8], dx
        DB 89h, 46h, 0F6h                        ; 0x03ef mov word ptr [bp - 0xa], ax
        DB 0FFh, 76h, 0F8h                       ; 0x03f2 push word ptr [bp - 8]
        DB 0FFh, 76h, 0F6h                       ; 0x03f5 push word ptr [bp - 0xa]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x03f8 lcall 0, 0xffff | st3@0x03f9 9a debt (38,0x15be) @Op38_15be$qnv
        DB 83h, 0C4h, 04h                        ; 0x03fd add sp, 4
        DB 52h                                   ; 0x0400 push dx
        DB 50h                                   ; 0x0401 push ax
        DB 68h, 0C7h, 00h                        ; 0x0402 push 0xc7
        DB 6Ah, 04h                              ; 0x0405 push 4
        DB 0FFh, 76h, 08h                        ; 0x0407 push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x040a push word ptr [bp + 6]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x040d lcall 0, 0xffff | st3@0x040e 9a/data debt (7,0x0461) @Op7_461$qnv
        DB 83h, 0C4h, 0Ch                        ; 0x0412 add sp, 0xc
        DB 46h                                   ; 0x0415 inc si
        DB 3Bh, 0F7h                             ; 0x0416 cmp si, di
        DB 7Ch, 0C3h                             ; 0x0418 jl 0x3dd
        DB 0C4h, 5Eh, 06h                        ; 0x041a les bx, ptr [bp + 6]
        DB 26h, 8Bh, 47h, 16h                    ; 0x041d mov ax, word ptr es:[bx + 0x16]
        DB 40h                                   ; 0x0421 inc ax
        DB 50h                                   ; 0x0422 push ax
        DB 6Ah, 04h                              ; 0x0423 push 4
        DB 0FFh, 76h, 08h                        ; 0x0425 push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x0428 push word ptr [bp + 6]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x042b lcall 0, 0xffff | st3@0x042c 9a/data debt (7,0x0520) @Op7_520$qnv
        DB 83h, 0C4h, 08h                        ; 0x0430 add sp, 8
        DB 0C4h, 5Eh, 06h                        ; 0x0433 les bx, ptr [bp + 6]
        DB 26h, 0FFh, 77h, 16h                   ; 0x0436 push word ptr es:[bx + 0x16]
        DB 0FFh, 76h, 08h                        ; 0x043a push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x043d push word ptr [bp + 6]
        DB 90h                                   ; 0x0440 nop 
        DB 0Eh                                   ; 0x0441 push cs
        DB 0E8h, 63h, 01h                        ; 0x0442 call 0x5a8
        DB 83h, 0C4h, 06h                        ; 0x0445 add sp, 6
        DB 0B8h, 01h, 00h                        ; 0x0448 mov ax, 1
        DB 5Fh                                   ; 0x044b pop di
        DB 5Eh                                   ; 0x044c pop si
        DB 8Dh, 66h, 0FEh                        ; 0x044d lea sp, [bp - 2]
        DB 1Fh                                   ; 0x0450 pop ds
        DB 5Dh                                   ; 0x0451 pop bp
        DB 4Dh                                   ; 0x0452 dec bp
        DB 0CBh                                  ; 0x0453 retf 

SEG39C  ENDS
        END
