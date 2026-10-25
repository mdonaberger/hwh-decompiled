; HD8B10DB.ASM - HH16.EXE ord-23 cell [0x0d8b,0x10db) (848 B of 4315; seg 23 gid 0x10b0, relay band; the H-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 4,315 / UNLOCK 4,307
;         (delta +8); fn counts 45/45 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 150/150 records;
;         the size difference is a per-ord shift staircase of 2 localized
;         step events +9@0x0afc -1@0x0da8; masked non-fixup twin delta
;         1332 B in [[19, 21], [100, 102], [291, 293], [332, 334], [360,
;         362], [380, 382], [394, 400], [472, 478], [493, 495], [512,
;         514], [529, 531], [545, 558], [597, 602], [614, 620], [661,
;         674], [689, 691], [736, 738], [753, 755], [861, 863], [906,
;         908], [930, 936], [1075, 1077], [1115, 1117], [1149, 1151],
;         [1185, 1187], [1216, 1218], [1609, 1615], [1818, 1820], [1830,
;         1832], [1860, 1869], [1900, 1915], [1925, 1927], [1942, 1944],
;         [1952, 1954], [1967, 1969], [1993, 2008], [2056, 2057], [2082,
;         2097], [2178, 2197], [2267, 2280], [2407, 2422], [2438, 2440],
;         [2453, 2462], [2606, 2608], [2619, 2625], [2687, 2707], [2760,
;         3233], [3296, 3331], [3344, 3362], [3370, 4307]] clusters.
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 45/45 EQUAL count, span tables per binary (H fn 3,620 B + runs 695; U fn 3,545 B + runs 762; checksum-true both); fixups 150 H / 150 U; by-stype H st3 150; U st3 150. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 d3a6a103bd98ecfe338c6acbe36ff355 fixups 13 span 848 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x52, (10,*) x2, (11,*) x6, (17,*) x13, (18,*) x7, (19,*) x2, (20,*) x3, (21,*) x6, (22,*) x2, (25,*) x2, (29,*) x33, (30,*) x2, (31,*) x5, (35,*) x2, (37,*) x3, (4,*) x4, (5,*) x3, (IMP,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op23_* set (x17)); IMP:x2 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; 1 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG23C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB2F pad was - between the SEG22C cells and the SEG24C cells; ticket 001-exe-w10a, the S43PB2F retirement - SEG23C was its only coverage since the W-9 tail shrink; DEF ordinal 23 by first appearance); BYTE SEGDEF at the 0x0d8b start; mints 10 (the relay mint law: every walked fn start of this side; the EXT43 @Op23_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op37_16ba$qnv:FAR
        EXTRN   @Op37_19ae$qnv:FAR

        PUBLIC  @Op23_0d8b$qnv
        PUBLIC  @Op23_0da8$qnv
        PUBLIC  @Op23_0de2$qnv
        PUBLIC  @Op23_0e1d$qnv
        PUBLIC  @Op23_0eae$qnv
        PUBLIC  @Op23_0f8e$qnv
        PUBLIC  @Op23_101a$qnv
        PUBLIC  @Op23_103e$qnv
        PUBLIC  @Op23_1062$qnv
        PUBLIC  @Op23_109c$qnv

SEG23C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG23C

FN0d8b:
@Op23_0d8b$qnv:                          ; = FN0D8B (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0d8b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0d90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d97 9a +st3 -> (1,0x41cb) EMITTED
        DB 00eh, 0e8h, 067h, 0f9h                      ; 0x0d9c; e8 -> 0x0707 cross-cell
        DB 00eh, 0e8h, 08ch, 0f9h, 01fh, 05dh, 04dh, 0cbh ; 0x0da0; e8 -> 0x0730 cross-cell
FN0da8:
@Op23_0da8$qnv:                          ; = FN0DA8 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0da8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0db0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0db4 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00eh, 033h, 0f6h    ; 0x0db9
        DB 0ebh, 016h, 0ffh, 076h, 010h, 016h, 08dh, 046h, 00ah, 050h, 016h, 08dh, 046h, 006h, 050h ; 0x0dc0
        CALL    FAR PTR @Op37_16ba$qnv                 ; 0x0dcf 9a +st3 -> (37,0x16ba) EMITTED
        DB 083h, 0c4h, 00ah, 046h, 03bh, 0f7h, 07ch, 0e6h, 05fh, 05eh, 01fh, 05dh ; 0x0dd4
        DB 04dh, 0cbh                                  ; 0x0de0
FN0de2:
@Op23_0de2$qnv:                          ; = FN0DE2 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0de2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0dee 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00ah, 033h, 0f6h, 0ebh, 017h, 0ffh, 076h, 010h, 0ffh ; 0x0df3
        DB 076h, 00eh, 0ffh, 076h, 00ch, 016h, 08dh, 046h, 006h, 050h ; 0x0e00
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0e0a 9a ff ff 00 00 - st3 -> (23,0x0e1d) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h                                        ; 0x0e0f
        DB 0c4h, 00ah, 046h, 03bh, 0f7h, 07ch, 0e5h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0e10
FN0e1d:
@Op23_0e1d$qnv:                          ; = FN0E1D (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x0e1d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0e20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e2a 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh                                        ; 0x0e2f
        DB 04eh, 00ah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 0ebh, 059h, 0c4h ; 0x0e30
        DB 05eh, 0fah, 026h, 08ah, 007h, 098h, 08bh, 0d0h, 0ffh, 046h, 0fah, 00bh, 0d2h, 07ch, 029h, 08bh ; 0x0e40
        DB 0c2h, 040h, 02bh, 0c8h, 0ebh, 019h, 0c4h, 05eh, 0fah, 026h, 08ah, 007h, 0b4h, 000h, 0c4h, 05eh ; 0x0e50
        DB 00ch, 003h, 0d8h, 026h, 08ah, 007h, 0c4h, 05eh, 0fah, 026h, 088h, 007h, 0ffh, 046h, 0fah, 08bh ; 0x0e60
        DB 0c2h, 04ah, 00bh, 0c0h, 07dh, 0e0h, 0ebh, 020h, 0b8h, 001h, 000h, 02bh, 0c2h, 02bh, 0c8h, 0c4h ; 0x0e70
        DB 05eh, 0fah, 026h, 08ah, 007h, 0b4h, 000h, 0c4h, 05eh, 00ch, 003h, 0d8h, 026h, 08ah, 007h, 0c4h ; 0x0e80
        DB 05eh, 0fah, 026h, 088h, 007h, 0ffh, 046h, 0fah, 00bh, 0c9h, 07fh, 0a3h, 0c4h, 05eh, 006h, 066h ; 0x0e90
        DB 08bh, 046h, 0fah, 066h, 026h, 089h, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ea0
FN0eae:
@Op23_0eae$qnv:                          ; = FN0EAE (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x0eae
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0eb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ebb 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 018h, 066h, 089h, 046h, 0fah, 0b9h, 008h, 000h, 0bbh ; 0x0ec0
        DB 05eh, 00fh, 066h, 02eh, 08bh, 007h, 066h, 03bh, 046h, 0fah, 074h, 007h, 083h, 0c3h, 004h, 0e2h ; 0x0ed0
        DB 0f1h, 0ebh, 074h, 003h, 0c9h, 003h, 0d9h, 02eh, 0ffh, 067h, 010h, 0ebh, 06ah, 080h, 07eh, 00ah ; 0x0ee0
        DB 000h, 074h, 02ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0ef0
        DB 01ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 012h, 026h, 0ffh, 077h, 010h, 0c4h, 05eh, 006h, 026h ; 0x0f00
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 00eh, 0e8h, 08dh, 0feh, 0ebh, 029h, 0c4h, 05eh, 006h ; 0x0f10; e8 -> 0x0da8 intra-cell
        DB 026h, 0ffh, 077h, 01eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01ch, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0f20
        DB 077h, 012h, 026h, 0ffh, 077h, 010h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h ; 0x0f30
        DB 008h                                        ; 0x0f40
        CALL    FAR PTR @Op37_19ae$qnv                 ; 0x0f41 9a +st3 -> (37,0x19ae) EMITTED
        DB 083h, 0c4h, 00ch, 0ebh, 00ch, 0ebh, 00ah, 0ebh, 008h, 0ebh ; 0x0f46
        DB 006h, 0ebh, 004h, 0ebh, 002h, 0ebh, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 000h, 000h ; 0x0f50
        DB 000h, 000h, 001h, 000h, 000h, 000h, 002h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 004h, 000h ; 0x0f60
        DB 000h, 000h, 005h, 000h, 000h, 000h, 006h, 000h, 000h, 000h, 007h, 000h, 000h, 000h, 0ebh, 00eh ; 0x0f70
        DB 0edh, 00eh, 04bh, 00fh, 04dh, 00fh, 04fh, 00fh, 051h, 00fh, 053h, 00fh, 055h, 00fh ; 0x0f80
FN0f8e:
@Op23_0f8e$qnv:                          ; = FN0F8E (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x0f8e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0f90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f9b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 018h, 001h, 075h, 028h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x0fa0
        DB 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01ch, 0c4h ; 0x0fb0
        DB 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 00eh, 0e8h, 014h, 0feh, 083h, 0c4h ; 0x0fc0; e8 -> 0x0de2 intra-cell
        DB 00ch, 0ebh, 040h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 018h, 000h, 075h, 035h, 0c4h, 05eh ; 0x0fd0
        DB 006h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0fah, 0ebh, 019h, 0c4h, 05eh, 0fah, 026h ; 0x0fe0
        DB 08ah, 007h, 0b4h, 000h, 0c4h, 05eh, 00ah, 003h, 0d8h, 026h, 08ah, 007h, 0c4h, 05eh, 0fah, 026h ; 0x0ff0
        DB 088h, 007h, 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ch, 03bh, 046h, 0fah, 077h ; 0x1000
        DB 0dbh, 0ebh, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1010
FN101a:
@Op23_101a$qnv:                          ; = FN101A (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x101a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1020
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1026 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 0ffh, 076h, 008h                ; 0x102b
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 077h, 0feh, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x1030; e8 -> 0x0eae intra-cell
FN103e:
@Op23_103e$qnv:                          ; = FN103E (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x103e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1040
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x104a 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah                                        ; 0x104f
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 053h, 0feh, 083h, 0c4h, 006h, 01fh, 05dh ; 0x1050; e8 -> 0x0eae intra-cell
        DB 04dh, 0cbh                                  ; 0x1060
FN1062:
@Op23_1062$qnv:                          ; = FN1062 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1062
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x106e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 007h, 03bh, 046h, 00ah, 072h, 005h, 0bah, 0ffh ; 0x1073
        DB 0ffh, 0ebh, 013h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 08ah, 007h, 0b4h, 000h, 08bh, 0d0h ; 0x1080
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 007h, 08bh, 0c2h, 01fh, 05dh, 04dh, 0cbh ; 0x1090
FN109c:
@Op23_109c$qnv:                          ; = FN109C (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x109c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x10a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x10a8 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 056h, 00eh                            ; 0x10ad
        DB 0c4h, 05eh, 006h, 026h, 08bh, 007h, 03bh, 046h, 00ah, 072h, 005h, 0b9h, 0ffh, 0ffh, 0ebh, 015h ; 0x10b0
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 088h, 017h, 0c4h, 05eh, 006h, 026h, 0ffh, 007h, 08ah ; 0x10c0
        DB 0c2h, 0b4h, 000h, 08bh, 0c8h, 08bh, 0c1h, 01fh, 05dh, 04dh, 0cbh ; 0x10d0

SEG23C  ENDS
        END
