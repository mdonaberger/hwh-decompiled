; T5A86CD.ASM - MAIN16 ord-39 FN9 [0x05a8,0x06cd) = 293 B: the
; child-enumeration ladder (armed-entry fn 9; the e8 fan-in target of
; FN7/FN8), DB-verbatim period TASM (ticket 003-task-ord39, org run
; 20261022-1903). WIRED 20261022 (ticket 006-task-megawire).
;
; FIXUP LEDGER (14 in-span + 1 seam rider): EMITTED 5 - @Op1_4106$qnv
; @0x05b6, @EntryQuery$qnvt1 @0x064f/0x067e, @EntryRelease$qnvus
; @0x068d/0x06b6. DEBT 9 - armed st2 (57,0x2944) @0x05a9; ST2-IMM
; (39,0x0000) @0x05bd + ST5-IMM (39,0x0592) @0x05c0 (block-load pair);
; 9a (55,0x0000) @0x05c3; 9a (34,0x0e42) @0x05d5; 9a (38,0x0914)
; @0x060d; 9a (38,0x15dc) @0x0621; 9a (38,0x1586) @0x0636; 9a (34,0x0e42)
; @0x0665. SEAM RIDER 1 - T5765A8's st5 @0x05a6 completes at
; [0x05a8,0x05aa). Raw literals: les [004F50h] + the 66-form eax fetch,
; push 02956h, the ss:[0014h] park store 36 a3 14 00.
;
; PARITY: start 0x05a8 even, 293 B, end 0x06cd ODD; SEGDEF WORD (the odd-start law - TLINK pads WORD segdefs to even).
        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @EntryQuery$qnvt1:FAR
        EXTRN   @EntryRelease$qnvus:FAR

SEG39C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG39C

FN05A8:
                                        ; 0x05a8 armed entry (b8 ff ff + 45 55 8b ec 1e 8e d8; e8-called class)
        DB 0B8h, 0FFh, 0FFh                      ; 0x05a8 mov ax, 0xffff | st2@0x05a9 armed-mov imm-literal debt (57,0x2944) 
        DB 45h                                   ; 0x05ab inc bp
        DB 55h                                   ; 0x05ac push bp
        DB 8Bh, 0ECh                             ; 0x05ad mov bp, sp
        DB 1Eh                                   ; 0x05af push ds
        DB 8Eh, 0D8h                             ; 0x05b0 mov ds, ax
        DB 0B8h, 4Eh, 00h                        ; 0x05b2 mov ax, 0x4e
        CALL    FAR PTR @Op1_4106$qnv          ; 0x05b5 9a +st3@0x05b6 -> (1,0x4106) EMITTED
        DB 56h                                   ; 0x05ba push si
        DB 57h                                   ; 0x05bb push di
        DB 0B8h, 0FFh, 0FFh                      ; 0x05bc mov ax, 0xffff | st2@0x05bd ST2-RAW self debt (39,0x0), G2 rebind
        DB 0BBh, 0FFh, 0FFh                      ; 0x05bf mov bx, 0xffff | st5@0x05c0 ST5-RAW chain debt (39,0x592) self anch
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x05c2 lcall 0, 0xffff | st3@0x05c3 9a/data debt (55,0x0) @Op55_0$qnv - pr
        DB 0C7h, 46h, 0CCh, 06h, 00h             ; 0x05c7 mov word ptr [bp - 0x34], 6
        DB 66h, 6Ah, 00h                         ; 0x05cc push 0
        DB 16h                                   ; 0x05cf push ss
        DB 8Dh, 46h, 0EEh                        ; 0x05d0 lea ax, [bp - 0x12]
        DB 50h                                   ; 0x05d3 push ax
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x05d4 lcall 0, 0xffff | st3@0x05d5 9a/data debt (34,0x0e42) @Op34_e42$qnv
        DB 83h, 0C4h, 08h                        ; 0x05d9 add sp, 8
        DB 0C4h, 1Eh, 50h, 4Fh                   ; 0x05dc les bx, ptr [0x4f50]
        DB 66h, 26h, 8Bh, 47h, 6Ah               ; 0x05e0 mov eax, dword ptr es:[bx + 0x6a]
        DB 66h, 89h, 46h, 0BCh                   ; 0x05e5 mov dword ptr [bp - 0x44], eax
        DB 0C4h, 5Eh, 06h                        ; 0x05e9 les bx, ptr [bp + 6]
        DB 8Bh, 46h, 0Ah                         ; 0x05ec mov ax, word ptr [bp + 0xa]
        DB 26h, 89h, 47h, 16h                    ; 0x05ef mov word ptr es:[bx + 0x16], ax
        DB 0C4h, 5Eh, 06h                        ; 0x05f3 les bx, ptr [bp + 6]
        DB 26h, 83h, 7Fh, 16h, 00h               ; 0x05f6 cmp word ptr es:[bx + 0x16], 0
        DB 0Fh, 8Ch, 0AFh, 00h                   ; 0x05fb jl 0x6ae
        DB 0C4h, 5Eh, 06h                        ; 0x05ff les bx, ptr [bp + 6]
        DB 26h, 0FFh, 77h, 16h                   ; 0x0602 push word ptr es:[bx + 0x16]
        DB 0FFh, 76h, 0BEh                       ; 0x0606 push word ptr [bp - 0x42]
        DB 0FFh, 76h, 0BCh                       ; 0x0609 push word ptr [bp - 0x44]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x060c lcall 0, 0xffff | st3@0x060d 9a debt (38,0x0914) @Op38_914$qnv
        DB 83h, 0C4h, 06h                        ; 0x0611 add sp, 6
        DB 89h, 56h, 0BAh                        ; 0x0614 mov word ptr [bp - 0x46], dx
        DB 89h, 46h, 0B8h                        ; 0x0617 mov word ptr [bp - 0x48], ax
        DB 0FFh, 76h, 0BAh                       ; 0x061a push word ptr [bp - 0x46]
        DB 0FFh, 76h, 0B8h                       ; 0x061d push word ptr [bp - 0x48]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x0620 lcall 0, 0xffff | st3@0x0621 9a debt (38,0x15dc) @Op38_15dc$qnv
        DB 83h, 0C4h, 04h                        ; 0x0625 add sp, 4
        DB 8Bh, 0F8h                             ; 0x0628 mov di, ax
        DB 33h, 0F6h                             ; 0x062a xor si, si
        DB 0EBh, 67h                             ; 0x062c jmp 0x695
        DB 56h                                   ; 0x062e push si
        DB 0FFh, 76h, 0BAh                       ; 0x062f push word ptr [bp - 0x46]
        DB 0FFh, 76h, 0B8h                       ; 0x0632 push word ptr [bp - 0x48]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x0635 lcall 0, 0xffff | st3@0x0636 9a debt (38,0x1586) @Op38_1586$qnv
        DB 83h, 0C4h, 06h                        ; 0x063a add sp, 6
        DB 89h, 56h, 0B6h                        ; 0x063d mov word ptr [bp - 0x4a], dx
        DB 89h, 46h, 0B4h                        ; 0x0640 mov word ptr [bp - 0x4c], ax
        DB 0FFh, 76h, 0B6h                       ; 0x0643 push word ptr [bp - 0x4a]
        DB 0FFh, 76h, 0B4h                       ; 0x0646 push word ptr [bp - 0x4c]
        DB 16h                                   ; 0x0649 push ss
        DB 8Dh, 46h, 0EEh                        ; 0x064a lea ax, [bp - 0x12]
        DB 50h                                   ; 0x064d push ax
        CALL    FAR PTR @EntryQuery$qnvt1      ; 0x064e 9a +st3@0x064f -> (34,0x1486) EMITTED
        DB 83h, 0C4h, 08h                        ; 0x0653 add sp, 8
        DB 0C7h, 46h, 0CCh, 0Eh, 00h             ; 0x0656 mov word ptr [bp - 0x34], 0xe
        DB 1Eh                                   ; 0x065b push ds
        DB 68h, 56h, 29h                         ; 0x065c push 0x2956
        DB 16h                                   ; 0x065f push ss
        DB 8Dh, 46h, 0DEh                        ; 0x0660 lea ax, [bp - 0x22]
        DB 50h                                   ; 0x0663 push ax
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x0664 lcall 0, 0xffff | st3@0x0665 9a/data debt (34,0x0e42) @Op34_e42$qnv
        DB 83h, 0C4h, 08h                        ; 0x0669 add sp, 8
        DB 89h, 56h, 0B2h                        ; 0x066c mov word ptr [bp - 0x4e], dx
        DB 89h, 46h, 0B0h                        ; 0x066f mov word ptr [bp - 0x50], ax
        DB 0FFh, 76h, 0B2h                       ; 0x0672 push word ptr [bp - 0x4e]
        DB 0FFh, 76h, 0B0h                       ; 0x0675 push word ptr [bp - 0x50]
        DB 16h                                   ; 0x0678 push ss
        DB 8Dh, 46h, 0EEh                        ; 0x0679 lea ax, [bp - 0x12]
        DB 50h                                   ; 0x067c push ax
        CALL    FAR PTR @EntryQuery$qnvt1      ; 0x067d 9a +st3@0x067e -> (34,0x1486) EMITTED
        DB 83h, 0C4h, 08h                        ; 0x0682 add sp, 8
        DB 6Ah, 02h                              ; 0x0685 push 2
        DB 16h                                   ; 0x0687 push ss
        DB 8Dh, 46h, 0DEh                        ; 0x0688 lea ax, [bp - 0x22]
        DB 50h                                   ; 0x068b push ax
        CALL    FAR PTR @EntryRelease$qnvus    ; 0x068c 9a +st3@0x068d -> (34,0xf3c) EMITTED
        DB 83h, 0C4h, 06h                        ; 0x0691 add sp, 6
        DB 46h                                   ; 0x0694 inc si
        DB 3Bh, 0F7h                             ; 0x0695 cmp si, di
        DB 7Ch, 95h                              ; 0x0697 jl 0x62e
        DB 16h                                   ; 0x0699 push ss
        DB 8Dh, 46h, 0EEh                        ; 0x069a lea ax, [bp - 0x12]
        DB 50h                                   ; 0x069d push ax
        DB 6Ah, 05h                              ; 0x069e push 5
        DB 0FFh, 76h, 08h                        ; 0x06a0 push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x06a3 push word ptr [bp + 6]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x06a6 lcall 0, 0xffff | st3@0x06a7 9a/data debt (7,0x04db) @Op7_4db$qnv
        DB 83h, 0C4h, 0Ah                        ; 0x06ab add sp, 0xa
        DB 6Ah, 02h                              ; 0x06ae push 2
        DB 16h                                   ; 0x06b0 push ss
        DB 8Dh, 46h, 0EEh                        ; 0x06b1 lea ax, [bp - 0x12]
        DB 50h                                   ; 0x06b4 push ax
        CALL    FAR PTR @EntryRelease$qnvus    ; 0x06b5 9a +st3@0x06b6 -> (34,0xf3c) EMITTED
        DB 83h, 0C4h, 06h                        ; 0x06ba add sp, 6
        DB 8Bh, 46h, 0C0h                        ; 0x06bd mov ax, word ptr [bp - 0x40]
        DB 36h, 0A3h, 14h, 00h                   ; 0x06c0 mov word ptr ss:[0x14], ax
        DB 5Fh                                   ; 0x06c4 pop di
        DB 5Eh                                   ; 0x06c5 pop si
        DB 8Dh, 66h, 0FEh                        ; 0x06c6 lea sp, [bp - 2]
        DB 1Fh                                   ; 0x06c9 pop ds
        DB 5Dh                                   ; 0x06ca pop bp
        DB 4Dh                                   ; 0x06cb dec bp
        DB 0CBh                                  ; 0x06cc retf 

SEG39C  ENDS
        END
