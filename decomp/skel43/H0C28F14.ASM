; H0C28F14.ASM - HH16.EXE ord-16 cell [0x0c28,0x0f14) (748 B of 7386; seg 16 gid 0x1078, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 c219727422493a45af5ab4148a6c881b fixups 88 span 748 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x29, (11,*) x2, (12,*) x1, (17,*) x1, (22,*) x3, (25,*) x1, (30,*) x1, (31,*) x1, (32,*) x2, (35,*) x2, (36,*) x2, (37,*) x3, (6,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op16_* set (x2)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x354 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG16C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB2C pad was - between the SEG13C cells and the SEG17C cells; ticket 001-exe-w10a, the S43PB2C retirement - SEG16C was its only coverage; DEF ordinal 16 by first appearance); WORD SEGDEF at the 0x0c28 start; mints 0 (the relay mint law: every walked fn start of this side; the EXT43 @Op16_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell STARTS at a split-law point (the oversized fn continues from 0x0c28; DB-verbatim; per-side split table - the relay law).
; DEAD-TILE SPLIT: this cell ENDS at a split-law point (the oversized fn continues in the next cell at 0x0f14; the split law: ticket 001-exe-w8, per-side fixup-window-safe bisection; cells stay DB-verbatim).

        .286

SEG16C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG16C

        DB 002h, 000h, 000h, 026h, 0c7h, 087h, 014h, 002h ; 0x0c28; st2@0x0c29 (17,0x18cf) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 01ah, 002h, 000h, 000h, 026h, 0c7h, 087h, 018h ; 0x0c30; st5@0x0c30 (17,0x18cf) RAW/DEBT; st2@0x0c3a (17,0x1928) RAW/DEBT
        DB 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 01eh, 002h, 000h, 000h, 026h, 0c7h, 087h ; 0x0c40; st5@0x0c41 (17,0x1928) RAW/DEBT; st2@0x0c4b (17,0x1986) RAW/DEBT
        DB 01ch, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 022h, 002h, 000h, 000h, 026h, 0c7h ; 0x0c50; st5@0x0c52 (17,0x1986) RAW/DEBT; st2@0x0c5c (17,0x19e0) RAW/DEBT
        DB 087h, 020h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 026h, 002h, 000h, 000h, 026h ; 0x0c60; st5@0x0c63 (17,0x19e0) RAW/DEBT; st2@0x0c6d (17,0x1a51) RAW/DEBT
        DB 0c7h, 087h, 024h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 02ah, 002h, 000h, 000h ; 0x0c70; st5@0x0c74 (17,0x1a51) RAW/DEBT; st2@0x0c7e (17,0x1aa7) RAW/DEBT
        DB 026h, 0c7h, 087h, 028h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 02eh, 002h, 000h ; 0x0c80; st5@0x0c85 (17,0x1aa7) RAW/DEBT; st2@0x0c8f (17,0x1b02) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 02ch, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 032h, 002h ; 0x0c90; st5@0x0c96 (17,0x1b02) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 030h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 036h ; 0x0ca0; st2@0x0ca0 (17,0x0de4) RAW/DEBT; st5@0x0ca7 (17,0x0de4) RAW/DEBT
        DB 002h, 000h, 000h, 026h, 0c7h, 087h, 034h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x0cb0; st2@0x0cb1 (17,0x0eaf) RAW/DEBT; st5@0x0cb8 (17,0x0eaf) RAW/DEBT
        DB 03ah, 002h, 000h, 000h, 026h, 0c7h, 087h, 038h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0cc0; st2@0x0cc2 (25,0x0657) RAW/DEBT; st5@0x0cc9 (25,0x0657) RAW/DEBT
        DB 087h, 03eh, 002h, 000h, 000h, 026h, 0c7h, 087h, 03ch, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x0cd0; st2@0x0cd3 (25,0x068d) RAW/DEBT; st5@0x0cda (25,0x068d) RAW/DEBT
        DB 0c7h, 087h, 042h, 002h, 000h, 000h, 026h, 0c7h, 087h, 040h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x0ce0; st2@0x0ce4 (25,0x0724) RAW/DEBT; st5@0x0ceb (25,0x0724) RAW/DEBT
        DB 026h, 0c7h, 087h, 046h, 002h, 000h, 000h, 026h, 0c7h, 087h, 044h, 002h, 0ffh, 0ffh, 0c4h, 05eh ; 0x0cf0; st2@0x0cf5 (25,0x074e) RAW/DEBT; st5@0x0cfc (25,0x074e) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 04ah, 002h, 000h, 000h, 026h, 0c7h, 087h, 048h, 002h, 0ffh, 0ffh, 0c4h ; 0x0d00; st2@0x0d06 (25,0x0779) RAW/DEBT; st5@0x0d0d (25,0x0779) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 04eh, 002h, 000h, 000h, 026h, 0c7h, 087h, 04ch, 002h, 0ffh, 0ffh ; 0x0d10; st2@0x0d17 (25,0x07e9) RAW/DEBT; st5@0x0d1e (25,0x07e9) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 052h, 002h, 000h, 000h, 026h, 0c7h, 087h, 050h, 002h, 0ffh ; 0x0d20; st2@0x0d28 (25,0x082f) RAW/DEBT; st5@0x0d2f (25,0x082f) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 056h, 002h, 000h, 000h, 026h, 0c7h, 087h, 054h, 002h ; 0x0d30; st2@0x0d39 (25,0x085c) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 05ah, 002h, 000h, 000h, 026h, 0c7h, 087h, 058h ; 0x0d40; st5@0x0d40 (25,0x085c) RAW/DEBT; st2@0x0d4a (21,0x060d) RAW/DEBT
        DB 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 05eh, 002h, 000h, 000h, 026h, 0c7h, 087h ; 0x0d50; st5@0x0d51 (21,0x060d) RAW/DEBT; st2@0x0d5b (21,0x062c) RAW/DEBT
        DB 05ch, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 062h, 002h, 000h, 000h, 026h, 0c7h ; 0x0d60; st5@0x0d62 (21,0x062c) RAW/DEBT; st2@0x0d6c (18,0x06c4) RAW/DEBT
        DB 087h, 060h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 066h, 002h, 000h, 000h, 026h ; 0x0d70; st5@0x0d73 (18,0x06c4) RAW/DEBT; st2@0x0d7d (18,0x06f6) RAW/DEBT
        DB 0c7h, 087h, 064h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 06ah, 002h, 000h, 000h ; 0x0d80; st5@0x0d84 (18,0x06f6) RAW/DEBT; st2@0x0d8e (22,0x0afe) RAW/DEBT
        DB 026h, 0c7h, 087h, 068h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 06eh, 002h, 000h ; 0x0d90; st5@0x0d95 (22,0x0afe) RAW/DEBT; st2@0x0d9f (22,0x0bb3) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 06ch, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 072h, 002h ; 0x0da0; st5@0x0da6 (22,0x0bb3) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 070h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 076h ; 0x0db0; st2@0x0db0 (22,0x0bdb) RAW/DEBT; st5@0x0db7 (22,0x0bdb) RAW/DEBT
        DB 002h, 000h, 000h, 026h, 0c7h, 087h, 074h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x0dc0; st2@0x0dc1 (22,0x0c03) RAW/DEBT; st5@0x0dc8 (22,0x0c03) RAW/DEBT
        DB 07ah, 002h, 000h, 000h, 026h, 0c7h, 087h, 078h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0dd0; st2@0x0dd2 (22,0x0c2b) RAW/DEBT; st5@0x0dd9 (22,0x0c2b) RAW/DEBT
        DB 087h, 07eh, 002h, 000h, 000h, 026h, 0c7h, 087h, 07ch, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x0de0; st2@0x0de3 (22,0x0c76) RAW/DEBT; st5@0x0dea (22,0x0c76) RAW/DEBT
        DB 0c7h, 087h, 082h, 002h, 0ffh, 0ffh, 026h, 0c7h, 087h, 080h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x0df0; st2@0x0df4 (16,0x0000) RAW/DEBT; st5@0x0dfb (16,0x0198) RAW/DEBT
        DB 026h, 0c7h, 087h, 086h, 002h, 0ffh, 0ffh, 026h, 0c7h, 087h, 084h, 002h, 0ffh, 0ffh, 0c4h, 05eh ; 0x0e00; st2@0x0e05 (16,0x0000) RAW/DEBT; st5@0x0e0c (16,0x1ac1) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 08ah, 002h, 000h, 000h, 026h, 0c7h, 087h, 088h, 002h, 0ffh, 0ffh, 0c4h ; 0x0e10; st2@0x0e16 (18,0x0726) RAW/DEBT; st5@0x0e1d (18,0x0726) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 08eh, 002h, 000h, 000h, 026h, 0c7h, 087h, 08ch, 002h, 0ffh, 0ffh ; 0x0e20; st2@0x0e27 (18,0x076a) RAW/DEBT; st5@0x0e2e (18,0x076a) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 092h, 002h, 0ffh, 0ffh, 026h, 0c7h, 087h, 090h, 002h, 0ffh ; 0x0e30; st2@0x0e38 (16,0x0000) RAW/DEBT; st5@0x0e3f (16,0x1b20) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 096h, 002h, 0ffh, 0ffh, 026h, 0c7h, 087h, 094h, 002h ; 0x0e40; st2@0x0e49 (16,0x0000) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 09ah, 002h, 0ffh, 0ffh, 026h, 0c7h, 087h, 098h ; 0x0e50; st5@0x0e50 (16,0x1b4a) RAW/DEBT; st2@0x0e5a (16,0x0000) RAW/DEBT
        DB 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 09eh, 002h, 0ffh, 0ffh, 026h, 0c7h, 087h ; 0x0e60; st5@0x0e61 (16,0x1b68) RAW/DEBT; st2@0x0e6b (16,0x0000) RAW/DEBT
        DB 09ch, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0a2h, 002h, 000h, 000h, 026h, 0c7h ; 0x0e70; st5@0x0e72 (16,0x1b83) RAW/DEBT; st2@0x0e7c (21,0x02f5) RAW/DEBT
        DB 087h, 0a0h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0a6h, 002h, 000h, 000h, 026h ; 0x0e80; st5@0x0e83 (21,0x02f5) RAW/DEBT; st2@0x0e8d (21,0x02db) RAW/DEBT
        DB 0c7h, 087h, 0a4h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0aah, 002h, 000h, 000h ; 0x0e90; st5@0x0e94 (21,0x02db) RAW/DEBT; st2@0x0e9e (21,0x0330) RAW/DEBT
        DB 026h, 0c7h, 087h, 0a8h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0aeh, 002h, 000h ; 0x0ea0; st5@0x0ea5 (21,0x0330) RAW/DEBT; st2@0x0eaf (5,0x0eb7) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 0ach, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0b2h, 002h ; 0x0eb0; st5@0x0eb6 (5,0x0eb7) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 0b0h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0b6h ; 0x0ec0; st2@0x0ec0 (8,0x00a9) RAW/DEBT; st5@0x0ec7 (8,0x00a9) RAW/DEBT
        DB 002h, 000h, 000h, 026h, 0c7h, 087h, 0b4h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x0ed0; st2@0x0ed1 (29,0x0416) RAW/DEBT; st5@0x0ed8 (29,0x0416) RAW/DEBT
        DB 0bah, 002h, 000h, 000h, 026h, 0c7h, 087h, 0b8h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0ee0; st2@0x0ee2 (29,0x0599) RAW/DEBT; st5@0x0ee9 (29,0x0599) RAW/DEBT
        DB 087h, 0beh, 002h, 000h, 000h, 026h, 0c7h, 087h, 0bch, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x0ef0; st2@0x0ef3 (29,0x2bdf) RAW/DEBT; st5@0x0efa (29,0x2bdf) RAW/DEBT
        DB 0c7h, 087h, 0c2h, 002h, 000h, 000h, 026h, 0c7h, 087h, 0c0h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x0f00; st2@0x0f04 (29,0x270a) RAW/DEBT; st5@0x0f0b (29,0x270a) RAW/DEBT
        DB 026h, 0c7h, 087h, 0c6h                      ; 0x0f10

; DEBT rows:
;   0x0c29 st2 -> (17,0x18cf)
;   0x0c30 st5 -> (17,0x18cf)
;   0x0c3a st2 -> (17,0x1928)
;   0x0c41 st5 -> (17,0x1928)
;   0x0c4b st2 -> (17,0x1986)
;   0x0c52 st5 -> (17,0x1986)
;   0x0c5c st2 -> (17,0x19e0)
;   0x0c63 st5 -> (17,0x19e0)
;   0x0c6d st2 -> (17,0x1a51)
;   0x0c74 st5 -> (17,0x1a51)
;   0x0c7e st2 -> (17,0x1aa7)
;   0x0c85 st5 -> (17,0x1aa7)
;   0x0c8f st2 -> (17,0x1b02)
;   0x0c96 st5 -> (17,0x1b02)
;   0x0ca0 st2 -> (17,0x0de4)
;   0x0ca7 st5 -> (17,0x0de4)
;   0x0cb1 st2 -> (17,0x0eaf)
;   0x0cb8 st5 -> (17,0x0eaf)
;   0x0cc2 st2 -> (25,0x0657)
;   0x0cc9 st5 -> (25,0x0657)
;   0x0cd3 st2 -> (25,0x068d)
;   0x0cda st5 -> (25,0x068d)
;   0x0ce4 st2 -> (25,0x0724)
;   0x0ceb st5 -> (25,0x0724)
;   0x0cf5 st2 -> (25,0x074e)
;   0x0cfc st5 -> (25,0x074e)
;   0x0d06 st2 -> (25,0x0779)
;   0x0d0d st5 -> (25,0x0779)
;   0x0d17 st2 -> (25,0x07e9)
;   0x0d1e st5 -> (25,0x07e9)
;   0x0d28 st2 -> (25,0x082f)
;   0x0d2f st5 -> (25,0x082f)
;   0x0d39 st2 -> (25,0x085c)
;   0x0d40 st5 -> (25,0x085c)
;   0x0d4a st2 -> (21,0x060d)
;   0x0d51 st5 -> (21,0x060d)
;   0x0d5b st2 -> (21,0x062c)
;   0x0d62 st5 -> (21,0x062c)
;   0x0d6c st2 -> (18,0x06c4)
;   0x0d73 st5 -> (18,0x06c4)
;   0x0d7d st2 -> (18,0x06f6)
;   0x0d84 st5 -> (18,0x06f6)
;   0x0d8e st2 -> (22,0x0afe)
;   0x0d95 st5 -> (22,0x0afe)
;   0x0d9f st2 -> (22,0x0bb3)
;   0x0da6 st5 -> (22,0x0bb3)
;   0x0db0 st2 -> (22,0x0bdb)
;   0x0db7 st5 -> (22,0x0bdb)
;   0x0dc1 st2 -> (22,0x0c03)
;   0x0dc8 st5 -> (22,0x0c03)
;   0x0dd2 st2 -> (22,0x0c2b)
;   0x0dd9 st5 -> (22,0x0c2b)
;   0x0de3 st2 -> (22,0x0c76)
;   0x0dea st5 -> (22,0x0c76)
;   0x0df4 st2 -> (16,0x0000)
;   0x0dfb st5 -> (16,0x0198)
;   0x0e05 st2 -> (16,0x0000)
;   0x0e0c st5 -> (16,0x1ac1)
;   0x0e16 st2 -> (18,0x0726)
;   0x0e1d st5 -> (18,0x0726)
;   0x0e27 st2 -> (18,0x076a)
;   0x0e2e st5 -> (18,0x076a)
;   0x0e38 st2 -> (16,0x0000)
;   0x0e3f st5 -> (16,0x1b20)
;   0x0e49 st2 -> (16,0x0000)
;   0x0e50 st5 -> (16,0x1b4a)
;   0x0e5a st2 -> (16,0x0000)
;   0x0e61 st5 -> (16,0x1b68)
;   0x0e6b st2 -> (16,0x0000)
;   0x0e72 st5 -> (16,0x1b83)
;   0x0e7c st2 -> (21,0x02f5)
;   0x0e83 st5 -> (21,0x02f5)
;   0x0e8d st2 -> (21,0x02db)
;   0x0e94 st5 -> (21,0x02db)
;   0x0e9e st2 -> (21,0x0330)
;   0x0ea5 st5 -> (21,0x0330)
;   0x0eaf st2 -> (5,0x0eb7)
;   0x0eb6 st5 -> (5,0x0eb7)
;   0x0ec0 st2 -> (8,0x00a9)
;   0x0ec7 st5 -> (8,0x00a9)
;   0x0ed1 st2 -> (29,0x0416)
;   0x0ed8 st5 -> (29,0x0416)
;   0x0ee2 st2 -> (29,0x0599)
;   0x0ee9 st5 -> (29,0x0599)
;   0x0ef3 st2 -> (29,0x2bdf)
;   0x0efa st5 -> (29,0x2bdf)
;   0x0f04 st2 -> (29,0x270a)
;   0x0f0b st5 -> (29,0x270a)

SEG16C  ENDS
        END
