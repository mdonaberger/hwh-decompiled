; U0583A75.ASM - UNLOCK.EXE ord-5 cell [0x0583,0x0a75) (1266 B of 15985; seg 5 gid 0x1020, relay band; the U-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 15,689 / UNLOCK 15,985
;         (delta -296); fn counts 106/106 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 274/278 records;
;         the size difference is a per-ord shift staircase of 6 localized
;         step events -1@0x1427 -1@0x1444 -212@0x17fb +14@0x183a
;         -95@0x18df -1@0x193c; masked non-fixup twin delta 9292 B in
;         [[19, 29], [108, 119], [282, 284], [1628, 1634], [1735, 1737],
;         [1761, 1780], [1795, 1797], [1811, 1813], [1832, 1834], [1864,
;         1866], [1973, 1975], [2740, 2742], [2751, 2753], [2761, 2771],
;         [2786, 2788], [2802, 2804], [2844, 2846], [2855, 2857], [2865,
;         2875], [2890, 2892], [2906, 2908], [2923, 2925], [2949, 2951],
;         [2961, 2969], [3119, 3129], [3141, 3143], [3157, 3159], [3177,
;         3179], [3187, 3189], [3199, 3201], [3316, 3318], [3788, 3790],
;         [3815, 3817], [3836, 3838], [3861, 3863], [3874, 3885], [3927,
;         3929], [3940, 3942], [4053, 4055], [4153, 4155], [4228, 4230],
;         [4242, 4244], [4262, 4264], [4358, 4360], [4782, 4784], [4859,
;         4874], [4885, 4887], [4925, 4927], [4954, 4986], [5000, 5014],
;         [5026, 5032], [5079, 5081], [5149, 6626], [6634, 8584], [8592,
;         9152], [9160, 9389], [9398, 13602], [13610, 13795], [13803,
;         14053], [14061, 15689]] clusters.
; ord-5 SPEC NOTE (the bespoke flag, readout 001-exe-w10bc sec 2): UNLOCK is LONGER by 296 - the U-only ~292-B duplicated block at U[0x17ad,0x18d1) (e9 4b 01 jmp head, 4 live st3 rows (22,1547)x2/(37,2099)/(37,4156); all targets present in H's own ord-5 fixups at 0x640/0x2061/0x15e0 - a duplicated/re-encoded instance, not new logic) rides DB-verbatim in the U-side cells. NO H==U correspondence; per-side spans only.
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 106/106 EQUAL count, span tables per binary (H fn 14,137 B + runs 1,552; U fn 14,144 B + runs 1,841; checksum-true both); fixups 274 H / 278 U; by-stype H st3 274; U st3 278. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 9ee987e6b68779b6352202c7eb7cff8b fixups 28 span 1266 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x9, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x17, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); BYTE SEGDEF at the 0x0583 start; mints 18 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op22_060b$qnv:FAR
        EXTRN   @Op31_2994$qnv:FAR
        EXTRN   @Op31_29da$qnv:FAR
        EXTRN   @Op31_44f4$qnv:FAR
        EXTRN   @Op37_029c$qnv:FAR

        PUBLIC  @Op5_0583$qnv
        PUBLIC  @Op5_05c4$qnv
        PUBLIC  @Op5_0613$qnv
        PUBLIC  @Op5_062a$qnv
        PUBLIC  @Op5_0779$qnv
        PUBLIC  @Op5_07bc$qnv
        PUBLIC  @Op5_07f0$qnv
        PUBLIC  @Op5_083c$qnv
        PUBLIC  @Op5_08ae$qnv
        PUBLIC  @Op5_08e4$qnv
        PUBLIC  @Op5_0916$qnv
        PUBLIC  @Op5_094c$qnv
        PUBLIC  @Op5_098d$qnv
        PUBLIC  @Op5_09d3$qnv
        PUBLIC  @Op5_09f2$qnv
        PUBLIC  @Op5_0a11$qnv
        PUBLIC  @Op5_0a32$qnv
        PUBLIC  @Op5_0a51$qnv

SEG05C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN0583:
@Op5_0583$qnv:                          ; = FN0583 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0583
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0590 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h                            ; 0x0595
        CALL    FAR PTR @Op31_29da$qnv                 ; 0x0598 9a +st3 -> (31,0x29da) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x059d
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 066h, 0ffh, 076h, 008h ; 0x05a0
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 07ah, 0feh, 083h, 0c4h, 00ch, 08dh, 066h, 0feh ; 0x05b0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x05c0
FN05c4:
@Op5_05c4$qnv:                          ; = FN05C4 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h ; 0x05c4
        DB 000h                                        ; 0x05d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05d1 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 03bh, 046h, 00ah, 075h, 006h ; 0x05d6
        DB 0c6h, 046h, 0fdh, 001h, 0ebh, 023h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 066h ; 0x05e0
        DB 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h, 00eh ; 0x05f0
        DB 0e8h, 031h, 0feh, 083h, 0c4h, 00ch, 088h, 046h, 0fdh, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh ; 0x0600
        DB 05dh, 04dh, 0cbh                            ; 0x0610
FN0613:
@Op5_0613$qnv:                          ; = FN0613 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0613
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x061f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh          ; 0x0624
FN062a:
@Op5_062a$qnv:                          ; = FN062A (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x062a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x0630
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0637 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 044h                            ; 0x063c
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x063f 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x0644
        DB 0fah, 000h, 075h, 019h                      ; 0x0650
        CALL    FAR PTR @Op37_029c$qnv                 ; 0x0654 9a +st3 -> (37,0x029c) EMITTED
        DB 050h, 01eh, 068h, 0f7h, 009h, 01eh, 068h    ; 0x0659
        DB 0dah, 009h                                  ; 0x0660
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0662 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0e9h, 0ffh, 000h, 0c4h, 05eh, 0fah ; 0x0667
        DB 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0fah, 08bh, 046h, 008h, 026h, 089h ; 0x0670
        DB 047h, 01ah, 0c4h, 05eh, 0fah, 08bh, 046h, 00ah, 026h, 089h, 047h, 018h, 0ffh, 076h, 006h ; 0x0680
        CALL    FAR PTR @Op31_2994$qnv                 ; 0x068f 9a +st3 -> (31,0x2994) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 0fah, 026h, 089h, 057h, 016h, 026h, 089h ; 0x0694
        DB 047h, 014h, 0c4h, 05eh, 0fah, 066h, 026h, 0c7h, 047h, 008h, 041h, 04eh, 049h, 04dh, 066h, 06ah ; 0x06a0
        DB 000h                                        ; 0x06b0
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x06b1 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0fah, 026h, 089h, 057h, 022h ; 0x06b6
        DB 026h, 089h, 047h, 020h, 066h, 083h, 03eh, 030h, 04dh, 000h, 075h, 019h, 0c4h, 05eh, 0fah, 066h ; 0x06c0
        DB 08bh, 046h, 0fah, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 0fah, 066h, 026h, 089h, 007h, 066h ; 0x06d0
        DB 0a3h, 030h, 04dh, 0ebh, 039h, 0c4h, 05eh, 0fah, 066h, 0a1h, 030h, 04dh, 066h, 026h, 089h, 007h ; 0x06e0
        DB 0c4h, 01eh, 030h, 04dh, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 0fah, 066h, 026h, 089h, 047h ; 0x06f0
        DB 004h, 0c4h, 01eh, 030h, 04dh, 026h, 0c4h, 05fh, 004h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h ; 0x0700
        DB 007h, 0c4h, 01eh, 030h, 04dh, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh ; 0x0710
        DB 0fah, 026h, 0c6h, 047h, 02eh, 001h, 0c6h, 006h, 0dch, 008h, 001h, 0c4h, 05eh, 0fah, 026h, 0c6h ; 0x0720
        DB 047h, 02fh, 000h, 0c4h, 05eh, 0fah, 026h, 0c6h, 047h, 031h, 001h, 0c4h, 05eh, 0fah, 026h, 0c7h ; 0x0730
        DB 047h, 032h, 000h, 000h, 066h, 00fh, 0bfh, 006h, 030h, 05ah, 0c4h, 05eh, 0fah, 066h, 026h, 089h ; 0x0740
        DB 047h, 036h, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 034h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h ; 0x0750
        DB 047h, 03eh, 000h, 000h, 0c4h, 05eh, 0fah, 026h, 0c6h, 047h, 030h, 000h, 08bh, 056h, 0fch, 08bh ; 0x0760
        DB 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0770
FN0779:
@Op5_0779$qnv:                          ; = FN0779 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0779
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0780
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0785 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh          ; 0x078a
        DB 02eh, 000h, 075h, 024h, 08bh, 046h, 006h, 005h, 00ch, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h ; 0x0790
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 008h, 0fah, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c6h ; 0x07a0
        DB 047h, 02eh, 001h, 0c6h, 006h, 0dch, 008h, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x07b0
FN07bc:
@Op5_07bc$qnv:                          ; = FN07BC (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x07bc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x07c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07c8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h                            ; 0x07cd
        DB 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01ah, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x07d0
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 053h, 000h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x07e0; e8 -> 0x083c intra-cell
FN07f0:
@Op5_07f0$qnv:                          ; = FN07F0 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x07f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07fc 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 06eh, 0ffh, 083h, 0c4h, 004h, 0ffh, 076h ; 0x0801; e8 -> 0x0779 intra-cell
        DB 00ah                                        ; 0x0810
        CALL    FAR PTR @Op31_2994$qnv                 ; 0x0811 9a +st3 -> (31,0x2994) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 016h ; 0x0816
        DB 026h, 089h, 047h, 014h, 0c4h, 05eh, 006h, 08bh, 046h, 00ch, 026h, 001h, 047h, 01ah, 0c4h, 05eh ; 0x0820
        DB 006h, 08bh, 046h, 00eh, 026h, 001h, 047h, 018h, 01fh, 05dh, 04dh, 0cbh ; 0x0830
FN083c:
@Op5_083c$qnv:                          ; = FN083C (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x083c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0840
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0848 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh                            ; 0x084d
        DB 076h, 00ah, 08bh, 07eh, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 014h, 026h, 039h, 037h, 075h ; 0x0850
        DB 015h, 0c4h, 05eh, 006h, 026h, 039h, 07fh, 01ah, 075h, 00ch, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x0860
        DB 018h, 03bh, 046h, 00eh, 074h, 032h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0f9h, 0feh ; 0x0870; e8 -> 0x0779 intra-cell
        DB 083h, 0c4h, 004h, 056h                      ; 0x0880
        CALL    FAR PTR @Op31_2994$qnv                 ; 0x0884 9a +st3 -> (31,0x2994) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h    ; 0x0889
        DB 089h, 057h, 016h, 026h, 089h, 047h, 014h, 0c4h, 05eh, 006h, 026h, 089h, 07fh, 01ah, 0c4h, 05eh ; 0x0890
        DB 006h, 08bh, 046h, 00eh, 026h, 089h, 047h, 018h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x08a0
FN08ae:
@Op5_08ae$qnv:                          ; = FN08AE (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x08ae
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x08b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08ba 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x08bf
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0b0h, 0feh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 08bh ; 0x08c0; e8 -> 0x0779 intra-cell
        DB 046h, 00ah, 026h, 001h, 047h, 01ah, 0c4h, 05eh, 006h, 08bh, 046h, 00ch, 026h, 001h, 047h, 018h ; 0x08d0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x08e0
FN08e4:
@Op5_08e4$qnv:                          ; = FN08E4 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x08e4
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08f0 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x08f5
        DB 05fh, 014h, 026h, 0ffh, 037h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 02dh, 0ffh, 083h ; 0x0900; e8 -> 0x083c intra-cell
        DB 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh          ; 0x0910
FN0916:
@Op5_0916$qnv:                          ; = FN0916 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0916
        DB 033h, 0c0h                                  ; 0x0920
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0922 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h ; 0x0927
        DB 01ah, 0c4h, 05eh, 006h, 08bh, 046h, 00ch, 026h, 089h, 047h, 018h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0930
        DB 006h, 00eh, 0e8h, 034h, 0feh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0940; e8 -> 0x0779 intra-cell
FN094c:
@Op5_094c$qnv:                          ; = FN094C (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x094c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0950
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0958 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h                            ; 0x095d
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 012h, 0feh, 083h, 0c4h, 004h, 066h, 0ffh, 076h, 012h, 066h, 0ffh ; 0x0960; e8 -> 0x0779 intra-cell
        DB 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h ; 0x0970
        DB 014h                                        ; 0x0980
        CALL    FAR PTR @Op31_44f4$qnv                 ; 0x0981 9a +st3 -> (31,0x44f4) EMITTED
        DB 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh    ; 0x0986
FN098d:
@Op5_098d$qnv:                          ; = FN098D (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x098d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0990
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0999 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h                                  ; 0x099e
        DB 07eh, 00ah, 000h, 074h, 022h, 08bh, 046h, 006h, 005h, 024h, 000h, 0ffh, 076h, 008h, 050h, 0ffh ; 0x09a0
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 008h, 000h ; 0x09b0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x09b8 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 006h                            ; 0x09bd
        DB 026h, 0c6h, 047h, 02ch, 001h, 0ebh, 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 02ch, 000h, 01fh ; 0x09c0
        DB 05dh, 04dh, 0cbh                            ; 0x09d0
FN09d3:
@Op5_09d3$qnv:                          ; = FN09D3 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x09d3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09df 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 08ah, 046h, 00ah, 026h, 088h, 047h, 030h, 01fh, 05dh ; 0x09e4
        DB 04dh, 0cbh                                  ; 0x09f0
FN09f2:
@Op5_09f2$qnv:                          ; = FN09F2 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x09f2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09fe 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 03eh, 01fh, 05dh, 04dh ; 0x0a03
        DB 0cbh                                        ; 0x0a10
FN0a11:
@Op5_0a11$qnv:                          ; = FN0A11 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0a11
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a1d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 040h, 01fh, 05dh ; 0x0a22
        DB 04dh, 0cbh                                  ; 0x0a30
FN0a32:
@Op5_0a32$qnv:                          ; = FN0A32 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0a32
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a3e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 034h, 01fh, 05dh, 04dh ; 0x0a43
        DB 0cbh                                        ; 0x0a50
FN0a51:
@Op5_0a51$qnv:                          ; = FN0A51 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0a51
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a5d 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c4h, 0ffh, 083h, 0c4h ; 0x0a62; e8 -> 0x0a32 intra-cell
        DB 006h, 01fh, 05dh, 04dh, 0cbh                ; 0x0a70

SEG05C  ENDS
        END
