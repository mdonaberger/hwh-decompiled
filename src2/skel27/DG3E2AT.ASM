; DG3E2AT.ASM - the DGROUP-stage cell for block 18, the seg-55 pair:
; [0x3e2a,0x3e3a) = 16 B of MAIN16.DLL ord 57 (ticket
; 003-task-dgroup-steps12, org run 20261022-1540, 2026-10-22; extended
; +8 B at [0x3e32,0x3e3a) by 001-r1 = the FD07BA.OBJ DGROUP re-home).
;
; STRUCTURE: two far-pointer slots, CONVERTED to real loc=3 POINTER
; fixups (ticket 001-task-fixpar, org 20261023-0226 — the DT27 defer is
; closed early: the ord-55 band landed byte-equal, so the EH-band labels
; exist at cand-space 0x0060/0x01b9). Targets = the @Op55_0060$qnv
; (T000006A) / @Op55_01b9$qnv (T55B) publics. Predicted NE records:
; st3 alg0 (55,0x0060)/(55,0x01b9). Image law: TLINK overwrites the
; LEDATA with ff ff 00 00 (the fixpar record law).
;
; WIRING (spec sec.8 step 2): FINAL slot directly after DG3D28T (blocks
; 16+17) and directly before the block-19 RTL RTTI/EH zone. Parks at the
; app-data head until the walls land
; (src2/target/dgroup-steps-2026-10-22.md sec.3). 8 B even.
;
; SEGMENT: _DATA WORD USE16 PUBLIC 'DATA' in DGROUP. TASM /ml /t.

        .286

        EXTRN   @Op55_0060$qnv:FAR
        EXTRN   @Op55_01b9$qnv:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'

; ===== [0x3e2a,0x3e32) the seg-55 pair (2 EMITTED slots) = block 18
        DD      @Op55_0060$qnv                          ; 0x3e2a st3 -> (55,0x0060) EMITTED
        DD      @Op55_01b9$qnv                          ; 0x3e2e st3 -> (55,0x01b9) EMITTED
; ===== [0x3e32,0x3e3a) 8 B RE-HOMED 001-r1: the FD07BA.OBJ DGROUP datum
;       (its two 4-B `char FD_FMT_E[42][4] = {0,0,0,0}` stand-ins,
;       src2/app/FD07BA.CPP tail). FD07BA.OBJ's link retirement (lane 002)
;       dropped these 8 B between DG3E2AT and DG3E3AT; the whole DGROUP
;       string table shifted 8 B early (corridor OPEN, len -8, seg-57
;       differ 2,059 from 0x3f40). Target bytes = 8 x 00 (verified at
;       [0x3e32,0x3e3a)); DO NOT re-link FD07BA.OBJ (would duplicate the
;       band text in SEG28C).
        DB      000h,000h,000h,000h,000h,000h,000h,000h ; 0x3e32
_DATA   ENDS
DGROUP  GROUP _DATA

        END

