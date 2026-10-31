; T19D1D9.ASM - MAIN16 ord-39 inter-fn data run [0x019d,0x01d9)
; = 60 B: FN2's per-fn block (same shape as T0DE11A). DB-verbatim
; period TASM (ticket 003-task-ord39, org run 20261022-1903). WIRED
; 20261022 (ticket 006-task-megawire).
;
; FIXUP LEDGER (5 records): st3 x3 TDPSTUB debt (@$xt$6String /
; @$xt$n6String x2); st5 x2 self-chain raw debt (chain 2 @0x01d7 CUT at
; 0x01d9 - completing bytes B8h FFh open FN01D9's armed mov).
;
; PARITY: start 0x019d ODD, 60 B, end 0x01d9 ODD; SEGDEF BYTE (the odd-start law - TLINK pads WORD segdefs to even).
        .286

SEG39C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG39C

        DB 0FFh, 0FFh, 00h, 00h, 04h, 00h, 0EEh, 0FFh, 00h, 00h  ; 0x019d | st3@0x019d TDPSTUB debt (4,0x2908) @$xt$6String s
        DB 0FFh, 0FFh, 00h, 00h, 94h, 00h, 06h, 00h, 00h, 00h, 00h, 00h, 00h, 00h  ; 0x01a7 | st3@0x01a7 TDPSTUB debt (4,0x29
        DB 0FFh, 0FFh, 00h, 00h, 0B4h, 00h, 06h, 00h, 00h, 00h, 00h, 00h, 00h, 00h  ; 0x01b5 | st3@0x01b5 TDPSTUB debt (4,0x2
        DB 00h, 00h, 00h, 00h, 0D0h, 0FFh, 00h, 00h, 05h, 00h  ; 0x01c3
        DB 00h, 00h                              ; 0x01cd
        DB 0FFh, 0FFh, 06h, 00h, 05h, 00h, 04h, 00h  ; 0x01cf | st5@0x01cf ST5-RAW chain debt (39,0x19d) self anchor, G2 rebi
        DB 0FFh, 0FFh                            ; 0x01d7 | st5@0x01d7 ST5-RAW chain debt (39,0x1b5) self anchor, G2 rebind S

SEG39C  ENDS
        END
