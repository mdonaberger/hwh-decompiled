; O38_1786.ASM - MAIN16.DLL ord-38 cell [0x1786,0x1901) (379 B of 6947; seg 38 gid 0x1128, fn [0x1786,0x1821) + fn [0x1821,0x1862) + fn [0x1862,0x1901)).
; Segment md5 ff3d367806f36c7f49224855847bdc6c. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 9: st2 x3, st3 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG38C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1786 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op38_1786$qnv@0x1786


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR

SEG38C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG38C

        PUBLIC  @Op38_1786$qnv

@Op38_1786$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h     ; 0x1786 | st2@ (57,0x28ee) park @0x1787
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1793 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 066h, 03bh, 046h, 00ah, 073h, 074h; 0x1798
        DB 08bh, 046h, 00ah, 003h, 0c0h, 050h                                                ; 0x17a6
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x17ac st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 0c7h, 046h, 0f6h, 000h; 0x17b1
        DB 000h, 000h, 000h, 0ebh, 01ah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 003h, 05eh; 0x17bf
        DB 0f6h, 026h, 08ah, 007h, 0c4h, 05eh, 0fah, 003h, 05eh, 0f6h, 026h, 088h, 007h, 066h; 0x17cd
        DB 0ffh, 046h, 0f6h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 066h, 0d1h, 0e0h; 0x17db
        DB 066h, 03bh, 046h, 0f6h, 077h, 0d5h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00eh, 026h; 0x17e9
        DB 0ffh, 077h, 00ch                                                                  ; 0x17f7
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x17fa st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 047h; 0x17ff
        DB 00ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 008h, 08dh; 0x180d
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x181b | st2@ (57,0x28ee) park @0x1822
        DB 08eh, 0d8h, 033h, 0c0h                                                            ; 0x1829
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x182d st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 00ah, 077h, 00ch; 0x1832
        DB 01eh, 068h, 0eeh, 028h                                                            ; 0x1840
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x1844 st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch; 0x1849
        DB 08bh, 05eh, 00ah, 003h, 0dbh, 003h, 0c3h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh; 0x1857 | st2@ (57,0x28ee) park @0x1863
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h                        ; 0x1865
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x186f st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 08bh, 046h, 00ah, 003h, 0c0h, 003h, 0d8h; 0x1874
        DB 026h, 08bh, 007h, 0f7h, 0d0h, 066h, 08bh, 046h, 00ah, 066h, 0d1h, 0e0h, 066h, 089h; 0x1882
        DB 046h, 0fah, 066h, 08bh, 046h, 00ah, 066h, 0d1h, 0e0h, 066h, 083h, 0c0h, 002h, 066h; 0x1890
        DB 089h, 046h, 0f6h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 02bh, 046h; 0x189e
        DB 00ah, 066h, 048h, 066h, 0d1h, 0e0h, 066h, 089h, 046h, 0f2h, 066h, 0c7h, 046h, 0eeh; 0x18ac
        DB 000h, 000h, 000h, 000h, 0ebh, 028h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 08bh; 0x18ba
        DB 046h, 0f6h, 003h, 046h, 0eeh, 003h, 0d8h, 026h, 08ah, 007h, 0c4h, 05eh, 006h, 026h; 0x18c8
        DB 0c4h, 05fh, 00ch, 08bh, 056h, 0fah, 003h, 056h, 0eeh, 003h, 0dah, 026h, 088h, 007h; 0x18d6
        DB 066h, 0ffh, 046h, 0eeh, 066h, 08bh, 046h, 0eeh, 066h, 03bh, 046h, 0f2h, 072h, 0ceh; 0x18e4
        DB 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 04fh, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh; 0x18f2
        DB 0cbh                                                                              ; 0x1900

SEG38C  ENDS
        END
