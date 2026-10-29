; U6CF2DCD.ASM - UNLOCK.EXE ord-34 cell [0x26cf,0x2dcd) (1790 B of 11849; seg 34 gid 0x1108, census).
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
; zone md5 a4fe42fa67a06c24915ae357a2a3eb45 fixups 37 span 1790 B
; DEBT CLASSES: st3 -> (1,*) CRT x48, (11,*) x2, (17,*) x11, (19,*) x2, (20,*) x6, (21,*) x7, (22,*) x4, (25,*) x16, (29,*) x2, (31,*) x6, (37,*) x3, (4,*) x1, (IMP,*) x117 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no own publics this round); IMP:x117 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x2 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG34C group in both EXE RSPs target-offset order (this chain slots between the split PB3B pads (S43PB3C = SEG33C, S43PB3D = SEG35C; ticket 001-exe-w8, the S43PB3B split); DEF ordinal 34 by first appearance); BYTE SEGDEF at the 0x26cf start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   INVALIDATERECT:FAR
        EXTRN   SENDMESSAGE:FAR
        EXTRN   SETWINDOWTEXT:FAR
        EXTRN   _WSPRINTF:FAR

        EXTRN   @Op1_15dc$qnv:FAR
        EXTRN   @Op1_3d10$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_060b$qnv:FAR
        EXTRN   @Op25_074e$qnv:FAR
        EXTRN   @Op25_07e9$qnv:FAR
        EXTRN   @Op25_082f$qnv:FAR
        EXTRN   @Op25_085c$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op34_26cf$qnv
        PUBLIC  @Op34_2d19$qnv
        PUBLIC  @Op34_2c4f$qnv
        PUBLIC  @Op34_2bee$qnv
        PUBLIC  @Op34_2b20$qnv
        PUBLIC  @Op34_29ea$qnv
        PUBLIC  @Op34_29d5$qnv
        PUBLIC  @Op34_29bd$qnv
        PUBLIC  @Op34_297b$qnv
        PUBLIC  @Op34_2938$qnv
SEG34C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG34C

@Op34_26cf$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x26cf)
FN26cf:
        DB 08ch                                        ; 0x26cf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x26d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0b2h, 0dah, 083h ; 0x26e1; e8 -> 0x01a1 cross-cell
        DB 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 08bh, 05fh, 00eh, 083h ; 0x26f0
        DB 0ebh, 00ch, 083h, 0fbh, 00bh, 00fh, 087h, 00dh, 002h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 020h, 029h ; 0x2700
        DB 0c4h, 05eh, 00ch, 026h, 08ah, 007h, 098h, 08bh, 0d8h, 0f6h, 087h, 085h, 042h, 002h, 074h, 035h ; 0x2710
        DB 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 004h, 005h, 00ch, 000h, 026h, 0ffh, 077h, 006h, 050h, 0c4h ; 0x2720
        DB 05eh, 0fah, 026h, 08bh, 047h, 004h, 005h, 00ah, 000h, 026h, 0ffh, 077h, 006h, 050h, 0c4h, 05eh ; 0x2730
        DB 0fah, 026h, 08bh, 047h, 004h, 005h, 008h, 000h, 026h, 0ffh, 077h, 006h, 050h, 0ffh, 076h, 00eh ; 0x2740
        DB 0ffh, 076h, 00ch, 0ebh, 041h, 0c4h, 05eh, 00ch, 026h, 08ah, 007h, 098h, 03dh, 023h, 000h, 075h ; 0x2750
        DB 052h, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 004h, 005h, 00ch, 000h, 026h, 0ffh, 077h, 006h, 050h ; 0x2760
        DB 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 004h, 005h, 00ah, 000h, 026h, 0ffh, 077h, 006h, 050h, 0c4h ; 0x2770
        DB 05eh, 0fah, 026h, 08bh, 047h, 004h, 005h, 008h, 000h, 026h, 0ffh, 077h, 006h, 050h, 08bh, 046h ; 0x2780
        DB 00ch, 040h, 0ffh, 076h, 00eh, 050h, 00eh, 0e8h, 066h, 0d8h, 083h, 0c4h, 010h, 0c4h, 05eh, 0fah ; 0x2790; e8 -> 0x0000 cross-cell
        DB 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 066h, 06ah, 000h, 06ah, 000h ; 0x27a0
        CALL    FAR PTR INVALIDATERECT            ; 0x00de 9a +st3 -> USER.125 INVALIDATERECT
        DB 0ebh, 015h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 0ffh, 076h, 00eh ; 0x27b1
        DB 0ffh, 076h, 00ch                            ; 0x27c0
        CALL    FAR PTR SETWINDOWTEXT             ; 0x00f5 9a +st3 -> USER.37 SETWINDOWTEXT
        DB 0e9h, 04dh, 001h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x27c8
        DB 00ch                                        ; 0x27d0
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x0103 9a +st3 -> (1,0x15dc) X2942
        DB 083h, 0c4h, 004h, 00bh, 0c0h, 00fh, 084h, 098h, 000h, 0ffh ; 0x27d6
        DB 076h, 00eh, 0ffh, 076h, 00ch                ; 0x27e0
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x0117 9a +st3 -> (1,0x15dc) X2942
        DB 083h, 0c4h, 004h, 005h, 065h, 000h          ; 0x27ea
        DB 066h, 00fh, 0b7h, 0c0h, 066h, 050h          ; 0x27f0
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x27f6 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h                ; 0x27fb
        DB 0f8h, 089h, 046h, 0f6h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 074h ; 0x2800
        DB 066h, 0ebh, 031h, 0c4h, 05eh, 00ch, 026h, 08ah, 007h, 098h, 03dh, 00dh, 000h, 075h, 013h, 0c4h ; 0x2810
        DB 05eh, 0f2h, 026h, 0c6h, 007h, 00dh, 0ffh, 046h, 0f2h, 0c4h, 05eh, 0f2h, 026h, 0c6h, 007h, 00ah ; 0x2820
        DB 0ebh, 00ch, 0c4h, 05eh, 00ch, 026h, 08ah, 007h, 0c4h, 05eh, 0f2h, 026h, 088h, 007h, 0ffh, 046h ; 0x2830
        DB 0f2h, 0ffh, 046h, 00ch, 0c4h, 05eh, 00ch, 026h, 080h, 03fh, 000h, 075h, 0c6h, 0c4h, 05eh, 0f2h ; 0x2840
        DB 026h, 0c6h, 007h, 000h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 0ffh, 076h ; 0x2850
        DB 0f8h, 0ffh, 076h, 0f6h                      ; 0x2860
        CALL    FAR PTR SETWINDOWTEXT             ; 0x0196 9a +st3 -> USER.37 SETWINDOWTEXT
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h          ; 0x2869
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x286f 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 0e9h, 09eh, 000h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh ; 0x2874
        DB 004h, 026h, 0ffh, 037h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x2880
        CALL    FAR PTR SETWINDOWTEXT             ; 0x01bc 9a +st3 -> USER.37 SETWINDOWTEXT
        DB 0e9h                                        ; 0x288f
        DB 086h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 008h, 005h, 00ch, 000h, 026h, 0ffh, 077h, 00ah ; 0x2890
        DB 050h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 008h, 005h, 00ah, 000h, 026h, 0ffh, 077h, 00ah, 050h ; 0x28a0
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 008h, 005h, 008h, 000h, 026h, 0ffh, 077h, 00ah, 050h, 0ffh ; 0x28b0
        DB 076h, 00eh, 0ffh, 076h, 00ch, 00eh, 0e8h, 037h, 0d7h, 083h, 0c4h, 010h, 0ffh, 036h, 0eeh, 02bh ; 0x28c0; e8 -> 0x0000 cross-cell
        DB 066h, 06ah, 000h, 06ah, 000h                ; 0x28d0
        CALL    FAR PTR INVALIDATERECT            ; 0x0207 9a +st3 -> USER.125 INVALIDATERECT
        DB 0ebh, 03ch, 0c4h, 05eh, 0fah, 026h          ; 0x28da
        DB 0c4h, 05fh, 004h, 026h, 08bh, 037h, 056h, 068h, 005h, 004h, 06ah, 000h, 066h, 06ah, 000h ; 0x28e0
        CALL    FAR PTR SENDMESSAGE               ; 0x0221 9a +st3 -> USER.111 SENDMESSAGE
        DB 068h, 001h, 004h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00eh ; 0x28f4
        DB 0ffh, 076h, 00ch                            ; 0x2900
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x0235 9a +st3 -> (1,0x15dc) X2942
        DB 083h, 0c4h, 004h, 050h, 056h, 00eh, 0e8h, 013h ; 0x2908; e8 -> 0x0a24 cross-cell
        DB 0e1h, 083h, 0c4h, 00ah, 0ebh, 002h, 0ebh, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2910
        DB 010h, 027h, 07ah, 028h, 07ah, 028h, 016h, 029h, 016h, 029h, 092h, 028h, 0dch, 028h, 016h, 029h ; 0x2920
        DB 016h, 029h, 016h, 029h, 0cbh, 027h, 0cbh, 027h ; 0x2930
@Op34_2938$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x2938)
FN2938:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x2938
        DB 08eh, 0d8h, 0b8h, 034h, 000h                ; 0x2940
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0277 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 031h, 016h, 08dh, 046h, 0cah          ; 0x294a
        DB 050h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 010h, 0fbh, 083h, 0c4h ; 0x2950; e8 -> 0x246e cross-cell
        DB 00ch, 016h, 08dh, 046h, 0cah, 050h          ; 0x2960
        CALL    FAR PTR @Op1_3d10$qnv             ; 0x0298 9a +st3 -> (1,0x3d10) X2942
        DB 083h, 0c4h, 004h, 089h, 046h                ; 0x296b
        DB 0fch, 08bh, 046h, 0fch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2970
@Op34_297b$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x297b)
FN297b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x297b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 032h, 000h ; 0x2980
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02ba 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 00ch                            ; 0x298d
        DB 01eh, 068h, 000h, 02dh, 016h, 08dh, 046h, 0cch, 050h ; 0x2990
        CALL    FAR PTR _WSPRINTF                 ; 0x02cb 9a +st3 -> USER.420 _WSPRINTF
        DB 083h, 0c4h                                  ; 0x299e
        DB 00ah, 016h, 08dh, 046h, 0cch, 050h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x29a0
        DB 0e8h, 01ch, 0fdh, 083h, 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x29b0; e8 -> 0x26cf intra-cell
@Op34_29bd$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x29bd)
FN29bd:
        DB 08ch, 0d0h, 090h                            ; 0x29bd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x29c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02fb 9a +st3 -> (1,0x41cb) X2942
        DB 0b8h, 0ffh                                  ; 0x29ce
        DB 0ffh, 01fh, 05dh, 04dh, 0cbh                ; 0x29d0
@Op34_29d5$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x29d5)
FN29d5:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x29d5
        DB 0c0h                                        ; 0x29e0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0313 9a +st3 -> (1,0x41cb) X2942
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x29e6
@Op34_29ea$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x29ea)
FN29ea:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x29ea
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h    ; 0x29f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0329 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 076h                      ; 0x29fc
        DB 00ch, 0bfh, 0ffh, 0ffh, 08dh, 044h, 0ffh, 089h, 046h, 0f8h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x2a00
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 08ah, 0d7h, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x2a10; e8 -> 0x01a1 cross-cell
        DB 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 00eh, 03dh, 012h, 000h, 074h, 00fh, 03dh, 017h, 000h, 00fh ; 0x2a20
        DB 084h, 0a1h, 000h, 03dh, 01ah, 000h, 074h, 071h, 0e9h, 0d8h, 000h, 0c4h, 05eh, 0fah, 066h, 026h ; 0x2a30
        DB 08bh, 047h, 014h, 0a8h, 020h, 075h, 032h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh ; 0x2a40
        DB 037h, 068h, 006h, 004h, 06ah, 001h, 066h, 00fh, 0b7h, 046h, 0f8h, 066h, 050h ; 0x2a50
        CALL    FAR PTR SENDMESSAGE               ; 0x038f 9a +st3 -> USER.111 SENDMESSAGE
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 083h, 0f8h, 0ffh, 074h ; 0x2a62
        DB 006h, 08bh, 046h, 0f8h, 040h, 08bh, 0f8h, 0ebh, 02eh, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h ; 0x2a70
        DB 026h, 0ffh, 037h, 068h, 007h, 004h, 08dh, 044h, 0ffh, 050h, 066h, 06ah, 000h ; 0x2a80
        CALL    FAR PTR SENDMESSAGE               ; 0x03bf 9a +st3 -> USER.111 SENDMESSAGE
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 083h, 0f8h, 0ffh, 074h ; 0x2a92
        DB 006h, 08bh, 046h, 0f8h, 040h, 08bh, 0f8h, 0ebh, 06ch, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h ; 0x2aa0
        DB 026h, 08bh, 047h, 004h, 026h, 00bh, 047h, 006h, 074h, 018h, 056h, 0c4h, 05eh, 0fah, 026h, 0c4h ; 0x2ab0
        DB 05fh, 004h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h ; 0x2ac0
        CALL    FAR PTR @Op25_082f$qnv            ; 0x03fc 9a +st3 -> (25,0x082f) X2942
        DB 083h                                        ; 0x2acf
        DB 0c4h, 006h, 0ebh, 041h, 00bh, 0f6h, 07ch, 008h, 089h, 076h, 0f6h, 089h, 076h, 0f4h, 0ebh, 00ah ; 0x2ad0
        DB 0c7h, 046h, 0f6h, 000h, 000h, 0c7h, 046h, 0f4h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh ; 0x2ae0
        DB 004h, 026h, 0ffh, 037h, 068h, 001h, 004h, 06ah, 000h, 066h, 00fh, 0b7h, 046h, 0f6h, 066h, 00fh ; 0x2af0
        DB 0b7h, 056h, 0f4h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 066h, 050h ; 0x2b00
        CALL    FAR PTR SENDMESSAGE               ; 0x043e 9a +st3 -> USER.111 SENDMESSAGE
        DB 0ebh, 002h, 0ebh, 000h, 08bh, 0c7h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2b11
@Op34_2b20$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x2b20)
FN2b20:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x2b20
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x045f 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 0beh, 0ffh, 0ffh, 08bh, 07eh, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x2b32
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 05ah, 0d6h, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x2b40; e8 -> 0x01a1 cross-cell
        DB 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 00eh, 03dh, 012h, 000h, 074h, 007h, 03dh, 01ah, 000h, 074h ; 0x2b50
        DB 060h, 0ebh, 07eh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 014h, 0a8h, 020h, 075h, 026h, 0c4h ; 0x2b60
        DB 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 068h, 009h, 004h, 06ah, 000h, 066h, 06ah ; 0x2b70
        DB 000h                                        ; 0x2b80
        CALL    FAR PTR SENDMESSAGE               ; 0x04b3 9a +st3 -> USER.111 SENDMESSAGE
        DB 08bh, 0f0h, 03dh, 0ffh, 0ffh, 075h, 005h, 0beh, 0ffh, 0ffh ; 0x2b86
        DB 0ebh, 001h, 046h, 0ebh, 02ah, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 068h ; 0x2b90
        DB 008h, 004h, 057h, 066h, 06ah, 000h          ; 0x2ba0
        CALL    FAR PTR SENDMESSAGE               ; 0x04d8 9a +st3 -> USER.111 SENDMESSAGE
        DB 066h, 0c1h, 0e0h, 010h, 066h                ; 0x2bab
        DB 00fh, 0ach, 0d0h, 010h, 066h, 083h, 0f8h, 0ffh, 074h, 005h, 08dh, 045h, 001h, 08bh, 0f0h, 0ebh ; 0x2bb0
        DB 022h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h ; 0x2bc0
        CALL    FAR PTR @Op25_085c$qnv            ; 0x0502 9a +st3 -> (25,0x085c) X2942
        DB 083h, 0c4h, 004h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x2bd5
        DB 0cbh, 0ebh, 000h, 08bh, 0c6h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2be0
@Op34_2bee$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x2bee)
FN2bee:
        DB 08ch, 0d0h                                  ; 0x2bee
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x2bf0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x052d 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 0beh, 0ffh, 0ffh, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 090h ; 0x2c00; e8 -> 0x01a1 cross-cell
        DB 0d5h, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 08bh, 047h ; 0x2c10
        DB 00eh, 03dh, 012h, 000h, 074h, 002h, 0ebh, 01bh, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h ; 0x2c20
        DB 0ffh, 037h, 068h, 011h, 004h, 06ah, 000h, 066h, 06ah, 000h ; 0x2c30
        CALL    FAR PTR SENDMESSAGE               ; 0x056c 9a +st3 -> USER.111 SENDMESSAGE
        DB 08bh                                        ; 0x2c3f
        DB 0f0h, 0ebh, 002h, 0ebh, 000h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2c40
@Op34_2c4f$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x2c4f)
FN2c4f:
        DB 08ch                                        ; 0x2c4f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x2c50
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x058e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 07eh, 00ch, 0beh, 0ffh, 0ffh, 08dh, 045h, 0ffh, 089h, 046h, 0f8h, 0ffh ; 0x2c61
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 025h, 0d5h, 083h, 0c4h, 006h, 089h ; 0x2c70; e8 -> 0x01a1 cross-cell
        DB 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 00eh, 03dh, 012h, 000h, 074h ; 0x2c80
        DB 007h, 03dh, 01ah, 000h, 074h, 046h, 0ebh, 074h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h ; 0x2c90
        DB 0ffh, 037h, 068h, 00bh, 004h, 0ffh, 076h, 0f8h, 066h, 06ah, 000h ; 0x2ca0
        CALL    FAR PTR SENDMESSAGE               ; 0x05dd 9a +st3 -> USER.111 SENDMESSAGE
        DB 08bh, 0f0h, 08dh, 044h, 001h, 03bh, 046h, 012h, 07dh, 01dh, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh ; 0x2cb0
        DB 004h, 026h, 0ffh, 037h, 068h, 00ah, 004h, 0ffh, 076h, 0f8h, 066h, 0ffh, 076h, 00eh ; 0x2cc0
        CALL    FAR PTR SENDMESSAGE               ; 0x0600 9a +st3 -> USER.111 SENDMESSAGE
        DB 08bh, 0f0h, 0ebh, 003h, 0beh, 0ffh, 0ffh, 0ebh, 032h, 0ffh, 076h, 010h, 0ffh ; 0x2cd3
        DB 076h, 00eh, 057h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 077h, 006h, 026h, 0ffh ; 0x2ce0
        DB 077h, 004h                                  ; 0x2cf0
        CALL    FAR PTR @Op25_07e9$qnv            ; 0x0624 9a +st3 -> (25,0x07e9) X2942
        DB 083h, 0c4h, 00ah, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x2cf7
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x0632 9a +st3 -> (1,0x15dc) X2942
        DB 083h, 0c4h, 004h, 08bh, 0f0h, 0ebh, 002h, 0ebh, 000h, 08bh, 0c6h ; 0x2d05
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2d10
@Op34_2d19$qnv:                         ; = the XL1628-requested provider mint (seg 34 offset 0x2d19)
FN2d19:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x2d19
        DB 01eh, 08eh, 0d8h, 0b8h, 006h, 000h          ; 0x2d20
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0658 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 07eh, 00ch                ; 0x2d2b
        DB 0beh, 0ffh, 0ffh, 08dh, 045h, 0ffh, 089h, 046h, 0f8h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x2d30
        DB 076h, 006h, 00eh, 0e8h, 05bh, 0d4h, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h ; 0x2d40; e8 -> 0x01a1 cross-cell
        DB 05eh, 0fah, 026h, 08bh, 047h, 00eh, 03dh, 012h, 000h, 074h, 007h, 03dh, 01ah, 000h, 074h, 041h ; 0x2d50
        DB 0ebh, 05eh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 014h, 0a8h, 010h, 075h, 005h, 083h, 0ffh ; 0x2d60
        DB 063h, 075h, 011h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 068h, 001h, 004h ; 0x2d70
        DB 06ah, 000h, 0ebh, 010h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 037h, 068h, 002h ; 0x2d80
        DB 004h, 0ffh, 076h, 0f8h, 066h, 0ffh, 076h, 00eh ; 0x2d90
        CALL    FAR PTR SENDMESSAGE               ; 0x06ca 9a +st3 -> USER.111 SENDMESSAGE
        DB 08bh, 0f0h, 0ebh                            ; 0x2d9d
        DB 021h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 004h, 026h, 0ffh ; 0x2da0
        DB 077h, 006h, 026h, 0ffh, 077h, 004h          ; 0x2db0
        CALL    FAR PTR @Op25_074e$qnv            ; 0x06e8 9a +st3 -> (25,0x074e) X2942
        DB 083h, 0c4h, 008h, 0ebh, 002h                ; 0x2dbb
        DB 0ebh, 000h, 08bh, 0c6h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2dc0

SEG34C  ENDS
        END
