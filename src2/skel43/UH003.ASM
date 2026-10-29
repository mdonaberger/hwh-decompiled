; UH003.ASM - UNLOCK.EXE ord-1 _TEXT head cell [0x027e,0x0427) (425 B of
;         21366; head plane [0x01a4,0x09f7) = 9 vendor fns after the
;         420-B C0W head; the U-side chain; window 3 of 9,
;         sizes 182/36/425/5/795/8/121/6/553 = 2,131).
; ; HEAD TWIN (readout 105, the exe_twin-style law): spans equal 9/9;
;         the 73 fixup rows record-identical H==U; 18 data bytes differ
;         in 9 DGROUP words, every delta H = U + 0x7EE (the per-binary
;         DGROUP class) - per-side stems, bytes from this side's own EXE.
; FP sites in this cell: 0; the rows ride the FP
;         MACRO carrier (TASM 4.1 has no FP mnemonic - measured); the
;         sidecar FIXUPPs inject host-side (fp_sidecar.py, manifest
;         fp_sites.json; mpo = soff - 0x027e).
; SEGMENT BYTE from the start (odd window starts 0x0427/0x0747/0x074f;
;         the band boundary 0x09f7 is odd too - no pad anywhere).
; Mints: @Op1_027e$qnv (the head mint law). The WINMAIN alias is
;         load-bearing: C0WG.ASM:30 extrn WINMAIN:DIST re-homes here the
;         moment DGMAIN.OBJ leaves the link (readout 105 sec 3).
; SESSION-19/20 LAW: DB-verbatim + FP carriers only; gated by
;         obj_gate.py --asm (TASM-truth). Ticket 109-headwave106,
;         org run 20261028, lane HeadWave106. NO wiring, NO BOOT here
;         (the CEO applies the RSP graft + the STAGE43/S43.BAT rows).


        .286

        PUBLIC  @Op1_027e$qnv

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN027e:
@Op1_027e$qnv:                           ; = FN027E (the ord-1 head wiring public, the head mint law)
        DB 055h, 08bh, 0ech, 083h, 0ech, 032h, 056h, 057h, 0c4h, 01eh, 048h, 042h, 026h, 08ah, 007h, 088h ; 0x027e
        DB 046h, 0fbh, 006h, 08bh, 046h, 00eh, 03dh, 028h, 000h, 076h, 006h, 0b8h, 028h, 000h, 089h, 046h ; 0x028e
        DB 00eh, 089h, 046h, 0fch, 08ah, 056h, 008h, 080h, 0e2h, 0dfh, 080h, 0fah, 046h, 075h, 00bh, 0f7h ; 0x029e
        DB 0d8h, 07eh, 010h, 02bh, 0c0h, 089h, 046h, 00eh, 0ebh, 009h, 00bh, 0c0h, 07fh, 005h, 0b8h, 001h ; 0x02ae
        DB 000h, 0ebh, 009h, 080h, 0fah, 045h, 075h, 004h, 040h, 0ffh, 046h, 00eh, 0ffh, 076h, 012h, 0ffh ; 0x02be
        DB 076h, 010h, 050h, 016h, 08dh, 05eh, 0feh, 053h, 016h, 08dh, 076h, 0ceh, 056h, 08bh, 046h, 004h ; 0x02ce
        DB 050h, 0e8h, 0ech, 004h, 093h, 0c4h, 07eh, 00ah, 0fch, 081h, 0fbh, 0ffh, 07fh, 074h, 008h, 081h ; 0x02de
        DB 0fbh, 0feh, 07fh, 074h, 015h, 0ebh, 025h, 0b8h, 02bh, 049h, 083h, 07eh, 0feh, 000h, 074h, 002h ; 0x02ee
        DB 040h, 040h, 0abh, 0b8h, 04eh, 046h, 0abh, 0e9h, 013h, 001h, 0b8h, 02bh, 04eh, 083h, 07eh, 0feh ; 0x02fe
        DB 000h, 074h, 002h, 040h, 040h, 0abh, 0b0h, 041h, 0abh, 0e9h, 001h, 001h, 080h, 07eh, 0feh, 000h ; 0x030e
        DB 074h, 003h, 0b0h, 02dh, 0aah, 08ah, 056h, 008h, 080h, 0e2h, 05fh, 080h, 0fah, 046h, 074h, 016h ; 0x031e
        DB 080h, 0fah, 045h, 074h, 079h, 083h, 0fbh, 0fdh, 07ch, 074h, 08bh, 046h, 00eh, 00bh, 0c0h, 075h ; 0x032e
        DB 001h, 040h, 03bh, 0d8h, 07fh, 068h, 083h, 0fbh, 028h, 07fh, 063h, 00bh, 0dbh, 07fh, 011h, 08ah ; 0x033e
        DB 066h, 0fbh, 0b0h, 030h, 0abh, 0b9h, 001h, 000h, 074h, 009h, 0b0h, 030h, 0aah, 043h, 075h, 0fch ; 0x034e
        DB 0b9h, 000h, 000h, 036h, 0ach, 00ah, 0c0h, 074h, 00bh, 0aah, 04bh, 075h, 0f6h, 08ah, 046h, 0fbh ; 0x035e
        DB 0aah, 041h, 0ebh, 0efh, 08bh, 046h, 00eh, 003h, 04eh, 0fch, 03bh, 0c1h, 076h, 00dh, 02bh, 0c1h ; 0x036e
        DB 08bh, 0c8h, 003h, 0d8h, 0b0h, 030h, 0f3h, 0aah, 04bh, 074h, 019h, 04bh, 074h, 016h, 080h, 07eh ; 0x037e
        DB 006h, 000h, 075h, 010h, 08ah, 056h, 008h, 08bh, 04eh, 00ah, 087h, 0dfh, 08ah, 076h, 0fbh, 0e8h ; 0x038e
        DB 0bah, 0feh, 087h, 0fbh, 03bh, 07eh, 00ah, 075h, 003h, 0b0h, 030h, 0aah, 0ebh, 06fh, 036h, 0adh ; 0x039e
        DB 0aah, 08ah, 046h, 0fbh, 00ah, 0e4h, 075h, 009h, 080h, 07eh, 006h, 000h, 074h, 023h, 0aah, 0ebh ; 0x03ae
        DB 020h, 0aah, 08ah, 0c4h, 0aah, 036h, 0ach, 00ah, 0c0h, 075h, 0f9h, 080h, 07eh, 006h, 000h, 075h ; 0x03be
        DB 010h, 08ah, 056h, 008h, 08bh, 04eh, 00ah, 087h, 0dfh, 08ah, 076h, 0fbh, 0e8h, 07dh, 0feh, 087h ; 0x03ce
        DB 0fbh, 0b0h, 020h, 022h, 046h, 008h, 00ch, 045h, 0aah, 0b8h, 02bh, 02dh, 04bh, 07dh, 004h, 086h ; 0x03de
        DB 0c4h, 0f7h, 0dbh, 0aah, 093h, 0b9h, 030h, 030h, 03dh, 063h, 000h, 076h, 019h, 03dh, 0e7h, 003h ; 0x03ee
        DB 076h, 00ah, 099h, 0bbh, 0e8h, 003h, 0f7h, 0f3h, 002h, 0c1h, 0aah, 092h, 0b3h, 064h, 0f6h, 0f3h ; 0x03fe
        DB 002h, 0c1h, 0aah, 086h, 0c4h, 098h, 0b3h, 00ah, 0f6h, 0f3h, 003h, 0c1h, 0abh, 032h, 0c0h, 0aah ; 0x040e
        DB 007h, 0ebh, 000h, 05fh, 05eh, 0c9h, 0c2h, 010h, 000h                                           ; 0x041e

_TEXT  ENDS
        END
