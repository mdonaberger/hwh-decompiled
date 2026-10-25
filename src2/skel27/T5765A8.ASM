; T5765A8.ASM - MAIN16 ord-39 inter-fn data run [0x0576,0x05a8)
; = 50 B: FN8's per-fn block (2 TD cells, both @$xt$6String-class with
; dtor deltas -18/-34, C0h FFh (-64) tail + 1 self chain + cut chain 2).
; DB-verbatim period TASM (ticket 003-task-ord39, org run 20261022-1903).
; WIRED 20261022 (ticket 006-task-megawire).
;
; FIXUP LEDGER (4 records): st3 x2 TDPSTUB debt (both -> (4,0x2908)
; @$xt$6String); st5 x2 self-chain raw debt (chain 2 @0x05a6 CUT at
; 0x05a8 - completing bytes B8h FFh open FN05A8's armed mov).
;
; PARITY: start 0x0576 even, 50 B, end 0x05a8 even; SEGDEF WORD (the odd-start law - TLINK pads WORD segdefs to even).
        .286

SEG39C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG39C

        DB 0FFh, 0FFh, 00h, 00h, 04h, 00h, 0EEh, 0FFh, 00h, 00h, 00h, 00h, 00h, 00h  ; 0x0576 | st3@0x0576 TDPSTUB debt (4,0x
        DB 0FFh, 0FFh, 00h, 00h, 04h, 00h, 0DEh, 0FFh  ; 0x0584 | st3@0x0584 TDPSTUB debt (4,0x2908) @$xt$6String seg-4 TD po
        DB 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h  ; 0x058c
        DB 0C0h, 0FFh, 00h, 00h, 05h, 00h, 00h, 00h  ; 0x0596
        DB 0FFh, 0FFh, 06h, 00h, 05h, 00h, 04h, 00h  ; 0x059e | st5@0x059e ST5-RAW chain debt (39,0x576) self anchor, G2 rebi
        DB 0FFh, 0FFh                            ; 0x05a6 | st5@0x05a6 ST5-RAW chain debt (39,0x584) self anchor, G2 rebind S

SEG39C  ENDS
        END
