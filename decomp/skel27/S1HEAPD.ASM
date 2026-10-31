; S1HEAPD.ASM - MAIN16.DLL ord-1 cell [0x48a6,0x48b8) (18 B of 24,581;
; seg-1 spine manifest lane 10 (s1-farheap) "far heap/new-handler/GlobalAlloc wrappers", ticket 004-s1-ctype-heap,
; org run 20261023-1236). DB-verbatim from the target image (the T00E8A2D
; law: 0FFh literal form; law comments on every non-obvious row). The heap-corrupt raise+abort tail slice before the atexit member.
;
; FIXUPS (target cell = 0 records):
;   none (self-contained body).
; LAWS: L8 (the 0e e8 near-call rows are the SHIPPED image's own resolved
; rewrites; verbatim, rel16 self-resolves at the final layout); L9 (image
; parity outranks record parity: non-st3 sites are image-verbatim literals,
; records file on the G2 ledger as DEBT rows); R5 n/a.
; SEGDEF BYTE (movedata seam even 0x48a6; the TLINK pad law: BYTE never aligns up).
;
; Gate: obj_gate ASM-mode GATED 0 vs iso_extract/MAIN16.DLL ord-1
; [0x48a6,0x48b8).  Compile: TASM /ml /t (S27CUT.BAT lane line).
; WIRING (CEO applies): between MOVEDATA.OBJ (ends 0x48a6) and ATEXIT.OBJ (0x48b8 even). Segdef BYTE.
; MINTS 092-mintall16 (fn=1, data=0; the 114-name carrier-vacate mint, iso-true):
;   @Op1_48a6$qnv@0x0 (iso-true 0001:48a6)

        .286

;        (no EXTRNs: self-contained body)
_TEXT   SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT
        PUBLIC  @Op1_48a6$qnv


F48A6_HEAPRAIS:
@Op1_48a6$qnv:
        DB 056h,057h,06ah,016h,090h,00eh,0e8h,0beh,004h ; 0x48a6  ; e8 -> 0x4d6d rel16 (self-resolves at final layout; L8)
        DB 059h,090h,00eh,0e8h,001h,001h ; 0x48af  ; e8 -> 0x49b6 rel16 (self-resolves at final layout; L8)
        DB 05fh,05eh,0cbh ; 0x48b5

_TEXT   ENDS
        END
