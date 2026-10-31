; HA5A21AC.ASM - HH16.EXE ord-34 cell [0x1a5a,0x21ac) (1874 B of 11849; seg 34 gid 0x1108, census).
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
; zone md5 0c6aca985fc1f2f1798fe264c6c8e51c fixups 41 span 1874 B
; DEBT CLASSES: st3 -> (1,*) CRT x48, (11,*) x2, (17,*) x11, (19,*) x2, (20,*) x6, (21,*) x7, (22,*) x4, (25,*) x16, (29,*) x2, (31,*) x6, (37,*) x3, (4,*) x1, (IMP,*) x117 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no own publics this round); IMP:x117 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x2 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG34C group in both EXE RSPs target-offset order (this chain slots between the split PB3B pads (S43PB3C = SEG33C, S43PB3D = SEG35C; ticket 001-exe-w8, the S43PB3B split); DEF ordinal 34 by first appearance); WORD SEGDEF at the 0x1a5a start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell STARTS at a split-law point (the oversized fn continues from 0x1a5a; DB-verbatim).

        .286

        EXTRN   CREATEWINDOW:FAR
        EXTRN   DEBUGBREAK:FAR
        EXTRN   DELETEOBJECT:FAR
        EXTRN   DESTROYWINDOW:FAR
        EXTRN   DISPATCHMESSAGE:FAR
        EXTRN   GETMESSAGE:FAR
        EXTRN   GETTICKCOUNT:FAR
        EXTRN   ISDIALOGMESSAGE:FAR
        EXTRN   RELEASECAPTURE:FAR
        EXTRN   SENDMESSAGE:FAR
        EXTRN   SETFOCUS:FAR
        EXTRN   SETTIMER:FAR
        EXTRN   SHOWWINDOW:FAR
        EXTRN   TRANSLATEMESSAGE:FAR

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op17_0575$qnv:FAR
        EXTRN   @Op17_05af$qnv:FAR
        EXTRN   @Op17_05e7$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_1241$qnv:FAR
        EXTRN   @Op22_060b$qnv:FAR
        EXTRN   @Op25_1450$qnv:FAR
        EXTRN   @Op29_0bd2$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op4_14d8$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op34_1fa4$qnv
        PUBLIC  @Op34_2124$qnv
SEG34C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG34C

        DB 0ffh, 076h, 0f2h, 050h, 0c4h, 05eh          ; 0x1a5a
        DB 0f0h, 026h, 0ffh, 077h, 026h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 00eh ; 0x1a60
        DB 0e8h, 0b1h, 0efh, 083h, 0c4h, 00ah, 0e9h, 0adh, 002h, 0e9h, 0aah, 002h, 0e9h, 0a7h, 002h, 066h ; 0x1a70; e8 -> 0x0a24 cross-cell
        DB 0c7h, 046h, 0f8h, 080h, 000h, 000h, 044h, 0c4h, 05eh, 0f0h, 026h, 039h, 077h, 00ch, 074h, 00fh ; 0x1a80
        DB 0c4h, 05eh, 0f0h, 026h, 08bh, 077h, 00ch, 066h, 081h, 04eh, 0f8h, 000h, 000h, 002h, 000h, 0c4h ; 0x1a90
        DB 05eh, 0f0h, 066h, 026h, 08bh, 047h, 014h, 0f6h, 0c4h, 004h, 074h, 002h, 0ebh, 028h, 0c4h, 05eh ; 0x1aa0
        DB 0f0h, 066h, 026h, 08bh, 047h, 014h, 0f6h, 0c4h, 002h, 074h, 007h, 066h, 083h, 04eh, 0f8h, 002h ; 0x1ab0
        DB 0ebh, 019h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 014h, 0f6h, 0c4h, 001h, 074h, 007h, 066h ; 0x1ac0
        DB 083h, 04eh, 0f8h, 001h, 0ebh, 005h, 066h, 083h, 04eh, 0f8h, 000h, 06ah, 000h, 06ah, 0fdh, 06ah ; 0x1ad0
        DB 0ffh, 06ah, 0fdh, 016h, 08dh, 046h, 0deh, 050h, 01eh, 068h, 0e8h, 033h, 00eh, 0e8h, 056h, 0f0h ; 0x1ae0; e8 -> 0x2920 cross-cell; e8 -> 0x0b46 cross-cell
        DB 083h, 0c4h, 010h, 01eh, 068h, 0edh, 033h, 08bh, 046h, 0f0h, 005h, 028h, 000h, 0ffh, 076h, 0f2h ; 0x1af0
        DB 050h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 026h, 00eh, 0e8h, 092h, 0e5h, 083h, 0c4h, 006h, 052h ; 0x1b00; e8 -> 0x009e cross-cell
        DB 050h, 066h, 0ffh, 076h, 0f8h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 00eh ; 0x1b10
        DB 02bh, 046h, 0deh, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 010h, 02bh ; 0x1b20
        DB 046h, 0e0h, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 012h, 003h, 046h ; 0x1b30
        DB 0e2h, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 014h, 003h, 046h, 0e4h ; 0x1b40
        DB 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 037h, 0c4h, 05eh, 0f0h, 026h, 0ffh ; 0x1b50
        DB 077h, 00ah, 0ffh, 036h, 01ch, 034h, 066h, 06ah, 000h ; 0x1b60
        CALL    FAR PTR CREATEWINDOW              ; 0x0110 9a +st3 -> USER.41 CREATEWINDOW
        DB 0c4h, 05eh                                  ; 0x1b6e
        DB 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 089h, 007h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h ; 0x1b70
        DB 083h, 03fh, 000h, 074h, 029h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 06ah ; 0x1b80
        DB 030h, 0ffh, 036h, 01eh, 033h, 066h, 06ah, 000h ; 0x1b90
        CALL    FAR PTR SENDMESSAGE               ; 0x013f 9a +st3 -> USER.111 SENDMESSAGE
        DB 0c4h, 05eh, 0f0h                            ; 0x1b9d
        DB 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 06ah, 005h ; 0x1ba0
        CALL    FAR PTR SHOWWINDOW                ; 0x0150 9a +st3 -> USER.42 SHOWWINDOW
        DB 0e9h, 075h                                  ; 0x1bae
        DB 001h, 066h, 0c7h, 046h, 0f8h, 000h, 000h, 080h, 044h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h ; 0x1bb0
        DB 014h, 0a8h, 002h, 074h, 008h, 066h, 081h, 04eh, 0f8h, 000h, 000h, 001h, 000h, 0c4h, 05eh, 0f0h ; 0x1bc0
        DB 026h, 039h, 077h, 00ch, 074h, 00fh, 0c4h, 05eh, 0f0h, 026h, 08bh, 077h, 00ch, 066h, 081h, 04eh ; 0x1bd0
        DB 0f8h, 000h, 000h, 002h, 000h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 014h, 0f6h, 0c4h, 004h ; 0x1be0
        DB 074h, 002h, 0ebh, 028h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 014h, 0f6h, 0c4h, 002h, 074h ; 0x1bf0
        DB 007h, 066h, 083h, 04eh, 0f8h, 002h, 0ebh, 019h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 014h ; 0x1c00
        DB 0f6h, 0c4h, 001h, 074h, 007h, 066h, 083h, 04eh, 0f8h, 001h, 0ebh, 005h, 066h, 083h, 04eh, 0f8h ; 0x1c10
        DB 000h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 014h, 0a8h, 020h, 074h, 007h, 066h, 083h, 04eh ; 0x1c20
        DB 0f8h, 044h, 0ebh, 008h, 066h, 081h, 04eh, 0f8h, 080h, 000h, 000h, 000h, 0c4h, 05eh, 0f0h, 066h ; 0x1c30
        DB 026h, 08bh, 047h, 014h, 0a8h, 080h, 074h, 005h, 066h, 083h, 04eh, 0f8h, 020h, 06ah, 006h, 06ah ; 0x1c40
        DB 007h, 06ah, 005h, 06ah, 003h, 016h, 08dh, 046h, 0deh, 050h, 01eh, 068h, 0f4h, 033h, 00eh, 0e8h ; 0x1c50; e8 -> 0x0b46 cross-cell
        DB 0e4h, 0eeh, 083h, 0c4h, 010h, 01eh, 068h, 0f9h, 033h, 08bh, 046h, 0f0h, 005h, 028h, 000h, 0ffh ; 0x1c60
        DB 076h, 0f2h, 050h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 026h, 00eh, 0e8h, 020h, 0e4h, 083h, 0c4h ; 0x1c70; e8 -> 0x009e cross-cell
        DB 006h, 052h, 050h, 066h, 0ffh, 076h, 0f8h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh ; 0x1c80
        DB 047h, 00eh, 02bh, 046h, 0deh, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h ; 0x1c90
        DB 010h, 02bh, 046h, 0e0h, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 012h ; 0x1ca0
        DB 003h, 046h, 0e2h, 050h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 014h, 003h ; 0x1cb0
        DB 046h, 0e4h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 037h, 0c4h, 05eh, 0f0h ; 0x1cc0
        DB 026h, 0ffh, 077h, 00ah, 0ffh, 036h, 01ch, 034h, 066h, 06ah, 000h ; 0x1cd0
        CALL    FAR PTR CREATEWINDOW              ; 0x0282 9a +st3 -> USER.41 CREATEWINDOW
        DB 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 089h, 007h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh ; 0x1ce0
        DB 004h, 026h, 083h, 03fh, 000h, 074h, 029h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh ; 0x1cf0
        DB 037h, 06ah, 030h, 0ffh, 036h, 01eh, 033h, 066h, 06ah, 000h ; 0x1d00
        CALL    FAR PTR SENDMESSAGE               ; 0x02b1 9a +st3 -> USER.111 SENDMESSAGE
        DB 0c4h                                        ; 0x1d0f
        DB 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 06ah, 005h ; 0x1d10
        CALL    FAR PTR SHOWWINDOW                ; 0x02c2 9a +st3 -> USER.42 SHOWWINDOW
        DB 0ebh, 004h, 0ebh, 002h, 0ebh, 000h, 083h, 07eh, 0ech, 000h, 075h, 026h, 0c4h, 05eh, 0f0h, 026h ; 0x1d20
        DB 0c4h, 05fh, 004h, 026h, 083h, 03fh, 000h, 074h, 019h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h ; 0x1d30
        DB 014h, 0a8h, 002h, 074h, 00dh, 0c4h, 05eh, 0f0h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 007h, 089h ; 0x1d40
        DB 046h, 0ech, 0ffh, 046h, 0fch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 026h, 08bh, 047h, 004h ; 0x1d50
        DB 03bh, 046h, 0fch, 00fh, 08fh, 0fbh, 0f2h, 083h, 07eh, 0eeh, 000h, 00fh, 084h, 08eh, 001h, 0ffh ; 0x1d60
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x1d70
        CALL    FAR PTR @Op17_0575$qnv            ; 0x031c 9a +st3 -> (17,0x0575) X2942
        DB 083h, 0c4h, 004h, 00bh, 0c0h, 00fh          ; 0x1d7a
        DB 084h, 049h, 001h, 0ffh, 036h, 006h, 033h, 06ah, 005h ; 0x1d80
        CALL    FAR PTR SHOWWINDOW                ; 0x0330 9a +st3 -> USER.42 SHOWWINDOW
        CALL    FAR PTR RELEASECAPTURE            ; 0x0335 9a +st3 -> USER.19 RELEASECAPTURE
        DB 0ffh, 036h, 006h, 033h, 06ah, 063h, 06ah, 06eh, 066h, 06ah, 000h ; 0x1d93
        CALL    FAR PTR SETTIMER                  ; 0x0345 9a +st3 -> USER.10 SETTIMER
        DB 03dh, 063h, 000h, 074h, 012h, 06ah, 000h, 01eh, 068h, 013h, 034h, 01eh, 068h ; 0x1da3
        DB 0feh, 033h                                  ; 0x1db0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x1db2 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah                            ; 0x1db7
        CALL    FAR PTR @Op21_1241$qnv                 ; 0x1dba 9a +st3 -> (21,0x1241) EMITTED
        DB 08bh                                        ; 0x1dbf
        DB 0f8h, 083h, 07eh, 0ech, 000h, 074h, 008h, 0ffh, 076h, 0ech ; 0x1dc0
        CALL    FAR PTR SETFOCUS                  ; 0x0371 9a +st3 -> USER.22 SETFOCUS
        CALL    FAR PTR GETTICKCOUNT              ; 0x0376 9a +st3 -> USER.13 GETTICKCOUNT
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 083h, 0c0h ; 0x1dd4
        DB 06eh, 066h, 089h, 046h, 0cah, 0e9h, 0d3h, 000h, 016h, 08dh, 046h, 0a4h, 050h, 06ah, 000h, 06ah ; 0x1de0
        DB 000h, 06ah, 000h                            ; 0x1df0
        CALL    FAR PTR GETMESSAGE                ; 0x039a 9a +st3 -> USER.108 GETMESSAGE
        DB 00bh, 0c0h, 00fh, 084h, 0bdh, 000h, 0ffh, 076h ; 0x1df8
        DB 0eeh, 0ffh, 076h, 0a4h, 00eh, 0e8h, 07ah, 0edh, 083h, 0c4h, 004h, 00ah, 0c0h, 075h, 03bh, 057h ; 0x1e00; e8 -> 0x0b82 cross-cell
        DB 0ffh, 076h, 0a4h, 00eh, 0e8h, 06bh, 0edh, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 02ch, 081h, 07eh ; 0x1e10; e8 -> 0x0b82 cross-cell
        DB 0a6h, 000h, 001h, 072h, 007h, 081h, 07eh, 0a6h, 008h, 001h, 076h, 01ch, 081h, 07eh, 0a6h, 000h ; 0x1e20
        DB 002h, 072h, 007h, 081h, 07eh, 0a6h, 009h, 002h, 076h, 00eh, 081h, 07eh, 0a6h, 0a0h, 000h, 072h ; 0x1e30
        DB 009h, 081h, 07eh, 0a6h, 0a9h, 000h, 077h, 002h, 0ebh, 071h, 0ffh, 036h, 006h, 033h, 016h, 08dh ; 0x1e40
        DB 046h, 0a4h, 050h                            ; 0x1e50
        CALL    FAR PTR ISDIALOGMESSAGE           ; 0x03fa 9a +st3 -> USER.90 ISDIALOGMESSAGE
        DB 00bh, 0c0h, 075h, 014h, 016h, 08dh, 046h, 0a4h ; 0x1e58
        DB 050h                                        ; 0x1e60
        CALL    FAR PTR TRANSLATEMESSAGE          ; 0x0408 9a +st3 -> USER.113 TRANSLATEMESSAGE
        DB 016h, 08dh, 046h, 0a4h, 050h                ; 0x1e66
        CALL    FAR PTR DISPATCHMESSAGE           ; 0x0412 9a +st3 -> USER.114 DISPATCHMESSAGE
        DB 0ebh, 049h                                  ; 0x1e70
        CALL    FAR PTR GETTICKCOUNT              ; 0x0419 9a +st3 -> USER.13 GETTICKCOUNT
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h ; 0x1e77
        DB 066h, 083h, 0c0h, 06eh, 066h, 089h, 046h, 0cah ; 0x1e80
        CALL    FAR PTR @Op29_0bd2$qnv            ; 0x042f 9a +st3 -> (29,0x0bd2) X2942
        DB 0c4h, 05eh, 006h                            ; 0x1e8d
        DB 026h, 0c7h, 047h, 024h, 004h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 022h, 063h, 000h, 0c4h ; 0x1e90
        DB 05eh, 006h, 026h, 0ffh, 077h, 024h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 0ffh, 076h, 008h ; 0x1ea0
        DB 0ffh, 076h, 006h                            ; 0x1eb0
        CALL    FAR PTR @Op17_05af$qnv            ; 0x045a 9a +st3 -> (17,0x05af) X2942
        DB 083h, 0c4h, 008h, 083h, 03eh, 006h, 033h, 000h ; 0x1eb8
        DB 00fh, 085h, 024h, 0ffh, 0c6h, 046h, 0e7h, 001h, 0ebh, 033h, 0ebh, 031h, 0c4h, 05eh, 006h, 026h ; 0x1ec0
        DB 0c4h, 05fh, 008h, 026h, 0ffh, 037h          ; 0x1ed0
        CALL    FAR PTR DESTROYWINDOW             ; 0x047d 9a +st3 -> USER.53 DESTROYWINDOW
        DB 0c4h, 05eh, 006h, 026h, 0c4h                ; 0x1edb
        DB 05fh, 008h, 026h, 0ffh, 077h, 002h          ; 0x1ee0
        CALL    FAR PTR DESTROYWINDOW             ; 0x048d 9a +st3 -> USER.53 DESTROYWINDOW
        DB 0c4h, 05eh, 006h, 026h, 0c4h                ; 0x1eeb
        DB 05fh, 008h, 026h, 0c7h, 007h, 000h, 000h, 0c7h, 006h, 006h, 033h, 000h, 000h, 08ah, 046h, 0e7h ; 0x1ef0
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 007h, 013h, 026h, 01dh, 026h, 01dh, 026h ; 0x1f00
        DB 01dh, 026h, 01dh, 026h, 01dh, 026h, 01dh, 026h, 01dh, 026h, 01dh, 00ah, 013h, 03dh, 015h, 07bh ; 0x1f10
        DB 016h, 0b9h, 017h, 0bch, 017h, 0bfh, 017h, 010h, 018h, 04dh, 019h, 079h, 01ah, 07ch, 01ah, 07fh ; 0x1f20
        DB 01ah, 0b1h, 01bh, 022h, 01dh, 024h, 01dh, 022h, 011h ; 0x1f30
FN1f39:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1f39
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h          ; 0x1f40
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x04ed 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 0c4h, 05eh, 006h, 066h                ; 0x1f4b
        DB 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0f6h, 033h, 0f6h, 0ebh, 033h, 066h, 08bh, 046h, 0f6h ; 0x1f50
        DB 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 005h, 002h, 000h, 001h, 046h, 0f6h ; 0x1f60
        DB 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 004h, 000h, 074h, 013h, 0c4h, 05eh, 0fah, 026h, 0ffh ; 0x1f70
        DB 077h, 006h, 026h, 0ffh, 077h, 004h          ; 0x1f80
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x1f86 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 046h, 0c4h                ; 0x1f8b
        DB 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 026h, 039h, 077h, 004h, 07fh, 0c0h, 05eh, 08dh, 066h, 0feh ; 0x1f90
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1fa0
@Op34_1fa4$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x1fa4)
FN1fa4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah ; 0x1fa4
        DB 000h                                        ; 0x1fb0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0558 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h, 0c6h, 046h, 0f5h, 000h, 066h, 06ah ; 0x1fb6
        DB 028h                                        ; 0x1fc0
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x1fc1 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x1fc6
        DB 083h, 07eh, 0fah, 000h, 00fh, 084h, 041h, 001h, 066h, 06ah, 016h ; 0x1fd0
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x1fdb 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0fah, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h, 0c4h, 05eh ; 0x1fe0
        DB 0fah, 066h, 026h, 083h, 07fh, 008h, 000h, 00fh, 084h, 008h, 001h, 0c4h, 05eh, 0fah, 066h, 026h ; 0x1ff0
        DB 0c7h, 007h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0fah, 026h, 089h, 077h, 020h, 0c4h, 05eh, 0fah ; 0x2000
        DB 08bh, 046h, 008h, 026h, 089h, 047h, 014h, 0c4h, 05eh, 0fah, 08bh, 046h, 00ah, 026h, 089h, 047h ; 0x2010
        DB 016h, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 022h, 000h, 000h, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h ; 0x2020
        DB 026h, 000h, 000h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 008h, 026h, 0c7h, 047h, 008h, 000h, 000h ; 0x2030
        DB 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 008h, 026h, 0c7h, 007h, 000h, 000h, 056h, 066h, 068h, 042h ; 0x2040
        DB 04ch, 054h, 064h                            ; 0x2050
        CALL    FAR PTR @Op4_14d8$qnv                  ; 0x2053 9a +st3 -> (4,0x14d8) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0f8h, 089h, 046h ; 0x2058
        DB 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 00fh, 084h, 08dh, 000h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh ; 0x2060
        DB 007h, 0c4h, 05eh, 0fah, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 00ch ; 0x2070
        DB 026h, 081h, 07fh, 004h, 0ffh, 000h, 07eh, 015h ; 0x2080
        CALL    FAR PTR DEBUGBREAK                ; 0x062f 9a +st3 -> KERNEL.203 DEBUGBREAK
        DB 0ffh, 076h, 0f8h                            ; 0x208d
        DB 0ffh, 076h, 0f6h                            ; 0x2090
        CALL    FAR PTR @Op25_1450$qnv                 ; 0x2093 9a +st3 -> (25,0x1450) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 05ah, 0c4h, 05eh, 0fah ; 0x2098
        DB 026h, 08bh, 047h, 00eh, 026h, 08bh, 057h, 00ch, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 00ch, 026h ; 0x20a0
        DB 003h, 057h, 002h, 083h, 0c2h, 004h, 0c4h, 05eh, 0fah, 026h, 089h, 047h, 012h, 026h, 089h, 057h ; 0x20b0
        DB 010h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0f2h, 0eah, 083h, 0c4h, 004h, 088h, 046h ; 0x20c0; e8 -> 0x0bbd cross-cell
        DB 0f5h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 05eh, 0feh, 083h, 0c4h, 004h, 0ffh, 076h ; 0x20d0; e8 -> 0x1f39 intra-cell
        DB 0f8h, 0ffh, 076h, 0f6h                      ; 0x20e0
        CALL    FAR PTR @Op25_1450$qnv                 ; 0x20e4 9a +st3 -> (25,0x1450) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x20e9
        CALL    FAR PTR @Op21_1241$qnv                 ; 0x20ec 9a +st3 -> (21,0x1241) EMITTED
        DB 050h                                        ; 0x20f1
        CALL    FAR PTR SETFOCUS                  ; 0x0699 9a +st3 -> USER.22 SETFOCUS
        DB 0c4h, 05eh, 0fah, 066h, 026h, 0c7h, 047h, 00ch, 000h ; 0x20f7
        DB 000h, 000h, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2100
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x2109 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h                                  ; 0x210e
        DB 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 08ah, 046h, 0f5h, 05eh, 08dh, 066h, 0feh ; 0x2110
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x2120
@Op34_2124$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x2124)
FN2124:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2124
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x06d7 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 037h, 06ah ; 0x2135
        DB 000h                                        ; 0x2140
        CALL    FAR PTR SHOWWINDOW                ; 0x06e8 9a +st3 -> USER.42 SHOWWINDOW
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h ; 0x2146
        DB 002h                                        ; 0x2150
        CALL    FAR PTR DESTROYWINDOW             ; 0x06f8 9a +st3 -> USER.53 DESTROYWINDOW
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0c7h, 047h ; 0x2156
        DB 002h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x2160
        CALL    FAR PTR @Op17_05e7$qnv            ; 0x0710 9a +st3 -> (17,0x05e7) X2942
        DB 083h, 0c4h                                  ; 0x216e
        DB 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 037h ; 0x2170
        CALL    FAR PTR DESTROYWINDOW             ; 0x0722 9a +st3 -> USER.53 DESTROYWINDOW
        DB 0c7h, 006h, 006h, 033h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0c7h, 007h ; 0x2180
        DB 000h, 000h, 083h, 03eh, 01eh, 033h, 000h, 074h, 009h, 0ffh, 036h, 01eh, 033h ; 0x2190
        CALL    FAR PTR DELETEOBJECT              ; 0x0744 9a +st3 -> GDI.69 DELETEOBJECT
        DB 0c7h, 006h, 01eh, 033h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x21a2

SEG34C  ENDS
        END
