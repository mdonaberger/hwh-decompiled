; UH001.ASM - UNLOCK.EXE ord-1 _TEXT head cell [0x01a4,0x025a) (182 B of
;         21366; head plane [0x01a4,0x09f7) = 9 vendor fns after the
;         420-B C0W head; the U-side chain; window 1 of 9,
;         sizes 182/36/425/5/795/8/121/6/553 = 2,131).
; ; HEAD TWIN (readout 105, the exe_twin-style law): spans equal 9/9;
;         the 73 fixup rows record-identical H==U; 18 data bytes differ
;         in 9 DGROUP words, every delta H = U + 0x7EE (the per-binary
;         DGROUP class) - per-side stems, bytes from this side's own EXE.
; FP sites in this cell: 18 (t1 bins 5:17, 6:1); the rows ride the FP
;         MACRO carrier (TASM 4.1 has no FP mnemonic - measured); the
;         sidecar FIXUPPs inject host-side (fp_sidecar.py, manifest
;         fp_sites.json; mpo = soff - 0x01a4).
; SEGMENT BYTE from the start (odd window starts 0x0427/0x0747/0x074f;
;         the band boundary 0x09f7 is odd too - no pad anywhere).
; Mints: @Op1_01a4$qnv + the WINMAIN alias (the head mint law). The WINMAIN alias is
;         load-bearing: C0WG.ASM:30 extrn WINMAIN:DIST re-homes here the
;         moment DGMAIN.OBJ leaves the link (readout 105 sec 3).
; SESSION-19/20 LAW: DB-verbatim + FP carriers only; gated by
;         obj_gate.py --asm (TASM-truth). Ticket 109-headwave106,
;         org run 20261028, lane HeadWave106. NO wiring, NO BOOT here
;         (the CEO applies the RSP graft + the STAGE43/S43.BAT rows).

FP      MACRO   s1,b1,b2,b3,b4,b5,b6
        DB      b1
        IFNB    <b2>
        DB      b2
        ENDIF
        IFNB    <b3>
        DB      b3
        ENDIF
        IFNB    <b4>
        DB      b4
        ENDIF
        IFNB    <b5>
        DB      b5
        ENDIF
        IFNB    <b6>
        DB      b6
        ENDIF
        ENDM

        EXTRN   @Op5_0000$qnv:FAR
        EXTRN   @Op6_0000$qnv:FAR

        .286

        PUBLIC  @Op1_01a4$qnv
        PUBLIC  WINMAIN

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN01a4:
@Op1_01a4$qnv:                           ; = FN01A4 (the ord-1 head wiring public, the head mint law)
WINMAIN:
        DB 055h, 08bh, 0ech, 083h, 0ech, 00ch, 033h, 0c9h, 0b8h, 0feh, 043h, 0bbh, 0cdh, 03bh, 083h, 07eh ; 0x01a4
        DB 016h, 000h, 075h, 006h, 0b8h, 07eh, 040h, 0bbh, 06ah, 03fh, 08bh, 056h, 014h, 0d1h, 0e2h, 0d1h ; 0x01b4
        DB 0d1h, 0d1h, 0eah, 081h, 0fah, 0ffh, 07fh, 074h, 067h, 03bh, 0d0h, 074h, 008h, 07eh, 03bh       ; 0x01c4
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 004h                                                           ; 0x01d3 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 04ch                                                                                     ; 0x01d7
        FP @Op5_0000$qnv 09bh, 0d9h, 07eh, 0feh                                                           ; 0x01d9 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0b8h, 000h, 00ch                                                                               ; 0x01dd
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x01e0 05 07 -> (6,0x0000) FP-HINT (054)
        DB 00bh, 046h, 0feh, 089h, 046h, 0fch                                                             ; 0x01e2
        FP @Op5_0000$qnv 09bh, 0d9h, 06eh, 0fch                                                           ; 0x01e8 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0dbh, 06eh, 00ch                                                           ; 0x01ec 05 07 -> (5,0x0000) FP-HINT (054)
        DB 083h, 07eh, 016h, 000h, 075h, 00ah                                                             ; 0x01f0
        FP @Op5_0000$qnv 09bh, 0d9h, 05eh, 004h                                                           ; 0x01f6 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 046h, 004h                                                           ; 0x01fa 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 008h                                                                                     ; 0x01fe
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 004h                                                           ; 0x0200 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 004h                                                           ; 0x0204 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 06eh, 0feh                                                           ; 0x0208 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 048h, 08bh, 0c2h, 00bh, 046h, 012h, 00bh, 046h, 010h, 00bh, 046h, 00eh, 00bh, 046h, 00ch ; 0x020c
        DB 074h, 016h, 03bh, 0d3h, 07dh, 012h                                                             ; 0x021c
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh                                                                 ; 0x0222 05 07 -> (5,0x0000) FP-HINT (054)
        DB 00bh, 0c9h, 074h, 003h                                                                         ; 0x0225
        FP @Op5_0000$qnv 09bh, 0d9h, 0e0h                                                                 ; 0x0229 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0c7h, 006h, 030h, 000h, 022h, 000h, 0ebh, 022h, 083h, 07eh, 016h, 000h, 074h, 00eh             ; 0x022c
        FP @Op5_0000$qnv 09bh, 0dbh, 06eh, 00ch                                                           ; 0x023a 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0f4h                                                           ; 0x023e 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 0f4h                                                           ; 0x0242 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 00ch                                                                                     ; 0x0246
        FP @Op5_0000$qnv 09bh, 0dbh, 06eh, 00ch                                                           ; 0x0248 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 05eh, 0f4h                                                           ; 0x024c 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 046h, 0f4h                                                           ; 0x0250 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 000h, 0c9h, 0c2h, 014h, 000h                                                             ; 0x0254

_TEXT  ENDS
        END
