; U01F26C9.ASM - UNLOCK.EXE ord-3 cell [0x201f,0x26c9) (1706 B of 11255; seg 3 gid 0x1010, module_utility (api band)).
; NEAR TWIN (re-measured this round, the exe_twin.py law): equal len 11,255; fixup tables IDENTICAL (359/359); data differs at 124 B in 37 clusters of the per-binary DGROUP-immediate class (
;         [0x0074,0x0076) [0x0081,0x0087) [0x00aa,0x00b8) [0x00c1,0x00c7)
;         [0x00de,0x00e0) [0x00fa,0x00fc) [0x0116,0x0118) [0x0125,0x0127)
;         [0x036a,0x036c) [0x1060,0x106a) [0x110e,0x1110) [0x1125,0x1127)
;         [0x2476,0x2478) [0x2487,0x2489) [0x250f,0x2518) [0x25a4,0x25a6)
;         [0x2601,0x2617) [0x261f,0x262d) [0x2635,0x2637) [0x2646,0x2648)
;         [0x2657,0x2659) [0x2693,0x26b7) [0x26bf,0x26c1) [0x2924,0x2926)
;         [0x2946,0x2948) [0x2971,0x2973) [0x299c,0x299e) [0x2a3a,0x2a42)
;         [0x2a76,0x2a7e) [0x2aa3,0x2aa5) [0x2abf,0x2ac1) [0x2afb,0x2afd)
;         [0x2b37,0x2b4f) [0x2b8d,0x2b8f) [0x2b97,0x2b99) [0x2bd0,0x2bd2)
;         [0x2be1,0x2be3)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 54 fns (1E-class) 5,558 B + 34 runs 5,697 B = 11,255 checksum-true (both binaries, identical span tables); 359 fixups by-tgt 1:70 21:1 3:4 IMP:284; by-stype st2 2 / st3 309 / st5 48; 309 far-call sites.; 284 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 a34c8f82fe1bbef651d81ff9e94c0a99 fixups 45 span 1706 B
; DEBT CLASSES: st3 -> (1,*) CRT x70, (21,*) x1, (IMP,*) x238 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no publics this round); IMP:x284 -> @OpIMP umbrellas (IMPORT#0/#1/#2/#3 band, 4 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x48 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w5): TASM /ml /t; SEG03C group in both EXE RSPs target-offset order (this chain slots between the shrunk S43PA2 pad (now SEG02C only) and the new S43PA2B pad (SEG04C..SEG06C); DEF ordinal 3 by first appearance); BYTE SEGDEF at the 0x201f start; mints 0 (zero standing scaffolds - zero publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w5, org run 20261024-0800, lane ExeW5. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op21_1241$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op3_2280$qnv
        PUBLIC  @Op3_2338$qnv
        PUBLIC  @Op3_2360$qnv
        PUBLIC  @Op3_255c$qnv
        PUBLIC  @Op3_2584$qnv

SEG03C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG03C

FN201f:
        DB 08ch                                        ; 0x201f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x2020
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x202c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 00bh, 0ffh, 075h, 00ch, 0b8h, 014h, 000h, 05fh, 05eh, 08dh ; 0x2031
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h, 008h, 057h, 00eh, 0e8h, 00eh, 0e1h, 083h, 0c4h ; 0x2040; e8 -> 0x015c cross-cell
        DB 004h, 08bh, 0f0h, 00bh, 0f6h, 075h, 00ch, 0b8h, 015h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x2050
        DB 05dh, 04dh, 0cbh, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; 0x2060
        DB 076h, 00ah, 056h, 090h, 00eh, 0e8h, 0efh, 000h, 083h, 0c4h, 00ch, 089h, 046h, 0fch, 056h, 00eh ; 0x2070; e8 -> 0x2167 intra-cell
        DB 0e8h, 09ah, 0f9h, 083h, 0c4h, 002h, 08bh, 046h, 0fch, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x2080; e8 -> 0x1a1d cross-cell
        DB 04dh, 0cbh                                  ; 0x2090
FN2092:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x2092
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x209f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 00bh, 0ffh, 075h, 00ch, 0b8h, 014h, 000h ; 0x20a4
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h, 008h, 057h, 00eh, 0e8h, 09bh ; 0x20b0; e8 -> 0x015c cross-cell
        DB 0e0h, 083h, 0c4h, 004h, 08bh, 0f0h, 00bh, 0f6h, 075h, 00ch, 0b8h, 015h, 000h, 05fh, 05eh, 08dh ; 0x20c0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh ; 0x20d0
        DB 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 056h, 090h, 00eh, 0e8h, 0b0h, 000h, 083h, 0c4h ; 0x20e0; e8 -> 0x219e intra-cell
        DB 00eh, 089h, 046h, 0fch, 056h, 00eh, 0e8h, 024h, 0f9h, 083h, 0c4h, 002h, 08bh, 046h, 0fch, 05fh ; 0x20f0; e8 -> 0x1a1d cross-cell
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2100
FN2108:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x2108
        DB 08eh, 0d8h, 0b8h, 002h, 000h                ; 0x2110
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2115 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0ffh, 076h, 008h, 0ffh, 076h          ; 0x211a
        DB 006h, 00eh, 0e8h, 0f4h, 0e0h, 083h, 0c4h, 004h, 08bh, 0f0h, 00bh, 0f6h, 075h, 00bh, 0b8h, 015h ; 0x2120; e8 -> 0x0219 cross-cell
        DB 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh ; 0x2130
        DB 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 056h, 090h, 00eh, 0e8h, 019h, 000h, 083h, 0c4h ; 0x2140; e8 -> 0x2167 intra-cell
        DB 00ch, 089h, 046h, 0fch, 056h, 00eh, 0e8h, 0c4h, 0f8h, 083h, 0c4h, 002h, 08bh, 046h, 0fch, 05eh ; 0x2150; e8 -> 0x1a1d cross-cell
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x2160
FN2167:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2167
        DB 0d8h, 033h, 0c0h                            ; 0x2170
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2173 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 068h, 020h, 000h, 0cch, 000h, 06ah, 000h ; 0x2178
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x2180
        DB 076h, 006h, 090h, 00eh, 0e8h, 03fh, 000h, 083h, 0c4h, 012h, 01fh, 05dh, 04dh, 0cbh ; 0x2190; e8 -> 0x21d6 intra-cell
FN219e:
        DB 08ch, 0d0h                                  ; 0x219e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x21a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x21aa 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h                                        ; 0x21af
        DB 068h, 020h, 000h, 0cch, 000h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x21b0
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 007h, 000h, 083h ; 0x21c0; e8 -> 0x21d6 intra-cell
        DB 0c4h, 012h, 01fh, 05dh, 04dh, 0cbh          ; 0x21d0
FN21d6:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x21d6
        DB 0b8h, 014h, 000h                            ; 0x21e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x21e3 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 033h, 0f6h, 016h ; 0x21e8
        DB 08dh, 046h, 0fch, 050h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 090h, 00eh, 0e8h ; 0x21f0; e8 -> 0x2280 intra-cell
        DB 07eh, 000h, 083h, 0c4h, 00ah, 08bh, 0f0h, 00bh, 0f6h, 075h, 00dh, 0ffh, 076h, 0fch, 090h, 00eh ; 0x2200
        DB 0e8h, 025h, 001h, 083h, 0c4h, 002h, 08bh, 0f0h, 00bh, 0f6h, 075h, 02fh, 016h, 08dh, 046h, 0ebh ; 0x2210; e8 -> 0x2338 intra-cell
        DB 050h, 066h, 0ffh, 076h, 014h, 016h, 08dh, 046h, 0ech, 050h, 016h, 08dh, 046h, 0f0h, 050h, 016h ; 0x2220
        DB 08dh, 046h, 0f4h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 0fch ; 0x2230
        DB 057h, 090h, 00eh, 0e8h, 01ah, 001h, 083h, 0c4h, 01eh, 08bh, 0f0h, 00bh, 0f6h, 075h, 011h, 08ah ; 0x2240; e8 -> 0x2360 intra-cell
        DB 046h, 0ebh, 050h, 0ffh, 076h, 0fch, 090h, 00eh, 0e8h, 001h, 003h, 083h, 0c4h, 004h, 08bh, 0f0h ; 0x2250; e8 -> 0x255c intra-cell
        DB 00bh, 0f6h, 075h, 011h, 0ffh, 076h, 0fch, 0ffh, 076h, 012h, 057h, 090h, 00eh, 0e8h, 014h, 003h ; 0x2260; e8 -> 0x2584 intra-cell
        DB 083h, 0c4h, 006h, 08bh, 0f0h, 08bh, 0c6h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2270
FN2280:
@Op3_2280$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 032h, 000h ; 0x2280
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x228d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0c7h, 046h, 0fch, 000h, 000h, 0c7h, 046h, 0fah, 000h, 000h ; 0x2292
        DB 00bh, 0f6h, 074h, 008h, 0c4h, 05eh, 00ch, 026h, 089h, 037h, 0ebh, 00ah, 00eh, 0e8h, 0e6h, 0ddh ; 0x22a0; e8 -> 0x0096 cross-cell
        DB 0c4h, 05eh, 00ch, 026h, 089h, 007h, 0c4h, 05eh, 00ch, 026h, 083h, 03fh, 000h, 074h, 06eh, 0c4h ; 0x22b0
        DB 05eh, 00ch, 026h, 0ffh, 037h, 06ah, 003h    ; 0x22c0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x22c7 9a +st3 -> IMPORT#1:7 EMITTED
        DB 016h, 08dh, 046h, 0cch                      ; 0x22cc
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x22d0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x22d7 9a +st3 -> IMPORT#2:88 EMITTED
        DB 0c6h, 046h, 0ebh, 000h                      ; 0x22dc
        DB 0c4h, 05eh, 00ch, 026h, 0ffh, 037h, 016h, 08dh, 046h, 0cch, 050h, 090h, 00eh, 0e8h, 0f7h, 002h ; 0x22e0; e8 -> 0x25e7 intra-cell
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0f0h, 00ah, 000h, 08dh, 046h, 0cch, 08ch, 056h, 0f4h, 089h, 046h ; 0x22f0
        DB 0f2h, 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 00ch, 026h, 0ffh, 037h, 016h ; 0x2300
        DB 08dh, 046h, 0f0h, 050h                      ; 0x2310
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x2314 9a +st3 -> IMPORT#1:377 EMITTED
        DB 00bh, 0c0h, 07dh, 010h, 090h, 00eh, 0e8h    ; 0x2319; e8 -> 0x2680 intra-cell
        DB 05eh, 003h, 0b8h, 00bh, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 08bh, 046h, 0fah ; 0x2320
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2330
FN2338:
@Op3_2338$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x2338
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x2340
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2344 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h                            ; 0x2349
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x234c 9a +st3 -> IMPORT#1:379 EMITTED
        DB 00bh, 0c0h, 07dh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x2351
FN2360:
@Op3_2360$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 07eh, 000h ; 0x2360
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x236d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 008h, 033h, 0ffh, 0c7h, 046h, 0f2h, 000h, 000h, 083h, 07eh ; 0x2372
        DB 006h, 000h, 075h, 00ch, 0b8h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2380
        DB 0ffh, 076h, 006h                            ; 0x2390
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x2393 9a +st3 -> IMPORT#2:18 EMITTED
        DB 0c4h, 05eh, 014h, 026h, 089h, 057h, 002h, 026h ; 0x2398
        DB 089h, 007h, 0c4h, 05eh, 014h, 066h, 026h, 083h, 03fh, 000h, 075h, 00ch, 0b8h, 003h, 000h, 05fh ; 0x23a0
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 014h, 026h, 0ffh, 077h, 002h, 026h ; 0x23b0
        DB 0ffh, 037h, 00eh, 0e8h, 02ch, 0e5h, 083h, 0c4h, 004h, 0c4h, 05eh, 018h, 026h, 089h, 057h, 002h ; 0x23c0; e8 -> 0x08f2 cross-cell
        DB 026h, 089h, 007h, 0c4h, 05eh, 010h, 08bh, 046h, 00ch, 026h, 089h, 007h, 0c4h, 05eh, 010h, 08bh ; 0x23d0
        DB 046h, 00eh, 026h, 089h, 047h, 002h, 0c4h, 05eh, 014h, 026h, 0c4h, 01fh, 066h, 026h, 0ffh, 077h ; 0x23e0
        DB 008h, 0c4h, 05eh, 014h, 026h, 0c4h, 01fh, 066h, 026h, 0ffh, 077h, 004h, 0ffh, 076h, 00ah, 0ffh ; 0x23f0
        DB 076h, 012h, 0ffh, 076h, 010h, 056h, 090h, 00eh, 0e8h, 0beh, 002h, 083h, 0c4h, 010h, 0c7h, 046h ; 0x2400; e8 -> 0x26c9 cross-cell
        DB 0f4h, 003h, 000h, 0e9h, 0ddh, 000h, 0c4h, 05eh, 020h, 026h, 0c6h, 007h, 001h, 0c7h, 046h, 0e4h ; 0x2410
        DB 001h, 000h, 0c7h, 046h, 0e6h, 001h, 000h, 08dh, 046h, 0e8h, 016h, 050h, 0ffh, 076h, 012h, 0ffh ; 0x2420; e8 -> 0x7442 cross-cell
        DB 076h, 010h, 0b9h, 008h, 000h                ; 0x2430
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x2435 9a +st3 -> (1,0x480f) EMITTED
        DB 0c7h, 046h, 0f4h, 018h, 000h, 056h          ; 0x243a
        DB 06ah, 008h, 06ah, 002h, 016h, 08dh, 046h, 0f4h, 050h, 066h, 06ah, 000h ; 0x2440
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x244c 9a +st3 -> IMPORT#1:38 EMITTED
        DB 089h, 046h, 0f0h, 0ebh, 075h, 083h, 07eh, 0f0h, 000h, 074h, 014h, 056h, 06ah, 018h, 06ah ; 0x2451
        DB 00ch, 016h, 08dh, 046h, 0e4h, 050h, 016h, 08dh, 046h, 0e4h, 050h ; 0x2460
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x246b 9a +st3 -> IMPORT#1:38 EMITTED
        DB 047h, 08bh, 0c7h, 050h, 01eh, 068h, 0c4h, 003h, 016h, 08dh, 046h, 080h, 050h ; 0x2470
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x247d 9a +st3 -> IMPORT#3:420 EMITTED
        DB 083h, 0c4h, 00ah, 0ffh, 036h, 0c8h, 046h, 068h, 093h, 001h, 016h, 08dh, 046h, 080h ; 0x2482
        DB 050h                                        ; 0x2490
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2491 9a +st3 -> IMPORT#3:92 EMITTED
        DB 066h, 0ffh, 076h, 01ch, 0c4h, 05eh, 018h, 026h, 0ffh, 077h ; 0x2496
        DB 002h, 026h, 0ffh, 037h, 0c4h, 05eh, 014h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0ffh, 076h ; 0x24a0
        DB 0e4h, 0ffh, 076h, 0e6h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 056h ; 0x24b0
        DB 090h, 00eh, 0e8h, 096h, 003h, 083h, 0c4h, 01ah, 089h, 046h, 0f2h, 056h, 06ah, 003h, 06ah, 000h ; 0x24c0; e8 -> 0x285b cross-cell
        DB 066h, 06ah, 000h, 016h, 08dh, 046h, 0f6h, 050h ; 0x24d0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x24d8 9a +st3 -> IMPORT#1:38 EMITTED
        DB 00bh, 0c0h, 074h                            ; 0x24dd
        DB 010h, 016h, 08dh, 046h, 0f6h, 050h          ; 0x24e0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x24e6 9a +st3 -> IMPORT#3:75 EMITTED
        DB 00bh, 0c0h, 00fh, 084h, 065h                ; 0x24eb
        DB 0ffh, 0ebh, 05dh, 0c4h, 05eh, 020h, 026h, 0c6h, 007h, 000h, 08dh, 046h, 0f6h, 016h, 050h, 0ffh ; 0x24f0
        DB 076h, 012h, 0ffh, 076h, 010h, 0b9h, 008h, 000h ; 0x2500
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x2508 9a +st3 -> (1,0x480f) EMITTED
        DB 0ffh, 036h, 0c8h                            ; 0x250d
        DB 046h, 068h, 093h, 001h, 01eh, 068h, 0dch, 003h ; 0x2510
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2518 9a +st3 -> IMPORT#3:92 EMITTED
        DB 066h, 0ffh, 076h                            ; 0x251d
        DB 01ch, 0c4h, 05eh, 018h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0c4h, 05eh, 014h, 026h, 0ffh ; 0x2520
        DB 077h, 002h, 026h, 0ffh, 037h, 06ah, 001h, 06ah, 001h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h ; 0x2530
        DB 012h, 0ffh, 076h, 010h, 056h, 090h, 00eh, 0e8h, 011h, 003h, 083h, 0c4h, 01ah, 089h, 046h, 0f2h ; 0x2540; e8 -> 0x285b cross-cell
        DB 08bh, 046h, 0f2h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2550
FN255c:
@Op3_255c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x255c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2560
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2568 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h                            ; 0x256d
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x2570 9a +st3 -> IMPORT#1:380 EMITTED
        DB 00bh, 0c0h, 07dh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x2575
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x2580
FN2584:
@Op3_2584$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h ; 0x2584
        DB 000h                                        ; 0x2590
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2591 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00ah, 0c7h, 046h, 0fch, 000h, 000h ; 0x2596
        DB 033h, 0ffh, 083h, 03eh, 0c4h, 000h, 000h, 075h, 00dh, 056h ; 0x25a0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x25aa 9a +st3 -> IMPORT#1:378 EMITTED
        DB 00bh                                        ; 0x25af
        DB 0c0h, 07dh, 003h, 0bfh, 011h, 000h          ; 0x25b0
        CALL    FAR PTR @Op21_1241$qnv                 ; 0x25b6 9a +st3 -> (21,0x1241) EMITTED
        DB 050h, 06ah, 001h                            ; 0x25bb
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x25be 9a +st3 -> IMPORT#3:34 EMITTED
        DB 090h, 00eh, 0e8h, 0b8h, 000h, 083h, 07eh, 008h, 000h, 075h, 006h, 056h ; 0x25c3; e8 -> 0x2680 intra-cell
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x25cf 9a +st3 -> IMPORT#1:68 EMITTED
        DB 0ffh, 076h, 006h                            ; 0x25d4
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x25d7 9a +st3 -> IMPORT#2:19 EMITTED
        DB 08bh, 0c7h, 05fh, 05eh                      ; 0x25dc
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x25e0
FN25e7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x25e7
        DB 0d8h, 0b8h, 046h, 000h                      ; 0x25f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x25f4 9a +st3 -> (1,0x41cb) EMITTED
        DB 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 0ffh    ; 0x25f9; st2@0x25fa (3,0x0000) RAW/DEBT; st5@0x25fd (3,0x2b10) RAW/DEBT
        DB 036h, 004h, 02dh                            ; 0x2600
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x2603 9a +st3 -> IMPORT#2:51 EMITTED
        DB 089h, 016h, 0cch, 046h, 0a3h, 0cah, 046h, 0ffh ; 0x2608
        DB 036h, 004h, 02dh, 01eh, 068h, 0bah, 000h    ; 0x2610
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2617 9a +st3 -> IMPORT#3:23 EMITTED
        DB 050h, 0ffh, 036h, 0cch                      ; 0x261c
        DB 046h, 0ffh, 036h, 0cah, 046h                ; 0x2620
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2625 9a +st3 -> IMPORT#3:89 EMITTED
        DB 0a3h, 0c8h, 046h, 0ffh, 076h, 008h          ; 0x262a
        DB 0ffh, 076h, 006h, 01eh, 068h, 0f9h, 003h, 016h, 08dh, 046h, 0b8h, 050h ; 0x2630
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x263c 9a +st3 -> IMPORT#3:420 EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 036h, 0c8h, 046h, 068h, 091h, 001h, 016h, 08dh, 046h, 0b8h, 050h ; 0x2641
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2650 9a +st3 -> IMPORT#3:92 EMITTED
        DB 0c7h, 006h, 0c4h, 000h, 000h, 000h, 0ffh, 076h, 00ah, 068h, 0ffh ; 0x2655; st2@0x265f (3,0x0000) RAW/DEBT
        DB 0ffh, 068h, 0ffh, 0ffh                      ; 0x2660; st5@0x2662 (3,0x2aa9) RAW/DEBT
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x2664 9a +st3 -> IMPORT#1:381 EMITTED
        DB 00bh, 0c0h, 07dh, 00ah, 0b8h, 00dh, 000h    ; 0x2669
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2670
FN2680:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2680
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x268c 9a +st3 -> (1,0x41cb) EMITTED
        DB 083h, 03eh, 0c8h, 046h, 000h, 074h, 009h, 0ffh, 036h, 0c8h, 046h ; 0x2691
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x269c 9a +st3 -> IMPORT#3:53 EMITTED
        DB 0c7h, 006h, 0c8h, 046h, 000h, 000h, 066h, 083h, 03eh, 0cah, 046h, 000h, 074h, 00dh, 0ffh ; 0x26a1
        DB 036h, 0cch, 046h, 0ffh, 036h, 0cah, 046h    ; 0x26b0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x26b7 9a +st3 -> IMPORT#2:52 EMITTED
        DB 066h, 0c7h, 006h, 0cah                      ; 0x26bc
        DB 046h, 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x26c0

; DEBT rows:
;   0x25fa st2 -> (3,0x0000)
;   0x25fd st5 -> (3,0x2b10)
;   0x265f st2 -> (3,0x0000)
;   0x2662 st5 -> (3,0x2aa9)

SEG03C  ENDS
        END
