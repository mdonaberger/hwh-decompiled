; UF921565.ASM - UNLOCK.EXE ord-35 cell [0x0f92,0x1565) (1491 B of 7218; seg 35 gid 0x1110, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 a3f42b50e592267ff9b984ce5332e5d8 fixups 45 span 1491 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x74, (11,*) x3, (12,*) x11, (17,*) x3, (18,*) x8, (19,*) x1, (20,*) x7, (21,*) x3, (22,*) x7, (25,*) x2, (29,*) x8, (36,*) x1, (37,*) x3, (38,*) x10, (39,*) x1, (4,*) x1, (6,*) x1, (8,*) x6, (IMP,*) x73 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op35_* set (x20)); IMP:x73 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 14 self 9a far-call seats: FIXUPPs LANDED by ext35fix.py (readout 025; the fold law defeated the EMITTED route - G1-plus5 0-B + BandDrift43-117 - and every explicit loc3 form at a 9a prebyte; the landing rides the TLINK /f inhibitor + the fd02 disp16=+1 compensation); st5 x5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG35C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3D pad was - between the SEG34C cells and the SEG36C cells; ticket 001-exe-w10a, the S43PB3D retirement - SEG35C was its only coverage since the W-8 split; DEF ordinal 35 by first appearance); WORD SEGDEF at the 0x0f92 start; mints 8 (the relay mint law: every walked fn start of this side; the EXT43 @Op35_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell STARTS at a split-law point (the oversized fn continues from 0x0f92; DB-verbatim; per-side split table - the relay law).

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
        EXTRN   @Op35_167c$qnv:FAR
        EXTRN   @Op35_1c14$qnv:FAR
        EXTRN   @Op35_1b7b$qnv:FAR
        EXTRN   @Op35_1808$qnv:FAR

        PUBLIC  @Op35_1354$qnv
        PUBLIC  @Op35_13b8$qnv
        PUBLIC  @Op35_13f3$qnv
        PUBLIC  @Op35_1412$qnv
        PUBLIC  @Op35_1431$qnv
        PUBLIC  @Op35_1460$qnv
        PUBLIC  @Op35_14db$qnv
        PUBLIC  @Op35_1501$qnv

SEG35C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG35C

        DB 075h, 05fh, 083h, 07eh, 006h, 001h, 075h, 059h ; 0x0f92
        CALL    FAR PTR GETMESSAGEPOS             ; 0x0009 9a +st3 -> USER.119 GETMESSAGEPOS
        DB 066h                                        ; 0x0f9f
        DB 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 089h, 046h, 006h, 08bh, 046h, 006h, 089h ; 0x0fa0
        DB 046h, 0e8h, 066h, 08bh, 046h, 006h, 066h, 0c1h, 0e8h, 010h, 089h, 046h, 0e6h, 056h, 016h, 08dh ; 0x0fb0; e8 -> 0x-64e6 cross-cell; e8 -> 0x-6735 cross-cell
        DB 046h, 0f4h, 050h, 00eh, 0e8h, 06ah, 0fbh, 083h, 0c4h, 006h, 016h, 08dh, 046h, 0e6h, 050h ; 0x0fc0; e8 -> 0x0b31 cross-cell
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x003e 9a +st3 -> (35,0x167c) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_167c$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 083h, 0c4h, 004h, 066h, 0ffh, 076h, 0e6h    ; 0x0fd4
        CALL    FAR PTR @Op12_00aa$qnv            ; 0x004a 9a +st3 -> (12,0x00aa) X2942
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0f4h, 050h, 00eh, 0e8h, 0ach, 0fbh, 083h, 0c4h, 004h, 0c6h ; 0x0fe0; e8 -> 0x0b98 cross-cell
        DB 046h, 0cbh, 000h, 0e9h, 0ech, 002h, 083h, 03eh, 00ah, 02dh, 000h, 074h, 01ah, 0ffh, 036h, 00ah ; 0x0ff0
        DB 02dh, 068h, 00fh, 004h, 06ah, 000h, 066h, 06ah, 000h ; 0x1000
        CALL    FAR PTR SENDMESSAGE               ; 0x0078 9a +st3 -> USER.111 SENDMESSAGE
        DB 0c7h, 006h                                  ; 0x100e
        DB 00ah, 02dh, 000h, 000h, 0e9h, 0aeh, 000h, 081h, 0ffh, 001h, 002h, 075h, 008h, 0c7h, 006h, 03ah ; 0x1010
        DB 083h, 001h, 000h, 0ebh, 004h, 0ffh, 006h, 03ah, 083h, 056h ; 0x1020
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0099 9a +st3 -> (35,0x13b8) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_13b8$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 083h                                        ; 0x102f
        DB 0c4h, 002h, 00ah, 0c0h, 00fh, 084h, 08dh, 000h, 08bh, 046h, 006h, 089h, 046h, 0e8h, 066h, 08bh ; 0x1030; e8 -> 0x-645a cross-cell
        DB 046h, 006h, 066h, 0c1h, 0e8h, 010h, 089h, 046h, 0e6h ; 0x1040; e8 -> 0x-66a9 cross-cell
        CALL    FAR PTR GETMESSAGETIME            ; 0x00b8 9a +st3 -> USER.120 GETMESSAGETIME
        DB 066h, 0c1h                                  ; 0x104e
        DB 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 089h, 046h, 0f0h, 066h, 0ffh, 076h, 0f0h ; 0x1050
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x00ce 9a +st3 -> (35,0x1808) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_1808$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 083h, 0c4h, 004h, 089h, 056h, 0eeh, 089h, 046h, 0ech, 0ffh, 076h, 00ah ; 0x1064
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x00df 9a +st3 -> (35,0x1b7b) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_1b7b$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 083h, 0c4h, 002h, 089h, 046h, 0eah, 056h, 016h, 08dh, 046h, 0f4h ; 0x1075
        DB 050h, 00eh, 0e8h, 0ach, 0fah, 083h, 0c4h, 006h, 016h, 08dh, 046h, 0e6h, 050h, 0ffh, 036h, 08eh ; 0x1080; e8 -> 0x0b31 cross-cell
        DB 00dh, 0ffh, 036h, 08ch, 00dh                ; 0x1090
        CALL    FAR PTR @Op20_1192$qnv                 ; 0x1095 9a +st3 -> (20,0x1192) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 036h, 03ah          ; 0x109a
        DB 083h, 0ffh, 076h, 0eah, 066h, 0ffh, 076h, 0ech, 066h, 0ffh, 076h, 0e6h ; 0x10a0
        CALL    FAR PTR @Op12_00e8$qnv            ; 0x011b 9a +st3 -> (12,0x00e8) X2942
        DB 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0f4h, 050h, 00eh, 0e8h, 0dbh, 0fah, 083h, 0c4h, 004h ; 0x10b1; e8 -> 0x0b98 cross-cell
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x012f 9a +st3 -> (35,0x13f3) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_13f3$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 0c6h, 046h, 0cbh, 000h, 0e9h, 016h, 002h    ; 0x10c5
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x013b 9a +st3 -> (35,0x1412) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_1412$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 0c6h, 046h, 0cbh, 000h, 0e9h, 00ah, 002h, 08bh, 05eh, 00ah, 083h, 0ebh, 021h, 083h, 0fbh ; 0x10d1
        DB 00dh, 077h, 046h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 02ah, 013h, 0c7h, 046h, 00ah, 008h, 001h, 0ebh ; 0x10e0
        DB 03fh, 0c7h, 046h, 00ah, 009h, 001h, 0ebh, 038h, 0c7h, 046h, 00ah, 006h, 001h, 0ebh, 031h, 0c7h ; 0x10f0
        DB 046h, 00ah, 007h, 001h, 0ebh, 02ah, 0c7h, 046h, 00ah, 004h, 001h, 0ebh, 023h, 0c7h, 046h, 00ah ; 0x1100
        DB 005h, 001h, 0ebh, 01ch, 0c7h, 046h, 00ah, 002h, 001h, 0ebh, 015h, 0c7h, 046h, 00ah, 003h, 001h ; 0x1110
        DB 0ebh, 00eh, 0c7h, 046h, 00ah, 001h, 001h, 0ebh, 007h, 0c6h, 046h, 0cbh, 000h, 0e9h, 0b2h, 001h ; 0x1120
        DB 0ebh, 00eh, 066h, 0f7h, 046h, 006h, 000h, 000h, 000h, 080h, 074h, 002h, 0ebh, 03fh, 0ebh, 000h ; 0x1130
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x01af 9a +st3 -> (35,0x1c14) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_1c14$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 089h, 046h, 0eah, 056h, 016h, 08dh, 046h, 0f4h, 050h, 00eh, 0e8h ; 0x1145; e8 -> 0x0b31 cross-cell
        DB 0dfh, 0f9h, 083h, 0c4h, 006h, 083h, 07eh, 006h, 001h, 076h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x1150
        DB 033h, 0c0h, 050h, 0ffh, 076h, 0eah, 0ffh, 076h, 00ah ; 0x1160
        CALL    FAR PTR @Op12_0134$qnv            ; 0x01d8 9a +st3 -> (12,0x0134) X2942
        DB 083h, 0c4h                                  ; 0x116e
        DB 006h, 016h, 08dh, 046h, 0f4h, 050h, 00eh, 0e8h, 01eh, 0fah, 083h, 0c4h, 004h, 0c6h, 046h, 0cbh ; 0x1170; e8 -> 0x0b98 cross-cell
        DB 000h, 0e9h, 05eh, 001h, 083h, 07eh, 006h, 000h, 074h, 04ah, 066h, 08bh, 046h, 006h, 066h, 0c1h ; 0x1180
        DB 0e8h, 010h, 03dh, 009h, 000h, 075h, 00dh, 0ffh, 076h, 00ah ; 0x1190; e8 -> 0x4ea3 cross-cell
        CALL    FAR PTR @Op17_106e$qnv            ; 0x0209 9a +st3 -> (17,0x106e) X2942
        DB 083h                                        ; 0x119f
        DB 0c4h, 002h, 0ebh, 02eh, 066h, 08bh, 046h, 006h, 066h, 0c1h, 0e8h, 010h, 03dh, 007h, 000h, 075h ; 0x11a0; e8 -> 0x4ebd cross-cell
        DB 008h, 08bh, 046h, 006h, 0a3h, 00ah, 02dh, 0ebh, 019h, 066h, 08bh, 046h, 006h, 066h, 0c1h, 0e8h ; 0x11b0; e8 -> 0x4ed2 cross-cell
        DB 010h, 03dh, 008h, 000h, 075h, 00ch, 0c7h, 006h, 00ah, 02dh, 000h, 000h, 056h ; 0x11c0
        CALL    FAR PTR SETFOCUS                  ; 0x023c 9a +st3 -> USER.22 SETFOCUS
        DB 0ebh, 041h, 066h, 08bh, 046h, 006h, 066h, 0c1h, 0e8h, 010h, 00bh, 0c0h, 075h, 015h ; 0x11d2; e8 -> 0x1ced cross-cell
        DB 066h, 00fh, 0b7h, 046h, 00ah, 066h, 050h    ; 0x11e0
        CALL    FAR PTR @Op22_0885$qnv            ; 0x0256 9a +st3 -> (22,0x0885) X2942
        DB 083h, 0c4h, 004h, 0c6h                      ; 0x11ec
        DB 046h, 0cbh, 000h, 0ebh, 020h, 066h, 08bh, 046h, 006h, 066h, 0c1h, 0e8h, 010h, 03dh, 001h, 000h ; 0x11f0; e8 -> 0x4f0e cross-cell
        DB 075h, 013h, 066h, 00fh, 0b7h, 046h, 00ah, 066h, 050h ; 0x1200
        CALL    FAR PTR @Op22_0885$qnv            ; 0x0278 9a +st3 -> (22,0x0885) X2942
        DB 083h, 0c4h                                  ; 0x120e
        DB 004h, 0c6h, 046h, 0cbh, 000h, 0e9h, 0cah, 000h, 066h, 08bh, 046h, 006h, 066h, 0c1h, 0e8h, 010h ; 0x1210; e8 -> 0x6231 cross-cell
        DB 050h, 06ah, 0f4h                            ; 0x1220
        CALL    FAR PTR GETWINDOWWORD             ; 0x0292 9a +st3 -> USER.133 GETWINDOWWORD
        DB 089h, 046h, 0d6h, 08bh, 05eh, 00ah, 083h, 0fbh ; 0x1228
        DB 007h, 077h, 055h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 01ah, 013h, 06ah, 000h, 06ah, 003h, 066h, 06ah ; 0x1230
        DB 0ffh, 0ebh, 038h, 06ah, 000h, 06ah, 003h, 066h, 06ah, 001h, 0ebh, 02fh, 06ah, 000h, 06ah, 004h ; 0x1240
        DB 066h, 06ah, 0ffh, 0ebh, 026h, 06ah, 000h, 06ah, 004h, 066h, 06ah, 001h, 0ebh, 01dh, 06ah, 001h ; 0x1250
        DB 06ah, 000h, 066h, 06ah, 000h, 0ebh, 014h, 06ah, 002h, 06ah, 000h, 066h, 06ah, 000h, 0ebh, 00bh ; 0x1260
        DB 06ah, 001h, 06ah, 002h, 066h, 00fh, 0b7h, 046h, 006h, 066h, 050h, 0ffh, 076h, 0d6h ; 0x1270
        CALL    FAR PTR @Op17_1b62$qnv            ; 0x02ed 9a +st3 -> (17,0x1b62) X2942
        DB 083h, 0c4h, 00ah, 0ebh, 000h, 0ebh, 058h    ; 0x1283
        CALL    FAR PTR @Op29_0e8c$qnv            ; 0x02f9 9a +st3 -> (29,0x0e8c) X2942
        DB 066h                                        ; 0x128f
        DB 098h, 066h, 089h, 046h, 0cch, 0c6h, 046h, 0cbh, 000h, 0ebh, 047h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1290
        DB 006h, 0ffh, 076h, 00ah                      ; 0x12a0
        CALL    FAR PTR @Op29_0f9b$qnv            ; 0x0313 9a +st3 -> (29,0x0f9b) X2942
        DB 083h, 0c4h, 006h, 066h, 098h, 066h, 089h    ; 0x12a9
        DB 046h, 0cch, 0c6h, 046h, 0cbh, 000h, 0ebh, 02ah ; 0x12b0
        CALL    FAR PTR @Op29_1157$qnv            ; 0x0327 9a +st3 -> (29,0x1157) X2942
        DB 066h, 098h, 066h                            ; 0x12bd
        DB 089h, 046h, 0cch, 0c6h, 046h, 0cbh, 000h, 0ebh, 019h, 03bh, 03eh, 002h, 019h, 075h, 011h ; 0x12c0
        CALL    FAR PTR @Op29_09be$qnv            ; 0x033e 9a +st3 -> (29,0x09be) X2942
        DB 066h, 0c7h, 046h, 0cch, 001h, 000h, 000h, 000h, 0c6h, 046h, 0cbh, 000h ; 0x12d4
        DB 0ebh, 000h, 016h, 08dh, 046h, 082h, 050h    ; 0x12e0
        CALL    FAR PTR @Op8_0105$qnv             ; 0x0356 9a +st3 -> (8,0x0105) X2942
        DB 083h, 0c4h, 004h, 080h                      ; 0x12ec
        DB 07eh, 0cbh, 000h, 074h, 014h, 056h, 057h, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h ; 0x12f0
        CALL    FAR PTR DEFWINDOWPROC             ; 0x036d 9a +st3 -> USER.107 DEFWINDOWPROC
        DB 089h, 056h, 0ceh, 089h, 046h, 0cch, 08bh, 056h, 0ceh, 08bh, 046h, 0cch, 05fh ; 0x1303
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cah, 00ah, 000h, 03ah, 012h, 043h, 012h, 04ch, 012h ; 0x1310
        DB 055h, 012h, 070h, 012h, 088h, 012h, 05eh, 012h, 067h, 012h, 0f8h, 010h, 0ffh, 010h, 0f1h, 010h ; 0x1320
        DB 0eah, 010h, 014h, 011h, 006h, 011h, 01bh, 011h, 00dh, 011h, 029h, 011h, 029h, 011h, 029h, 011h ; 0x1330
        DB 029h, 011h, 029h, 011h, 022h, 011h, 00fh, 00dh, 074h, 00fh, 017h, 00fh, 0c9h, 012h, 038h, 00fh ; 0x1340
        DB 0c9h, 012h, 030h, 00dh                      ; 0x1350
FN1354:
@Op35_1354$qnv:                          ; = FN1354 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1354
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03cf 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 07eh, 006h, 06ah, 000h    ; 0x1365
        CALL    FAR PTR GETDC                     ; 0x03db 9a +st3 -> USER.66 GETDC
        DB 08bh, 0f0h, 00bh, 0ffh, 074h, 01ah, 056h    ; 0x1371
        CALL    FAR PTR GETSYSTEMPALETTEUSE       ; 0x03e7 9a +st3 -> GDI.374 GETSYSTEMPALETTEUSE
        DB 03dh, 001h, 000h                            ; 0x137d
        DB 075h, 00fh, 056h, 06ah, 002h                ; 0x1380
        CALL    FAR PTR SETSYSTEMPALETTEUSE       ; 0x03f4 9a +st3 -> GDI.373 SETSYSTEMPALETTEUSE
        DB 0c6h, 006h, 00ch, 02dh, 001h, 0ebh          ; 0x138a
        DB 018h, 00bh, 0ffh, 075h, 014h, 080h, 03eh, 00ch, 02dh, 000h, 074h, 00dh, 056h, 06ah, 001h ; 0x1390
        CALL    FAR PTR SETSYSTEMPALETTEUSE       ; 0x040e 9a +st3 -> GDI.373 SETSYSTEMPALETTEUSE
        DB 0c6h, 006h, 00ch, 02dh, 000h, 06ah, 000h, 056h ; 0x13a4
        CALL    FAR PTR RELEASEDC                 ; 0x041b 9a +st3 -> USER.68 RELEASEDC
        DB 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh, 000h    ; 0x13b1
FN13b8:
@Op35_13b8$qnv:                          ; = FN13B8 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x13b8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x13c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0433 9a +st3 -> (1,0x41cb) X2942
        DB 0c6h, 006h, 03ch, 083h, 001h, 080h, 03eh    ; 0x13c9
        DB 03eh, 083h, 000h, 075h, 018h, 0c6h, 006h, 03dh, 083h, 001h, 0ffh, 076h, 006h ; 0x13d0
        CALL    FAR PTR SETCAPTURE                ; 0x044c 9a +st3 -> USER.18 SETCAPTURE
        DB 0c6h, 006h, 03eh, 083h, 001h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh ; 0x13e2
        DB 05dh, 04dh, 0cbh                            ; 0x13f0
FN13f3:
@Op35_13f3$qnv:                          ; = FN13F3 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x13f3
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x046e 9a +st3 -> (1,0x41cb) X2942
        DB 0c6h, 006h, 03eh, 083h, 000h                ; 0x1404
        CALL    FAR PTR RELEASECAPTURE            ; 0x0478 9a +st3 -> USER.19 RELEASECAPTURE
        DB 01fh, 05dh                                  ; 0x140e
        DB 04dh, 0cbh                                  ; 0x1410
FN1412:
@Op35_1412$qnv:                          ; = FN1412 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1412
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x048d 9a +st3 -> (1,0x41cb) X2942
        DB 0c6h, 006h, 03dh, 083h, 000h, 0c6h, 006h, 03ch, 083h, 000h, 01fh, 05dh, 04dh ; 0x1423
        DB 0cbh                                        ; 0x1430
FN1431:
@Op35_1431$qnv:                          ; = FN1431 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1431
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x04ad 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 0a1h, 090h, 02fh, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 006h, 066h ; 0x1443
        DB 0a3h, 090h, 02fh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1450
FN1460:
@Op35_1460$qnv:                          ; = FN1460 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 012h, 000h ; 0x1460
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x04dc 9a +st3 -> (1,0x41cb) X2942
        DB 016h, 08dh, 046h, 0ech, 050h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 001h ; 0x1472
        CALL    FAR PTR PEEKMESSAGE               ; 0x04ee 9a +st3 -> USER.109 PEEKMESSAGE
        DB 00bh, 0c0h, 074h, 04ah, 081h, 07eh, 0eeh, 000h, 001h, 072h, 010h, 081h ; 0x1484
        DB 07eh, 0eeh, 008h, 001h, 077h, 009h, 081h, 07eh, 0eeh, 001h, 001h, 074h, 002h, 0ebh, 033h, 066h ; 0x1490
        DB 083h, 03eh, 090h, 02fh, 000h, 074h, 00eh, 016h, 08dh, 046h, 0ech, 050h, 0ffh, 01eh, 090h, 02fh ; 0x14a0
        DB 083h, 0c4h, 004h, 0ebh, 014h, 016h, 08dh, 046h, 0ech, 050h ; 0x14b0
        CALL    FAR PTR TRANSLATEMESSAGE          ; 0x0529 9a +st3 -> USER.113 TRANSLATEMESSAGE
        DB 016h                                        ; 0x14bf
        DB 08dh, 046h, 0ech, 050h                      ; 0x14c0
        CALL    FAR PTR DISPATCHMESSAGE           ; 0x0533 9a +st3 -> USER.114 DISPATCHMESSAGE
        DB 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh    ; 0x14c9
        DB 04dh, 0cbh, 0b0h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x14d0
FN14db:
@Op35_14db$qnv:                          ; = FN14DB (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x14db
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x14e0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0556 9a +st3 -> (1,0x41cb) X2942
        DB 080h, 03eh, 03eh, 083h                      ; 0x14ec
        DB 000h, 074h, 008h, 00eh, 0e8h, 069h, 0ffh, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh ; 0x14f0; e8 -> 0x1460 intra-cell
        DB 0cbh                                        ; 0x1500
FN1501:
@Op35_1501$qnv:                          ; = FN1501 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h ; 0x1501
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x057d 9a +st3 -> (1,0x41cb) X2942
        DB 016h, 08dh, 046h, 0eah, 050h, 06ah, 000h, 068h, 001h, 002h, 068h, 001h, 002h ; 0x1513
        DB 06ah, 002h                                  ; 0x1520
        CALL    FAR PTR PEEKMESSAGE               ; 0x0591 9a +st3 -> USER.109 PEEKMESSAGE
        DB 088h, 046h, 0fdh, 080h, 07eh, 0fdh, 000h, 074h, 01ah ; 0x1527
        DB 0c4h, 05eh, 006h, 08bh, 046h, 0f0h, 026h, 089h, 047h, 002h, 066h, 08bh, 046h, 0f0h, 066h, 0c1h ; 0x1530
        DB 0e8h, 010h, 0c4h, 05eh, 006h, 026h, 089h, 007h, 0ebh, 011h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x1540; e8 -> 0x-26ad cross-cell
        DB 002h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 000h, 000h, 08ah, 046h, 0fdh, 08dh, 066h ; 0x1550
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x1560

SEG35C  ENDS
        END
