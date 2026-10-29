; UH007.ASM - UNLOCK.EXE ord-1 _TEXT head cell [0x074f,0x07c8) (121 B of
;         21366; head plane [0x01a4,0x09f7) = 9 vendor fns after the
;         420-B C0W head; the U-side chain; window 7 of 9,
;         sizes 182/36/425/5/795/8/121/6/553 = 2,131).
; ; HEAD TWIN (readout 105, the exe_twin-style law): spans equal 9/9;
;         the 73 fixup rows record-identical H==U; 18 data bytes differ
;         in 9 DGROUP words, every delta H = U + 0x7EE (the per-binary
;         DGROUP class) - per-side stems, bytes from this side's own EXE.
; FP sites in this cell: 16 (t1 bins 4:3, 5:10, 6:3); the rows ride the FP
;         MACRO carrier (TASM 4.1 has no FP mnemonic - measured); the
;         sidecar FIXUPPs inject host-side (fp_sidecar.py, manifest
;         fp_sites.json; mpo = soff - 0x074f).
; SEGMENT BYTE from the start (odd window starts 0x0427/0x0747/0x074f;
;         the band boundary 0x09f7 is odd too - no pad anywhere).
; Mints: @Op1_074f$qnv (the head mint law). The WINMAIN alias is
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

        EXTRN   @Op4_0000$qnv:FAR
        EXTRN   @Op5_0000$qnv:FAR
        EXTRN   @Op6_0000$qnv:FAR

        .286

        PUBLIC  @Op1_074f$qnv

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN074f:
@Op1_074f$qnv:                           ; = FN074F (the ord-1 head wiring public, the head mint law)
        DB 055h, 08bh, 0ech, 083h, 0ech, 00ah, 056h, 08bh, 076h, 008h                                     ; 0x074f
        FP @Op5_0000$qnv 09bh, 0dbh, 07eh, 0f6h                                                           ; 0x0759 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0f7h, 0c6h, 004h, 000h, 074h, 027h, 06ah, 001h                                                 ; 0x075d
        FP @Op5_0000$qnv 09bh, 0dbh, 06eh, 0f6h                                                           ; 0x0765 05 07 -> (5,0x0000) FP-HINT (054)
        DB 083h, 0ech, 00ah                                                                               ; 0x0769
        FP @Op5_0000$qnv 09bh, 0dbh, 07eh, 0e8h                                                           ; 0x076c 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 006h, 0b8h, 036h                                                     ; 0x0770 05 07 -> (5,0x0000) FP-HINT (054)
        DB 083h, 0ech, 008h                                                                               ; 0x0775
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0e0h                                                           ; 0x0778 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x077c 05 07 -> (6,0x0000) FP-HINT (054)
        DB 0e8h, 023h, 0fah, 0c4h, 05eh, 004h                                                             ; 0x077e
        FP @Op4_0000$qnv 09bh, 026h, 0ddh, 01fh                                                           ; 0x0784 05 07 -> (4,0x0000) FP-HINT (054)
        DB 0ebh, 038h, 0f7h, 0c6h, 008h, 000h, 074h, 00dh, 0c4h, 05eh, 004h                               ; 0x0788
        FP @Op5_0000$qnv 09bh, 0dbh, 06eh, 0f6h                                                           ; 0x0793 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op4_0000$qnv 09bh, 026h, 0dbh, 03fh                                                           ; 0x0797 05 07 -> (4,0x0000) FP-HINT (054)
        DB 0ebh, 025h, 06ah, 000h                                                                         ; 0x079b
        FP @Op5_0000$qnv 09bh, 0dbh, 06eh, 0f6h                                                           ; 0x079f 05 07 -> (5,0x0000) FP-HINT (054)
        DB 083h, 0ech, 00ah                                                                               ; 0x07a3
        FP @Op5_0000$qnv 09bh, 0dbh, 07eh, 0e8h                                                           ; 0x07a6 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 006h, 02ch, 037h                                                     ; 0x07aa 05 07 -> (5,0x0000) FP-HINT (054)
        DB 083h, 0ech, 008h                                                                               ; 0x07af
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0e0h                                                           ; 0x07b2 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x07b6 05 07 -> (6,0x0000) FP-HINT (054)
        DB 0e8h, 0e9h, 0f9h, 0c4h, 05eh, 004h                                                             ; 0x07b8
        FP @Op4_0000$qnv 09bh, 026h, 0d9h, 01fh                                                           ; 0x07be 05 07 -> (4,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x07c2 05 07 -> (6,0x0000) FP-HINT (054)
        DB 05eh, 0c9h, 0c3h, 045h                                                                         ; 0x07c4

_TEXT  ENDS
        END
