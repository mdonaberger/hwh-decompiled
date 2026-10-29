; O53_13C0.ASM - MAIN16.DLL ord-53 cell [0x13c0,0x1732) (882 B of 7383; seg 53 gid 0x11a0, the 2-fn chain [0x13c0..0x140f) (13c0/13f7) + run [0x140f,0x1449) + fn [0x1449,0x151c) + run [0x151c,0x1732)).
; Segment md5 0cb2b4dc6133372d06c8371d52c77446. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 64: st2 x4, st2+add x4, st3 x49, st5 x7; far-call sites 0.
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
; WORD SEGDEF (start 0x13c0 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=1, data=2, record-demand asserted):
;   @Op53_13c0$qnv@0x13c0, @Op53_1654$qnv@0x1654, @Op53_16de$qnv@0x16de
; MINTS 009-m16-ladder T1 (20261027-1100): _O53_16ea_rec@0x16ea,
;   _O53_1714_rec@0x1714 - the TU-A/B/C pair-target label mints (the
;   0x16ea label precedes the standing DD row; the 0x1714 label sits in
;   a byte-identical DB-split of the 0x170a run; obj_gate 0-drift).
;   Readout 028.


        .286

        EXTRN   @Op2_1793$qnv:FAR
        EXTRN   @Op2_17d2$qnv:FAR
        EXTRN   @Op2_17f2$qnv:FAR
        EXTRN   @Op2_18d8$qnv:FAR
        EXTRN   @Op2_18ed$qnv:FAR
        EXTRN   @Op2_1902$qnv:FAR
        EXTRN   @Op2_1919$qnv:FAR
        EXTRN   @Op2_1954$qnv:FAR
        EXTRN   @Op2_1b92$qnv:FAR
        EXTRN   @Op2_1d86$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op34_1c0f$qnv:FAR
        EXTRN   @Op53_08f7$qnv:FAR
        EXTRN   @Op53_0cb2$qnv:FAR
        EXTRN   @Op53_0d52$qnv:FAR
        EXTRN   @Op53_0eb8$qnv:FAR
        EXTRN   @Op53_110b$qnv:FAR
        EXTRN   @Op53_129f$qnv:FAR
        EXTRN   @Op54_0eeb$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op9_0c1a$qnv:FAR
        EXTRN   @Op1_2c65$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op21_1884$qnv:FAR
        EXTRN   @Op21_19ce$qnv:FAR
        EXTRN   @Op44_2a92$qnv:FAR
        EXTRN   @Op4_2908$qnv:FAR
        EXTRN   @Op4_294a$qnv:FAR
        EXTRN   @Op51_1821$qnv:FAR
        EXTRN   @Op51_1849$qnv:FAR
        EXTRN   @Op51_1871$qnv:FAR
        EXTRN   @Op51_1e72$qnv:FAR
        EXTRN   @Op8_1fdf$qnv:FAR
        EXTRN   SCOPY@:FAR
        EXTRN   @Op8_19d1$qnv:FAR
        EXTRN   @Op8_1a05$qnv:FAR

        PUBLIC  @Op53_13f7$qnv
        PUBLIC  @Op53_1676$qnv
SEG53C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG53C

        PUBLIC  @Op53_141d$qnv, @Op53_142b$qnv, @Op53_16ea$qnv
        PUBLIC  @Op53_16f8$qnv, @Op53_1706$qnv, @Op53_1714$qnv ; 111-lc54: st5 sidecar target mints (readout 111)

        PUBLIC  @Op53_13c0$qnv, @Op53_1654$qnv, @Op53_16de$qnv
        PUBLIC  _O53_16ea_rec, _O53_1714_rec ; 009-m16-ladder T1 pair-target mints (0x16ea/0x1714)

@Op53_13c0$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x13c0 | st2@ (57,0x38cc) park @0x13c1 | 0x13ce
        DD      FAR PTR @Op1_4106$qnv    ; 0x13cd EMITTED (m16tail) -> (1,0x4106)
        DB      0C4h, 05Eh, 006h, 066h, 026h, 0FFh, 077h, 03Dh, 08Bh, 046h, 006h  ; 0x13d1
        DB 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h; 0x13dc
        DB      04Fh, 09Ah  ; 0x13ea
        DD      FAR PTR @Op44_2a92$qnv    ; 0x13ec EMITTED (m16tail) -> (44,0x2a92)
        DB      083h, 0C4h, 00Ch, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x13f0
@Op53_13f7$qnv:
        DB      0B8h  ; 0x13f7
        DB      0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x13f8 | st2@ (57,0x38cc) park @0x13f8
        DD      FAR PTR @Op1_4106$qnv    ; 0x1404 EMITTED (m16tail) -> (1,0x4106)
        DB      0B8h, 002h, 000h, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x1408
        DD      FAR PTR @Op4_2908$qnv    ; 0x140f EMITTED (m16tail) -> (4,0x2908)
        DB      004h  ; 0x1413
        DB      000h, 0EEh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x1414
@Op53_141d$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x141d EMITTED (m16tail) -> (4,0x294a)
        DB      08Fh  ; 0x1421
        DB 040h, 0eah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x1422
@Op53_142b$qnv:
        DB 000h, 000h, 000h, 000h, 0cch; 0x142b
        DB 0ffh, 000h, 000h, 005h, 000h, 010h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h; 0x1430 | st5@ (53,0x140f) park @0x1437 | 111-lc54 EXCLUDED: DD-species site (img ff ff 00 00 = DD = st3 != st5) - stays parked (104 §5 L-C)
        DB 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 010h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh; 0x143e | st2@ (57,0x38cc) park @0x144a; st5@ (53,0x141d) park @0x1447
        DB      045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 04Ah, 004h, 09Ah  ; 0x144c
        DD      FAR PTR @Op1_4106$qnv    ; 0x1457 EMITTED (m16tail) -> (1,0x4106)
        DB      0B8h, 0FFh, 0FFh, 0BBh, 0FFh, 0FFh  ; 0x145b | 0x145a | st5@ (53,0x142b) park @0x145f; st2@ (53,0x09b8) park @0x145c
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1461 st3@ (55,0x0) EMITTED
        DB      066h, 083h, 07Eh, 006h, 000h, 075h, 016h, 06Ah, 057h, 09Ah  ; 0x1466
        DD      FAR PTR @Op1_402a$qnv    ; 0x1470 EMITTED (m16tail) -> (1,0x402a)
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0b7h; 0x1474
        DB 001h, 00eh, 0e8h, 070h, 0ffh, 066h, 098h, 066h, 050h, 06ah, 009h, 0ffh, 076h, 008h; 0x1482
        DB      0FFh, 076h, 006h, 09Ah  ; 0x1490
        DD      FAR PTR @Op21_1884$qnv    ; 0x1494 EMITTED (m16tail) -> (21,0x1884)
        DB      083h, 0C4h, 00Ah, 0C4h, 05Eh, 006h  ; 0x1498
        DB 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 07eh, 016h, 0c4h, 05eh, 006h; 0x149e | st2@ (53,0x1676) park @0x14a2 | L-A CLOSED 108: same-mod SEG renders fd14-T4 tgtB=0x13c0 cell base (RECPRB errexit 0x16d6 -> tgt=1:16aa contrib base) != iso 1676 -> form-mismatch
        DB 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h, 018h, 0dah, 016h, 066h, 06ah; 0x14ac | st2@ (53,0x1676) park @0x14b0 | L-A CLOSED 108: same-mod SEG renders fd14-T4 tgtB=0x13c0 cell base (RECPRB errexit 0x16d6 -> tgt=1:16aa contrib base) != iso 1676 -> form-mismatch
        DB 000h, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h                  ; 0x14ba
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x14c5 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 086h, 0b4h, 0fbh, 016h, 050h, 01eh, 068h, 0cch, 038h, 0b9h; 0x14ca
        DB      000h, 004h, 09Ah  ; 0x14d8
        DD      FAR PTR SCOPY@    ; 0x14db EMITTED (m16tail) -> (1,0x47c9)
        DB      0C4h, 05Eh, 00Ah, 066h, 026h, 08Bh, 047h  ; 0x14df
        DB 008h, 066h, 089h, 046h, 0c2h, 016h, 08dh, 046h, 0c6h, 050h, 016h, 08dh, 086h, 0b4h; 0x14e6
        DB 0fbh, 050h, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh; 0x14f4
        DB 046h, 0c8h, 050h, 01eh, 068h, 0ech, 03ch, 0ffh, 076h, 0c4h, 0ffh, 076h, 0c2h, 09ah; 0x1502
        DD      FAR PTR @Op1_2c65$qnv    ; 0x1510 EMITTED (m16tail) -> (1,0x2c65)
        DB      083h, 0C4h, 018h, 089h, 046h, 0CAh, 083h, 07Eh, 0CAh, 004h  ; 0x1514
        DB      074h, 032h, 066h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 06Ah, 005h  ; 0x151e
        PUSH    SEG @Op8_1a05$qnv    ; 0x1529 EMITTED (m16tail) -> (8,0x1a05)
        DB 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh, 046h, 0c0h, 050h                  ; 0x152c | st5@ (8,0x1a05) park @0x152d
        CALL   FAR PTR @Op54_0eeb$qnv                                                        ; 0x1537 st3@ (54,0xeeb) EMITTED
        DB      083h, 0C4h, 004h, 08Dh, 046h, 0C0h, 016h, 050h  ; 0x153c
        PUSH    SEG @Op8_19d1$qnv    ; 0x1544 EMITTED (m16tail) -> (8,0x19d1)
        DB      068h, 0D1h, 019h  ; 0x1547
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x154a st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c4h, 05eh, 006h, 006h, 053h, 083h, 07eh, 0c6h, 001h, 075h, 005h; 0x154f
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 05bh, 007h, 026h, 088h, 047h, 056h, 0c7h; 0x155d
        DB 046h, 0d8h, 006h, 000h, 016h, 08dh, 086h, 0b4h, 0fbh, 050h, 016h, 08dh, 046h, 0eeh; 0x156b
        DB 050h                                                                              ; 0x1579
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x157a st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0beh, 089h, 046h, 0bch, 0c4h, 05eh, 0bch, 026h, 0ffh; 0x157f
        DB 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h; 0x158d
        DB 008h, 050h                                                                        ; 0x159b
        CALL   FAR PTR @Op34_10a6$qnv                                                        ; 0x159d st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x15a2
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x15ac st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h      ; 0x15b1
        CALL   FAR PTR @Op34_1c0f$qnv                                                        ; 0x15be st3@ (34,0x1c0f) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0bah, 089h, 046h, 0b8h, 066h, 08bh, 046h, 0b8h, 066h; 0x15c3
        DB 089h, 046h, 0b4h, 0c4h, 05eh, 0b4h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x15d1
        DB 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h                        ; 0x15df
        CALL   FAR PTR @Op34_10a6$qnv                                                        ; 0x15e9 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 0b8h, 066h, 089h, 046h, 0eah, 066h, 083h, 07eh; 0x15ee
        DB 0eah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah            ; 0x15fc
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x1608 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x160d
        DB 046h, 0d8h, 016h, 000h, 06ah, 003h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 0c4h, 05eh; 0x161b
        DB 0eah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d8h, 00eh; 0x1629
        DB 000h, 0ebh, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 046h, 0cch, 036h, 0a3h; 0x1637
        DB 014h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh; 0x1645
        DB 0cbh                                                                              ; 0x1653
@Op53_1654$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x1654
        DD     FAR PTR @Op53_08f7$qnv                                                        ; 0x165a st3@ (53,0x8f7) EMITTED
        DB 054h, 06fh, 06bh, 065h, 06eh, 050h, 061h, 075h, 073h, 065h, 049h, 06eh, 073h, 074h; 0x165e
        DB      072h, 075h, 063h, 074h, 069h, 06Fh, 06Eh, 020h, 02Ah, 000h  ; 0x166c
@Op53_1676$qnv:
        DD      FAR PTR @Op8_1fdf$qnv    ; 0x1676 EMITTED (m16tail) -> (8,0x1fdf)
        DB 000h, 000h, 000h, 000h                                                            ; 0x167a | st3@ (51,0x1e72) park @0x1686
        DD     FAR PTR @Op53_0cb2$qnv                                                        ; 0x167e st3@ (53,0xcb2) EMITTED
        DD     FAR PTR @Op2_1d86$qnv                                                         ; 0x1682 st3@ (2,0x1d86) EMITTED
        DD      FAR PTR @Op51_1e72$qnv    ; 0x1686 EMITTED (m16tail) -> (51,0x1e72)
        DD     FAR PTR @Op2_17d2$qnv                                                         ; 0x168a st3@ (2,0x17d2) EMITTED
        DD     FAR PTR @Op2_1793$qnv                                                         ; 0x168e st3@ (2,0x1793) EMITTED
        DD     FAR PTR @Op2_17f2$qnv                                                         ; 0x1692 st3@ (2,0x17f2) EMITTED
        DD     FAR PTR @Op2_18d8$qnv                                                         ; 0x1696 st3@ (2,0x18d8) EMITTED
        DD     FAR PTR @Op2_18ed$qnv                                                         ; 0x169a st3@ (2,0x18ed) EMITTED
        DD     FAR PTR @Op2_1902$qnv                                                         ; 0x169e st3@ (2,0x1902) EMITTED
        DD     FAR PTR @Op2_1919$qnv                                                         ; 0x16a2 st3@ (2,0x1919) EMITTED
        DD     FAR PTR @Op2_1954$qnv                                                         ; 0x16a6 st3@ (2,0x1954) EMITTED
        DD     FAR PTR @Op53_0d52$qnv                                                        ; 0x16aa st3@ (53,0xd52) EMITTED
        DD     FAR PTR @Op2_1b92$qnv                                                         ; 0x16ae st3@ (2,0x1b92) EMITTED
        DD      FAR PTR @Op21_19ce$qnv    ; 0x16b2 EMITTED (m16tail) -> (21,0x19ce)
        DD     FAR PTR @Op53_129f$qnv                                                        ; 0x16b6 st3@ (53,0x129f) EMITTED
        DD     FAR PTR @Op53_13c0$qnv                                                        ; 0x16ba st3@ (53,0x13c0) EMITTED
        DD      FAR PTR @Op51_1821$qnv    ; 0x16be EMITTED (m16tail) -> (51,0x1821)
        DD      FAR PTR @Op51_1849$qnv    ; 0x16c2 EMITTED (m16tail) -> (51,0x1849)
        DD      FAR PTR @Op51_1871$qnv    ; 0x16c6 EMITTED (m16tail) -> (51,0x1871)
        DD     FAR PTR @Op9_0c1a$qnv                                                         ; 0x16ca st3@ (9,0xc1a) EMITTED
        DD     FAR PTR @Op53_110b$qnv                                                        ; 0x16ce st3@ (53,0x110b) EMITTED
        DD     FAR PTR @Op53_0eb8$qnv                                                        ; 0x16d2 st3@ (53,0xeb8) EMITTED
        DB 018h, 000h, 05ch, 000h                                                            ; 0x16d6
        DD     FAR PTR @Op53_16de$qnv                                                        ; 0x16da st3@ (53,0x16de) EMITTED
@Op53_16de$qnv:
        DB      08Bh, 0DCh, 036h, 083h, 047h, 004h, 0E8h, 0EAh  ; 0x16de | 0x1708
        DB      0FFh, 0FFh, 000h, 000h    ; 0x16e6 | st3@ (53,0x0cb2) park @0x16e6 (P2: TLINK folds a loc3 fixup at a 9A/EA site when the EXTDEF target is same-seg - no record + image rewrite; the 11:51 boot proof; o53resid)
_O53_16ea_rec:
@Op53_16ea$qnv:
        DD      FAR PTR @Op4_2908$qnv    ; 0x16ea EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0EEh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x16ee
@Op53_16f8$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x16f8 EMITTED (m16tail) -> (4,0x294a)
        DB      094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x16fc
@Op53_1706$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x1706 EMITTED (m16tail) -> (4,0x294a)
        DB      0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x170a
_O53_1714_rec:
@Op53_1714$qnv:
        DB      000h, 000h                                                              ; 0x1714 (T1 label mint: the byte-identical split of the former 12-B run)
        DB 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h ; 0x1716 | st5@ (53,0x16ea) park @0x1720
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x1724 | st5@ (53,0x1706) park @0x1730; st5@ (53,0x16f8) park @0x1728

SEG53C  ENDS
        END
