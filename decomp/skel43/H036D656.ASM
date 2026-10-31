; H036D656.ASM - HH16.EXE ord-16 cell [0x036d,0x0656) (745 B of 7386; seg 16 gid 0x1078, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 f62f54f9c9339ba8ee5715d31700e7a1 fixups 92 span 745 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x29, (11,*) x2, (12,*) x1, (17,*) x1, (22,*) x3, (25,*) x1, (30,*) x1, (31,*) x1, (32,*) x2, (35,*) x2, (36,*) x2, (37,*) x3, (6,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op16_* set (x2)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x354 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG16C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB2C pad was - between the SEG13C cells and the SEG17C cells; ticket 001-exe-w10a, the S43PB2C retirement - SEG16C was its only coverage; DEF ordinal 16 by first appearance); BYTE SEGDEF at the 0x036d start; mints 1 (the relay mint law: every walked fn start of this side; the EXT43 @Op16_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell ENDS at a split-law point (the oversized fn continues in the next cell at 0x0656; the split law: ticket 001-exe-w8, per-side fixup-window-safe bisection; cells stay DB-verbatim).

        .286

        EXTRN   @Op1_41cb$qnv:FAR

        PUBLIC  @Op16_036d$qnv

SEG16C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG16C

FN036d:
@Op16_036d$qnv:                          ; = FN036D (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x036d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0370
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0379 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h                                  ; 0x037e
        DB 062h, 061h, 0ffh, 036h, 060h, 061h, 00eh, 0e8h, 096h, 0ffh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h ; 0x0380; e8 -> 0x0320 cross-cell
        DB 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0390; st2@0x0394 (5,0x13f3) RAW/DEBT; st5@0x0399 (5,0x13f3) RAW/DEBT
        DB 047h, 006h, 000h, 000h, 026h, 0c7h, 047h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x03a0; st2@0x03a2 (5,0x062a) RAW/DEBT; st5@0x03a8 (5,0x062a) RAW/DEBT
        DB 00ah, 000h, 000h, 026h, 0c7h, 047h, 008h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 00eh ; 0x03b0; st2@0x03b1 (5,0x20ba) RAW/DEBT; st5@0x03b7 (5,0x20ba) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 047h, 00ch, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 012h, 000h ; 0x03c0; st2@0x03c0 (5,0x1b35) RAW/DEBT; st5@0x03c6 (5,0x1b35) RAW/DEBT; st2@0x03cf (5,0x1b72) RAW/DEBT
        DB 000h, 026h, 0c7h, 047h, 010h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 016h, 000h, 000h ; 0x03d0; st5@0x03d5 (5,0x1b72) RAW/DEBT; st2@0x03de (5,0x1bd3) RAW/DEBT
        DB 026h, 0c7h, 047h, 014h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h ; 0x03e0; st5@0x03e4 (5,0x1bd3) RAW/DEBT; st2@0x03ed (5,0x1c34) RAW/DEBT
        DB 0c7h, 047h, 018h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01eh, 000h, 000h, 026h, 0c7h ; 0x03f0; st5@0x03f3 (5,0x1c34) RAW/DEBT; st2@0x03fc (5,0x1c7f) RAW/DEBT
        DB 047h, 01ch, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 022h, 000h, 000h, 026h, 0c7h, 047h ; 0x0400; st5@0x0402 (5,0x1c7f) RAW/DEBT; st2@0x040b (5,0x1dc1) RAW/DEBT
        DB 020h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 026h, 000h, 000h, 026h, 0c7h, 047h, 024h ; 0x0410; st5@0x0411 (5,0x1dc1) RAW/DEBT; st2@0x041a (5,0x1cca) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 02ah, 000h, 000h, 026h, 0c7h, 047h, 028h, 0ffh ; 0x0420; st5@0x0420 (5,0x1cca) RAW/DEBT; st2@0x0429 (5,0x1d33) RAW/DEBT; st5@0x042f (5,0x1d33) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 02eh, 000h, 000h, 026h, 0c7h, 047h, 02ch, 0ffh, 0ffh ; 0x0430; st2@0x0438 (5,0x1d8d) RAW/DEBT; st5@0x043e (5,0x1d8d) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 032h, 000h, 000h, 026h, 0c7h, 047h, 030h, 0ffh, 0ffh, 0c4h ; 0x0440; st2@0x0447 (5,0x1cf8) RAW/DEBT; st5@0x044d (5,0x1cf8) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 047h, 036h, 000h, 000h, 026h, 0c7h, 047h, 034h, 0ffh, 0ffh, 0c4h, 05eh ; 0x0450; st2@0x0456 (5,0x07bc) RAW/DEBT; st5@0x045c (5,0x07bc) RAW/DEBT
        DB 006h, 026h, 0c7h, 047h, 03ah, 000h, 000h, 026h, 0c7h, 047h, 038h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x0460; st2@0x0465 (5,0x07f0) RAW/DEBT; st5@0x046b (5,0x07f0) RAW/DEBT
        DB 026h, 0c7h, 047h, 03eh, 000h, 000h, 026h, 0c7h, 047h, 03ch, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x0470; st2@0x0474 (5,0x083c) RAW/DEBT; st5@0x047a (5,0x083c) RAW/DEBT
        DB 0c7h, 047h, 042h, 000h, 000h, 026h, 0c7h, 047h, 040h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0480; st2@0x0483 (5,0x08ae) RAW/DEBT; st5@0x0489 (5,0x08ae) RAW/DEBT
        DB 047h, 046h, 000h, 000h, 026h, 0c7h, 047h, 044h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x0490; st2@0x0492 (5,0x08e4) RAW/DEBT; st5@0x0498 (5,0x08e4) RAW/DEBT
        DB 04ah, 000h, 000h, 026h, 0c7h, 047h, 048h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 04eh ; 0x04a0; st2@0x04a1 (5,0x094c) RAW/DEBT; st5@0x04a7 (5,0x094c) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 047h, 04ch, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 052h, 000h ; 0x04b0; st2@0x04b0 (5,0x098d) RAW/DEBT; st5@0x04b6 (5,0x098d) RAW/DEBT; st2@0x04bf (5,0x09d3) RAW/DEBT
        DB 000h, 026h, 0c7h, 047h, 050h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 056h, 000h, 000h ; 0x04c0; st5@0x04c5 (5,0x09d3) RAW/DEBT; st2@0x04ce (5,0x0a32) RAW/DEBT
        DB 026h, 0c7h, 047h, 054h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 05ah, 000h, 000h, 026h ; 0x04d0; st5@0x04d4 (5,0x0a32) RAW/DEBT; st2@0x04dd (5,0x0a51) RAW/DEBT
        DB 0c7h, 047h, 058h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 05eh, 000h, 000h, 026h, 0c7h ; 0x04e0; st5@0x04e3 (5,0x0a51) RAW/DEBT; st2@0x04ec (5,0x0a75) RAW/DEBT
        DB 047h, 05ch, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 062h, 000h, 000h, 026h, 0c7h, 047h ; 0x04f0; st5@0x04f2 (5,0x0a75) RAW/DEBT; st2@0x04fb (5,0x0a11) RAW/DEBT
        DB 060h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 066h, 000h, 000h, 026h, 0c7h, 047h, 064h ; 0x0500; st5@0x0501 (5,0x0a11) RAW/DEBT; st2@0x050a (5,0x09f2) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 06ah, 000h, 000h, 026h, 0c7h, 047h, 068h, 0ffh ; 0x0510; st5@0x0510 (5,0x09f2) RAW/DEBT; st2@0x0519 (5,0x0a99) RAW/DEBT; st5@0x051f (5,0x0a99) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 06eh, 000h, 000h, 026h, 0c7h, 047h, 06ch, 0ffh, 0ffh ; 0x0520; st2@0x0528 (5,0x0b01) RAW/DEBT; st5@0x052e (5,0x0b01) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 072h, 000h, 000h, 026h, 0c7h, 047h, 070h, 0ffh, 0ffh, 0c4h ; 0x0530; st2@0x0537 (5,0x0b71) RAW/DEBT; st5@0x053d (5,0x0b71) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 047h, 076h, 000h, 000h, 026h, 0c7h, 047h, 074h, 0ffh, 0ffh, 0c4h, 05eh ; 0x0540; st2@0x0546 (5,0x0bf6) RAW/DEBT; st5@0x054c (5,0x0bf6) RAW/DEBT
        DB 006h, 026h, 0c7h, 047h, 07ah, 000h, 000h, 026h, 0c7h, 047h, 078h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x0550; st2@0x0555 (5,0x1dec) RAW/DEBT; st5@0x055b (5,0x1dec) RAW/DEBT
        DB 026h, 0c7h, 047h, 07eh, 000h, 000h, 026h, 0c7h, 047h, 07ch, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x0560; st2@0x0564 (5,0x1e55) RAW/DEBT; st5@0x056a (5,0x1e55) RAW/DEBT
        DB 0c7h, 087h, 082h, 000h, 000h, 000h, 026h, 0c7h, 087h, 080h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x0570; st2@0x0574 (5,0x1ebb) RAW/DEBT; st5@0x057b (5,0x1ebb) RAW/DEBT
        DB 026h, 0c7h, 087h, 086h, 000h, 000h, 000h, 026h, 0c7h, 087h, 084h, 000h, 0ffh, 0ffh, 0c4h, 05eh ; 0x0580; st2@0x0585 (5,0x1e33) RAW/DEBT; st5@0x058c (5,0x1e33) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 08ah, 000h, 000h, 000h, 026h, 0c7h, 087h, 088h, 000h, 0ffh, 0ffh, 0c4h ; 0x0590; st2@0x0596 (5,0x1e93) RAW/DEBT; st5@0x059d (5,0x1e93) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 08eh, 000h, 000h, 000h, 026h, 0c7h, 087h, 08ch, 000h, 0ffh, 0ffh ; 0x05a0; st2@0x05a7 (5,0x1e11) RAW/DEBT; st5@0x05ae (5,0x1e11) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 092h, 000h, 000h, 000h, 026h, 0c7h, 087h, 090h, 000h, 0ffh ; 0x05b0; st2@0x05b8 (5,0x013b) RAW/DEBT; st5@0x05bf (5,0x013b) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 096h, 000h, 000h, 000h, 026h, 0c7h, 087h, 094h, 000h ; 0x05c0; st2@0x05c9 (5,0x026b) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 09ah, 000h, 000h, 000h, 026h, 0c7h, 087h, 098h ; 0x05d0; st5@0x05d0 (5,0x026b) RAW/DEBT; st2@0x05da (5,0x0583) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 09eh, 000h, 000h, 000h, 026h, 0c7h, 087h ; 0x05e0; st5@0x05e1 (5,0x0583) RAW/DEBT; st2@0x05eb (5,0x05c4) RAW/DEBT
        DB 09ch, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0a2h, 000h, 000h, 000h, 026h, 0c7h ; 0x05f0; st5@0x05f2 (5,0x05c4) RAW/DEBT; st2@0x05fc (5,0x1edd) RAW/DEBT
        DB 087h, 0a0h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0a6h, 000h, 000h, 000h, 026h ; 0x0600; st5@0x0603 (5,0x1edd) RAW/DEBT; st2@0x060d (5,0x1ef5) RAW/DEBT
        DB 0c7h, 087h, 0a4h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0aah, 000h, 000h, 000h ; 0x0610; st5@0x0614 (5,0x1ef5) RAW/DEBT; st2@0x061e (31,0x6182) RAW/DEBT
        DB 026h, 0c7h, 087h, 0a8h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0aeh, 000h, 000h ; 0x0620; st5@0x0625 (31,0x6182) RAW/DEBT; st2@0x062f (31,0x619e) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 0ach, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0b2h, 000h ; 0x0630; st5@0x0636 (31,0x619e) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 0b0h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0b6h ; 0x0640; st2@0x0640 (31,0x5f6a) RAW/DEBT; st5@0x0647 (31,0x5f6a) RAW/DEBT
        DB 000h, 000h, 000h, 026h, 0c7h, 087h          ; 0x0650; st2@0x0651 (31,0x6056) RAW/DEBT

; DEBT rows:
;   0x0394 st2 -> (5,0x13f3)
;   0x0399 st5 -> (5,0x13f3)
;   0x03a2 st2 -> (5,0x062a)
;   0x03a8 st5 -> (5,0x062a)
;   0x03b1 st2 -> (5,0x20ba)
;   0x03b7 st5 -> (5,0x20ba)
;   0x03c0 st2 -> (5,0x1b35)
;   0x03c6 st5 -> (5,0x1b35)
;   0x03cf st2 -> (5,0x1b72)
;   0x03d5 st5 -> (5,0x1b72)
;   0x03de st2 -> (5,0x1bd3)
;   0x03e4 st5 -> (5,0x1bd3)
;   0x03ed st2 -> (5,0x1c34)
;   0x03f3 st5 -> (5,0x1c34)
;   0x03fc st2 -> (5,0x1c7f)
;   0x0402 st5 -> (5,0x1c7f)
;   0x040b st2 -> (5,0x1dc1)
;   0x0411 st5 -> (5,0x1dc1)
;   0x041a st2 -> (5,0x1cca)
;   0x0420 st5 -> (5,0x1cca)
;   0x0429 st2 -> (5,0x1d33)
;   0x042f st5 -> (5,0x1d33)
;   0x0438 st2 -> (5,0x1d8d)
;   0x043e st5 -> (5,0x1d8d)
;   0x0447 st2 -> (5,0x1cf8)
;   0x044d st5 -> (5,0x1cf8)
;   0x0456 st2 -> (5,0x07bc)
;   0x045c st5 -> (5,0x07bc)
;   0x0465 st2 -> (5,0x07f0)
;   0x046b st5 -> (5,0x07f0)
;   0x0474 st2 -> (5,0x083c)
;   0x047a st5 -> (5,0x083c)
;   0x0483 st2 -> (5,0x08ae)
;   0x0489 st5 -> (5,0x08ae)
;   0x0492 st2 -> (5,0x08e4)
;   0x0498 st5 -> (5,0x08e4)
;   0x04a1 st2 -> (5,0x094c)
;   0x04a7 st5 -> (5,0x094c)
;   0x04b0 st2 -> (5,0x098d)
;   0x04b6 st5 -> (5,0x098d)
;   0x04bf st2 -> (5,0x09d3)
;   0x04c5 st5 -> (5,0x09d3)
;   0x04ce st2 -> (5,0x0a32)
;   0x04d4 st5 -> (5,0x0a32)
;   0x04dd st2 -> (5,0x0a51)
;   0x04e3 st5 -> (5,0x0a51)
;   0x04ec st2 -> (5,0x0a75)
;   0x04f2 st5 -> (5,0x0a75)
;   0x04fb st2 -> (5,0x0a11)
;   0x0501 st5 -> (5,0x0a11)
;   0x050a st2 -> (5,0x09f2)
;   0x0510 st5 -> (5,0x09f2)
;   0x0519 st2 -> (5,0x0a99)
;   0x051f st5 -> (5,0x0a99)
;   0x0528 st2 -> (5,0x0b01)
;   0x052e st5 -> (5,0x0b01)
;   0x0537 st2 -> (5,0x0b71)
;   0x053d st5 -> (5,0x0b71)
;   0x0546 st2 -> (5,0x0bf6)
;   0x054c st5 -> (5,0x0bf6)
;   0x0555 st2 -> (5,0x1dec)
;   0x055b st5 -> (5,0x1dec)
;   0x0564 st2 -> (5,0x1e55)
;   0x056a st5 -> (5,0x1e55)
;   0x0574 st2 -> (5,0x1ebb)
;   0x057b st5 -> (5,0x1ebb)
;   0x0585 st2 -> (5,0x1e33)
;   0x058c st5 -> (5,0x1e33)
;   0x0596 st2 -> (5,0x1e93)
;   0x059d st5 -> (5,0x1e93)
;   0x05a7 st2 -> (5,0x1e11)
;   0x05ae st5 -> (5,0x1e11)
;   0x05b8 st2 -> (5,0x013b)
;   0x05bf st5 -> (5,0x013b)
;   0x05c9 st2 -> (5,0x026b)
;   0x05d0 st5 -> (5,0x026b)
;   0x05da st2 -> (5,0x0583)
;   0x05e1 st5 -> (5,0x0583)
;   0x05eb st2 -> (5,0x05c4)
;   0x05f2 st5 -> (5,0x05c4)
;   0x05fc st2 -> (5,0x1edd)
;   0x0603 st5 -> (5,0x1edd)
;   0x060d st2 -> (5,0x1ef5)
;   0x0614 st5 -> (5,0x1ef5)
;   0x061e st2 -> (31,0x6182)
;   0x0625 st5 -> (31,0x6182)
;   0x062f st2 -> (31,0x619e)
;   0x0636 st5 -> (31,0x619e)
;   0x0640 st2 -> (31,0x5f6a)
;   0x0647 st5 -> (31,0x5f6a)
;   0x0651 st2 -> (31,0x6056)

SEG16C  ENDS
        END
