; UAF51C85.ASM - UNLOCK.EXE ord-16 cell [0x1af5,0x1c85) (400 B of 7301; seg 16 gid 0x1078, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 c4bff239c35d8fbb4d3653de037bf094 fixups 15 span 400 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x29, (11,*) x2, (12,*) x1, (17,*) x1, (22,*) x3, (25,*) x1, (30,*) x1, (31,*) x1, (32,*) x2, (35,*) x2, (36,*) x2, (37,*) x3, (6,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op16_* set (x2)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x349 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG16C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB2C pad was - between the SEG13C cells and the SEG17C cells; ticket 001-exe-w10a, the S43PB2C retirement - SEG16C was its only coverage; DEF ordinal 16 by first appearance); BYTE SEGDEF at the 0x1af5 start; mints 12 (the relay mint law: every walked fn start of this side; the EXT43 @Op16_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_1600$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op30_061e$qnv:FAR
        EXTRN   @Op6_0000$qnv:FAR

        PUBLIC  @Op16_1af5$qnv
        PUBLIC  @Op16_1b13$qnv
        PUBLIC  @Op16_1b2e$qnv
        PUBLIC  @Op16_1b49$qnv
        PUBLIC  @Op16_1b63$qnv
        PUBLIC  @Op16_1b8c$qnv
        PUBLIC  @Op16_1ba7$qnv
        PUBLIC  @Op16_1bbf$qnv
        PUBLIC  @Op16_1bd7$qnv
        PUBLIC  @Op16_1bef$qnv
        PUBLIC  @Op16_1c0e$qnv
        PUBLIC  @Op16_1c26$qnv

SEG16C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG16C

FN1af5:
@Op16_1af5$qnv:                          ; = FN1AF5 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x1af5
        DB 0c0h                                        ; 0x1b00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b01 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 00eh, 0e8h, 07bh, 0ffh, 083h, 0c4h, 002h, 01fh ; 0x1b06; e8 -> 0x1a87 cross-cell
        DB 05dh, 04dh, 0cbh                            ; 0x1b10
FN1b13:
@Op16_1b13$qnv:                          ; = FN1B13 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1b13
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b1f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c7h, 006h, 0d8h, 059h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x1b24
FN1b2e:
@Op16_1b2e$qnv:                          ; = FN1B2E (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x1b2e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1b30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b3a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c7h                                        ; 0x1b3f
        DB 006h, 0d8h, 059h, 001h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x1b40
FN1b49:
@Op16_1b49$qnv:                          ; = FN1B49 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1b49
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x1b50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b55 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ch, 0dah, 0b8h, 0dah, 059h, 01fh          ; 0x1b5a
        DB 05dh, 04dh, 0cbh                            ; 0x1b60
FN1b63:
@Op16_1b63$qnv:                          ; = FN1B63 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1b63
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b6f 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 020h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 01eh, 068h, 0dah, 059h ; 0x1b74
        CALL    FAR PTR @Op1_1600$qnv                  ; 0x1b80 9a +st3 -> (1,0x1600) EMITTED
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh    ; 0x1b85
FN1b8c:
@Op16_1b8c$qnv:                          ; = FN1B8C (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x1b8c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1b90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b98 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 006h                            ; 0x1b9d
        DB 0a3h, 0a6h, 059h, 01fh, 05dh, 04dh, 0cbh    ; 0x1ba0
FN1ba7:
@Op16_1ba7$qnv:                          ; = FN1BA7 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1ba7
        DB 0d8h, 033h, 0c0h                            ; 0x1bb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1bb3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a0h, 0d0h, 059h, 01fh, 05dh, 04dh, 0cbh    ; 0x1bb8
FN1bbf:
@Op16_1bbf$qnv:                          ; = FN1BBF (the SEG16C wiring public, relay mint law)
        DB 08ch                                        ; 0x1bbf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1bc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1bcb 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a0h, 0cch, 059h, 01fh, 05dh, 04dh, 0cbh    ; 0x1bd0
FN1bd7:
@Op16_1bd7$qnv:                          ; = FN1BD7 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1bd7
        DB 0d8h, 033h, 0c0h                            ; 0x1be0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1be3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a0h, 0cbh, 059h, 01fh, 05dh, 04dh, 0cbh    ; 0x1be8
FN1bef:
@Op16_1bef$qnv:                          ; = FN1BEF (the SEG16C wiring public, relay mint law)
        DB 08ch                                        ; 0x1bef
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1bf0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1bfb 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 003h                                  ; 0x1c00
        CALL    FAR PTR @Op6_0000$qnv                  ; 0x1c02 9a +st3 -> (6,0x0000) EMITTED
        DB 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh    ; 0x1c07
FN1c0e:
@Op16_1c0e$qnv:                          ; = FN1C0E (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x1c0e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c10
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c1a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a1h                                        ; 0x1c1f
        DB 0a6h, 059h, 01fh, 05dh, 04dh, 0cbh          ; 0x1c20
FN1c26:
@Op16_1c26$qnv:                          ; = FN1C26 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1c26
        DB 0b8h, 008h, 000h                            ; 0x1c30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c33 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 004h, 05ah, 0ffh, 036h, 002h, 05ah ; 0x1c38
        DB 0ffh, 076h, 006h                            ; 0x1c40
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x1c43 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h ; 0x1c48
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 015h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 002h, 026h ; 0x1c50
        DB 0c4h, 01fh, 066h, 026h, 08bh, 047h, 002h, 066h, 089h, 046h, 0f6h, 0ebh, 008h, 033h, 0c0h, 089h ; 0x1c60
        DB 046h, 0f6h, 089h, 046h, 0f8h, 066h, 08bh, 046h, 0f6h, 066h, 00fh, 0a4h, 0c2h, 010h, 08dh, 066h ; 0x1c70
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x1c80

SEG16C  ENDS
        END
