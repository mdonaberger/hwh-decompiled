; S1HEAPC.ASM - MAIN16.DLL ord-1 cell [0x4828,0x4882) (90 B of 24,581;
; seg-1 spine manifest lane 10 (s1-farheap) "far heap/new-handler/GlobalAlloc wrappers", ticket 004-s1-ctype-heap,
; org run 20261023-1236). DB-verbatim from the target image (the T00E8A2D
; law: 0FFh literal form; law comments on every non-obvious row). The heap-corrupt error print thunk head (no CWL member).
;
; FIXUPS (target cell = 0 records):
;   none (self-contained body).
; LAWS: L8 (the 0e e8 near-call rows are the SHIPPED image's own resolved
; rewrites; verbatim, rel16 self-resolves at the final layout); L9 (image
; parity outranks record parity: non-st3 sites are image-verbatim literals,
; records file on the G2 ledger as DEBT rows); R5 n/a.
; SEGDEF BYTE (n_scopy seam even 0x4828; the TLINK pad law: BYTE never aligns up).
;
; Gate: obj_gate ASM-mode GATED 0 vs iso_extract/MAIN16.DLL ord-1
; [0x4828,0x4882).  Compile: TASM /ml /t (S27CUT.BAT lane line).
; WIRING (CEO applies): between N_SCOPY.OBJ (ends 0x4828) and MOVEDATA.OBJ (0x4882 even). Segdef BYTE.
; MINTS 004-st3-mint (fn=0, data=1, record-demand asserted):
;   @Op1_4862$qnv@0x4862


        .286

;        (no EXTRNs: self-contained body)
_TEXT   SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

        PUBLIC  @Op1_4862$qnv


F4828_ERRPRINT:
        DB 045h,055h,08bh,0ech,056h,057h,0ffh,076h,008h,0ffh,076h,006h,090h,00eh,0e8h,05eh ; 0x4828
        DB 007h ; 0x4838  ; e8 -> 0x4f97 rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,004h,05fh,05eh,05dh,04dh,0cbh,000h,056h,057h,090h,00eh,0e8h,0cah,0b8h ; 0x4839  ; e8 -> 0x0113 rel16 (self-resolves at final layout; L8)
        DB 08eh,0d8h,01eh,068h,032h,04ah,090h,00eh,0e8h,0d4h,0ffh ; 0x4849  ; e8 -> 0x4828 rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,004h,06ah,001h,090h,00eh,0e8h,012h,001h ; 0x4854  ; e8 -> 0x4970 rel16 (self-resolves at final layout; L8)
        DB 059h,05fh,05eh,0c3h                                                            ; 0x485e
@Op1_4862$qnv:
        DB 056h,057h,090h,00eh,0e8h,0aah,0b8h                                             ; 0x4862
        DB 08eh,0d8h,01eh,068h,04fh,04ah,090h,00eh,0e8h,0b4h,0ffh ; 0x4869  ; e8 -> 0x4828 rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,004h,06ah,001h,090h,00eh,0e8h,0f2h,000h ; 0x4874  ; e8 -> 0x4970 rel16 (self-resolves at final layout; L8)
        DB 059h,05fh,05eh,0cbh ; 0x487e

_TEXT   ENDS
        END
