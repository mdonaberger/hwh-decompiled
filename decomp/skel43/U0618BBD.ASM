; U0618BBD.ASM - UNLOCK.EXE ord-34 cell [0x0618,0x0bbd) (1445 B of 11849; seg 34 gid 0x1108, census).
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
; zone md5 48a63ad052f736baa8b2e0117ccd7ca2 fixups 43 span 1445 B
; DEBT CLASSES: st3 -> (1,*) CRT x48, (11,*) x2, (17,*) x11, (19,*) x2, (20,*) x6, (21,*) x7, (22,*) x4, (25,*) x16, (29,*) x2, (31,*) x6, (37,*) x3, (4,*) x1, (IMP,*) x117 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no own publics this round); IMP:x117 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x2 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG34C group in both EXE RSPs target-offset order (this chain slots between the split PB3B pads (S43PB3C = SEG33C, S43PB3D = SEG35C; ticket 001-exe-w8, the S43PB3B split); DEF ordinal 34 by first appearance); WORD SEGDEF at the 0x0618 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell STARTS at a split-law point (the oversized fn continues from 0x0618; DB-verbatim).

        .286

        EXTRN   BEGINPAINT:FAR
        EXTRN   CREATEPEN:FAR
        EXTRN   DEFWINDOWPROC:FAR
        EXTRN   DRAWFOCUSRECT:FAR
        EXTRN   ENDPAINT:FAR
        EXTRN   GETPARENT:FAR
        EXTRN   GETSTOCKOBJECT:FAR
        EXTRN   KILLTIMER:FAR
        EXTRN   ROUNDRECT:FAR
        EXTRN   SELECTOBJECT:FAR
        EXTRN   SENDMESSAGE:FAR
        EXTRN   SETRECT:FAR
        EXTRN   SETTIMER:FAR

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op17_05af$qnv:FAR
        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_0b24$qnv:FAR
        EXTRN   @Op20_0be7$qnv:FAR
        EXTRN   @Op20_16d0$qnv:FAR
        EXTRN   @Op20_1744$qnv:FAR
        EXTRN   @Op25_05af$qnv:FAR
        EXTRN   @Op25_074e$qnv:FAR
        EXTRN   @Op29_0bd2$qnv:FAR
        EXTRN   @Op31_1644$qnv:FAR
        EXTRN   @Op31_2994$qnv:FAR
        EXTRN   @Op31_3677$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

SEG34C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG34C

        DB 047h, 008h, 0e9h, 0cfh, 003h, 08bh, 046h, 00ah ; 0x0618
        DB 089h, 046h, 0eeh, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 0ffh ; 0x0620
        DB 077h, 00ah, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 0ech, 0fah, 083h, 0c4h, 006h, 089h ; 0x0630; e8 -> 0x0128 cross-cell
        DB 056h, 0e8h, 089h, 046h, 0e6h, 066h, 083h, 07eh, 0e6h, 000h, 00fh, 084h, 084h, 001h, 066h, 06ah ; 0x0640; e8 -> 0x4ccd cross-cell
        DB 000h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ch, 06ah, 000h ; 0x0650
        CALL    FAR PTR @Op20_0b24$qnv            ; 0x0043 9a +st3 -> (20,0x0b24) X2942
        DB 083h                                        ; 0x065f
        DB 0c4h, 008h, 089h, 056h, 0cah, 089h, 046h, 0c8h, 033h, 0c0h, 089h, 046h, 0dch, 089h, 046h, 0dah ; 0x0660
        DB 0c4h, 05eh, 0fah, 026h, 0f6h, 047h, 008h, 004h, 074h, 00dh, 0c4h, 05eh, 0e6h, 026h, 0c4h, 05fh ; 0x0670
        DB 004h, 026h, 08bh, 047h, 00ch, 0ebh, 022h, 0c4h, 05eh, 0fah, 026h, 0f6h, 047h, 008h, 001h, 074h ; 0x0680
        DB 00dh, 0c4h, 05eh, 0e6h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 00ah, 0ebh, 00bh, 0c4h, 05eh ; 0x0690
        DB 0e6h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 008h, 089h, 046h, 0d4h, 0ffh, 076h, 0d4h ; 0x06a0
        CALL    FAR PTR @Op31_2994$qnv                 ; 0x06af 9a +st3 -> (31,0x2994) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0d8h, 089h, 046h, 0d6h, 0ffh, 076h, 0cah ; 0x06b4
        DB 0ffh, 076h, 0c8h, 066h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 0d6h ; 0x06c0
        CALL    FAR PTR @Op31_1644$qnv                 ; 0x06cd 9a +st3 -> (31,0x1644) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 0d4h          ; 0x06d2
        CALL    FAR PTR @Op31_3677$qnv                 ; 0x06d8 9a +st3 -> (31,0x3677) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x06dd
        DB 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h          ; 0x06e0
        CALL    FAR PTR @Op20_0be7$qnv                 ; 0x06e6 9a +st3 -> (20,0x0be7) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh                ; 0x06eb
        DB 046h, 0cch, 050h, 06ah, 000h, 06ah, 000h, 0c4h, 05eh, 0e6h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh ; 0x06f0
        DB 077h, 012h, 0c4h, 05eh, 0e6h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 077h, 014h ; 0x0700
        CALL    FAR PTR SETRECT                   ; 0x00f6 9a +st3 -> USER.72 SETRECT
        DB 0ebh, 077h, 06ah, 005h                      ; 0x0712
        CALL    FAR PTR GETSTOCKOBJECT            ; 0x00ff 9a +st3 -> GDI.87 GETSTOCKOBJECT
        DB 089h, 046h, 0c4h, 0c4h, 05eh                ; 0x071b
        DB 0fah, 026h, 0ffh, 077h, 00ch, 0ffh, 076h, 0c4h ; 0x0720
        CALL    FAR PTR SELECTOBJECT              ; 0x0111 9a +st3 -> GDI.45 SELECTOBJECT
        DB 089h, 046h, 0c2h                            ; 0x072d
        DB 06ah, 000h, 06ah, 003h, 066h, 06ah, 000h    ; 0x0730
        CALL    FAR PTR CREATEPEN                 ; 0x0120 9a +st3 -> GDI.61 CREATEPEN
        DB 089h, 046h, 0c6h, 0c4h                      ; 0x073c
        DB 05eh, 0fah, 026h, 0ffh, 077h, 00ch, 0ffh, 076h, 0c6h ; 0x0740
        CALL    FAR PTR SELECTOBJECT              ; 0x0132 9a +st3 -> GDI.45 SELECTOBJECT
        DB 089h, 046h                                  ; 0x074e
        DB 0c0h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ch, 0ffh, 076h, 0cch, 0ffh, 076h, 0ceh, 0ffh, 076h ; 0x0750
        DB 0d0h, 0ffh, 076h, 0d2h, 06ah, 006h, 06ah, 006h ; 0x0760
        CALL    FAR PTR ROUNDRECT                 ; 0x0151 9a +st3 -> GDI.28 ROUNDRECT
        DB 0c4h, 05eh, 0fah                            ; 0x076d
        DB 026h, 0ffh, 077h, 00ch, 0ffh, 076h, 0c0h    ; 0x0770
        CALL    FAR PTR SELECTOBJECT              ; 0x0160 9a +st3 -> GDI.45 SELECTOBJECT
        DB 0c4h, 05eh, 0fah, 026h                      ; 0x077c
        DB 0ffh, 077h, 00ch, 0ffh, 076h, 0c2h          ; 0x0780
        CALL    FAR PTR SELECTOBJECT              ; 0x016f 9a +st3 -> GDI.45 SELECTOBJECT
        DB 0c4h, 05eh, 0fah, 026h, 0f6h                ; 0x078b
        DB 047h, 008h, 010h, 074h, 03dh, 016h, 08dh, 046h, 0cch, 050h, 06ah, 004h, 06ah, 004h, 0c4h, 05eh ; 0x0790
        DB 0e6h, 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 012h, 005h, 0f8h, 0ffh, 050h, 0c4h, 05eh, 0e6h ; 0x07a0
        DB 026h, 0c4h, 05fh, 004h, 026h, 08bh, 047h, 014h, 005h, 0f8h, 0ffh, 050h ; 0x07b0
        CALL    FAR PTR SETRECT                   ; 0x01a5 9a +st3 -> USER.72 SETRECT
        DB 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ch, 016h, 08dh, 046h, 0cch, 050h ; 0x07c1
        CALL    FAR PTR DRAWFOCUSRECT             ; 0x01b6 9a +st3 -> USER.466 DRAWFOCUSRECT
        DB 0e9h, 017h, 002h, 057h, 016h, 08dh, 046h, 0a0h, 050h ; 0x07d2
        CALL    FAR PTR BEGINPAINT                ; 0x01c4 9a +st3 -> USER.39 BEGINPAINT
        DB 066h, 06ah, 000h, 0ffh, 076h, 0a0h, 06ah, 000h ; 0x07e0
        CALL    FAR PTR @Op20_0b24$qnv            ; 0x01d1 9a +st3 -> (20,0x0b24) X2942
        DB 083h, 0c4h, 008h                            ; 0x07ed
        DB 089h, 056h, 0ceh, 089h, 046h, 0cch, 0c7h, 046h, 0d6h, 004h, 000h, 0c4h, 05eh, 0f2h, 026h, 0c4h ; 0x07f0
        DB 05fh, 008h, 026h, 08bh, 047h, 014h, 003h, 046h, 0d6h, 089h, 046h, 0dah, 0c7h, 046h, 0d8h, 004h ; 0x0800
        DB 000h, 0c4h, 05eh, 0f2h, 026h, 0c4h, 05fh, 008h, 026h, 08bh, 047h, 012h, 003h, 046h, 0d8h, 089h ; 0x0810
        DB 046h, 0dch, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 016h, 08dh, 046h, 0d0h, 050h ; 0x0820
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x082d 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0d6h, 050h, 016h, 08dh, 046h, 092h, 050h ; 0x0832
        CALL    FAR PTR @Op20_16d0$qnv            ; 0x0228 9a +st3 -> (20,0x16d0) X2942
        DB 083h, 0c4h, 008h, 066h, 083h, 07eh, 0f2h, 000h, 074h, 067h, 0c4h, 05eh ; 0x0844
        DB 0f2h, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 05ch, 0c4h, 05eh, 0f2h, 026h, 0c4h, 05fh, 008h ; 0x0850
        DB 026h, 083h, 07fh, 008h, 000h, 074h, 04eh, 0c7h, 046h, 0c8h, 004h, 000h, 0c7h, 046h, 0cah, 004h ; 0x0860
        DB 000h, 0c4h, 05eh, 0f2h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h, 008h ; 0x0870
        CALL    FAR PTR @Op31_2994$qnv                 ; 0x087c 9a +st3 -> (31,0x2994) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0c6h, 089h, 046h, 0c4h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch ; 0x0881
        DB 066h, 0ffh, 076h, 0c8h, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h ; 0x0890
        CALL    FAR PTR @Op31_1644$qnv                 ; 0x089a 9a +st3 -> (31,0x1644) EMITTED
        DB 083h                                        ; 0x089f
        DB 0c4h, 00ch, 0c4h, 05eh, 0f2h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h, 008h ; 0x08a0
        CALL    FAR PTR @Op31_3677$qnv                 ; 0x08ad 9a +st3 -> (31,0x3677) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 010h, 066h, 089h, 046h ; 0x08b2
        DB 0deh, 033h, 0f6h, 0ebh, 039h, 066h, 08bh, 046h, 0deh, 066h, 089h, 046h, 0e6h, 0c4h, 05eh, 0e6h ; 0x08c0
        DB 026h, 08bh, 007h, 005h, 002h, 000h, 001h, 046h, 0deh, 0c4h, 05eh, 0e6h, 026h, 083h, 07fh, 00eh ; 0x08d0
        DB 01ah, 075h, 01ah, 066h, 06ah, 000h, 0c4h, 05eh, 0e6h, 026h, 0c4h, 05fh, 004h, 026h, 0ffh, 077h ; 0x08e0
        DB 006h, 026h, 0ffh, 077h, 004h                ; 0x08f0
        CALL    FAR PTR @Op25_05af$qnv                 ; 0x08f5 9a +st3 -> (25,0x05af) EMITTED
        DB 083h, 0c4h, 008h, 046h, 0c4h, 05eh          ; 0x08fa
        DB 0f2h, 026h, 0c4h, 05fh, 00ch, 026h, 039h, 077h, 004h, 07fh, 0bah, 016h, 08dh, 046h, 092h, 050h ; 0x0900
        CALL    FAR PTR @Op20_1744$qnv            ; 0x02f9 9a +st3 -> (20,0x1744) X2942
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0d0h, 050h ; 0x0915
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x091d 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch ; 0x0922
        CALL    FAR PTR @Op20_0be7$qnv                 ; 0x092b 9a +st3 -> (20,0x0be7) EMITTED
        DB 083h, 0c4h, 004h, 057h, 016h, 08dh, 046h, 0a0h, 050h ; 0x0930
        CALL    FAR PTR ENDPAINT                  ; 0x0322 9a +st3 -> USER.40 ENDPAINT
        DB 0e9h, 0abh                                  ; 0x093e
        DB 000h, 0e9h, 0a8h, 000h                      ; 0x0940
        CALL    FAR PTR @Op29_0bd2$qnv            ; 0x032d 9a +st3 -> (29,0x0bd2) X2942
        DB 057h, 06ah, 063h                            ; 0x0949
        CALL    FAR PTR KILLTIMER                 ; 0x0335 9a +st3 -> USER.12 KILLTIMER
        DB 0c4h, 05eh, 0f2h, 026h, 0c7h, 047h, 024h, 004h, 000h, 0c4h, 05eh, 0f2h, 026h, 0c7h, 047h ; 0x0951
        DB 022h, 063h, 000h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 024h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h ; 0x0960
        DB 022h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h    ; 0x0970
        CALL    FAR PTR @Op17_05af$qnv            ; 0x0360 9a +st3 -> (17,0x05af) X2942
        DB 083h, 0c4h, 008h, 0ffh                      ; 0x097c
        DB 036h, 0eeh, 02bh, 06ah, 063h, 06ah, 064h, 066h, 06ah, 000h ; 0x0980
        CALL    FAR PTR SETTIMER                  ; 0x0373 9a +st3 -> USER.10 SETTIMER
        DB 03dh                                        ; 0x098f
        DB 063h, 000h, 074h, 012h, 06ah, 000h, 01eh, 068h, 02dh, 02ch, 01eh, 068h, 018h, 02ch ; 0x0990
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x099e 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x09a3
        DB 05dh, 04dh, 0cah, 00ah, 000h, 0ebh, 035h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 090h, 00eh, 0e8h ; 0x09b0; e8 -> 0x2124 cross-cell
        DB 062h, 017h, 083h, 0c4h, 004h, 0ebh, 025h, 057h, 06ah, 063h ; 0x09c0
        CALL    FAR PTR KILLTIMER                 ; 0x03b3 9a +st3 -> USER.12 KILLTIMER
        DB 0ebh                                        ; 0x09cf
        DB 01bh, 057h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h ; 0x09d0
        CALL    FAR PTR DEFWINDOWPROC             ; 0x03c5 9a +st3 -> USER.107 DEFWINDOWPROC
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cah, 00ah, 000h, 033h, 0d2h, 0b8h, 001h ; 0x09e1
        DB 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cah, 00ah, 000h, 07dh, 004h, 07dh, 004h ; 0x09f0
        DB 0b1h, 004h, 0afh, 004h, 088h, 004h, 020h, 003h, 07dh, 003h, 0b2h, 003h, 02ch, 005h, 02ch, 005h ; 0x0a00
        DB 02ch, 005h, 06dh, 004h, 0eah, 002h, 0b5h, 004h, 0b7h, 004h, 02ch, 005h, 0b9h, 004h, 02ah, 005h ; 0x0a10
        DB 02ch, 005h, 0eah, 002h                      ; 0x0a20
FN0a24:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h ; 0x0a24
        DB 001h                                        ; 0x0a30
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x041a 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 033h, 0c0h, 08bh, 0f8h, 08bh, 0f0h, 0ebh, 03bh ; 0x0a36
        DB 0c4h, 05eh, 00ah, 026h, 08ah, 007h, 098h, 03dh, 05ch, 000h, 075h, 01ch, 00bh, 0f6h, 074h, 014h ; 0x0a40
        DB 0ffh, 076h, 006h, 0ffh, 076h, 00eh, 06ah, 000h, 08dh, 086h, 0feh, 0feh, 016h, 050h ; 0x0a50
        CALL    FAR PTR SENDMESSAGE               ; 0x0447 9a +st3 -> USER.111 SENDMESSAGE
        DB 047h, 033h, 0f6h, 0ebh, 00bh, 0c4h, 05eh, 00ah, 026h, 08ah, 007h, 088h, 082h ; 0x0a63
        DB 0feh, 0feh, 046h, 0c6h, 082h, 0feh, 0feh, 000h, 0ffh, 046h, 00ah, 08bh, 046h, 008h, 0ffh, 04eh ; 0x0a70
        DB 008h, 00bh, 0c0h, 075h, 0bbh, 00bh, 0f6h, 074h, 014h, 0ffh, 076h, 006h, 0ffh, 076h, 00eh, 06ah ; 0x0a80
        DB 000h, 08dh, 086h, 0feh, 0feh, 016h, 050h    ; 0x0a90
        CALL    FAR PTR SENDMESSAGE               ; 0x0480 9a +st3 -> USER.111 SENDMESSAGE
        DB 047h, 08bh, 0c7h, 05fh                      ; 0x0a9c
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0aa0
FN0aa8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0aa8
        DB 08eh, 0d8h, 0b8h, 002h, 001h                ; 0x0ab0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x049e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 0c7h, 046h, 0fch, 001h          ; 0x0aba
        DB 000h, 033h, 0c0h, 08bh, 0f8h, 08bh, 0f0h, 0ebh, 049h, 0c4h, 05eh, 00ch, 026h, 08ah, 007h, 098h ; 0x0ac0
        DB 03dh, 05ch, 000h, 075h, 02ah, 00bh, 0f6h, 074h, 022h, 083h, 07eh, 0fch, 000h, 074h, 007h, 0c7h ; 0x0ad0
        DB 046h, 0fch, 000h, 000h, 0ebh, 014h, 016h, 08dh, 086h, 0fch, 0feh, 050h, 0ffh, 076h, 008h, 0ffh ; 0x0ae0
        DB 076h, 006h                                  ; 0x0af0
        CALL    FAR PTR @Op25_074e$qnv            ; 0x04db 9a +st3 -> (25,0x074e) X2942
        DB 083h, 0c4h, 008h, 047h, 033h, 0f6h, 0ebh, 00bh, 0c4h ; 0x0af7
        DB 05eh, 00ch, 026h, 08ah, 007h, 088h, 082h, 0fch, 0feh, 046h, 0c6h, 082h, 0fch, 0feh, 000h, 0ffh ; 0x0b00
        DB 046h, 00ch, 08bh, 046h, 00ah, 0ffh, 04eh, 00ah, 00bh, 0c0h, 075h, 0adh, 00bh, 0f6h, 074h, 01bh ; 0x0b10
        DB 083h, 07eh, 0fch, 000h, 075h, 015h, 016h, 08dh, 086h, 0fch, 0feh, 050h, 0ffh, 076h, 008h, 0ffh ; 0x0b20
        DB 076h, 006h                                  ; 0x0b30
        CALL    FAR PTR @Op25_074e$qnv            ; 0x051b 9a +st3 -> (25,0x074e) X2942
        DB 083h, 0c4h, 008h, 047h, 08bh, 0c7h, 05fh, 05eh, 08dh ; 0x0b37
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x0b40
FN0b46:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0b46
        DB 033h, 0c0h                                  ; 0x0b50
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x053b 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 00ah, 08bh, 046h, 010h, 026h, 089h, 047h ; 0x0b57
        DB 002h, 0c4h, 05eh, 00ah, 08bh, 046h, 014h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 00ah, 08bh, 046h ; 0x0b60
        DB 00eh, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 08bh, 046h, 012h, 026h, 089h, 047h, 004h, 01fh, 05dh ; 0x0b70
        DB 04dh, 0cbh                                  ; 0x0b80
FN0b82:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0b82
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0577 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 076h, 006h, 08bh, 07eh, 008h, 0ebh, 014h, 03bh, 0f7h, 075h ; 0x0b93
        DB 008h, 0b0h, 001h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh, 056h ; 0x0ba0
        CALL    FAR PTR GETPARENT                 ; 0x0593 9a +st3 -> USER.46 GETPARENT
        DB 08bh                                        ; 0x0baf
        DB 0f0h, 00bh, 0f6h, 075h, 0e8h, 0b0h, 000h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0bb0; e8 -> 0x0c67 cross-cell

SEG34C  ENDS
        END
