; HFDA1549.ASM - HH16.EXE ord-35 cell [0x0fda,0x1549) (1391 B of 7290; seg 35 gid 0x1110, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 a1c90496fb81370a1235b6dc8820d8fe fixups 43 span 1391 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x75, (11,*) x3, (12,*) x11, (17,*) x3, (18,*) x8, (19,*) x1, (20,*) x7, (21,*) x3, (22,*) x7, (25,*) x4, (29,*) x8, (36,*) x1, (37,*) x3, (38,*) x10, (39,*) x1, (4,*) x1, (6,*) x1, (8,*) x6, (IMP,*) x73 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op35_* set (x20)); IMP:x73 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 14 self 9a far-call seats: FIXUPPs LANDED by ext35fix.py (readout 025; the fold law defeated the EMITTED route - G1-plus5 0-B + BandDrift43-117 - and every explicit loc3 form at a 9a prebyte; the landing rides the TLINK /f inhibitor + the fd02 disp16=+1 compensation); st5 x5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG35C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3D pad was - between the SEG34C cells and the SEG36C cells; ticket 001-exe-w10a, the S43PB3D retirement - SEG35C was its only coverage since the W-8 split; DEF ordinal 35 by first appearance); WORD SEGDEF at the 0x0fda start; mints 7 (the relay mint law: every walked fn start of this side; the EXT43 @Op35_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell STARTS at a split-law point (the oversized fn continues from 0x0fda; DB-verbatim; per-side split table - the relay law).

        .286

        EXTRN   DEFWINDOWPROC:FAR
        EXTRN   DISPATCHMESSAGE:FAR
        EXTRN   GETDC:FAR
        EXTRN   GETMESSAGEPOS:FAR
        EXTRN   GETMESSAGETIME:FAR
        EXTRN   GETSYSTEMPALETTEUSE:FAR
        EXTRN   GETWINDOWWORD:FAR
        EXTRN   PEEKMESSAGE:FAR
        EXTRN   RELEASECAPTURE:FAR
        EXTRN   RELEASEDC:FAR
        EXTRN   SENDMESSAGE:FAR
        EXTRN   SETCAPTURE:FAR
        EXTRN   SETFOCUS:FAR
        EXTRN   SETSYSTEMPALETTEUSE:FAR
        EXTRN   TRANSLATEMESSAGE:FAR

        EXTRN   @Op12_00aa$qnv:FAR
        EXTRN   @Op12_00e8$qnv:FAR
        EXTRN   @Op12_0134$qnv:FAR
        EXTRN   @Op17_106e$qnv:FAR
        EXTRN   @Op17_1b62$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_1192$qnv:FAR
        EXTRN   @Op22_0885$qnv:FAR
        EXTRN   @Op29_09be$qnv:FAR
        EXTRN   @Op29_0e8c$qnv:FAR
        EXTRN   @Op29_0f9b$qnv:FAR
        EXTRN   @Op29_1157$qnv:FAR
        EXTRN   @Op8_0105$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR
        EXTRN   @Op35_1c5c$qnv:FAR
        EXTRN   @Op35_1bc3$qnv:FAR
        EXTRN   @Op35_1850$qnv:FAR
        EXTRN   @Op35_16c4$qnv:FAR

        PUBLIC  @Op35_139c$qnv
        PUBLIC  @Op35_1400$qnv
        PUBLIC  @Op35_143b$qnv
        PUBLIC  @Op35_145a$qnv
        PUBLIC  @Op35_1479$qnv
        PUBLIC  @Op35_14a8$qnv
        PUBLIC  @Op35_1523$qnv

SEG35C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG35C

        DB 075h, 05fh, 083h, 07eh, 006h, 001h          ; 0x0fda
        DB 075h, 059h                                  ; 0x0fe0
        CALL    FAR PTR GETMESSAGEPOS             ; 0x0009 9a +st3 -> USER.119 GETMESSAGEPOS
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h ; 0x0fe7
        DB 066h, 089h, 046h, 006h, 08bh, 046h, 006h, 089h, 046h, 0e8h, 066h, 08bh, 046h, 006h, 066h, 0c1h ; 0x0ff0; e8 -> 0x-649e cross-cell
        DB 0e8h, 010h, 089h, 046h, 0e6h, 056h, 016h, 08dh, 046h, 0f4h, 050h, 00eh, 0e8h, 06ah, 0fbh, 083h ; 0x1000; e8 -> 0x-66ed cross-cell; e8 -> 0x0b79 cross-cell
        DB 0c4h, 006h, 016h, 08dh, 046h, 0e6h, 050h    ; 0x1010
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x003e 9a +st3 -> (35,0x16c4) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_16c4$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 083h, 0c4h, 004h, 066h                      ; 0x101c
        DB 0ffh, 076h, 0e6h                            ; 0x1020
        CALL    FAR PTR @Op12_00aa$qnv            ; 0x004a 9a +st3 -> (12,0x00aa) X2942
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0f4h, 050h ; 0x1028
        DB 00eh, 0e8h, 0ach, 0fbh, 083h, 0c4h, 004h, 0c6h, 046h, 0cbh, 000h, 0e9h, 0ech, 002h, 083h, 03eh ; 0x1030; e8 -> 0x0be0 cross-cell
        DB 022h, 034h, 000h, 074h, 01ah, 0ffh, 036h, 022h, 034h, 068h, 00fh, 004h, 06ah, 000h, 066h, 06ah ; 0x1040
        DB 000h                                        ; 0x1050
        CALL    FAR PTR SENDMESSAGE               ; 0x0078 9a +st3 -> USER.111 SENDMESSAGE
        DB 0c7h, 006h, 022h, 034h, 000h, 000h, 0e9h, 0aeh, 000h, 081h ; 0x1056
        DB 0ffh, 001h, 002h, 075h, 008h, 0c7h, 006h, 052h, 08ch, 001h, 000h, 0ebh, 004h, 0ffh, 006h, 052h ; 0x1060
        DB 08ch, 056h                                  ; 0x1070
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0099 9a +st3 -> (35,0x1400) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_1400$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 083h, 0c4h, 002h, 00ah, 0c0h, 00fh, 084h, 08dh, 000h ; 0x1077
        DB 08bh, 046h, 006h, 089h, 046h, 0e8h, 066h, 08bh, 046h, 006h, 066h, 0c1h, 0e8h, 010h, 089h, 046h ; 0x1080; e8 -> 0x-6412 cross-cell; e8 -> 0x-6661 cross-cell
        DB 0e6h                                        ; 0x1090
        CALL    FAR PTR GETMESSAGETIME            ; 0x00b8 9a +st3 -> USER.120 GETMESSAGETIME
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h ; 0x1096
        DB 089h, 046h, 0f0h, 066h, 0ffh, 076h, 0f0h    ; 0x10a0
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x00ce 9a +st3 -> (35,0x1850) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_1850$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 083h, 0c4h, 004h, 089h                      ; 0x10ac
        DB 056h, 0eeh, 089h, 046h, 0ech, 0ffh, 076h, 00ah ; 0x10b0
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x00df 9a +st3 -> (35,0x1bc3) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_1bc3$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 083h, 0c4h, 002h                            ; 0x10bd
        DB 089h, 046h, 0eah, 056h, 016h, 08dh, 046h, 0f4h, 050h, 00eh, 0e8h, 0ach, 0fah, 083h, 0c4h, 006h ; 0x10c0; e8 -> 0x0b79 cross-cell
        DB 016h, 08dh, 046h, 0e6h, 050h, 0ffh, 036h, 09ah, 014h, 0ffh, 036h, 098h, 014h ; 0x10d0
        CALL    FAR PTR @Op20_1192$qnv                 ; 0x10dd 9a +st3 -> (20,0x1192) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 036h, 052h, 08ch, 0ffh, 076h, 0eah, 066h, 0ffh, 076h, 0ech ; 0x10e2
        DB 066h, 0ffh, 076h, 0e6h                      ; 0x10f0
        CALL    FAR PTR @Op12_00e8$qnv            ; 0x011b 9a +st3 -> (12,0x00e8) X2942
        DB 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0f4h    ; 0x10f9
        DB 050h, 00eh, 0e8h, 0dbh, 0fah, 083h, 0c4h, 004h ; 0x1100; e8 -> 0x0be0 cross-cell
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x012f 9a +st3 -> (35,0x143b) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_143b$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 0c6h, 046h, 0cbh                            ; 0x110d
        DB 000h, 0e9h, 016h, 002h                      ; 0x1110
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x013b 9a +st3 -> (35,0x145a) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_145a$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 0c6h, 046h, 0cbh, 000h, 0e9h, 00ah, 002h    ; 0x1119
        DB 08bh, 05eh, 00ah, 083h, 0ebh, 021h, 083h, 0fbh, 00dh, 077h, 046h, 003h, 0dbh, 02eh, 0ffh, 0a7h ; 0x1120
        DB 072h, 013h, 0c7h, 046h, 00ah, 008h, 001h, 0ebh, 03fh, 0c7h, 046h, 00ah, 009h, 001h, 0ebh, 038h ; 0x1130
        DB 0c7h, 046h, 00ah, 006h, 001h, 0ebh, 031h, 0c7h, 046h, 00ah, 007h, 001h, 0ebh, 02ah, 0c7h, 046h ; 0x1140
        DB 00ah, 004h, 001h, 0ebh, 023h, 0c7h, 046h, 00ah, 005h, 001h, 0ebh, 01ch, 0c7h, 046h, 00ah, 002h ; 0x1150
        DB 001h, 0ebh, 015h, 0c7h, 046h, 00ah, 003h, 001h, 0ebh, 00eh, 0c7h, 046h, 00ah, 001h, 001h, 0ebh ; 0x1160
        DB 007h, 0c6h, 046h, 0cbh, 000h, 0e9h, 0b2h, 001h, 0ebh, 00eh, 066h, 0f7h, 046h, 006h, 000h, 000h ; 0x1170
        DB 000h, 080h, 074h, 002h, 0ebh, 03fh, 0ebh, 000h ; 0x1180
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x01af 9a +st3 -> (35,0x1c5c) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_1c5c$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 089h, 046h, 0eah                            ; 0x118d
        DB 056h, 016h, 08dh, 046h, 0f4h, 050h, 00eh, 0e8h, 0dfh, 0f9h, 083h, 0c4h, 006h, 083h, 07eh, 006h ; 0x1190; e8 -> 0x0b79 cross-cell
        DB 001h, 076h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 0ffh, 076h, 0eah, 0ffh, 076h ; 0x11a0
        DB 00ah                                        ; 0x11b0
        CALL    FAR PTR @Op12_0134$qnv            ; 0x01d8 9a +st3 -> (12,0x0134) X2942
        DB 083h, 0c4h, 006h, 016h, 08dh, 046h, 0f4h, 050h, 00eh, 0e8h ; 0x11b6; e8 -> 0x0be0 cross-cell
        DB 01eh, 0fah, 083h, 0c4h, 004h, 0c6h, 046h, 0cbh, 000h, 0e9h, 05eh, 001h, 083h, 07eh, 006h, 000h ; 0x11c0
        DB 074h, 04ah, 066h, 08bh, 046h, 006h, 066h, 0c1h, 0e8h, 010h, 03dh, 009h, 000h, 075h, 00dh, 0ffh ; 0x11d0; e8 -> 0x4eeb cross-cell
        DB 076h, 00ah                                  ; 0x11e0
        CALL    FAR PTR @Op17_106e$qnv            ; 0x0209 9a +st3 -> (17,0x106e) X2942
        DB 083h, 0c4h, 002h, 0ebh, 02eh, 066h, 08bh, 046h, 006h ; 0x11e7
        DB 066h, 0c1h, 0e8h, 010h, 03dh, 007h, 000h, 075h, 008h, 08bh, 046h, 006h, 0a3h, 022h, 034h, 0ebh ; 0x11f0; e8 -> 0x4f05 cross-cell
        DB 019h, 066h, 08bh, 046h, 006h, 066h, 0c1h, 0e8h, 010h, 03dh, 008h, 000h, 075h, 00ch, 0c7h, 006h ; 0x1200; e8 -> 0x4f1a cross-cell
        DB 022h, 034h, 000h, 000h, 056h                ; 0x1210
        CALL    FAR PTR SETFOCUS                  ; 0x023c 9a +st3 -> USER.22 SETFOCUS
        DB 0ebh, 041h, 066h, 08bh, 046h, 006h          ; 0x121a
        DB 066h, 0c1h, 0e8h, 010h, 00bh, 0c0h, 075h, 015h, 066h, 00fh, 0b7h, 046h, 00ah, 066h, 050h ; 0x1220; e8 -> 0x1d35 cross-cell
        CALL    FAR PTR @Op22_0885$qnv            ; 0x0256 9a +st3 -> (22,0x0885) X2942
        DB 083h, 0c4h, 004h, 0c6h, 046h, 0cbh, 000h, 0ebh, 020h, 066h, 08bh, 046h ; 0x1234
        DB 006h, 066h, 0c1h, 0e8h, 010h, 03dh, 001h, 000h, 075h, 013h, 066h, 00fh, 0b7h, 046h, 00ah, 066h ; 0x1240; e8 -> 0x4f56 cross-cell
        DB 050h                                        ; 0x1250
        CALL    FAR PTR @Op22_0885$qnv            ; 0x0278 9a +st3 -> (22,0x0885) X2942
        DB 083h, 0c4h, 004h, 0c6h, 046h, 0cbh, 000h, 0e9h, 0cah, 000h ; 0x1256
        DB 066h, 08bh, 046h, 006h, 066h, 0c1h, 0e8h, 010h, 050h, 06ah, 0f4h ; 0x1260; e8 -> 0x6279 cross-cell
        CALL    FAR PTR GETWINDOWWORD             ; 0x0292 9a +st3 -> USER.133 GETWINDOWWORD
        DB 089h, 046h, 0d6h, 08bh, 05eh, 00ah, 083h, 0fbh, 007h, 077h, 055h, 003h, 0dbh, 02eh, 0ffh, 0a7h ; 0x1270
        DB 062h, 013h, 06ah, 000h, 06ah, 003h, 066h, 06ah, 0ffh, 0ebh, 038h, 06ah, 000h, 06ah, 003h, 066h ; 0x1280
        DB 06ah, 001h, 0ebh, 02fh, 06ah, 000h, 06ah, 004h, 066h, 06ah, 0ffh, 0ebh, 026h, 06ah, 000h, 06ah ; 0x1290
        DB 004h, 066h, 06ah, 001h, 0ebh, 01dh, 06ah, 001h, 06ah, 000h, 066h, 06ah, 000h, 0ebh, 014h, 06ah ; 0x12a0
        DB 002h, 06ah, 000h, 066h, 06ah, 000h, 0ebh, 00bh, 06ah, 001h, 06ah, 002h, 066h, 00fh, 0b7h, 046h ; 0x12b0
        DB 006h, 066h, 050h, 0ffh, 076h, 0d6h          ; 0x12c0
        CALL    FAR PTR @Op17_1b62$qnv            ; 0x02ed 9a +st3 -> (17,0x1b62) X2942
        DB 083h, 0c4h, 00ah, 0ebh, 000h                ; 0x12cb
        DB 0ebh, 058h                                  ; 0x12d0
        CALL    FAR PTR @Op29_0e8c$qnv            ; 0x02f9 9a +st3 -> (29,0x0e8c) X2942
        DB 066h, 098h, 066h, 089h, 046h, 0cch, 0c6h, 046h, 0cbh ; 0x12d7
        DB 000h, 0ebh, 047h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 00ah ; 0x12e0
        CALL    FAR PTR @Op29_0f9b$qnv            ; 0x0313 9a +st3 -> (29,0x0f9b) X2942
        DB 083h, 0c4h, 006h, 066h, 098h, 066h, 089h, 046h, 0cch, 0c6h, 046h, 0cbh, 000h, 0ebh, 02ah ; 0x12f1
        CALL    FAR PTR @Op29_1157$qnv            ; 0x0327 9a +st3 -> (29,0x1157) X2942
        DB 066h, 098h, 066h, 089h, 046h, 0cch, 0c6h, 046h, 0cbh, 000h, 0ebh ; 0x1305
        DB 019h, 03bh, 03eh, 016h, 020h, 075h, 011h    ; 0x1310
        CALL    FAR PTR @Op29_09be$qnv            ; 0x033e 9a +st3 -> (29,0x09be) X2942
        DB 066h, 0c7h, 046h, 0cch                      ; 0x131c
        DB 001h, 000h, 000h, 000h, 0c6h, 046h, 0cbh, 000h, 0ebh, 000h, 016h, 08dh, 046h, 082h, 050h ; 0x1320
        CALL    FAR PTR @Op8_0105$qnv             ; 0x0356 9a +st3 -> (8,0x0105) X2942
        DB 083h, 0c4h, 004h, 080h, 07eh, 0cbh, 000h, 074h, 014h, 056h, 057h, 0ffh ; 0x1334
        DB 076h, 00ah, 066h, 0ffh, 076h, 006h          ; 0x1340
        CALL    FAR PTR DEFWINDOWPROC             ; 0x036d 9a +st3 -> USER.107 DEFWINDOWPROC
        DB 089h, 056h, 0ceh, 089h, 046h                ; 0x134b
        DB 0cch, 08bh, 056h, 0ceh, 08bh, 046h, 0cch, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cah ; 0x1350
        DB 00ah, 000h, 082h, 012h, 08bh, 012h, 094h, 012h, 09dh, 012h, 0b8h, 012h, 0d0h, 012h, 0a6h, 012h ; 0x1360
        DB 0afh, 012h, 040h, 011h, 047h, 011h, 039h, 011h, 032h, 011h, 05ch, 011h, 04eh, 011h, 063h, 011h ; 0x1370
        DB 055h, 011h, 071h, 011h, 071h, 011h, 071h, 011h, 071h, 011h, 071h, 011h, 06ah, 011h, 057h, 00dh ; 0x1380
        DB 0bch, 00fh, 05fh, 00fh, 011h, 013h, 080h, 00fh, 011h, 013h, 078h, 00dh ; 0x1390
FN139c:
@Op35_139c$qnv:                          ; = FN139C (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x139c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x13a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03cf 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh                            ; 0x13ad
        DB 07eh, 006h, 06ah, 000h                      ; 0x13b0
        CALL    FAR PTR GETDC                     ; 0x03db 9a +st3 -> USER.66 GETDC
        DB 08bh, 0f0h, 00bh, 0ffh, 074h, 01ah, 056h    ; 0x13b9
        CALL    FAR PTR GETSYSTEMPALETTEUSE       ; 0x03e7 9a +st3 -> GDI.374 GETSYSTEMPALETTEUSE
        DB 03dh, 001h, 000h, 075h, 00fh, 056h, 06ah, 002h ; 0x13c5
        CALL    FAR PTR SETSYSTEMPALETTEUSE       ; 0x03f4 9a +st3 -> GDI.373 SETSYSTEMPALETTEUSE
        DB 0c6h, 006h, 024h, 034h, 001h, 0ebh, 018h, 00bh, 0ffh, 075h, 014h, 080h, 03eh, 024h ; 0x13d2
        DB 034h, 000h, 074h, 00dh, 056h, 06ah, 001h    ; 0x13e0
        CALL    FAR PTR SETSYSTEMPALETTEUSE       ; 0x040e 9a +st3 -> GDI.373 SETSYSTEMPALETTEUSE
        DB 0c6h, 006h, 024h, 034h                      ; 0x13ec
        DB 000h, 06ah, 000h, 056h                      ; 0x13f0
        CALL    FAR PTR RELEASEDC                 ; 0x041b 9a +st3 -> USER.68 RELEASEDC
        DB 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh, 000h    ; 0x13f9
FN1400:
@Op35_1400$qnv:                          ; = FN1400 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1400
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0433 9a +st3 -> (1,0x41cb) X2942
        DB 0c6h, 006h, 054h, 08ch, 001h, 080h, 03eh, 056h, 08ch, 000h, 075h, 018h, 0c6h, 006h, 055h ; 0x1411
        DB 08ch, 001h, 0ffh, 076h, 006h                ; 0x1420
        CALL    FAR PTR SETCAPTURE                ; 0x044c 9a +st3 -> USER.18 SETCAPTURE
        DB 0c6h, 006h, 056h, 08ch, 001h, 0b0h          ; 0x142a
        DB 001h, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x1430
FN143b:
@Op35_143b$qnv:                          ; = FN143B (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x143b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1440
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x046e 9a +st3 -> (1,0x41cb) X2942
        DB 0c6h, 006h, 056h, 08ch                      ; 0x144c
        DB 000h                                        ; 0x1450
        CALL    FAR PTR RELEASECAPTURE            ; 0x0478 9a +st3 -> USER.19 RELEASECAPTURE
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1456
FN145a:
@Op35_145a$qnv:                          ; = FN145A (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x145a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1460
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x048d 9a +st3 -> (1,0x41cb) X2942
        DB 0c6h, 006h, 055h, 08ch, 000h                ; 0x146b
        DB 0c6h, 006h, 054h, 08ch, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x1470
FN1479:
@Op35_1479$qnv:                          ; = FN1479 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1479
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x1480
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x04ad 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 0a1h, 07eh, 037h, 066h                ; 0x148b
        DB 089h, 046h, 0fah, 066h, 08bh, 046h, 006h, 066h, 0a3h, 07eh, 037h, 08bh, 056h, 0fch, 08bh, 046h ; 0x1490
        DB 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x14a0
FN14a8:
@Op35_14a8$qnv:                          ; = FN14A8 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x14a8
        DB 08eh, 0d8h, 0b8h, 012h, 000h                ; 0x14b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x04dc 9a +st3 -> (1,0x41cb) X2942
        DB 016h, 08dh, 046h, 0ech, 050h, 06ah          ; 0x14ba
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 001h    ; 0x14c0
        CALL    FAR PTR PEEKMESSAGE               ; 0x04ee 9a +st3 -> USER.109 PEEKMESSAGE
        DB 00bh, 0c0h, 074h, 04ah                      ; 0x14cc
        DB 081h, 07eh, 0eeh, 000h, 001h, 072h, 010h, 081h, 07eh, 0eeh, 008h, 001h, 077h, 009h, 081h, 07eh ; 0x14d0
        DB 0eeh, 001h, 001h, 074h, 002h, 0ebh, 033h, 066h, 083h, 03eh, 07eh, 037h, 000h, 074h, 00eh, 016h ; 0x14e0
        DB 08dh, 046h, 0ech, 050h, 0ffh, 01eh, 07eh, 037h, 083h, 0c4h, 004h, 0ebh, 014h, 016h, 08dh, 046h ; 0x14f0
        DB 0ech, 050h                                  ; 0x1500
        CALL    FAR PTR TRANSLATEMESSAGE          ; 0x0529 9a +st3 -> USER.113 TRANSLATEMESSAGE
        DB 016h, 08dh, 046h, 0ech, 050h                ; 0x1507
        CALL    FAR PTR DISPATCHMESSAGE           ; 0x0533 9a +st3 -> USER.114 DISPATCHMESSAGE
        DB 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 08dh, 066h, 0feh, 01fh ; 0x1511
        DB 05dh, 04dh, 0cbh                            ; 0x1520
FN1523:
@Op35_1523$qnv:                          ; = FN1523 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1523
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0556 9a +st3 -> (1,0x41cb) X2942
        DB 080h, 03eh, 056h, 08ch, 000h, 074h, 008h, 00eh, 0e8h, 069h, 0ffh, 01fh ; 0x1534; e8 -> 0x14a8 intra-cell
        DB 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x1540

SEG35C  ENDS
        END
