; U051395D.ASM - UNLOCK.EXE ord-33 cell [0x0513,0x095d) (1098 B of 3637; seg 33 gid 0x1100, relay band; the U-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 3,660 / UNLOCK 3,637
;         (delta +23); fn counts 37/37 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 104/103 records;
;         the size difference is a per-ord shift staircase of 1 localized
;         step events +23@0x0e2a; masked non-fixup twin delta 28 B in
;         [[3189, 3191], [3603, 3618], [3626, 3637]] clusters.
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 37/37 EQUAL count, span tables per binary (H fn 3,650 B + runs 10; U fn 3,627 B + runs 10; checksum-true both); fixups 104 H / 103 U; by-stype H st3 104; U st3 103. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 c135f4b1aa12f764472cac3df0206fed fixups 34 span 1098 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x39, (18,*) x1, (19,*) x2, (20,*) x2, (22,*) x8, (25,*) x6, (26,*) x1, (35,*) x3, (36,*) x20, (37,*) x14, (38,*) x4, (4,*) x3 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op33_* set (x7)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG33C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3C pad was - between the SEG32C cells and the SEG34C cells; ticket 001-exe-w10a, the S43PB3C retirement - SEG33C was its only coverage; DEF ordinal 33 by first appearance); BYTE SEGDEF at the 0x0513 start; mints 15 (the relay mint law: every walked fn start of this side; the EXT43 @Op33_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_054e$qnv:FAR
        EXTRN   @Op22_06c8$qnv:FAR
        EXTRN   @Op22_0fff$qnv:FAR
        EXTRN   @Op25_1302$qnv:FAR
        EXTRN   @Op25_1450$qnv:FAR
        EXTRN   @Op35_190a$qnv:FAR
        EXTRN   @Op36_027d$qnv:FAR
        EXTRN   @Op36_03a2$qnv:FAR
        EXTRN   @Op36_03f2$qnv:FAR
        EXTRN   @Op36_0457$qnv:FAR
        EXTRN   @Op37_029c$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR
        EXTRN   @Op37_15d9$qnv:FAR
        EXTRN   @Op4_14d8$qnv:FAR

        PUBLIC  @Op33_0513$qnv
        PUBLIC  @Op33_05fc$qnv
        PUBLIC  @Op33_0649$qnv
        PUBLIC  @Op33_0678$qnv
        PUBLIC  @Op33_06b5$qnv
        PUBLIC  @Op33_06ec$qnv
        PUBLIC  @Op33_0752$qnv
        PUBLIC  @Op33_079b$qnv
        PUBLIC  @Op33_07b9$qnv
        PUBLIC  @Op33_07d7$qnv
        PUBLIC  @Op33_07f5$qnv
        PUBLIC  @Op33_0813$qnv
        PUBLIC  @Op33_0834$qnv
        PUBLIC  @Op33_0860$qnv
        PUBLIC  @Op33_092d$qnv

SEG33C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG33C

FN0513:
@Op33_0513$qnv:                          ; = FN0513 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x0513
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0520 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 066h, 068h, 000h, 000h, 001h, 000h ; 0x0525
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x0530 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x0535
        CALL    FAR PTR @Op37_029c$qnv                 ; 0x053e 9a +st3 -> (37,0x029c) EMITTED
        DB 050h                                        ; 0x0543
        CALL    FAR PTR @Op22_0fff$qnv                 ; 0x0544 9a +st3 -> (22,0x0fff) EMITTED
        DB 083h, 0c4h, 002h, 00ah, 0c0h, 00fh, 084h    ; 0x0549
        DB 09fh, 000h, 016h, 08dh, 046h, 0f2h, 050h, 057h ; 0x0550
        CALL    FAR PTR @Op36_027d$qnv                 ; 0x0558 9a +st3 -> (36,0x027d) EMITTED
        DB 083h, 0c4h, 006h                            ; 0x055d
        DB 08bh, 0f0h, 050h                            ; 0x0560
        CALL    FAR PTR @Op22_0fff$qnv                 ; 0x0563 9a +st3 -> (22,0x0fff) EMITTED
        DB 083h, 0c4h, 002h, 066h, 083h, 07eh, 0f2h, 000h ; 0x0568
        DB 07eh, 071h, 033h, 0f6h, 0ebh, 069h, 016h, 08dh, 046h, 0f6h, 050h, 057h ; 0x0570
        CALL    FAR PTR @Op36_03a2$qnv                 ; 0x057c 9a +st3 -> (36,0x03a2) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 0f0h, 066h, 08bh, 046h, 0f6h, 066h, 03bh, 046h, 0f2h, 07ch, 002h ; 0x0581
        DB 0ebh, 051h, 066h, 0c7h, 046h, 0eeh, 000h, 000h, 001h, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0590
        DB 016h, 08dh, 046h, 0eeh, 050h, 057h          ; 0x05a0
        CALL    FAR PTR @Op36_03f2$qnv                 ; 0x05a6 9a +st3 -> (36,0x03f2) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 0f0h                ; 0x05ab
        DB 083h, 0feh, 0d9h, 075h, 002h, 033h, 0f6h, 00bh, 0f6h, 075h, 01bh, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x05b0
        DB 0fah, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 008h ; 0x05c0
        CALL    FAR PTR @Op36_0457$qnv                 ; 0x05c9 9a +st3 -> (36,0x0457) EMITTED
        DB 083h, 0c4h                                  ; 0x05ce
        DB 00ah, 08bh, 0f0h, 050h, 0ebh, 001h, 056h    ; 0x05d0
        CALL    FAR PTR @Op22_0fff$qnv                 ; 0x05d7 9a +st3 -> (22,0x0fff) EMITTED
        DB 083h, 0c4h, 002h, 00bh                      ; 0x05dc
        DB 0f6h, 074h, 093h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x05e0
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x05e9 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h                                  ; 0x05ee
        DB 004h, 08bh, 0c6h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x05f0
FN05fc:
@Op33_05fc$qnv:                          ; = FN05FC (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x05fc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0600
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0609 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh                                  ; 0x060e
        DB 046h, 006h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 01fh, 016h, 08dh, 046h ; 0x0610
        DB 0fah, 050h                                  ; 0x0620
        CALL    FAR PTR @Op22_06c8$qnv                 ; 0x0622 9a +st3 -> (22,0x06c8) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x0627
        CALL    FAR PTR @Op37_15d9$qnv                 ; 0x062a 9a +st3 -> (37,0x15d9) EMITTED
        DB 0c4h                                        ; 0x062f
        DB 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 08bh, 056h, 0fch, 08bh ; 0x0630
        DB 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0640
FN0649:
@Op33_0649$qnv:                          ; = FN0649 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0649
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0650
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0655 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 066h, 068h, 063h          ; 0x065a
        DB 06ch, 075h, 074h                            ; 0x0660
        CALL    FAR PTR @Op25_1302$qnv                 ; 0x0663 9a +st3 -> (25,0x1302) EMITTED
        DB 083h, 0c4h, 006h, 052h, 050h, 00eh, 0e8h, 08bh ; 0x0668; e8 -> 0x05fc intra-cell
        DB 0ffh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0670
FN0678:
@Op33_0678$qnv:                          ; = FN0678 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0678
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x0680
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0685 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh          ; 0x068a
        DB 007h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 066h ; 0x0690
        DB 026h, 089h, 007h, 0c4h, 05eh, 00ah, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 007h, 08dh, 066h ; 0x06a0
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x06b0
FN06b5:
@Op33_06b5$qnv:                          ; = FN06B5 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x06b5
        DB 002h, 000h                                  ; 0x06c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06c2 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 007h, 089h, 046h, 0fch ; 0x06c7
        DB 0c4h, 05eh, 00ah, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 08bh ; 0x06d0
        DB 046h, 0fch, 026h, 089h, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x06e0
FN06ec:
@Op33_06ec$qnv:                          ; = FN06EC (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x06ec
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x06f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06f8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h                            ; 0x06fd
        DB 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 026h, 03bh, 007h, 07dh, 017h, 08bh, 046h, 006h, 005h ; 0x0700
        DB 004h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 095h, 0ffh ; 0x0710; e8 -> 0x06b5 intra-cell
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 006h, 026h, 03bh, 047h ; 0x0720
        DB 006h, 07eh, 01bh, 08bh, 046h, 006h, 005h, 006h, 000h, 0ffh, 076h, 008h, 050h, 08bh, 046h, 006h ; 0x0730
        DB 005h, 002h, 000h, 0ffh, 076h, 008h, 050h, 00eh, 0e8h, 06ah, 0ffh, 083h, 0c4h, 008h, 01fh, 05dh ; 0x0740; e8 -> 0x06b5 intra-cell
        DB 04dh, 0cbh                                  ; 0x0750
FN0752:
@Op33_0752$qnv:                          ; = FN0752 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x0752
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x075f 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0eeh, 050h                ; 0x0764
        CALL    FAR PTR @Op35_190a$qnv                 ; 0x0769 9a +st3 -> (35,0x190a) EMITTED
        DB 083h, 0c4h                                  ; 0x076e
        DB 004h, 08bh, 05eh, 006h, 0c1h, 0ebh, 003h, 08dh, 046h, 0eeh, 003h, 0d8h, 036h, 08ah, 007h, 0b4h ; 0x0770
        DB 000h, 08ah, 04eh, 006h, 080h, 0e1h, 007h, 0d3h, 0f8h, 0a8h, 001h, 074h, 005h, 0b8h, 001h, 000h ; 0x0780
        DB 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0790
FN079b:
@Op33_079b$qnv:                          ; = FN079B (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x079b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x07a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07a7 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 038h, 00eh, 0e8h                      ; 0x07ac; e8 -> 0x0752 intra-cell
        DB 0a0h, 0ffh, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x07b0
FN07b9:
@Op33_07b9$qnv:                          ; = FN07B9 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x07b9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x07c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07c5 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 03ah, 00eh, 0e8h, 082h, 0ffh          ; 0x07ca; e8 -> 0x0752 intra-cell
        DB 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh    ; 0x07d0
FN07d7:
@Op33_07d7$qnv:                          ; = FN07D7 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x07d7
        DB 0d8h, 033h, 0c0h                            ; 0x07e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07e3 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 037h, 00eh, 0e8h, 064h, 0ffh, 083h, 0c4h ; 0x07e8; e8 -> 0x0752 intra-cell
        DB 002h, 01fh, 05dh, 04dh, 0cbh                ; 0x07f0
FN07f5:
@Op33_07f5$qnv:                          ; = FN07F5 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x07f5
        DB 0c0h                                        ; 0x0800
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0801 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 039h, 00eh, 0e8h, 046h, 0ffh, 083h, 0c4h, 002h, 01fh ; 0x0806; e8 -> 0x0752 intra-cell
        DB 05dh, 04dh, 0cbh                            ; 0x0810
FN0813:
@Op33_0813$qnv:                          ; = FN0813 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0813
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0820 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c7h, 046h, 0fch, 001h, 000h, 08bh, 046h, 0fch, 08dh, 066h, 0feh ; 0x0825
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0830
FN0834:
@Op33_0834$qnv:                          ; = FN0834 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0834
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0840 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 066h, 068h ; 0x0845
        DB 054h, 045h, 058h, 054h, 090h, 00eh, 0e8h, 007h, 000h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x0850; e8 -> 0x0860 intra-cell
FN0860:
@Op33_0860$qnv:                          ; = FN0860 (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x0860
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x086d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h ; 0x0872
        CALL    FAR PTR @Op4_14d8$qnv                  ; 0x087a 9a +st3 -> (4,0x14d8) EMITTED
        DB 083h                                        ; 0x087f
        DB 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh, 084h, 08dh ; 0x0880
        DB 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah    ; 0x0890
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x0897 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h                      ; 0x089c
        DB 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 089h, 046h, 0f2h, 066h, 081h, 07eh, 0f2h ; 0x08a0
        DB 0ffh, 000h, 000h, 000h, 07eh, 008h, 066h, 0c7h, 046h, 0f2h, 0ffh, 000h, 000h, 000h, 0ffh, 076h ; 0x08b0
        DB 0fch, 0ffh, 076h, 0fah                      ; 0x08c0
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x08c4 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0fah, 066h    ; 0x08c9
        DB 026h, 08bh, 007h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 00ch, 08ah, 046h, 0f2h, 026h, 088h, 007h ; 0x08d0
        DB 033h, 0f6h, 0ebh, 010h, 0c4h, 05eh, 0f6h, 003h, 0deh, 026h, 08ah, 007h, 0c4h, 05eh, 00ch, 026h ; 0x08e0
        DB 088h, 040h, 001h, 046h, 066h, 00fh, 0bfh, 0c6h, 066h, 03bh, 046h, 0f2h, 07ch, 0e6h, 0ffh, 076h ; 0x08f0
        DB 0fch, 0ffh, 076h, 0fah                      ; 0x0900
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x0904 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0fch, 0ffh    ; 0x0909
        DB 076h, 0fah                                  ; 0x0910
        CALL    FAR PTR @Op25_1450$qnv                 ; 0x0912 9a +st3 -> (25,0x1450) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 009h, 0ebh, 007h, 0c4h, 05eh ; 0x0917
        DB 00ch, 026h, 0c6h, 007h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0920
FN092d:
@Op33_092d$qnv:                          ; = FN092D (the SEG33C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x092d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0930
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0939 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh                                  ; 0x093e
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 066h, 068h, 054h, 045h, 058h ; 0x0940
        DB 054h, 090h, 00eh, 0e8h, 007h, 000h, 083h, 0c4h, 00eh, 01fh, 05dh, 04dh, 0cbh ; 0x0950; e8 -> 0x095d cross-cell

SEG33C  ENDS
        END
