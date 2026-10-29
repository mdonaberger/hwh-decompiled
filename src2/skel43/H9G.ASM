; H9G.ASM (was H20A726A0.ASM - 8.3 rename at wiring, ticket 003-task-wire9-exe) - HH16.EXE ord-9 cell [0x20a7,0x26a0) (1529 B of 11903; seg 9 gid 0x1040, actor_manager band (atlas 3 files)).
; NEAR TWIN (measured this session): fixup tables identical (228/228); data differs at ONE cluster [0x0634,0x0639) (6 B, inside the 28-B fn @0x0622) - H bodies from HH16 bytes, U bodies from UNLOCK bytes.
; Segment census: 51 fns (1E-class) 11,077 B + 13 runs 826 B = 11,903 checksum-true; 228 fixups by-tgt 1:59 10:2 22:10 25:2 37:49 8:41 9:50(self) IMP:15 (DDEML modref-2 ord 113 x15); 125 far-call sites (masked 500).
; zone md5 23d788b401c1c76c8361a17db9e30d23 fixups 20 span 1529 B
; DEBT CLASSES: st3 -> (1,*)x59 CRT scaffold; (37,*)x49 (8,*)x41 (22,*)x10 (25,*)(10,*) neighbor providers; IMP -> @OpIMP_0002$qnv umbrella (DDEML ord 113 x15; per-ord public mints from IMPORT.LIB at wiring); (9,*)x50 SELF = PUBLIC @Op9_<off>$qnv; st2/st5 -> DGROUP rebinds.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C group in both EXE RSPs target-offset order (retires the SEG09C cushion row); BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0e6c$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR

        PUBLIC  @Op9_20a7$qnv
        PUBLIC  @Op9_231a$qnv
        PUBLIC  @Op9_23a8$qnv
        PUBLIC  @Op9_2439$qnv
        PUBLIC  @Op9_24c7$qnv
SEG09C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG09C

FN20a7:
@Op9_20a7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; ; 0x20a7
        DB 0d8h, 033h, 0c0h                            ; ; 0x20b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x20b3 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 004h ; ; 0x20b8
        DB 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 00eh, 026h, 08bh, 057h, 004h, 0c1h, 0eah, 008h ; ; 0x20c0
        DB 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 08bh, 0f0h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 008h ; ; 0x20d0
        DB 026h, 0ffh, 077h, 006h                      ; ; 0x20e0
        CALL    FAR PTR @Op37_0e33$qnv                 ; ; 0x20e4 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach    ; ; 0x20e9
        DB 0d0h, 010h, 083h, 0c4h, 004h, 066h, 050h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 00ch, 026h, 08bh ; ; 0x20f0
        DB 057h, 00ah, 08bh, 05eh, 00ch, 0c1h, 0ebh, 003h, 0c1h, 0e8h, 003h, 02bh, 056h, 00ah, 01bh, 0c3h ; ; 0x2100; e8 -> 0x4c0f cross-cell
        DB 066h, 0c1h, 0e2h, 010h, 066h, 00fh, 0ach, 0c2h, 010h, 066h, 0bbh, 00ch, 000h, 000h, 000h, 066h ; ; 0x2110
        DB 08bh, 0c2h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 05ah, 066h, 02bh, 0d0h, 066h, 052h, 0ffh, 076h ; ; 0x2120
        DB 00ch, 0ffh, 076h, 00ah, 033h, 0c0h, 0bah, 00ch, 000h, 003h, 056h, 00ah, 015h, 000h, 000h, 0b9h ; ; 0x2130
        DB 0ffh, 0ffh, 0d3h, 0e0h, 003h, 046h, 00ch, 050h, 052h ; ; 0x2140; st5@0x2140 IMPORT#2:113 RAW/DEBT
        CALL    FAR PTR @Op37_103c$qnv                 ; ; 0x2149 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h                                  ; ; 0x214e
        DB 00ch, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; ; 0x2150
        CALL    FAR PTR @Op37_0fe6$qnv                 ; ; 0x215c 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; ; 0x2161
        CALL    FAR PTR @Op37_0e33$qnv                 ; ; 0x216f 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h ; ; 0x2174
        DB 066h, 083h, 0e8h, 00ch, 066h, 050h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h ; ; 0x2180; e8 -> 0x8791 cross-cell
        DB 006h                                        ; ; 0x2190
        CALL    FAR PTR @Op37_0e6c$qnv                 ; ; 0x2191 9a +st3 -> (37,0x0e6c) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 008h ; ; 0x2196
        DB 026h, 0ffh, 077h, 006h                      ; ; 0x21a0
        CALL    FAR PTR @Op37_0fd1$qnv                 ; ; 0x21a4 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 00eh, 026h    ; ; 0x21a9
        DB 0c4h, 05fh, 006h, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 047h, 00ah, 04eh ; ; 0x21b0
        DB 08dh, 044h, 0ffh, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 08dh, 054h, 0ffh, 0c1h, 0fah, 008h, 081h ; ; 0x21c0
        DB 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 004h, 00bh, 0f6h, 00fh, 08dh ; ; 0x21d0
        DB 025h, 001h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; ; 0x21e0
        CALL    FAR PTR @Op37_0fe6$qnv                 ; ; 0x21ed 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; ; 0x21f2
        CALL    FAR PTR @Op37_0ddd$qnv                 ; ; 0x2200 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h ; ; 0x2205
        DB 026h, 0ffh, 077h, 01ah, 026h, 0ffh, 077h, 018h ; ; 0x2210
        CALL    FAR PTR @Op37_0e33$qnv                 ; ; 0x2218 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h                            ; ; 0x221d
        DB 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h ; ; 0x2220
        DB 09fh, 00ch, 001h, 026h, 08bh, 047h, 01ch, 005h, 002h, 000h, 033h, 0d2h, 02bh, 046h, 00eh, 083h ; ; 0x2230
        DB 0dah, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 0bbh, 00eh, 000h, 000h ; ; 0x2240
        DB 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 05ah, 066h, 02bh, 0d0h, 066h, 052h, 0ffh, 076h, 010h ; ; 0x2250
        DB 0ffh, 076h, 00eh, 08bh, 046h, 00eh, 005h, 00eh, 000h, 0ffh, 076h, 010h, 050h ; ; 0x2260
        CALL    FAR PTR @Op37_103c$qnv                 ; ; 0x226d 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 0ffh, 077h ; ; 0x2272
        DB 01ah, 026h, 0ffh, 077h, 018h                ; ; 0x2280
        CALL    FAR PTR @Op37_0fe6$qnv                 ; ; 0x2285 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h          ; ; 0x228a
        DB 026h, 0c4h, 09fh, 00ch, 001h, 026h, 0ffh, 077h, 01ah, 026h, 0ffh, 077h, 018h ; ; 0x2290
        CALL    FAR PTR @Op37_0e33$qnv                 ; ; 0x229d 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 083h ; ; 0x22a2
        DB 0e8h, 00eh, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 0ffh, 077h, 01ah ; ; 0x22b0; e8 -> 0x88c1 cross-cell
        DB 026h, 0ffh, 077h, 018h                      ; ; 0x22c0
        CALL    FAR PTR @Op37_0e6c$qnv                 ; ; 0x22c4 9a +st3 -> (37,0x0e6c) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h    ; ; 0x22c9
        DB 0c4h, 09fh, 00ch, 001h, 026h, 0ffh, 077h, 01ah, 026h, 0ffh, 077h, 018h ; ; 0x22d0
        CALL    FAR PTR @Op37_0fd1$qnv                 ; ; 0x22dc 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 0c4h, 05fh, 018h ; ; 0x22e1
        DB 026h, 08bh, 047h, 002h, 026h, 08bh, 017h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h ; ; 0x22f0
        DB 089h, 047h, 01eh, 026h, 089h, 057h, 01ch, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h ; ; 0x2300
        DB 081h, 04fh, 016h, 000h, 020h, 05eh, 01fh, 05dh, 04dh, 0cbh ; ; 0x2310
FN231a:
@Op9_231a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; ; 0x231a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; ; 0x2320
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x2327 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00eh, 066h                      ; ; 0x232c
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h ; ; 0x2330
        DB 0ffh, 05fh, 074h, 083h, 0c4h, 00ah, 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh, 046h, 0fah, 00bh ; ; 0x2340
        DB 046h, 0fch, 074h, 049h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 00eh, 0c4h ; ; 0x2350
        DB 05eh, 0fah, 026h, 0c4h, 05fh, 008h, 066h, 026h, 083h, 03fh, 000h, 075h, 01eh, 066h, 0ffh, 076h ; ; 0x2360
        DB 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h ; ; 0x2370
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0a8h, 000h, 083h, 0c4h, 00ch, 0c4h, 05eh, 0fah, 026h, 08bh ; ; 0x2380
        DB 057h, 00ah, 026h, 08bh, 047h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h ; ; 0x2390
        DB 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x23a0
FN23a8:
@Op9_23a8$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; ; 0x23a8
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; ; 0x23b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x23b5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh          ; ; 0x23ba
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh ; ; 0x23c0
        DB 026h, 0ffh, 05fh, 078h, 083h, 0c4h, 00ch, 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh, 046h, 0fah ; ; 0x23d0
        DB 00bh, 046h, 0fch, 074h, 049h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 00eh ; ; 0x23e0
        DB 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 008h, 066h, 026h, 083h, 03fh, 000h, 075h, 01eh, 066h, 0ffh ; ; 0x23f0
        DB 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; ; 0x2400
        DB 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0a8h, 000h, 083h, 0c4h, 00ch, 0c4h, 05eh, 0fah, 026h ; ; 0x2410
        DB 08bh, 057h, 00ah, 026h, 08bh, 047h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h ; ; 0x2420
        DB 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x2430
FN2439:
@Op9_2439$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; ; 0x2439
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; ; 0x2440
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x2446 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00eh, 066h, 0ffh                ; ; 0x244b
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh ; ; 0x2450
        DB 05fh, 07ch, 083h, 0c4h, 00ah, 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh, 046h, 0fah, 00bh, 046h ; ; 0x2460
        DB 0fch, 074h, 049h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 00eh, 0c4h, 05eh ; ; 0x2470
        DB 0fah, 026h, 0c4h, 05fh, 008h, 066h, 026h, 083h, 03fh, 000h, 075h, 01eh, 066h, 0ffh, 076h, 00ah ; ; 0x2480
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; ; 0x2490
        DB 0c4h, 01fh, 026h, 0ffh, 09fh, 0a8h, 000h, 083h, 0c4h, 00ch, 0c4h, 05eh, 0fah, 026h, 08bh, 057h ; ; 0x24a0
        DB 00ah, 026h, 08bh, 047h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h ; ; 0x24b0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; ; 0x24c0
FN24c7:
@Op9_24c7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; ; 0x24c7
        DB 0d8h, 0b8h, 008h, 000h                      ; ; 0x24d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x24d4 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch    ; ; 0x24d9
        DB 001h, 066h, 026h, 08bh, 047h, 008h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h ; ; 0x24e0
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 057h, 008h, 066h, 0c1h, 0fah ; ; 0x24f0
        DB 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h ; ; 0x2500
        DB 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 057h, 008h, 066h, 0c1h, 0fah, 010h ; ; 0x2510
        DB 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh ; ; 0x2520
        DB 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 057h, 008h, 066h, 0c1h, 0fah, 018h, 066h ; ; 0x2530
        DB 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h ; ; 0x2540
        DB 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 047h, 004h, 066h, 025h, 0ffh, 000h, 000h, 000h ; ; 0x2550
        DB 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 057h ; ; 0x2560
        DB 004h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h ; ; 0x2570
        DB 066h, 00bh, 0c2h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 057h, 004h ; ; 0x2580
        DB 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h ; ; 0x2590
        DB 00bh, 0c2h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 057h, 004h, 066h ; ; 0x25a0
        DB 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 066h, 089h, 046h ; ; 0x25b0
        DB 0f6h, 066h, 08bh, 046h, 0fah, 066h, 003h, 046h, 00ah, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h ; ; 0x25c0
        DB 0c1h, 0e0h, 018h, 066h, 08bh, 056h, 0fah, 066h, 003h, 056h, 00ah, 066h, 0c1h, 0fah, 008h, 066h ; ; 0x25d0
        DB 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 066h, 08bh, 056h ; ; 0x25e0
        DB 0fah, 066h, 003h, 056h, 00ah, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h ; ; 0x25f0
        DB 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 066h, 08bh, 056h, 0fah, 066h, 003h, 056h, 00ah, 066h ; ; 0x2600
        DB 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 006h ; ; 0x2610
        DB 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 089h, 047h, 008h, 066h, 08bh, 046h, 0f6h, 066h, 003h ; ; 0x2620
        DB 046h, 00ah, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 066h, 08bh, 056h, 0f6h ; ; 0x2630
        DB 066h, 003h, 056h, 00ah, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h ; ; 0x2640
        DB 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 066h, 08bh, 056h, 0f6h, 066h, 003h, 056h, 00ah, 066h, 0c1h ; ; 0x2650
        DB 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h ; ; 0x2660
        DB 066h, 08bh, 056h, 0f6h, 066h, 003h, 056h, 00ah, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh ; ; 0x2670
        DB 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h ; ; 0x2680
        DB 089h, 047h, 004h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x2690
; EXTRN demanded: @Op1_41cb$qnv, @Op37_0ddd$qnv, @Op37_0e33$qnv, @Op37_0e6c$qnv, @Op37_0fd1$qnv, @Op37_0fe6$qnv, @Op37_103c$qnv
; DEBT rows:
;   0x2140 st5 -> IMPORT#2:113

SEG09C  ENDS
        END
