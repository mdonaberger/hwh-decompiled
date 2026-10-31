; U09C1A5A.ASM - UNLOCK.EXE ord-34 cell [0x109c,0x1a5a) (2494 B of 11849; seg 34 gid 0x1108, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 11,849; fixup TABLES DIFFER (229/229 records, identical soffset sets; 6 far-call targets shifted per binary: H -> 0x2a0f, 0x1688, 0x370a, 0x2a0f, 0x1688, 0x370a, U -> 0x2994, 0x1644, 0x3677, 0x2994, 0x1644, 0x3677); data differs at 144 B in 63 clusters of the per-binary DGROUP-immediate class (
;         [0x0085,0x0087) [0x00ca,0x00db) [0x0981,0x0983) [0x0998,0x099e)
;         [0x0be3,0x0bed) [0x0c0f,0x0c11) [0x0c43,0x0c45) [0x0c51,0x0c5c)
;         [0x0c93,0x0c95) [0x0cae,0x0cb0) [0x0f2d,0x0f33) [0x0f5f,0x0f61)
;         [0x0f9b,0x0f9d) [0x0fea,0x0fec) [0x1012,0x1014) [0x1022,0x1024)
;         [0x109b,0x109d) [0x11fc,0x11fe) [0x1238,0x123a) [0x12a5,0x12a7)
;         [0x1354,0x1356) [0x13bb,0x13bd) [0x143a,0x143c) [0x145e,0x1460)
;         [0x1476,0x1478) [0x1481,0x1483) [0x14f0,0x14f2) [0x151f,0x1521)
;         [0x1592,0x1594) [0x159d,0x159f) [0x160c,0x160e) [0x163b,0x163d)
;         [0x16d0,0x16d2) [0x16db,0x16dd) [0x174a,0x174c) [0x1779,0x177b)
;         [0x1878,0x187a) [0x1883,0x1885) [0x18db,0x18dd) [0x190a,0x190c)
;         [0x19a4,0x19a6) [0x19af,0x19b1) [0x1a07,0x1a09) [0x1a36,0x1a38)
;         [0x1aea,0x1aec) [0x1af5,0x1af7) [0x1b64,0x1b66) [0x1b93,0x1b95)
;         [0x1c5c,0x1c5e) [0x1c67,0x1c69) [0x1cd6,0x1cd8) [0x1d05,0x1d07)
;         [0x1d85,0x1d87) [0x1d95,0x1d97) [0x1dac,0x1db2) [0x1e4c,0x1e4e)
;         [0x1ebd,0x1ebf) [0x1ef9,0x1efb) [0x2182,0x2184) [0x2194,0x21a6)
;         [0x271b,0x271d) [0x28ce,0x28d0) [0x2992,0x2994)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 35 fns (1E-class) 6,643 B + 10 runs 5,206 B = 11,849 checksum-true (both binaries, identical span tables); 229 fixups by-tgt 1:48 11:2 17:11 19:2 20:6 21:7 22:4 25:18 29:2 31:6 34:2 37:3 4:1 IMP:117; by-stype st2 2 / st3 225 / st5 2; 225 far-call sites.; 117 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 e7b68f1d933005089509093e5fea24c3 fixups 27 span 2494 B
; DEBT CLASSES: st3 -> (1,*) CRT x48, (11,*) x2, (17,*) x11, (19,*) x2, (20,*) x6, (21,*) x7, (22,*) x4, (25,*) x16, (29,*) x2, (31,*) x6, (37,*) x3, (4,*) x1, (IMP,*) x117 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no own publics this round); IMP:x117 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x2 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG34C group in both EXE RSPs target-offset order (this chain slots between the split PB3B pads (S43PB3C = SEG33C, S43PB3D = SEG35C; ticket 001-exe-w8, the S43PB3B split); DEF ordinal 34 by first appearance); WORD SEGDEF at the 0x109c start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell STARTS at a split-law point (the oversized fn continues from 0x109c; DB-verbatim).
; DEAD-TILE SPLIT: this cell ENDS at a split-law point (the oversized fn continues in the next cell at 0x1a5a; the split law: ticket 001-exe-w8, the 250-line kit hard-assert vs the oversized fns).

        .286

        EXTRN   CREATEWINDOW:FAR
        EXTRN   FATALAPPEXIT:FAR
        EXTRN   SENDMESSAGE:FAR
        EXTRN   SHOWWINDOW:FAR

        EXTRN   @Op1_14f8$qnv:FAR
        EXTRN   @Op1_1600$qnv:FAR
        EXTRN   @Op25_02ec$qnv:FAR
        EXTRN   @Op25_0512$qnv:FAR
        EXTRN   @Op25_082f$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

SEG34C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG34C

        DB 02ch                                        ; 0x109c
        CALL    FAR PTR FATALAPPEXIT              ; 0x0002 9a +st3 -> KERNEL.137 FATALAPPEXIT
        DB 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 0c7h, 007h, 000h, 000h, 0c4h, 05eh ; 0x10a2
        DB 0f0h, 026h, 08bh, 047h, 01eh, 005h, 004h, 000h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h ; 0x10b0
        DB 089h, 047h, 00eh, 0c4h, 05eh, 0f0h, 026h, 08bh, 047h, 01ch, 005h, 004h, 000h, 0c4h, 05eh, 0f0h ; 0x10c0
        DB 026h, 0c4h, 05fh, 004h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 0f0h, 026h, 08bh, 047h, 022h, 0c4h ; 0x10d0
        DB 05eh, 0f0h, 026h, 02bh, 047h, 01eh, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 089h, 047h ; 0x10e0
        DB 012h, 0c4h, 05eh, 0f0h, 026h, 08bh, 047h, 020h, 0c4h, 05eh, 0f0h, 026h, 02bh, 047h, 01ch, 0c4h ; 0x10f0
        DB 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 089h, 047h, 014h, 0c4h, 05eh, 0f0h, 026h, 08bh, 05fh ; 0x1100
        DB 00eh, 083h, 0ebh, 003h, 083h, 0fbh, 017h, 00fh, 087h, 00bh, 00ch, 003h, 0dbh, 02eh, 0ffh, 0a7h ; 0x1110
        DB 009h, 01fh, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 00eh, 089h, 046h, 0c8h ; 0x1120
        DB 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 010h, 089h, 046h, 0c6h, 0c4h, 05eh ; 0x1130
        DB 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 012h, 003h, 046h, 0c8h, 089h, 046h, 0cch, 0c4h ; 0x1140
        DB 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 014h, 003h, 046h, 0c6h, 089h, 046h, 0cah ; 0x1150
        DB 08bh, 046h, 0f2h, 08bh, 056h, 0f0h, 083h, 0c2h, 026h, 089h, 046h, 0beh, 089h, 056h, 0bch, 0c7h ; 0x1160
        DB 046h, 0bah, 063h, 000h, 08dh, 046h, 0bah, 08ch, 056h, 0b8h, 089h, 046h, 0b6h, 0c4h, 05eh, 0b6h ; 0x1170
        DB 026h, 08bh, 007h, 0c4h, 05eh, 0bch, 026h, 03bh, 007h, 07dh, 008h, 08bh, 056h, 0b8h, 08bh, 046h ; 0x1180
        DB 0b6h, 0ebh, 006h, 08bh, 056h, 0beh, 08bh, 046h, 0bch, 08bh, 0d8h, 08eh, 0c2h, 026h, 08bh, 007h ; 0x1190
        DB 089h, 046h, 0c4h, 0ffh, 076h, 0c4h, 08bh, 046h, 0f0h, 005h, 028h, 000h, 0ffh, 076h, 0f2h, 050h ; 0x11a0
        DB 016h, 08dh, 086h, 00eh, 0ffh, 050h          ; 0x11b0
        CALL    FAR PTR @Op1_1600$qnv             ; 0x011b 9a +st3 -> (1,0x1600) X2942
        DB 083h, 0c4h, 00ah, 08dh, 09eh                ; 0x11bb
        DB 00eh, 0ffh, 003h, 05eh, 0c4h, 036h, 0c6h, 007h, 000h, 06ah, 05ch, 016h, 08dh, 086h, 00eh, 0ffh ; 0x11c0
        DB 050h                                        ; 0x11d0
        CALL    FAR PTR @Op1_14f8$qnv             ; 0x0136 9a +st3 -> (1,0x14f8) X2942
        DB 083h, 0c4h, 006h, 089h, 056h, 0c2h, 089h, 046h, 0c0h, 066h ; 0x11d6
        DB 083h, 07eh, 0c0h, 000h, 074h, 007h, 0c4h, 05eh, 0c0h, 026h, 0c6h, 007h, 000h, 06ah, 000h, 06ah ; 0x11e0
        DB 000h, 06ah, 000h, 06ah, 000h, 016h, 08dh, 046h, 0deh, 050h, 01eh, 068h, 068h, 02ch, 00eh, 0e8h ; 0x11f0; e8 -> 0x0b46 cross-cell
        DB 044h, 0f9h, 083h, 0c4h, 010h, 08bh, 046h, 0e2h, 029h, 046h, 0cch, 08bh, 046h, 0deh, 001h, 046h ; 0x1200
        DB 0c8h, 08bh, 046h, 0e0h, 029h, 046h, 0c6h, 08bh, 046h, 0e4h, 001h, 046h, 0cah, 0c4h, 05eh, 0f0h ; 0x1210
        DB 026h, 08bh, 07fh, 024h, 00bh, 0ffh, 07dh, 002h, 033h, 0ffh, 06ah, 000h, 0c4h, 05eh, 006h, 026h ; 0x1220
        DB 0c4h, 05fh, 008h, 026h, 0ffh, 037h, 0ffh, 036h, 004h, 02dh, 066h, 06ah, 000h, 066h, 06ah, 000h ; 0x1230
        DB 068h, 000h, 000h, 068h, 0ffh, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 0f0h, 026h ; 0x1240; st2@0x1241 (25,0x0000) RAW/DEBT; st5@0x1244 (25,0x0000) RAW/DEBT
        DB 0ffh, 077h, 00ah, 016h, 08dh, 086h, 00eh, 0ffh, 050h, 057h, 016h, 08dh, 046h, 0c6h, 050h ; 0x1250
        CALL    FAR PTR @Op25_02ec$qnv                 ; 0x125f 9a +st3 -> (25,0x02ec) EMITTED
        DB 083h, 0c4h, 022h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 089h ; 0x1264
        DB 057h, 006h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 077h ; 0x1270
        DB 006h, 026h, 0ffh, 077h, 004h                ; 0x1280
        CALL    FAR PTR @Op25_0512$qnv            ; 0x01ea 9a +st3 -> (25,0x0512) X2942
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0f0h          ; 0x128a
        DB 026h, 0c4h, 05fh, 004h, 026h, 089h, 007h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh ; 0x1290
        DB 037h, 06ah, 030h, 0ffh, 036h, 006h, 02ch, 066h, 06ah, 000h ; 0x12a0
        CALL    FAR PTR SENDMESSAGE               ; 0x020f 9a +st3 -> USER.111 SENDMESSAGE
        DB 0c4h                                        ; 0x12af
        DB 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 06ah, 005h ; 0x12b0
        CALL    FAR PTR SHOWWINDOW                ; 0x0220 9a +st3 -> USER.42 SHOWWINDOW
        DB 08bh, 046h, 0f0h, 005h, 028h, 000h, 0ffh, 076h, 0f2h, 050h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h ; 0x12c0
        DB 026h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h ; 0x12d0
        DB 00eh, 0e8h, 0c4h, 0f7h, 083h, 0c4h, 00ah, 00bh, 0c0h, 074h, 019h, 06ah, 001h, 0c4h, 05eh, 0f0h ; 0x12e0; e8 -> 0x0aa8 cross-cell
        DB 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h ; 0x12f0
        CALL    FAR PTR @Op25_082f$qnv            ; 0x0261 9a +st3 -> (25,0x082f) X2942
        DB 083h, 0c4h, 006h, 0e9h, 01fh, 00ah, 0e9h, 01ch, 00ah, 066h, 0c7h, 046h, 0f8h, 000h, 000h ; 0x1301
        DB 000h, 054h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 014h, 0a8h, 002h, 074h, 008h, 066h, 081h ; 0x1310
        DB 04eh, 0f8h, 000h, 000h, 001h, 000h, 0c4h, 05eh, 0f0h, 026h, 039h, 077h, 00ch, 074h, 00fh, 0c4h ; 0x1320
        DB 05eh, 0f0h, 026h, 08bh, 077h, 00ch, 066h, 081h, 04eh, 0f8h, 000h, 000h, 002h, 000h, 0c4h, 05eh ; 0x1330
        DB 0f0h, 026h, 083h, 07fh, 026h, 000h, 074h, 078h, 0c4h, 05eh, 0f0h, 026h, 08ah, 047h, 028h, 098h ; 0x1340
        DB 08bh, 0d8h, 0f6h, 087h, 085h, 042h, 002h, 074h, 067h, 066h, 083h, 04eh, 0f8h, 00bh, 0c4h, 05eh ; 0x1350
        DB 0f0h, 026h, 08bh, 047h, 004h, 005h, 00ch, 000h, 026h, 0ffh, 077h, 006h, 050h, 0c4h, 05eh, 0f0h ; 0x1360
        DB 026h, 08bh, 047h, 004h, 005h, 00ah, 000h, 026h, 0ffh, 077h, 006h, 050h, 0c4h, 05eh, 0f0h, 026h ; 0x1370
        DB 08bh, 047h, 004h, 005h, 008h, 000h, 026h, 0ffh, 077h, 006h, 050h, 08bh, 046h, 0f0h, 005h, 028h ; 0x1380
        DB 000h, 0ffh, 076h, 0f2h, 050h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 026h, 00eh, 0e8h, 0feh, 0ech ; 0x1390; e8 -> 0x009e cross-cell
        DB 083h, 0c4h, 006h, 052h, 050h, 00eh, 0e8h, 057h, 0ech, 083h, 0c4h, 010h, 06ah, 000h, 06ah, 000h ; 0x13a0; e8 -> 0x0000 cross-cell
        DB 06ah, 000h, 06ah, 000h, 016h, 08dh, 046h, 0deh, 050h, 01eh, 068h, 06eh, 02ch, 0e9h, 0b8h, 000h ; 0x13b0
        DB 0c4h, 05eh, 0f0h, 026h, 083h, 07fh, 026h, 000h, 074h, 074h, 0c4h, 05eh, 0f0h, 026h, 08ah, 047h ; 0x13c0
        DB 028h, 098h, 03dh, 023h, 000h, 075h, 067h, 066h, 083h, 04eh, 0f8h, 00bh, 0c4h, 05eh, 0f0h, 026h ; 0x13d0
        DB 08bh, 047h, 004h, 005h, 00ch, 000h, 026h, 0ffh, 077h, 006h, 050h, 0c4h, 05eh, 0f0h, 026h, 08bh ; 0x13e0
        DB 047h, 004h, 005h, 00ah, 000h, 026h, 0ffh, 077h, 006h, 050h, 0c4h, 05eh, 0f0h, 026h, 08bh, 047h ; 0x13f0
        DB 004h, 005h, 008h, 000h, 026h, 0ffh, 077h, 006h, 050h, 08bh, 046h, 0f0h, 005h, 028h, 000h, 0ffh ; 0x1400
        DB 076h, 0f2h, 050h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 026h, 00eh, 0e8h, 080h, 0ech, 083h, 0c4h ; 0x1410; e8 -> 0x009e cross-cell
        DB 006h, 040h, 052h, 050h, 00eh, 0e8h, 0d8h, 0ebh, 083h, 0c4h, 010h, 06ah, 000h, 06ah, 000h, 06ah ; 0x1420; e8 -> 0x0000 cross-cell
        DB 000h, 06ah, 000h, 016h, 08dh, 046h, 0deh, 050h, 01eh, 068h, 075h, 02ch, 0ebh, 03ah, 0c4h, 05eh ; 0x1430
        DB 0f0h, 066h, 026h, 08bh, 047h, 014h, 0a8h, 008h, 074h, 018h, 066h, 083h, 04eh, 0f8h, 001h, 06ah ; 0x1440
        DB 002h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 016h, 08dh, 046h, 0deh, 050h, 01eh, 068h, 07ch, 02ch ; 0x1450
        DB 0ebh, 016h, 066h, 083h, 04eh, 0f8h, 000h, 06ah, 002h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 016h ; 0x1460
        DB 08dh, 046h, 0deh, 050h, 01eh, 068h, 083h, 02ch, 00eh, 0e8h, 0cah, 0f6h, 083h, 0c4h, 010h, 01eh ; 0x1470; e8 -> 0x0b46 cross-cell
        DB 068h, 08ah, 02ch, 08bh, 046h, 0f0h, 005h, 028h, 000h, 0ffh, 076h, 0f2h, 050h, 0c4h, 05eh, 0f0h ; 0x1480
        DB 026h, 0ffh, 077h, 026h, 00eh, 0e8h, 006h, 0ech, 083h, 0c4h, 006h, 052h, 050h, 066h, 0ffh, 076h ; 0x1490; e8 -> 0x009e cross-cell
        DB 0f8h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 00eh, 02bh, 046h, 0deh, 050h ; 0x14a0
        DB 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 010h, 02bh, 046h, 0e0h, 050h, 0c4h ; 0x14b0
        DB 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 012h, 003h, 046h, 0e2h, 050h, 0c4h, 05eh ; 0x14c0
        DB 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 014h, 003h, 046h, 0e4h, 050h, 0c4h, 05eh, 006h ; 0x14d0
        DB 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 037h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 00ah, 0ffh, 036h ; 0x14e0
        DB 004h, 02dh, 066h, 06ah, 000h                ; 0x14f0
        CALL    FAR PTR CREATEWINDOW              ; 0x045a 9a +st3 -> USER.41 CREATEWINDOW
        DB 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh          ; 0x14fa
        DB 004h, 026h, 089h, 007h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 083h, 03fh, 000h, 074h ; 0x1500
        DB 029h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 06ah, 030h, 0ffh, 036h, 006h ; 0x1510
        DB 02ch, 066h, 06ah, 000h                      ; 0x1520
        CALL    FAR PTR SENDMESSAGE               ; 0x0489 9a +st3 -> USER.111 SENDMESSAGE
        DB 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h    ; 0x1529
        DB 026h, 0ffh, 037h, 06ah, 005h                ; 0x1530
        CALL    FAR PTR SHOWWINDOW                ; 0x049a 9a +st3 -> USER.42 SHOWWINDOW
        DB 0e9h, 0e9h, 007h, 066h, 0c7h, 046h          ; 0x153a
        DB 0f8h, 003h, 000h, 000h, 044h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 014h, 0a8h, 002h, 074h ; 0x1540
        DB 008h, 066h, 081h, 04eh, 0f8h, 000h, 000h, 001h, 000h, 0c4h, 05eh, 0f0h, 026h, 039h, 077h, 00ch ; 0x1550
        DB 074h, 00fh, 0c4h, 05eh, 0f0h, 026h, 08bh, 077h, 00ch, 066h, 081h, 04eh, 0f8h, 000h, 000h, 002h ; 0x1560
        DB 000h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 014h, 0f6h, 0c4h, 004h, 074h, 005h, 066h, 083h ; 0x1570
        DB 04eh, 0f8h, 020h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 016h, 08dh, 046h, 0deh, 050h ; 0x1580
        DB 01eh, 068h, 091h, 02ch, 00eh, 0e8h, 0aeh, 0f5h, 083h, 0c4h, 010h, 01eh, 068h, 09ah, 02ch, 08bh ; 0x1590; e8 -> 0x0b46 cross-cell
        DB 046h, 0f0h, 005h, 028h, 000h, 0ffh, 076h, 0f2h, 050h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 026h ; 0x15a0
        DB 00eh, 0e8h, 0eah, 0eah, 083h, 0c4h, 006h, 052h, 050h, 066h, 0ffh, 076h, 0f8h, 0c4h, 05eh, 0f0h ; 0x15b0; e8 -> 0x009e cross-cell
        DB 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 00eh, 02bh, 046h, 0deh, 050h, 0c4h, 05eh, 0f0h, 026h ; 0x15c0
        DB 0c4h, 05fh, 004h, 026h, 08bh, 047h, 010h, 02bh, 046h, 0e0h, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h ; 0x15d0
        DB 05fh, 004h, 026h, 08bh, 047h, 012h, 003h, 046h, 0e2h, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh ; 0x15e0
        DB 004h, 026h, 08bh, 047h, 014h, 003h, 046h, 0e4h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h ; 0x15f0
        DB 026h, 0ffh, 037h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 00ah, 0ffh, 036h, 004h, 02dh, 066h, 06ah ; 0x1600
        DB 000h                                        ; 0x1610
        CALL    FAR PTR CREATEWINDOW              ; 0x0576 9a +st3 -> USER.41 CREATEWINDOW
        DB 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 089h, 007h ; 0x1616
        DB 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 083h, 03fh, 000h, 074h, 04bh, 0c4h, 05eh, 0f0h ; 0x1620
        DB 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 06ah, 030h, 0ffh, 036h, 006h, 02ch, 066h, 06ah, 000h ; 0x1630
        CALL    FAR PTR SENDMESSAGE               ; 0x05a5 9a +st3 -> USER.111 SENDMESSAGE
        DB 0c4h, 05eh, 0f0h, 026h, 0f7h, 047h, 010h, 000h, 080h, 074h, 017h ; 0x1645
        DB 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 068h, 001h, 004h, 06ah, 001h, 066h ; 0x1650
        DB 06ah, 000h                                  ; 0x1660
        CALL    FAR PTR SENDMESSAGE               ; 0x05c7 9a +st3 -> USER.111 SENDMESSAGE
        DB 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh ; 0x1667
        DB 037h, 06ah, 005h                            ; 0x1670
        CALL    FAR PTR SHOWWINDOW                ; 0x05d8 9a +st3 -> USER.42 SHOWWINDOW
        DB 0e9h, 0abh, 006h, 066h, 0c7h, 046h, 0f8h, 004h ; 0x1678
        DB 000h, 000h, 044h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 014h, 0a8h, 002h, 074h, 008h, 066h ; 0x1680
        DB 081h, 04eh, 0f8h, 000h, 000h, 001h, 000h, 0c4h, 05eh, 0f0h, 026h, 039h, 077h, 00ch, 074h, 00fh ; 0x1690
        DB 0c4h, 05eh, 0f0h, 026h, 08bh, 077h, 00ch, 066h, 081h, 04eh, 0f8h, 000h, 000h, 002h, 000h, 0c4h ; 0x16a0
        DB 05eh, 0f0h, 066h, 026h, 08bh, 047h, 014h, 0f6h, 0c4h, 004h, 074h, 005h, 066h, 083h, 04eh, 0f8h ; 0x16b0
        DB 020h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 016h, 08dh, 046h, 0deh, 050h, 01eh, 068h ; 0x16c0
        DB 0a1h, 02ch, 00eh, 0e8h, 070h, 0f4h, 083h, 0c4h, 010h, 01eh, 068h, 0a7h, 02ch, 08bh, 046h, 0f0h ; 0x16d0; e8 -> 0x0b46 cross-cell
        DB 005h, 028h, 000h, 0ffh, 076h, 0f2h, 050h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 026h, 00eh, 0e8h ; 0x16e0; e8 -> 0x009e cross-cell
        DB 0ach, 0e9h, 083h, 0c4h, 006h, 052h, 050h, 066h, 0ffh, 076h, 0f8h, 0c4h, 05eh, 0f0h, 026h, 0c4h ; 0x16f0
        DB 05fh, 004h, 026h, 08bh, 047h, 00eh, 02bh, 046h, 0deh, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh ; 0x1700
        DB 004h, 026h, 08bh, 047h, 010h, 02bh, 046h, 0e0h, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h ; 0x1710
        DB 026h, 08bh, 047h, 012h, 003h, 046h, 0e2h, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h ; 0x1720
        DB 08bh, 047h, 014h, 003h, 046h, 0e4h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh ; 0x1730
        DB 037h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 00ah, 0ffh, 036h, 004h, 02dh, 066h, 06ah, 000h ; 0x1740
        CALL    FAR PTR CREATEWINDOW              ; 0x06b4 9a +st3 -> USER.41 CREATEWINDOW
        DB 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 089h, 007h, 0c4h, 05eh ; 0x1754
        DB 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 083h, 03fh, 000h, 074h, 04bh, 0c4h, 05eh, 0f0h, 026h, 0c4h ; 0x1760
        DB 05fh, 004h, 026h, 0ffh, 037h, 06ah, 030h, 0ffh, 036h, 006h, 02ch, 066h, 06ah, 000h ; 0x1770
        CALL    FAR PTR SENDMESSAGE               ; 0x06e3 9a +st3 -> USER.111 SENDMESSAGE
        DB 0c4h, 05eh, 0f0h, 026h, 0f7h, 047h, 010h, 000h, 080h, 074h, 017h, 0c4h, 05eh ; 0x1783
        DB 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 068h, 001h, 004h, 06ah, 001h, 066h, 06ah, 000h ; 0x1790
        CALL    FAR PTR SENDMESSAGE               ; 0x0705 9a +st3 -> USER.111 SENDMESSAGE
        DB 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 06ah ; 0x17a5
        DB 005h                                        ; 0x17b0
        CALL    FAR PTR SHOWWINDOW                ; 0x0716 9a +st3 -> USER.42 SHOWWINDOW
        DB 0e9h, 06dh, 005h, 0e9h, 06ah, 005h, 0e9h, 067h, 005h, 0c4h ; 0x17b6
        DB 05eh, 006h, 026h, 08bh, 047h, 008h, 005h, 00ch, 000h, 026h, 0ffh, 077h, 00ah, 050h, 0c4h, 05eh ; 0x17c0
        DB 006h, 026h, 08bh, 047h, 008h, 005h, 00ah, 000h, 026h, 0ffh, 077h, 00ah, 050h, 0c4h, 05eh, 006h ; 0x17d0
        DB 026h, 08bh, 047h, 008h, 005h, 008h, 000h, 026h, 0ffh, 077h, 00ah, 050h, 08bh, 046h, 0f0h, 005h ; 0x17e0
        DB 028h, 000h, 0ffh, 076h, 0f2h, 050h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 026h, 00eh, 0e8h, 09dh ; 0x17f0; e8 -> 0x009e cross-cell
        DB 0e8h, 083h, 0c4h, 006h, 052h, 050h, 00eh, 0e8h, 0f6h, 0e7h, 083h, 0c4h, 010h, 0e9h, 016h, 005h ; 0x1800; e8 -> 0x-237a cross-cell; e8 -> 0x0000 cross-cell
        DB 066h, 0c7h, 046h, 0f8h, 041h, 000h, 0a0h, 044h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 014h ; 0x1810
        DB 0a8h, 002h, 074h, 008h, 066h, 081h, 04eh, 0f8h, 000h, 000h, 001h, 000h, 0c4h, 05eh, 0f0h, 026h ; 0x1820
        DB 039h, 077h, 00ch, 074h, 00fh, 0c4h, 05eh, 0f0h, 026h, 08bh, 077h, 00ch, 066h, 081h, 04eh, 0f8h ; 0x1830
        DB 000h, 000h, 002h, 000h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 014h, 0a8h, 020h, 074h, 008h ; 0x1840
        DB 066h, 081h, 04eh, 0f8h, 008h, 008h, 000h, 000h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 014h ; 0x1850
        DB 0a8h, 010h, 074h, 005h, 066h, 083h, 04eh, 0f8h, 002h, 06ah, 000h, 06ah, 0ffh, 06ah, 000h, 06ah ; 0x1860
        DB 000h, 016h, 08dh, 046h, 0deh, 050h, 01eh, 068h, 0aeh, 02ch, 00eh, 0e8h, 0c8h, 0f2h, 083h, 0c4h ; 0x1870; e8 -> 0x0b46 cross-cell
        DB 010h, 01eh, 068h, 0b6h, 02ch, 066h, 06ah, 000h, 066h, 0ffh, 076h, 0f8h, 0c4h, 05eh, 0f0h, 026h ; 0x1880
        DB 0c4h, 05fh, 004h, 026h, 08bh, 047h, 00eh, 02bh, 046h, 0deh, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h ; 0x1890
        DB 05fh, 004h, 026h, 08bh, 047h, 010h, 02bh, 046h, 0e0h, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh ; 0x18a0
        DB 004h, 026h, 08bh, 047h, 012h, 003h, 046h, 0e2h, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h ; 0x18b0
        DB 026h, 08bh, 047h, 014h, 003h, 046h, 0e4h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h ; 0x18c0
        DB 0ffh, 037h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 00ah, 0ffh, 036h, 004h, 02dh, 066h, 06ah, 000h ; 0x18d0
        CALL    FAR PTR CREATEWINDOW              ; 0x0845 9a +st3 -> USER.41 CREATEWINDOW
        DB 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 089h, 007h, 0c4h ; 0x18e5
        DB 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 083h, 03fh, 000h, 074h, 04eh, 0c4h, 05eh, 0f0h, 026h ; 0x18f0
        DB 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 06ah, 030h, 0ffh, 036h, 006h, 02ch, 066h, 06ah, 000h ; 0x1900
        CALL    FAR PTR SENDMESSAGE               ; 0x0874 9a +st3 -> USER.111 SENDMESSAGE
        DB 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 06ah, 005h ; 0x1914
        CALL    FAR PTR SHOWWINDOW                ; 0x0885 9a +st3 -> USER.42 SHOWWINDOW
        DB 068h, 001h, 004h, 08bh, 046h, 0f0h, 005h, 028h, 000h, 0ffh, 076h ; 0x1925
        DB 0f2h, 050h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 026h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h ; 0x1930
        DB 026h, 0ffh, 037h, 00eh, 0e8h, 0ddh, 0f0h, 083h, 0c4h, 00ah, 0e9h, 0d9h, 003h, 066h, 0c7h, 046h ; 0x1940; e8 -> 0x0a24 cross-cell
        DB 0f8h, 003h, 002h, 0a0h, 044h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 014h, 0a8h, 002h, 074h ; 0x1950
        DB 008h, 066h, 081h, 04eh, 0f8h, 000h, 000h, 001h, 000h, 0c4h, 05eh, 0f0h, 026h, 039h, 077h, 00ch ; 0x1960
        DB 074h, 00fh, 0c4h, 05eh, 0f0h, 026h, 08bh, 077h, 00ch, 066h, 081h, 04eh, 0f8h, 000h, 000h, 002h ; 0x1970
        DB 000h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 014h, 0a8h, 010h, 074h, 008h, 066h, 081h, 04eh ; 0x1980
        DB 0f8h, 000h, 001h, 000h, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 016h, 08dh, 046h ; 0x1990
        DB 0deh, 050h, 01eh, 068h, 0beh, 02ch, 00eh, 0e8h, 09ch, 0f1h, 083h, 0c4h, 010h, 01eh, 068h, 0c7h ; 0x19a0; e8 -> 0x0b46 cross-cell
        DB 02ch, 066h, 06ah, 000h, 066h, 0ffh, 076h, 0f8h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h ; 0x19b0
        DB 08bh, 047h, 00eh, 02bh, 046h, 0deh, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh ; 0x19c0
        DB 047h, 010h, 02bh, 046h, 0e0h, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h ; 0x19d0
        DB 012h, 003h, 046h, 0e2h, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 014h ; 0x19e0
        DB 003h, 046h, 0e4h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 037h, 0c4h, 05eh ; 0x19f0
        DB 0f0h, 026h, 0ffh, 077h, 00ah, 0ffh, 036h, 004h, 02dh, 066h, 06ah, 000h ; 0x1a00
        CALL    FAR PTR CREATEWINDOW              ; 0x0971 9a +st3 -> USER.41 CREATEWINDOW
        DB 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 089h, 007h, 0c4h, 05eh, 0f0h, 026h, 0c4h ; 0x1a11
        DB 05fh, 004h, 026h, 083h, 03fh, 000h, 074h, 04eh, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h ; 0x1a20
        DB 0ffh, 037h, 06ah, 030h, 0ffh, 036h, 006h, 02ch, 066h, 06ah, 000h ; 0x1a30
        CALL    FAR PTR SENDMESSAGE               ; 0x09a0 9a +st3 -> USER.111 SENDMESSAGE
        DB 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 06ah, 005h ; 0x1a40
        CALL    FAR PTR SHOWWINDOW                ; 0x09b1 9a +st3 -> USER.42 SHOWWINDOW
        DB 068h, 003h, 004h, 08bh, 046h, 0f0h, 005h, 028h, 000h ; 0x1a51

; DEBT rows:
;   0x1241 st2 -> (25,0x0000)
;   0x1244 st5 -> (25,0x0000)

SEG34C  ENDS
        END
