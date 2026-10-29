; H0974C19.ASM - HH16.EXE ord-35 cell [0x0974,0x0c19) (677 B of 7290; seg 35 gid 0x1110, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 905bef0a68027e7a5b82395d7da408ac fixups 30 span 677 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x75, (11,*) x3, (12,*) x11, (17,*) x3, (18,*) x8, (19,*) x1, (20,*) x7, (21,*) x3, (22,*) x7, (25,*) x4, (29,*) x8, (36,*) x1, (37,*) x3, (38,*) x10, (39,*) x1, (4,*) x1, (6,*) x1, (8,*) x6, (IMP,*) x73 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op35_* set (x20)); IMP:x73 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 14 self 9a far-call seats: FIXUPPs LANDED by ext35fix.py (readout 025; the fold law defeated the EMITTED route - G1-plus5 0-B + BandDrift43-117 - and every explicit loc3 form at a 9a prebyte; the landing rides the TLINK /f inhibitor + the fd02 disp16=+1 compensation); st5 x5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG35C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3D pad was - between the SEG34C cells and the SEG36C cells; ticket 001-exe-w10a, the S43PB3D retirement - SEG35C was its only coverage since the W-8 split; DEF ordinal 35 by first appearance); WORD SEGDEF at the 0x0974 start; mints 6 (the relay mint law: every walked fn start of this side; the EXT43 @Op35_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   PEEKMESSAGE:FAR

        EXTRN   @Op12_01fc$qnv:FAR
        EXTRN   @Op18_148b$qnv:FAR
        EXTRN   @Op18_155a$qnv:FAR
        EXTRN   @Op18_159b$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_4a6b$qnv:FAR
        EXTRN   @Op22_10c5$qnv:FAR
        EXTRN   @Op38_0f40$qnv:FAR
        EXTRN   @Op8_00d0$qnv:FAR
        EXTRN   @Op8_0105$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR
        EXTRN   @Op35_18e5$qnv:FAR
        EXTRN   @Op35_1479$qnv:FAR
        EXTRN   @Op35_08e3$qnv:FAR
        EXTRN   @Op35_0000$qnv:FAR

        PUBLIC  @Op35_0974$qnv
        PUBLIC  @Op35_0af2$qnv
        PUBLIC  @Op35_0b0c$qnv
        PUBLIC  @Op35_0b59$qnv
        PUBLIC  @Op35_0b79$qnv
        PUBLIC  @Op35_0be0$qnv

SEG35C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG35C

FN0974:
@Op35_0974$qnv:                          ; = FN0974 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03ah ; 0x0974
        DB 000h                                        ; 0x0980
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 016h, 08dh, 046h, 0c4h, 050h                ; 0x0986
        CALL    FAR PTR @Op1_4a6b$qnv             ; 0x0018 9a +st3 -> (1,0x4a6b) X2942
        DB 050h, 016h, 08dh, 046h, 0c4h, 050h          ; 0x0990
        CALL    FAR PTR @Op8_00d0$qnv             ; 0x0023 9a +st3 -> (8,0x00d0) X2942
        DB 083h, 0c4h, 006h, 00ah, 0c0h                ; 0x099b
        DB 00fh, 085h, 01fh, 001h, 068h           ; 0x09a0
        DB      0ffh, 0ffh              ; 0x0031 +st2 -> (35,0x0000) X2942 (BandDrift43-117: was DW OFFSET @Op35_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 068h                                   ; 0x09a7
        DB      0ffh, 0ffh                     ; 0x0034 +st5 -> (35,0x08e3) X2942 (XSegRevert-113: was DW SEG @Op35_08e3$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0037 9a +st3 -> (35,0x1479) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_1479$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 083h                                        ; 0x09af
        DB 0c4h, 004h, 00eh, 0e8h, 060h, 0feh          ; 0x09b0; e8 -> 0x0816 cross-cell
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0043 9a +st3 -> (35,0x18e5) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_18e5$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 089h, 016h, 050h, 08ch, 0a3h                ; 0x09bb
        DB 04eh, 08ch, 0e9h, 0f5h, 000h, 016h, 08dh, 046h, 0c4h, 050h ; 0x09c0
        CALL    FAR PTR @Op1_4a6b$qnv             ; 0x0057 9a +st3 -> (1,0x4a6b) X2942
        DB 050h                                        ; 0x09cf
        DB 016h, 08dh, 046h, 0c4h, 050h                ; 0x09d0
        CALL    FAR PTR @Op8_00d0$qnv             ; 0x0062 9a +st3 -> (8,0x00d0) X2942
        DB 083h, 0c4h, 006h, 00ah, 0c0h, 00fh          ; 0x09da
        DB 085h, 0bdh, 000h                            ; 0x09e0
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0070 9a +st3 -> (35,0x18e5) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_18e5$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 00fh ; 0x09e8
        DB 0bfh, 006h, 0eeh, 062h, 066h, 08bh, 016h, 04eh, 08ch, 066h, 02bh, 056h, 0fah, 066h, 03bh, 0c2h ; 0x09f0
        DB 07dh, 00eh, 066h, 00fh, 0bfh, 006h, 0eeh, 062h, 066h, 003h, 046h, 0fah, 066h, 0a3h, 04eh, 08ch ; 0x0a00
        DB 080h, 03eh, 01fh, 034h, 000h, 074h, 00eh, 066h, 0a1h, 04eh, 08ch, 066h, 02bh, 046h, 0fah, 066h ; 0x0a10
        DB 083h, 0f8h, 000h, 07dh, 050h, 066h, 0a1h, 04eh, 08ch, 066h, 02bh, 046h, 0fah, 066h, 083h, 0f8h ; 0x0a20
        DB 000h, 07dh, 00eh, 066h, 00fh, 0bfh, 006h, 0eeh, 062h, 066h, 003h, 046h, 0fah, 066h, 0a3h, 04eh ; 0x0a30
        DB 08ch, 0ebh, 01ch, 016h, 08dh, 046h, 0e8h, 050h, 00eh, 0e8h, 097h, 0feh, 083h, 0c4h, 004h, 081h ; 0x0a40; e8 -> 0x1899 cross-cell; e8 -> 0x08e3 cross-cell
        DB 07eh, 0eah, 001h, 002h, 074h, 007h, 081h, 07eh, 0eah, 003h, 002h, 075h, 002h, 0ebh, 016h, 016h ; 0x0a50
        DB 08dh, 046h, 0e8h, 050h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 001h ; 0x0a60; e8 -> 0x74b5 cross-cell
        CALL    FAR PTR PEEKMESSAGE               ; 0x00f9 9a +st3 -> USER.109 PEEKMESSAGE
        DB 00bh, 0c0h, 075h, 0ceh                      ; 0x0a71
        CALL    FAR PTR @Op12_01fc$qnv            ; 0x0102 9a +st3 -> (12,0x01fc) X2942
        DB 0a2h, 01fh, 034h, 080h, 03eh, 020h          ; 0x0a7a
        DB 034h, 000h, 074h, 01ch, 080h, 03eh, 04eh, 08bh, 000h, 074h, 006h, 01eh, 068h, 04eh, 08bh, 0ebh ; 0x0a80
        DB 003h, 066h, 06ah, 000h, 00eh, 0e8h, 03fh, 0f6h, 083h, 0c4h, 004h, 0c6h, 006h, 020h, 034h, 000h ; 0x0a90; e8 -> 0x00d7 cross-cell
        DB 016h, 08dh, 046h, 0c4h, 050h                ; 0x0aa0
        CALL    FAR PTR @Op8_0105$qnv             ; 0x0132 9a +st3 -> (8,0x0105) X2942
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h          ; 0x0aaa
        DB 0c4h, 050h                                  ; 0x0ab0
        CALL    FAR PTR @Op22_10c5$qnv            ; 0x013f 9a +st3 -> (22,0x10c5) X2942
        DB 083h, 0c4h, 004h, 080h, 03eh, 01eh, 034h, 000h, 00fh ; 0x0ab7
        DB 084h, 002h, 0ffh, 016h, 08dh, 046h, 0c4h, 050h ; 0x0ac0
        CALL    FAR PTR @Op8_0105$qnv             ; 0x0155 9a +st3 -> (8,0x0105) X2942
        DB 083h, 0c4h, 004h                            ; 0x0acd
        DB 016h, 08dh, 046h, 0c4h, 050h                ; 0x0ad0
        CALL    FAR PTR @Op22_10c5$qnv            ; 0x0162 9a +st3 -> (22,0x10c5) X2942
        DB 083h, 0c4h, 004h, 080h, 07eh, 0e0h          ; 0x0ada
        DB 000h, 074h, 005h, 08bh, 046h, 0e1h, 0ebh, 003h, 08bh, 046h, 0ech, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0ae0
        DB 04dh, 0cbh                                  ; 0x0af0
FN0af2:
@Op35_0af2$qnv:                          ; = FN0AF2 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0af2
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x018b 9a +st3 -> (1,0x41cb) X2942
        DB 0c6h, 006h, 01eh, 034h, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x0b03
FN0b0c:
@Op35_0b0c$qnv:                          ; = FN0B0C (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0b0c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0b10
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01a6 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h                                  ; 0x0b1e
        DB 006h                                        ; 0x0b20
        CALL    FAR PTR @Op38_0f40$qnv                 ; 0x0b21 9a +st3 -> (38,0x0f40) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x0b26
        DB 083h, 07eh, 0fah, 000h, 074h, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0b30
        CALL    FAR PTR @Op18_155a$qnv            ; 0x01c9 9a +st3 -> (18,0x155a) X2942
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0b41
        CALL    FAR PTR @Op18_148b$qnv            ; 0x01d7 9a +st3 -> (18,0x148b) X2942
        DB 083h                                        ; 0x0b4f
        DB 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0b50
FN0b59:
@Op35_0b59$qnv:                          ; = FN0B59 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0b59
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0b60
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01f2 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 06ah, 000h                            ; 0x0b6a
        CALL    FAR PTR @Op18_148b$qnv            ; 0x01fa 9a +st3 -> (18,0x148b) X2942
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0b72
FN0b79:
@Op35_0b79$qnv:                          ; = FN0B79 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0b79
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x0b80
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0213 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 00ah                            ; 0x0b8b
        CALL    FAR PTR @Op38_0f40$qnv                 ; 0x0b8e 9a +st3 -> (38,0x0f40) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah ; 0x0b93
        DB 000h, 074h, 028h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh ; 0x0ba0
        DB 076h, 008h, 050h                            ; 0x0bb0
        CALL    FAR PTR @Op18_159b$qnv            ; 0x0240 9a +st3 -> (18,0x159b) X2942
        DB 083h, 0c4h, 008h, 0c4h, 01eh, 050h, 063h, 066h ; 0x0bb8
        DB 026h, 08bh, 047h, 010h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 007h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x0bc0
        DB 0fah                                        ; 0x0bd0
        CALL    FAR PTR @Op18_148b$qnv            ; 0x025e 9a +st3 -> (18,0x148b) X2942
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0bd6
FN0be0:
@Op35_0be0$qnv:                          ; = FN0BE0 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0be0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0279 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h ; 0x0bf1
        CALL    FAR PTR @Op18_148b$qnv            ; 0x0288 9a +st3 -> (18,0x148b) X2942
        DB 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h, 050h ; 0x0c00
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x0c0d 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0c12

; DEBT rows:
;   0x09a5 st2 -> (35,0x0000)
;   0x09a8 st5 -> (35,0x08e3)

SEG35C  ENDS
        END
