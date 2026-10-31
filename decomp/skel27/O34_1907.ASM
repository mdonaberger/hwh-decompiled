; O34_1907.ASM - MAIN16.DLL ord-34 cell [0x1907,0x1beb) (740 B of 7659; seg 34 gid 0x1108, fn [0x1907,0x1a04) + fn [0x1a28,0x1b81) + fn [0x1b81,0x1beb) + run [0x1a04,0x1a28) - BYTE at the odd seam).
; Segment md5 c0cfcdfd1814d7f22e10398efc2b0c8f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 17: st2 x4, st3 x11, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op34_1a28$qnvt1@0x1a28.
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
; BYTE SEGDEF (start 0x1907 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.

        .286

        EXTRN   @Op1_0f52$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG34C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG34C

        PUBLIC  @Op34_1a28$qnvt1, _O34_1a28

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h      ; 0x1907 | st2@ (57,0x2398) park @0x1908
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1914 st3@ (1,0x4106) EMITTED
        DB 056h, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0fah, 0c4h; 0x1919
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh; 0x1927
        DB 0fah, 000h, 00fh, 086h, 0c1h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h; 0x1935
        DB 066h, 003h, 046h, 0fah, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h; 0x1943
        DB 092h, 0fah, 083h, 0c4h, 008h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0f2h, 0c6h; 0x1951
        DB 046h, 0f1h, 000h, 0ebh, 030h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 08bh, 046h; 0x195f
        DB 0f2h, 003h, 046h, 0fah, 003h, 0d8h, 006h, 0c4h, 076h, 006h, 026h, 0c4h, 074h, 008h; 0x196d
        DB 003h, 076h, 0f2h, 026h, 08ah, 004h, 007h, 026h, 088h, 007h, 066h, 083h, 07eh, 0f2h; 0x197b
        DB 000h, 075h, 004h, 0c6h, 046h, 0f1h, 001h, 066h, 0ffh, 04eh, 0f2h, 066h, 08bh, 046h; 0x1989
        DB 0f2h, 066h, 03bh, 046h, 00ah, 072h, 006h, 080h, 07eh, 0f1h, 000h, 074h, 0c0h, 066h; 0x1997
        DB 0c7h, 046h, 0f2h, 000h, 000h, 000h, 000h, 0ebh, 025h, 0c4h, 05eh, 006h, 026h, 0c4h; 0x19a5
        DB 05fh, 008h, 08bh, 046h, 0f2h, 003h, 046h, 00ah, 003h, 0d8h, 006h, 0c4h, 076h, 00eh; 0x19b3
        DB 026h, 0c4h, 074h, 008h, 003h, 076h, 0f2h, 026h, 08ah, 004h, 007h, 026h, 088h, 007h; 0x19c1
        DB 066h, 0ffh, 046h, 0f2h, 066h, 08bh, 046h, 0f2h, 066h, 03bh, 046h, 0fah, 072h, 0d1h; 0x19cf
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h                  ; 0x19dd
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x19e8 st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h; 0x19ed
        DB 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h; 0x19fb | st3@ (4,0x294a) park @0x1a04
        DB 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch; 0x1a09
        DB 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h; 0x1a17
        DB 000h, 0ffh, 0ffh                                                                  ; 0x1a25 | st5@ (34,0x1a04) park @0x1a26
@Op34_1a28$qnvt1:
_O34_1a28:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ch, 000h      ; 0x1a28 | st2@ (57,0x2398) park @0x1a29
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1a35 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1a3a | st5@ (34,0x1a12) park @0x1a3e; st2@ (34,0x0be6) park @0x1a3b
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1a40 st3@ (55,0x0) EMITTED
        DB 06ah, 010h                                                                        ; 0x1a45
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1a47 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 028h, 0c7h; 0x1a4c
        DB 046h, 0e8h, 00eh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 004h, 0ffh, 076h; 0x1a5a
        DB 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 05ch, 0f8h, 083h, 0c4h, 008h, 066h, 036h, 083h; 0x1a68
        DB 02eh, 010h, 000h, 004h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch; 0x1a76
        DB 08bh, 046h, 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 0c7h, 046h, 0d4h, 000h; 0x1a84
        DB 000h, 000h, 000h, 0e9h, 0a4h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 003h; 0x1a92
        DB 05eh, 0d4h, 026h, 08ah, 007h, 098h, 03dh, 020h, 000h, 075h, 006h, 0c6h, 046h, 0d3h; 0x1aa0
        DB 073h, 0ebh, 04fh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 003h, 05eh, 0d4h, 026h; 0x1aae
        DB 08ah, 007h, 098h, 03dh, 009h, 000h, 075h, 006h, 0c6h, 046h, 0d3h, 074h, 0ebh, 036h; 0x1abc
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 003h, 05eh, 0d4h, 026h, 08ah, 007h, 098h; 0x1aca
        DB 03dh, 00dh, 000h, 075h, 006h, 0c6h, 046h, 0d3h, 072h, 0ebh, 01dh, 0c4h, 05eh, 006h; 0x1ad8
        DB 026h, 0c4h, 05fh, 008h, 003h, 05eh, 0d4h, 026h, 08ah, 007h, 098h, 03dh, 05ch, 000h; 0x1ae6
        DB 075h, 006h, 0c6h, 046h, 0d3h, 05ch, 0ebh, 004h, 0c6h, 046h, 0d3h, 000h, 080h, 07eh; 0x1af4
        DB 0d3h, 000h, 074h, 016h, 06ah, 05ch, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 09ah, 0ffh; 0x1b02 | st3@ (34,0x1b81) park @0x1b0f
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08ah, 046h, 0d3h, 050h, 0ebh, 00eh, 0c4h, 05eh; 0x1b10
        DB 006h, 026h, 0c4h, 05fh, 008h, 003h, 05eh, 0d4h, 026h, 08ah, 007h, 050h, 0ffh, 076h; 0x1b1e
        DB 0dah, 0ffh, 076h, 0d8h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 0ffh; 0x1b2c | st3@ (34,0x1b81) park @0x1b31
        DB 046h, 0d4h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0d4h; 0x1b3a
        DB 00fh, 087h, 04ch, 0ffh, 06ah, 05ch, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 09ah, 0ffh; 0x1b48 | st3@ (34,0x1b81) park @0x1b55
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 030h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h; 0x1b56
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 056h, 0dah, 08bh, 046h, 0d8h; 0x1b64 | st3@ (34,0x1b81) park @0x1b65
        DB 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh; 0x1b72
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h      ; 0x1b80 | st2@ (57,0x2398) park @0x1b82
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1b8d st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 040h, 066h, 050h, 0ffh, 076h; 0x1b92
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 03dh, 0f8h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h; 0x1ba0
        DB 026h, 0c4h, 047h, 008h, 006h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 004h, 08ah, 056h; 0x1bae
        DB 00ah, 08bh, 0d8h, 007h, 026h, 088h, 017h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 047h; 0x1bbc
        DB 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 047h, 008h, 006h, 0c4h, 05eh, 006h, 026h, 003h; 0x1bca
        DB 047h, 004h, 08bh, 0d8h, 007h, 026h, 0c6h, 007h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x1bd8
        DB 006h, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x1be6

SEG34C  ENDS
        END
