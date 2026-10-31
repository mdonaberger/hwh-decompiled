; O38_1345.ASM - MAIN16.DLL ord-38 cell [0x1345,0x1552) (525 B of 6947; seg 38 gid 0x1128, fn [0x1345,0x1482) + fn [0x1482,0x14f6) + fn [0x14f6,0x150b) + fn [0x150b,0x1526) + fn [0x1526,0x1552) - BYTE at the odd seam).
; Segment md5 ff3d367806f36c7f49224855847bdc6c. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x6, st3 x20, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG38C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1345 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 004-st3-mint (fn=3, data=0, record-demand asserted):
;   @Op38_1345$qnv@0x1345, @Op38_14f6$qnv@0x14f6, @Op38_150b$qnv@0x150b


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_07a5$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op5_095b$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op7_0da3$qnv:FAR
        EXTRN   @Op7_0dcf$qnv:FAR
        EXTRN   @Op7_0e5e$qnv:FAR
        EXTRN   @Op7_0f37$qnv:FAR

SEG38C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG38C

        PUBLIC  @Op38_1345$qnv, @Op38_14f6$qnv, @Op38_150b$qnv

@Op38_1345$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ch, 000h     ; 0x1345 | st2@ (57,0x28ee) park @0x1346
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1352 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00ah, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                  ; 0x1357 | st5@ (38,0x132f) park @0x1360; st2@ (38,0x0fb0) park @0x135d
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1362 st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 089h, 07fh, 008h, 06ah, 000h, 066h, 0ffh, 076h, 00ch, 057h; 0x1367
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                               ; 0x1375
        CALL   FAR PTR @Op7_0dcf$qnv                                                        ; 0x137b st3@ (7,0xdcf) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x1380
        CALL   FAR PTR @Op7_0f37$qnv                                                        ; 0x1389 st3@ (7,0xf37) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 08bh, 046h, 006h, 005h, 00eh, 000h, 0ffh, 076h, 008h; 0x138e
        DB 050h                                                                             ; 0x139c
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x139d st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x13a2
        CALL   FAR PTR @Op7_0e5e$qnv                                                        ; 0x13ab st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 01eh, 033h, 0f6h, 0e9h, 09ah; 0x13b0
        DB 000h, 06ah, 010h                                                                 ; 0x13be
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x13c1 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 031h, 0c7h; 0x13c6
        DB 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                       ; 0x13d4
        CALL   FAR PTR @Op7_0f37$qnv                                                        ; 0x13de st3@ (7,0xf37) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                 ; 0x13e3
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x13ee st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 066h, 036h, 083h, 02eh, 010h, 000h, 004h, 0c7h, 046h, 0e8h, 006h; 0x13f3
        DB 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0dah, 089h, 046h; 0x1401
        DB 0d8h, 066h, 08bh, 046h, 0d8h, 066h, 089h, 046h, 0d4h, 0ffh, 076h, 0d6h, 0ffh, 076h; 0x140f
        DB 0d4h, 08bh, 046h, 006h, 005h, 020h, 000h, 0ffh, 076h, 008h, 050h                  ; 0x141d
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x1428 st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x142d
        CALL   FAR PTR @Op7_0e5e$qnv                                                        ; 0x1436 st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 046h, 0d2h, 08dh, 046h, 0d2h, 016h, 050h, 08bh, 046h, 006h; 0x143b
        DB 005h, 030h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x1449 | st3@ (38,0x1a49) park @0x1451
        DB 008h, 046h, 0c4h, 05eh, 006h, 026h, 039h, 077h, 01eh, 00fh, 08fh, 05bh, 0ffh, 0ffh; 0x1457
        DB 076h, 008h, 0ffh, 076h, 006h                                                     ; 0x1465
        CALL   FAR PTR @Op7_0da3$qnv                                                        ; 0x146a st3@ (7,0xda3) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h; 0x146f
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x147d | st2@ (57,0x28ee) park @0x1483
        DB 0d8h, 0b8h, 004h, 000h                                                           ; 0x148b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x148f st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00ah, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 033h; 0x1494
        DB 0f6h, 0ebh, 039h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 08bh, 046h, 006h, 005h, 030h; 0x14a2
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh; 0x14b0 | st3@ (38,0x1821) park @0x14b6
        DB 0d8h, 08eh, 0c2h, 026h, 039h, 03fh, 075h, 017h, 056h, 0ffh, 076h, 008h, 0ffh, 076h; 0x14be
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h; 0x14cc | st3@ (38,0x1586) park @0x14ce
        DB 0fah, 0ebh, 00ah, 046h, 0c4h, 05eh, 006h, 026h, 039h, 077h, 01eh, 07fh, 0beh, 08bh; 0x14da
        DB 056h, 0fch, 08bh, 046h, 0fah, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x14e8
@Op38_14f6$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x14f6 | st2@ (57,0x28ee) park @0x14f7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1502 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1507
@Op38_150b$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x150b | st2@ (57,0x28ee) park @0x150c
        DB 033h, 0c0h                                                                        ; 0x1515
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1517 st3@ (1,0x4106) EMITTED
        DB 0bah, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x151c | st2@ (57,0x28ee) park @0x1527
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x152a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1532 st3@ (1,0x4106) EMITTED
        DB 06ah, 000h, 06ah, 00eh, 0ffh, 076h, 006h, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h; 0x1537
        DB 04fh                                                                              ; 0x1545
        CALL   FAR PTR @Op24_07a5$qnv                                                        ; 0x1546 st3@ (24,0x7a5) EMITTED
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh                                          ; 0x154b

SEG38C  ENDS
        END
