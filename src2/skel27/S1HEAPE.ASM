; S1HEAPE.ASM - MAIN16.DLL ord-1 cell [0x48ea,0x48ef) (5 B of 24,581;
; seg-1 spine manifest lane 10 (s1-farheap) "far heap/new-handler/GlobalAlloc wrappers", ticket 004-s1-ctype-heap,
; org run 20261023-1236). DB-verbatim from the target image (the T00E8A2D
; law: 0FFh literal form; law comments on every non-obvious row). The no-op far-return export stub (push si/push di/pop di/pop si/retf).
;
; FIXUPS (target cell = 0 records):
;   none (self-contained body).
; LAWS: L8 (the 0e e8 near-call rows are the SHIPPED image's own resolved
; rewrites; verbatim, rel16 self-resolves at the final layout); L9 (image
; parity outranks record parity: non-st3 sites are image-verbatim literals,
; records file on the G2 ledger as DEBT rows); R5 n/a.
; SEGDEF BYTE (atexit seam even 0x48ea; the TLINK pad law: BYTE never aligns up).
;
; Gate: obj_gate ASM-mode GATED 0 vs iso_extract/MAIN16.DLL ord-1
; [0x48ea,0x48ef).  Compile: TASM /ml /t (S27CUT.BAT lane line).
; WIRING (CEO applies): after ATEXIT.OBJ (ends 0x48ea); lane 11 opens at 0x48ef odd. Segdef BYTE.

        .286

;        (no EXTRNs: self-contained body)
        PUBLIC  @Op1_48ea$qnv
_TEXT   SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT


F48EA_NOOPRET:
@Op1_48ea$qnv:
        DB      056h, 057h, 05Fh, 05Eh, 0CBh  ; 0x48ea | 0x48ea

_TEXT   ENDS
        END
