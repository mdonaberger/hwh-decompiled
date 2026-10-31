; T454576.ASM - MAIN16 ord-39 FN8 [0x0454,0x0576) = 290 B: the
; message dispatcher (armed-entry fn 8; a RUN_TAIL far-entry target
; (39,0x0454); si=0x63/1/2/4/5 command switch), DB-verbatim period TASM
; (ticket 003-task-ord39, org run 20261022-1903). WIRED 20261022 (ticket 006-task-megawire).
;
; FIXUP LEDGER (6 records): EMITTED 1 - @Op1_4106$qnv @0x0462. DEBT 5 -
; armed st2 (57,0x2944) @0x0455; 9a (7,0x06ab) @0x04e2; 9a (7,0x06ab)
; @0x054c; 9a (7,0x0584) @0x0566; ST2-IMM (39,0x0000) @0x0529 + ST5-IMM
; (39,0x025c) @0x052c - the push-0ffffh/push-0ffffh armed pair building
; the (39,0x25c)=FN025C far pointer arg; the st5 span rides into the
; next les opcode (render raw). Raw literals: les [004F0Ch] + the far
; dispatch slots es:[bx+2d4h]/es:[bx+400h]/es:[bx+2bch], mov byte
; [005088h], mov [00508ah]. Zero-record near calls (push-cs idiom 90 0e
; / 0e): e8 @0x04a6 -> 0x025c (FN025C - T25C294's near caller),
; e8 @0x04c9 -> 0x0703 (FN0703), e8 @0x04f9 -> 0x05a8 (FN05A8).
;
; PARITY: start 0x0454 even, 290 B, end 0x0576 even; SEGDEF WORD (the odd-start law - TLINK pads WORD segdefs to even).
        .286

        EXTRN   @Op1_4106$qnv:FAR

; wiring 20261022 (ticket 006-task-megawire): the tail far-entry table's
; SELF row (39,0x0454) re-binds to this public at G2 cutover; zero bytes
        PUBLIC  FN0454

SEG39C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG39C

FN0454:
                                        ; 0x0454 armed entry (b8 ff ff + 45 55 8b ec 1e 8e d8; e8-called class)
        DB 0B8h, 0FFh, 0FFh                      ; 0x0454 mov ax, 0xffff | st2@0x0455 armed-mov imm-literal debt (57,0x2944) 
        DB 45h                                   ; 0x0457 inc bp
        DB 55h                                   ; 0x0458 push bp
        DB 8Bh, 0ECh                             ; 0x0459 mov bp, sp
        DB 1Eh                                   ; 0x045b push ds
        DB 8Eh, 0D8h                             ; 0x045c mov ds, ax
        DB 0B8h, 02h, 00h                        ; 0x045e mov ax, 2
        CALL    FAR PTR @Op1_4106$qnv          ; 0x0461 9a +st3@0x0462 -> (1,0x4106) EMITTED
        DB 56h                                   ; 0x0466 push si
        DB 57h                                   ; 0x0467 push di
        DB 8Bh, 76h, 0Eh                         ; 0x0468 mov si, word ptr [bp + 0xe]
        DB 8Bh, 7Eh, 10h                         ; 0x046b mov di, word ptr [bp + 0x10]
        DB 0C6h, 46h, 0FDh, 00h                  ; 0x046e mov byte ptr [bp - 3], 0
        DB 83h, 0FEh, 63h                        ; 0x0472 cmp si, 0x63
        DB 0Fh, 84h, 0F4h, 00h                   ; 0x0475 je 0x56d
        DB 83h, 0FFh, 01h                        ; 0x0479 cmp di, 1
        DB 74h, 07h                              ; 0x047c je 0x485
        DB 83h, 0FFh, 02h                        ; 0x047e cmp di, 2
        DB 0Fh, 85h, 0E8h, 00h                   ; 0x0481 jne 0x56d
        DB 83h, 0FEh, 03h                        ; 0x0485 cmp si, 3
        DB 75h, 0Bh                              ; 0x0488 jne 0x495
        DB 80h, 3Eh, 88h, 50h, 00h               ; 0x048a cmp byte ptr [0x5088], 0
        DB 75h, 04h                              ; 0x048f jne 0x495
        DB 0C6h, 46h, 0FDh, 01h                  ; 0x0491 mov byte ptr [bp - 3], 1
        DB 6Ah, 01h                              ; 0x0495 push 1
        DB 0C4h, 1Eh, 0Ch, 4Fh                   ; 0x0497 les bx, ptr [0x4f0c]
        DB 26h, 0FFh, 9Fh, 0D4h, 02h             ; 0x049b lcall es:[bx + 0x2d4]
        DB 83h, 0C4h, 02h                        ; 0x04a0 add sp, 2
        DB 6Ah, 00h                              ; 0x04a3 push 0
        DB 0Eh                                   ; 0x04a5 push cs
        DB 0E8h, 0B3h, 0FDh                      ; 0x04a6 call 0x25c
        DB 83h, 0C4h, 02h                        ; 0x04a9 add sp, 2
        DB 83h, 0FEh, 05h                        ; 0x04ac cmp si, 5
        DB 75h, 21h                              ; 0x04af jne 0x4d2
        DB 0FFh, 76h, 0Ch                        ; 0x04b1 push word ptr [bp + 0xc]
        DB 0FFh, 76h, 0Ah                        ; 0x04b4 push word ptr [bp + 0xa]
        DB 8Bh, 46h, 06h                         ; 0x04b7 mov ax, word ptr [bp + 6]
        DB 05h, 1Ah, 00h                         ; 0x04ba add ax, 0x1a
        DB 0FFh, 76h, 08h                        ; 0x04bd push word ptr [bp + 8]
        DB 50h                                   ; 0x04c0 push ax
        DB 0FFh, 76h, 08h                        ; 0x04c1 push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x04c4 push word ptr [bp + 6]
        DB 90h                                   ; 0x04c7 nop 
        DB 0Eh                                   ; 0x04c8 push cs
        DB 0E8h, 37h, 02h                        ; 0x04c9 call 0x703
        DB 83h, 0C4h, 0Ch                        ; 0x04cc add sp, 0xc
        DB 88h, 46h, 0FDh                        ; 0x04cf mov byte ptr [bp - 3], al
        DB 83h, 0FEh, 04h                        ; 0x04d2 cmp si, 4
        DB 75h, 28h                              ; 0x04d5 jne 0x4ff
        DB 6Ah, 01h                              ; 0x04d7 push 1
        DB 6Ah, 04h                              ; 0x04d9 push 4
        DB 0FFh, 76h, 08h                        ; 0x04db push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x04de push word ptr [bp + 6]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x04e1 lcall 0, 0xffff | st3@0x04e2 9a/data debt (7,0x06ab) @Op7_6ab$qnv
        DB 83h, 0C4h, 08h                        ; 0x04e6 add sp, 8
        DB 48h                                   ; 0x04e9 dec ax
        DB 0A3h, 8Ah, 50h                        ; 0x04ea mov word ptr [0x508a], ax
        DB 0FFh, 36h, 8Ah, 50h                   ; 0x04ed push word ptr [0x508a]
        DB 0FFh, 76h, 08h                        ; 0x04f1 push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x04f4 push word ptr [bp + 6]
        DB 90h                                   ; 0x04f7 nop 
        DB 0Eh                                   ; 0x04f8 push cs
        DB 0E8h, 0ACh, 00h                       ; 0x04f9 call 0x5a8
        DB 83h, 0C4h, 06h                        ; 0x04fc add sp, 6
        DB 80h, 7Eh, 0FDh, 00h                   ; 0x04ff cmp byte ptr [bp - 3], 0
        DB 74h, 3Ch                              ; 0x0503 je 0x541
        DB 0C6h, 06h, 88h, 50h, 01h              ; 0x0505 mov byte ptr [0x5088], 1
        DB 1Eh                                   ; 0x050a push ds
        DB 68h, 4Eh, 29h                         ; 0x050b push 0x294e
        DB 6Ah, 03h                              ; 0x050e push 3
        DB 0FFh, 76h, 0Ch                        ; 0x0510 push word ptr [bp + 0xc]
        DB 0FFh, 76h, 0Ah                        ; 0x0513 push word ptr [bp + 0xa]
        DB 0C4h, 1Eh, 0Ch, 4Fh                   ; 0x0516 les bx, ptr [0x4f0c]
        DB 26h, 0FFh, 9Fh, 00h, 04h              ; 0x051a lcall es:[bx + 0x400]
        DB 83h, 0C4h, 0Ah                        ; 0x051f add sp, 0xa
        DB 6Ah, 01h                              ; 0x0522 push 1
        DB 6Ah, 01h                              ; 0x0524 push 1
        DB 6Ah, 00h                              ; 0x0526 push 0
        DB 68h, 0FFh, 0FFh                       ; 0x0528 push 0xffff | st2@0x0529 ST2-RAW self debt (39,0x0), G2 rebind
        DB 68h, 0FFh, 0FFh                       ; 0x052b push 0xffff | st5@0x052c ST5-RAW chain debt (39,0x25c) self anchor,
        DB 0C4h, 5Eh, 06h                        ; 0x052e les bx, ptr [bp + 6]
        DB 26h, 0FFh, 77h, 1Ah                   ; 0x0531 push word ptr es:[bx + 0x1a]
        DB 0C4h, 1Eh, 0Ch, 4Fh                   ; 0x0535 les bx, ptr [0x4f0c]
        DB 26h, 0FFh, 9Fh, 0BCh, 02h             ; 0x0539 lcall es:[bx + 0x2bc]
        DB 83h, 0C4h, 0Ch                        ; 0x053e add sp, 0xc
        DB 6Ah, 01h                              ; 0x0541 push 1
        DB 6Ah, 05h                              ; 0x0543 push 5
        DB 0FFh, 76h, 08h                        ; 0x0545 push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x0548 push word ptr [bp + 6]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x054b lcall 0, 0xffff | st3@0x054c 9a/data debt (7,0x06ab) @Op7_6ab$qnv
        DB 83h, 0C4h, 08h                        ; 0x0550 add sp, 8
        DB 0Bh, 0C0h                             ; 0x0553 or ax, ax
        DB 7Eh, 04h                              ; 0x0555 jle 0x55b
        DB 6Ah, 01h                              ; 0x0557 push 1
        DB 0EBh, 02h                             ; 0x0559 jmp 0x55d
        DB 6Ah, 00h                              ; 0x055b push 0
        DB 6Ah, 03h                              ; 0x055d push 3
        DB 0FFh, 76h, 08h                        ; 0x055f push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x0562 push word ptr [bp + 6]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x0565 lcall 0, 0xffff | st3@0x0566 9a/data debt (7,0x0584) @Op7_584$qnv
        DB 83h, 0C4h, 08h                        ; 0x056a add sp, 8
        DB 5Fh                                   ; 0x056d pop di
        DB 5Eh                                   ; 0x056e pop si
        DB 8Dh, 66h, 0FEh                        ; 0x056f lea sp, [bp - 2]
        DB 1Fh                                   ; 0x0572 pop ds
        DB 5Dh                                   ; 0x0573 pop bp
        DB 4Dh                                   ; 0x0574 dec bp
        DB 0CBh                                  ; 0x0575 retf 

SEG39C  ENDS
        END
