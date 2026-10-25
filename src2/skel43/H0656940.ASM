; H0656940.ASM - HH16.EXE ord-16 cell [0x0656,0x0940) (746 B of 7386; seg 16 gid 0x1078, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 4ee3b6f8ed1e6fd3a1cb43891689fdca fixups 88 span 746 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x29, (11,*) x2, (12,*) x1, (17,*) x1, (22,*) x3, (25,*) x1, (30,*) x1, (31,*) x1, (32,*) x2, (35,*) x2, (36,*) x2, (37,*) x3, (6,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op16_* set (x2)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x354 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG16C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB2C pad was - between the SEG13C cells and the SEG17C cells; ticket 001-exe-w10a, the S43PB2C retirement - SEG16C was its only coverage; DEF ordinal 16 by first appearance); WORD SEGDEF at the 0x0656 start; mints 0 (the relay mint law: every walked fn start of this side; the EXT43 @Op16_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell STARTS at a split-law point (the oversized fn continues from 0x0656; DB-verbatim; per-side split table - the relay law).
; DEAD-TILE SPLIT: this cell ENDS at a split-law point (the oversized fn continues in the next cell at 0x0940; the split law: ticket 001-exe-w8, per-side fixup-window-safe bisection; cells stay DB-verbatim).

        .286

SEG16C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG16C

        DB 0b4h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x0656; st5@0x0658 (31,0x6056) RAW/DEBT
        DB 0bah, 000h, 000h, 000h, 026h, 0c7h, 087h, 0b8h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0660; st2@0x0662 (31,0x6439) RAW/DEBT; st5@0x0669 (31,0x6439) RAW/DEBT
        DB 087h, 0beh, 000h, 000h, 000h, 026h, 0c7h, 087h, 0bch, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x0670; st2@0x0673 (31,0x6384) RAW/DEBT; st5@0x067a (31,0x6384) RAW/DEBT
        DB 0c7h, 087h, 0c2h, 000h, 000h, 000h, 026h, 0c7h, 087h, 0c0h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x0680; st2@0x0684 (31,0x6306) RAW/DEBT; st5@0x068b (31,0x6306) RAW/DEBT
        DB 026h, 0c7h, 087h, 0c6h, 000h, 000h, 000h, 026h, 0c7h, 087h, 0c4h, 000h, 0ffh, 0ffh, 0c4h, 05eh ; 0x0690; st2@0x0695 (31,0x634c) RAW/DEBT; st5@0x069c (31,0x634c) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 0cah, 000h, 000h, 000h, 026h, 0c7h, 087h, 0c8h, 000h, 0ffh, 0ffh, 0c4h ; 0x06a0; st2@0x06a6 (31,0x6367) RAW/DEBT; st5@0x06ad (31,0x6367) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 0ceh, 000h, 000h, 000h, 026h, 0c7h, 087h, 0cch, 000h, 0ffh, 0ffh ; 0x06b0; st2@0x06b7 (31,0x6ae9) RAW/DEBT; st5@0x06be (31,0x6ae9) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0d2h, 000h, 000h, 000h, 026h, 0c7h, 087h, 0d0h, 000h, 0ffh ; 0x06c0; st2@0x06c8 (31,0x6a9e) RAW/DEBT; st5@0x06cf (31,0x6a9e) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0d6h, 000h, 000h, 000h, 026h, 0c7h, 087h, 0d4h, 000h ; 0x06d0; st2@0x06d9 (31,0x6ac2) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0dah, 000h, 000h, 000h, 026h, 0c7h, 087h, 0d8h ; 0x06e0; st5@0x06e0 (31,0x6ac2) RAW/DEBT; st2@0x06ea (31,0x2edd) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0deh, 000h, 000h, 000h, 026h, 0c7h, 087h ; 0x06f0; st5@0x06f1 (31,0x2edd) RAW/DEBT; st2@0x06fb (31,0x3ad9) RAW/DEBT
        DB 0dch, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0e2h, 000h, 000h, 000h, 026h, 0c7h ; 0x0700; st5@0x0702 (31,0x3ad9) RAW/DEBT; st2@0x070c (31,0x370a) RAW/DEBT
        DB 087h, 0e0h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0e6h, 000h, 000h, 000h, 026h ; 0x0710; st5@0x0713 (31,0x370a) RAW/DEBT; st2@0x071d (31,0x0cd1) RAW/DEBT
        DB 0c7h, 087h, 0e4h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0eah, 000h, 000h, 000h ; 0x0720; st5@0x0724 (31,0x0cd1) RAW/DEBT; st2@0x072e (31,0x0d0e) RAW/DEBT
        DB 026h, 0c7h, 087h, 0e8h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0eeh, 000h, 000h ; 0x0730; e8 -> 0x0636 cross-cell; st5@0x0735 (31,0x0d0e) RAW/DEBT; st2@0x073f (31,0x2a0f) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 0ech, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0f2h, 000h ; 0x0740; st5@0x0746 (31,0x2a0f) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 0f0h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0f6h ; 0x0750; st2@0x0750 (31,0x1a3f) RAW/DEBT; st5@0x0757 (31,0x1a3f) RAW/DEBT
        DB 000h, 000h, 000h, 026h, 0c7h, 087h, 0f4h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x0760; st2@0x0761 (31,0x1bf0) RAW/DEBT; st5@0x0768 (31,0x1bf0) RAW/DEBT
        DB 0fah, 000h, 000h, 000h, 026h, 0c7h, 087h, 0f8h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0770; st2@0x0772 (31,0x1920) RAW/DEBT; st5@0x0779 (31,0x1920) RAW/DEBT
        DB 087h, 0feh, 000h, 000h, 000h, 026h, 0c7h, 087h, 0fch, 000h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x0780; st2@0x0783 (31,0x1973) RAW/DEBT; st5@0x078a (31,0x1973) RAW/DEBT
        DB 0c7h, 087h, 002h, 001h, 000h, 000h, 026h, 0c7h, 087h, 000h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x0790; st2@0x0794 (31,0x19c6) RAW/DEBT; st5@0x079b (31,0x19c6) RAW/DEBT
        DB 026h, 0c7h, 087h, 006h, 001h, 000h, 000h, 026h, 0c7h, 087h, 004h, 001h, 0ffh, 0ffh, 0c4h, 05eh ; 0x07a0; st2@0x07a5 (31,0x1c0f) RAW/DEBT; st5@0x07ac (31,0x1c0f) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 00ah, 001h, 000h, 000h, 026h, 0c7h, 087h, 008h, 001h, 0ffh, 0ffh, 0c4h ; 0x07b0; st2@0x07b6 (31,0x5e81) RAW/DEBT; st5@0x07bd (31,0x5e81) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 00eh, 001h, 000h, 000h, 026h, 0c7h, 087h, 00ch, 001h, 0ffh, 0ffh ; 0x07c0; st2@0x07c7 (31,0x5eaf) RAW/DEBT; st5@0x07ce (31,0x5eaf) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 012h, 001h, 000h, 000h, 026h, 0c7h, 087h, 010h, 001h, 0ffh ; 0x07d0; st2@0x07d8 (31,0x59dd) RAW/DEBT; st5@0x07df (31,0x59dd) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 016h, 001h, 000h, 000h, 026h, 0c7h, 087h, 014h, 001h ; 0x07e0; st2@0x07e9 (31,0x5a70) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 01ah, 001h, 000h, 000h, 026h, 0c7h, 087h, 018h ; 0x07f0; st5@0x07f0 (31,0x5a70) RAW/DEBT; st2@0x07fa (31,0x5a2c) RAW/DEBT
        DB 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 01eh, 001h, 000h, 000h, 026h, 0c7h, 087h ; 0x0800; st5@0x0801 (31,0x5a2c) RAW/DEBT; st2@0x080b (31,0x5d71) RAW/DEBT
        DB 01ch, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 022h, 001h, 000h, 000h, 026h, 0c7h ; 0x0810; st5@0x0812 (31,0x5d71) RAW/DEBT; st2@0x081c (31,0x4441) RAW/DEBT
        DB 087h, 020h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 026h, 001h, 000h, 000h, 026h ; 0x0820; st5@0x0823 (31,0x4441) RAW/DEBT; st2@0x082d (31,0x447d) RAW/DEBT
        DB 0c7h, 087h, 024h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 02ah, 001h, 000h, 000h ; 0x0830; st5@0x0834 (31,0x447d) RAW/DEBT; st2@0x083e (31,0x46ef) RAW/DEBT
        DB 026h, 0c7h, 087h, 028h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 02eh, 001h, 000h ; 0x0840; st5@0x0845 (31,0x46ef) RAW/DEBT; st2@0x084f (31,0x4738) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 02ch, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 032h, 001h ; 0x0850; st5@0x0856 (31,0x4738) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 030h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 036h ; 0x0860; st2@0x0860 (31,0x478d) RAW/DEBT; st5@0x0867 (31,0x478d) RAW/DEBT
        DB 001h, 000h, 000h, 026h, 0c7h, 087h, 034h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x0870; st2@0x0871 (31,0x1a19) RAW/DEBT; st5@0x0878 (31,0x1a19) RAW/DEBT
        DB 03ah, 001h, 000h, 000h, 026h, 0c7h, 087h, 038h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0880; st2@0x0882 (31,0x5437) RAW/DEBT; st5@0x0889 (31,0x5437) RAW/DEBT
        DB 087h, 03eh, 001h, 000h, 000h, 026h, 0c7h, 087h, 03ch, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x0890; st2@0x0893 (31,0x5507) RAW/DEBT; st5@0x089a (31,0x5507) RAW/DEBT
        DB 0c7h, 087h, 042h, 001h, 000h, 000h, 026h, 0c7h, 087h, 040h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x08a0; st2@0x08a4 (31,0x5544) RAW/DEBT; st5@0x08ab (31,0x5544) RAW/DEBT
        DB 026h, 0c7h, 087h, 046h, 001h, 000h, 000h, 026h, 0c7h, 087h, 044h, 001h, 0ffh, 0ffh, 0c4h, 05eh ; 0x08b0; st2@0x08b5 (31,0x5581) RAW/DEBT; st5@0x08bc (31,0x5581) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 04ah, 001h, 000h, 000h, 026h, 0c7h, 087h, 048h, 001h, 0ffh, 0ffh, 0c4h ; 0x08c0; st2@0x08c6 (31,0x3159) RAW/DEBT; st5@0x08cd (31,0x3159) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 04eh, 001h, 000h, 000h, 026h, 0c7h, 087h, 04ch, 001h, 0ffh, 0ffh ; 0x08d0; st2@0x08d7 (31,0x53d4) RAW/DEBT; st5@0x08de (31,0x53d4) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 052h, 001h, 000h, 000h, 026h, 0c7h, 087h, 050h, 001h, 0ffh ; 0x08e0; st2@0x08e8 (31,0x55c3) RAW/DEBT; st5@0x08ef (31,0x55c3) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 056h, 001h, 000h, 000h, 026h, 0c7h, 087h, 054h, 001h ; 0x08f0; st2@0x08f9 (31,0x563f) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 05ah, 001h, 000h, 000h, 026h, 0c7h, 087h, 058h ; 0x0900; st5@0x0900 (31,0x563f) RAW/DEBT; st2@0x090a (31,0x56b5) RAW/DEBT
        DB 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 05eh, 001h, 000h, 000h, 026h, 0c7h, 087h ; 0x0910; st5@0x0911 (31,0x56b5) RAW/DEBT; st2@0x091b (31,0x57b0) RAW/DEBT
        DB 05ch, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 062h, 001h, 000h, 000h, 026h, 0c7h ; 0x0920; st5@0x0922 (31,0x57b0) RAW/DEBT; st2@0x092c (31,0x58b5) RAW/DEBT
        DB 087h, 060h, 001h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 066h, 001h, 000h, 000h, 026h ; 0x0930; st5@0x0933 (31,0x58b5) RAW/DEBT; st2@0x093d (31,0x5858) RAW/DEBT

; DEBT rows:
;   0x0658 st5 -> (31,0x6056)
;   0x0662 st2 -> (31,0x6439)
;   0x0669 st5 -> (31,0x6439)
;   0x0673 st2 -> (31,0x6384)
;   0x067a st5 -> (31,0x6384)
;   0x0684 st2 -> (31,0x6306)
;   0x068b st5 -> (31,0x6306)
;   0x0695 st2 -> (31,0x634c)
;   0x069c st5 -> (31,0x634c)
;   0x06a6 st2 -> (31,0x6367)
;   0x06ad st5 -> (31,0x6367)
;   0x06b7 st2 -> (31,0x6ae9)
;   0x06be st5 -> (31,0x6ae9)
;   0x06c8 st2 -> (31,0x6a9e)
;   0x06cf st5 -> (31,0x6a9e)
;   0x06d9 st2 -> (31,0x6ac2)
;   0x06e0 st5 -> (31,0x6ac2)
;   0x06ea st2 -> (31,0x2edd)
;   0x06f1 st5 -> (31,0x2edd)
;   0x06fb st2 -> (31,0x3ad9)
;   0x0702 st5 -> (31,0x3ad9)
;   0x070c st2 -> (31,0x370a)
;   0x0713 st5 -> (31,0x370a)
;   0x071d st2 -> (31,0x0cd1)
;   0x0724 st5 -> (31,0x0cd1)
;   0x072e st2 -> (31,0x0d0e)
;   0x0735 st5 -> (31,0x0d0e)
;   0x073f st2 -> (31,0x2a0f)
;   0x0746 st5 -> (31,0x2a0f)
;   0x0750 st2 -> (31,0x1a3f)
;   0x0757 st5 -> (31,0x1a3f)
;   0x0761 st2 -> (31,0x1bf0)
;   0x0768 st5 -> (31,0x1bf0)
;   0x0772 st2 -> (31,0x1920)
;   0x0779 st5 -> (31,0x1920)
;   0x0783 st2 -> (31,0x1973)
;   0x078a st5 -> (31,0x1973)
;   0x0794 st2 -> (31,0x19c6)
;   0x079b st5 -> (31,0x19c6)
;   0x07a5 st2 -> (31,0x1c0f)
;   0x07ac st5 -> (31,0x1c0f)
;   0x07b6 st2 -> (31,0x5e81)
;   0x07bd st5 -> (31,0x5e81)
;   0x07c7 st2 -> (31,0x5eaf)
;   0x07ce st5 -> (31,0x5eaf)
;   0x07d8 st2 -> (31,0x59dd)
;   0x07df st5 -> (31,0x59dd)
;   0x07e9 st2 -> (31,0x5a70)
;   0x07f0 st5 -> (31,0x5a70)
;   0x07fa st2 -> (31,0x5a2c)
;   0x0801 st5 -> (31,0x5a2c)
;   0x080b st2 -> (31,0x5d71)
;   0x0812 st5 -> (31,0x5d71)
;   0x081c st2 -> (31,0x4441)
;   0x0823 st5 -> (31,0x4441)
;   0x082d st2 -> (31,0x447d)
;   0x0834 st5 -> (31,0x447d)
;   0x083e st2 -> (31,0x46ef)
;   0x0845 st5 -> (31,0x46ef)
;   0x084f st2 -> (31,0x4738)
;   0x0856 st5 -> (31,0x4738)
;   0x0860 st2 -> (31,0x478d)
;   0x0867 st5 -> (31,0x478d)
;   0x0871 st2 -> (31,0x1a19)
;   0x0878 st5 -> (31,0x1a19)
;   0x0882 st2 -> (31,0x5437)
;   0x0889 st5 -> (31,0x5437)
;   0x0893 st2 -> (31,0x5507)
;   0x089a st5 -> (31,0x5507)
;   0x08a4 st2 -> (31,0x5544)
;   0x08ab st5 -> (31,0x5544)
;   0x08b5 st2 -> (31,0x5581)
;   0x08bc st5 -> (31,0x5581)
;   0x08c6 st2 -> (31,0x3159)
;   0x08cd st5 -> (31,0x3159)
;   0x08d7 st2 -> (31,0x53d4)
;   0x08de st5 -> (31,0x53d4)
;   0x08e8 st2 -> (31,0x55c3)
;   0x08ef st5 -> (31,0x55c3)
;   0x08f9 st2 -> (31,0x563f)
;   0x0900 st5 -> (31,0x563f)
;   0x090a st2 -> (31,0x56b5)
;   0x0911 st5 -> (31,0x56b5)
;   0x091b st2 -> (31,0x57b0)
;   0x0922 st5 -> (31,0x57b0)
;   0x092c st2 -> (31,0x58b5)
;   0x0933 st5 -> (31,0x58b5)
;   0x093d st2 -> (31,0x5858)

SEG16C  ENDS
        END
