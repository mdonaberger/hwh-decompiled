; HB4A1CDA.ASM - HH16.EXE ord-16 cell [0x1b4a,0x1cda) (400 B of 7386; seg 16 gid 0x1078, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 9be43a9ea07eee3900a58ce829560a1f fixups 15 span 400 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x29, (11,*) x2, (12,*) x1, (17,*) x1, (22,*) x3, (25,*) x1, (30,*) x1, (31,*) x1, (32,*) x2, (35,*) x2, (36,*) x2, (37,*) x3, (6,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op16_* set (x2)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x354 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG16C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB2C pad was - between the SEG13C cells and the SEG17C cells; ticket 001-exe-w10a, the S43PB2C retirement - SEG16C was its only coverage; DEF ordinal 16 by first appearance); WORD SEGDEF at the 0x1b4a start; mints 12 (the relay mint law: every walked fn start of this side; the EXT43 @Op16_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_1600$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op30_061e$qnv:FAR
        EXTRN   @Op6_0000$qnv:FAR

        PUBLIC  @Op16_1b4a$qnv
        PUBLIC  @Op16_1b68$qnv
        PUBLIC  @Op16_1b83$qnv
        PUBLIC  @Op16_1b9e$qnv
        PUBLIC  @Op16_1bb8$qnv
        PUBLIC  @Op16_1be1$qnv
        PUBLIC  @Op16_1bfc$qnv
        PUBLIC  @Op16_1c14$qnv
        PUBLIC  @Op16_1c2c$qnv
        PUBLIC  @Op16_1c44$qnv
        PUBLIC  @Op16_1c63$qnv
        PUBLIC  @Op16_1c7b$qnv

SEG16C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG16C

FN1b4a:
@Op16_1b4a$qnv:                          ; = FN1B4A (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x1b4a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1b50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b56 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 00eh, 0e8h, 07bh                ; 0x1b5b; e8 -> 0x1adc cross-cell
        DB 0ffh, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x1b60
FN1b68:
@Op16_1b68$qnv:                          ; = FN1B68 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1b68
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1b70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b74 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c7h, 006h, 0f0h, 062h, 000h, 000h, 01fh    ; 0x1b79
        DB 05dh, 04dh, 0cbh                            ; 0x1b80
FN1b83:
@Op16_1b83$qnv:                          ; = FN1B83 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1b83
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b8f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c7h, 006h, 0f0h, 062h, 001h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x1b94
FN1b9e:
@Op16_1b9e$qnv:                          ; = FN1B9E (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x1b9e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1ba0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1baa 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ch                                        ; 0x1baf
        DB 0dah, 0b8h, 0f2h, 062h, 01fh, 05dh, 04dh, 0cbh ; 0x1bb0
FN1bb8:
@Op16_1bb8$qnv:                          ; = FN1BB8 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1bb8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1bc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1bc4 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 020h, 0ffh, 076h, 008h, 0ffh, 076h    ; 0x1bc9
        DB 006h, 01eh, 068h, 0f2h, 062h                ; 0x1bd0
        CALL    FAR PTR @Op1_1600$qnv                  ; 0x1bd5 9a +st3 -> (1,0x1600) EMITTED
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh          ; 0x1bda
        DB 0cbh                                        ; 0x1be0
FN1be1:
@Op16_1be1$qnv:                          ; = FN1BE1 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1be1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1bed 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 006h, 0a3h, 0beh, 062h, 01fh, 05dh, 04dh, 0cbh ; 0x1bf2
FN1bfc:
@Op16_1bfc$qnv:                          ; = FN1BFC (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x1bfc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c08 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a0h, 0e8h, 062h                            ; 0x1c0d; e8 -> 0x3b73 cross-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1c10
FN1c14:
@Op16_1c14$qnv:                          ; = FN1C14 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c14
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c20 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a0h, 0e4h, 062h, 01fh, 05dh, 04dh, 0cbh    ; 0x1c25
FN1c2c:
@Op16_1c2c$qnv:                          ; = FN1C2C (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x1c2c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c38 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a0h, 0e3h, 062h                            ; 0x1c3d
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1c40
FN1c44:
@Op16_1c44$qnv:                          ; = FN1C44 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c44
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c50 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 003h                                  ; 0x1c55
        CALL    FAR PTR @Op6_0000$qnv                  ; 0x1c57 9a +st3 -> (6,0x0000) EMITTED
        DB 083h, 0c4h, 002h, 01fh                      ; 0x1c5c
        DB 05dh, 04dh, 0cbh                            ; 0x1c60
FN1c63:
@Op16_1c63$qnv:                          ; = FN1C63 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c63
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c6f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a1h, 0beh, 062h, 01fh, 05dh, 04dh, 0cbh    ; 0x1c74
FN1c7b:
@Op16_1c7b$qnv:                          ; = FN1C7B (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x1c7b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x1c80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c88 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 01ch                            ; 0x1c8d
        DB 063h, 0ffh, 036h, 01ah, 063h, 0ffh, 076h, 006h ; 0x1c90
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x1c98 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h                            ; 0x1c9d
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 015h, 0c4h, 05eh, 0fah ; 0x1ca0
        DB 026h, 0c4h, 05fh, 002h, 026h, 0c4h, 01fh, 066h, 026h, 08bh, 047h, 002h, 066h, 089h, 046h, 0f6h ; 0x1cb0
        DB 0ebh, 008h, 033h, 0c0h, 089h, 046h, 0f6h, 089h, 046h, 0f8h, 066h, 08bh, 046h, 0f6h, 066h, 00fh ; 0x1cc0
        DB 0a4h, 0c2h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1cd0

SEG16C  ENDS
        END
