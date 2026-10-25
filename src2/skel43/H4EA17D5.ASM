; H4EA17D5.ASM - HH16.EXE ord-16 cell [0x14ea,0x17d5) (747 B of 7386; seg 16 gid 0x1078, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 20f1e35a50c583529fd0c0f52b0568cf fixups 88 span 747 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x29, (11,*) x2, (12,*) x1, (17,*) x1, (22,*) x3, (25,*) x1, (30,*) x1, (31,*) x1, (32,*) x2, (35,*) x2, (36,*) x2, (37,*) x3, (6,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op16_* set (x2)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x354 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG16C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB2C pad was - between the SEG13C cells and the SEG17C cells; ticket 001-exe-w10a, the S43PB2C retirement - SEG16C was its only coverage; DEF ordinal 16 by first appearance); WORD SEGDEF at the 0x14ea start; mints 0 (the relay mint law: every walked fn start of this side; the EXT43 @Op16_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell STARTS at a split-law point (the oversized fn continues from 0x14ea; DB-verbatim; per-side split table - the relay law).
; DEAD-TILE SPLIT: this cell ENDS at a split-law point (the oversized fn continues in the next cell at 0x17d5; the split law: ticket 001-exe-w8, per-side fixup-window-safe bisection; cells stay DB-verbatim).

        .286

SEG16C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG16C

        DB 087h, 066h, 004h, 000h, 000h, 026h          ; 0x14ea; st2@0x14ed (11,0x134c) RAW/DEBT
        DB 0c7h, 087h, 064h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 06ah, 004h, 000h, 000h ; 0x14f0; st5@0x14f4 (11,0x134c) RAW/DEBT; st2@0x14fe (11,0x136f) RAW/DEBT
        DB 026h, 0c7h, 087h, 068h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 06eh, 004h, 000h ; 0x1500; st5@0x1505 (11,0x136f) RAW/DEBT; st2@0x150f (11,0x13d9) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 06ch, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 072h, 004h ; 0x1510; st5@0x1516 (11,0x13d9) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 070h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 076h ; 0x1520; st2@0x1520 (11,0x179c) RAW/DEBT; st5@0x1527 (11,0x179c) RAW/DEBT
        DB 004h, 000h, 000h, 026h, 0c7h, 087h, 074h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x1530; st2@0x1531 (11,0x1878) RAW/DEBT; st5@0x1538 (11,0x1878) RAW/DEBT
        DB 07ah, 004h, 000h, 000h, 026h, 0c7h, 087h, 078h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x1540; st2@0x1542 (11,0x180c) RAW/DEBT; st5@0x1549 (11,0x180c) RAW/DEBT
        DB 087h, 07eh, 004h, 000h, 000h, 026h, 0c7h, 087h, 07ch, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x1550; st2@0x1553 (11,0x18ec) RAW/DEBT; st5@0x155a (11,0x18ec) RAW/DEBT
        DB 0c7h, 087h, 082h, 004h, 000h, 000h, 026h, 0c7h, 087h, 080h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x1560; st2@0x1564 (11,0x17d7) RAW/DEBT; st5@0x156b (11,0x17d7) RAW/DEBT
        DB 026h, 0c7h, 087h, 086h, 004h, 000h, 000h, 026h, 0c7h, 087h, 084h, 004h, 0ffh, 0ffh, 0c4h, 05eh ; 0x1570; st2@0x1575 (11,0x18b5) RAW/DEBT; st5@0x157c (11,0x18b5) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 08ah, 004h, 000h, 000h, 026h, 0c7h, 087h, 088h, 004h, 0ffh, 0ffh, 0c4h ; 0x1580; st2@0x1586 (11,0x1847) RAW/DEBT; st5@0x158d (11,0x1847) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 08eh, 004h, 000h, 000h, 026h, 0c7h, 087h, 08ch, 004h, 0ffh, 0ffh ; 0x1590; st2@0x1597 (11,0x1929) RAW/DEBT; st5@0x159e (11,0x1929) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 092h, 004h, 000h, 000h, 026h, 0c7h, 087h, 090h, 004h, 0ffh ; 0x15a0; st2@0x15a8 (11,0x195c) RAW/DEBT; st5@0x15af (11,0x195c) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 096h, 004h, 000h, 000h, 026h, 0c7h, 087h, 094h, 004h ; 0x15b0; st2@0x15b9 (11,0x198a) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 09ah, 004h, 000h, 000h, 026h, 0c7h, 087h, 098h ; 0x15c0; st5@0x15c0 (11,0x198a) RAW/DEBT; st2@0x15ca (4,0x0c66) RAW/DEBT
        DB 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 09eh, 004h, 000h, 000h, 026h, 0c7h, 087h ; 0x15d0; st5@0x15d1 (4,0x0c66) RAW/DEBT; st2@0x15db (4,0x0c8a) RAW/DEBT
        DB 09ch, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0a2h, 004h, 000h, 000h, 026h, 0c7h ; 0x15e0; st5@0x15e2 (4,0x0c8a) RAW/DEBT; st2@0x15ec (4,0x0cb1) RAW/DEBT
        DB 087h, 0a0h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0a6h, 004h, 000h, 000h, 026h ; 0x15f0; st5@0x15f3 (4,0x0cb1) RAW/DEBT; st2@0x15fd (4,0x0ffa) RAW/DEBT
        DB 0c7h, 087h, 0a4h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0aah, 004h, 000h, 000h ; 0x1600; st5@0x1604 (4,0x0ffa) RAW/DEBT; st2@0x160e (4,0x102b) RAW/DEBT
        DB 026h, 0c7h, 087h, 0a8h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0aeh, 004h, 000h ; 0x1610; st5@0x1615 (4,0x102b) RAW/DEBT; st2@0x161f (4,0x1132) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 0ach, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0b2h, 004h ; 0x1620; st5@0x1626 (4,0x1132) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 0b0h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0b6h ; 0x1630; st2@0x1630 (4,0x134a) RAW/DEBT; st5@0x1637 (4,0x134a) RAW/DEBT
        DB 004h, 000h, 000h, 026h, 0c7h, 087h, 0b4h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x1640; st2@0x1641 (4,0x1378) RAW/DEBT; st5@0x1648 (4,0x1378) RAW/DEBT
        DB 0bah, 004h, 000h, 000h, 026h, 0c7h, 087h, 0b8h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x1650; st2@0x1652 (31,0x5d4c) RAW/DEBT; st5@0x1659 (31,0x5d4c) RAW/DEBT
        DB 087h, 0beh, 004h, 000h, 000h, 026h, 0c7h, 087h, 0bch, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x1660; st2@0x1663 (4,0x14d8) RAW/DEBT; st5@0x166a (4,0x14d8) RAW/DEBT
        DB 0c7h, 087h, 0c2h, 004h, 000h, 000h, 026h, 0c7h, 087h, 0c0h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x1670; st2@0x1674 (4,0x152b) RAW/DEBT; st5@0x167b (4,0x152b) RAW/DEBT
        DB 026h, 0c7h, 087h, 0c6h, 004h, 000h, 000h, 026h, 0c7h, 087h, 0c4h, 004h, 0ffh, 0ffh, 0c4h, 05eh ; 0x1680; st2@0x1685 (4,0x15f9) RAW/DEBT; st5@0x168c (4,0x15f9) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 0cah, 004h, 000h, 000h, 026h, 0c7h, 087h, 0c8h, 004h, 0ffh, 0ffh, 0c4h ; 0x1690; st2@0x1696 (33,0x092d) RAW/DEBT; st5@0x169d (33,0x092d) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 0ceh, 004h, 000h, 000h, 026h, 0c7h, 087h, 0cch, 004h, 0ffh, 0ffh ; 0x16a0; st2@0x16a7 (33,0x0b11) RAW/DEBT; st5@0x16ae (33,0x0b11) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0d2h, 004h, 000h, 000h, 026h, 0c7h, 087h, 0d0h, 004h, 0ffh ; 0x16b0; st2@0x16b8 (4,0x0cd6) RAW/DEBT; st5@0x16bf (4,0x0cd6) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0d6h, 004h, 000h, 000h, 026h, 0c7h, 087h, 0d4h, 004h ; 0x16c0; st2@0x16c9 (4,0x0cf9) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0dah, 004h, 000h, 000h, 026h, 0c7h, 087h, 0d8h ; 0x16d0; st5@0x16d0 (4,0x0cf9) RAW/DEBT; st2@0x16da (4,0x0da4) RAW/DEBT
        DB 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0deh, 004h, 000h, 000h, 026h, 0c7h, 087h ; 0x16e0; st5@0x16e1 (4,0x0da4) RAW/DEBT; st2@0x16eb (4,0x0e16) RAW/DEBT
        DB 0dch, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0e2h, 004h, 000h, 000h, 026h, 0c7h ; 0x16f0; st5@0x16f2 (4,0x0e16) RAW/DEBT; st2@0x16fc (33,0x0463) RAW/DEBT
        DB 087h, 0e0h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0e6h, 004h, 0ffh, 0ffh, 026h ; 0x1700; st5@0x1703 (33,0x0463) RAW/DEBT; st2@0x170d (16,0x0000) RAW/DEBT
        DB 0c7h, 087h, 0e4h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0eah, 004h, 0ffh, 0ffh ; 0x1710; st5@0x1714 (16,0x0223) RAW/DEBT; st2@0x171e (16,0x0000) RAW/DEBT
        DB 026h, 0c7h, 087h, 0e8h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0eeh, 004h, 0ffh ; 0x1720; e8 -> 0x162a intra-cell; st5@0x1725 (16,0x0266) RAW/DEBT; st2@0x172f (16,0x0000) RAW/DEBT
        DB 0ffh, 026h, 0c7h, 087h, 0ech, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0f2h, 004h ; 0x1730; st5@0x1736 (16,0x01ca) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 0f0h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0f6h ; 0x1740; st2@0x1740 (17,0x09b9) RAW/DEBT; st5@0x1747 (17,0x09b9) RAW/DEBT
        DB 004h, 000h, 000h, 026h, 0c7h, 087h, 0f4h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x1750; st2@0x1751 (33,0x044e) RAW/DEBT; st5@0x1758 (33,0x044e) RAW/DEBT
        DB 0fah, 004h, 000h, 000h, 026h, 0c7h, 087h, 0f8h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x1760; st2@0x1762 (36,0x00d6) RAW/DEBT; st5@0x1769 (36,0x00d6) RAW/DEBT
        DB 087h, 0feh, 004h, 000h, 000h, 026h, 0c7h, 087h, 0fch, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x1770; st2@0x1773 (36,0x0158) RAW/DEBT; st5@0x177a (36,0x0158) RAW/DEBT
        DB 0c7h, 087h, 002h, 005h, 000h, 000h, 026h, 0c7h, 087h, 000h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x1780; st2@0x1784 (36,0x01ad) RAW/DEBT; st5@0x178b (36,0x01ad) RAW/DEBT
        DB 026h, 0c7h, 087h, 006h, 005h, 000h, 000h, 026h, 0c7h, 087h, 004h, 005h, 0ffh, 0ffh, 0c4h, 05eh ; 0x1790; st2@0x1795 (36,0x01fd) RAW/DEBT; st5@0x179c (36,0x01fd) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 00ah, 005h, 000h, 000h, 026h, 0c7h, 087h, 008h, 005h, 0ffh, 0ffh, 0c4h ; 0x17a0; st2@0x17a6 (36,0x0256) RAW/DEBT; st5@0x17ad (36,0x0256) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 00eh, 005h, 000h, 000h, 026h, 0c7h, 087h, 00ch, 005h, 0ffh, 0ffh ; 0x17b0; st2@0x17b7 (36,0x027d) RAW/DEBT; st5@0x17be (36,0x027d) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 012h, 005h, 000h, 000h, 026h, 0c7h, 087h, 010h, 005h, 0ffh ; 0x17c0; st2@0x17c8 (36,0x0312) RAW/DEBT; st5@0x17cf (36,0x0312) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h                ; 0x17d0

; DEBT rows:
;   0x14ed st2 -> (11,0x134c)
;   0x14f4 st5 -> (11,0x134c)
;   0x14fe st2 -> (11,0x136f)
;   0x1505 st5 -> (11,0x136f)
;   0x150f st2 -> (11,0x13d9)
;   0x1516 st5 -> (11,0x13d9)
;   0x1520 st2 -> (11,0x179c)
;   0x1527 st5 -> (11,0x179c)
;   0x1531 st2 -> (11,0x1878)
;   0x1538 st5 -> (11,0x1878)
;   0x1542 st2 -> (11,0x180c)
;   0x1549 st5 -> (11,0x180c)
;   0x1553 st2 -> (11,0x18ec)
;   0x155a st5 -> (11,0x18ec)
;   0x1564 st2 -> (11,0x17d7)
;   0x156b st5 -> (11,0x17d7)
;   0x1575 st2 -> (11,0x18b5)
;   0x157c st5 -> (11,0x18b5)
;   0x1586 st2 -> (11,0x1847)
;   0x158d st5 -> (11,0x1847)
;   0x1597 st2 -> (11,0x1929)
;   0x159e st5 -> (11,0x1929)
;   0x15a8 st2 -> (11,0x195c)
;   0x15af st5 -> (11,0x195c)
;   0x15b9 st2 -> (11,0x198a)
;   0x15c0 st5 -> (11,0x198a)
;   0x15ca st2 -> (4,0x0c66)
;   0x15d1 st5 -> (4,0x0c66)
;   0x15db st2 -> (4,0x0c8a)
;   0x15e2 st5 -> (4,0x0c8a)
;   0x15ec st2 -> (4,0x0cb1)
;   0x15f3 st5 -> (4,0x0cb1)
;   0x15fd st2 -> (4,0x0ffa)
;   0x1604 st5 -> (4,0x0ffa)
;   0x160e st2 -> (4,0x102b)
;   0x1615 st5 -> (4,0x102b)
;   0x161f st2 -> (4,0x1132)
;   0x1626 st5 -> (4,0x1132)
;   0x1630 st2 -> (4,0x134a)
;   0x1637 st5 -> (4,0x134a)
;   0x1641 st2 -> (4,0x1378)
;   0x1648 st5 -> (4,0x1378)
;   0x1652 st2 -> (31,0x5d4c)
;   0x1659 st5 -> (31,0x5d4c)
;   0x1663 st2 -> (4,0x14d8)
;   0x166a st5 -> (4,0x14d8)
;   0x1674 st2 -> (4,0x152b)
;   0x167b st5 -> (4,0x152b)
;   0x1685 st2 -> (4,0x15f9)
;   0x168c st5 -> (4,0x15f9)
;   0x1696 st2 -> (33,0x092d)
;   0x169d st5 -> (33,0x092d)
;   0x16a7 st2 -> (33,0x0b11)
;   0x16ae st5 -> (33,0x0b11)
;   0x16b8 st2 -> (4,0x0cd6)
;   0x16bf st5 -> (4,0x0cd6)
;   0x16c9 st2 -> (4,0x0cf9)
;   0x16d0 st5 -> (4,0x0cf9)
;   0x16da st2 -> (4,0x0da4)
;   0x16e1 st5 -> (4,0x0da4)
;   0x16eb st2 -> (4,0x0e16)
;   0x16f2 st5 -> (4,0x0e16)
;   0x16fc st2 -> (33,0x0463)
;   0x1703 st5 -> (33,0x0463)
;   0x170d st2 -> (16,0x0000)
;   0x1714 st5 -> (16,0x0223)
;   0x171e st2 -> (16,0x0000)
;   0x1725 st5 -> (16,0x0266)
;   0x172f st2 -> (16,0x0000)
;   0x1736 st5 -> (16,0x01ca)
;   0x1740 st2 -> (17,0x09b9)
;   0x1747 st5 -> (17,0x09b9)
;   0x1751 st2 -> (33,0x044e)
;   0x1758 st5 -> (33,0x044e)
;   0x1762 st2 -> (36,0x00d6)
;   0x1769 st5 -> (36,0x00d6)
;   0x1773 st2 -> (36,0x0158)
;   0x177a st5 -> (36,0x0158)
;   0x1784 st2 -> (36,0x01ad)
;   0x178b st5 -> (36,0x01ad)
;   0x1795 st2 -> (36,0x01fd)
;   0x179c st5 -> (36,0x01fd)
;   0x17a6 st2 -> (36,0x0256)
;   0x17ad st5 -> (36,0x0256)
;   0x17b7 st2 -> (36,0x027d)
;   0x17be st5 -> (36,0x027d)
;   0x17c8 st2 -> (36,0x0312)
;   0x17cf st5 -> (36,0x0312)

SEG16C  ENDS
        END
