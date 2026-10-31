; UH009.ASM - UNLOCK.EXE ord-1 _TEXT head cell [0x07ce,0x09f7) (553 B of
;         21366; head plane [0x01a4,0x09f7) = 9 vendor fns after the
;         420-B C0W head; the U-side chain; window 9 of 9,
;         sizes 182/36/425/5/795/8/121/6/553 = 2,131).
; ; HEAD TWIN (readout 105, the exe_twin-style law): spans equal 9/9;
;         the 73 fixup rows record-identical H==U; 18 data bytes differ
;         in 9 DGROUP words, every delta H = U + 0x7EE (the per-binary
;         DGROUP class) - per-side stems, bytes from this side's own EXE.
; FP sites in this cell: 23 (t1 bins 4:3, 5:15, 6:5); the rows ride the FP
;         MACRO carrier (TASM 4.1 has no FP mnemonic - measured); the
;         sidecar FIXUPPs inject host-side (fp_sidecar.py, manifest
;         fp_sites.json; mpo = soff - 0x07ce).
; SEGMENT BYTE from the start (odd window starts 0x0427/0x0747/0x074f;
;         the band boundary 0x09f7 is odd too - no pad anywhere).
; Mints: @Op1_07ce$qnv (the head mint law). The WINMAIN alias is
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

        PUBLIC  @Op1_07ce$qnv

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN07ce:
@Op1_07ce$qnv:                           ; = FN07CE (the ord-1 head wiring public, the head mint law)
        DB 055h, 08bh, 0ech, 083h, 0ech, 010h, 056h, 057h, 0c7h, 046h, 0feh, 000h, 080h, 0c7h, 046h, 0fch ; 0x07ce
        DB 00ah, 000h, 006h, 0c4h, 07eh, 010h, 0b8h, 0ffh, 07fh, 08bh, 05eh, 004h, 026h, 08bh, 009h, 021h ; 0x07de
        DB 04eh, 0feh, 026h, 021h, 001h, 0d1h, 0ebh, 0d1h, 0ebh, 0d1h, 0e3h, 02eh, 0ffh, 0a7h, 0feh, 007h ; 0x07ee
        DB 004h, 008h, 00ah, 008h, 010h, 008h                                                             ; 0x07fe
        FP @Op4_0000$qnv 09bh, 026h, 0d9h, 005h                                                           ; 0x0804 05 07 -> (4,0x0000) FP-HINT (054)
        DB 0ebh, 017h                                                                                     ; 0x0808
        FP @Op4_0000$qnv 09bh, 026h, 0ddh, 005h                                                           ; 0x080a 05 07 -> (4,0x0000) FP-HINT (054)
        DB 0ebh, 011h, 026h, 023h, 045h, 008h, 03dh, 0ffh, 07fh, 074h, 004h, 026h, 080h, 025h, 0f0h       ; 0x080e
        FP @Op4_0000$qnv 09bh, 026h, 0dbh, 02dh                                                           ; 0x081d 05 07 -> (4,0x0000) FP-HINT (054)
        DB 033h, 0dbh, 0d1h, 0e1h, 0d1h, 0d3h, 0c4h, 07eh, 00ah, 026h, 089h, 01dh                         ; 0x0821
        FP @Op5_0000$qnv 09bh, 0d9h, 0e5h                                                                 ; 0x082d 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0fah                                                           ; 0x0830 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x0834 05 07 -> (6,0x0000) FP-HINT (054)
        DB 08bh, 046h, 0fah, 080h, 0e4h, 047h, 080h, 0fch, 040h, 074h, 016h, 080h, 0fch, 005h, 074h, 00ch ; 0x0836
        DB 080h, 0fch, 001h, 074h, 002h, 0ebh, 038h, 0bah, 0feh, 07fh, 0ebh, 02dh, 0bah, 0ffh, 07fh, 0ebh ; 0x0846
        DB 028h, 0bah, 001h, 000h, 0b0h, 030h, 0c4h, 07eh, 00ah, 026h, 0c7h, 005h, 000h, 000h, 08bh, 04eh ; 0x0856
        DB 00eh, 00bh, 0c9h, 07fh, 003h, 0f7h, 0d9h, 041h, 083h, 0f9h, 028h, 076h, 003h, 0b9h, 028h, 000h ; 0x0866
        DB 0fch, 0c4h, 07eh, 006h, 0f3h, 0aah, 032h, 0c0h, 0aah                                           ; 0x0876
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x087f 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0e9h, 04fh, 001h                                                                               ; 0x0882
        FP @Op5_0000$qnv 09bh, 0d9h, 0c0h                                                                 ; 0x0885 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0dbh, 07eh, 0f0h                                                           ; 0x0888 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x088c 05 07 -> (6,0x0000) FP-HINT (054)
        DB 08bh, 046h, 0f8h, 02dh, 0ffh, 03fh, 0bah, 010h, 04dh, 0f7h, 0eah, 093h, 0b4h, 04dh, 08ah, 046h ; 0x088e
        DB 0f7h, 0d0h, 0e0h, 0f6h, 0e4h, 003h, 0c3h, 083h, 0d2h, 000h, 0f7h, 0d8h, 083h, 0d2h, 000h, 08bh ; 0x089e
        DB 046h, 00eh, 00bh, 0c0h, 07fh, 006h, 0f7h, 0d8h, 003h, 0c2h, 07ch, 09dh, 03dh, 012h, 000h, 07eh ; 0x08ae
        DB 003h, 0b8h, 012h, 000h, 08bh, 0d8h, 02bh, 0c2h, 074h, 028h, 08bh, 0f0h, 07dh, 002h, 0f7h, 0d8h ; 0x08be
        DB 03dh, 044h, 013h, 07eh, 003h, 0b8h, 044h, 013h, 050h, 090h, 00eh, 0e8h, 02ch, 005h, 058h, 00bh ; 0x08ce
        DB 0f6h, 07fh, 007h                                                                               ; 0x08de
        FP @Op5_0000$qnv 09bh, 0deh, 0f9h                                                                 ; 0x08e1 05 07 -> (5,0x0000) FP-HINT (054)
        DB 003h, 0c6h, 0ebh, 0deh                                                                         ; 0x08e4
        FP @Op5_0000$qnv 09bh, 0deh, 0c9h                                                                 ; 0x08e8 05 07 -> (5,0x0000) FP-HINT (054)
        DB 096h, 02bh, 0c6h, 0ebh, 0d6h, 053h, 090h, 00eh, 0e8h, 012h, 005h, 058h                         ; 0x08eb
        FP @Op5_0000$qnv 09bh, 0d8h, 0d9h                                                                 ; 0x08f7 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0fah                                                           ; 0x08fa 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x08fe 05 07 -> (6,0x0000) FP-HINT (054)
        DB 0f6h, 046h, 0fbh, 045h, 074h, 014h, 042h, 043h, 083h, 0fbh, 012h, 077h, 006h, 083h, 07eh, 00eh ; 0x0900
        DB 000h, 07eh, 02dh                                                                               ; 0x0910
        FP @Op5_0000$qnv 09bh, 0deh, 076h, 0fch                                                           ; 0x0913 05 07 -> (5,0x0000) FP-HINT (054)
        DB 04bh, 0ebh, 026h, 08bh, 0c3h, 048h, 050h, 090h, 00eh, 0e8h, 0e5h, 004h, 058h                   ; 0x0917
        FP @Op5_0000$qnv 09bh, 0d8h, 0d9h                                                                 ; 0x0924 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0fah                                                           ; 0x0927 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x092b 05 07 -> (6,0x0000) FP-HINT (054)
        DB 0f6h, 046h, 0fbh, 041h, 075h, 00dh, 04ah, 04bh, 083h, 07eh, 00eh, 000h, 07eh, 005h             ; 0x092d
        FP @Op5_0000$qnv 09bh, 0deh, 04eh, 0fch                                                           ; 0x093b 05 07 -> (5,0x0000) FP-HINT (054)
        DB 043h, 00bh, 0dbh, 07ch, 02fh                                                                   ; 0x093f
        FP @Op5_0000$qnv 09bh, 0d9h, 0fch                                                                 ; 0x0944 05 07 -> (5,0x0000) FP-HINT (054)
        DB 08ch, 0d7h, 08eh, 0c7h, 08dh, 07eh, 0f0h, 053h, 052h, 0e8h, 0b7h, 000h, 05ah, 05bh, 0c4h, 07eh ; 0x0947
        DB 006h, 003h, 0fbh, 057h, 032h, 0c0h, 0fdh, 0aah, 08dh, 076h, 0f0h, 0b9h, 004h, 000h             ; 0x0957
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x0965 05 07 -> (6,0x0000) FP-HINT (054)
        DB 00bh, 0dbh, 075h, 00fh, 036h, 08ah, 02ch, 080h, 0f5h, 001h, 074h, 022h                         ; 0x0967
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh                                                                 ; 0x0973 05 07 -> (5,0x0000) FP-HINT (054)
        DB 05fh, 0e9h, 0ddh, 0feh, 036h, 08ah, 004h, 046h, 08ah, 0e0h, 0d2h, 0ech, 024h, 00fh, 005h, 030h ; 0x0976
        DB 030h, 0aah, 00ah, 0e8h, 04bh, 074h, 008h, 08ah, 0c4h, 0aah, 00ah, 0e8h, 04bh, 075h, 0e5h, 05bh ; 0x0986
        DB 080h, 0e5h, 00fh, 075h, 011h, 042h, 083h, 07eh, 00eh, 000h, 07fh, 004h, 026h, 0c6h, 007h, 030h ; 0x0996
        DB 043h, 026h, 0c6h, 045h, 001h, 031h, 08bh, 04eh, 00eh, 00bh, 0c9h, 07fh, 004h, 0f7h, 0d9h, 003h ; 0x09a6
        DB 0cah, 083h, 0f9h, 028h, 076h, 003h, 0b9h, 028h, 000h, 026h, 0c6h, 007h, 000h, 08bh, 0c3h, 02bh ; 0x09b6
        DB 046h, 006h, 02bh, 0c8h, 076h, 008h, 026h, 0c7h, 007h, 030h, 000h, 043h, 0e2h, 0f8h, 0fch, 0c4h ; 0x09c6
        DB 07eh, 010h, 08bh, 05eh, 004h, 08bh, 04eh, 0feh, 026h, 009h, 009h, 007h, 08bh, 0c2h, 0ebh, 000h ; 0x09d6
        DB 05fh, 05eh, 0c9h, 0c2h, 010h, 000h, 050h, 051h, 0b0h, 064h, 0b1h, 004h, 092h, 0f6h, 0f2h, 08ah ; 0x09e6
        DB 0d4h                                                                                           ; 0x09f6

_TEXT  ENDS
        END
