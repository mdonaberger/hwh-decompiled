; O34_14FA.ASM - MAIN16.DLL ord-34 cell [0x14fa,0x1725) (555 B of 7659; seg 34 gid 0x1108, fn [0x14fa,0x1595) + fn [0x1595,0x15e2) + fn [0x15e2,0x161d) + fn [0x163c,0x1668) + fn [0x1668,0x16ba) + fn [0x16ba,0x1725) + run [0x161d,0x163c)).
; Segment md5 c0cfcdfd1814d7f22e10398efc2b0c8f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 20: st2 x6, st2+add x1, st3 x13; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG34C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG34C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x14fa even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 004-st3-mint (fn=5, data=0, record-demand asserted):
;   @Op34_14fa$qnv@0x14fa, @Op34_15e2$qnv@0x15e2, @Op34_163c$qnv@0x163c
;   @Op34_1668$qnv@0x1668, @Op34_16ba$qnv@0x16ba
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @DynListPurge$qnvt1@0x16e (iso-true 0022:1668)


        .286

        EXTRN   @Op1_0f26$qnv:FAR
        EXTRN   @Op1_0f52$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR

SEG34C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG34C

        PUBLIC  @Op34_14fa$qnv, @Op34_15e2$qnv, @Op34_163c$qnv, @Op34_1668$qnv
        PUBLIC  @Op34_16ba$qnv
        PUBLIC  @DynListPurge$qnvt1

@Op34_14fa$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x14fa | st2@ (57,0x2398) park @0x14fb
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1506 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x150b
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1514 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 05fh, 0ffh; 0x1519
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x1527 | st3@ (51,0x0000) park @0x152d
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0e3h, 01dh, 0c4h; 0x1535 | st2@ (34,0x1ddb) park @0x153b
        DB 05eh, 00ah, 066h, 026h, 08bh, 047h, 010h, 0c4h, 05eh, 00ah, 066h, 026h, 02bh, 047h; 0x1543
        DB 00ch, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h; 0x1551
        DB 08bh, 047h, 004h, 066h, 040h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 00ch, 0ffh; 0x155f
        DB 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x156d | st3@ (33,0x1c24) park @0x1573
        DB 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h, 066h, 036h, 0ffh, 006h; 0x157b
        DB 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh; 0x1589 | st2@ (57,0x2398) park @0x1596
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                  ; 0x1597
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x15a2 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch                                          ; 0x15a7
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x15ae st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 0ffh; 0x15b3
        DB 077h, 00ah, 026h, 0ffh, 077h, 008h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah            ; 0x15c1
        CALL   FAR PTR @Op1_0f26$qnv                                                         ; 0x15cd st3@ (1,0xf26) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh; 0x15d2
        DB 04dh, 0cbh                                                                       ; 0x15e0
@Op34_15e2$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h           ; 0x15e2 | st2@ (57,0x2398) park @0x15e3
        DB 000h                                                                              ; 0x15ee
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x15ef st3@ (1,0x4106) EMITTED
        DB 08ah, 04eh, 00ah, 066h, 08bh, 046h, 00ch, 066h, 089h, 046h, 0fah, 0ebh, 020h, 0c4h; 0x15f4
        DB 05eh, 006h, 026h, 0c4h, 05fh, 008h, 003h, 05eh, 0fah, 026h, 038h, 00fh, 075h, 00dh; 0x1602
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h; 0x1610
        DB 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h; 0x161e
        DB 0fah, 077h, 0d2h, 0bah, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 08dh, 066h, 0feh, 01fh, 05dh; 0x162c
        DB 04dh, 0cbh                                                                       ; 0x163a
@Op34_163c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x163c | st2@ (57,0x2398) park @0x163d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1648 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 004h, 000h, 000h, 000h, 000h, 0c4h, 05eh; 0x164d
        DB 006h, 026h, 0c4h, 05fh, 008h, 026h, 0c6h, 007h, 000h, 01fh, 05dh, 04dh, 0cbh     ; 0x165b
@Op34_1668$qnv:
@DynListPurge$qnvt1:
        DB 0b8h                                                                             ; 0x1668
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x1669 | st2@ (57,0x2398) park @0x1669
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1674 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h                  ; 0x1679
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x1684 st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h; 0x1689
        DB 004h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h; 0x1697
        DB 03bh, 047h, 00ch, 076h, 00ch, 01eh, 068h, 0b8h, 023h                              ; 0x16a5
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x16ae st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x16b3
@Op34_16ba$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x16ba | st2@ (57,0x2398) park @0x16bb
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x16c1
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x16c7 st3@ (1,0x4106) EMITTED
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 034h, 0c4h, 05eh, 006h, 026h; 0x16cc
        DB 0c4h, 05fh, 008h, 003h, 05eh, 0fah, 026h, 08ah, 017h, 08ah, 0c2h, 098h, 03dh, 061h; 0x16da
        DB 000h, 07ch, 01bh, 08ah, 0c2h, 098h, 03dh, 07ah, 000h, 07fh, 013h, 08ah, 0c2h, 004h; 0x16e8
        DB 0e0h, 08ah, 0d0h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 003h, 05eh, 0fah, 026h; 0x16f6
        DB 088h, 017h, 066h, 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h; 0x1704
        DB 066h, 03bh, 046h, 0fah, 077h, 0beh, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h; 0x1712
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x1720

SEG34C  ENDS
        END
