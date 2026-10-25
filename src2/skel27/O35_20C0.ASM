; O35_20C0.ASM - MAIN16.DLL ord-35 cell [0x20c0,0x215f) (159 B of 8886; seg 35 gid 0x1110, fn [0x20c0,0x215f)).
; Segment md5 ddea04e355d36d9b049708aed91ad18d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 5: st2 x1, st3 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op35_ rows in any
; skel27 cell; the landed inbound demand is 26
; records from 6 LANDED sources (by-st st2 3 / st3 23;
; distinct target offsets 16; top 0x21e2 x3, 0x1536 x3, 0x226a x3, 0x16c8 x2) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O35_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes; the wire lane
; owns the wire files): TASM /ml /t; the SEG35C block then the
; SEG44C block as the wave-W4E group, LINK A ONLY (S27CUT-A.RSP),
; in the FINAL W4 rank order recomputed from
; segments-manifest.json:
;   29(24) < 50(38) < 17(39) < 35(40) < 11(41) < 8(42) < 40(43)
;   < 4(44) < 42(45) < 44(46)   (Sigma 110,320 B; the full W4
;   wave)
; i.e. the O35_ block slots BETWEEN the O17 group and the O11
; group (current RSP lines 163/164) and the O44_ block slots
; AFTER the O42 group and BEFORE the T-cell tail (current lines
; 183/184; the O42_3DF9.OBJ+ row continues into the O44 block).
; GLOB-SORT HAZARD: O44_*/O35_* sort lexically BEFORE the
; O4_*/O3_* files ('4'/'5' < '_' at position 3), so a naive glob
; scatters the W4E band INTO the W4A/W3 blocks - the group order
; is EXPLICIT.  The pre-flight found NO PQ0E6E-class partial
; carrier for either segment - zero -zCSEG35C/-zCSEG44C tokens
; exist; the SEG27B.ASM stub bytes retire (SEG35C block lines
; 68-70, stub byte line 69; SEG44C block lines 125-127, stub
; byte line 126; empty SEGDEFs retained - the stub-byte
; retirement law; the SEG41C/SEG43C blocks in the same file are
; the in-file precedent).  The EXT27AV.ASM @Op44_2c2b$qnv trio
; (lines 377-379) retires name-matched, ATOMIC (the LINK-A
; provider; duplicate-public fatal otherwise); the EXT27A.ASM
; trio (lines 408-410) STAYS (LINK-B-ONLY, the W3A law).  See
; src2/target/w4e-manifest.md for the full choreography, the
; per-ord DD-flags note, census reconciliation, and the hub
; verdicts.
; WORD SEGDEF (start 0x20c0 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG35C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG35C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah ; 0x20c0 | st2@ (57,0x23f8) park @0x20c1
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh ; 0x20ce | st3@ (1,0x4106) park @0x20ce
        DB 006h, 066h, 026h, 03bh, 047h, 058h, 074h, 00ch, 01eh, 068h, 0a8h, 026h, 09ah, 0ffh ; 0x20dc | st3@ (29,0x1a6d) park @0x20e9
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h ; 0x20ea
        DB 0ebh, 050h, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h ; 0x20f8
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x2106 | st3@ (24,0x0f0e) park @0x210d
        DB 08bh, 0d8h, 08eh, 0c2h, 066h, 026h, 08bh, 007h, 066h, 08bh, 056h, 0fah, 066h, 089h ; 0x2114
        DB 056h, 0f2h, 066h, 050h, 066h, 0ffh, 076h, 0f2h, 08bh, 046h, 006h, 005h, 044h, 000h ; 0x2122
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d8h ; 0x2130 | st3@ (24,0x0ec1) park @0x2135
        DB 08eh, 0c2h, 066h, 058h, 066h, 026h, 089h, 007h, 066h, 0ffh, 046h, 0fah, 0c4h, 05eh ; 0x213e
        DB 00ah, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0fah, 077h, 0a2h, 08dh, 066h ; 0x214c
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                    ; 0x215a

SEG35C  ENDS
        END
