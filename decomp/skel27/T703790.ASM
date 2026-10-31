; T703790.ASM - MAIN16 ord-39 FN11 [0x0703,0x0790) = 141 B: the
; keyed-fetch member (armed-entry fn 11; the e8 target of FN8's
; push-cs call), DB-verbatim period TASM (ticket 003-task-ord39, org
; run 20261022-1903). WIRED 20261022 (ticket 006-task-megawire).
;
; FIXUP LEDGER (5 records): EMITTED 1 - @Op1_4106$qnv @0x0711. DEBT 4 -
; armed st2 (57,0x2944) @0x0704; 9a (38,0x0914) @0x0743; 9a (7,0x06ab)
; @0x075b; 9a (38,0x15f8) @0x0771. Raw literals: les [004F50h] + the
; 66-form eax fetch, the es:[bx] di-store epilogue 26 89 3f.
;
; PARITY: start 0x0703 ODD, 141 B, end 0x0790 even; SEGDEF BYTE (the odd-start law - TLINK pads WORD segdefs to even).
        .286

        EXTRN   @Op1_4106$qnv:FAR

SEG39C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG39C

FN0703:
                                        ; 0x0703 armed entry (b8 ff ff + 45 55 8b ec 1e 8e d8; e8-called class)
        DB 0B8h, 0FFh, 0FFh                      ; 0x0703 mov ax, 0xffff | st2@0x0704 armed-mov imm-literal debt (57,0x2944) 
        DB 45h                                   ; 0x0706 inc bp
        DB 55h                                   ; 0x0707 push bp
        DB 8Bh, 0ECh                             ; 0x0708 mov bp, sp
        DB 1Eh                                   ; 0x070a push ds
        DB 8Eh, 0D8h                             ; 0x070b mov ds, ax
        DB 0B8h, 0Ah, 00h                        ; 0x070d mov ax, 0xa
        CALL    FAR PTR @Op1_4106$qnv          ; 0x0710 9a +st3@0x0711 -> (1,0x4106) EMITTED
        DB 56h                                   ; 0x0715 push si
        DB 57h                                   ; 0x0716 push di
        DB 0BFh, 0FFh, 0FFh                      ; 0x0717 mov di, 0xffff
        DB 0C6h, 46h, 0FDh, 00h                  ; 0x071a mov byte ptr [bp - 3], 0
        DB 0C4h, 1Eh, 50h, 4Fh                   ; 0x071e les bx, ptr [0x4f50]
        DB 66h, 26h, 8Bh, 47h, 6Ah               ; 0x0722 mov eax, dword ptr es:[bx + 0x6a]
        DB 66h, 89h, 46h, 0F8h                   ; 0x0727 mov dword ptr [bp - 8], eax
        DB 0C4h, 5Eh, 06h                        ; 0x072b les bx, ptr [bp + 6]
        DB 26h, 83h, 7Fh, 16h, 00h               ; 0x072e cmp word ptr es:[bx + 0x16], 0
        DB 7Ch, 49h                              ; 0x0733 jl 0x77e
        DB 0C4h, 5Eh, 06h                        ; 0x0735 les bx, ptr [bp + 6]
        DB 26h, 0FFh, 77h, 16h                   ; 0x0738 push word ptr es:[bx + 0x16]
        DB 0FFh, 76h, 0FAh                       ; 0x073c push word ptr [bp - 6]
        DB 0FFh, 76h, 0F8h                       ; 0x073f push word ptr [bp - 8]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x0742 lcall 0, 0xffff | st3@0x0743 9a debt (38,0x0914) @Op38_914$qnv
        DB 83h, 0C4h, 06h                        ; 0x0747 add sp, 6
        DB 89h, 56h, 0F6h                        ; 0x074a mov word ptr [bp - 0xa], dx
        DB 89h, 46h, 0F4h                        ; 0x074d mov word ptr [bp - 0xc], ax
        DB 6Ah, 01h                              ; 0x0750 push 1
        DB 6Ah, 05h                              ; 0x0752 push 5
        DB 0FFh, 76h, 08h                        ; 0x0754 push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x0757 push word ptr [bp + 6]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x075a lcall 0, 0xffff | st3@0x075b 9a/data debt (7,0x06ab) @Op7_6ab$qnv
        DB 83h, 0C4h, 08h                        ; 0x075f add sp, 8
        DB 48h                                   ; 0x0762 dec ax
        DB 8Bh, 0F0h                             ; 0x0763 mov si, ax
        DB 0Bh, 0F6h                             ; 0x0765 or si, si
        DB 7Ch, 15h                              ; 0x0767 jl 0x77e
        DB 56h                                   ; 0x0769 push si
        DB 0FFh, 76h, 0F6h                       ; 0x076a push word ptr [bp - 0xa]
        DB 0FFh, 76h, 0F4h                       ; 0x076d push word ptr [bp - 0xc]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x0770 lcall 0, 0xffff | st3@0x0771 9a debt (38,0x15f8) @Op38_15f8$qnv
        DB 83h, 0C4h, 06h                        ; 0x0775 add sp, 6
        DB 8Bh, 0F8h                             ; 0x0778 mov di, ax
        DB 0C6h, 46h, 0FDh, 01h                  ; 0x077a mov byte ptr [bp - 3], 1
        DB 0C4h, 5Eh, 0Ah                        ; 0x077e les bx, ptr [bp + 0xa]
        DB 26h, 89h, 3Fh                         ; 0x0781 mov word ptr es:[bx], di
        DB 8Ah, 46h, 0FDh                        ; 0x0784 mov al, byte ptr [bp - 3]
        DB 5Fh                                   ; 0x0787 pop di
        DB 5Eh                                   ; 0x0788 pop si
        DB 8Dh, 66h, 0FEh                        ; 0x0789 lea sp, [bp - 2]
        DB 1Fh                                   ; 0x078c pop ds
        DB 5Dh                                   ; 0x078d pop bp
        DB 4Dh                                   ; 0x078e dec bp
        DB 0CBh                                  ; 0x078f retf 

SEG39C  ENDS
        END
