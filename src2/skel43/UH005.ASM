; UH005.ASM - UNLOCK.EXE ord-1 _TEXT head cell [0x042c,0x0747) (795 B of
;         21366; head plane [0x01a4,0x09f7) = 9 vendor fns after the
;         420-B C0W head; the U-side chain; window 5 of 9,
;         sizes 182/36/425/5/795/8/121/6/553 = 2,131).
; ; HEAD TWIN (readout 105, the exe_twin-style law): spans equal 9/9;
;         the 73 fixup rows record-identical H==U; 18 data bytes differ
;         in 9 DGROUP words, every delta H = U + 0x7EE (the per-binary
;         DGROUP class) - per-side stems, bytes from this side's own EXE.
; FP sites in this cell: 15 (t1 bins 5:14, 6:1); the rows ride the FP
;         MACRO carrier (TASM 4.1 has no FP mnemonic - measured); the
;         sidecar FIXUPPs inject host-side (fp_sidecar.py, manifest
;         fp_sites.json; mpo = soff - 0x042c).
; SEGMENT BYTE from the start (odd window starts 0x0427/0x0747/0x074f;
;         the band boundary 0x09f7 is odd too - no pad anywhere).
; Mints: @Op1_042c$qnv (the head mint law). The WINMAIN alias is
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

        PUBLIC  @Op1_042c$qnv

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN042c:
@Op1_042c$qnv:                           ; = FN042C (the ord-1 head wiring public, the head mint law)
        DB 055h, 08bh, 0ech, 083h, 0ech, 01ah, 056h, 057h, 0c6h, 046h, 0fbh, 000h, 0c6h, 046h, 0fah, 001h ; 0x042c
        DB 0c6h, 046h, 0f9h, 000h, 0c6h, 046h, 0f8h, 000h, 0c6h, 046h, 0f7h, 000h, 0c7h, 046h, 0f4h, 000h ; 0x043c
        DB 000h, 0c7h, 046h, 0f2h, 001h, 000h                                                             ; 0x044c
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh                                                                 ; 0x0452 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0dbh, 07eh, 0e8h                                                           ; 0x0455 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x0459 05 07 -> (6,0x0000) FP-HINT (054)
        DB 0c4h, 01eh, 048h, 042h, 026h, 08ah, 007h, 088h, 046h, 0e7h, 0beh, 000h, 080h, 0bfh, 0feh, 0ffh ; 0x045b
        DB 0ffh, 046h, 0f4h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 056h, 004h, 083h, 0c4h, 004h, 00bh ; 0x046b
        DB 0c0h, 07dh, 003h, 0e9h, 083h, 000h, 098h, 093h, 0f6h, 0c3h, 080h, 075h, 007h, 0f6h, 087h, 085h ; 0x047b
        DB 042h, 001h, 075h, 0dch, 093h, 0ffh, 04eh, 00ch, 07ch, 06ah, 03ch, 02bh, 074h, 007h, 03ch, 02dh ; 0x048b
        DB 075h, 036h, 0feh, 046h, 0fbh, 0feh, 046h, 0f9h, 0ffh, 04eh, 00ch, 07ch, 057h, 0ffh, 046h, 0f4h ; 0x049b
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 056h, 004h, 083h, 0c4h, 004h, 080h, 07eh, 0fah, 001h ; 0x04ab
        DB 075h, 016h, 080h, 07eh, 0f9h, 000h, 074h, 010h, 03ch, 049h, 074h, 006h, 03ch, 04eh, 074h, 005h ; 0x04bb
        DB 0ebh, 006h, 0e9h, 0e2h, 001h, 0e9h, 023h, 002h, 0c6h, 046h, 0fah, 000h, 03ah, 046h, 0e7h, 074h ; 0x04cb
        DB 032h, 03ch, 039h, 077h, 02bh, 03ch, 030h, 072h, 027h, 02ch, 030h, 098h, 047h, 07fh, 034h, 088h ; 0x04db
        DB 046h, 0e8h, 0bfh, 001h, 000h, 00ah, 0c0h, 075h, 0afh, 0f7h, 0dfh, 081h, 0feh, 000h, 080h, 074h ; 0x04eb
        DB 0a7h, 04eh, 0ebh, 0a4h, 0b0h, 065h, 0e9h, 090h, 000h, 0c7h, 046h, 0f2h, 0ffh, 0ffh, 0ebh, 06dh ; 0x04fb
        DB 0e9h, 086h, 000h, 081h, 0feh, 000h, 080h, 075h, 0edh, 02bh, 0f6h, 00bh, 0ffh, 07eh, 089h, 08bh ; 0x050b
        DB 0f7h, 0ebh, 085h, 083h, 0ffh, 005h, 077h, 014h, 093h, 0b8h, 00ah, 000h, 0f7h, 066h, 0e8h, 003h ; 0x051b
        DB 0c3h, 012h, 0d6h, 089h, 046h, 0e8h, 089h, 056h, 0eah, 0e9h, 06ch, 0ffh, 083h, 0ffh, 012h, 077h ; 0x052b
        DB 034h, 093h, 0b8h, 00ah, 000h, 0f7h, 066h, 0eeh, 089h, 046h, 0eeh, 0b8h, 00ah, 000h, 0f7h, 066h ; 0x053b
        DB 0ech, 089h, 046h, 0ech, 052h, 0b8h, 00ah, 000h, 0f7h, 066h, 0eah, 089h, 046h, 0eah, 052h, 0b8h ; 0x054b
        DB 00ah, 000h, 0f7h, 066h, 0e8h, 003h, 0c3h, 089h, 046h, 0e8h, 011h, 056h, 0eah, 05ah, 011h, 056h ; 0x055b
        DB 0ech, 05ah, 011h, 056h, 0eeh, 0e9h, 030h, 0ffh, 0c7h, 046h, 0f2h, 000h, 000h, 083h, 07eh, 00ch ; 0x056b
        DB 000h, 07ch, 010h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 050h, 0ffh, 056h, 006h, 083h, 0c4h, 006h ; 0x057b
        DB 0ffh, 04eh, 0f4h                                                                               ; 0x058b
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh                                                                 ; 0x058e 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0e9h, 000h, 001h, 083h, 0ffh, 0feh, 074h, 0dah, 081h, 0feh, 000h, 080h, 075h, 002h, 08bh, 0f7h ; 0x0591
        DB 089h, 07eh, 0fch, 089h, 076h, 0feh, 02bh, 0ffh, 03ch, 045h, 074h, 004h, 03ch, 065h, 075h, 054h ; 0x05a1
        DB 0ffh, 04eh, 00ch, 07ch, 05fh, 0ffh, 046h, 0f4h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 056h ; 0x05b1
        DB 004h, 083h, 0c4h, 004h, 03ch, 02bh, 074h, 007h, 03ch, 02dh, 075h, 017h, 0feh, 046h, 0f8h, 0ffh ; 0x05c1
        DB 04eh, 00ch, 07ch, 040h, 0ffh, 046h, 0f4h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 056h, 004h ; 0x05d1
        DB 083h, 0c4h, 004h, 03ch, 039h, 077h, 01dh, 02ch, 030h, 072h, 017h, 098h, 097h, 0bah, 00ah, 000h ; 0x05e1
        DB 0f7h, 0e2h, 003h, 0f8h, 081h, 0ffh, 044h, 013h, 07eh, 0d5h, 033h, 0ffh, 0c6h, 046h, 0f7h, 001h ; 0x05f1
        DB 0ebh, 0cdh, 004h, 030h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 050h, 0ffh, 056h, 006h, 083h, 0c4h ; 0x0601
        DB 006h, 0ffh, 04eh, 0f4h, 0f6h, 046h, 0f8h, 0ffh, 074h, 005h, 0f7h, 0dfh, 0f6h, 05eh, 0f7h, 08bh ; 0x0611
        DB 05eh, 0fch, 00bh, 0dbh, 07dh, 005h                                                             ; 0x0621
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh                                                                 ; 0x0627 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 068h, 08bh, 04eh, 0feh, 08bh, 0c1h, 003h, 0c7h, 080h, 07eh, 0f7h, 001h, 074h, 00bh, 080h ; 0x062a
        DB 07eh, 0f7h, 0ffh, 075h, 024h                                                                   ; 0x063a
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh                                                                 ; 0x063f 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 018h, 0b8h, 0ffh, 0ffh, 089h, 046h, 0e8h, 089h, 046h, 0eah, 089h, 046h, 0ech, 089h, 046h ; 0x0642
        DB 0eeh, 0c7h, 046h, 0f0h, 0feh, 07fh                                                             ; 0x0652
        FP @Op5_0000$qnv 09bh, 0dbh, 06eh, 0e8h                                                           ; 0x0658 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0c7h, 046h, 0f2h, 002h, 000h, 0ebh, 031h, 08bh, 0c3h, 083h, 0fbh, 012h, 076h, 003h, 0bbh, 012h ; 0x065c
        DB 000h, 003h, 0c1h, 02bh, 0cbh, 003h, 0f9h                                                       ; 0x066c
        FP @Op5_0000$qnv 09bh, 0dfh, 06eh, 0e8h                                                           ; 0x0673 05 07 -> (5,0x0000) FP-HINT (054)
        DB 08bh, 0c7h, 00bh, 0c0h, 074h, 017h, 07dh, 002h, 0f7h, 0d8h, 050h, 090h, 00eh, 0e8h, 081h, 007h ; 0x0677
        DB 058h, 00bh, 0ffh, 07dh, 005h                                                                   ; 0x0687
        FP @Op5_0000$qnv 09bh, 0deh, 0f9h                                                                 ; 0x068c 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 003h                                                                                     ; 0x068f
        FP @Op5_0000$qnv 09bh, 0deh, 0c9h                                                                 ; 0x0691 05 07 -> (5,0x0000) FP-HINT (054)
        DB 080h, 07eh, 0fbh, 000h, 074h, 003h                                                             ; 0x0694
        FP @Op5_0000$qnv 09bh, 0d9h, 0e0h                                                                 ; 0x069a 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0c4h, 07eh, 00eh, 08bh, 05eh, 0f4h, 026h, 001h, 01dh, 0c4h, 07eh, 012h, 08bh, 05eh, 0f2h, 026h ; 0x069d
        DB 089h, 01dh, 0e9h, 091h, 000h, 0ffh, 046h, 0f4h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 056h ; 0x06ad
        DB 004h, 083h, 0c4h, 004h, 0ffh, 04eh, 00ch, 07ch, 075h, 03ch, 04eh, 075h, 071h, 0ffh, 046h, 0f4h ; 0x06bd
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 056h, 004h, 083h, 0c4h, 004h, 0ffh, 04eh, 00ch, 07ch ; 0x06cd
        DB 05dh, 03ch, 046h, 075h, 059h, 080h, 07eh, 0fbh, 000h, 074h, 007h                               ; 0x06dd
        FP @Op5_0000$qnv 09bh, 0d9h, 006h, 020h, 037h                                                     ; 0x06e8 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 005h                                                                                     ; 0x06ed
        FP @Op5_0000$qnv 09bh, 0d9h, 006h, 01ch, 037h                                                     ; 0x06ef 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 0a7h, 0ffh, 046h, 0f4h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 056h, 004h, 083h, 0c4h ; 0x06f4
        DB 004h, 0ffh, 04eh, 00ch, 07ch, 031h, 03ch, 041h, 075h, 02dh, 0ffh, 046h, 0f4h, 0ffh, 076h, 00ah ; 0x0704
        DB 0ffh, 076h, 008h, 0ffh, 056h, 004h, 083h, 0c4h, 004h, 0ffh, 04eh, 00ch, 07ch, 019h, 03ch, 04eh ; 0x0714
        DB 075h, 015h, 080h, 07eh, 0fbh, 000h, 074h, 007h                                                 ; 0x0724
        FP @Op5_0000$qnv 09bh, 0d9h, 006h, 028h, 037h                                                     ; 0x072c 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 005h                                                                                     ; 0x0731
        FP @Op5_0000$qnv 09bh, 0d9h, 006h, 024h, 037h                                                     ; 0x0733 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0e9h, 062h, 0ffh, 0c7h, 046h, 0f2h, 000h, 000h, 0e9h, 030h, 0feh, 05fh, 05eh, 0c9h, 0c3h       ; 0x0738

_TEXT  ENDS
        END
