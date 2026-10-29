; H00006C2.ASM - HH16.EXE ord-39 cell [0x0000,0x06c2) (1730 B of 2879; seg 39 gid 0x1130, relay band; the H-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 2,879 / UNLOCK 2,879
;         (delta +0); fn counts 21/21 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 52/52 records; the
;         size difference is a per-ord shift staircase of 2 localized step
;         events -54@0x04aa +54@0x0559; masked non-fixup twin delta 452 B
;         in [[33, 39], [84, 115], [140, 166], [213, 215], [249, 251],
;         [327, 329], [363, 365], [406, 408], [442, 444], [485, 496],
;         [511, 513], [549, 551], [561, 595], [606, 608], [621, 643],
;         [653, 655], [676, 701], [711, 734], [743, 752], [761, 770],
;         [779, 788], [797, 806], [815, 824], [833, 842], [851, 860],
;         [869, 878], [887, 896], [905, 914], [923, 932], [941, 950],
;         [959, 968], [977, 986], [995, 1004], [1013, 1022], [1031, 1051],
;         [1061, 1063], [1071, 1073], [1087, 1089], [1116, 1176], [1184,
;         1369], [1380, 1391], [1421, 1423], [1445, 1451], [1465, 1467],
;         [1475, 1477], [1494, 1520], [1528, 1530], [1538, 1540], [1593,
;         1595], [1604, 1610], [1619, 1625], [1634, 1640], [1649, 1655],
;         [1664, 1670], [1679, 1685], [1694, 1700], [1709, 1715], [1724,
;         1726], [1752, 1754], [1771, 1780], [1801, 1809], [1823, 1858],
;         [1866, 1868], [1876, 1878], [1935, 1937], [1946, 1948], [1993,
;         1999], [2021, 2023], [2031, 2033], [2092, 2094], [2130, 2132],
;         [2168, 2200], [2215, 2217], [2229, 2244], [2328, 2330], [2457,
;         2459], [2531, 2533], [2545, 2547], [2600, 2602], [2652, 2654],
;         [2680, 2686], [2694, 2696], [2738, 2744], [2752, 2754], [2796,
;         2815], [2829, 2831], [2848, 2861]] clusters.
; ord-39 SPEC NOTE (ticket 003-exe-f1-39, the atlas-gap twin): len delta +0 - the shift staircase is ONE local canceling pair (-54@0x04aa +54@0x0559, sum +0; assert-locked) - a LOCAL reorder inside one fn; everywhere else the twins are byte-aligned in place and differ in content only (masked non-fixup clusters above); fn starts 21/21 EQUAL (all class 1E) - the lightest mint load of the relay band (21 shared + 0/0 per-side); all 52 st3 sites cross-seg; IMP rows ride the landed @OpIMP umbrellas (@OpIMP_0002/@OpIMP_0003).
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 21/21 EQUAL count, span tables per binary (H fn 2,471 B + runs 408; U fn 2,471 B + runs 408; checksum-true both); fixups 52 H / 52 U; by-stype H st3 52; U st3 52. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 bd3d24903d7ae453138fcfd074743863 fixups 30 span 1730 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x23, (17,*) x3, (22,*) x1, (29,*) x2, (37,*) x1, (IMP,*) x22 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op39_* set (x2)); IMP:x22 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 003-exe-f1-39): TASM /ml /t; SEG39C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB4 pad was - between the SEG38C chain's last cell (H23C1674) and the SEG40C chain's first cell (H000006A); ticket 003-exe-f1-39, the S43PB4 retirement - SEG39C was its only coverage (the twin row); DEF ordinal 39 by first appearance); WORD SEGDEF at the 0x0000 start; mints 8 (the relay mint law: every walked fn start of this side; the EXT43 @Op39_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-f1-39, org run 20261027-1100, lane ExeF1a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   FREELIBRARY:FAR
        EXTRN   GETPRIVATEPROFILEINT:FAR
        EXTRN   GETPROCADDRESS:FAR
        EXTRN   LOADLIBRARY:FAR
        EXTRN   MESSAGEBOX:FAR
        EXTRN   REGISTERWINDOWMESSAGE:FAR
        EXTRN   SETERRORMODE:FAR

        EXTRN   @Op1_14f8$qnv:FAR
        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_04ae$qnv:FAR
        EXTRN   @Op29_0e17$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op39_0000$qnv
        PUBLIC  @Op39_0041$qnv
        PUBLIC  @Op39_0079$qnv
        PUBLIC  @Op39_00aa$qnv
        PUBLIC  @Op39_020e$qnv
        PUBLIC  @Op39_0449$qnv
        PUBLIC  @Op39_0577$qnv
        PUBLIC  @Op39_061d$qnv

SEG39C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG39C

FN0000:
@Op39_0000$qnv:                          ; = FN0000 (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h, 001h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 0ffh, 076h, 006h, 016h, 08dh, 086h, 0feh, 0feh, 050h, 068h, 000h, 001h, 0ffh ; 0x0012
        DB 01eh, 0dch, 08dh, 0ffh, 036h, 04eh, 03ch, 016h, 08dh, 086h, 0feh, 0feh, 050h, 0ffh, 076h, 00ch ; 0x0020
        DB 0ffh, 076h, 00ah, 06ah, 000h                ; 0x0030
        CALL    FAR PTR MESSAGEBOX                ; 0x0036 9a +st3 -> USER.1 MESSAGEBOX
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh          ; 0x003a
        DB 0cbh                                        ; 0x0040
FN0041:
@Op39_0041$qnv:                          ; = FN0041 (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0041
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x004e 9a +st3 -> (1,0x41cb) X2942
        DB 083h, 03eh, 054h, 03ch, 000h, 074h, 01ch, 0ffh, 036h, 054h, 03ch, 0ffh, 01eh, 0c8h ; 0x0052
        DB 08dh, 0ffh, 036h, 054h, 03ch, 0ffh, 01eh, 0c4h, 08dh, 0c7h, 006h, 054h, 03ch, 000h, 000h, 0c7h ; 0x0060
        DB 006h, 04ah, 03ch, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0070
FN0079:
@Op39_0079$qnv:                          ; = FN0079 (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0079
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0080
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0086 9a +st3 -> (1,0x41cb) X2942
        DB 083h, 03eh, 054h, 03ch, 000h, 074h          ; 0x008a
        DB 015h, 083h, 03eh, 048h, 03ch, 000h, 075h, 00eh, 0c7h, 006h, 048h, 03ch, 001h, 000h, 0ffh, 036h ; 0x0090
        DB 054h, 03ch, 0ffh, 01eh, 0c8h, 08dh, 01fh, 05dh, 04dh, 0cbh ; 0x00a0
FN00aa:
@Op39_00aa$qnv:                          ; = FN00AA (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x00aa
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 070h, 000h    ; 0x00b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00b8 9a +st3 -> (1,0x41cb) X2942
        DB 0c6h, 046h, 08eh, 05fh                      ; 0x00bc
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 08fh, 050h ; 0x00c0
        CALL    FAR PTR @Op1_156c$qnv             ; 0x00cc 9a +st3 -> (1,0x156c) X2942
        DB 083h, 0c4h, 008h, 0ffh, 036h, 0bch, 08dh, 016h, 08dh, 046h, 08eh, 050h ; 0x00d0
        CALL    FAR PTR GETPROCADDRESS            ; 0x00dd 9a +st3 -> KERNEL.50 GETPROCADDRESS
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 02dh, 066h, 00fh ; 0x00e1
        DB 0bfh, 046h, 0fah, 066h, 089h, 046h, 0f6h, 0ffh, 036h, 0beh, 08dh, 016h, 08dh, 046h, 08eh, 050h ; 0x00f0
        CALL    FAR PTR GETPROCADDRESS            ; 0x0101 9a +st3 -> KERNEL.50 GETPROCADDRESS
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x0105
        DB 075h, 009h, 066h, 00fh, 0bfh, 046h, 0fah, 066h, 089h, 046h, 0f6h, 06ah, 040h, 016h, 08dh, 046h ; 0x0110
        DB 08eh, 050h                                  ; 0x0120
        CALL    FAR PTR @Op1_14f8$qnv             ; 0x0123 9a +st3 -> (1,0x14f8) X2942
        DB 083h, 0c4h, 006h, 089h, 056h, 0f4h, 089h, 046h, 0f2h ; 0x0127
        DB 066h, 083h, 07eh, 0f2h, 000h, 074h, 056h, 0c4h, 05eh, 0f2h, 026h, 0c6h, 007h, 000h, 066h, 083h ; 0x0130
        DB 07eh, 0fah, 000h, 075h, 048h, 0ffh, 036h, 0bch, 08dh, 016h, 08dh, 046h, 08eh, 050h ; 0x0140
        CALL    FAR PTR GETPROCADDRESS            ; 0x014f 9a +st3 -> KERNEL.50 GETPROCADDRESS
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 02dh ; 0x0153
        DB 066h, 00fh, 0bfh, 046h, 0fah, 066h, 089h, 046h, 0f6h, 0ffh, 036h, 0beh, 08dh, 016h, 08dh, 046h ; 0x0160
        DB 08eh, 050h                                  ; 0x0170
        CALL    FAR PTR GETPROCADDRESS            ; 0x0173 9a +st3 -> KERNEL.50 GETPROCADDRESS
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x0177
        DB 0fah, 000h, 075h, 009h, 066h, 00fh, 0bfh, 046h, 0fah, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh ; 0x0180
        DB 0fah, 000h, 075h, 048h, 0ffh, 036h, 0bch, 08dh, 016h, 08dh, 046h, 08fh, 050h ; 0x0190
        CALL    FAR PTR GETPROCADDRESS            ; 0x019e 9a +st3 -> KERNEL.50 GETPROCADDRESS
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 02dh, 066h ; 0x01a2
        DB 00fh, 0bfh, 046h, 0fah, 066h, 089h, 046h, 0f6h, 0ffh, 036h, 0beh, 08dh, 016h, 08dh, 046h, 08fh ; 0x01b0
        DB 050h                                        ; 0x01c0
        CALL    FAR PTR GETPROCADDRESS            ; 0x01c2 9a +st3 -> KERNEL.50 GETPROCADDRESS
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah ; 0x01c6
        DB 000h, 075h, 009h, 066h, 00fh, 0bfh, 046h, 0fah, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0fah ; 0x01d0
        DB 000h, 075h, 01eh, 083h, 03eh, 05ah, 03ch, 000h, 075h, 017h, 06ah, 000h, 01eh, 068h, 07ch, 03ch ; 0x01e0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 06ah, 000h ; 0x01f0
        CALL    FAR PTR MESSAGEBOX                ; 0x01f9 9a +st3 -> USER.1 MESSAGEBOX
        DB 0ffh, 006h, 05ah                            ; 0x01fd
        DB 03ch, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0200
FN020e:
@Op39_020e$qnv:                          ; = FN020E (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x020e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0210
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x021c 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 033h, 0f6h, 083h, 03eh, 044h, 03ch, 000h, 074h, 003h, 0e9h, 011h, 002h, 08bh, 046h, 006h ; 0x0220
        DB 0a3h, 04eh, 03ch, 01eh, 068h, 09ah, 03ch    ; 0x0230
        CALL    FAR PTR REGISTERWINDOWMESSAGE     ; 0x0238 9a +st3 -> USER.118 REGISTERWINDOWMESSAGE
        DB 0a3h, 04ch, 03ch, 0c7h                      ; 0x023c
        DB 006h, 04ah, 03ch, 000h, 000h, 01eh, 068h, 0a9h, 03ch, 01eh, 068h, 0b3h, 03ch, 06ah, 064h, 01eh ; 0x0240
        DB 068h, 0bch, 03ch                            ; 0x0250
        CALL    FAR PTR GETPRIVATEPROFILEINT      ; 0x0254 9a +st3 -> KERNEL.127 GETPRIVATEPROFILEINT
        DB 066h, 00fh, 0b7h, 0c0h, 066h, 0a3h, 056h, 03ch ; 0x0258
        DB 068h, 000h, 080h                            ; 0x0260
        CALL    FAR PTR SETERRORMODE              ; 0x0264 9a +st3 -> KERNEL.107 SETERRORMODE
        DB 089h, 046h, 0fch, 01eh, 068h, 0c9h, 03ch    ; 0x0268
        CALL    FAR PTR LOADLIBRARY               ; 0x0270 9a +st3 -> KERNEL.95 LOADLIBRARY
        DB 0a3h, 0bch, 08dh, 01eh, 068h, 0d3h, 03ch    ; 0x0274
        CALL    FAR PTR LOADLIBRARY               ; 0x027c 9a +st3 -> KERNEL.95 LOADLIBRARY
        DB 0a3h, 0beh, 08dh, 0ffh, 076h, 0fch          ; 0x0280
        CALL    FAR PTR SETERRORMODE              ; 0x0287 9a +st3 -> KERNEL.107 SETERRORMODE
        DB 083h, 03eh, 0bch, 08dh, 020h                ; 0x028b
        DB 00fh, 08eh, 078h, 001h, 066h, 068h, 000h, 020h, 000h, 000h ; 0x0290
        CALL    FAR PTR @Op22_04ae$qnv            ; 0x029b 9a +st3 -> (22,0x04ae) X2942
        DB 083h                                        ; 0x029f
        DB 0c4h, 004h, 089h, 016h, 052h, 03ch, 0a3h, 050h, 03ch, 066h, 083h, 03eh, 050h, 03ch, 000h, 075h ; 0x02a0
        DB 014h, 0ffh, 036h, 0bch, 08dh                ; 0x02b0
        CALL    FAR PTR FREELIBRARY               ; 0x02b6 9a +st3 -> KERNEL.96 FREELIBRARY
        DB 0a1h, 044h, 03ch, 05eh, 08dh, 066h          ; 0x02ba
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 01eh, 050h, 03ch, 066h, 026h, 08bh, 007h, 066h, 0a3h, 0b8h ; 0x02c0
        DB 08dh, 0b8h, 001h, 000h, 0a3h, 046h, 03ch, 0a3h, 044h, 03ch, 01eh, 068h, 0deh, 03ch, 00eh, 0e8h ; 0x02d0; e8 -> 0x00aa intra-cell
        DB 0c8h, 0fdh, 083h, 0c4h, 004h, 089h, 016h, 0c2h, 08dh, 0a3h, 0c0h, 08dh, 01eh, 068h, 0eeh, 03ch ; 0x02e0
        DB 00eh, 0e8h, 0b6h, 0fdh, 083h, 0c4h, 004h, 089h, 016h, 0c6h, 08dh, 0a3h, 0c4h, 08dh, 01eh, 068h ; 0x02f0; e8 -> 0x00aa intra-cell
        DB 0feh, 03ch, 00eh, 0e8h, 0a4h, 0fdh, 083h, 0c4h, 004h, 089h, 016h, 0cah, 08dh, 0a3h, 0c8h, 08dh ; 0x0300; e8 -> 0x00aa intra-cell
        DB 01eh, 068h, 008h, 03dh, 00eh, 0e8h, 092h, 0fdh, 083h, 0c4h, 004h, 089h, 016h, 0d6h, 08dh, 0a3h ; 0x0310; e8 -> 0x00aa intra-cell
        DB 0d4h, 08dh, 01eh, 068h, 018h, 03dh, 00eh, 0e8h, 080h, 0fdh, 083h, 0c4h, 004h, 089h, 016h, 0dah ; 0x0320; e8 -> 0x00aa intra-cell
        DB 08dh, 0a3h, 0d8h, 08dh, 01eh, 068h, 025h, 03dh, 00eh, 0e8h, 06eh, 0fdh, 083h, 0c4h, 004h, 089h ; 0x0330; e8 -> 0x00aa intra-cell
        DB 016h, 0deh, 08dh, 0a3h, 0dch, 08dh, 01eh, 068h, 037h, 03dh, 00eh, 0e8h, 05ch, 0fdh, 083h, 0c4h ; 0x0340; e8 -> 0x00aa intra-cell
        DB 004h, 089h, 016h, 0ceh, 08dh, 0a3h, 0cch, 08dh, 01eh, 068h, 041h, 03dh, 00eh, 0e8h, 04ah, 0fdh ; 0x0350; e8 -> 0x00aa intra-cell
        DB 083h, 0c4h, 004h, 089h, 016h, 0d2h, 08dh, 0a3h, 0d0h, 08dh, 01eh, 068h, 04ch, 03dh, 00eh, 0e8h ; 0x0360; e8 -> 0x00aa intra-cell
        DB 038h, 0fdh, 083h, 0c4h, 004h, 089h, 016h, 0e2h, 08dh, 0a3h, 0e0h, 08dh, 01eh, 068h, 058h, 03dh ; 0x0370
        DB 00eh, 0e8h, 026h, 0fdh, 083h, 0c4h, 004h, 089h, 016h, 0e6h, 08dh, 0a3h, 0e4h, 08dh, 01eh, 068h ; 0x0380; e8 -> 0x00aa intra-cell
        DB 065h, 03dh, 00eh, 0e8h, 014h, 0fdh, 083h, 0c4h, 004h, 089h, 016h, 0eah, 08dh, 0a3h, 0e8h, 08dh ; 0x0390; e8 -> 0x00aa intra-cell
        DB 01eh, 068h, 076h, 03dh, 00eh, 0e8h, 002h, 0fdh, 083h, 0c4h, 004h, 089h, 016h, 0eeh, 08dh, 0a3h ; 0x03a0; e8 -> 0x00aa intra-cell
        DB 0ech, 08dh, 01eh, 068h, 085h, 03dh, 00eh, 0e8h, 0f0h, 0fch, 083h, 0c4h, 004h, 089h, 016h, 0f2h ; 0x03b0; e8 -> 0x00aa intra-cell
        DB 08dh, 0a3h, 0f0h, 08dh, 01eh, 068h, 093h, 03dh, 00eh, 0e8h, 0deh, 0fch, 083h, 0c4h, 004h, 089h ; 0x03c0; e8 -> 0x00aa intra-cell
        DB 016h, 0f6h, 08dh, 0a3h, 0f4h, 08dh, 01eh, 068h, 0a6h, 03dh, 00eh, 0e8h, 0cch, 0fch, 083h, 0c4h ; 0x03d0; e8 -> 0x00aa intra-cell
        DB 004h, 089h, 016h, 0fah, 08dh, 0a3h, 0f8h, 08dh, 01eh, 068h, 0b9h, 03dh, 00eh, 0e8h, 0bah, 0fch ; 0x03e0; e8 -> 0x00aa intra-cell
        DB 083h, 0c4h, 004h, 089h, 016h, 0feh, 08dh, 0a3h, 0fch, 08dh, 01eh, 068h, 0cch, 03dh, 00eh, 0e8h ; 0x03f0; e8 -> 0x00aa intra-cell
        DB 0a8h, 0fch, 083h, 0c4h, 004h, 089h, 016h, 002h, 08eh, 0a3h, 000h, 08eh, 083h, 03eh, 044h, 03ch ; 0x0400
        DB 000h, 074h, 02bh, 01eh, 068h, 054h, 03ch, 0ffh, 036h, 04eh, 03ch, 06ah, 0ffh, 066h, 06ah, 000h ; 0x0410
        DB 066h, 06ah, 000h, 0ffh, 01eh, 0c0h, 08dh, 08bh, 0f0h, 00bh, 0f6h, 074h, 011h, 01eh, 068h, 0dbh ; 0x0420
        DB 03dh, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 00eh, 0e8h, 0c5h, 0fbh, 083h, 0c4h, 008h, 0a1h, 044h ; 0x0430; e8 -> 0x0000 intra-cell
        DB 03ch, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0440
FN0449:
@Op39_0449$qnv:                          ; = FN0449 (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0449
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0450
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0456 9a +st3 -> (1,0x41cb) X2942
        DB 083h, 03eh, 054h, 03ch, 000h, 074h          ; 0x045a
        DB 01ch, 0ffh, 036h, 054h, 03ch, 0ffh, 01eh, 0c8h, 08dh, 0ffh, 036h, 054h, 03ch, 0ffh, 01eh, 0c4h ; 0x0460
        DB 08dh, 0c7h, 006h, 054h, 03ch, 000h, 000h, 0c7h, 006h, 04ah, 03ch, 000h, 000h, 083h, 03eh, 0beh ; 0x0470
        DB 08dh, 020h, 07eh, 009h, 0ffh, 036h, 0beh, 08dh ; 0x0480
        CALL    FAR PTR FREELIBRARY               ; 0x0489 9a +st3 -> KERNEL.96 FREELIBRARY
        DB 083h, 03eh, 0bch                            ; 0x048d
        DB 08dh, 020h, 07eh, 009h, 0ffh, 036h, 0bch, 08dh ; 0x0490
        CALL    FAR PTR FREELIBRARY               ; 0x0499 9a +st3 -> KERNEL.96 FREELIBRARY
        DB 033h, 0c0h, 0a3h                            ; 0x049d
        DB 0bch, 08dh, 0a3h, 0beh, 08dh, 066h, 0c7h, 006h, 0c0h, 08dh, 000h, 000h, 000h, 000h, 066h, 0c7h ; 0x04a0
        DB 006h, 0c4h, 08dh, 000h, 000h, 000h, 000h, 066h, 0c7h, 006h, 0c8h, 08dh, 000h, 000h, 000h, 000h ; 0x04b0
        DB 066h, 0c7h, 006h, 0cch, 08dh, 000h, 000h, 000h, 000h, 066h, 0c7h, 006h, 0d0h, 08dh, 000h, 000h ; 0x04c0
        DB 000h, 000h, 066h, 0c7h, 006h, 0d4h, 08dh, 000h, 000h, 000h, 000h, 066h, 0c7h, 006h, 0d8h, 08dh ; 0x04d0
        DB 000h, 000h, 000h, 000h, 066h, 0c7h, 006h, 0dch, 08dh, 000h, 000h, 000h, 000h, 066h, 0c7h, 006h ; 0x04e0
        DB 0e0h, 08dh, 000h, 000h, 000h, 000h, 066h, 0c7h, 006h, 0e4h, 08dh, 000h, 000h, 000h, 000h, 066h ; 0x04f0
        DB 0c7h, 006h, 0e8h, 08dh, 000h, 000h, 000h, 000h, 066h, 0c7h, 006h, 0ech, 08dh, 000h, 000h, 000h ; 0x0500; e8 -> 0x0592 intra-cell
        DB 000h, 066h, 0c7h, 006h, 0f0h, 08dh, 000h, 000h, 000h, 000h, 066h, 0c7h, 006h, 0f4h, 08dh, 000h ; 0x0510
        DB 000h, 000h, 000h, 066h, 0c7h, 006h, 0f8h, 08dh, 000h, 000h, 000h, 000h, 066h, 0c7h, 006h, 0fch ; 0x0520
        DB 08dh, 000h, 000h, 000h, 000h, 066h, 0c7h, 006h, 000h, 08eh, 000h, 000h, 000h, 000h, 033h, 0c0h ; 0x0530
        DB 0a3h, 04ah, 03ch, 0a3h, 046h, 03ch, 0a3h, 044h, 03ch, 066h, 083h, 03eh, 050h, 03ch, 000h, 074h ; 0x0540
        DB 022h, 0ffh, 036h, 052h, 03ch, 0ffh, 036h, 050h, 03ch ; 0x0550
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x0559 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h                                  ; 0x055e
        DB 004h, 066h, 0c7h, 006h, 050h, 03ch, 000h, 000h, 000h, 000h, 066h, 0c7h, 006h, 0b8h, 08dh, 000h ; 0x0560
        DB 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh    ; 0x0570
FN0577:
@Op39_0577$qnv:                          ; = FN0577 (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0577
        DB 0d8h, 033h, 0c0h                            ; 0x0580
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0584 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 033h, 0f6h, 083h, 03eh, 044h, 03ch, 000h ; 0x0588
        DB 00fh, 084h, 07fh, 000h                      ; 0x0590
        CALL    FAR PTR @Op29_0e17$qnv            ; 0x0595 9a +st3 -> (29,0x0e17) X2942
        DB 00eh, 0e8h, 0dch, 0fah, 0ffh, 076h, 008h    ; 0x0599; e8 -> 0x0079 intra-cell
        DB 0ffh, 076h, 006h, 0ffh, 036h, 0bah, 08dh, 0ffh, 036h, 0b8h, 08dh, 066h, 068h, 000h, 020h, 000h ; 0x05a0
        DB 000h, 066h, 06ah, 001h, 066h, 06ah, 000h, 0ffh, 01eh, 0d4h, 08dh, 08bh, 0f0h, 00bh, 0f6h, 074h ; 0x05b0
        DB 013h, 01eh, 068h, 0eah, 03dh, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 00eh, 0e8h, 031h, 0fah, 083h ; 0x05c0; e8 -> 0x0000 intra-cell
        DB 0c4h, 008h, 0ebh, 03dh, 0c7h, 006h, 04ah, 03ch, 001h, 000h, 0c7h, 006h, 048h, 03ch, 000h, 000h ; 0x05d0
        DB 0ffh, 036h, 054h, 03ch, 0ffh, 036h, 0bah, 08dh, 0ffh, 036h, 0b8h, 08dh, 0ffh, 036h, 04eh, 03ch ; 0x05e0
        DB 066h, 06ah, 008h, 066h, 06ah, 000h, 0ffh, 01eh, 0d8h, 08dh, 08bh, 0f0h, 00bh, 0f6h, 074h, 011h ; 0x05f0
        DB 01eh, 068h, 0feh, 03dh, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 00eh, 0e8h, 0f2h, 0f9h, 083h, 0c4h ; 0x0600; e8 -> 0x0000 intra-cell
        DB 008h, 0ebh, 003h, 0beh, 0ffh, 0ffh, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0610
FN061d:
@Op39_061d$qnv:                          ; = FN061D (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x061d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0620
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x062a 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h                                  ; 0x062e
        DB 07eh, 006h, 000h, 00fh, 084h, 087h, 000h, 0ffh, 036h, 054h, 03ch, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0630
        DB 077h, 026h, 0ffh, 01eh, 0f8h, 08dh, 0ffh, 036h, 054h, 03ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0640
        DB 010h, 0ffh, 01eh, 0e0h, 08dh, 0ffh, 036h, 054h, 03ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h ; 0x0650
        DB 0ffh, 01eh, 0e4h, 08dh, 0ffh, 036h, 054h, 03ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01ch, 0ffh ; 0x0660
        DB 01eh, 0e8h, 08dh, 0ffh, 036h, 054h, 03ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 0ffh, 01eh ; 0x0670; e8 -> 0x0601 intra-cell
        DB 0ech, 08dh, 0ffh, 036h, 054h, 03ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 020h, 0ffh, 01eh, 0f0h ; 0x0680
        DB 08dh, 0ffh, 036h, 054h, 03ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 0ffh, 01eh, 0f4h, 08dh ; 0x0690
        DB 0ffh, 036h, 054h, 03ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 028h, 0ffh, 01eh, 0fch, 08dh, 0ffh ; 0x06a0
        DB 036h, 054h, 03ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ch, 0ffh, 01eh, 000h, 08eh, 01fh, 05dh ; 0x06b0
        DB 04dh, 0cbh                                  ; 0x06c0

SEG39C  ENDS
        END
