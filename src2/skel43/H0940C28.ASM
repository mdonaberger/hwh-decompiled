; H0940C28.ASM - HH16.EXE ord-16 cell [0x0940,0x0c28) (744 B of 7386; seg 16 gid 0x1078, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 eee900d2399c43cd7388f8ca9b7e7258 fixups 87 span 744 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x29, (11,*) x2, (12,*) x1, (17,*) x1, (22,*) x3, (25,*) x1, (30,*) x1, (31,*) x1, (32,*) x2, (35,*) x2, (36,*) x2, (37,*) x3, (6,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op16_* set (x2)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x354 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG16C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB2C pad was - between the SEG13C cells and the SEG17C cells; ticket 001-exe-w10a, the S43PB2C retirement - SEG16C was its only coverage; DEF ordinal 16 by first appearance); WORD SEGDEF at the 0x0940 start; mints 0 (the relay mint law: every walked fn start of this side; the EXT43 @Op16_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell STARTS at a split-law point (the oversized fn continues from 0x0940; DB-verbatim; per-side split table - the relay law).
; DEAD-TILE SPLIT: this cell ENDS at a split-law point (the oversized fn continues in the next cell at 0x0c28; the split law: ticket 001-exe-w8, per-side fixup-window-safe bisection; cells stay DB-verbatim).

        .286

SEG16C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG16C

        DB 0c7h, 087h, 064h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 06ah, 001h, 000h, 000h ; 0x0940; st5@0x0944 (31,0x5858) RAW/DEBT; st2@0x094e (31,0x572e) RAW/DEBT
        DB 026h, 0c7h, 087h, 068h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 06eh, 001h, 000h ; 0x0950; st5@0x0955 (31,0x572e) RAW/DEBT; st2@0x095f (31,0x5804) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 06ch, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 072h, 001h ; 0x0960; st5@0x0966 (31,0x5804) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 070h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 076h ; 0x0970; st2@0x0970 (31,0x58db) RAW/DEBT; st5@0x0977 (31,0x58db) RAW/DEBT
        DB 001h, 000h, 000h, 026h, 0c7h, 087h, 074h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x0980; st2@0x0981 (31,0x5935) RAW/DEBT; st5@0x0988 (31,0x5935) RAW/DEBT
        DB 07ah, 001h, 000h, 000h, 026h, 0c7h, 087h, 078h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0990; st2@0x0992 (31,0x5078) RAW/DEBT; st5@0x0999 (31,0x5078) RAW/DEBT
        DB 087h, 07eh, 001h, 000h, 000h, 026h, 0c7h, 087h, 07ch, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x09a0; st2@0x09a3 (31,0x50dd) RAW/DEBT; st5@0x09aa (31,0x50dd) RAW/DEBT
        DB 0c7h, 087h, 082h, 001h, 000h, 000h, 026h, 0c7h, 087h, 080h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x09b0; st2@0x09b4 (31,0x5158) RAW/DEBT; st5@0x09bb (31,0x5158) RAW/DEBT
        DB 026h, 0c7h, 087h, 086h, 001h, 000h, 000h, 026h, 0c7h, 087h, 084h, 001h, 0ffh, 0ffh, 0c4h, 05eh ; 0x09c0; st2@0x09c5 (31,0x51cb) RAW/DEBT; st5@0x09cc (31,0x51cb) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 08ah, 001h, 000h, 000h, 026h, 0c7h, 087h, 088h, 001h, 0ffh, 0ffh, 0c4h ; 0x09d0; st2@0x09d6 (31,0x5249) RAW/DEBT; st5@0x09dd (31,0x5249) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 08eh, 001h, 000h, 000h, 026h, 0c7h, 087h, 08ch, 001h, 0ffh, 0ffh ; 0x09e0; st2@0x09e7 (31,0x52ad) RAW/DEBT; st5@0x09ee (31,0x52ad) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 092h, 001h, 000h, 000h, 026h, 0c7h, 087h, 090h, 001h, 0ffh ; 0x09f0; st2@0x09f8 (31,0x5348) RAW/DEBT; st5@0x09ff (31,0x5348) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 096h, 001h, 000h, 000h, 026h, 0c7h, 087h, 094h, 001h ; 0x0a00; st2@0x0a09 (31,0x32e6) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 09ah, 001h, 000h, 000h, 026h, 0c7h, 087h, 098h ; 0x0a10; st5@0x0a10 (31,0x32e6) RAW/DEBT; st2@0x0a1a (31,0x3404) RAW/DEBT
        DB 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 09eh, 001h, 000h, 000h, 026h, 0c7h, 087h ; 0x0a20; st5@0x0a21 (31,0x3404) RAW/DEBT; st2@0x0a2b (5,0x28cb) RAW/DEBT
        DB 09ch, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0a2h, 001h, 000h, 000h, 026h, 0c7h ; 0x0a30; st5@0x0a32 (5,0x28cb) RAW/DEBT; st2@0x0a3c (5,0x28ad) RAW/DEBT
        DB 087h, 0a0h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0a6h, 001h, 000h, 000h, 026h ; 0x0a40; st5@0x0a43 (5,0x28ad) RAW/DEBT; st2@0x0a4d (5,0x291d) RAW/DEBT
        DB 0c7h, 087h, 0a4h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0aah, 001h, 000h, 000h ; 0x0a50; st5@0x0a54 (5,0x291d) RAW/DEBT; st2@0x0a5e (5,0x3c30) RAW/DEBT
        DB 026h, 0c7h, 087h, 0a8h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0aeh, 001h, 0ffh ; 0x0a60; st5@0x0a65 (5,0x3c30) RAW/DEBT; st2@0x0a6f (16,0x0000) RAW/DEBT
        DB 0ffh, 026h, 0c7h, 087h, 0ach, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0b2h, 001h ; 0x0a70; st5@0x0a76 (16,0x1c63) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 0b0h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0b6h ; 0x0a80; st2@0x0a80 (30,0x07d3) RAW/DEBT; st5@0x0a87 (30,0x07d3) RAW/DEBT
        DB 001h, 0ffh, 0ffh, 026h, 0c7h, 087h, 0b4h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x0a90; st2@0x0a91 (16,0x0000) RAW/DEBT; st5@0x0a98 (16,0x1be1) RAW/DEBT
        DB 0bah, 001h, 0ffh, 0ffh, 026h, 0c7h, 087h, 0b8h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0aa0; st2@0x0aa2 (16,0x0000) RAW/DEBT; st5@0x0aa9 (16,0x1c7b) RAW/DEBT
        DB 087h, 0beh, 001h, 000h, 000h, 026h, 0c7h, 087h, 0bch, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x0ab0; st2@0x0ab3 (4,0x1d99) RAW/DEBT; st5@0x0aba (4,0x1d99) RAW/DEBT
        DB 0c7h, 087h, 0c2h, 001h, 000h, 000h, 026h, 0c7h, 087h, 0c0h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x0ac0; st2@0x0ac4 (4,0x1e2d) RAW/DEBT; st5@0x0acb (4,0x1e2d) RAW/DEBT
        DB 026h, 0c7h, 087h, 0c6h, 001h, 000h, 000h, 026h, 0c7h, 087h, 0c4h, 001h, 0ffh, 0ffh, 0c4h, 05eh ; 0x0ad0; st2@0x0ad5 (30,0x0886) RAW/DEBT; st5@0x0adc (30,0x0886) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 0cah, 001h, 000h, 000h, 026h, 0c7h, 087h, 0c8h, 001h, 0ffh, 0ffh, 0c4h ; 0x0ae0; st2@0x0ae6 (4,0x1d2a) RAW/DEBT; st5@0x0aed (4,0x1d2a) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 0ceh, 001h, 000h, 000h, 026h, 0c7h, 087h, 0cch, 001h, 0ffh, 0ffh ; 0x0af0; st2@0x0af7 (4,0x1ceb) RAW/DEBT; st5@0x0afe (4,0x1ceb) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0d2h, 001h, 000h, 000h, 026h, 0c7h, 087h, 0d0h, 001h, 0ffh ; 0x0b00; st2@0x0b08 (4,0x1d5a) RAW/DEBT; st5@0x0b0f (4,0x1d5a) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0d6h, 001h, 000h, 000h, 026h, 0c7h, 087h, 0d4h, 001h ; 0x0b10; st2@0x0b19 (4,0x1c84) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0dah, 001h, 000h, 000h, 026h, 0c7h, 087h, 0d8h ; 0x0b20; st5@0x0b20 (4,0x1c84) RAW/DEBT; st2@0x0b2a (4,0x1cb6) RAW/DEBT
        DB 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0deh, 001h, 000h, 000h, 026h, 0c7h, 087h ; 0x0b30; st5@0x0b31 (4,0x1cb6) RAW/DEBT; st2@0x0b3b (31,0x4906) RAW/DEBT
        DB 0dch, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0e2h, 001h, 000h, 000h, 026h, 0c7h ; 0x0b40; st5@0x0b42 (31,0x4906) RAW/DEBT; st2@0x0b4c (31,0x47e9) RAW/DEBT
        DB 087h, 0e0h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0e6h, 001h, 000h, 000h, 026h ; 0x0b50; st5@0x0b53 (31,0x47e9) RAW/DEBT; st2@0x0b5d (30,0x0942) RAW/DEBT
        DB 0c7h, 087h, 0e4h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0eah, 001h, 000h, 000h ; 0x0b60; st5@0x0b64 (30,0x0942) RAW/DEBT; st2@0x0b6e (30,0x0904) RAW/DEBT
        DB 026h, 0c7h, 087h, 0e8h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0eeh, 001h, 000h ; 0x0b70; e8 -> 0x0a77 intra-cell; st5@0x0b75 (30,0x0904) RAW/DEBT; st2@0x0b7f (30,0x08a7) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 0ech, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0f2h, 001h ; 0x0b80; st5@0x0b86 (30,0x08a7) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 0f0h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0f6h ; 0x0b90; st2@0x0b90 (17,0x11cc) RAW/DEBT; st5@0x0b97 (17,0x11cc) RAW/DEBT
        DB 001h, 000h, 000h, 026h, 0c7h, 087h, 0f4h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x0ba0; st2@0x0ba1 (17,0x1210) RAW/DEBT; st5@0x0ba8 (17,0x1210) RAW/DEBT
        DB 0fah, 001h, 000h, 000h, 026h, 0c7h, 087h, 0f8h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0bb0; st2@0x0bb2 (17,0x12e7) RAW/DEBT; st5@0x0bb9 (17,0x12e7) RAW/DEBT
        DB 087h, 0feh, 001h, 000h, 000h, 026h, 0c7h, 087h, 0fch, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x0bc0; st2@0x0bc3 (17,0x13ee) RAW/DEBT; st5@0x0bca (17,0x13ee) RAW/DEBT
        DB 0c7h, 087h, 002h, 002h, 000h, 000h, 026h, 0c7h, 087h, 000h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x0bd0; st2@0x0bd4 (17,0x1525) RAW/DEBT; st5@0x0bdb (17,0x1525) RAW/DEBT
        DB 026h, 0c7h, 087h, 006h, 002h, 000h, 000h, 026h, 0c7h, 087h, 004h, 002h, 0ffh, 0ffh, 0c4h, 05eh ; 0x0be0; st2@0x0be5 (17,0x161c) RAW/DEBT; st5@0x0bec (17,0x161c) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 00ah, 002h, 000h, 000h, 026h, 0c7h, 087h, 008h, 002h, 0ffh, 0ffh, 0c4h ; 0x0bf0; st2@0x0bf6 (17,0x1674) RAW/DEBT; st5@0x0bfd (17,0x1674) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 00eh, 002h, 000h, 000h, 026h, 0c7h, 087h, 00ch, 002h, 0ffh, 0ffh ; 0x0c00; st2@0x0c07 (17,0x1762) RAW/DEBT; st5@0x0c0e (17,0x1762) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 012h, 002h, 000h, 000h, 026h, 0c7h, 087h, 010h, 002h, 0ffh ; 0x0c10; st2@0x0c18 (17,0x17bb) RAW/DEBT; st5@0x0c1f (17,0x17bb) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 016h ; 0x0c20

; DEBT rows:
;   0x0944 st5 -> (31,0x5858)
;   0x094e st2 -> (31,0x572e)
;   0x0955 st5 -> (31,0x572e)
;   0x095f st2 -> (31,0x5804)
;   0x0966 st5 -> (31,0x5804)
;   0x0970 st2 -> (31,0x58db)
;   0x0977 st5 -> (31,0x58db)
;   0x0981 st2 -> (31,0x5935)
;   0x0988 st5 -> (31,0x5935)
;   0x0992 st2 -> (31,0x5078)
;   0x0999 st5 -> (31,0x5078)
;   0x09a3 st2 -> (31,0x50dd)
;   0x09aa st5 -> (31,0x50dd)
;   0x09b4 st2 -> (31,0x5158)
;   0x09bb st5 -> (31,0x5158)
;   0x09c5 st2 -> (31,0x51cb)
;   0x09cc st5 -> (31,0x51cb)
;   0x09d6 st2 -> (31,0x5249)
;   0x09dd st5 -> (31,0x5249)
;   0x09e7 st2 -> (31,0x52ad)
;   0x09ee st5 -> (31,0x52ad)
;   0x09f8 st2 -> (31,0x5348)
;   0x09ff st5 -> (31,0x5348)
;   0x0a09 st2 -> (31,0x32e6)
;   0x0a10 st5 -> (31,0x32e6)
;   0x0a1a st2 -> (31,0x3404)
;   0x0a21 st5 -> (31,0x3404)
;   0x0a2b st2 -> (5,0x28cb)
;   0x0a32 st5 -> (5,0x28cb)
;   0x0a3c st2 -> (5,0x28ad)
;   0x0a43 st5 -> (5,0x28ad)
;   0x0a4d st2 -> (5,0x291d)
;   0x0a54 st5 -> (5,0x291d)
;   0x0a5e st2 -> (5,0x3c30)
;   0x0a65 st5 -> (5,0x3c30)
;   0x0a6f st2 -> (16,0x0000)
;   0x0a76 st5 -> (16,0x1c63)
;   0x0a80 st2 -> (30,0x07d3)
;   0x0a87 st5 -> (30,0x07d3)
;   0x0a91 st2 -> (16,0x0000)
;   0x0a98 st5 -> (16,0x1be1)
;   0x0aa2 st2 -> (16,0x0000)
;   0x0aa9 st5 -> (16,0x1c7b)
;   0x0ab3 st2 -> (4,0x1d99)
;   0x0aba st5 -> (4,0x1d99)
;   0x0ac4 st2 -> (4,0x1e2d)
;   0x0acb st5 -> (4,0x1e2d)
;   0x0ad5 st2 -> (30,0x0886)
;   0x0adc st5 -> (30,0x0886)
;   0x0ae6 st2 -> (4,0x1d2a)
;   0x0aed st5 -> (4,0x1d2a)
;   0x0af7 st2 -> (4,0x1ceb)
;   0x0afe st5 -> (4,0x1ceb)
;   0x0b08 st2 -> (4,0x1d5a)
;   0x0b0f st5 -> (4,0x1d5a)
;   0x0b19 st2 -> (4,0x1c84)
;   0x0b20 st5 -> (4,0x1c84)
;   0x0b2a st2 -> (4,0x1cb6)
;   0x0b31 st5 -> (4,0x1cb6)
;   0x0b3b st2 -> (31,0x4906)
;   0x0b42 st5 -> (31,0x4906)
;   0x0b4c st2 -> (31,0x47e9)
;   0x0b53 st5 -> (31,0x47e9)
;   0x0b5d st2 -> (30,0x0942)
;   0x0b64 st5 -> (30,0x0942)
;   0x0b6e st2 -> (30,0x0904)
;   0x0b75 st5 -> (30,0x0904)
;   0x0b7f st2 -> (30,0x08a7)
;   0x0b86 st5 -> (30,0x08a7)
;   0x0b90 st2 -> (17,0x11cc)
;   0x0b97 st5 -> (17,0x11cc)
;   0x0ba1 st2 -> (17,0x1210)
;   0x0ba8 st5 -> (17,0x1210)
;   0x0bb2 st2 -> (17,0x12e7)
;   0x0bb9 st5 -> (17,0x12e7)
;   0x0bc3 st2 -> (17,0x13ee)
;   0x0bca st5 -> (17,0x13ee)
;   0x0bd4 st2 -> (17,0x1525)
;   0x0bdb st5 -> (17,0x1525)
;   0x0be5 st2 -> (17,0x161c)
;   0x0bec st5 -> (17,0x161c)
;   0x0bf6 st2 -> (17,0x1674)
;   0x0bfd st5 -> (17,0x1674)
;   0x0c07 st2 -> (17,0x1762)
;   0x0c0e st5 -> (17,0x1762)
;   0x0c18 st2 -> (17,0x17bb)
;   0x0c1f st5 -> (17,0x17bb)

SEG16C  ENDS
        END
