; U1AC26CF.ASM - UNLOCK.EXE ord-34 cell [0x21ac,0x26cf) (1315 B of 11849; seg 34 gid 0x1108, census).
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
; zone md5 a9602b7dd39c76e5efacc02566972102 fixups 30 span 1315 B
; DEBT CLASSES: st3 -> (1,*) CRT x48, (11,*) x2, (17,*) x11, (19,*) x2, (20,*) x6, (21,*) x7, (22,*) x4, (25,*) x16, (29,*) x2, (31,*) x6, (37,*) x3, (4,*) x1, (IMP,*) x117 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no own publics this round); IMP:x117 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x2 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG34C group in both EXE RSPs target-offset order (this chain slots between the split PB3B pads (S43PB3C = SEG33C, S43PB3D = SEG35C; ticket 001-exe-w8, the S43PB3B split); DEF ordinal 34 by first appearance); WORD SEGDEF at the 0x21ac start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   ENABLEWINDOW:FAR
        EXTRN   ISWINDOWENABLED:FAR
        EXTRN   SENDMESSAGE:FAR

        EXTRN   @Op1_15dc$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op25_07e9$qnv:FAR
        EXTRN   @Op25_085c$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op34_21ac$qnv
        PUBLIC  @Op34_25af$qnv
        PUBLIC  @Op34_246e$qnv
        PUBLIC  @Op34_22fd$qnv
        PUBLIC  @Op34_22bf$qnv
        PUBLIC  @Op34_2228$qnv
SEG34C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG34C

@Op34_21ac$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x21ac)
FN21ac:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x21ac
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x21b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 0c6h, 046h                                  ; 0x21be
        DB 0f9h, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0d2h, 0dfh, 083h ; 0x21c0; e8 -> 0x01a1 cross-cell
        DB 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 00eh, 03dh ; 0x21d0
        DB 00ch, 000h, 074h, 00ch, 03dh, 00dh, 000h, 074h, 007h, 03dh, 00eh, 000h, 074h, 002h, 0ebh, 02ch ; 0x21e0
        DB 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 068h, 000h, 004h, 06ah, 000h, 066h ; 0x21f0
        DB 06ah, 000h                                  ; 0x2200
        CALL    FAR PTR SENDMESSAGE               ; 0x0057 9a +st3 -> USER.111 SENDMESSAGE
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h ; 0x2207
        DB 066h, 083h, 0f8h, 001h, 075h, 004h, 0c6h, 046h, 0f9h, 001h, 0ebh, 002h, 0ebh, 000h, 08ah, 046h ; 0x2210
        DB 0f9h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2220
@Op34_2228$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x2228)
FN2228:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x2228
        DB 08eh, 0d8h, 0b8h, 006h, 000h                ; 0x2230
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x008a 9a +st3 -> (1,0x41cb) X2942
        DB 0c6h, 046h, 0f9h, 000h, 0ffh, 076h          ; 0x223a
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 056h, 0dfh, 083h, 0c4h, 006h, 089h, 056h ; 0x2240; e8 -> 0x01a1 cross-cell
        DB 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 00eh, 03dh, 00ch, 000h, 074h, 00ch ; 0x2250
        DB 03dh, 00dh, 000h, 074h, 007h, 03dh, 00eh, 000h, 074h, 002h, 0ebh, 047h, 0c4h, 05eh, 0fah, 026h ; 0x2260
        DB 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 068h, 000h, 004h, 06ah, 000h, 066h, 06ah, 000h ; 0x2270
        CALL    FAR PTR SENDMESSAGE               ; 0x00d3 9a +st3 -> USER.111 SENDMESSAGE
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 083h, 0f8h, 001h ; 0x2283
        DB 075h, 004h, 0c6h, 046h, 0f9h, 001h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h ; 0x2290
        DB 068h, 001h, 004h, 08ah, 046h, 00ch, 0b4h, 000h, 050h, 066h, 06ah, 000h ; 0x22a0
        CALL    FAR PTR SENDMESSAGE               ; 0x0101 9a +st3 -> USER.111 SENDMESSAGE
        DB 0ebh, 002h, 0ebh, 000h, 08ah, 046h, 0f9h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x22b1
@Op34_22bf$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x22bf)
FN22bf:
        DB 08ch                                        ; 0x22bf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x22c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0121 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c3h, 0deh, 083h, 0c4h ; 0x22d1; e8 -> 0x01a1 cross-cell
        DB 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh ; 0x22e0
        DB 037h                                        ; 0x22f0
        CALL    FAR PTR ISWINDOWENABLED           ; 0x0146 9a +st3 -> USER.35 ISWINDOWENABLED
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x22f6
@Op34_22fd$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x22fd)
FN22fd:
        DB 08ch, 0d0h, 090h                            ; 0x22fd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x2300
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x015f 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh                                        ; 0x230f
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 085h, 0deh, 083h, 0c4h, 006h, 089h ; 0x2310; e8 -> 0x01a1 cross-cell
        DB 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h ; 0x2320
        CALL    FAR PTR ISWINDOWENABLED           ; 0x0184 9a +st3 -> USER.35 ISWINDOWENABLED
        DB 088h, 046h, 0f9h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh ; 0x2334
        DB 037h, 08ah, 046h, 00ch, 0b4h, 000h, 050h    ; 0x2340
        CALL    FAR PTR ENABLEWINDOW              ; 0x019c 9a +st3 -> USER.34 ENABLEWINDOW
        DB 08ah, 046h, 0f9h, 08dh                      ; 0x234c
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x2350
FN2356:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x2356
        DB 0b8h, 004h, 000h                            ; 0x2360
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01b8 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 033h, 0f6h, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x2368
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 029h, 0deh, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h ; 0x2370; e8 -> 0x01a1 cross-cell
        DB 0fah, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 00eh, 03dh, 00ch, 000h, 074h, 00ch, 03dh, 00dh, 000h ; 0x2380
        DB 074h, 007h, 03dh, 00eh, 000h, 074h, 002h, 0ebh, 02bh, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h ; 0x2390
        DB 026h, 0ffh, 037h, 068h, 000h, 004h, 06ah, 000h, 066h, 06ah, 000h ; 0x23a0
        CALL    FAR PTR SENDMESSAGE               ; 0x0200 9a +st3 -> USER.111 SENDMESSAGE
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 083h, 0f8h, 001h, 075h, 003h, 0beh ; 0x23b0
        DB 000h, 080h, 0ebh, 002h, 0ebh, 000h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x23c0
FN23d0:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x23d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0232 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 033h, 0f6h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x23e2; e8 -> 0x01a1 cross-cell
        DB 0afh, 0ddh, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 08bh ; 0x23f0
        DB 047h, 00eh, 03dh, 00ch, 000h, 074h, 00ch, 03dh, 00dh, 000h, 074h, 007h, 03dh, 00eh, 000h, 074h ; 0x2400
        DB 002h, 0ebh, 04fh, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 068h, 000h, 004h ; 0x2410
        DB 06ah, 000h, 066h, 06ah, 000h                ; 0x2420
        CALL    FAR PTR SENDMESSAGE               ; 0x027a 9a +st3 -> USER.111 SENDMESSAGE
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh          ; 0x242a
        DB 0ach, 0d0h, 010h, 066h, 083h, 0f8h, 001h, 075h, 003h, 0beh, 000h, 080h, 0c4h, 05eh, 0fah, 026h ; 0x2430
        DB 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 068h, 001h, 004h, 0f7h, 046h, 00ch, 000h, 080h, 074h, 005h ; 0x2440
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 066h, 06ah, 000h ; 0x2450
        CALL    FAR PTR SENDMESSAGE               ; 0x02b0 9a +st3 -> USER.111 SENDMESSAGE
        DB 0ebh, 002h, 0ebh, 000h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2460
@Op34_246e$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x246e)
FN246e:
        DB 08ch, 0d0h                                  ; 0x246e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x2470
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02d0 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 0beh, 0ffh, 0ffh, 0bfh, 0ffh, 0ffh, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x2480
        DB 006h, 00eh, 0e8h, 00ch, 0ddh, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh ; 0x2490; e8 -> 0x01a1 cross-cell
        DB 0fah, 026h, 08bh, 05fh, 00eh, 083h, 0ebh, 00ch, 083h, 0fbh, 00eh, 00fh, 087h, 0d5h, 000h, 003h ; 0x24a0
        DB 0dbh, 02eh, 0ffh, 0a7h, 091h, 025h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 014h, 0a8h, 020h ; 0x24b0
        DB 075h, 019h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 068h, 009h, 004h, 06ah ; 0x24c0
        DB 000h, 066h, 06ah, 000h                      ; 0x24d0
        CALL    FAR PTR SENDMESSAGE               ; 0x0329 9a +st3 -> USER.111 SENDMESSAGE
        DB 08bh, 0f8h, 00bh, 0ffh, 07ch, 03eh, 0c4h    ; 0x24d9
        DB 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 068h, 00bh, 004h, 057h, 066h, 06ah, 000h ; 0x24e0
        CALL    FAR PTR SENDMESSAGE               ; 0x0345 9a +st3 -> USER.111 SENDMESSAGE
        DB 08bh, 0f0h, 08dh, 044h, 001h, 03bh, 046h, 010h, 07dh, 01bh, 0c4h ; 0x24f5
        DB 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 068h, 00ah, 004h, 057h, 066h, 0ffh, 076h ; 0x2500
        DB 00ch                                        ; 0x2510
        CALL    FAR PTR SENDMESSAGE               ; 0x0366 9a +st3 -> USER.111 SENDMESSAGE
        DB 08bh, 0f0h, 0ebh, 003h, 0beh, 0ffh, 0ffh, 0ebh, 067h, 0c4h ; 0x2516
        DB 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 06ah, 00dh, 0ffh, 076h, 010h, 066h, 0ffh ; 0x2520
        DB 076h, 00ch                                  ; 0x2530
        CALL    FAR PTR SENDMESSAGE               ; 0x0387 9a +st3 -> USER.111 SENDMESSAGE
        DB 08bh, 0f0h, 0ebh, 04bh, 0c4h, 05eh, 0fah, 026h, 0c4h ; 0x2537
        DB 05fh, 004h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h ; 0x2540
        CALL    FAR PTR @Op25_085c$qnv            ; 0x039f 9a +st3 -> (25,0x085c) X2942
        DB 083h                                        ; 0x254f
        DB 0c4h, 004h, 08bh, 0f8h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 057h, 0c4h, 05eh, 0fah, 026h, 0c4h ; 0x2550
        DB 05fh, 004h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h ; 0x2560
        CALL    FAR PTR @Op25_07e9$qnv            ; 0x03bf 9a +st3 -> (25,0x07e9) X2942
        DB 083h                                        ; 0x256f
        DB 0c4h, 00ah, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x2570
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x03cd 9a +st3 -> (1,0x15dc) X2942
        DB 083h, 0c4h, 004h                            ; 0x257d
        DB 08bh, 0f0h, 0ebh, 002h, 0ebh, 000h, 08bh, 0c6h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x2580
        DB 0cbh, 01fh, 025h, 01fh, 025h, 01fh, 025h, 084h, 025h, 084h, 025h, 084h, 025h, 0b6h, 024h, 084h ; 0x2590
        DB 025h, 084h, 025h, 084h, 025h, 01fh, 025h, 01fh, 025h, 084h, 025h, 084h, 025h, 03bh, 025h ; 0x25a0
@Op34_25af$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x25af)
FN25af:
        DB 08ch                                        ; 0x25af
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 001h ; 0x25b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0411 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 0bfh, 0ffh, 0ffh, 0beh, 0ffh, 0ffh, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x25c1
        DB 076h, 006h, 00eh, 0e8h, 0cbh, 0dbh, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h ; 0x25d0; e8 -> 0x01a1 cross-cell
        DB 05eh, 0fah, 026h, 08bh, 05fh, 00eh, 083h, 0ebh, 00ch, 083h, 0fbh, 00eh, 00fh, 087h, 0b4h, 000h ; 0x25e0
        DB 003h, 0dbh, 02eh, 0ffh, 0a7h, 0b1h, 026h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 014h, 0a8h ; 0x25f0
        DB 020h, 075h, 019h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 068h, 009h, 004h ; 0x2600
        DB 06ah, 000h, 066h, 06ah, 000h                ; 0x2610
        CALL    FAR PTR SENDMESSAGE               ; 0x046a 9a +st3 -> USER.111 SENDMESSAGE
        DB 08bh, 0f0h, 00bh, 0f6h, 07ch, 018h          ; 0x261a
        DB 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 068h, 00bh, 004h, 056h, 066h, 06ah ; 0x2620
        DB 000h                                        ; 0x2630
        CALL    FAR PTR SENDMESSAGE               ; 0x0486 9a +st3 -> USER.111 SENDMESSAGE
        DB 08bh, 0f8h, 0ebh, 06ch, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh ; 0x2636
        DB 004h, 026h, 0ffh, 037h, 06ah, 00eh, 06ah, 000h, 066h, 06ah, 000h ; 0x2640
        CALL    FAR PTR SENDMESSAGE               ; 0x04a0 9a +st3 -> USER.111 SENDMESSAGE
        DB 08bh, 0f8h, 0ebh, 052h, 0c6h, 086h, 0fah, 0feh, 000h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h ; 0x2650
        DB 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h ; 0x2660
        CALL    FAR PTR @Op25_085c$qnv            ; 0x04bd 9a +st3 -> (25,0x085c) X2942
        DB 083h, 0c4h, 004h                            ; 0x266d
        DB 08bh, 0f0h, 016h, 08dh, 086h, 0fah, 0feh, 050h, 056h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h ; 0x2670
        DB 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h ; 0x2680
        CALL    FAR PTR @Op25_07e9$qnv            ; 0x04dd 9a +st3 -> (25,0x07e9) X2942
        DB 083h, 0c4h, 00ah                            ; 0x268d
        DB 016h, 08dh, 086h, 0fah, 0feh, 050h          ; 0x2690
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x04eb 9a +st3 -> (1,0x15dc) X2942
        DB 083h, 0c4h, 004h, 08bh, 0f8h                ; 0x269b
        DB 0ebh, 004h, 0ebh, 002h, 0ebh, 000h, 08bh, 0c7h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x26a0
        DB 0cbh, 03ah, 026h, 03ah, 026h, 03ah, 026h, 0a4h, 026h, 0a4h, 026h, 0a4h, 026h, 0f7h, 025h, 0a4h ; 0x26b0
        DB 026h, 0a4h, 026h, 0a4h, 026h, 03ah, 026h, 03ah, 026h, 0a4h, 026h, 0a4h, 026h, 054h, 026h ; 0x26c0

SEG34C  ENDS
        END
