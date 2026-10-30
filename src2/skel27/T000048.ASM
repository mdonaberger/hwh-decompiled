; T000048.ASM - MAIN16 ord-39 HEAD data cell: the fn1 per-fn
; TD/block run [0x0000,0x0048) = 72 B of MAIN16.DLL seg 39 (gid 0x1130,
; 1,964 B), authored as DB-verbatim period TASM (ticket 003-task-ord39,
; org run 20261022-1903, session 20). G2-side: WIRED 20261022 (ticket 006-task-megawire).
;
; STRUCTURE (the GA01D9-block shape, TU1137 law): 3 TD cells (14 B each:
; seg-4 TD-pool POINTER + fields) + 10-B zero runout + D0h FFh (-48) tail
; + 00 00 / 05 00 / 00 00 + 3 self PTR32 chain rows (ffff 0600 0500 0400
; form); chain 3 is CUT at 0x0048 - its completing bytes B8h FFh open
; FN0048's armed mov (the TU1137 seam-rider law; record rides THIS
; cell's ledger).
;
; FIXUP LEDGER (6 records): st3 x3 TDPSTUB debt (seg-4 pool @$xt$6String
; / @$xt$n6String x2); st5 x3 self-chain raw debt (chain 3 = the cut
; rider). 0 EMITTED - data-cell POINTER/PTR32 sites are outside the
; obj_gate ASM-mode emit form (far-call only).
;
; PARITY: start 0x0000 even, 72 B, end 0x0048 even; SEGDEF WORD (the odd-start law - TLINK pads WORD segdefs to even).
        .286

SEG39C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG39C

; MINTS TQ5B (readout 028): @Op39_0000$qnv - the seg offset-0 anchor
; (zero image bytes: PUBLIC + LABEL at the cell start).
        PUBLIC  @Op39_0000$qnv
@Op39_0000$qnv  LABEL   BYTE

        DB 0FFh, 0FFh, 00h, 00h, 04h, 00h, 0EEh, 0FFh, 00h, 00h, 00h, 00h, 00h, 00h  ; 0x0000 | st3@0x0000 TDPSTUB debt (4,0x
        DB 0FFh, 0FFh, 00h, 00h, 94h, 00h, 06h, 00h, 00h, 00h, 00h, 00h, 00h, 00h  ; 0x000e | st3@0x000e TDPSTUB debt (4,0x29
        DB 0FFh, 0FFh, 00h, 00h, 0B4h, 00h, 06h, 00h, 00h, 00h, 00h, 00h, 00h, 00h  ; 0x001c | st3@0x001c TDPSTUB debt (4,0x2
        DB 00h, 00h, 00h, 00h, 0D0h, 0FFh        ; 0x002a
        DB 00h, 00h, 05h, 00h, 00h, 00h          ; 0x0030
        DB 0FFh, 0FFh, 06h, 00h, 05h, 00h, 04h, 00h  ; 0x0036 | st5@0x0036 ST5-RAW chain debt (39,0x0) self anchor, G2 rebind
        DB 0FFh, 0FFh, 0Eh, 00h, 05h, 00h, 04h, 00h  ; 0x003e | st5@0x003e ST5-RAW chain debt (39,0xe) self anchor, G2 rebind
        DB 0FFh, 0FFh                            ; 0x0046 | st5@0x0046 ST5-RAW chain debt (39,0x1c) self anchor, G2 rebind SP

SEG39C  ENDS
        END
