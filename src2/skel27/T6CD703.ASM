; T6CD703.ASM - MAIN16 ord-39 FN10 [0x06cd,0x0703) = 54 B: the
; release-if-armed member (armed-entry fn 10; a RUN_TAIL far-entry
; target (39,0x06cd)), DB-verbatim period TASM (ticket 003-task-ord39,
; org run 20261022-1903). WIRED 20261022 (ticket 006-task-megawire).
;
; FIXUP LEDGER (3 records): EMITTED 1 - @Op1_4106$qnv @0x06da. DEBT 2 -
; armed st2 (57,0x2944) @0x06ce; 9a (42,0x3051) @0x06f8 (the only
; seg-42 edge in the segment). Raw literals: the es:[bx+1ah] guard +
; push word [004F52h]/[004F50h] (block-38 raw DS, no records).
;
; PARITY: start 0x06cd ODD, 54 B, end 0x0703 ODD; SEGDEF BYTE (the odd-start law - TLINK pads WORD segdefs to even).
        .286

        EXTRN   @Op1_4106$qnv:FAR

; wiring 20261022 (ticket 006-task-megawire): the tail far-entry table's
; SELF row (39,0x06cd) re-binds to this public at G2 cutover; zero bytes
        PUBLIC  FN06CD

SEG39C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG39C

FN06CD:
                                        ; 0x06cd armed entry (b8 ff ff + 45 55 8b ec 1e 8e d8; e8-called class)
        DB 0B8h, 0FFh, 0FFh                      ; 0x06cd mov ax, 0xffff | st2@0x06ce armed-mov imm-literal debt (57,0x2944) 
        DB 45h                                   ; 0x06d0 inc bp
        DB 55h                                   ; 0x06d1 push bp
        DB 8Bh, 0ECh                             ; 0x06d2 mov bp, sp
        DB 1Eh                                   ; 0x06d4 push ds
        DB 8Eh, 0D8h                             ; 0x06d5 mov ds, ax
        DB 33h, 0C0h                             ; 0x06d7 xor ax, ax
        CALL    FAR PTR @Op1_4106$qnv          ; 0x06d9 9a +st3@0x06da -> (1,0x4106) EMITTED
        DB 0C4h, 5Eh, 06h                        ; 0x06de les bx, ptr [bp + 6]
        DB 26h, 83h, 7Fh, 1Ah, 0FFh              ; 0x06e1 cmp word ptr es:[bx + 0x1a], -1
        DB 74h, 17h                              ; 0x06e6 je 0x6ff
        DB 0C4h, 5Eh, 06h                        ; 0x06e8 les bx, ptr [bp + 6]
        DB 26h, 0FFh, 77h, 1Ah                   ; 0x06eb push word ptr es:[bx + 0x1a]
        DB 0FFh, 36h, 52h, 4Fh                   ; 0x06ef push word ptr [0x4f52]
        DB 0FFh, 36h, 50h, 4Fh                   ; 0x06f3 push word ptr [0x4f50]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x06f7 lcall 0, 0xffff | st3@0x06f8 9a debt (42,0x3051) @Op42_3051$qnv
        DB 83h, 0C4h, 06h                        ; 0x06fc add sp, 6
        DB 1Fh                                   ; 0x06ff pop ds
        DB 5Dh                                   ; 0x0700 pop bp
        DB 4Dh                                   ; 0x0701 dec bp
        DB 0CBh                                  ; 0x0702 retf 

SEG39C  ENDS
        END
