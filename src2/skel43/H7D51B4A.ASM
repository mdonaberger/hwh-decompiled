; H7D51B4A.ASM - HH16.EXE ord-16 cell [0x17d5,0x1b4a) (885 B of 7386; seg 16 gid 0x1078, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 dd634407f1ab47ba41627546f3bc46b4 fixups 95 span 885 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x29, (11,*) x2, (12,*) x1, (17,*) x1, (22,*) x3, (25,*) x1, (30,*) x1, (31,*) x1, (32,*) x2, (35,*) x2, (36,*) x2, (37,*) x3, (6,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op16_* set (x2)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x354 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG16C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB2C pad was - between the SEG13C cells and the SEG17C cells; ticket 001-exe-w10a, the S43PB2C retirement - SEG16C was its only coverage; DEF ordinal 16 by first appearance); BYTE SEGDEF at the 0x17d5 start; mints 3 (the relay mint law: every walked fn start of this side; the EXT43 @Op16_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell STARTS at a split-law point (the oversized fn continues from 0x17d5; DB-verbatim; per-side split table - the relay law).

        .286

        EXTRN   @Op12_00aa$qnv:FAR
        EXTRN   @Op17_0f71$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op35_1607$qnv:FAR
        EXTRN   @Op35_1784$qnv:FAR

        PUBLIC  @Op16_1ac1$qnv
        PUBLIC  @Op16_1adc$qnv
        PUBLIC  @Op16_1b20$qnv

SEG16C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG16C

        DB 0c7h, 087h, 016h, 005h, 000h, 000h, 026h, 0c7h, 087h, 014h, 005h ; 0x17d5; st2@0x17d9 (36,0x03a2) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 01ah, 005h, 000h, 000h, 026h, 0c7h, 087h, 018h ; 0x17e0; st5@0x17e0 (36,0x03a2) RAW/DEBT; st2@0x17ea (36,0x03f2) RAW/DEBT
        DB 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 01eh, 005h, 000h, 000h, 026h, 0c7h, 087h ; 0x17f0; st5@0x17f1 (36,0x03f2) RAW/DEBT; st2@0x17fb (36,0x0457) RAW/DEBT
        DB 01ch, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 022h, 005h, 000h, 000h, 026h, 0c7h ; 0x1800; st5@0x1802 (36,0x0457) RAW/DEBT; st2@0x180c (36,0x009e) RAW/DEBT
        DB 087h, 020h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 026h, 005h, 000h, 000h, 026h ; 0x1810; st5@0x1813 (36,0x009e) RAW/DEBT; st2@0x181d (36,0x0bdd) RAW/DEBT
        DB 0c7h, 087h, 024h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 02ah, 005h, 000h, 000h ; 0x1820; st5@0x1824 (36,0x0bdd) RAW/DEBT; st2@0x182e (36,0x0c07) RAW/DEBT
        DB 026h, 0c7h, 087h, 028h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 02eh, 005h, 000h ; 0x1830; st5@0x1835 (36,0x0c07) RAW/DEBT; st2@0x183f (36,0x0809) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 02ch, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 032h, 005h ; 0x1840; st5@0x1846 (36,0x0809) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 030h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 036h ; 0x1850; st2@0x1850 (36,0x0985) RAW/DEBT; st5@0x1857 (36,0x0985) RAW/DEBT
        DB 005h, 000h, 000h, 026h, 0c7h, 087h, 034h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x1860; st2@0x1861 (36,0x0836) RAW/DEBT; st5@0x1868 (36,0x0836) RAW/DEBT
        DB 03ah, 005h, 000h, 000h, 026h, 0c7h, 087h, 038h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x1870; st2@0x1872 (36,0x09b8) RAW/DEBT; st5@0x1879 (36,0x09b8) RAW/DEBT
        DB 087h, 03eh, 005h, 000h, 000h, 026h, 0c7h, 087h, 03ch, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x1880; st2@0x1883 (21,0x1417) RAW/DEBT; st5@0x188a (21,0x1417) RAW/DEBT
        DB 0c7h, 087h, 042h, 005h, 000h, 000h, 026h, 0c7h, 087h, 040h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x1890; st2@0x1894 (21,0x143b) RAW/DEBT; st5@0x189b (21,0x143b) RAW/DEBT
        DB 026h, 0c7h, 087h, 046h, 005h, 000h, 000h, 026h, 0c7h, 087h, 044h, 005h, 0ffh, 0ffh, 0c4h, 05eh ; 0x18a0; st2@0x18a5 (21,0x145f) RAW/DEBT; st5@0x18ac (21,0x145f) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 04ah, 005h, 000h, 000h, 026h, 0c7h, 087h, 048h, 005h, 0ffh, 0ffh, 0c4h ; 0x18b0; st2@0x18b6 (21,0x13d8) RAW/DEBT; st5@0x18bd (21,0x13d8) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 04eh, 005h, 000h, 000h, 026h, 0c7h, 087h, 04ch, 005h, 0ffh, 0ffh ; 0x18c0; st2@0x18c7 (21,0x1483) RAW/DEBT; st5@0x18ce (21,0x1483) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 052h, 005h, 000h, 000h, 026h, 0c7h, 087h, 050h, 005h, 0ffh ; 0x18d0; st2@0x18d8 (21,0x149a) RAW/DEBT; st5@0x18df (21,0x149a) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 056h, 005h, 000h, 000h, 026h, 0c7h, 087h, 054h, 005h ; 0x18e0; st2@0x18e9 (21,0x14b1) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 05ah, 005h, 000h, 000h, 026h, 0c7h, 087h, 058h ; 0x18f0; st5@0x18f0 (21,0x14b1) RAW/DEBT; st2@0x18fa (11,0x1ac5) RAW/DEBT
        DB 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 05eh, 005h, 000h, 000h, 026h, 0c7h, 087h ; 0x1900; st5@0x1901 (11,0x1ac5) RAW/DEBT; st2@0x190b (22,0x112c) RAW/DEBT
        DB 05ch, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 062h, 005h, 000h, 000h, 026h, 0c7h ; 0x1910; st5@0x1912 (22,0x112c) RAW/DEBT; st2@0x191c (25,0x0e35) RAW/DEBT
        DB 087h, 060h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 066h, 005h, 000h, 000h, 026h ; 0x1920; st5@0x1923 (25,0x0e35) RAW/DEBT; st2@0x192d (25,0x0ede) RAW/DEBT
        DB 0c7h, 087h, 064h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 06ah, 005h, 000h, 000h ; 0x1930; st5@0x1934 (25,0x0ede) RAW/DEBT; st2@0x193e (26,0x00ce) RAW/DEBT
        DB 026h, 0c7h, 087h, 068h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 06eh, 005h, 000h ; 0x1940; st5@0x1945 (26,0x00ce) RAW/DEBT; st2@0x194f (33,0x07b9) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 06ch, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 072h, 005h ; 0x1950; st5@0x1956 (33,0x07b9) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 070h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 076h ; 0x1960; st2@0x1960 (33,0x07d7) RAW/DEBT; st5@0x1967 (33,0x07d7) RAW/DEBT
        DB 005h, 000h, 000h, 026h, 0c7h, 087h, 074h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x1970; st2@0x1971 (33,0x079b) RAW/DEBT; st5@0x1978 (33,0x079b) RAW/DEBT
        DB 07ah, 005h, 000h, 000h, 026h, 0c7h, 087h, 078h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x1980; st2@0x1982 (33,0x07f5) RAW/DEBT; st5@0x1989 (33,0x07f5) RAW/DEBT
        DB 087h, 07eh, 005h, 000h, 000h, 026h, 0c7h, 087h, 07ch, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x1990; st2@0x1993 (33,0x0813) RAW/DEBT; st5@0x199a (33,0x0813) RAW/DEBT
        DB 0c7h, 087h, 082h, 005h, 000h, 000h, 026h, 0c7h, 087h, 080h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x19a0; st2@0x19a4 (35,0x18e5) RAW/DEBT; st5@0x19ab (35,0x18e5) RAW/DEBT
        DB 026h, 0c7h, 087h, 086h, 005h, 000h, 000h, 026h, 0c7h, 087h, 084h, 005h, 0ffh, 0ffh, 0c4h, 05eh ; 0x19b0; st2@0x19b5 (35,0x1800) RAW/DEBT; st5@0x19bc (35,0x1800) RAW/DEBT
        DB 006h, 026h, 0c7h, 087h, 08ah, 005h, 000h, 000h, 026h, 0c7h, 087h, 088h, 005h, 0ffh, 0ffh, 0c4h ; 0x19c0; st2@0x19c6 (35,0x17cb) RAW/DEBT; st5@0x19cd (35,0x17cb) RAW/DEBT
        DB 05eh, 006h, 026h, 0c7h, 087h, 08eh, 005h, 000h, 000h, 026h, 0c7h, 087h, 08ch, 005h, 0ffh, 0ffh ; 0x19d0; st2@0x19d7 (35,0x1784) RAW/DEBT; st5@0x19de (35,0x1784) RAW/DEBT
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 092h, 005h, 000h, 000h, 026h, 0c7h, 087h, 090h, 005h, 0ffh ; 0x19e0; st2@0x19e8 (37,0x147c) RAW/DEBT; st5@0x19ef (37,0x147c) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 096h, 005h, 000h, 000h, 026h, 0c7h, 087h, 094h, 005h ; 0x19f0; st2@0x19f9 (10,0x1e29) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 09ah, 005h, 000h, 000h, 026h, 0c7h, 087h, 098h ; 0x1a00; st5@0x1a00 (10,0x1e29) RAW/DEBT; st2@0x1a0a (33,0x0e31) RAW/DEBT
        DB 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 09eh, 005h, 000h, 000h, 026h, 0c7h, 087h ; 0x1a10; st5@0x1a11 (33,0x0e31) RAW/DEBT; st2@0x1a1b (4,0x178f) RAW/DEBT
        DB 09ch, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0a2h, 005h, 000h, 000h, 026h, 0c7h ; 0x1a20; st5@0x1a22 (4,0x178f) RAW/DEBT; st2@0x1a2c (4,0x17b6) RAW/DEBT
        DB 087h, 0a0h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0a6h, 005h, 000h, 000h, 026h ; 0x1a30; st5@0x1a33 (4,0x17b6) RAW/DEBT; st2@0x1a3d (4,0x17dd) RAW/DEBT
        DB 0c7h, 087h, 0a4h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0aah, 005h, 000h, 000h ; 0x1a40; st5@0x1a44 (4,0x17dd) RAW/DEBT; st2@0x1a4e (4,0x1800) RAW/DEBT
        DB 026h, 0c7h, 087h, 0a8h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0aeh, 005h, 000h ; 0x1a50; st5@0x1a55 (4,0x1800) RAW/DEBT; st2@0x1a5f (4,0x1821) RAW/DEBT
        DB 000h, 026h, 0c7h, 087h, 0ach, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0b2h, 005h ; 0x1a60; st5@0x1a66 (4,0x1821) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 087h, 0b0h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0b6h ; 0x1a70; st2@0x1a70 (4,0x1842) RAW/DEBT; st5@0x1a77 (4,0x1842) RAW/DEBT
        DB 005h, 000h, 000h, 026h, 0c7h, 087h, 0b4h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 087h ; 0x1a80; st2@0x1a81 (4,0x1865) RAW/DEBT; st5@0x1a88 (4,0x1865) RAW/DEBT
        DB 0bah, 005h, 000h, 000h, 026h, 0c7h, 087h, 0b8h, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x1a90; st2@0x1a92 (37,0x0e33) RAW/DEBT; st5@0x1a99 (37,0x0e33) RAW/DEBT
        DB 087h, 0beh, 005h, 000h, 000h, 026h, 0c7h, 087h, 0bch, 005h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x1aa0; st2@0x1aa3 (37,0x0e6c) RAW/DEBT; st5@0x1aaa (37,0x0e6c) RAW/DEBT
        DB 0c7h, 087h, 0c2h, 005h, 000h, 000h, 026h, 0c7h, 087h, 0c0h, 005h, 0ffh, 0ffh, 01fh, 05dh, 04dh ; 0x1ab0; st2@0x1ab4 (37,0x103c) RAW/DEBT; st5@0x1abb (37,0x103c) RAW/DEBT
        DB 0cbh                                        ; 0x1ac0
FN1ac1:
@Op16_1ac1$qnv:                          ; = FN1AC1 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1ac1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1acd 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 006h, 0a3h, 0eeh, 062h, 01fh, 05dh, 04dh, 0cbh ; 0x1ad2
FN1adc:
@Op16_1adc$qnv:                          ; = FN1ADC (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x1adc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1ae0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1ae9 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h                                  ; 0x1aee
        DB 006h, 0a2h, 0e9h, 062h, 08ah, 046h, 006h, 050h ; 0x1af0
        CALL    FAR PTR @Op17_0f71$qnv                 ; 0x1af8 9a +st3 -> (17,0x0f71) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x1afd
        DB 016h, 08dh, 046h, 0fah, 050h                ; 0x1b00
        CALL    FAR PTR @Op35_1784$qnv                 ; 0x1b05 9a +st3 -> (35,0x1784) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0ffh, 076h          ; 0x1b0a
        DB 0fah                                        ; 0x1b10
        CALL    FAR PTR @Op12_00aa$qnv                 ; 0x1b11 9a +st3 -> (12,0x00aa) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1b16
FN1b20:
@Op16_1b20$qnv:                          ; = FN1B20 (the SEG16C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1b20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b2c 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 00eh, 0e8h, 0a5h, 0ffh, 083h, 0c4h, 002h, 06ah, 000h, 06ah, 006h ; 0x1b31; e8 -> 0x1adc intra-cell
        CALL    FAR PTR @Op35_1607$qnv                 ; 0x1b3e 9a +st3 -> (35,0x1607) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x1b43

; DEBT rows:
;   0x17d9 st2 -> (36,0x03a2)
;   0x17e0 st5 -> (36,0x03a2)
;   0x17ea st2 -> (36,0x03f2)
;   0x17f1 st5 -> (36,0x03f2)
;   0x17fb st2 -> (36,0x0457)
;   0x1802 st5 -> (36,0x0457)
;   0x180c st2 -> (36,0x009e)
;   0x1813 st5 -> (36,0x009e)
;   0x181d st2 -> (36,0x0bdd)
;   0x1824 st5 -> (36,0x0bdd)
;   0x182e st2 -> (36,0x0c07)
;   0x1835 st5 -> (36,0x0c07)
;   0x183f st2 -> (36,0x0809)
;   0x1846 st5 -> (36,0x0809)
;   0x1850 st2 -> (36,0x0985)
;   0x1857 st5 -> (36,0x0985)
;   0x1861 st2 -> (36,0x0836)
;   0x1868 st5 -> (36,0x0836)
;   0x1872 st2 -> (36,0x09b8)
;   0x1879 st5 -> (36,0x09b8)
;   0x1883 st2 -> (21,0x1417)
;   0x188a st5 -> (21,0x1417)
;   0x1894 st2 -> (21,0x143b)
;   0x189b st5 -> (21,0x143b)
;   0x18a5 st2 -> (21,0x145f)
;   0x18ac st5 -> (21,0x145f)
;   0x18b6 st2 -> (21,0x13d8)
;   0x18bd st5 -> (21,0x13d8)
;   0x18c7 st2 -> (21,0x1483)
;   0x18ce st5 -> (21,0x1483)
;   0x18d8 st2 -> (21,0x149a)
;   0x18df st5 -> (21,0x149a)
;   0x18e9 st2 -> (21,0x14b1)
;   0x18f0 st5 -> (21,0x14b1)
;   0x18fa st2 -> (11,0x1ac5)
;   0x1901 st5 -> (11,0x1ac5)
;   0x190b st2 -> (22,0x112c)
;   0x1912 st5 -> (22,0x112c)
;   0x191c st2 -> (25,0x0e35)
;   0x1923 st5 -> (25,0x0e35)
;   0x192d st2 -> (25,0x0ede)
;   0x1934 st5 -> (25,0x0ede)
;   0x193e st2 -> (26,0x00ce)
;   0x1945 st5 -> (26,0x00ce)
;   0x194f st2 -> (33,0x07b9)
;   0x1956 st5 -> (33,0x07b9)
;   0x1960 st2 -> (33,0x07d7)
;   0x1967 st5 -> (33,0x07d7)
;   0x1971 st2 -> (33,0x079b)
;   0x1978 st5 -> (33,0x079b)
;   0x1982 st2 -> (33,0x07f5)
;   0x1989 st5 -> (33,0x07f5)
;   0x1993 st2 -> (33,0x0813)
;   0x199a st5 -> (33,0x0813)
;   0x19a4 st2 -> (35,0x18e5)
;   0x19ab st5 -> (35,0x18e5)
;   0x19b5 st2 -> (35,0x1800)
;   0x19bc st5 -> (35,0x1800)
;   0x19c6 st2 -> (35,0x17cb)
;   0x19cd st5 -> (35,0x17cb)
;   0x19d7 st2 -> (35,0x1784)
;   0x19de st5 -> (35,0x1784)
;   0x19e8 st2 -> (37,0x147c)
;   0x19ef st5 -> (37,0x147c)
;   0x19f9 st2 -> (10,0x1e29)
;   0x1a00 st5 -> (10,0x1e29)
;   0x1a0a st2 -> (33,0x0e31)
;   0x1a11 st5 -> (33,0x0e31)
;   0x1a1b st2 -> (4,0x178f)
;   0x1a22 st5 -> (4,0x178f)
;   0x1a2c st2 -> (4,0x17b6)
;   0x1a33 st5 -> (4,0x17b6)
;   0x1a3d st2 -> (4,0x17dd)
;   0x1a44 st5 -> (4,0x17dd)
;   0x1a4e st2 -> (4,0x1800)
;   0x1a55 st5 -> (4,0x1800)
;   0x1a5f st2 -> (4,0x1821)
;   0x1a66 st5 -> (4,0x1821)
;   0x1a70 st2 -> (4,0x1842)
;   0x1a77 st5 -> (4,0x1842)
;   0x1a81 st2 -> (4,0x1865)
;   0x1a88 st5 -> (4,0x1865)
;   0x1a92 st2 -> (37,0x0e33)
;   0x1a99 st5 -> (37,0x0e33)
;   0x1aa3 st2 -> (37,0x0e6c)
;   0x1aaa st5 -> (37,0x0e6c)
;   0x1ab4 st2 -> (37,0x103c)
;   0x1abb st5 -> (37,0x103c)

SEG16C  ENDS
        END
