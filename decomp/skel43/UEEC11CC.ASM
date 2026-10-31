; UEEC11CC.ASM - UNLOCK.EXE ord-16 cell [0x0eec,0x11cc) (736 B of 7301; seg 16 gid 0x1078, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 7b6589e4763d8ce7a9c99b43f229cc2f fixups 86 span 736 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x29, (11,*) x2, (12,*) x1, (17,*) x1, (22,*) x3, (25,*) x1, (30,*) x1, (31,*) x1, (32,*) x2, (35,*) x2, (36,*) x2, (37,*) x3, (6,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op16_* set (x2)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x349 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG16C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB2C pad was - between the SEG13C cells and the SEG17C cells; ticket 001-exe-w10a, the S43PB2C retirement - SEG16C was its only coverage; DEF ordinal 16 by first appearance); BYTE SEGDEF at the 0x0eec start (143 growth-retire: the FX16-S1 boundary shift starts this chain at odd 0x0eed; WORD aligned made TLINK zero-pad +1 at 0x0eed - readout 143); mints 0 (the relay mint law: every walked fn start of this side; the EXT43 @Op16_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell STARTS at a split-law point (the oversized fn continues from 0x0eec; DB-verbatim; per-side split table - the relay law).
; DEAD-TILE SPLIT: this cell ENDS at a split-law point (the oversized fn continues in the next cell at 0x11cc; the split law: ticket 001-exe-w8, per-side fixup-window-safe bisection; cells stay DB-verbatim).

        .286

SEG16C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG16C

        DB 006h, 026h, 0c7h                            ; 0x0eed (FX16-S1: head byte 0x0eec -> U0C0BEEC tail)
        DB 087h, 0beh, 002h, 000h, 000h, 026h, 0c7h, 087h, 0bch, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x0ef0; st2@0x0ef3 (29,0x2bdf) RAW/DEBT; st5@0x0efa (29,0x2bdf) RAW/DEBT
        DB 0c7h, 087h, 0c2h, 002h, 000h, 000h, 026h, 0c7h, 087h, 0c0h, 002h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x0f00; st2@0x0f04 (29,0x270a) RAW/DEBT; st5@0x0f0b (29,0x270a) RAW/DEBT
        DB 026h, 0c7h, 087h, 0c6h, 002h, 000h, 000h, 026h, 0c7h, 087h, 0c4h, 002h, 0ffh, 0ffh, 0c4h, 05eh ; 0x0f10; st2@0x0f15 (29,0x0e17) RAW/DEBT; st5@0x0f1c (29,0x0e17) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 0cah, 002h, 0ffh, 0ffh, 026h, 0c7h, 087h, 0c8h, 002h, 0ffh, 0ffh, 0c4h ; 0x0f20; st2@0x0f26 (16,0x0000) RAW/DEBT; st5@0x0f2d (16,0x1ba7) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 0ceh, 002h, 000h, 000h, 026h, 0c7h, 087h, 0cch, 002h, 0ffh, 0ffh ; 0x0f30; st2@0x0f37 (29,0x0092) RAW/DEBT; st5@0x0f3e (29,0x0092) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0d2h, 002h, 000h, 000h, 026h, 0c7h, 087h, 0d0h, 002h, 0ffh ; 0x0f40; st2@0x0f48 (29,0x262c) RAW/DEBT; st5@0x0f4f (29,0x262c) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0d6h, 002h, 000h, 000h, 026h, 0c7h, 087h, 0d4h, 002h ; 0x0f50; st2@0x0f59 (29,0x2ae5) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 01ah, 003h, 000h, 000h, 026h, 0c7h, 087h, 018h ; 0x0f60; st5@0x0f60 (29,0x2ae5) RAW/DEBT; st2@0x0f6a (39,0x0987) RAW/DEBT
        DB 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 01eh, 003h, 000h, 000h, 026h, 0c7h, 087h ; 0x0f70; st5@0x0f71 (39,0x0987) RAW/DEBT; st2@0x0f7b (39,0x099f) RAW/DEBT
        DB 01ch, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 022h, 003h, 000h, 000h, 026h, 0c7h ; 0x0f80; st5@0x0f82 (39,0x099f) RAW/DEBT; st2@0x0f8c (39,0x09b6) RAW/DEBT
        DB 087h, 020h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 026h, 003h, 000h, 000h, 026h ; 0x0f90; st5@0x0f93 (39,0x09b6) RAW/DEBT; st2@0x0f9d (39,0x09cd) RAW/DEBT
        DB 0c7h, 087h, 024h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 02ah, 003h, 000h, 000h ; 0x0fa0; st5@0x0fa4 (39,0x09cd) RAW/DEBT; st2@0x0fae (39,0x0a12) RAW/DEBT
        DB 026h, 0c7h, 087h, 028h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 02eh, 003h, 000h ; 0x0fb0; st5@0x0fb5 (39,0x0a12) RAW/DEBT; st2@0x0fbf (39,0x0a4a) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 02ch, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 032h, 003h ; 0x0fc0; st5@0x0fc6 (39,0x0a4a) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 030h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 036h ; 0x0fd0; st2@0x0fd0 (39,0x0a62) RAW/DEBT; st5@0x0fd7 (39,0x0a62) RAW/DEBT
        DB 003h, 000h, 000h, 026h, 0c7h, 087h, 034h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x0fe0; st2@0x0fe1 (39,0x0a9c) RAW/DEBT; st5@0x0fe8 (39,0x0a9c) RAW/DEBT
        DB 03ah, 003h, 000h, 000h, 026h, 0c7h, 087h, 038h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0ff0; st2@0x0ff2 (39,0x0ad6) RAW/DEBT; st5@0x0ff9 (39,0x0ad6) RAW/DEBT
        DB 087h, 04ah, 003h, 000h, 000h, 026h, 0c7h, 087h, 048h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x1000; st2@0x1003 (2,0x0000) RAW/DEBT; st5@0x100a (2,0x0000) RAW/DEBT
        DB 0c7h, 087h, 056h, 003h, 000h, 000h, 026h, 0c7h, 087h, 054h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x1010; st2@0x1014 (24,0x13d4) RAW/DEBT; st5@0x101b (24,0x13d4) RAW/DEBT
        DB 026h, 0c7h, 087h, 05ah, 003h, 000h, 000h, 026h, 0c7h, 087h, 058h, 003h, 0ffh, 0ffh, 0c4h, 05eh ; 0x1020; st2@0x1025 (24,0x1428) RAW/DEBT; st5@0x102c (24,0x1428) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 05eh, 003h, 000h, 000h, 026h, 0c7h, 087h, 05ch, 003h, 0ffh, 0ffh, 0c4h ; 0x1030; st2@0x1036 (23,0x0c0c) RAW/DEBT; st5@0x103d (23,0x0c0c) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 062h, 003h, 000h, 000h, 026h, 0c7h, 087h, 060h, 003h, 0ffh, 0ffh ; 0x1040; st2@0x1047 (18,0x0fbb) RAW/DEBT; st5@0x104e (18,0x0fbb) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 066h, 003h, 000h, 000h, 026h, 0c7h, 087h, 064h, 003h, 0ffh ; 0x1050; st2@0x1058 (18,0x1133) RAW/DEBT; st5@0x105f (18,0x1133) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 06ah, 003h, 000h, 000h, 026h, 0c7h, 087h, 068h, 003h ; 0x1060; st2@0x1069 (18,0x1248) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 06eh, 003h, 000h, 000h, 026h, 0c7h, 087h, 06ch ; 0x1070; st5@0x1070 (18,0x1248) RAW/DEBT; st2@0x107a (18,0x1274) RAW/DEBT
        DB 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 072h, 003h, 0ffh, 0ffh, 026h, 0c7h, 087h ; 0x1080; st5@0x1081 (18,0x1274) RAW/DEBT; st2@0x108b (16,0x0000) RAW/DEBT
        DB 070h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 076h, 003h, 000h, 000h, 026h, 0c7h ; 0x1090; st5@0x1092 (16,0x1bbf) RAW/DEBT; st2@0x109c (2,0x005f) RAW/DEBT
        DB 087h, 074h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 07ah, 003h, 000h, 000h, 026h ; 0x10a0; st5@0x10a3 (2,0x005f) RAW/DEBT; st2@0x10ad (4,0x0717) RAW/DEBT
        DB 0c7h, 087h, 078h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 07eh, 003h, 000h, 000h ; 0x10b0; st5@0x10b4 (4,0x0717) RAW/DEBT; st2@0x10be (2,0x0020) RAW/DEBT
        DB 026h, 0c7h, 087h, 07ch, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 082h, 003h, 000h ; 0x10c0; st5@0x10c5 (2,0x0020) RAW/DEBT; st2@0x10cf (31,0x1673) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 080h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 086h, 003h ; 0x10d0; st5@0x10d6 (31,0x1673) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 084h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 08ah ; 0x10e0; st2@0x10e0 (31,0x169d) RAW/DEBT; st5@0x10e7 (31,0x169d) RAW/DEBT
        DB 003h, 000h, 000h, 026h, 0c7h, 087h, 088h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x10f0; st2@0x10f1 (4,0x0bf0) RAW/DEBT; st5@0x10f8 (4,0x0bf0) RAW/DEBT
        DB 08eh, 003h, 0ffh, 0ffh, 026h, 0c7h, 087h, 08ch, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x1100; st2@0x1102 (16,0x0000) RAW/DEBT; st5@0x1109 (16,0x1bd7) RAW/DEBT
        DB 087h, 092h, 003h, 000h, 000h, 026h, 0c7h, 087h, 090h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x1110; st2@0x1113 (6,0x0000) RAW/DEBT; st5@0x111a (6,0x0000) RAW/DEBT
        DB 0c7h, 087h, 096h, 003h, 000h, 000h, 026h, 0c7h, 087h, 094h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x1120; st2@0x1124 (12,0x0ed7) RAW/DEBT; st5@0x112b (12,0x0ed7) RAW/DEBT
        DB 026h, 0c7h, 087h, 09ah, 003h, 000h, 000h, 026h, 0c7h, 087h, 098h, 003h, 0ffh, 0ffh, 0c4h, 05eh ; 0x1130; st2@0x1135 (12,0x0ad2) RAW/DEBT; st5@0x113c (12,0x0ad2) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 09eh, 003h, 000h, 000h, 026h, 0c7h, 087h, 09ch, 003h, 0ffh, 0ffh, 0c4h ; 0x1140; st2@0x1146 (12,0x0c7c) RAW/DEBT; st5@0x114d (12,0x0c7c) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 0a2h, 003h, 000h, 000h, 026h, 0c7h, 087h, 0a0h, 003h, 0ffh, 0ffh ; 0x1150; st2@0x1157 (12,0x086e) RAW/DEBT; st5@0x115e (12,0x086e) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0a6h, 003h, 000h, 000h, 026h, 0c7h, 087h, 0a4h, 003h, 0ffh ; 0x1160; st2@0x1168 (12,0x068c) RAW/DEBT; st5@0x116f (12,0x068c) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0aah, 003h, 000h, 000h, 026h, 0c7h, 087h, 0a8h, 003h ; 0x1170; st2@0x1179 (12,0x041d) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0aeh, 003h, 000h, 000h, 026h, 0c7h, 087h, 0ach ; 0x1180; st5@0x1180 (12,0x041d) RAW/DEBT; st2@0x118a (12,0x03c8) RAW/DEBT
        DB 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0b2h, 003h, 000h, 000h, 026h, 0c7h, 087h ; 0x1190; st5@0x1191 (12,0x03c8) RAW/DEBT; st2@0x119b (4,0x1a26) RAW/DEBT
        DB 0b0h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0b6h, 003h, 000h, 000h, 026h, 0c7h ; 0x11a0; st5@0x11a2 (4,0x1a26) RAW/DEBT; st2@0x11ac (4,0x1a9e) RAW/DEBT
        DB 087h, 0b4h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0bah, 003h, 000h, 000h, 026h ; 0x11b0; st5@0x11b3 (4,0x1a9e) RAW/DEBT; st2@0x11bd (4,0x1987) RAW/DEBT
        DB 0c7h, 087h, 0b8h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x11c0; st5@0x11c4 (4,0x1987) RAW/DEBT

; DEBT rows:
;   0x0ef3 st2 -> (29,0x2bdf)
;   0x0efa st5 -> (29,0x2bdf)
;   0x0f04 st2 -> (29,0x270a)
;   0x0f0b st5 -> (29,0x270a)
;   0x0f15 st2 -> (29,0x0e17)
;   0x0f1c st5 -> (29,0x0e17)
;   0x0f26 st2 -> (16,0x0000)
;   0x0f2d st5 -> (16,0x1ba7)
;   0x0f37 st2 -> (29,0x0092)
;   0x0f3e st5 -> (29,0x0092)
;   0x0f48 st2 -> (29,0x262c)
;   0x0f4f st5 -> (29,0x262c)
;   0x0f59 st2 -> (29,0x2ae5)
;   0x0f60 st5 -> (29,0x2ae5)
;   0x0f6a st2 -> (39,0x0987)
;   0x0f71 st5 -> (39,0x0987)
;   0x0f7b st2 -> (39,0x099f)
;   0x0f82 st5 -> (39,0x099f)
;   0x0f8c st2 -> (39,0x09b6)
;   0x0f93 st5 -> (39,0x09b6)
;   0x0f9d st2 -> (39,0x09cd)
;   0x0fa4 st5 -> (39,0x09cd)
;   0x0fae st2 -> (39,0x0a12)
;   0x0fb5 st5 -> (39,0x0a12)
;   0x0fbf st2 -> (39,0x0a4a)
;   0x0fc6 st5 -> (39,0x0a4a)
;   0x0fd0 st2 -> (39,0x0a62)
;   0x0fd7 st5 -> (39,0x0a62)
;   0x0fe1 st2 -> (39,0x0a9c)
;   0x0fe8 st5 -> (39,0x0a9c)
;   0x0ff2 st2 -> (39,0x0ad6)
;   0x0ff9 st5 -> (39,0x0ad6)
;   0x1003 st2 -> (2,0x0000)
;   0x100a st5 -> (2,0x0000)
;   0x1014 st2 -> (24,0x13d4)
;   0x101b st5 -> (24,0x13d4)
;   0x1025 st2 -> (24,0x1428)
;   0x102c st5 -> (24,0x1428)
;   0x1036 st2 -> (23,0x0c0c)
;   0x103d st5 -> (23,0x0c0c)
;   0x1047 st2 -> (18,0x0fbb)
;   0x104e st5 -> (18,0x0fbb)
;   0x1058 st2 -> (18,0x1133)
;   0x105f st5 -> (18,0x1133)
;   0x1069 st2 -> (18,0x1248)
;   0x1070 st5 -> (18,0x1248)
;   0x107a st2 -> (18,0x1274)
;   0x1081 st5 -> (18,0x1274)
;   0x108b st2 -> (16,0x0000)
;   0x1092 st5 -> (16,0x1bbf)
;   0x109c st2 -> (2,0x005f)
;   0x10a3 st5 -> (2,0x005f)
;   0x10ad st2 -> (4,0x0717)
;   0x10b4 st5 -> (4,0x0717)
;   0x10be st2 -> (2,0x0020)
;   0x10c5 st5 -> (2,0x0020)
;   0x10cf st2 -> (31,0x1673)
;   0x10d6 st5 -> (31,0x1673)
;   0x10e0 st2 -> (31,0x169d)
;   0x10e7 st5 -> (31,0x169d)
;   0x10f1 st2 -> (4,0x0bf0)
;   0x10f8 st5 -> (4,0x0bf0)
;   0x1102 st2 -> (16,0x0000)
;   0x1109 st5 -> (16,0x1bd7)
;   0x1113 st2 -> (6,0x0000)
;   0x111a st5 -> (6,0x0000)
;   0x1124 st2 -> (12,0x0ed7)
;   0x112b st5 -> (12,0x0ed7)
;   0x1135 st2 -> (12,0x0ad2)
;   0x113c st5 -> (12,0x0ad2)
;   0x1146 st2 -> (12,0x0c7c)
;   0x114d st5 -> (12,0x0c7c)
;   0x1157 st2 -> (12,0x086e)
;   0x115e st5 -> (12,0x086e)
;   0x1168 st2 -> (12,0x068c)
;   0x116f st5 -> (12,0x068c)
;   0x1179 st2 -> (12,0x041d)
;   0x1180 st5 -> (12,0x041d)
;   0x118a st2 -> (12,0x03c8)
;   0x1191 st5 -> (12,0x03c8)
;   0x119b st2 -> (4,0x1a26)
;   0x11a2 st5 -> (4,0x1a26)
;   0x11ac st2 -> (4,0x1a9e)
;   0x11b3 st5 -> (4,0x1a9e)
;   0x11bd st2 -> (4,0x1987)
;   0x11c4 st5 -> (4,0x1987)

SEG16C  ENDS
        END
