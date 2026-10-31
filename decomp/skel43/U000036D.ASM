; U000036D.ASM - UNLOCK.EXE ord-16 cell [0x0000,0x036d) (877 B of 7301; seg 16 gid 0x1078, relay band; the U-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 7,386 / UNLOCK 7,301
;         (delta +85); fn counts 26/26 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 757/747 records;
;         the size difference is a per-ord shift staircase of 1 localized
;         step events +85@0x1056; masked non-fixup twin delta 723 B in
;         [[30, 35], [51, 72], [83, 96], [107, 109], [141, 154], [165,
;         183], [193, 195], [213, 219], [230, 232], [284, 290], [380,
;         382], [402, 404], [433, 443], [763, 769], [779, 781], [896,
;         902], [4097, 4105], [4114, 4122], [4131, 4139], [4148, 4156],
;         [4165, 4173], [4182, 4190], [4199, 4207], [4216, 4224], [4233,
;         4241], [4250, 4258], [4267, 4275], [4284, 4292], [4301, 4309],
;         [4318, 4326], [4335, 4343], [4352, 4360], [4369, 4377], [4386,
;         4394], [4403, 4411], [4420, 4428], [4437, 4445], [4454, 4462],
;         [4471, 4479], [4488, 4496], [4505, 4513], [4522, 4530], [4539,
;         4547], [4556, 4564], [4573, 4581], [4590, 4598], [4607, 4615],
;         [4624, 4632], [4641, 4649], [4658, 4666], [4675, 4683], [4692,
;         4700], [4709, 4717], [4726, 4734], [4743, 4751], [4760, 4768],
;         [4777, 4785], [4794, 4802], [4811, 4819], [4828, 4836], [4845,
;         4853], [4862, 4870], [4879, 4887], [4896, 4904], [4913, 4921],
;         [4930, 4938], [4947, 4955], [4964, 4972], [4981, 4989], [4998,
;         5006], [5015, 5023], [5032, 5040], [5049, 5057], [5066, 5074],
;         [5083, 5091], [5100, 5108], [5117, 5125], [5134, 5142], [5151,
;         5159], [5168, 5176], [5185, 5193], [5202, 5210], [5219, 5227],
;         [5236, 5244], [5253, 5261], [5270, 5278], [5287, 5295], [5304,
;         5312], [5321, 5329], [5338, 5346], [5355, 5363], [5372, 5380],
;         [5389, 5397], [5406, 5414], [5423, 5431], [5440, 5448], [5457,
;         5465], [5474, 5482], [5491, 5499], [5508, 5516], [5525, 5533],
;         [5542, 5550], [5559, 5567], [5576, 5584], [5593, 5601], [5610,
;         5618], [5627, 5635], [5644, 5652], [5661, 5669], [5678, 5686],
;         [5695, 5703], [5712, 5720], [5729, 5737], [5746, 5754], [5763,
;         5771], [5780, 5788], [5797, 5805], [5814, 5822], [5831, 5839],
;         [5848, 5856], [5865, 5873], [5882, 5890], [5899, 5907], [5916,
;         5924], [5933, 5941], [5950, 5958], [5967, 5975], [5984, 5992],
;         [6001, 6009], [6018, 6026], [6035, 6043], [6052, 6060], [6069,
;         6077], [6086, 6094], [6103, 6111], [6120, 6128], [6137, 6145],
;         [6154, 6162], [6171, 6179], [6188, 6196], [6205, 6213], [6222,
;         6230], [6239, 6247], [6256, 6264], [6273, 6281], [6290, 6298],
;         [6307, 6315], [6324, 6332], [6341, 6349], [6358, 6366], [6375,
;         6383], [6392, 6400], [6409, 6417], [6426, 6434], [6443, 6451],
;         [6460, 6468], [6477, 6485], [6494, 6502], [6511, 6519], [6528,
;         6536], [6545, 6553], [6562, 6570], [6579, 6587], [6596, 6604],
;         [6613, 6621], [6630, 6638], [6647, 6655], [6664, 6672], [6681,
;         6689], [6698, 6706], [6715, 6723], [6732, 6740], [6749, 6801],
;         [6812, 6913], [6921, 6970], [6978, 7301]] clusters.
; ord-16 SPEC NOTE: the +85 is five HH16-only 17-B table-init entries (c7 87 disp16 imm16 + les idiom, one st2+st5 fixup pair each) in the run band H[0x1001,0x1056) - plain DB rows in the H cells (the relay spec section 1; kit-harmless, DB-verbatim).
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 26/26 EQUAL count, span tables per binary (H fn 2,232 B + runs 5,154; U fn 2,227 B + runs 5,074; checksum-true both); fixups 757 H / 747 U; by-stype H st2 354 / st3 49 / st5 354; U st2 349 / st3 49 / st5 349. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 06d73f98abed7a592cf2d276c6496c7f fixups 28 span 877 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x29, (11,*) x2, (12,*) x1, (17,*) x1, (22,*) x3, (25,*) x1, (30,*) x1, (31,*) x1, (32,*) x2, (35,*) x2, (36,*) x2, (37,*) x3, (6,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op16_* set (x2)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x349 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG16C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB2C pad was - between the SEG13C cells and the SEG17C cells; ticket 001-exe-w10a, the S43PB2C retirement - SEG16C was its only coverage; DEF ordinal 16 by first appearance); WORD SEGDEF at the 0x0000 start; mints 10 (the relay mint law: every walked fn start of this side; the EXT43 @Op16_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op11_1dc7$qnv:FAR
        EXTRN   @Op1_1f34$qnv:FAR
        EXTRN   @Op1_3a24$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_060b$qnv:FAR
        EXTRN   @Op22_0e38$qnv:FAR
        EXTRN   @Op25_0ede$qnv:FAR
        EXTRN   @Op31_04a9$qnv:FAR
        EXTRN   @Op32_1555$qnv:FAR
        EXTRN   @Op32_1888$qnv:FAR
        EXTRN   @Op36_009e$qnv:FAR
        EXTRN   @Op36_00d6$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op37_15b5$qnv:FAR

        PUBLIC  @Op16_0000$qnv
        PUBLIC  @Op16_0079$qnv
        PUBLIC  @Op16_00f0$qnv
        PUBLIC  @Op16_013d$qnv
        PUBLIC  @Op16_0198$qnv
        PUBLIC  @Op16_01ca$qnv
        PUBLIC  @Op16_0223$qnv
        PUBLIC  @Op16_0266$qnv
        PUBLIC  @Op16_02e6$qnv
        PUBLIC  @Op16_0320$qnv

SEG16C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG16C

FN0000:
@Op16_0000$qnv:                          ; = FN0000 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 008h                            ; 0x0011
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x0014 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h, 004h, 089h, 016h, 046h, 058h    ; 0x0019
        DB 0a3h, 044h, 058h, 066h, 068h, 0c4h, 005h, 000h, 000h ; 0x0020
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x0029 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h                                  ; 0x002e
        DB 004h, 089h, 016h, 04ah, 058h, 0a3h, 048h, 058h, 066h, 083h, 03eh, 048h, 058h, 000h, 074h, 010h ; 0x0030
        DB 0ffh, 036h, 04ah, 058h, 0ffh, 036h, 048h, 058h, 090h, 00eh, 0e8h, 020h, 003h, 083h, 0c4h, 004h ; 0x0040; e8 -> 0x036d cross-cell
        DB 066h, 083h, 03eh, 044h, 058h, 000h, 074h, 01dh, 0c4h, 01eh, 044h, 058h, 066h, 0a1h, 048h, 058h ; 0x0050
        DB 066h, 026h, 089h, 007h                      ; 0x0060
        CALL    FAR PTR @Op32_1555$qnv                 ; 0x0064 9a +st3 -> (32,0x1555) EMITTED
        DB 0c4h, 01eh, 044h, 058h, 026h, 089h, 057h    ; 0x0069
        DB 006h, 026h, 089h, 047h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0070
FN0079:
@Op16_0079$qnv:                          ; = FN0079 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0079
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0080
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0085 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 048h, 058h, 000h          ; 0x008a
        DB 074h, 019h, 0ffh, 036h, 04ah, 058h, 0ffh, 036h, 048h, 058h ; 0x0090
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x009a 9a +st3 -> (37,0x0833) EMITTED
        DB 083h                                        ; 0x009f
        DB 0c4h, 004h, 066h, 0c7h, 006h, 048h, 058h, 000h, 000h, 000h, 000h, 066h, 083h, 03eh, 044h, 058h ; 0x00a0
        DB 000h, 074h, 039h, 0c4h, 01eh, 044h, 058h, 066h, 026h, 083h, 07fh, 004h, 000h, 074h, 014h, 0c4h ; 0x00b0
        DB 01eh, 044h, 058h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h ; 0x00c0
        CALL    FAR PTR @Op32_1888$qnv                 ; 0x00cb 9a +st3 -> (32,0x1888) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 036h, 046h, 058h, 0ffh, 036h, 044h, 058h ; 0x00d0
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x00db 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0c7h, 006h, 044h, 058h, 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x00e0
FN00f0:
@Op16_00f0$qnv:                          ; = FN00F0 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x00f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00fc 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h, 001h, 000h, 08ah, 04eh, 006h, 0d3h, 0e0h, 0a8h, 000h, 074h, 01eh, 033h, 0d2h, 0b8h ; 0x0101
        DB 001h, 000h, 08ah, 04eh, 006h                ; 0x0110
        CALL    FAR PTR @Op1_3a24$qnv                  ; 0x0115 9a +st3 -> (1,0x3a24) EMITTED
        DB 023h, 006h, 020h, 00ch, 023h, 016h          ; 0x011a
        DB 022h, 00ch, 00bh, 0c2h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00bh, 0c0h, 074h ; 0x0120
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 099h, 01fh, 05dh, 04dh, 0cbh ; 0x0130
FN013d:
@Op16_013d$qnv:                          ; = FN013D (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x013d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0140
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0149 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 081h                                  ; 0x014e
        DB 07eh, 006h, 0e9h, 003h, 000h, 000h, 075h, 00eh, 066h, 0ffh, 076h, 00ah ; 0x0150
        CALL    FAR PTR @Op31_04a9$qnv                 ; 0x015c 9a +st3 -> (31,0x04a9) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 02eh, 066h, 083h, 07eh, 00ah, 000h, 074h, 013h, 066h, 0b8h, 001h ; 0x0161
        DB 000h, 000h, 000h, 08ah, 04eh, 006h, 066h, 0d3h, 0e0h, 066h, 009h, 006h, 020h, 00ch, 0ebh, 014h ; 0x0170
        DB 066h, 0b8h, 001h, 000h, 000h, 000h, 08ah, 04eh, 006h, 066h, 0d3h, 0e0h, 066h, 0f7h, 0d0h, 066h ; 0x0180
        DB 021h, 006h, 020h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x0190
FN0198:
@Op16_0198$qnv:                          ; = FN0198 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0198
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x01a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01a4 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh    ; 0x01a9
        DB 036h, 0c0h, 059h, 0ffh, 036h, 0beh, 059h, 0c4h, 01eh, 0beh, 059h, 026h, 0c4h, 05fh, 001h, 026h ; 0x01b0
        DB 0ffh, 05fh, 038h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x01c0
FN01ca:
@Op16_01ca$qnv:                          ; = FN01CA (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x01ca
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x01d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01d7 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0c7h, 046h, 0fah                      ; 0x01dc
        DB 000h, 000h, 000h, 000h, 08bh, 05eh, 006h, 083h, 0fbh, 003h, 077h, 016h, 003h, 0dbh, 02eh, 0ffh ; 0x01e0
        DB 0a7h, 01bh, 002h, 0bah, 006h, 000h, 0ebh, 00ah, 0bah, 007h, 000h, 0ebh, 005h, 0bah, 003h, 000h ; 0x01f0
        DB 0ebh, 000h, 0c4h, 05eh, 008h, 026h, 089h, 017h, 0c4h, 05eh, 008h, 066h, 08bh, 046h, 0fah, 066h ; 0x0200
        DB 026h, 089h, 047h, 002h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0f3h, 001h, 0f3h, 001h, 0f8h ; 0x0210
        DB 001h, 0fdh, 001h                            ; 0x0220
FN0223:
@Op16_0223$qnv:                          ; = FN0223 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x0223
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0230 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0f8h, 050h, 0ffh, 076h, 006h, 00eh, 0e8h, 089h ; 0x0235; e8 -> 0x01ca intra-cell
        DB 0ffh, 083h, 0c4h, 006h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x0240
        DB 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h    ; 0x0250
        CALL    FAR PTR @Op36_00d6$qnv                 ; 0x0257 9a +st3 -> (36,0x00d6) EMITTED
        DB 083h, 0c4h, 00eh, 08dh                      ; 0x025c
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x0260
FN0266:
@Op16_0266$qnv:                          ; = FN0266 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0266
        DB 0b8h, 008h, 002h                            ; 0x0270
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0273 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 007h, 089h, 086h ; 0x0278
        DB 0f6h, 0fdh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 002h, 066h, 089h, 086h, 0f8h, 0fdh, 016h ; 0x0280
        DB 08dh, 086h, 0fch, 0fdh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0290
        CALL    FAR PTR @Op25_0ede$qnv                 ; 0x029b 9a +st3 -> (25,0x0ede) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 086h, 0fch, 0feh, 050h, 016h, 08dh, 086h, 0f6h, 0fdh, 050h ; 0x02a0
        CALL    FAR PTR @Op36_009e$qnv                 ; 0x02af 9a +st3 -> (36,0x009e) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 086h, 0fch, 0feh, 050h ; 0x02b4
        CALL    FAR PTR @Op1_1f34$qnv                  ; 0x02bd 9a +st3 -> (1,0x1f34) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 086h, 0fch, 0feh ; 0x02c2
        DB 050h                                        ; 0x02d0
        CALL    FAR PTR @Op11_1dc7$qnv                 ; 0x02d1 9a +st3 -> (11,0x1dc7) EMITTED
        DB 083h, 0c4h, 008h, 088h, 046h, 0fdh, 08ah, 046h, 0fdh, 08dh ; 0x02d6
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x02e0
FN02e6:
@Op16_02e6$qnv:                          ; = FN02E6 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x02e6
        DB 033h, 0c0h                                  ; 0x02f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02f2 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 01eh, 068h, 030h, 00ch, 01eh, 068h, 024h ; 0x02f7
        DB 00ch                                        ; 0x0300
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0301 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 01eh, 068h, 049h, 00ch    ; 0x0306
        CALL    FAR PTR @Op22_0e38$qnv                 ; 0x030d 9a +st3 -> (22,0x0e38) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x0312
        CALL    FAR PTR @Op37_15b5$qnv                 ; 0x0315 9a +st3 -> (37,0x15b5) EMITTED
        DB 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh          ; 0x031a
FN0320:
@Op16_0320$qnv:                          ; = FN0320 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0320
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x032d 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 08bh, 046h, 008h, 08bh, 056h, 006h ; 0x0332
        DB 081h, 0c2h, 0c4h, 005h, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 0ebh, 012h, 0c4h, 05eh, 0fah, 026h ; 0x0340
        DB 0c7h, 047h, 002h, 0ffh, 0ffh, 026h, 0c7h, 007h, 0ffh, 0ffh, 083h, 046h, 0fah, 004h, 08bh, 046h ; 0x0350; st2@0x0353 (16,0x0000) RAW/DEBT; st5@0x0358 (16,0x02e6) RAW/DEBT
        DB 0fah, 03bh, 046h, 0f6h, 072h, 0e6h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0360

; DEBT rows:
;   0x0353 st2 -> (16,0x0000)
;   0x0358 st5 -> (16,0x02e6)

SEG16C  ENDS
        END
