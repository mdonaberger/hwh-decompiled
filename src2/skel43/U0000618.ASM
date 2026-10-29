; U0000618.ASM - UNLOCK.EXE ord-34 cell [0x0000,0x0618) (1560 B of 11849; seg 34 gid 0x1108, census).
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
; zone md5 6fef039546e3dc3571b893c75231d6f0 fixups 21 span 1560 B
; DEBT CLASSES: st3 -> (1,*) CRT x48, (11,*) x2, (17,*) x11, (19,*) x2, (20,*) x6, (21,*) x7, (22,*) x4, (25,*) x16, (29,*) x2, (31,*) x6, (37,*) x3, (4,*) x1, (IMP,*) x117 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no own publics this round); IMP:x117 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x2 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG34C group in both EXE RSPs target-offset order (this chain slots between the split PB3B pads (S43PB3C = SEG33C, S43PB3D = SEG35C; ticket 001-exe-w8, the S43PB3B split); DEF ordinal 34 by first appearance); WORD SEGDEF at the 0x0000 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell ENDS at a split-law point (the oversized fn continues in the next cell at 0x0618; the split law: ticket 001-exe-w8, the 250-line kit hard-assert vs the oversized fns).

        .286

        EXTRN   GETSYSTEMMETRICS:FAR
        EXTRN   GETWINDOWLONG:FAR
        EXTRN   SENDMESSAGE:FAR

        EXTRN   @Op17_05af$qnv:FAR
        EXTRN   @Op1_15dc$qnv:FAR
        EXTRN   @Op1_337d$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op34_0000$qnv
SEG34C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG34C

@Op34_0000$qnv:                         ; = the X2942 provider mint (seg 34 offset 0x0000)
FN0000:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 001h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 08dh, 086h, 0f6h, 0feh ; 0x0012
        DB 08ch, 056h, 0f8h, 089h, 046h, 0f6h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0020
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x002d 9a +st3 -> (1,0x15dc) X2942
        DB 083h, 0c4h, 004h, 08bh, 0f8h, 033h, 0f6h, 0ebh, 01fh, 0c4h, 05eh, 0fah, 026h, 08ah, 007h ; 0x0031
        DB 098h, 03dh, 020h, 000h, 074h, 00fh, 0c4h, 05eh, 0fah, 026h, 08ah, 007h, 0c4h, 05eh, 0f6h, 026h ; 0x0040
        DB 088h, 007h, 0ffh, 046h, 0f6h, 0ffh, 046h, 0fah, 046h, 03bh, 0f7h, 07eh, 0ddh, 0c4h, 05eh, 012h ; 0x0050
        DB 033h, 0c0h, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 026h, 089h ; 0x0060
        DB 007h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x0070
        DB 0ffh, 076h, 00ah, 01eh, 068h, 00ch, 02ch, 016h, 08dh, 086h, 0f6h, 0feh, 050h ; 0x0080
        CALL    FAR PTR @Op1_337d$qnv             ; 0x008e 9a +st3 -> (1,0x337d) X2942
        DB 083h, 0c4h, 014h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0092
FN009e:
        DB 08ch, 0d0h                                  ; 0x009e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x00a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00ab 9a +st3 -> (1,0x41cb) X2942
        DB 056h                                        ; 0x00af
        DB 08bh, 04eh, 006h, 081h, 0f9h, 0ffh, 000h, 07eh, 003h, 0b9h, 0ffh, 000h, 033h, 0f6h, 0ebh, 00dh ; 0x00b0
        DB 0c4h, 05eh, 008h, 003h, 0deh, 026h, 08ah, 007h, 088h, 084h, 028h, 080h, 046h, 03bh, 0f1h, 07ch ; 0x00c0
        DB 0efh, 0c6h, 084h, 028h, 080h, 000h, 08ch, 0dah, 0b8h, 028h, 080h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x00d0
FN00e0:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x00e0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00ed 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h                                  ; 0x00f1
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x00f4 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 02bh, 046h, 006h, 099h, 02bh, 0c2h, 0d1h, 0f8h ; 0x00f8
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0100
FN0104:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0104
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0111 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 001h                                  ; 0x0115
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x0118 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 02bh, 046h, 006h, 099h                      ; 0x011c
        DB 02bh, 0c2h, 0d1h, 0f8h, 01fh, 05dh, 04dh, 0cbh ; 0x0120
FN0128:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0128
        DB 08eh, 0d8h, 0b8h, 008h, 000h                ; 0x0130
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0136 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 00ah, 0c4h, 05eh          ; 0x013a
        DB 006h, 066h, 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0f6h, 033h, 0c9h, 0ebh, 03ah, 066h, 08bh ; 0x0140
        DB 046h, 0f6h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 005h, 002h, 000h, 001h ; 0x0150
        DB 046h, 0f6h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 004h, 000h, 074h, 01ah, 0c4h, 05eh, 0fah ; 0x0160
        DB 026h, 0c4h, 05fh, 004h, 026h, 039h, 037h, 075h, 00eh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh ; 0x0170
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 041h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 026h ; 0x0180
        DB 039h, 04fh, 004h, 07fh, 0b9h, 033h, 0d2h, 033h, 0c0h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0190
        DB 0cbh                                        ; 0x01a0
FN01a1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x01a1
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01af 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 00ah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 010h, 066h ; 0x01b3
        DB 089h, 046h, 0f6h, 033h, 0c9h, 0ebh, 02ch, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0fah, 0c4h ; 0x01c0
        DB 05eh, 0fah, 026h, 08bh, 007h, 005h, 002h, 000h, 001h, 046h, 0f6h, 0c4h, 05eh, 0fah, 026h, 039h ; 0x01d0
        DB 077h, 00ah, 075h, 00eh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x01e0
        DB 04dh, 0cbh, 041h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 00ch, 026h, 039h, 04fh, 004h, 07fh, 0c7h ; 0x01f0
        DB 033h, 0d2h, 033h, 0c0h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0200
        PUBLIC  @Op34_020c$qnv
        PUBLIC  SDLOGWINPROC
@Op34_020c$qnv:
SDLOGWINPROC:

        DB 08ch, 0d0h, 090h, 045h                      ; 0x020c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 06ch, 000h ; 0x0210
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x021a 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h                                  ; 0x021e
        DB 08bh, 07eh, 00eh, 057h, 06ah, 000h          ; 0x0220
        CALL    FAR PTR GETWINDOWLONG             ; 0x0227 9a +st3 -> USER.135 GETWINDOWLONG
        DB 089h, 056h, 0f4h, 089h, 046h                ; 0x022b
        DB 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 074h, 009h, 0c4h, 05eh, 0f2h, 026h, 0c7h, 047h, 024h, 000h ; 0x0230
        DB 000h, 08bh, 046h, 00ch, 03dh, 02ch, 000h, 00fh, 084h, 080h, 003h, 077h, 024h, 03dh, 010h, 000h ; 0x0240
        DB 00fh, 084h, 063h, 007h, 077h, 011h, 03dh, 002h, 000h, 00fh, 084h, 06ah, 007h, 03dh, 00fh, 000h ; 0x0250
        DB 00fh, 084h, 071h, 005h, 0e9h, 06ah, 007h, 03dh, 02bh, 000h, 00fh, 084h, 0afh, 003h, 0e9h, 060h ; 0x0260
        DB 007h, 03dh, 002h, 002h, 00fh, 084h, 0b9h, 002h, 077h, 00fh, 03dh, 011h, 001h, 074h, 014h, 03dh ; 0x0270
        DB 013h, 001h, 00fh, 084h, 0beh, 006h, 0e9h, 048h, 007h, 03dh, 005h, 002h, 00fh, 084h, 0a1h, 002h ; 0x0280
        DB 0e9h, 03eh, 007h, 08bh, 046h, 006h, 089h, 046h, 0f0h, 066h, 08bh, 046h, 006h, 066h, 0c1h, 0e8h ; 0x0290; e8 -> 0x-744e cross-cell
        DB 010h, 089h, 046h, 0eah, 0ffh, 076h, 0f0h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 077h ; 0x02a0; e8 -> 0x0128 intra-cell
        DB 0feh, 083h, 0c4h, 006h, 089h, 056h, 0e8h, 089h, 046h, 0e6h, 066h, 083h, 07eh, 0e6h, 000h, 075h ; 0x02b0; e8 -> 0x4942 cross-cell
        DB 003h, 0e9h, 028h, 007h, 0c4h, 05eh, 0e6h, 026h, 08bh, 047h, 00ah, 0c4h, 05eh, 0f2h, 026h, 089h ; 0x02c0
        DB 047h, 022h, 0c4h, 05eh, 0e6h, 026h, 08bh, 05fh, 00eh, 083h, 0ebh, 00ch, 083h, 0fbh, 00eh, 00fh ; 0x02d0
        DB 087h, 049h, 002h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 006h, 00ah, 08bh, 046h, 0eah, 03dh, 009h, 000h ; 0x02e0
        DB 074h, 002h, 0ebh, 027h, 0c4h, 05eh, 0f2h, 026h, 0c7h, 047h, 024h, 001h, 000h, 0c4h, 05eh, 0f2h ; 0x02f0
        DB 026h, 0ffh, 077h, 024h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 022h, 0ffh, 076h, 0f4h, 0ffh, 076h ; 0x0300
        DB 0f2h                                        ; 0x0310
        CALL    FAR PTR @Op17_05af$qnv            ; 0x0312 9a +st3 -> (17,0x05af) X2942
        DB 083h, 0c4h, 008h, 0ebh, 002h, 0ebh, 000h, 0e9h, 00eh, 002h ; 0x0316
        DB 08bh, 046h, 0eah, 00bh, 0c0h, 074h, 002h, 0ebh, 04fh, 0c4h, 05eh, 0f2h, 026h, 0c7h, 047h, 024h ; 0x0320
        DB 001h, 000h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 024h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 022h ; 0x0330
        DB 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h          ; 0x0340
        CALL    FAR PTR @Op17_05af$qnv            ; 0x0347 9a +st3 -> (17,0x05af) X2942
        DB 083h, 0c4h, 008h, 0c4h, 05eh                ; 0x034b
        DB 0e6h, 066h, 026h, 08bh, 047h, 014h, 0a8h, 004h, 074h, 01ch, 0c4h, 05eh, 0e6h, 026h, 08bh, 047h ; 0x0350
        DB 00ah, 0c4h, 05eh, 0f2h, 026h, 089h, 047h, 026h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 090h, 00eh ; 0x0360
        DB 0e8h, 0b1h, 01dh, 083h, 0c4h, 004h, 0ebh, 002h, 0ebh, 000h, 0e9h, 0b1h, 001h, 08bh, 046h, 0eah ; 0x0370; e8 -> 0x2124 cross-cell
        DB 00bh, 0c0h, 074h, 002h, 0ebh, 027h, 0c4h, 05eh, 0f2h, 026h, 0c7h, 047h, 024h, 001h, 000h, 0c4h ; 0x0380
        DB 05eh, 0f2h, 026h, 0ffh, 077h, 024h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 022h, 0ffh, 076h, 0f4h ; 0x0390
        DB 0ffh, 076h, 0f2h                            ; 0x03a0
        CALL    FAR PTR @Op17_05af$qnv            ; 0x03a4 9a +st3 -> (17,0x05af) X2942
        DB 083h, 0c4h, 008h, 0ebh, 002h, 0ebh, 000h, 0e9h ; 0x03a8
        DB 07ch, 001h, 08bh, 046h, 0eah, 00bh, 0c0h, 074h, 003h, 0e9h, 0ach, 000h, 0c4h, 05eh, 0e6h, 026h ; 0x03b0
        DB 08bh, 047h, 00ch, 089h, 046h, 0ech, 083h, 07eh, 0ech, 000h, 074h, 065h, 0c4h, 05eh, 0f2h, 066h ; 0x03c0
        DB 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0deh, 033h, 0f6h, 0ebh, 048h, 066h, 08bh, 046h, 0deh ; 0x03d0
        DB 066h, 089h, 046h, 0e2h, 0c4h, 05eh, 0e2h, 026h, 08bh, 007h, 005h, 002h, 000h, 001h, 046h, 0deh ; 0x03e0
        DB 0c4h, 05eh, 0e2h, 026h, 08bh, 047h, 00ch, 03bh, 046h, 0ech, 075h, 027h, 0c4h, 05eh, 0e2h, 026h ; 0x03f0
        DB 08bh, 047h, 00ah, 0c4h, 05eh, 0e6h, 026h, 03bh, 047h, 00ah, 074h, 017h, 0c4h, 05eh, 0e2h, 026h ; 0x0400
        DB 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 068h, 001h, 004h, 06ah, 000h, 066h, 06ah, 000h ; 0x0410
        CALL    FAR PTR SENDMESSAGE               ; 0x041f 9a +st3 -> USER.111 SENDMESSAGE
        DB 046h, 0c4h, 05eh, 0f2h, 026h, 0c4h, 05fh, 00ch, 026h, 039h, 077h, 004h, 07fh ; 0x0423
        DB 0abh, 0ffh, 076h, 0f0h, 068h, 001h, 004h, 06ah, 001h, 066h, 06ah, 000h ; 0x0430
        CALL    FAR PTR SENDMESSAGE               ; 0x043d 9a +st3 -> USER.111 SENDMESSAGE
        DB 0c4h, 05eh, 0f2h, 026h, 0c7h, 047h, 024h, 001h, 000h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h ; 0x0441
        DB 024h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 022h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x0450
        CALL    FAR PTR @Op17_05af$qnv            ; 0x045f 9a +st3 -> (17,0x05af) X2942
        DB 083h, 0c4h, 008h, 0ebh, 002h, 0ebh, 000h, 0e9h, 0c1h, 000h, 08bh, 05eh, 0eah ; 0x0463
        DB 04bh, 083h, 0fbh, 004h, 077h, 03bh, 003h, 0dbh, 02eh, 0ffh, 0a7h, 0fch, 009h, 0c4h, 05eh, 0f2h ; 0x0470
        DB 026h, 0c7h, 047h, 024h, 001h, 000h, 0ebh, 009h, 0c4h, 05eh, 0f2h, 026h, 0c7h, 047h, 024h, 003h ; 0x0480
        DB 000h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 024h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 022h, 0ffh ; 0x0490
        DB 076h, 0f4h, 0ffh, 076h, 0f2h                ; 0x04a0
        CALL    FAR PTR @Op17_05af$qnv            ; 0x04a6 9a +st3 -> (17,0x05af) X2942
        DB 083h, 0c4h, 008h, 0ebh, 004h, 0ebh          ; 0x04aa
        DB 002h, 0ebh, 000h, 0ebh, 079h, 0ebh, 077h, 0ebh, 075h, 08bh, 046h, 0eah, 03dh, 000h, 005h, 074h ; 0x04b0
        DB 061h, 077h, 01ah, 03dh, 000h, 003h, 074h, 033h, 077h, 00ch, 03dh, 000h, 001h, 074h, 01fh, 03dh ; 0x04c0
        DB 000h, 002h, 074h, 01ch, 0ebh, 050h, 03dh, 000h, 004h, 074h, 04bh, 0ebh, 049h, 03dh, 001h, 005h ; 0x04d0
        DB 074h, 042h, 03dh, 001h, 006h, 074h, 03fh, 03dh, 002h, 006h, 074h, 03ah, 0ebh, 038h, 0ebh, 038h ; 0x04e0
        DB 0c4h, 05eh, 0f2h, 026h, 0c7h, 047h, 024h, 003h, 000h, 0ebh, 009h, 0c4h, 05eh, 0f2h, 026h, 0c7h ; 0x04f0
        DB 047h, 024h, 002h, 000h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 024h, 0c4h, 05eh, 0f2h, 026h, 0ffh ; 0x0500
        DB 077h, 022h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x0510
        CALL    FAR PTR @Op17_05af$qnv            ; 0x0519 9a +st3 -> (17,0x05af) X2942
        DB 083h, 0c4h, 008h                            ; 0x051d
        DB 0ebh, 006h, 0ebh, 004h, 0ebh, 002h, 0ebh, 000h, 0ebh, 004h, 0ebh, 002h, 0ebh, 000h, 0e9h, 0bbh ; 0x0520
        DB 004h, 0c4h, 05eh, 0f2h, 026h, 0c7h, 047h, 024h, 001h, 000h, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh ; 0x0530
        DB 047h, 010h, 066h, 089h, 046h, 0deh, 033h, 0f6h, 0ebh, 071h, 066h, 08bh, 046h, 0deh, 066h, 089h ; 0x0540
        DB 046h, 0e6h, 0c4h, 05eh, 0e6h, 026h, 08bh, 007h, 005h, 002h, 000h, 001h, 046h, 0deh, 0c4h, 05eh ; 0x0550
        DB 0e6h, 026h, 083h, 07fh, 00eh, 011h, 075h, 052h, 0c4h, 05eh, 0e6h, 026h, 08bh, 047h, 00ah, 0c4h ; 0x0560
        DB 05eh, 0f2h, 026h, 089h, 047h, 022h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 024h, 0c4h, 05eh, 0f2h ; 0x0570
        DB 026h, 0ffh, 077h, 022h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x0580
        CALL    FAR PTR @Op17_05af$qnv            ; 0x058b 9a +st3 -> (17,0x05af) X2942
        DB 083h                                        ; 0x058f
        DB 0c4h, 008h, 0c4h, 05eh, 0e6h, 066h, 026h, 08bh, 047h, 014h, 0a8h, 004h, 074h, 01ch, 0c4h, 05eh ; 0x0590
        DB 0e6h, 026h, 08bh, 047h, 00ah, 0c4h, 05eh, 0f2h, 026h, 089h, 047h, 026h, 0ffh, 076h, 0f4h, 0ffh ; 0x05a0
        DB 076h, 0f2h, 090h, 00eh, 0e8h, 06dh, 01bh, 083h, 0c4h, 004h, 046h, 0c4h, 05eh, 0f2h, 026h, 0c4h ; 0x05b0; e8 -> 0x2124 cross-cell
        DB 05fh, 00ch, 026h, 039h, 077h, 004h, 07fh, 082h, 0e9h, 021h, 004h, 08bh, 046h, 00ah, 089h, 046h ; 0x05c0
        DB 0eeh, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0f6h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0f4h, 0ffh ; 0x05d0
        DB 076h, 0f2h, 00eh, 0e8h, 0bbh, 0fbh, 083h, 0c4h, 006h, 089h, 056h, 0e8h, 089h, 046h, 0e6h, 066h ; 0x05e0; e8 -> 0x01a1 intra-cell; e8 -> 0x4c77 cross-cell
        DB 083h, 07eh, 0e6h, 000h, 074h, 024h, 0c4h, 05eh, 0e6h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h ; 0x05f0
        DB 012h, 0c4h, 05eh, 0f6h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 0e6h, 026h, 0c4h, 05fh, 004h, 026h ; 0x0600
        DB 08bh, 047h, 014h, 0c4h, 05eh, 0f6h, 026h, 089h ; 0x0610

SEG34C  ENDS
        END
