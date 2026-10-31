; H000052F.ASM - HH16.EXE ord-35 cell [0x0000,0x052f) (1327 B of 7290; seg 35 gid 0x1110, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 0d432cb997b46806a4adc6d177fb6f89 fixups 49 span 1327 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x75, (11,*) x3, (12,*) x11, (17,*) x3, (18,*) x8, (19,*) x1, (20,*) x7, (21,*) x3, (22,*) x7, (25,*) x4, (29,*) x8, (36,*) x1, (37,*) x3, (38,*) x10, (39,*) x1, (4,*) x1, (6,*) x1, (8,*) x6, (IMP,*) x73 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op35_* set (x20)); IMP:x73 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 14 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG35C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3D pad was - between the SEG34C cells and the SEG36C cells; ticket 001-exe-w10a, the S43PB3D retirement - SEG35C was its only coverage since the W-8 split; DEF ordinal 35 by first appearance); WORD SEGDEF at the 0x0000 start; mints 9 (the relay mint law: every walked fn start of this side; the EXT43 @Op35_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   BRINGWINDOWTOTOP:FAR
        EXTRN   DDECREATESTRINGHANDLE:FAR
        EXTRN   DDEFREESTRINGHANDLE:FAR
        EXTRN   DDEGETDATA:FAR
        EXTRN   DDEINITIALIZE:FAR
        EXTRN   DDENAMESERVICE:FAR
        EXTRN   FINDWINDOW:FAR
        EXTRN   GETDC:FAR
        EXTRN   GETDEVICECAPS:FAR
        EXTRN   GETFREESPACE:FAR
        EXTRN   MESSAGEBOX:FAR
        EXTRN   RELEASEDC:FAR
        EXTRN   SETACTIVEWINDOW:FAR
        EXTRN   SHOWWINDOW:FAR

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op17_00c0$qnv:FAR
        EXTRN   @Op1_14b6$qnv:FAR
        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_1634$qnv:FAR
        EXTRN   @Op1_3d10$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_4b6f$qnv:FAR
        EXTRN   @Op25_0afc$qnv:FAR
        EXTRN   @Op25_0ede$qnv:FAR
        EXTRN   @Op36_00d6$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR
        EXTRN   DDEUNINITIALIZE:FAR

        PUBLIC  @Op35_0000$qnv
        PUBLIC  @Op35_00d7$qnv
        PUBLIC  @Op35_013f$qnv
        PUBLIC  @Op35_0265$qnv
        PUBLIC  @Op35_02fe$qnv
        PUBLIC  @Op35_0362$qnv
        PUBLIC  @Op35_041b$qnv
        PUBLIC  @Op35_04b1$qnv
        PUBLIC  @Op35_04e9$qnv

SEG35C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG35C

FN0000:
@Op35_0000$qnv:                          ; = FN0000 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h, 001h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 01eh, 068h, 025h, 034h, 016h, 08dh, 086h, 0feh, 0feh, 050h ; 0x0012
        CALL    FAR PTR @Op1_156c$qnv             ; 0x001d 9a +st3 -> (1,0x156c) X2942
        DB 083h, 0c4h, 008h, 066h, 083h, 07eh, 006h, 000h, 074h, 014h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0021
        DB 006h, 016h, 08dh, 086h, 0feh, 0feh, 050h    ; 0x0030
        CALL    FAR PTR @Op1_14b6$qnv             ; 0x0038 9a +st3 -> (1,0x14b6) X2942
        DB 083h, 0c4h, 008h, 066h                      ; 0x003c
        DB 083h, 07eh, 00ah, 000h, 074h, 014h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 086h, 0feh ; 0x0040
        DB 0feh, 050h                                  ; 0x0050
        CALL    FAR PTR @Op1_14b6$qnv             ; 0x0053 9a +st3 -> (1,0x14b6) X2942
        DB 083h, 0c4h, 008h, 066h, 083h, 07eh, 00eh, 000h, 074h ; 0x0057
        DB 014h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 086h, 0feh, 0feh, 050h ; 0x0060
        CALL    FAR PTR @Op1_14b6$qnv             ; 0x006e 9a +st3 -> (1,0x14b6) X2942
        DB 083h, 0c4h, 008h, 066h, 083h, 07eh, 012h, 000h, 074h, 014h, 0ffh, 076h, 014h, 0ffh ; 0x0072
        DB 076h, 012h, 016h, 08dh, 086h, 0feh, 0feh, 050h ; 0x0080
        CALL    FAR PTR @Op1_14b6$qnv             ; 0x0089 9a +st3 -> (1,0x14b6) X2942
        DB 083h, 0c4h, 008h                            ; 0x008d
        DB 066h, 083h, 07eh, 016h, 000h, 074h, 014h, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 016h, 08dh, 086h ; 0x0090
        DB 0feh, 0feh, 050h                            ; 0x00a0
        CALL    FAR PTR @Op1_14b6$qnv             ; 0x00a4 9a +st3 -> (1,0x14b6) X2942
        DB 083h, 0c4h, 008h, 01eh, 068h, 02dh, 034h, 016h ; 0x00a8
        DB 08dh, 086h, 0feh, 0feh, 050h                ; 0x00b0
        CALL    FAR PTR @Op1_14b6$qnv             ; 0x00b6 9a +st3 -> (1,0x14b6) X2942
        DB 083h, 0c4h, 008h, 06ah, 000h, 016h          ; 0x00ba
        DB 08dh, 086h, 0feh, 0feh, 050h, 01eh, 068h, 04ch, 08ah, 06ah, 000h ; 0x00c0
        CALL    FAR PTR MESSAGEBOX                ; 0x00cc 9a +st3 -> USER.1 MESSAGEBOX
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x00d0
FN00d7:
@Op35_00d7$qnv:                          ; = FN00D7 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x00d7
        DB 0d8h, 0b8h, 006h, 002h                      ; 0x00e0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00e5 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 03ah    ; 0x00e9
        DB 016h, 08dh, 086h, 0f8h, 0fdh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x00f0
        CALL    FAR PTR @Op25_0ede$qnv                 ; 0x00fc 9a +st3 -> (25,0x0ede) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 086h, 0f8h, 0feh, 050h, 016h, 08dh, 086h, 0f8h, 0fdh, 050h ; 0x0101
        DB 066h, 06ah, 000h, 06ah, 001h                ; 0x0110
        CALL    FAR PTR @Op36_00d6$qnv            ; 0x0116 9a +st3 -> (36,0x00d6) X2942
        DB 083h, 0c4h, 00eh, 066h, 06ah, 001h          ; 0x011a
        DB 016h, 08dh, 086h, 0f8h, 0feh, 050h, 0ebh, 008h, 0ebh, 00eh, 066h, 06ah, 000h, 066h, 06ah, 000h ; 0x0120
        CALL    FAR PTR @Op17_00c0$qnv            ; 0x0131 9a +st3 -> (17,0x00c0) X2942
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0135
FN013f:
        PUBLIC  @DDECALLBACK$QUIUINX7HCONV__NX5HSZ__T4NX10HDDEDATA__ULUL
@Op35_013f$qnv:
@DDECALLBACK$QUIUINX7HCONV__NX5HSZ__T4NX10HDDEDATA__ULUL:
                         ; = FN013F (the SEG35C wiring public, relay mint law)
        DB 08ch                                        ; 0x013f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 058h, 000h ; 0x0140
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x014d 9a +st3 -> (1,0x41cb) X2942
        DB 08bh, 046h, 020h, 03dh, 002h, 080h, 00fh, 084h, 0eeh, 000h, 077h, 00dh, 03dh, 062h, 010h ; 0x0151
        DB 074h, 01dh, 03dh, 050h, 040h, 074h, 04fh, 0e9h, 0ech, 000h, 03dh, 0c2h, 080h, 074h, 003h, 0e9h ; 0x0160
        DB 0e4h, 000h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cah, 01ch, 000h, 0a1h ; 0x0170
        DB 046h, 08ah, 08bh, 016h, 044h, 08ah, 03bh, 046h, 014h, 075h, 01eh, 03bh, 056h, 012h, 075h, 019h ; 0x0180
        DB 08bh, 046h, 018h, 08bh, 056h, 016h, 03bh, 006h, 04ah, 08ah, 075h, 00dh, 03bh, 016h, 048h, 08ah ; 0x0190
        DB 075h, 007h, 033h, 0d2h, 0b8h, 001h, 000h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh ; 0x01a0
        DB 01fh, 05dh, 04dh, 0cah, 01ch, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0a6h ; 0x01b0
        DB 050h, 066h, 06ah, 050h, 066h, 06ah, 000h    ; 0x01c0
        CALL    FAR PTR DDEGETDATA                ; 0x01c8 9a +st3 -> DDEML.16 DDEGETDATA
        DB 01eh, 068h, 04eh, 034h                      ; 0x01cc
        DB 016h, 08dh, 046h, 0a6h, 050h                ; 0x01d0
        CALL    FAR PTR @Op1_1634$qnv             ; 0x01d6 9a +st3 -> (1,0x1634) X2942
        DB 083h, 0c4h, 008h, 00bh, 0c2h, 074h          ; 0x01da
        DB 066h, 01eh, 068h, 053h, 034h, 016h, 08dh, 046h, 0a6h, 050h ; 0x01e0
        CALL    FAR PTR @Op1_1634$qnv             ; 0x01eb 9a +st3 -> (1,0x1634) X2942
        DB 083h                                        ; 0x01ef
        DB 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 01eh, 068h, 056h, 034h, 016h, 08dh, 046h, 0a6h ; 0x01f0
        DB 050h                                        ; 0x0200
        CALL    FAR PTR @Op1_1634$qnv             ; 0x0202 9a +st3 -> (1,0x1634) X2942
        DB 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h ; 0x0206
        DB 083h, 07eh, 0fah, 000h, 074h, 007h, 066h, 083h, 07eh, 0f6h, 000h, 075h, 00dh, 033h, 0d2h, 033h ; 0x0210
        DB 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cah, 01ch, 000h, 0c4h, 05eh, 0f6h, 026h, 0c6h, 007h ; 0x0220
        DB 000h, 083h, 046h, 0fah, 002h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 01eh, 068h, 04eh, 08bh ; 0x0230
        CALL    FAR PTR @Op1_156c$qnv             ; 0x0240 9a +st3 -> (1,0x156c) X2942
        DB 083h, 0c4h, 008h, 0ebh, 00fh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh ; 0x0244
        DB 01fh, 05dh, 04dh, 0cah, 01ch, 000h, 0ebh, 000h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh ; 0x0250
        DB 05dh, 04dh, 0cah, 01ch, 000h                ; 0x0260
FN0265:
@Op35_0265$qnv:                          ; = FN0265 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x0265
        DB 006h, 000h                                  ; 0x0270
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0273 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 0c7h, 046h, 0f8h, 000h, 000h, 000h, 000h, 066h ; 0x0277
        DB 0c7h, 006h, 040h, 08ah, 000h, 000h, 000h, 000h, 01eh, 068h, 040h, 08ah, 068h  ; 0x0280
        DB      0ffh, 0ffh              ; 0x028d +st2 -> (35,0x0000) X2942 (BandDrift43-117: was DW OFFSET @Op35_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 068h                                   ; 0x028f
        DW      SEG     @Op35_013f$qnv            ; 0x0290 +st5 -> (35,0x013f) X2942
        DB 066h, 06ah, 020h, 066h, 0ffh, 076h, 0f8h  ; 0x0292
        CALL    FAR PTR DDEINITIALIZE             ; 0x029a 9a +st3 -> DDEML.2 DDEINITIALIZE
        DB 089h, 046h                                  ; 0x029e
        DB 0fch, 083h, 07eh, 0fch, 000h, 074h, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 0ffh ; 0x02a0
        DB 036h, 040h, 08ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 068h, 0ech, 003h ; 0x02b0
        CALL    FAR PTR DDECREATESTRINGHANDLE     ; 0x02bd 9a +st3 -> DDEML.21 DDECREATESTRINGHANDLE
        DB 089h, 016h, 046h, 08ah, 0a3h, 044h, 08ah, 066h, 0ffh, 036h, 040h, 08ah, 01eh, 068h, 059h ; 0x02c1
        DB 034h, 068h, 0ech, 003h                      ; 0x02d0
        CALL    FAR PTR DDECREATESTRINGHANDLE     ; 0x02d5 9a +st3 -> DDEML.21 DDECREATESTRINGHANDLE
        DB 089h, 016h, 04ah, 08ah, 0a3h, 048h, 08ah    ; 0x02d9
        DB 066h, 0ffh, 036h, 040h, 08ah, 0ffh, 036h, 046h, 08ah, 0ffh, 036h, 044h, 08ah, 066h, 06ah, 000h ; 0x02e0
        DB 06ah, 001h                                  ; 0x02f0
        CALL    FAR PTR DDENAMESERVICE            ; 0x02f3 9a +st3 -> DDEML.27 DDENAMESERVICE
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x02f7
FN02fe:
@Op35_02fe$qnv:                          ; = FN02FE (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x02fe
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0300
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x030b 9a +st3 -> (1,0x41cb) X2942
        DB 066h                                        ; 0x030f
        DB 083h, 03eh, 044h, 08ah, 000h, 074h, 01ah, 066h, 0ffh, 036h, 040h, 08ah, 0ffh, 036h, 046h, 08ah ; 0x0310
        DB 0ffh, 036h, 044h, 08ah                      ; 0x0320
        CALL    FAR PTR DDEFREESTRINGHANDLE       ; 0x0325 9a +st3 -> DDEML.22 DDEFREESTRINGHANDLE
        DB 00bh, 0c0h, 075h, 004h, 01fh, 05dh, 04dh    ; 0x0329
        DB 0cbh, 066h, 0ffh, 036h, 040h, 08ah, 0ffh, 036h, 04ah, 08ah, 0ffh, 036h, 048h, 08ah ; 0x0330
        CALL    FAR PTR DDEFREESTRINGHANDLE       ; 0x033f 9a +st3 -> DDEML.22 DDEFREESTRINGHANDLE
        DB 00bh, 0c0h, 075h, 004h, 01fh, 05dh, 04dh, 0cbh, 066h, 0ffh, 036h, 040h, 08ah ; 0x0343
        CALL    FAR PTR DDEUNINITIALIZE          ; 0x0350 9a +st3 -> DDEML.3 E2-REBIND (step 2a; was the @OpIMP park)
        DB 066h, 0c7h, 006h, 040h, 08ah, 000h, 000h, 000h, 000h, 01fh, 05dh ; 0x0355
        DB 04dh, 0cbh                                  ; 0x0360
FN0362:
@Op35_0362$qnv:                          ; = FN0362 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0362
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0370 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 06ah, 000h                            ; 0x0374
        CALL    FAR PTR GETDC                     ; 0x0378 9a +st3 -> USER.66 GETDC
        DB 08bh, 0f0h, 00bh, 0f6h                      ; 0x037c
        DB 075h, 021h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 01eh, 068h ; 0x0380
        DB 060h, 034h, 00eh, 0e8h, 06ah, 0fch, 083h, 0c4h, 014h, 0b0h, 000h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0390; e8 -> 0x0000 intra-cell
        DB 05dh, 04dh, 0cbh, 056h, 06ah, 00ch          ; 0x03a0
        CALL    FAR PTR GETDEVICECAPS             ; 0x03a7 9a +st3 -> GDI.80 GETDEVICECAPS
        DB 089h, 046h, 0fch, 056h, 06ah                ; 0x03ab
        DB 00eh                                        ; 0x03b0
        CALL    FAR PTR GETDEVICECAPS             ; 0x03b2 9a +st3 -> GDI.80 GETDEVICECAPS
        DB 089h, 046h, 0fah, 06ah, 000h, 056h          ; 0x03b6
        CALL    FAR PTR RELEASEDC                 ; 0x03bd 9a +st3 -> USER.68 RELEASEDC
        DB 083h, 07eh, 0fch, 008h, 074h, 022h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h ; 0x03c1
        DB 01eh, 068h, 084h, 034h, 01eh, 068h, 04ch, 08ah, 00eh, 0e8h, 024h, 0fch, 083h, 0c4h, 014h, 0b0h ; 0x03d0; e8 -> 0x0000 intra-cell
        DB 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 083h, 07eh, 0fah, 001h, 074h, 022h, 066h ; 0x03e0
        DB 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 01eh, 068h, 0b3h, 034h, 01eh, 068h, 04ch, 08ah ; 0x03f0
        DB 00eh, 0e8h, 0fch, 0fbh, 083h, 0c4h, 014h, 0b0h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0400; e8 -> 0x0000 intra-cell
        DB 0cbh, 0b0h, 001h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0410
FN041b:
@Op35_041b$qnv:                          ; = FN041B (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x041b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 018h, 000h ; 0x0420
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0429 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 066h, 0c7h                            ; 0x042d
        DB 046h, 0fah, 000h, 000h, 000h, 000h, 033h, 0f6h, 066h, 06ah, 014h, 016h, 08dh, 046h, 0e6h, 050h ; 0x0430
        DB 01eh, 068h, 0f5h, 034h                      ; 0x0440
        CALL    FAR PTR @Op25_0afc$qnv            ; 0x0445 9a +st3 -> (25,0x0afc) X2942
        DB 083h, 0c4h, 00ch, 08bh, 0f0h, 00bh, 0f6h    ; 0x0449
        DB 075h, 013h, 016h, 08dh, 046h, 0e6h, 050h    ; 0x0450
        CALL    FAR PTR @Op1_3d10$qnv             ; 0x0458 9a +st3 -> (1,0x3d10) X2942
        DB 083h, 0c4h, 004h, 089h                      ; 0x045c
        DB 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03bh, 06ah, 000h ; 0x0460
        CALL    FAR PTR GETFREESPACE              ; 0x046f 9a +st3 -> KERNEL.169 GETFREESPACE
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 03bh, 046h, 0fah ; 0x0473
        DB 073h, 025h, 066h, 06ah, 000h, 01eh, 068h, 014h, 035h, 016h, 08dh, 046h, 0e6h, 050h, 01eh, 068h ; 0x0480
        DB 000h, 035h, 01eh, 068h, 04ch, 08ah, 00eh, 0e8h, 066h, 0fbh, 083h, 0c4h, 014h, 0b0h, 000h, 05eh ; 0x0490; e8 -> 0x0000 intra-cell
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b0h, 001h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x04a0
        DB 0cbh                                        ; 0x04b0
FN04b1:
@Op35_04b1$qnv:                          ; = FN04B1 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x04b1
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x04be 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 01eh, 068h, 052h, 035h, 01eh, 068h, 038h, 035h ; 0x04c2
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x04cd 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 068h                 ; 0x04d2
        DB      0ffh, 0ffh              ; 0x04d6 +st2 -> (35,0x0000) X2942 (BandDrift43-117: was DW OFFSET @Op35_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 068h                                   ; 0x04d8
        DW      SEG     @Op35_04b1$qnv            ; 0x04d9 +st5 -> (35,0x04b1) X2942
        DB 06ah, 008h                             ; 0x04db
        CALL    FAR PTR @Op1_4b6f$qnv             ; 0x04de 9a +st3 -> (1,0x4b6f) X2942
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh    ; 0x04e2
FN04e9:
@Op35_04e9$qnv:                          ; = FN04E9 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x04e9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x04f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x04f6 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 033h, 0ffh, 01eh, 068h          ; 0x04fa
        DB 01eh, 03ch, 066h, 06ah, 000h                ; 0x0500
        CALL    FAR PTR FINDWINDOW                ; 0x0506 9a +st3 -> USER.50 FINDWINDOW
        DB 08bh, 0f0h, 00bh, 0f6h, 074h, 017h          ; 0x050a
        DB 056h, 06ah, 009h                            ; 0x0510
        CALL    FAR PTR SHOWWINDOW                ; 0x0514 9a +st3 -> USER.42 SHOWWINDOW
        DB 056h                                        ; 0x0518
        CALL    FAR PTR BRINGWINDOWTOTOP          ; 0x051a 9a +st3 -> USER.45 BRINGWINDOWTOTOP
        DB 056h                                        ; 0x051e
        CALL    FAR PTR SETACTIVEWINDOW           ; 0x0520 9a +st3 -> USER.59 SETACTIVEWINDOW
        DB 0bfh, 001h, 000h, 08bh, 0c7h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0524

; DEBT rows:
;   0x028d st2 -> (35,0x0000)
;   0x0290 st5 -> (35,0x013f)
;   0x04d6 st2 -> (35,0x0000)
;   0x04d9 st5 -> (35,0x04b1)

SEG35C  ENDS
        END
