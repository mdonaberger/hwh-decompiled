; H0C19FDA.ASM - HH16.EXE ord-35 cell [0x0c19,0x0fda) (961 B of 7290; seg 35 gid 0x1110, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 ec27395125cdc6a68501d881d094ab09 fixups 33 span 961 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x75, (11,*) x3, (12,*) x11, (17,*) x3, (18,*) x8, (19,*) x1, (20,*) x7, (21,*) x3, (22,*) x7, (25,*) x4, (29,*) x8, (36,*) x1, (37,*) x3, (38,*) x10, (39,*) x1, (4,*) x1, (6,*) x1, (8,*) x6, (IMP,*) x73 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op35_* set (x20)); IMP:x73 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 14 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG35C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3D pad was - between the SEG34C cells and the SEG36C cells; ticket 001-exe-w10a, the S43PB3D retirement - SEG35C was its only coverage since the W-8 split; DEF ordinal 35 by first appearance); BYTE SEGDEF at the 0x0c19 start; mints 1 (the relay mint law: every walked fn start of this side; the EXT43 @Op35_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell ENDS at a split-law point (the oversized fn continues in the next cell at 0x0fda; the split law: ticket 001-exe-w8, per-side fixup-window-safe bisection; cells stay DB-verbatim).

        .286

        EXTRN   BEGINPAINT:FAR
        EXTRN   DEFWINDOWPROC:FAR
        EXTRN   ENDPAINT:FAR
        EXTRN   GETMENU:FAR
        EXTRN   GETPARENT:FAR
        EXTRN   GETSYSTEMMETRICS:FAR
        EXTRN   POSTQUITMESSAGE:FAR
        EXTRN   SENDMESSAGE:FAR
        EXTRN   SETWINDOWPOS:FAR

        EXTRN   @Op12_016e$qnv:FAR
        EXTRN   @Op12_01a0$qnv:FAR
        EXTRN   @Op12_01d0$qnv:FAR
        EXTRN   @Op12_025b$qnv:FAR
        EXTRN   @Op12_0283$qnv:FAR
        EXTRN   @Op18_148b$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_4a6b$qnv:FAR
        EXTRN   @Op20_05cf$qnv:FAR
        EXTRN   @Op20_0f54$qnv:FAR
        EXTRN   @Op22_0855$qnv:FAR
        EXTRN   @Op38_09da$qnv:FAR
        EXTRN   @Op38_0eb2$qnv:FAR
        EXTRN   @Op38_0f01$qnv:FAR
        EXTRN   @Op38_0f40$qnv:FAR
        EXTRN   @Op38_0fdb$qnv:FAR
        EXTRN   @Op39_0832$qnv:FAR
        EXTRN   @Op8_00d0$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op35_0c19$qnv

SEG35C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG35C

FN0c19:
        PUBLIC  @WNDPROC$QPX6HWND__UIUIL
@Op35_0c19$qnv:
@WNDPROC$QPX6HWND__UIUIL:
                         ; = FN0C19 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0c19
        DB 01eh, 08eh, 0d8h, 0b8h, 07ch, 000h          ; 0x0c20
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 076h, 00eh                ; 0x0c2b
        DB 08bh, 07eh, 00ch, 066h, 0c7h, 046h, 0cch, 000h, 000h, 000h, 000h, 0c6h, 046h, 0cbh, 001h, 066h ; 0x0c30
        DB 0ffh, 076h, 006h, 0ffh, 076h, 00ah, 057h, 056h ; 0x0c40
        CALL    FAR PTR @Op39_0832$qnv                 ; 0x0c48 9a +st3 -> (39,0x0832) EMITTED
        DB 083h, 0c4h, 00ah                            ; 0x0c4d
        DB 00ah, 0c0h, 075h, 00fh, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0c50
        DB 0cah, 00ah, 000h, 016h, 08dh, 046h, 082h, 050h ; 0x0c60
        CALL    FAR PTR @Op1_4a6b$qnv             ; 0x0050 9a +st3 -> (1,0x4a6b) X2942
        DB 050h, 016h, 08dh                            ; 0x0c6d
        DB 046h, 082h, 050h                            ; 0x0c70
        CALL    FAR PTR @Op8_00d0$qnv             ; 0x005b 9a +st3 -> (8,0x00d0) X2942
        DB 083h, 0c4h, 006h, 00ah, 0c0h, 00fh, 085h, 0a9h ; 0x0c78
        DB 006h, 08bh, 0dfh, 081h, 0fbh, 002h, 001h, 00fh, 084h, 0efh, 004h, 077h, 044h, 083h, 0fbh, 008h ; 0x0c80
        DB 00fh, 084h, 0eah, 000h, 077h, 00fh, 04bh, 083h, 0fbh, 006h, 00fh, 087h, 073h, 006h, 003h, 0dbh ; 0x0c90
        DB 02eh, 0ffh, 0a7h, 08eh, 013h, 083h, 0fbh, 020h, 00fh, 084h, 02bh, 003h, 077h, 011h, 083h, 0fbh ; 0x0ca0
        DB 00fh, 00fh, 084h, 017h, 002h, 083h, 0fbh, 01ch, 00fh, 084h, 06bh, 001h, 0e9h, 052h, 006h, 083h ; 0x0cb0
        DB 0fbh, 024h, 00fh, 084h, 068h, 002h, 081h, 0fbh, 000h, 001h, 00fh, 084h, 052h, 004h, 0e9h, 040h ; 0x0cc0
        DB 006h, 081h, 0fbh, 002h, 002h, 00fh, 084h, 03bh, 004h, 077h, 02eh, 081h, 0fbh, 015h, 001h, 00fh ; 0x0cd0
        DB 084h, 07dh, 005h, 077h, 013h, 081h, 0fbh, 011h, 001h, 00fh, 084h, 0dfh, 004h, 081h, 0fbh, 014h ; 0x0ce0
        DB 001h, 00fh, 084h, 06bh, 005h, 0e9h, 019h, 006h, 081h, 0fbh, 016h, 001h, 074h, 03bh, 081h, 0fbh ; 0x0cf0
        DB 001h, 002h, 00fh, 084h, 038h, 003h, 0e9h, 008h, 006h, 081h, 0fbh, 0bbh, 003h, 00fh, 084h, 0c1h ; 0x0d00
        DB 005h, 077h, 013h, 081h, 0fbh, 003h, 002h, 00fh, 084h, 023h, 003h, 081h, 0fbh, 00fh, 003h, 00fh ; 0x0d10
        DB 084h, 08bh, 001h, 0e9h, 0ebh, 005h, 081h, 0fbh, 0bch, 003h, 00fh, 084h, 0d2h, 005h, 081h, 0fbh ; 0x0d20
        DB 0bdh, 003h, 00fh, 084h, 0adh, 005h, 0e9h, 0d8h, 005h, 056h ; 0x0d30
        CALL    FAR PTR GETMENU                   ; 0x0122 9a +st3 -> USER.157 GETMENU
        DB 089h                                        ; 0x0d3f
        DB 046h, 0d4h, 083h, 07eh, 0d4h, 000h, 074h, 00ch, 01eh, 0ffh, 076h, 0d4h ; 0x0d40
        CALL    FAR PTR @Op22_0855$qnv            ; 0x0134 9a +st3 -> (22,0x0855) X2942
        DB 083h, 0c4h, 004h, 0e9h, 0d3h, 005h, 01eh, 068h, 04ch, 08ah, 00eh, 0e8h, 006h, 0f5h, 083h ; 0x0d51; e8 -> 0x0265 cross-cell
        DB 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 056h ; 0x0d60
        CALL    FAR PTR @Op38_09da$qnv                 ; 0x0d69 9a +st3 -> (38,0x09da) EMITTED
        DB 083h, 0c4h                                  ; 0x0d6e
        DB 006h, 0c6h, 046h, 0cbh, 000h, 0e9h, 0b2h, 005h, 0c6h, 046h, 0ddh, 001h, 0ebh, 006h, 0c6h, 046h ; 0x0d70
        DB 0ddh, 000h, 0ebh, 000h, 056h, 057h, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h ; 0x0d80
        CALL    FAR PTR DEFWINDOWPROC             ; 0x0175 9a +st3 -> USER.107 DEFWINDOWPROC
        DB 089h, 056h, 0ceh, 089h, 046h, 0cch, 080h, 07eh, 0ddh, 000h, 074h, 057h, 066h, 083h ; 0x0d92
        DB 03eh, 0dah, 062h, 000h, 074h, 03bh, 0ffh, 036h, 0d0h, 062h, 0ffh, 036h, 0ceh, 062h ; 0x0da0
        CALL    FAR PTR @Op38_0f01$qnv                 ; 0x0dae 9a +st3 -> (38,0x0f01) EMITTED
        DB 083h, 0c4h, 004h, 089h, 046h, 0c8h, 0ffh, 036h, 0dch, 062h, 0ffh, 036h, 0dah ; 0x0db3
        DB 062h                                        ; 0x0dc0
        CALL    FAR PTR @Op38_0f01$qnv                 ; 0x0dc1 9a +st3 -> (38,0x0f01) EMITTED
        DB 083h, 0c4h, 004h, 089h, 046h, 0c6h, 0ffh, 076h, 0c6h, 0ffh ; 0x0dc6
        DB 076h, 0c8h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 013h ; 0x0dd0
        CALL    FAR PTR SETWINDOWPOS              ; 0x01c4 9a +st3 -> USER.232 SETWINDOWPOS
        DB 056h, 00eh, 0e8h, 026h, 0fdh, 083h, 0c4h, 002h, 06ah, 001h ; 0x0de1; e8 -> 0x0b0c cross-cell
        CALL    FAR PTR @Op12_01a0$qnv            ; 0x01d3 9a +st3 -> (12,0x01a0) X2942
        DB 083h, 0c4h, 002h, 0ebh, 02bh, 0ffh, 076h, 00ah ; 0x0df0
        CALL    FAR PTR GETPARENT                 ; 0x01e0 9a +st3 -> USER.46 GETPARENT
        DB 03bh, 0c6h, 075h                            ; 0x0dfd
        DB 002h, 0ebh, 01dh, 056h, 00eh, 0e8h, 004h, 0fdh, 083h, 0c4h, 002h, 06ah, 000h ; 0x0e00; e8 -> 0x0b0c cross-cell
        CALL    FAR PTR @Op12_01a0$qnv            ; 0x01f5 9a +st3 -> (12,0x01a0) X2942
        DB 083h, 0c4h, 002h, 066h, 06ah, 000h          ; 0x0e12
        CALL    FAR PTR @Op18_148b$qnv            ; 0x0200 9a +st3 -> (18,0x148b) X2942
        DB 083h, 0c4h, 004h                            ; 0x0e1d
        DB 0c6h, 046h, 0cbh, 000h, 0e9h, 003h, 005h, 08ah, 046h, 00ah, 088h, 046h, 0dch, 083h, 03eh, 022h ; 0x0e20
        DB 034h, 000h, 074h, 01dh, 080h, 07eh, 0dch, 000h, 074h, 017h, 0ffh, 036h, 022h, 034h, 068h, 00fh ; 0x0e30
        DB 004h, 06ah, 000h, 066h, 06ah, 000h          ; 0x0e40
        CALL    FAR PTR SENDMESSAGE               ; 0x022e 9a +st3 -> USER.111 SENDMESSAGE
        DB 0c7h, 006h, 022h, 034h, 000h                ; 0x0e4b
        DB 000h, 080h, 07eh, 0dch, 000h, 075h, 00ch, 080h, 03eh, 021h, 034h, 000h, 074h, 005h ; 0x0e50
        CALL    FAR PTR @Op12_025b$qnv            ; 0x0246 9a +st3 -> (12,0x025b) X2942
        DB 08ah, 046h, 0dch, 0b4h, 000h, 050h, 090h, 00eh, 0e8h, 02eh, 005h, 083h, 0c4h ; 0x0e63; e8 -> 0x139c cross-cell
        DB 002h, 080h, 07eh, 0dch, 000h, 074h, 02eh, 080h, 03eh, 021h, 034h, 000h, 075h, 027h, 016h, 08dh ; 0x0e70
        DB 046h, 0d8h, 050h                            ; 0x0e80
        CALL    FAR PTR @Op20_0f54$qnv                 ; 0x0e83 9a +st3 -> (20,0x0f54) EMITTED
        DB 083h, 0c4h, 004h, 066h, 083h, 07eh, 0d8h, 000h ; 0x0e88
        DB 074h, 00eh, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x0e90
        CALL    FAR PTR @Op20_05cf$qnv            ; 0x0280 9a +st3 -> (20,0x05cf) X2942
        DB 083h, 0c4h, 004h                            ; 0x0e9d
        CALL    FAR PTR @Op12_0283$qnv            ; 0x0288 9a +st3 -> (12,0x0283) X2942
        DB 08ah, 046h, 0dch, 0a2h, 021h, 034h, 0e9h, 07ch, 004h, 016h, 08dh ; 0x0ea5
        DB 046h, 0d8h, 050h                            ; 0x0eb0
        CALL    FAR PTR @Op20_0f54$qnv                 ; 0x0eb3 9a +st3 -> (20,0x0f54) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0dah, 0ffh, 076h ; 0x0eb8
        DB 0d8h                                        ; 0x0ec0
        CALL    FAR PTR @Op20_05cf$qnv            ; 0x02a9 9a +st3 -> (20,0x05cf) X2942
        DB 083h, 0c4h, 004h, 0e9h, 05eh, 004h, 056h, 016h, 08dh, 046h ; 0x0ec6
        DB 0a6h, 050h                                  ; 0x0ed0
        CALL    FAR PTR BEGINPAINT                ; 0x02ba 9a +st3 -> USER.39 BEGINPAINT
        DB 056h, 016h, 08dh, 046h, 0f4h, 050h, 00eh, 0e8h, 098h ; 0x0ed7; e8 -> 0x0b79 cross-cell
        DB 0fch, 083h, 0c4h, 006h, 08bh, 046h, 0aah, 089h, 046h, 0e0h, 08bh, 046h, 0aeh, 089h, 046h, 0e4h ; 0x0ee0
        DB 08bh, 046h, 0ach, 089h, 046h, 0deh, 08bh, 046h, 0b0h, 089h, 046h, 0e2h, 083h, 03eh, 05ch, 00bh ; 0x0ef0
        DB 000h, 075h, 00dh, 016h, 08dh, 046h, 0deh, 050h ; 0x0f00
        CALL    FAR PTR @Op12_016e$qnv            ; 0x02f0 9a +st3 -> (12,0x016e) X2942
        DB 083h, 0c4h, 004h                            ; 0x0f0d
        DB 016h, 08dh, 046h, 0f4h, 050h, 00eh, 0e8h, 0c7h, 0fch, 083h, 0c4h, 004h, 056h, 016h, 08dh, 046h ; 0x0f10; e8 -> 0x0be0 cross-cell
        DB 0a6h, 050h                                  ; 0x0f20
        CALL    FAR PTR ENDPAINT                  ; 0x030a 9a +st3 -> USER.40 ENDPAINT
        DB 0c6h, 046h, 0cbh, 000h, 0e9h, 0fch, 003h, 056h, 057h ; 0x0f27
        DB 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h    ; 0x0f30
        CALL    FAR PTR DEFWINDOWPROC             ; 0x031f 9a +st3 -> USER.107 DEFWINDOWPROC
        DB 089h, 056h, 0ceh, 089h                      ; 0x0f3c
        DB 046h, 0cch, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0d0h, 06ah, 004h ; 0x0f40
        CALL    FAR PTR GETSYSTEMMETRICS          ; 0x0334 9a +st3 -> USER.179 GETSYSTEMMETRICS
        DB 0c4h, 05eh, 0d0h, 026h, 001h, 047h, 012h, 0c6h, 046h, 0cbh, 000h, 0e9h, 0cbh, 003h, 083h ; 0x0f51
        DB 03eh, 022h, 034h, 000h, 074h, 017h, 0ffh, 036h, 022h, 034h, 068h, 00fh, 004h, 06ah, 000h, 066h ; 0x0f60
        DB 06ah, 000h                                  ; 0x0f70
        CALL    FAR PTR SENDMESSAGE               ; 0x035a 9a +st3 -> USER.111 SENDMESSAGE
        DB 0c7h, 006h, 022h, 034h, 000h, 000h, 0e9h, 0aah, 003h ; 0x0f77
        DB 056h                                        ; 0x0f80
        CALL    FAR PTR @Op38_0f40$qnv                 ; 0x0f81 9a +st3 -> (38,0x0f40) EMITTED
        DB 083h, 0c4h, 002h, 052h, 050h                ; 0x0f86
        CALL    FAR PTR @Op38_0fdb$qnv            ; 0x0373 9a +st3 -> (38,0x0fdb) X2942
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 074h, 01eh, 056h, 016h, 08dh, 046h, 0f4h, 050h, 00eh, 0e8h, 0d8h ; 0x0f90; e8 -> 0x0b79 cross-cell
        DB 0fbh, 083h, 0c4h, 006h                      ; 0x0fa0
        CALL    FAR PTR @Op12_01d0$qnv            ; 0x038c 9a +st3 -> (12,0x01d0) X2942
        DB 016h, 08dh, 046h, 0f4h, 050h, 00eh, 0e8h    ; 0x0fa9; e8 -> 0x0be0 cross-cell
        DB 02eh, 0fch, 083h, 0c4h, 004h, 0c6h, 046h, 0cbh, 000h, 0e9h, 06eh, 003h, 00eh, 0e8h, 03eh, 0f3h ; 0x0fb0; e8 -> 0x02fe cross-cell
        DB 056h                                        ; 0x0fc0
        CALL    FAR PTR @Op38_0eb2$qnv                 ; 0x0fc1 9a +st3 -> (38,0x0eb2) EMITTED
        DB 083h, 0c4h, 002h, 06ah, 000h                ; 0x0fc6
        CALL    FAR PTR POSTQUITMESSAGE           ; 0x03b3 9a +st3 -> USER.6 POSTQUITMESSAGE
        DB 0c6h, 046h, 0cbh, 000h, 0e9h, 053h, 003h, 039h, 076h, 00ah ; 0x0fd0

SEG35C  ENDS
        END
