; U050F944.ASM - UNLOCK.EXE ord-22 cell [0x050f,0x0944) (1077 B of 4842; seg 22 gid 0x10a8, census (walk)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 4,842; fixup TABLES DIFFER (156/156 records, identical soffset sets; 1 far-call targets shifted per binary: H -> 0x0d1a, U -> 0x0d11); data differs at 112 B in 38 clusters of the per-binary DGROUP-immediate class (
;         [0x009c,0x009e) [0x00b1,0x00b3) [0x00bb,0x00ca) [0x00e7,0x00e9)
;         [0x00f5,0x0106) [0x0119,0x011b) [0x0123,0x012a) [0x0133,0x0139)
;         [0x0167,0x0169) [0x0173,0x0179) [0x01a8,0x01aa) [0x01c2,0x01ca)
;         [0x01d4,0x01dc) [0x01e7,0x01ed) [0x01f7,0x01f9) [0x024e,0x0250)
;         [0x0267,0x0269) [0x0280,0x0282) [0x0299,0x029b) [0x02b9,0x02bb)
;         [0x02c4,0x02c6) [0x0320,0x0326) [0x0341,0x0352) [0x035f,0x0365)
;         [0x039f,0x03a5) [0x0420,0x0422) [0x0453,0x045c) [0x04f1,0x04f3)
;         [0x09d7,0x09d9) [0x0a53,0x0a5c) [0x0a75,0x0a77) [0x0c8b,0x0c8d)
;         [0x0cba,0x0cbc) [0x0ff3,0x0ff5) [0x105d,0x105f) [0x10b8,0x10ba)
;         [0x1140,0x1142) [0x1155,0x1157)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 65 fns (1E-class) 4,137 B + 12 runs 705 B = 4,842 checksum-true (both binaries, identical span tables); 156 fixups by-tgt 1:83 11:2 12:3 17:2 21:1 22:4 23:1 25:7 37:24 8:13 IMP:16; by-stype st3 156; 156 far-call sites.; 16 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 b472da58412d4d4ce3dd445427f57d4b fixups 47 span 1077 B
; DEBT CLASSES: st3 -> (1,*) CRT x83, (11,*) x2, (12,*) x3, (17,*) x2, (21,*) x1, (23,*) x1, (25,*) x7, (37,*) x24, (8,*) x13, (IMP,*) x16 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op22_* set); IMP:x16 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; 4 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG22C group in both EXE RSPs target-offset order (this chain slots between the S43PB2E pad (SEG21C) and the S43PB2F pad (SEG23C..SEG25C; ticket 001-exe-w7, the S43PB2B split); DEF ordinal 22 by first appearance); BYTE SEGDEF at the 0x050f start; mints 3 (the EXT43 @Op22_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op12_02fb$qnv:FAR
        EXTRN   @Op12_0331$qnv:FAR
        EXTRN   @Op12_036f$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op23_0d11$qnv:FAR
        EXTRN   @Op37_03cc$qnv:FAR
        EXTRN   @Op37_05e2$qnv:FAR
        EXTRN   @Op37_0606$qnv:FAR
        EXTRN   @Op37_062a$qnv:FAR
        EXTRN   @Op37_064e$qnv:FAR
        EXTRN   @Op37_0672$qnv:FAR
        EXTRN   @Op37_0d03$qnv:FAR
        EXTRN   @Op37_0d82$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op37_0fbc$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0ffb$qnv:FAR
        EXTRN   @Op37_1349$qnv:FAR
        EXTRN   @Op8_022a$qnv:FAR
        EXTRN   @Op8_0289$qnv:FAR

        PUBLIC  @Op22_054e$qnv
        PUBLIC  @Op22_060b$qnv
        PUBLIC  @Op22_06c8$qnv
        PUBLIC  @Op22_0689$qnv
        PUBLIC  @Op22_06fa$qnv
        PUBLIC  @Op22_0740$qnv
        PUBLIC  @Op22_0763$qnv
        PUBLIC  @Op22_0855$qnv
        PUBLIC  @Op22_0885$qnv
        PUBLIC  @Op22_08b6$qnv
        PUBLIC  @Op22_08df$qnv

SEG22C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG22C

FN050f:
        DB 08ch                                        ; 0x050f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0510
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x051c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h                      ; 0x0521
        CALL    FAR PTR @Op37_0d82$qnv                 ; 0x0525 9a +st3 -> (37,0x0d82) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch          ; 0x052a
        DB 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0530
        CALL    FAR PTR @Op8_022a$qnv                  ; 0x0539 9a +st3 -> (8,0x022a) EMITTED
        DB 083h, 0c4h                                  ; 0x053e
        DB 004h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0540
FN054e:
@Op22_054e$qnv:                          ; = FN054E (the SEG22C wiring public)
        DB 08ch, 0d0h                                  ; 0x054e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0550
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x055b 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h                      ; 0x0560
        CALL    FAR PTR @Op37_05e2$qnv                 ; 0x0564 9a +st3 -> (37,0x05e2) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h    ; 0x0569
        DB 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0570
        CALL    FAR PTR @Op8_022a$qnv                  ; 0x0578 9a +st3 -> (8,0x022a) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x057d
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0580
FN058d:
        DB 08ch, 0d0h, 090h                            ; 0x058d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0590
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x059a 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h                                        ; 0x059f
        DB 0ffh, 076h, 006h                            ; 0x05a0
        CALL    FAR PTR @Op37_062a$qnv                 ; 0x05a3 9a +st3 -> (37,0x062a) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h ; 0x05a8
        DB 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah    ; 0x05b0
        CALL    FAR PTR @Op8_022a$qnv                  ; 0x05b7 9a +st3 -> (8,0x022a) EMITTED
        DB 083h, 0c4h, 004h, 08bh                      ; 0x05bc
        DB 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x05c0
FN05cc:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x05cc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x05d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05d9 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh                                  ; 0x05de
        DB 076h, 006h                                  ; 0x05e0
        CALL    FAR PTR @Op37_0672$qnv                 ; 0x05e2 9a +st3 -> (37,0x0672) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x05e7
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah          ; 0x05f0
        CALL    FAR PTR @Op8_022a$qnv                  ; 0x05f6 9a +st3 -> (8,0x022a) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 056h                ; 0x05fb
        DB 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0600
FN060b:
@Op22_060b$qnv:                          ; = FN060B (the SEG22C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x060b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0610
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0618 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h                            ; 0x061d
        DB 006h                                        ; 0x0620
        CALL    FAR PTR @Op37_0606$qnv                 ; 0x0621 9a +st3 -> (37,0x0606) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh ; 0x0626
        DB 076h, 0fch, 0ffh, 076h, 0fah                ; 0x0630
        CALL    FAR PTR @Op8_022a$qnv                  ; 0x0635 9a +st3 -> (8,0x022a) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 056h, 0fch          ; 0x063a
        DB 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0640
FN064a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x064a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x0650
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0657 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h                      ; 0x065c
        CALL    FAR PTR @Op37_064e$qnv                 ; 0x0660 9a +st3 -> (37,0x064e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h ; 0x0665
        DB 0fch, 0ffh, 076h, 0fah                      ; 0x0670
        CALL    FAR PTR @Op8_022a$qnv                  ; 0x0674 9a +st3 -> (8,0x022a) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 056h, 0fch, 08bh    ; 0x0679
        DB 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0680
FN0689:
@Op22_0689$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0689
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x0690
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0696 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h                      ; 0x069b
        CALL    FAR PTR @Op37_064e$qnv                 ; 0x069f 9a +st3 -> (37,0x064e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 0fch ; 0x06a4
        DB 0ffh, 076h, 0fah                            ; 0x06b0
        CALL    FAR PTR @Op8_022a$qnv                  ; 0x06b3 9a +st3 -> (8,0x022a) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 056h, 0fch, 08bh, 046h ; 0x06b8
        DB 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x06c0
FN06c8:
@Op22_06c8$qnv:                          ; = FN06C8 (the SEG22C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x06c8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x06d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06d4 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x06d9
        CALL    FAR PTR @Op37_1349$qnv                 ; 0x06e0 9a +st3 -> (37,0x1349) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f0h, 056h          ; 0x06e5
        CALL    FAR PTR @Op8_0289$qnv                  ; 0x06eb 9a +st3 -> (8,0x0289) EMITTED
        DB 083h, 0c4h, 002h, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x06f0
FN06fa:
@Op22_06fa$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x06fa
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0700
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0706 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h                ; 0x070b
        DB 006h                                        ; 0x0710
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x0711 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0716
FN071d:
        DB 08ch, 0d0h, 090h                            ; 0x071d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0720
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0729 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h                                  ; 0x072e
        DB 008h, 0ffh, 076h, 006h                      ; 0x0730
        CALL    FAR PTR @Op37_0fbc$qnv                 ; 0x0734 9a +st3 -> (37,0x0fbc) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0739
FN0740:
@Op22_0740$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0740
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x074c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0751
        CALL    FAR PTR @Op37_0ffb$qnv                 ; 0x0757 9a +st3 -> (37,0x0ffb) EMITTED
        DB 083h, 0c4h, 004h, 01fh                      ; 0x075c
        DB 05dh, 04dh, 0cbh                            ; 0x0760
FN0763:
@Op22_0763$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0763
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0770 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op37_03cc$qnv                 ; 0x0775 9a +st3 -> (37,0x03cc) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh          ; 0x077a
        DB 0ach, 0d0h, 010h, 066h, 03bh, 046h, 006h, 072h, 002h, 0ebh, 027h, 066h, 0ffh, 076h, 006h ; 0x0780
        CALL    FAR PTR @Op37_0d03$qnv                 ; 0x078f 9a +st3 -> (37,0x0d03) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x0794
        DB 0fah, 000h, 074h, 017h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x07a0
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x07aa 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h                                        ; 0x07af
        DB 0c4h, 004h, 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 08dh, 066h, 0feh ; 0x07b0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x07c0
FN07c4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h ; 0x07c4
        DB 000h                                        ; 0x07d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07d1 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00ah, 057h, 0ffh, 076h, 008h, 0ffh ; 0x07d6
        DB 076h, 006h                                  ; 0x07e0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x07e2 9a ff ff 00 00 - st3 -> (22,0x0ac1) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 006h, 089h, 046h, 0fch, 0beh, 001h, 000h ; 0x07e7
        DB 0ebh, 020h, 066h, 00fh, 0bfh, 0c7h, 066h, 06bh, 0c0h, 064h, 066h, 00fh, 0bfh, 0d6h, 066h, 003h ; 0x07f0
        DB 0c2h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0800
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0809 9a ff ff 00 00 - st3 -> (22,0x0bdb) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h                                  ; 0x080e
        DB 008h, 046h, 03bh, 076h, 0fch, 07eh, 0dbh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0810
FN0820:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0820
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x082c 9a +st3 -> (1,0x41cb) EMITTED
        DB 068h, 081h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 086h, 0ffh, 083h, 0c4h ; 0x0831; e8 -> 0x07c4 intra-cell
        DB 006h, 068h, 082h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 076h, 0ffh, 083h, 0c4h ; 0x0840; e8 -> 0x07c4 intra-cell
        DB 006h, 01fh, 05dh, 04dh, 0cbh                ; 0x0850
FN0855:
@Op22_0855$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0855
        DB 0c0h                                        ; 0x0860
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0861 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0b0h, 0ffh ; 0x0866; e8 -> 0x0820 intra-cell
        DB 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0870
        CALL    FAR PTR @Op12_02fb$qnv                 ; 0x0879 9a +st3 -> (12,0x02fb) EMITTED
        DB 083h, 0c4h                                  ; 0x087e
        DB 004h, 01fh, 05dh, 04dh, 0cbh                ; 0x0880
FN0885:
@Op22_0885$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0885
        DB 0c0h                                        ; 0x0890
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0891 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h                      ; 0x0896
        CALL    FAR PTR @Op12_036f$qnv                 ; 0x089a 9a +st3 -> (12,0x036f) EMITTED
        DB 083h                                        ; 0x089f
        DB 0c4h, 004h, 00ah, 0c0h, 075h, 00ch, 066h, 0ffh, 076h, 006h ; 0x08a0
        CALL    FAR PTR @Op12_0331$qnv                 ; 0x08aa 9a +st3 -> (12,0x0331) EMITTED
        DB 083h                                        ; 0x08af
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh          ; 0x08b0
FN08b6:
@Op22_08b6$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x08b6
        DB 033h, 0c0h                                  ; 0x08c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08c2 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 068h, 06fh, 032h, 000h, 000h, 0ffh, 076h, 008h ; 0x08c7
        DB 0ffh, 076h, 006h                            ; 0x08d0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x08d3 9a ff ff 00 00 - st3 -> (22,0x0bb3) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x08d8
FN08df:
@Op22_08df$qnv:
        DB 08ch                                        ; 0x08df
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x08e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08ec 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 0b9h, 002h, 000h, 0bbh, 038h, 009h, 066h ; 0x08f1
        DB 02eh, 08bh, 007h, 066h, 03bh, 046h, 0fah, 074h, 007h, 083h, 0c3h, 004h, 0e2h, 0f1h, 0ebh, 01fh ; 0x0900
        DB 003h, 0c9h, 003h, 0d9h, 02eh, 0ffh, 067h, 004h, 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0910
        DB 0cbh                                        ; 0x0920
        CALL    FAR PTR @Op23_0d11$qnv                 ; 0x0921 9a +st3 -> (23,0x0d11) EMITTED
        DB 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b0h ; 0x0926
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 001h, 032h, 000h, 000h, 06fh, 032h, 000h, 000h ; 0x0930
        DB 018h, 009h, 021h, 009h                      ; 0x0940

SEG22C  ENDS
        END
