; DG2C90T.ASM - the DGROUP-stage cell for the ord-47 method-dispatch
; ladder + the wall-2 tail: [0x2c90,0x2cf9) = 105 B of MAIN16.DLL ord 57
; (ticket 003-task-dgroup-steps12, org run 20261022-1540, 2026-10-22).
;
; STRUCTURE (all offsets = target DGROUP):
;   [0x2c90,0x2cc4)  52 B  the 13-slot far-pointer ladder; every slot rides
;                          the raw ff ff 00 00 loader-cell placeholder
;                          (DT27 defer law) - the 13 st3 POINTER records are
;                          DEBT: t1=47, t2 = 0x114c,0x1175,0x119e,0x11c7,
;                          0x11f0,0x1219,0x1242 (stride 0x29 x7), 0x126b,
;                          0x1292,0x12b9,0x12e0,0x1307,0x132e (stride 0x27 x5)
;                          - near-method entries inside the ord-47 class band
;                          (gid 0x1170; the decomp folds them into
;                          FUN_1170_1087..FUN_1170_1355). They convert to
;                          `DD FAR PTR` when the ord-47 band lands (G2).
;   [0x2cc4,0x2cc8)   4 B  post-table zero pad
;   [0x2cc8,0x2cf9)  49 B  'Bad instruction type in ActionSequence::runStage'
;                          + NUL - the wall-2 pose/stage-engine diagnostic;
;                          ends exactly at the block-6/7 boundary 0x2cf9
;                          (block 7 = zero array B, ord-48 TU).
;
; WIRING (the link-order law, dgroup-main16-spec sec.8 step 2): this cell's
; FINAL slot is between the wall-2 strings TU [0x24f9,0x2c90) and the block-7
; zeros TU. Until wall 2 lands it parks at the app-data head (documented in
; src2/target/dgroup-steps-2026-10-22.md sec.3). 105 B ODD tail: the next
; contribution (block-7 zeros TU) starts ODD in the target => that TU carries
; a BYTE SEGDEF (the MAAT law); this cell is WORD (starts 0x2c90 even).
;
; SEGMENT: _DATA WORD USE16 PUBLIC 'DATA' in DGROUP (the GC0CDAT data-cell
; form). TASM /ml /t (the DT27 line form). No PUBLICs (pure data; the
; ladder has no in-module targets - all 13 defer).

        .286

        EXTRN   @Op47_114c$qnv:FAR
        EXTRN   @Op47_1175$qnv:FAR
        EXTRN   @Op47_119e$qnv:FAR
        EXTRN   @Op47_11c7$qnv:FAR
        EXTRN   @Op47_11f0$qnv:FAR
        EXTRN   @Op47_1219$qnv:FAR
        EXTRN   @Op47_1242$qnv:FAR
        EXTRN   @Op47_126b$qnv:FAR
        EXTRN   @Op47_1292$qnv:FAR
        EXTRN   @Op47_12b9$qnv:FAR
        EXTRN   @Op47_12e0$qnv:FAR
        EXTRN   @Op47_1307$qnv:FAR
        EXTRN   @Op47_132e$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'

; ===== [0x2c90,0x2cc4) the ord-47 method-dispatch ladder (13 deferred slots)
        DD      FAR PTR @Op47_114c$qnv    ; 0x2c90 EMITTED (m16tail) -> (47,0x114c)
        DD      FAR PTR @Op47_1175$qnv    ; 0x2c94 EMITTED (m16tail) -> (47,0x1175)
        DD      FAR PTR @Op47_119e$qnv    ; 0x2c98 EMITTED (m16tail) -> (47,0x119e)
        DD      FAR PTR @Op47_11c7$qnv    ; 0x2c9c EMITTED (m16tail) -> (47,0x11c7)
        DD      FAR PTR @Op47_11f0$qnv    ; 0x2ca0 EMITTED (m16tail) -> (47,0x11f0)
        DD      FAR PTR @Op47_1219$qnv    ; 0x2ca4 EMITTED (m16tail) -> (47,0x1219)
        DD      FAR PTR @Op47_1242$qnv    ; 0x2ca8 EMITTED (m16tail) -> (47,0x1242)
        DD      FAR PTR @Op47_126b$qnv    ; 0x2cac EMITTED (m16tail) -> (47,0x126b)
        DD      FAR PTR @Op47_1292$qnv    ; 0x2cb0 EMITTED (m16tail) -> (47,0x1292)
        DD      FAR PTR @Op47_12b9$qnv    ; 0x2cb4 EMITTED (m16tail) -> (47,0x12b9)
        DD      FAR PTR @Op47_12e0$qnv    ; 0x2cb8 EMITTED (m16tail) -> (47,0x12e0)
        DD      FAR PTR @Op47_1307$qnv    ; 0x2cbc EMITTED (m16tail) -> (47,0x1307)
        DD      FAR PTR @Op47_132e$qnv    ; 0x2cc0 EMITTED (m16tail) -> (47,0x132e)
; ===== [0x2cc4,0x2cc8) post-table zero pad (4 B)
        DB      000h,000h,000h,000h                          ; 0x2cc4
; ===== [0x2cc8,0x2cf9) the runStage diagnostic (48 ch + NUL) = block-6 tail
        DB      042h, 061h, 064h, 020h, 069h, 06Eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06Fh, 06Eh, 020h, 074h, 079h, 070h, 065h, 020h, 069h, 06Eh, 020h, 041h, 063h, 074h, 069h, 06Fh, 06Eh, 053h, 065h, 071h, 075h, 065h, 06Eh, 063h, 065h, 03Ah, 03Ah, 072h, 075h, 06Eh, 053h, 074h, 061h, 067h, 065h, 000h  ; 0x2cc8
_DATA   ENDS
DGROUP  GROUP _DATA

        END

