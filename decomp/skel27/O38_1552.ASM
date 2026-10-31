; O38_1552.ASM - MAIN16.DLL ord-38 cell [0x1552,0x1786) (564 B of 6947; seg 38 gid 0x1128, fn [0x1552,0x1586) + fn [0x1586,0x15be) + fn [0x15be,0x15dc) + fn [0x15dc,0x15f8) + fn [0x15f8,0x162d) + fn [0x165a,0x166f) + fn [0x166f,0x170e) + fn [0x170e,0x1786) + run [0x162d,0x165a)).
; Segment md5 ff3d367806f36c7f49224855847bdc6c. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 36: st2 x8, st2+add x2, st3 x26; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG38C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1552 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op38_166f$qnv@0x166f


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0727$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op16_0000$qnv:FAR
        EXTRN   @Op16_0059$qnv:FAR
        EXTRN   @Op16_012b$qnv:FAR
        EXTRN   @Op25_1894$qnv:FAR
        EXTRN   @Op25_1a3a$qnv:FAR
        EXTRN   @Op38_1288$qnv:FAR
        EXTRN   @Op38_1345$qnv:FAR
        EXTRN   @Op38_14f6$qnv:FAR
        EXTRN   @Op38_150b$qnv:FAR
        EXTRN   @Op38_1786$qnv:FAR

SEG38C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG38C

        PUBLIC  @Op38_166f$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h      ; 0x1552 | st2@ (57,0x28ee) park @0x1553
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x155f st3@ (1,0x4106) EMITTED
        DB 066h, 06ah, 000h, 06ah, 00eh, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h, 04fh      ; 0x1564
        CALL   FAR PTR @Op24_0727$qnv                                                        ; 0x1571 st3@ (24,0x727) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 046h, 0fch, 08bh, 046h, 0fch, 08dh, 066h, 0feh, 01fh, 05dh; 0x1576
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h; 0x1584 | st2@ (57,0x28ee) park @0x1587
        DB 000h                                                                              ; 0x1592
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1593 st3@ (1,0x4106) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 08bh; 0x1598
        DB 046h, 006h, 005h, 020h, 000h, 0ffh, 076h, 008h, 050h                              ; 0x15a6
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x15af st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x15b4 | st2@ (57,0x28ee) park @0x15bf
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x15c2
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x15ca st3@ (1,0x4106) EMITTED
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 005h, 00eh, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h; 0x15cf
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x15dd | st2@ (57,0x28ee) park @0x15dd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x15e8 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh; 0x15ed | st2@ (57,0x28ee) park @0x15f9
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                              ; 0x15fb
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1604 st3@ (1,0x4106) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ah, 066h, 050h, 08bh, 046h, 006h, 005h, 030h, 000h, 0ffh; 0x1609
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh; 0x1617 | st3@ (38,0x1821) park @0x161b
        DB 0c2h, 026h, 08bh, 007h, 01fh, 05dh, 04dh, 0cbh                                   ; 0x1625
; MINTS TQ5B (readout 028): @Op38_162d$qnv @0x162d (zero image bytes).
        PUBLIC  @Op38_162d$qnv
@Op38_162d$qnv  LABEL   BYTE
        DD     FAR PTR @Op25_1a3a$qnv                                                       ; 0x162d st3@ (25,0x1a3a) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x1631
        DD     FAR PTR @Op38_166f$qnv                                                       ; 0x1635 st3@ (38,0x166f) EMITTED
        DD     FAR PTR @Op38_1786$qnv                                                       ; 0x1639 st3@ (38,0x1786) EMITTED
        DD     FAR PTR @Op16_012b$qnv                                                       ; 0x163d st3@ (16,0x12b) EMITTED
; MINTS TQ5B (readout 028): @Op38_1641$qnv @0x1641 (zero image bytes).
        PUBLIC  @Op38_1641$qnv
@Op38_1641$qnv  LABEL   BYTE
        DD     FAR PTR @Op25_1894$qnv                                                       ; 0x1641 st3@ (25,0x1894) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x1645
        DD     FAR PTR @Op38_1288$qnv                                                       ; 0x1649 st3@ (38,0x1288) EMITTED
        DD     FAR PTR @Op38_1345$qnv                                                       ; 0x164d st3@ (38,0x1345) EMITTED
        DD     FAR PTR @Op38_14f6$qnv                                                       ; 0x1651 st3@ (38,0x14f6) EMITTED
        DD     FAR PTR @Op38_150b$qnv                                                       ; 0x1655 st3@ (38,0x150b) EMITTED
        DB 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h     ; 0x1659 | st2@ (57,0x28ee) park @0x165b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1666 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x166b
@Op38_166f$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x166f | st2@ (57,0x28ee) park @0x1670
        DB 0b8h, 004h, 000h                                                                  ; 0x1679
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x167c st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x1681
        DB 000h, 074h, 074h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x168f | st2@ (38,0x162d) park @0x1699
        DB 007h, 035h, 016h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 017h, 0c4h; 0x169d
        DB 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 08bh, 046h, 0fah, 003h, 0c0h, 003h, 0d8h, 026h; 0x16ab
        DB 08bh, 007h, 0f7h, 0d0h, 066h, 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh; 0x16b9
        DB 047h, 004h, 066h, 03bh, 046h, 0fah, 077h, 0dbh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h; 0x16c7
        DB 00eh, 026h, 0ffh, 077h, 00ch                                                      ; 0x16d5
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x16da st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                 ; 0x16df
        CALL   FAR PTR @Op16_0000$qnv                                                       ; 0x16ea st3@ (16,0x0) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x16ef
        DB 006h                                                                             ; 0x16fd
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x16fe st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh; 0x1703 | st2@ (57,0x28ee) park @0x170f
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                              ; 0x1711
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x171a st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x171f
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1728 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 03ch, 066h; 0x172d
        DB 06ah, 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                   ; 0x173b
        CALL   FAR PTR @Op16_0059$qnv                                                       ; 0x1743 st3@ (16,0x59) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x1748 | st2@ (38,0x162d) park @0x1752
        DB 007h, 035h, 016h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 008h, 003h, 0c0h, 050h     ; 0x1756
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x1763 st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00eh, 026h, 089h, 047h, 00ch; 0x1768
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh; 0x1776
        DB 04dh, 0cbh                                                                        ; 0x1784

SEG38C  ENDS
        END
