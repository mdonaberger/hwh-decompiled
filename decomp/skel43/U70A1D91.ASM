; U70A1D91.ASM - UNLOCK.EXE ord-8 cell [0x170a,0x1d91) (1671 B of 8151; seg 8 gid 0x1038, census band).
; NEAR TWIN (measured this session): fixup tables identical (235/235); data differs at 44 B in 16 clusters of the per-binary DGROUP-immediate class ([0x0048,0x004a) H=ea 11 U=d8 0a; [0x0079,0x0083); [0x009c,0x009e); [0x00bd,0x00c5); [0x00e9,0x00eb) H=f6 11 U=ea 0a; [0x00fd,0x00ff); [0x0118,0x011a); [0x0122,0x012d); [0x017c,0x0196); [0x01bd,0x01c3) H=1d 12 U=11 0b; [0x1497,0x1499) H=2e 57 U=16 4e; [0x14fb,0x14fd) H=26 12 U=1a 0b; [0x1506,0x1508); [0x1511,0x1513); [0x16b6,0x16b8); [0x1e0f,0x1e11)) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 69 fns (1E-class) 7,010 B + 14 runs 1,141 B = 8,151 checksum-true (both binaries, identical span tables); 235 fixups by-tgt 1:82 11:2 13:6 14:1 15:2 16:4 19:4 24:10 25:11 8:38 9:49 IMP:19 a:6 b:1; by-stype st2 1 / st3 234; 165 far-call sites.; 19 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 f030cabbd069caf954e3995197dc01a4 fixups 11 span 1671 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41cb class, landed); (9,*)(10,*)(19,*) real providers (landed); (11,*)(17,*)(20,*)(21,*)(22,*)(25,*)(36,*)(37,*) neighbor providers (NEW EXT43 scaffold mints this round); IMP:19 -> @OpIMP umbrellas (landed, no IMPORT.LIB rows); THREE self far-calls ([0x015b]->(8,0x1d7), [0x041c]->(8,0x11d7), [0x0deb]->(8,0x11a4)) PARKED RAW - the TLINK same-seg far-call fold defeats EMITTED (renders 90 0e e8 rel16 + drops the record); st2 (8,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG08C group in both EXE RSPs target-offset order (S43PA3H/U RETIRED - the real cells take DEF ordinal 8 by first appearance); WORD SEGDEF at the 0x170a start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w3, org run 20261024-0401, lane ExeW3. WIRED-READY (parked pending the CEO's boot).

        .286

        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op19_18c2$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_19ce$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR

SEG08C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG08C

FN170a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x170a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1710
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1716 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h                ; 0x171b
        DB 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 030h, 083h, 0c4h, 004h, 01fh ; 0x1720
        DB 05dh, 04dh, 0cbh                            ; 0x1730
FN1733:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x1733
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1740 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00ah, 00bh, 0f6h, 00fh, 08ch, 02bh, 001h ; 0x1745
        DB 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 018h, 00fh, 08dh, 01bh, 001h ; 0x1750
        DB 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 022h, 0c4h, 05eh, 006h, 066h, 026h, 003h, 047h ; 0x1760
        DB 01ch, 066h, 00fh, 0bfh, 0d6h, 066h, 03bh, 0c2h, 00fh, 08eh, 0ffh, 000h, 0ffh, 076h, 008h, 0ffh ; 0x1770
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 044h, 083h, 0c4h, 004h ; 0x1780
        DB 00ah, 0c0h, 00fh, 084h, 0e5h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 02ah, 089h, 046h, 0f8h ; 0x1790
        DB 0c7h, 046h, 0fch, 0e8h, 003h, 08bh, 0c6h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 057h, 01ch, 02bh ; 0x17a0; e8 -> 0x-5d57 cross-cell
        DB 0c2h, 0c4h, 05eh, 006h, 026h, 0f7h, 06fh, 024h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 026h, 089h ; 0x17b0
        DB 046h, 0f6h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 024h, 003h, 046h, 0f6h, 089h, 046h, 0fah, 0c4h ; 0x17c0
        DB 05eh, 006h, 026h, 08bh, 047h, 040h, 003h, 0c6h, 08bh, 0f8h, 081h, 0ffh, 0e8h, 003h, 07ch, 004h ; 0x17d0; e8 -> 0x93e2 cross-cell
        DB 081h, 0efh, 0e8h, 003h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 032h, 026h, 08bh, 057h, 030h, 08bh ; 0x17e0; e8 -> 0x-2418 cross-cell
        DB 0dfh, 06bh, 0dbh, 00ah, 003h, 0d3h, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 08bh, 046h, 006h, 005h ; 0x17f0
        DB 05eh, 000h, 0ffh, 076h, 008h, 050h, 08bh, 046h, 0f2h, 005h, 004h, 000h, 0ffh, 076h, 0f4h, 050h ; 0x1800
        DB 0b9h, 006h, 000h                            ; 0x1810
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x1813 9a +st3 -> (1,0x480f) EMITTED
        DB 016h, 08dh, 046h, 0f6h, 050h                ; 0x1818
        CALL    FAR PTR @Op20_19ce$qnv                 ; 0x181d 9a +st3 -> (20,0x19ce) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0f2h, 066h, 026h, 00fh, 0bfh, 047h, 002h, 066h, 050h ; 0x1822
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 02ch, 053h, 006h, 0c4h, 05eh, 0f2h, 026h, 003h, 007h, 007h ; 0x1830
        DB 05bh, 026h, 0ffh, 077h, 02eh, 050h, 08bh, 046h, 006h, 005h, 094h, 000h, 0ffh, 076h, 008h, 050h ; 0x1840
        DB 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 0b7h, 084h, 000h, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh ; 0x1850
        DB 076h, 008h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h ; 0x1860
        DB 0ffh, 077h, 014h                            ; 0x1870
        CALL    FAR PTR @Op19_18c2$qnv                 ; 0x1873 9a +st3 -> (19,0x18c2) EMITTED
        DB 083h, 0c4h, 01ch, 05fh, 05eh, 08dh, 066h, 0feh ; 0x1878
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1880
FN1884:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1884
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1890 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 026h, 0ffh, 047h, 040h, 0c4h, 05eh, 006h ; 0x1895
        DB 026h, 081h, 07fh, 040h, 0e8h, 003h, 075h, 009h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 040h, 000h ; 0x18a0; e8 -> 0x8daa cross-cell
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 030h, 006h, 0c4h, 076h, 006h, 026h, 08bh, 044h, 040h ; 0x18b0
        DB 06bh, 0c0h, 00ah, 003h, 0d8h, 007h, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 02eh ; 0x18c0
        DB 026h, 003h, 047h, 02ch, 0c4h, 05eh, 006h, 026h, 089h, 057h, 036h, 026h, 089h, 047h, 034h, 0c4h ; 0x18d0
        DB 05eh, 006h, 066h, 026h, 0ffh, 04fh, 018h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 04fh, 01ch, 0c4h ; 0x18e0
        DB 05eh, 006h, 026h, 0ffh, 08fh, 0a3h, 000h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x18f0
FN18fc:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x18fc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ah, 000h ; 0x1900
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1909 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h                                  ; 0x190e
        DB 081h, 07eh, 00eh, 0ffh, 07ch, 07eh, 005h, 0c7h, 046h, 00eh, 0ffh, 07ch, 0c4h, 05eh, 006h, 026h ; 0x1910
        DB 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h, 016h, 08dh, 046h, 0e8h, 050h ; 0x1920; e8 -> 0x-4c83 cross-cell
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x192c 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 0bfh, 0ffh, 0ffh, 0c7h, 046h, 0f6h, 000h, 000h, 0e9h, 04fh, 003h, 0c4h ; 0x1931
        DB 05eh, 00ah, 026h, 08ah, 007h, 098h, 03dh, 00dh, 000h, 074h, 00ch, 0c4h, 05eh, 00ah, 026h, 08ah ; 0x1940
        DB 007h, 098h, 03dh, 00ah, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h ; 0x1950
        DB 0fdh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 038h, 006h, 0c4h, 076h, 00ah, 026h, 08ah, 004h, 007h ; 0x1960
        DB 026h, 088h, 007h, 0ffh, 046h, 00ah, 0ffh, 04eh, 00eh, 080h, 07eh, 0fdh, 000h, 074h, 041h, 0c4h ; 0x1970
        DB 05eh, 006h, 026h, 0ffh, 047h, 042h, 0c4h, 05eh, 006h, 026h, 081h, 07fh, 042h, 0e8h, 003h, 075h ; 0x1980; e8 -> 0x8e93 cross-cell
        DB 009h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 042h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x1990
        DB 042h, 0c4h, 05eh, 006h, 026h, 03bh, 047h, 040h, 075h, 014h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x19a0
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 070h, 083h, 0c4h, 004h, 0ebh, 019h ; 0x19b0
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 030h, 006h, 0c4h, 076h, 006h, 026h, 08bh, 044h, 042h, 06bh ; 0x19c0
        DB 0c0h, 00ah, 003h, 0d8h, 007h, 026h, 0ffh, 047h, 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 047h, 038h ; 0x19d0
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 038h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 03ch ; 0x19e0
        DB 075h, 010h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 02ch, 0c4h, 05eh, 006h, 066h, 026h, 089h ; 0x19f0
        DB 047h, 038h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 038h, 0c4h, 05eh, 006h, 066h, 026h, 03bh ; 0x1a00
        DB 047h, 02ch, 00fh, 085h, 0aeh, 000h, 080h, 07eh, 0fdh, 000h, 00fh, 085h, 0a6h, 000h, 0c4h, 05eh ; 0x1a10
        DB 006h, 026h, 0c4h, 05fh, 030h, 006h, 0c4h, 076h, 006h, 026h, 08bh, 044h, 042h, 06bh, 0c0h, 00ah ; 0x1a20
        DB 003h, 0d8h, 007h, 026h, 08bh, 047h, 002h, 089h, 046h, 0e6h, 066h, 00fh, 0bfh, 046h, 0e6h, 066h ; 0x1a30
        DB 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02eh, 026h, 0ffh, 077h, 02ch, 0c4h, 05eh, 006h, 026h ; 0x1a40
        DB 0c4h, 05fh, 030h, 006h, 0c4h, 076h, 006h, 026h, 08bh, 044h, 042h, 06bh, 0c0h, 00ah, 003h, 0d8h ; 0x1a50
        DB 007h, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 02ch, 026h, 0ffh, 077h, 02eh, 050h ; 0x1a60
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x1a70 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 030h, 006h ; 0x1a75
        DB 0c4h, 076h, 006h, 026h, 08bh, 044h, 042h, 06bh, 0c0h, 00ah, 003h, 0d8h, 007h, 026h, 0c7h, 007h ; 0x1a80
        DB 000h, 000h, 0c4h, 05eh, 006h, 08bh, 046h, 0e6h, 026h, 001h, 047h, 038h, 0ebh, 014h, 0ffh, 076h ; 0x1a90
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 070h, 083h ; 0x1aa0
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 034h, 0c4h, 05eh, 006h, 026h, 03bh, 047h, 038h ; 0x1ab0
        DB 072h, 0dch, 0ebh, 026h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 038h, 0c4h, 05eh, 006h, 066h ; 0x1ac0
        DB 026h, 03bh, 047h, 034h, 075h, 014h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; 0x1ad0
        DB 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 070h, 083h, 0c4h, 004h, 080h, 07eh, 0fdh, 000h, 00fh, 084h ; 0x1ae0
        DB 086h, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 030h, 006h, 0c4h, 076h, 006h, 026h, 08bh, 044h ; 0x1af0
        DB 042h, 06bh, 0c0h, 00ah, 003h, 0d8h, 007h, 026h, 0c7h, 047h, 002h, 000h, 000h, 0c4h, 05eh, 006h ; 0x1b00
        DB 026h, 0c4h, 05fh, 030h, 006h, 0c4h, 076h, 006h, 026h, 08bh, 044h, 042h, 06bh, 0c0h, 00ah, 003h ; 0x1b10
        DB 0d8h, 0c4h, 076h, 006h, 026h, 08bh, 044h, 038h, 0c4h, 076h, 006h, 026h, 02bh, 044h, 02ch, 007h ; 0x1b20
        DB 026h, 089h, 007h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 030h, 053h, 006h, 0c4h, 05eh, 006h, 026h ; 0x1b30
        DB 08bh, 057h, 042h, 06bh, 0d2h, 00ah, 003h, 0c2h, 005h, 004h, 000h, 007h, 05bh, 026h, 0ffh, 077h ; 0x1b40
        DB 032h, 050h, 08bh, 046h, 006h, 005h, 09dh, 000h, 0ffh, 076h, 008h, 050h, 0b9h, 006h, 000h ; 0x1b50
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x1b5f 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 047h, 018h, 0c4h, 05eh, 006h, 026h ; 0x1b64
        DB 083h, 0bfh, 0a5h, 000h, 000h, 074h, 00bh, 0c4h, 05eh, 006h, 026h, 083h, 0bfh, 0a5h, 000h, 001h ; 0x1b70
        DB 075h, 007h, 0c6h, 046h, 0fch, 000h, 0e9h, 088h, 000h, 0c4h, 05eh, 006h, 026h, 083h, 0bfh, 0a5h ; 0x1b80
        DB 000h, 002h, 075h, 029h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 022h, 0c4h, 05eh, 006h ; 0x1b90
        DB 066h, 026h, 003h, 047h, 01ch, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 097h, 0a3h, 000h, 066h ; 0x1ba0
        DB 03bh, 0c2h, 07ch, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 0ebh, 051h, 0c4h, 05eh, 006h ; 0x1bb0
        DB 026h, 083h, 0bfh, 0a5h, 000h, 003h, 075h, 02bh, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h ; 0x1bc0
        DB 022h, 0c4h, 05eh, 006h, 066h, 026h, 003h, 047h, 01ch, 066h, 048h, 0c4h, 05eh, 006h, 066h, 026h ; 0x1bd0
        DB 00fh, 0bfh, 097h, 0a3h, 000h, 066h, 03bh, 0c2h, 07ch, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h ; 0x1be0
        DB 0c0h, 0ebh, 01bh, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 087h, 0a3h, 000h, 0c4h, 05eh, 006h ; 0x1bf0
        DB 066h, 026h, 03bh, 047h, 01ch, 07fh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h ; 0x1c00
        DB 0fch, 080h, 07eh, 0fch, 000h, 074h, 006h, 0c6h, 046h, 0fbh, 000h, 0ebh, 02ah, 0c4h, 05eh, 006h ; 0x1c10
        DB 066h, 026h, 00fh, 0bfh, 047h, 022h, 0c4h, 05eh, 006h, 066h, 026h, 003h, 047h, 01ch, 0c4h, 05eh ; 0x1c20
        DB 006h, 066h, 026h, 08bh, 057h, 018h, 066h, 04ah, 066h, 03bh, 0c2h, 07ch, 005h, 0b8h, 001h, 000h ; 0x1c30
        DB 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0fbh, 080h, 07eh, 0fbh, 000h, 074h, 029h, 0c4h, 05eh, 006h ; 0x1c40
        DB 026h, 0ffh, 047h, 020h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 020h, 0c4h, 05eh, 006h, 026h, 03bh ; 0x1c50
        DB 047h, 022h, 07eh, 012h, 0c4h, 05eh, 006h, 026h, 0ffh, 04fh, 020h, 0c4h, 05eh, 006h, 066h, 026h ; 0x1c60
        DB 0ffh, 047h, 01ch, 0ffh, 046h, 0f6h, 0ebh, 016h, 083h, 0ffh, 0ffh, 075h, 007h, 0c4h, 05eh, 006h ; 0x1c70
        DB 026h, 08bh, 07fh, 042h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 042h, 089h, 046h, 0f8h, 083h, 07eh ; 0x1c80
        DB 00eh, 000h, 00fh, 08fh, 0a9h, 0fch, 083h, 0ffh, 0ffh, 074h, 033h, 0c4h, 05eh, 006h, 08bh, 0c7h ; 0x1c90
        DB 026h, 02bh, 047h, 040h, 089h, 046h, 0f4h, 083h, 07eh, 0f4h, 000h, 07dh, 005h, 081h, 046h, 0f4h ; 0x1ca0
        DB 0e8h, 003h, 08bh, 046h, 0f8h, 02bh, 0c7h, 089h, 046h, 0f2h, 083h, 07eh, 0f2h, 000h, 07dh, 005h ; 0x1cb0; e8 -> 0x-584a cross-cell
        DB 081h, 046h, 0f2h, 0e8h, 003h, 08bh, 046h, 0f4h, 003h, 046h, 0f2h, 089h, 046h, 0f0h, 0ffh, 076h ; 0x1cc0; e8 -> 0x-5837 cross-cell
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 044h, 083h ; 0x1cd0
        DB 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 093h, 000h, 083h, 07eh, 0f6h, 000h, 07eh, 05eh, 0ffh, 076h ; 0x1ce0
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 028h, 083h ; 0x1cf0
        DB 0c4h, 004h, 016h, 08dh, 046h, 0e4h, 050h, 016h, 08dh, 046h, 0e6h, 050h, 08bh, 046h, 0f6h, 0f7h ; 0x1d00
        DB 0d8h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h ; 0x1d10
        DB 0ffh, 05fh, 05ch, 083h, 0c4h, 00eh, 083h, 0ffh, 0ffh, 074h, 008h, 08bh, 046h, 0f4h, 03bh, 046h ; 0x1d20
        DB 0e6h, 07eh, 006h, 08bh, 046h, 0e6h, 089h, 046h, 0f4h, 083h, 0ffh, 0ffh, 074h, 008h, 08bh, 046h ; 0x1d30
        DB 0f0h, 03bh, 046h, 0e4h, 07dh, 006h, 08bh, 046h, 0e4h, 089h, 046h, 0f0h, 083h, 0ffh, 0ffh, 074h ; 0x1d40
        DB 02ah, 08bh, 046h, 0f4h, 089h, 046h, 0eeh, 0ebh, 01ah, 0ffh, 076h, 0eeh, 0ffh, 076h, 008h, 0ffh ; 0x1d50
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 06ch, 083h, 0c4h, 006h ; 0x1d60
        DB 0ffh, 046h, 0eeh, 08bh, 046h, 0eeh, 03bh, 046h, 0f0h, 07eh, 0deh, 016h, 08dh, 046h, 0e8h, 050h ; 0x1d70; e8 -> 0x-482f cross-cell
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x1d80 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1d85
        DB 0cbh                                        ; 0x1d90

SEG08C  ENDS
        END
