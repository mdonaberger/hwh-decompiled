; U1CC14AC.ASM - UNLOCK.EXE ord-16 cell [0x11cc,0x14ac) (736 B of 7301; seg 16 gid 0x1078, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 f8bb3eb381be4520865afeea421dcaee fixups 87 span 736 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x29, (11,*) x2, (12,*) x1, (17,*) x1, (22,*) x3, (25,*) x1, (30,*) x1, (31,*) x1, (32,*) x2, (35,*) x2, (36,*) x2, (37,*) x3, (6,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op16_* set (x2)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x349 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG16C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB2C pad was - between the SEG13C cells and the SEG17C cells; ticket 001-exe-w10a, the S43PB2C retirement - SEG16C was its only coverage; DEF ordinal 16 by first appearance); BYTE SEGDEF at the 0x11cc start (143 growth-retire: the FX16-S1 boundary shift starts this chain slot at odd 0x11cd after UEEC11CC's 735 B; WORD aligned made TLINK zero-pad +1 at 0x11cd - readout 143); mints 0 (the relay mint law: every walked fn start of this side; the EXT43 @Op16_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell STARTS at a split-law point (the oversized fn continues from 0x11cc; DB-verbatim; per-side split table - the relay law).
; DEAD-TILE SPLIT: this cell ENDS at a split-law point (the oversized fn continues in the next cell at 0x14ac; the split law: ticket 001-exe-w8, per-side fixup-window-safe bisection; cells stay DB-verbatim).

        .286

SEG16C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG16C

        DB 0beh, 003h, 000h, 000h                      ; 0x11cc; st2@0x11ce (22,0x02f2) RAW/DEBT
        DB 026h, 0c7h, 087h, 0bch, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0c2h, 003h, 000h ; 0x11d0; st5@0x11d5 (22,0x02f2) RAW/DEBT; st2@0x11df (22,0x037b) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 0c0h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0c6h, 003h ; 0x11e0; st5@0x11e6 (22,0x037b) RAW/DEBT
        DB 0ffh, 0ffh, 026h, 0c7h, 087h, 0c4h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0cah ; 0x11f0; st2@0x11f0 (16,0x0000) RAW/DEBT; st5@0x11f7 (16,0x1b49) RAW/DEBT
        DB 003h, 0ffh, 0ffh, 026h, 0c7h, 087h, 0c8h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x1200; st2@0x1201 (16,0x0000) RAW/DEBT; st5@0x1208 (16,0x1b63) RAW/DEBT
        DB 0ceh, 003h, 000h, 000h, 026h, 0c7h, 087h, 0cch, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x1210; st2@0x1212 (23,0x0110) RAW/DEBT; st5@0x1219 (23,0x0110) RAW/DEBT
        DB 087h, 0d2h, 003h, 000h, 000h, 026h, 0c7h, 087h, 0d0h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x1220; st2@0x1223 (23,0x0137) RAW/DEBT; st5@0x122a (23,0x0137) RAW/DEBT
        DB 0c7h, 087h, 0d6h, 003h, 0ffh, 0ffh, 026h, 0c7h, 087h, 0d4h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x1230; st2@0x1234 (16,0x0000) RAW/DEBT; st5@0x123b (16,0x00f0) RAW/DEBT
        DB 026h, 0c7h, 087h, 0dah, 003h, 0ffh, 0ffh, 026h, 0c7h, 087h, 0d8h, 003h, 0ffh, 0ffh, 0c4h, 05eh ; 0x1240; st2@0x1245 (16,0x0000) RAW/DEBT; st5@0x124c (16,0x013d) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 0deh, 003h, 000h, 000h, 026h, 0c7h, 087h, 0dch, 003h, 0ffh, 0ffh, 0c4h ; 0x1250; st2@0x1256 (31,0x052a) RAW/DEBT; st5@0x125d (31,0x052a) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 0e2h, 003h, 000h, 000h, 026h, 0c7h, 087h, 0e0h, 003h, 0ffh, 0ffh ; 0x1260; st2@0x1267 (34,0x1fa4) RAW/DEBT; st5@0x126e (34,0x1fa4) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0e6h, 003h, 000h, 000h, 026h, 0c7h, 087h, 0e4h, 003h, 0ffh ; 0x1270; st2@0x1278 (34,0x2124) RAW/DEBT; st5@0x127f (34,0x2124) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0eah, 003h, 000h, 000h, 026h, 0c7h, 087h, 0e8h, 003h ; 0x1280; st2@0x1289 (34,0x21ac) RAW/DEBT; e8 -> 0x1194 cross-cell
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0eeh, 003h, 000h, 000h, 026h, 0c7h, 087h, 0ech ; 0x1290; st5@0x1290 (34,0x21ac) RAW/DEBT; st2@0x129a (34,0x2228) RAW/DEBT
        DB 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0f2h, 003h, 000h, 000h, 026h, 0c7h, 087h ; 0x12a0; st5@0x12a1 (34,0x2228) RAW/DEBT; st2@0x12ab (34,0x22bf) RAW/DEBT
        DB 0f0h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0f6h, 003h, 000h, 000h, 026h, 0c7h ; 0x12b0; st5@0x12b2 (34,0x22bf) RAW/DEBT; st2@0x12bc (34,0x22fd) RAW/DEBT
        DB 087h, 0f4h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0fah, 003h, 000h, 000h, 026h ; 0x12c0; st5@0x12c3 (34,0x22fd) RAW/DEBT; st2@0x12cd (34,0x246e) RAW/DEBT
        DB 0c7h, 087h, 0f8h, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0feh, 003h, 000h, 000h ; 0x12d0; st5@0x12d4 (34,0x246e) RAW/DEBT; st2@0x12de (34,0x25af) RAW/DEBT
        DB 026h, 0c7h, 087h, 0fch, 003h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 002h, 004h, 000h ; 0x12e0; st5@0x12e5 (34,0x25af) RAW/DEBT; st2@0x12ef (34,0x26cf) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 000h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 006h, 004h ; 0x12f0; st5@0x12f6 (34,0x26cf) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 004h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 00ah ; 0x1300; st2@0x1300 (34,0x2938) RAW/DEBT; st5@0x1307 (34,0x2938) RAW/DEBT
        DB 004h, 000h, 000h, 026h, 0c7h, 087h, 008h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x1310; st2@0x1311 (34,0x297b) RAW/DEBT; st5@0x1318 (34,0x297b) RAW/DEBT
        DB 00eh, 004h, 000h, 000h, 026h, 0c7h, 087h, 00ch, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x1320; st2@0x1322 (34,0x29bd) RAW/DEBT; st5@0x1329 (34,0x29bd) RAW/DEBT
        DB 087h, 012h, 004h, 000h, 000h, 026h, 0c7h, 087h, 010h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x1330; st2@0x1333 (34,0x29d5) RAW/DEBT; st5@0x133a (34,0x29d5) RAW/DEBT
        DB 0c7h, 087h, 016h, 004h, 000h, 000h, 026h, 0c7h, 087h, 014h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x1340; st2@0x1344 (34,0x29ea) RAW/DEBT; st5@0x134b (34,0x29ea) RAW/DEBT
        DB 026h, 0c7h, 087h, 01ah, 004h, 000h, 000h, 026h, 0c7h, 087h, 018h, 004h, 0ffh, 0ffh, 0c4h, 05eh ; 0x1350; st2@0x1355 (34,0x2b20) RAW/DEBT; st5@0x135c (34,0x2b20) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 01eh, 004h, 000h, 000h, 026h, 0c7h, 087h, 01ch, 004h, 0ffh, 0ffh, 0c4h ; 0x1360; st2@0x1366 (34,0x2bee) RAW/DEBT; st5@0x136d (34,0x2bee) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 022h, 004h, 000h, 000h, 026h, 0c7h, 087h, 020h, 004h, 0ffh, 0ffh ; 0x1370; st2@0x1377 (34,0x2c4f) RAW/DEBT; st5@0x137e (34,0x2c4f) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 026h, 004h, 000h, 000h, 026h, 0c7h, 087h, 024h, 004h, 0ffh ; 0x1380; st2@0x1388 (34,0x2d19) RAW/DEBT; st5@0x138f (34,0x2d19) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 02ah, 004h, 000h, 000h, 026h, 0c7h, 087h, 028h, 004h ; 0x1390; st2@0x1399 (34,0x2dcd) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 02eh, 004h, 000h, 000h, 026h, 0c7h, 087h, 02ch ; 0x13a0; st5@0x13a0 (34,0x2dcd) RAW/DEBT; st2@0x13aa (25,0x0929) RAW/DEBT
        DB 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 032h, 004h, 000h, 000h, 026h, 0c7h, 087h ; 0x13b0; st5@0x13b1 (25,0x0929) RAW/DEBT; st2@0x13bb (25,0x09c3) RAW/DEBT
        DB 030h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 036h, 004h, 000h, 000h, 026h, 0c7h ; 0x13c0; st5@0x13c2 (25,0x09c3) RAW/DEBT; st2@0x13cc (25,0x09fd) RAW/DEBT
        DB 087h, 034h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 03ah, 004h, 000h, 000h, 026h ; 0x13d0; st5@0x13d3 (25,0x09fd) RAW/DEBT; st2@0x13dd (25,0x0a3a) RAW/DEBT
        DB 0c7h, 087h, 038h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 03eh, 004h, 000h, 000h ; 0x13e0; st5@0x13e4 (25,0x0a3a) RAW/DEBT; st2@0x13ee (25,0x0a6e) RAW/DEBT
        DB 026h, 0c7h, 087h, 03ch, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 042h, 004h, 000h ; 0x13f0; st5@0x13f5 (25,0x0a6e) RAW/DEBT; st2@0x13ff (25,0x0aa5) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 040h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 046h, 004h ; 0x1400; st5@0x1406 (25,0x0aa5) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 044h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 04ah ; 0x1410; st2@0x1410 (25,0x0acf) RAW/DEBT; st5@0x1417 (25,0x0acf) RAW/DEBT
        DB 004h, 000h, 000h, 026h, 0c7h, 087h, 048h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x1420; st2@0x1421 (25,0x0afc) RAW/DEBT; st5@0x1428 (25,0x0afc) RAW/DEBT
        DB 04eh, 004h, 000h, 000h, 026h, 0c7h, 087h, 04ch, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x1430; st2@0x1432 (25,0x0b3a) RAW/DEBT; st5@0x1439 (25,0x0b3a) RAW/DEBT
        DB 087h, 052h, 004h, 000h, 000h, 026h, 0c7h, 087h, 050h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x1440; st2@0x1443 (25,0x0b6b) RAW/DEBT; st5@0x144a (25,0x0b6b) RAW/DEBT
        DB 0c7h, 087h, 056h, 004h, 000h, 000h, 026h, 0c7h, 087h, 054h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x1450; st2@0x1454 (25,0x0b96) RAW/DEBT; st5@0x145b (25,0x0b96) RAW/DEBT
        DB 026h, 0c7h, 087h, 05ah, 004h, 000h, 000h, 026h, 0c7h, 087h, 058h, 004h, 0ffh, 0ffh, 0c4h, 05eh ; 0x1460; st2@0x1465 (25,0x0c59) RAW/DEBT; st5@0x146c (25,0x0c59) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 05eh, 004h, 000h, 000h, 026h, 0c7h, 087h, 05ch, 004h, 0ffh, 0ffh, 0c4h ; 0x1470; st2@0x1476 (11,0x129e) RAW/DEBT; st5@0x147d (11,0x129e) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 062h, 004h, 000h, 000h, 026h, 0c7h, 087h, 060h, 004h, 0ffh, 0ffh ; 0x1480; st2@0x1487 (11,0x1335) RAW/DEBT; st5@0x148e (11,0x1335) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 066h, 004h, 000h, 000h, 026h, 0c7h, 087h, 064h, 004h, 0ffh ; 0x1490; st2@0x1498 (11,0x134c) RAW/DEBT; st5@0x149f (11,0x134c) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 06ah, 004h, 000h, 000h, 026h ; 0x14a0; st2@0x14a9 (11,0x136f) RAW/DEBT

; DEBT rows:
;   0x11ce st2 -> (22,0x02f2)
;   0x11d5 st5 -> (22,0x02f2)
;   0x11df st2 -> (22,0x037b)
;   0x11e6 st5 -> (22,0x037b)
;   0x11f0 st2 -> (16,0x0000)
;   0x11f7 st5 -> (16,0x1b49)
;   0x1201 st2 -> (16,0x0000)
;   0x1208 st5 -> (16,0x1b63)
;   0x1212 st2 -> (23,0x0110)
;   0x1219 st5 -> (23,0x0110)
;   0x1223 st2 -> (23,0x0137)
;   0x122a st5 -> (23,0x0137)
;   0x1234 st2 -> (16,0x0000)
;   0x123b st5 -> (16,0x00f0)
;   0x1245 st2 -> (16,0x0000)
;   0x124c st5 -> (16,0x013d)
;   0x1256 st2 -> (31,0x052a)
;   0x125d st5 -> (31,0x052a)
;   0x1267 st2 -> (34,0x1fa4)
;   0x126e st5 -> (34,0x1fa4)
;   0x1278 st2 -> (34,0x2124)
;   0x127f st5 -> (34,0x2124)
;   0x1289 st2 -> (34,0x21ac)
;   0x1290 st5 -> (34,0x21ac)
;   0x129a st2 -> (34,0x2228)
;   0x12a1 st5 -> (34,0x2228)
;   0x12ab st2 -> (34,0x22bf)
;   0x12b2 st5 -> (34,0x22bf)
;   0x12bc st2 -> (34,0x22fd)
;   0x12c3 st5 -> (34,0x22fd)
;   0x12cd st2 -> (34,0x246e)
;   0x12d4 st5 -> (34,0x246e)
;   0x12de st2 -> (34,0x25af)
;   0x12e5 st5 -> (34,0x25af)
;   0x12ef st2 -> (34,0x26cf)
;   0x12f6 st5 -> (34,0x26cf)
;   0x1300 st2 -> (34,0x2938)
;   0x1307 st5 -> (34,0x2938)
;   0x1311 st2 -> (34,0x297b)
;   0x1318 st5 -> (34,0x297b)
;   0x1322 st2 -> (34,0x29bd)
;   0x1329 st5 -> (34,0x29bd)
;   0x1333 st2 -> (34,0x29d5)
;   0x133a st5 -> (34,0x29d5)
;   0x1344 st2 -> (34,0x29ea)
;   0x134b st5 -> (34,0x29ea)
;   0x1355 st2 -> (34,0x2b20)
;   0x135c st5 -> (34,0x2b20)
;   0x1366 st2 -> (34,0x2bee)
;   0x136d st5 -> (34,0x2bee)
;   0x1377 st2 -> (34,0x2c4f)
;   0x137e st5 -> (34,0x2c4f)
;   0x1388 st2 -> (34,0x2d19)
;   0x138f st5 -> (34,0x2d19)
;   0x1399 st2 -> (34,0x2dcd)
;   0x13a0 st5 -> (34,0x2dcd)
;   0x13aa st2 -> (25,0x0929)
;   0x13b1 st5 -> (25,0x0929)
;   0x13bb st2 -> (25,0x09c3)
;   0x13c2 st5 -> (25,0x09c3)
;   0x13cc st2 -> (25,0x09fd)
;   0x13d3 st5 -> (25,0x09fd)
;   0x13dd st2 -> (25,0x0a3a)
;   0x13e4 st5 -> (25,0x0a3a)
;   0x13ee st2 -> (25,0x0a6e)
;   0x13f5 st5 -> (25,0x0a6e)
;   0x13ff st2 -> (25,0x0aa5)
;   0x1406 st5 -> (25,0x0aa5)
;   0x1410 st2 -> (25,0x0acf)
;   0x1417 st5 -> (25,0x0acf)
;   0x1421 st2 -> (25,0x0afc)
;   0x1428 st5 -> (25,0x0afc)
;   0x1432 st2 -> (25,0x0b3a)
;   0x1439 st5 -> (25,0x0b3a)
;   0x1443 st2 -> (25,0x0b6b)
;   0x144a st5 -> (25,0x0b6b)
;   0x1454 st2 -> (25,0x0b96)
;   0x145b st5 -> (25,0x0b96)
;   0x1465 st2 -> (25,0x0c59)
;   0x146c st5 -> (25,0x0c59)
;   0x1476 st2 -> (11,0x129e)
;   0x147d st5 -> (11,0x129e)
;   0x1487 st2 -> (11,0x1335)
;   0x148e st5 -> (11,0x1335)
;   0x1498 st2 -> (11,0x134c)
;   0x149f st5 -> (11,0x134c)
;   0x14a9 st2 -> (11,0x136f)

SEG16C  ENDS
        END
