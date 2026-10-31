; O53_1732.ASM - MAIN16.DLL ord-53 cell [0x1732,0x19b9) (647 B of 7383; seg 53 gid 0x11a0, fn [0x1732,0x17c8) + run [0x17c8,0x1804) + fn [0x1804,0x1887) + run [0x1887,0x18c3) + the 2-fn chain [0x18c3..0x19b9) (18c3/1946)).
; Segment md5 0cb2b4dc6133372d06c8371d52c77446. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 38: st2 x7, st2+add x1, st3 x23, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG53C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform
; cost-rank order; both after the W3A/W2 groups - all between the wave-W1B
; block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG53C
; stub byte retires AND THE SEG53C PARKING LOT VACATES (see w3c-manifest.md
; SS1: SKELD53C/EXT27AV/EXT27AM/EXIT/IOERROR/PERROR/PUTC/SETARGV0/SUBALLOC
; rows drop from the link; the five carrier publics join the documented
; unresolved set - see w3c-manifest.md SS1/SS3).
; WORD SEGDEF (start 0x1732 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.

        .286

        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op7_025c$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op4_2908$qnv:FAR
        EXTRN   @Op4_294a$qnv:FAR
        EXTRN   @Op53_1cbb$qnv:FAR

SEG53C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG53C

        PUBLIC  @Op53_17c8$qnv, @Op53_17e0$qnv, @Op53_17ee$qnv
        PUBLIC  @Op53_1887$qnv, @Op53_189f$qnv, @Op53_18ad$qnv ; 111-lc54: st5 sidecar target mints (readout 111)

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah; 0x1732 | st2@ (57,0x3cfc) park @0x1733
        DD      FAR PTR @Op1_4106$qnv    ; 0x1740 EMITTED (m16tail) -> (1,0x4106)
        DB      0B8h, 0FFh, 0FFh, 0BBh, 0FFh, 0FFh  ; 0x1744 | 0x1740 | st5@ (53,0x1714) park @0x1748; st2@ (53,0x16ea) park @0x1745
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x174a st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x174f
        DB 0eeh, 050h                                                                        ; 0x175d
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x175f st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x1764
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x1772
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x1777 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x177c
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x1787 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x178c
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x179a
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x17a3 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x17a8
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x17b6
        DB      01Fh, 05Dh, 04Dh, 0CBh  ; 0x17c4
@Op53_17c8$qnv:
        DD      FAR PTR @Op4_2908$qnv    ; 0x17c8 EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0EEh, 0FFh, 000h, 000h  ; 0x17cc
        DD      FAR PTR @Op4_294a$qnv    ; 0x17d2 EMITTED (m16tail) -> (4,0x294a)
        DB      094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x17d6
@Op53_17e0$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x17e0 EMITTED (m16tail) -> (4,0x294a)
        DB      0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x17e4
@Op53_17ee$qnv:
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x17ee | st5@ (53,0x17c8) park @0x17fa
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x17fc | st5@ (53,0x17e0) park @0x1802; st2@ (57,0x3cfc) park @0x1805
        DB      0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 02Eh, 000h, 09Ah  ; 0x180a
        DD      FAR PTR @Op1_4106$qnv    ; 0x1812 EMITTED (m16tail) -> (1,0x4106)
        DB      0B8h, 0FFh  ; 0x1816 | 0x180a | st2@ (53,0x16ea) park @0x1817
        DB 0ffh, 0bbh, 0ffh, 0ffh                                                            ; 0x1818 | st5@ (53,0x17ee) park @0x181a
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x181c st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x1821
        DB 0ffh, 076h, 00ah                                                                    ; 0x182f
        PUBLIC  _O53_1832                   ; T32MINT T2 re-home mint (readout 102): iso-true 53:0x1832 = base 0x1732 + idx 0x100 (the fn2-body real label; G2 ledger row closes; vendor proof = the e8 rel16 -0x1d8 at 0x1908 -> 0x190a-0x1d8 = 0x1832)
_O53_1832:
        DB 016h, 08dh, 046h, 0eeh, 050h                                                        ; 0x1832
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1837 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x183c
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x184a
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x1858
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1862 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x1867
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x1875
        DB      01Fh, 05Dh, 04Dh, 0CBh  ; 0x1883
@Op53_1887$qnv:
        DD      FAR PTR @Op4_2908$qnv    ; 0x1887 EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0EEh, 0FFh, 000h, 000h  ; 0x188b
        DD      FAR PTR @Op4_294a$qnv    ; 0x1891 EMITTED (m16tail) -> (4,0x294a)
        DB      094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x1895
@Op53_189f$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x189f EMITTED (m16tail) -> (4,0x294a)
        DB      0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x18a3
@Op53_18ad$qnv:
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x18ad | st5@ (53,0x1887) park @0x18b9
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x18bb | st2@ (57,0x3cfc) park @0x18c4; st5@ (53,0x189f) park @0x18c1
        DB      0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 02Eh, 000h, 09Ah  ; 0x18c9
        DD      FAR PTR @Op1_4106$qnv    ; 0x18d1 EMITTED (m16tail) -> (1,0x4106)
        DB      0B8h, 0FFh  ; 0x18d5 | st2@ (53,0x16ea) park @0x18d6
        DB 0ffh, 0bbh, 0ffh, 0ffh                                                            ; 0x18d7 | st5@ (53,0x18ad) park @0x18d9
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x18db st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x18e0
        DB 0eeh, 050h                                                                        ; 0x18ee
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x18f0 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x18f5
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x1903
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x1911
        DB 0eeh, 050h                                                                        ; 0x191f
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1921 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x1926
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x1934
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x1942 | st2@ (57,0x3cfc) park @0x1947
        DB      033h, 0C0h, 09Ah  ; 0x1950
        DD      FAR PTR @Op1_4106$qnv    ; 0x1953 EMITTED (m16tail) -> (1,0x4106)
        DB      066h, 083h, 07Eh, 006h, 000h, 075h, 014h  ; 0x1957
        DB      06Ah, 016h, 09Ah  ; 0x195e
        DD      FAR PTR @Op1_402a$qnv    ; 0x1961 EMITTED (m16tail) -> (1,0x402a)
        DB      083h, 0C4h, 002h, 089h, 056h, 008h, 089h  ; 0x1965
        DB 046h, 006h, 00bh, 0c2h, 074h, 037h, 06ah, 0ffh, 06ah, 002h, 06ah, 001h, 0ffh, 076h; 0x196c
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                          ; 0x197a
        CALL   FAR PTR @Op7_025c$qnv                                                         ; 0x1981 st3@ (7,0x25c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h                                                ; 0x1986
        MOV     WORD PTR ES:[BX+2], SEG @Op53_1cbb$qnv    ; 0x198c EMITTED (s2b) -> (53,0x1cbb) site 0x1990
        DB 026h, 0c7h, 007h, 0c3h, 01ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 006h, 00eh, 000h, 0c4h, 05eh; 0x1992
        DB 006h, 026h, 0c7h, 047h, 008h, 00dh, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh; 0x19a2
        DB 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                              ; 0x19b0

SEG53C  ENDS
        END
