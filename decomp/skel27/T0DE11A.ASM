; T0DE11A.ASM - MAIN16 ord-39 inter-fn data run [0x00de,0x011a)
; = 60 B: FN1's per-fn block (10-B cell 1 variant + 14-B cells 2/3 +
; tail + 2 self chains; the GA01D9-block shape). DB-verbatim period
; TASM (ticket 003-task-ord39, org run 20261022-1903). WIRED 20261022 (ticket 006-task-megawire).
;
; FIXUP LEDGER (5 records): st3 x3 TDPSTUB debt (@$xt$6String /
; @$xt$n6String x2); st5 x2 self-chain raw debt (chain 2 @0x0118 CUT at
; 0x011a - the completing bytes B8h FFh open FN011A's armed mov; the
; TU1137 seam-rider law).
;
; PARITY: start 0x00de even, 60 B, end 0x011a even; SEGDEF WORD (the odd-start law - TLINK pads WORD segdefs to even).
        .286

SEG39C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG39C

        DB 0FFh, 0FFh, 00h, 00h, 04h, 00h, 0EEh, 0FFh, 00h, 00h  ; 0x00de | st3@0x00de TDPSTUB debt (4,0x2908) @$xt$6String s
        DB 0FFh, 0FFh, 00h, 00h, 94h, 00h, 06h, 00h, 00h, 00h, 00h, 00h, 00h, 00h  ; 0x00e8 | st3@0x00e8 TDPSTUB debt (4,0x29
        DB 0FFh, 0FFh, 00h, 00h, 0B4h, 00h, 06h, 00h, 00h, 00h, 00h, 00h, 00h, 00h  ; 0x00f6 | st3@0x00f6 TDPSTUB debt (4,0x2
        DB 00h, 00h, 00h, 00h, 0D0h, 0FFh, 00h, 00h, 05h, 00h  ; 0x0104
        DB 00h, 00h                              ; 0x010e
        DB 0FFh, 0FFh, 06h, 00h, 05h, 00h, 04h, 00h  ; 0x0110 | st5@0x0110 ST5-RAW chain debt (39,0xde) self anchor, G2 rebin
        DB 0FFh, 0FFh                            ; 0x0118 | st5@0x0118 ST5-RAW chain debt (39,0xf6) self anchor, G2 rebind SP

SEG39C  ENDS
        END
