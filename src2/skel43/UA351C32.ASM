; UA351C32.ASM - UNLOCK.EXE ord-35 cell [0x1a35,0x1c32) (509 B of 7218; seg 35 gid 0x1110, relay band; the U-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 7,290 / UNLOCK 7,218
;         (delta +72); fn counts 53/53 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 250/247 records;
;         the size difference is a per-ord shift staircase of 7 localized
;         step events +1@0x042e -12@0x0444 +25@0x046c +1@0x04a0 +1@0x04aa
;         +7@0x0623 +49@0x06c8; masked non-fixup twin delta 4539 B in
;         [[20, 22], [173, 175], [199, 201], [384, 390], [408, 416], [462,
;         464], [483, 485], [506, 508], [573, 575], [642, 652], [689,
;         691], [707, 721], [731, 749], [786, 804], [820, 830], [846,
;         848], [856, 858], [912, 914], [978, 984], [1018, 1024], [1062,
;         1283], [1293, 1295], [1303, 1544], [1552, 1648], [1656, 1967],
;         [1976, 2007], [2015, 2061], [2069, 2246], [2257, 2324], [2332,
;         2335], [2343, 2361], [2369, 2396], [2406, 2454], [2463, 2468],
;         [2478, 2738], [2746, 2769], [2781, 2814], [2822, 2841], [2857,
;         2886], [2894, 3521], [3529, 3844], [3852, 4043], [4052, 4241],
;         [4249, 5032], [5040, 5056], [5064, 7218]] clusters.
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 53/53 EQUAL count, span tables per binary (H fn 4,404 B + runs 2,886; U fn 4,389 B + runs 2,829; checksum-true both); fixups 250 H / 247 U; by-stype H st2 5 / st3 240 / st5 5; U st2 5 / st3 237 / st5 5. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 4c626b12f3b139c741fc12ebebd9632a fixups 7 span 509 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x74, (11,*) x3, (12,*) x11, (17,*) x3, (18,*) x8, (19,*) x1, (20,*) x7, (21,*) x3, (22,*) x7, (25,*) x2, (29,*) x8, (36,*) x1, (37,*) x3, (38,*) x10, (39,*) x1, (4,*) x1, (6,*) x1, (8,*) x6, (IMP,*) x73 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op35_* set (x20)); IMP:x73 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 14 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG35C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3D pad was - between the SEG34C cells and the SEG36C cells; ticket 001-exe-w10a, the S43PB3D retirement - SEG35C was its only coverage since the W-8 split; DEF ordinal 35 by first appearance); BYTE SEGDEF at the 0x1a35 start; mints 6 (the relay mint law: every walked fn start of this side; the EXT43 @Op35_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op35_1a35$qnv
        PUBLIC  @Op35_1b5d$qnv
        PUBLIC  @Op35_1b7b$qnv
        PUBLIC  @Op35_1bc5$qnv
        PUBLIC  @Op35_1bf6$qnv
        PUBLIC  @Op35_1c14$qnv

SEG35C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG35C

FN1a35:
@Op35_1a35$qnv:                          ; = FN1A35 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1a35
        DB 000h, 001h                                  ; 0x1a40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1a42 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 080h, 07eh, 006h, 000h, 00fh, 084h ; 0x1a47
        DB 096h, 000h, 06ah, 000h, 06ah, 000h, 06ah, 010h, 00eh, 0e8h, 026h, 0ffh, 083h, 0c4h, 006h, 0a9h ; 0x1a50; e8 -> 0x1982 cross-cell
        DB 080h, 080h, 074h, 003h, 083h, 0ceh, 004h, 06ah, 000h, 06ah, 000h, 06ah, 011h, 00eh, 0e8h, 011h ; 0x1a60; e8 -> 0x1982 cross-cell
        DB 0ffh, 083h, 0c4h, 006h, 0a9h, 080h, 080h, 074h, 003h, 083h, 0ceh, 008h, 06ah, 001h, 06ah, 000h ; 0x1a70
        DB 06ah, 001h, 00eh, 0e8h, 0fch, 0feh, 083h, 0c4h, 006h, 0a9h, 080h, 080h, 074h, 003h, 083h, 0ceh ; 0x1a80; e8 -> 0x1982 cross-cell
        DB 001h, 06ah, 000h, 06ah, 000h, 06ah, 004h, 00eh, 0e8h, 0e7h, 0feh, 083h, 0c4h, 006h, 0a9h, 080h ; 0x1a90; e8 -> 0x1982 cross-cell
        DB 080h, 074h, 003h, 083h, 0ceh, 010h, 06ah, 001h, 06ah, 000h, 06ah, 002h, 00eh, 0e8h, 0d2h, 0feh ; 0x1aa0; e8 -> 0x1982 cross-cell
        DB 083h, 0c4h, 006h, 0a9h, 080h, 080h, 074h, 003h, 083h, 0ceh, 002h, 06ah, 000h, 06ah, 000h, 06ah ; 0x1ab0
        DB 012h, 00eh, 0e8h, 0bdh, 0feh, 083h, 0c4h, 006h, 0a9h, 080h, 080h, 074h, 004h, 081h, 0ceh, 000h ; 0x1ac0; e8 -> 0x1982 cross-cell
        DB 001h, 06ah, 000h, 06ah, 001h, 06ah, 014h, 00eh, 0e8h, 0a7h, 0feh, 083h, 0c4h, 006h, 0a8h, 001h ; 0x1ad0; e8 -> 0x1982 cross-cell
        DB 074h, 004h, 081h, 0ceh, 000h, 002h, 0ebh, 06bh, 016h, 08dh, 086h, 0feh, 0feh, 050h ; 0x1ae0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1aee 9a +st3 -> IMPORT#3:222 EMITTED
        DB 08ah, 086h, 00eh, 0ffh, 0b4h, 000h, 0a9h, 080h, 080h, 074h, 003h, 083h, 0ceh ; 0x1af3
        DB 004h, 08ah, 086h, 00fh, 0ffh, 0b4h, 000h, 0a9h, 080h, 080h, 074h, 003h, 083h, 0ceh, 008h, 08ah ; 0x1b00
        DB 086h, 0ffh, 0feh, 0b4h, 000h, 0a9h, 080h, 080h, 074h, 003h, 083h, 0ceh, 001h, 08ah, 086h, 002h ; 0x1b10
        DB 0ffh, 0b4h, 000h, 0a9h, 080h, 080h, 074h, 003h, 083h, 0ceh, 010h, 08ah, 086h, 000h, 0ffh, 0b4h ; 0x1b20
        DB 000h, 0a9h, 080h, 080h, 074h, 003h, 083h, 0ceh, 002h, 08ah, 086h, 010h, 0ffh, 0b4h, 000h, 0a9h ; 0x1b30
        DB 080h, 080h, 074h, 004h, 081h, 0ceh, 000h, 001h, 0f6h, 086h, 012h, 0ffh, 001h, 074h, 004h, 081h ; 0x1b40
        DB 0ceh, 000h, 002h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1b50
FN1b5d:
@Op35_1b5d$qnv:                          ; = FN1B5D (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x1b5d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1b60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b69 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h                                  ; 0x1b6e
        DB 00eh, 0e8h, 0c1h, 0feh, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x1b70; e8 -> 0x1a35 intra-cell
FN1b7b:
@Op35_1b7b$qnv:                          ; = FN1B7B (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x1b7b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1b80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b87 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 05eh, 006h, 0bah                      ; 0x1b8c
        DB 080h, 000h, 0f6h, 0c3h, 004h, 074h, 004h, 081h, 0cah, 000h, 002h, 0f6h, 0c3h, 008h, 074h, 004h ; 0x1b90
        DB 081h, 0cah, 000h, 008h, 0f6h, 0c3h, 001h, 074h, 004h, 081h, 0e2h, 07fh, 0ffh, 0f6h, 0c3h, 002h ; 0x1ba0
        DB 074h, 004h, 081h, 0cah, 000h, 001h, 0f6h, 0c7h, 002h, 074h, 004h, 081h, 0cah, 000h, 004h, 08bh ; 0x1bb0
        DB 0c2h, 01fh, 05dh, 04dh, 0cbh                ; 0x1bc0
FN1bc5:
@Op35_1bc5$qnv:                          ; = FN1BC5 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1bc5
        DB 002h, 000h                                  ; 0x1bd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1bd2 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h, 006h, 050h, 00eh, 0e8h, 056h, 0feh, 083h ; 0x1bd7; e8 -> 0x1a35 intra-cell
        DB 0c4h, 002h, 089h, 046h, 0fch, 0ffh, 076h, 0fch, 00eh, 0e8h, 08fh, 0ffh, 083h, 0c4h, 002h, 08dh ; 0x1be0; e8 -> 0x1b7b intra-cell
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x1bf0
FN1bf6:
@Op35_1bf6$qnv:                          ; = FN1BF6 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1bf6
        DB 033h, 0c0h                                  ; 0x1c00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c02 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 00eh, 0e8h, 0b8h, 0ffh, 083h, 0c4h, 002h ; 0x1c07; e8 -> 0x1bc5 intra-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1c10
FN1c14:
@Op35_1c14$qnv:                          ; = FN1C14 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c14
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c20 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 00eh, 0e8h, 09ah, 0ffh, 083h, 0c4h, 002h, 01fh, 05dh ; 0x1c25; e8 -> 0x1bc5 intra-cell
        DB 04dh, 0cbh                                  ; 0x1c30

SEG35C  ENDS
        END
