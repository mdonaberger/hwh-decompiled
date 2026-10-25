; O23_15E7.ASM - MAIN16.DLL ord-23 cell [0x15e7,0x1825) (574 B of 6552; seg 23 gid 0x10b0, fns [0x163b,0x1673)/[0x1673,0x16aa)/[0x16aa,0x16d5)/[0x16d5,0x1825) + run [0x15e7,0x163b)).
; Segment md5 d7e65a301d5ccd202b8fe651ca18ad00. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 50: st2 x25, st3 x4, st5 x21.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 4
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
;   0x03a9 USER.160 (mr2) park
;   0x039e USER.60 (mr2) park
;   0x14fa USER.171 (mr2) park
;   0x14eb USER.60 (mr2) park
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op23_16d5$qnv@0x16d5.
; The live seg-2 consumer (S2TAIL.ASM, EMITTED far-call fixup
; at its 0x1e39) binds this through the EXT27AM inert scaffold
; (lines 628-630) today - that scaffold row retires when this
; cell set wires (the G2 re-bind; spelling exact, /ml
; case-sensitive).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG23C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG23C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x15e7 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.

        .286

        EXTRN   @Op1_4106$qnv:FAR

SEG23C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG23C

        PUBLIC  @Op23_16d5$qnv

        DB 072h, 000h, 000h, 000h, 001h, 032h, 000h, 000h, 065h, 032h, 000h, 000h, 066h, 032h; 0x15e7
        DB 000h, 000h, 067h, 032h, 000h, 000h, 069h, 032h, 000h, 000h, 06ah, 032h, 000h, 000h; 0x15f5
        DB 06dh, 032h, 000h, 000h, 0c9h, 032h, 000h, 000h, 0cbh, 032h, 000h, 000h, 0cch, 032h; 0x1603
        DB 000h, 000h, 0cdh, 032h, 000h, 000h, 0ceh, 032h, 000h, 000h, 0d0h, 032h, 000h, 000h; 0x1611
        DB 008h, 013h, 038h, 013h, 0e2h, 013h, 0eah, 013h, 0f2h, 013h, 0fah, 013h, 002h, 014h; 0x161f
        DB 00ah, 014h, 01dh, 014h, 030h, 014h, 03dh, 014h, 064h, 014h, 07fh, 014h, 0bch, 014h; 0x162d
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x163b | st2@ (57,0x1bae) park @0x163c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1647 st3@ (1,0x4106) EMITTED
        DB 0c4h, 01eh, 058h, 04fh, 066h, 08bh, 046h, 006h, 066h, 026h, 089h, 047h, 012h, 0ffh; 0x164c
        DB 036h, 05ah, 04fh, 0ffh, 036h, 058h, 04fh, 0c4h, 01eh, 058h, 04fh, 026h, 0c4h, 01fh; 0x165a
        DB 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh; 0x1668 | st2@ (57,0x1bae) park @0x1674
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                              ; 0x1676
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x167f st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h; 0x1684
        DB 05ah, 04fh, 0ffh, 036h, 058h, 04fh, 0c4h, 01eh, 058h, 04fh, 026h, 0c4h, 01fh, 026h; 0x1692
        DB 0ffh, 05fh, 008h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x16a0 | st2@ (57,0x1bae) park @0x16ab
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x16ae
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x16b6 st3@ (1,0x4106) EMITTED
        DB 0ffh, 036h, 05ah, 04fh, 0ffh, 036h, 058h, 04fh, 0c4h, 01eh, 058h, 04fh, 026h, 0c4h; 0x16bb
        DB 01fh, 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh            ; 0x16c9
@Op23_16d5$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x16d5 | st2@ (57,0x1bae) park @0x16d6
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x16e1 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 00eh, 0ffh, 0ffh, 026h, 0c7h, 047h, 00ch, 0ffh; 0x16e6 | st2@ (23,0x0000) park @0x16ed; st5@ (23,0x069a) park @0x16f3
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 016h, 0ffh, 0ffh, 026h, 0c7h, 047h, 014h; 0x16f4 | st2@ (23,0x0000) park @0x16fc
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 0ffh, 0ffh, 026h, 0c7h, 047h; 0x1702 | st2@ (23,0x0000) park @0x170b; st5@ (23,0x034b) park @0x1702
        DB 018h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 036h, 0ffh, 0ffh, 026h, 0c7h; 0x1710 | st2@ (23,0x0000) park @0x171a; st5@ (23,0x0872) park @0x1711
        DB 047h, 034h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 03ah, 0ffh, 0ffh, 026h; 0x171e | st5@ (23,0x08dd) park @0x1720; st2@ (23,0x0000) park @0x1729
        DB 0c7h, 047h, 038h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 03eh, 0ffh, 0ffh; 0x172c | st5@ (23,0x0a07) park @0x172f; st2@ (23,0x0000) park @0x1738
        DB 026h, 0c7h, 047h, 03ch, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01eh, 0ffh; 0x173a | st5@ (23,0x0a43) park @0x173e; st2@ (23,0x0000) park @0x1747
        DB 0ffh, 026h, 0c7h, 047h, 01ch, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 022h; 0x1748 | st5@ (23,0x06bb) park @0x174d
        DB 0ffh, 0ffh, 026h, 0c7h, 047h, 020h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h; 0x1756 | st5@ (23,0x06fc) park @0x175c; st2@ (23,0x0000) park @0x1756
        DB 032h, 0ffh, 0ffh, 026h, 0c7h, 047h, 030h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h; 0x1764 | st5@ (23,0x0753) park @0x176b; st2@ (23,0x0000) park @0x1765
        DB 047h, 02eh, 0ffh, 0ffh, 026h, 0c7h, 047h, 02ch, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h; 0x1772 | st5@ (23,0x0851) park @0x177a; st2@ (23,0x0000) park @0x1774
        DB 0c7h, 047h, 04eh, 0ffh, 0ffh, 026h, 0c7h, 047h, 04ch, 0ffh, 0ffh, 0c4h, 05eh, 006h; 0x1780 | st5@ (23,0x0c73) park @0x1789; st2@ (23,0x0000) park @0x1783
        DB 026h, 0c7h, 047h, 052h, 0ffh, 0ffh, 026h, 0c7h, 047h, 050h, 0ffh, 0ffh, 0c4h, 05eh; 0x178e | st5@ (23,0x0d26) park @0x1798; st2@ (23,0x0000) park @0x1792
        DB 006h, 026h, 0c7h, 047h, 056h, 0ffh, 0ffh, 026h, 0c7h, 047h, 054h, 0ffh, 0ffh, 0c4h; 0x179c | st2@ (23,0x0000) park @0x17a1; st5@ (23,0x0d8b) park @0x17a7
        DB 05eh, 006h, 026h, 0c7h, 047h, 05ah, 0ffh, 0ffh, 026h, 0c7h, 047h, 058h, 0ffh, 0ffh; 0x17aa | st2@ (23,0x0000) park @0x17b0; st5@ (23,0x129c) park @0x17b6
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 05eh, 0ffh, 0ffh, 026h, 0c7h, 047h, 05ch, 0ffh; 0x17b8 | st2@ (23,0x0000) park @0x17bf; st5@ (23,0x0a74) park @0x17c5
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 066h, 0ffh, 0ffh, 026h, 0c7h, 047h, 064h; 0x17c6 | st2@ (23,0x0000) park @0x17ce
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 06eh, 0ffh, 0ffh, 026h, 0c7h, 047h; 0x17d4 | st2@ (23,0x0000) park @0x17dd; st5@ (23,0x0b6c) park @0x17d4
        DB 06ch, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 06ah, 0ffh, 0ffh, 026h, 0c7h; 0x17e2 | st2@ (23,0x0000) park @0x17ec; st5@ (23,0x0c13) park @0x17e3
        DB 047h, 068h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 072h, 0ffh, 0ffh, 026h; 0x17f0 | st5@ (23,0x0bee) park @0x17f2; st2@ (23,0x0000) park @0x17fb
        DB 0c7h, 047h, 070h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 076h, 0ffh, 0ffh; 0x17fe | st5@ (23,0x163b) park @0x1801; st2@ (23,0x0000) park @0x180a
        DB 026h, 0c7h, 047h, 074h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 07ah, 0ffh; 0x180c | st5@ (23,0x1673) park @0x1810; st2@ (23,0x0000) park @0x1819
        DB 0ffh, 026h, 0c7h, 047h, 078h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh                  ; 0x181a | st5@ (23,0x16aa) park @0x181f

SEG23C  ENDS
        END
