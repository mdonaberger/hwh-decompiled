; O34_12CC.ASM - MAIN16.DLL ord-34 cell [0x12cc,0x14fa) (558 B of 7659; seg 34 gid 0x1108, fn [0x12cc,0x1378) + fn [0x1378,0x13e5) + fn [0x13e5,0x1486) + fn [0x1486,0x14fa)).
; Segment md5 c0cfcdfd1814d7f22e10398efc2b0c8f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x4, st2+add x1, st3 x13; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op34_1486$qnv@0x1486.
; MINTS (the landed-EMITTED law; the O10_14DF/O5_0000/
; O7_12DC precedents): landed cells carry 69 real CALL FAR
; PTR rows into this segment -- @Op34_0e42$qnv EXTRN'd x7
; (O5_0000, O22_0000, O43_0000 + the ord-24 T-cells),
; @Op34_0f3c$qnv x9, @Op34_0fa8$qnv x7, @Op34_1486$qnv x8,
; and @Op34_1a28$qnvt1 x1 (seg-1 spine TU1724 @0x183b/
; 0x1853).  All five bind today to the inert EXT27A/
; EXT27AV scaffold publics; the landing MINTS the real
; offset-pinned PUBLICs at those exact offsets (exact
; scaffold spellings; all five fn starts, generator-
; asserted); the five scaffold trios retire at wiring
; (EXT27AV.ASM link-A round, name-matched; EXT27A stays
; link-B-only) -- duplicate-public fatal otherwise.  The
; other 1,288 cross-segment inbound records (of 1,357;
; 69 live-emitted, 365 parked at source) are parked-debt
; / not-yet-landed (G2 ledger, zero demand today).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG34C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG34C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x12cc even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op34_12cc$qnv@0x12cc, @Op34_13e5$qnv@0x13e5
; MINTS 092-mintall16 (fn=0, data=2; the 114-name carrier-vacate mint, iso-true):
;   @EntryQuery$qnvt1@0x1ba (iso-true 0022:1486)
;   @EntryQuery$qnvt1t1@0x1ba (iso-true 0022:1486)


        .286

        EXTRN   @Op1_0f26$qnv:FAR
        EXTRN   @Op1_0f52$qnv:FAR
        EXTRN   @Op1_3fa4$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR

        PUBLIC  _O34_1486
SEG34C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG34C

        PUBLIC  @Op34_1486$qnv
        PUBLIC  @Op34_12cc$qnv, @Op34_13e5$qnv
        PUBLIC  @EntryQuery$qnvt1
        PUBLIC  @EntryQuery$qnvt1t1

@Op34_12cc$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x12cc | st2@ (57,0x2398) park @0x12cd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x12d8 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x12dd
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x12e6 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 070h, 0ffh; 0x12eb
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x12f9 | st3@ (51,0x0000) park @0x12ff
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0e3h, 01dh, 0c4h; 0x1307 | st2@ (34,0x1ddb) park @0x130d
        DB 05eh, 006h, 066h, 026h, 0c7h, 047h, 004h, 000h, 000h, 000h, 000h, 066h, 083h, 07eh; 0x1315
        DB 00ah, 000h, 07eh, 010h, 066h, 08bh, 046h, 00ah, 066h, 040h, 0c4h, 05eh, 006h, 066h; 0x1323
        DB 026h, 089h, 047h, 00ch, 0ebh, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 00ch; 0x1331
        DB 001h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch                  ; 0x133f
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x134a st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h; 0x134f
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0c6h, 007h, 000h, 066h, 036h, 0ffh; 0x135d
        DB 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h; 0x136b
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h            ; 0x1379 | st2@ (57,0x2398) park @0x1379
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1385 st3@ (1,0x4106) EMITTED
        DB 056h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 033h, 0f6h, 0ebh, 01bh, 0c4h; 0x138a
        DB 05eh, 006h, 026h, 0c4h, 05fh, 008h, 003h, 05eh, 0f6h, 08ah, 046h, 00ch, 026h, 088h; 0x1398
        DB 007h, 066h, 08bh, 046h, 0f6h, 066h, 040h, 066h, 089h, 046h, 0fah, 046h, 066h, 0ffh; 0x13a6
        DB 076h, 0fah, 08ah, 046h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh; 0x13b4 | st3@ (34,0x15e2) park @0x13c1
        DB 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h; 0x13c2
        DB 00ah, 066h, 089h, 046h, 0f6h, 066h, 083h, 0f8h, 0ffh, 075h, 0bch, 08bh, 0c6h, 05eh; 0x13d0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                         ; 0x13de
@Op34_13e5$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x13e5 | st2@ (57,0x2398) park @0x13e6
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x13ec
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x13f2 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ch, 066h, 03bh, 046h, 00ah, 077h, 07ah; 0x13f7
        DB 066h, 08bh, 046h, 00ah, 066h, 040h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 00ch; 0x1405
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch                                          ; 0x1413
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x141a st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 0ffh; 0x141f
        DB 077h, 00ah, 026h, 0ffh, 077h, 008h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah            ; 0x142d
        CALL   FAR PTR @Op1_0f26$qnv                                                         ; 0x1439 st3@ (1,0xf26) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x143e
        CALL   FAR PTR @Op1_3fa4$qnv                                                         ; 0x144c st3@ (1,0x3fa4) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 047h; 0x1451
        DB 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h            ; 0x145f
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x146b st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h; 0x1470
        DB 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x147e
@Op34_1486$qnv:
_O34_1486:
@EntryQuery$qnvt1t1:
@EntryQuery$qnvt1:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h  ; 0x1486 | 0x1486 | st2@ (57,0x2398) park @0x1487
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1492 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 003h; 0x1497
        DB 047h, 004h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 032h, 0ffh; 0x14a5
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x14b3
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 008h, 053h, 006h, 0c4h, 05eh, 006h, 026h, 003h; 0x14c1
        DB 047h, 004h, 007h, 05bh, 026h, 0ffh, 077h, 00ah, 050h                              ; 0x14cf
        CALL   FAR PTR @Op1_0f26$qnv                                                         ; 0x14d8 st3@ (1,0xf26) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h; 0x14dd
        DB 066h, 026h, 001h, 047h, 004h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh; 0x14eb
        DB 0cbh                                                                              ; 0x14f9

SEG34C  ENDS
        END
