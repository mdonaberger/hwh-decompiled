; U6C92BF7.ASM - UNLOCK.EXE ord-3 cell [0x26c9,0x2bf7) (1326 B of 11255; seg 3 gid 0x1010, module_utility (api band)).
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
; zone md5 11d35cb62073305342509a1dd869a8c7 fixups 72 span 1326 B
; DEBT CLASSES: st3 -> (1,*) CRT x70, (21,*) x1, (IMP,*) x238 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no publics this round); IMP:x284 -> @OpIMP umbrellas (IMPORT#0/#1/#2/#3 band, 4 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x48 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w5): TASM /ml /t; SEG03C group in both EXE RSPs target-offset order (this chain slots between the shrunk S43PA2 pad (now SEG02C only) and the new S43PA2B pad (SEG04C..SEG06C); DEF ordinal 3 by first appearance); BYTE SEGDEF at the 0x26c9 start; mints 0 (zero standing scaffolds - zero publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w5, org run 20261024-0800, lane ExeW5. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_11dd$qnv:FAR
        EXTRN   @Op1_1410$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @OpIMP_0000$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op3_2a91$qnv
        PUBLIC  @Op3_2bb9$qnv

SEG03C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG03C

FN26c9:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x26c9
        DB 01eh, 08eh, 0d8h, 0b8h, 012h, 000h          ; 0x26d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x26d6 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 006h                ; 0x26db
        DB 00bh, 0f6h, 075h, 009h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 056h, 06ah, 008h ; 0x26e0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x26f0 9a +st3 -> IMPORT#1:80 EMITTED
        DB 08bh, 0f8h, 056h, 06ah, 00ah                ; 0x26f5
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x26fa 9a +st3 -> IMPORT#1:80 EMITTED
        DB 089h                                        ; 0x26ff
        DB 046h, 0fch, 056h, 06ah, 058h                ; 0x2700
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x2705 9a +st3 -> IMPORT#1:80 EMITTED
        DB 089h, 046h, 0fah, 056h, 06ah, 05ah          ; 0x270a
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x2710 9a +st3 -> IMPORT#1:80 EMITTED
        DB 089h, 046h, 0f8h, 08bh, 046h, 00ch, 03dh, 001h, 000h, 074h, 00fh ; 0x2715
        DB 03dh, 002h, 000h, 00fh, 084h, 0c3h, 000h, 03dh, 003h, 000h, 074h, 07ch, 0e9h, 0bbh, 000h, 0c4h ; 0x2720
        DB 05eh, 008h, 026h, 0c7h, 047h, 002h, 000h, 000h, 0c4h, 05eh, 008h, 026h, 0c7h, 007h, 000h, 000h ; 0x2730
        DB 066h, 08bh, 046h, 012h, 066h, 089h, 046h, 0f0h, 0c7h, 046h, 0f4h, 000h, 000h, 0c7h, 046h, 0f6h ; 0x2740
        DB 000h, 000h, 09bh, 0dfh, 06eh, 0f0h, 089h, 07eh, 0f0h, 09bh, 0dfh, 046h, 0f0h, 09bh, 0deh, 0c9h ; 0x2750; st5@0x2752 IMPORT#2:0 RAW/DEBT; st5@0x2759 IMPORT#2:0 RAW/DEBT; st5@0x275d IMPORT#2:0 RAW/DEBT
        DB 08bh, 046h, 0f8h, 089h, 046h, 0f0h, 09bh, 0dfh, 046h, 0f0h, 09bh, 0deh, 0c9h, 066h, 08bh, 046h ; 0x2760; st5@0x2766 IMPORT#2:0 RAW/DEBT; st5@0x276a IMPORT#2:0 RAW/DEBT
        DB 00eh, 066h, 089h, 046h, 0f0h, 0c7h, 046h, 0f4h, 000h, 000h, 0c7h, 046h, 0f6h, 000h, 000h, 09bh ; 0x2770; st5@0x277f IMPORT#2:0 RAW/DEBT
        DB 0dfh, 06eh, 0f0h, 08bh, 046h, 0fah, 089h, 046h, 0f0h, 09bh, 0dfh, 046h, 0f0h, 09bh, 0deh, 0c9h ; 0x2780; st5@0x2789 IMPORT#2:0 RAW/DEBT; st5@0x278d IMPORT#2:0 RAW/DEBT
        DB 09bh, 0deh, 0f9h                            ; 0x2790; st5@0x2790 IMPORT#2:0 RAW/DEBT
        CALL    FAR PTR @Op1_11dd$qnv                  ; 0x2793 9a +st3 -> (1,0x11dd) EMITTED
        DB 0c4h, 05eh, 008h, 026h, 089h, 047h, 006h, 0c4h ; 0x2798
        DB 05eh, 008h, 026h, 089h, 07fh, 004h, 0ebh, 066h, 0c4h, 05eh, 008h, 026h, 08bh, 007h, 089h, 046h ; 0x27a0
        DB 0eeh, 0c4h, 05eh, 008h, 026h, 08bh, 047h, 002h, 089h, 046h, 0ech, 0c4h, 05eh, 008h, 026h, 0c7h ; 0x27b0
        DB 047h, 002h, 000h, 000h, 0c4h, 05eh, 008h, 026h, 0c7h, 007h, 000h, 000h, 08bh, 046h, 0ech, 0f7h ; 0x27c0
        DB 06eh, 012h, 0c4h, 05eh, 008h, 026h, 089h, 047h, 006h, 08bh, 046h, 0eeh, 0f7h, 06eh, 00eh, 0c4h ; 0x27d0
        DB 05eh, 008h, 026h, 089h, 047h, 004h, 0ebh, 026h, 0ebh, 024h, 0c4h, 05eh, 008h, 026h, 0c7h, 047h ; 0x27e0
        DB 002h, 000h, 000h, 0c4h, 05eh, 008h, 026h, 0c7h, 007h, 000h, 000h, 0c4h, 05eh, 008h, 08bh, 046h ; 0x27f0
        DB 0fch, 026h, 089h, 047h, 006h, 0c4h, 05eh, 008h, 026h, 089h, 07fh, 004h, 0ebh, 000h, 05fh, 05eh ; 0x2800
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x2810
FN2817:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2817
        DB 0d8h, 033h, 0c0h                            ; 0x2820
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2823 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 068h, 020h, 000h, 0cch, 000h, 0ffh, 076h ; 0x2828
        DB 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h ; 0x2830
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x2840
        DB 00eh, 0e8h, 007h, 000h, 083h, 0c4h, 01ah, 01fh, 05dh, 04dh, 0cbh ; 0x2850; e8 -> 0x285b intra-cell
FN285b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x285b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 024h, 000h ; 0x2860
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2868 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h                            ; 0x286d
        DB 083h, 07eh, 012h, 000h, 00fh, 084h, 087h, 001h, 0c4h, 05eh, 008h, 026h, 08bh, 047h, 004h, 089h ; 0x2870
        DB 046h, 0e2h, 09bh, 0dfh, 046h, 0e2h, 0c4h, 05eh, 008h, 026h, 08bh, 007h, 089h, 046h, 0e2h, 09bh ; 0x2880; st5@0x2882 IMPORT#2:0 RAW/DEBT; st5@0x288f IMPORT#2:0 RAW/DEBT
        DB 0dfh, 046h, 0e2h, 09bh, 0deh, 0e9h, 0c4h, 05eh, 014h, 066h, 026h, 08bh, 047h, 004h, 066h, 089h ; 0x2890; st5@0x2893 IMPORT#2:0 RAW/DEBT
        DB 046h, 0e2h, 09bh, 0dbh, 046h, 0e2h, 09bh, 0deh, 0f9h, 09bh, 0ddh, 05eh, 0eeh, 090h, 09bh, 0c4h ; 0x28a0; st5@0x28a2 IMPORT#2:0 RAW/DEBT; st5@0x28a6 IMPORT#2:0 RAW/DEBT; st5@0x28a9 IMPORT#2:0 RAW/DEBT; st5@0x28ad IMPORT#3:0 RAW/DEBT
        DB 05eh, 008h, 026h, 08bh, 047h, 006h, 089h, 046h, 0e2h, 09bh, 0dfh, 046h, 0e2h, 0c4h, 05eh, 008h ; 0x28b0; st5@0x28b9 IMPORT#2:0 RAW/DEBT
        DB 026h, 08bh, 047h, 002h, 089h, 046h, 0e2h, 09bh, 0dfh, 046h, 0e2h, 09bh, 0deh, 0e9h, 0c4h, 05eh ; 0x28c0; st5@0x28c7 IMPORT#2:0 RAW/DEBT; st5@0x28cb IMPORT#2:0 RAW/DEBT
        DB 014h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0e2h, 09bh, 0dbh, 046h, 0e2h, 09bh, 0deh ; 0x28d0; st5@0x28da IMPORT#2:0 RAW/DEBT; st5@0x28de IMPORT#2:0 RAW/DEBT
        DB 0f9h, 09bh, 0ddh, 05eh, 0e6h, 016h, 090h, 09bh, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 00ah, 0ffh ; 0x28e0; st5@0x28e1 IMPORT#2:0 RAW/DEBT; st5@0x28e6 IMPORT#3:0 RAW/DEBT
        DB 076h, 008h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x28f0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x28f8 9a +st3 -> IMPORT#3:79 EMITTED
        DB 016h, 08dh, 046h                            ; 0x28fd
        DB 0f6h, 050h                                  ; 0x2900
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2902 9a +st3 -> IMPORT#3:75 EMITTED
        DB 00bh, 0c0h, 00fh, 085h, 0f2h, 000h, 0c4h, 05eh, 008h ; 0x2907
        DB 08bh, 046h, 0f6h, 026h, 02bh, 007h, 089h, 046h, 0e2h, 09bh, 0dfh, 046h, 0e2h, 09bh, 0dch, 076h ; 0x2910; st5@0x2919 IMPORT#2:0 RAW/DEBT; st5@0x291d IMPORT#2:0 RAW/DEBT
        DB 0eeh, 09bh, 0d8h, 006h, 007h, 004h          ; 0x2920; st5@0x2921 IMPORT#2:0 RAW/DEBT
        CALL    FAR PTR @Op1_11dd$qnv                  ; 0x2926 9a +st3 -> (1,0x11dd) EMITTED
        DB 089h, 046h, 0dah, 0c4h, 05eh                ; 0x292b
        DB 008h, 08bh, 046h, 0f8h, 026h, 02bh, 047h, 002h, 089h, 046h, 0e2h, 09bh, 0dfh, 046h, 0e2h, 09bh ; 0x2930; st5@0x293b IMPORT#2:0 RAW/DEBT; st5@0x293f IMPORT#2:0 RAW/DEBT
        DB 0dch, 076h, 0e6h, 09bh, 0d8h, 006h, 007h, 004h ; 0x2940; st5@0x2943 IMPORT#2:0 RAW/DEBT
        CALL    FAR PTR @Op1_11dd$qnv                  ; 0x2948 9a +st3 -> (1,0x11dd) EMITTED
        DB 089h, 046h, 0dch                            ; 0x294d
        DB 08bh, 046h, 0dah, 089h, 046h, 0e2h, 09bh, 0dfh, 046h, 0e2h, 08bh, 046h, 0fah, 02bh, 046h, 0f6h ; 0x2950; st5@0x2956 IMPORT#2:0 RAW/DEBT
        DB 089h, 046h, 0e2h, 09bh, 0dfh, 046h, 0e2h, 09bh, 0dch, 076h, 0eeh, 09bh, 0deh, 0c1h, 09bh, 0d8h ; 0x2960; st5@0x2963 IMPORT#2:0 RAW/DEBT; st5@0x2967 IMPORT#2:0 RAW/DEBT; st5@0x296b IMPORT#2:0 RAW/DEBT; st5@0x296e IMPORT#2:0 RAW/DEBT
        DB 006h, 007h, 004h                            ; 0x2970
        CALL    FAR PTR @Op1_11dd$qnv                  ; 0x2973 9a +st3 -> (1,0x11dd) EMITTED
        DB 089h, 046h, 0deh, 08bh, 046h, 0dch, 089h, 046h ; 0x2978
        DB 0e2h, 09bh, 0dfh, 046h, 0e2h, 08bh, 046h, 0fch, 02bh, 046h, 0f8h, 089h, 046h, 0e2h, 09bh, 0dfh ; 0x2980; st5@0x2981 IMPORT#2:0 RAW/DEBT; st5@0x298e IMPORT#2:0 RAW/DEBT
        DB 046h, 0e2h, 09bh, 0dch, 076h, 0e6h, 09bh, 0deh, 0c1h, 09bh, 0d8h, 006h, 007h, 004h ; 0x2990; st5@0x2992 IMPORT#2:0 RAW/DEBT; st5@0x2996 IMPORT#2:0 RAW/DEBT; st5@0x2999 IMPORT#2:0 RAW/DEBT
        CALL    FAR PTR @Op1_11dd$qnv                  ; 0x299e 9a +st3 -> (1,0x11dd) EMITTED
        DB 089h, 046h, 0e0h, 0ffh, 076h, 006h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f8h, 08bh ; 0x29a3
        DB 046h, 0fah, 02bh, 046h, 0f6h, 050h, 08bh, 046h, 0fch, 02bh, 046h, 0f8h, 050h, 0ffh, 076h, 0dah ; 0x29b0
        DB 0c4h, 05eh, 014h, 026h, 08bh, 047h, 008h, 02bh, 046h, 0dch, 08bh, 056h, 0e0h, 02bh, 056h, 0dch ; 0x29c0
        DB 02bh, 0c2h, 050h, 08bh, 046h, 0deh, 02bh, 046h, 0dah, 050h, 08bh, 046h, 0e0h, 02bh, 046h, 0dch ; 0x29d0
        DB 050h, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 06ah, 000h, 066h ; 0x29e0
        DB 0ffh, 076h, 01ch                            ; 0x29f0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x29f3 9a +st3 -> IMPORT#1:439 EMITTED
        DB 00bh, 0c0h, 075h, 003h, 0beh, 009h, 000h, 08bh ; 0x29f8
        DB 0c6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2a00
FN2a09:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x2a09
        DB 01eh, 08eh, 0d8h, 0b8h, 034h, 000h          ; 0x2a10
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2a16 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 034h, 06ah, 000h, 016h                ; 0x2a1b
        DB 08dh, 046h, 0cah, 050h                      ; 0x2a20
        CALL    FAR PTR @Op1_1410$qnv                  ; 0x2a24 9a +st3 -> (1,0x1410) EMITTED
        DB 083h, 0c4h, 008h, 066h, 0c7h, 046h, 0cah    ; 0x2a29
        DB 034h, 000h, 000h, 000h, 0c7h, 046h, 0ceh, 000h, 000h, 0a1h, 050h, 004h, 089h, 046h, 0d0h, 0a1h ; 0x2a30
        DB 052h, 004h, 089h, 046h, 0d2h, 066h, 0c7h, 046h, 0d6h, 002h, 001h, 004h, 000h, 066h, 083h, 04eh ; 0x2a40
        DB 0d6h, 00ch, 033h, 0c0h, 089h, 046h, 0dch, 089h, 046h, 0dah, 0c7h, 046h, 0deh, 000h, 000h, 0c7h ; 0x2a50
        DB 046h, 0e0h, 0feh, 0ffh, 016h, 08dh, 046h, 0cah, 050h ; 0x2a60
        CALL    FAR PTR @OpIMP_0000$qnv                ; 0x2a69 9a +st3 -> IMPORT#0:20 EMITTED
        DB 00bh, 0c0h                                  ; 0x2a6e
        DB 074h, 016h, 08bh, 046h, 0d0h, 0a3h, 050h, 004h, 08bh, 046h, 0d2h, 0a3h, 052h, 004h, 08bh, 046h ; 0x2a70
        DB 0d4h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x2a80
        DB 0cbh                                        ; 0x2a90
FN2a91:
@Op3_2a91$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2a91
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2a9d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a1h, 0c4h, 000h, 01fh, 05dh, 04dh, 0cbh    ; 0x2aa2
FN2aa9:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x2aa9
        DB 01eh, 08eh, 0d8h, 0b8h, 012h, 000h          ; 0x2ab0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2ab6 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ebh, 026h, 0ffh, 036h, 0c8h                ; 0x2abb
        DB 046h, 016h, 08dh, 046h, 0ech, 050h          ; 0x2ac0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2ac6 9a +st3 -> IMPORT#3:90 EMITTED
        DB 00bh, 0c0h, 075h, 014h, 016h                ; 0x2acb
        DB 08dh, 046h, 0ech, 050h                      ; 0x2ad0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2ad4 9a +st3 -> IMPORT#3:113 EMITTED
        DB 016h, 08dh, 046h, 0ech, 050h                ; 0x2ad9
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2ade 9a +st3 -> IMPORT#3:114 EMITTED
        DB 016h, 08dh, 046h, 0ech, 050h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 001h ; 0x2ae3
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2af0 9a +st3 -> IMPORT#3:109 EMITTED
        DB 00bh, 0c0h, 075h, 0c4h, 083h, 03eh, 0c4h, 000h, 000h, 075h, 005h ; 0x2af5
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cah, 004h, 000h ; 0x2b00
FN2b10:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 064h, 000h ; 0x2b10
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2b1d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00eh, 08bh, 046h, 00ch, 03dh, 010h, 001h, 074h, 007h, 03dh, 011h ; 0x2b22
        DB 001h, 074h, 058h, 0ebh, 078h, 080h, 03eh, 0ceh, 046h, 000h, 074h, 022h, 080h, 03eh, 000h, 047h ; 0x2b30
        DB 000h, 074h, 01bh, 01eh, 068h, 000h, 047h, 01eh, 068h, 0ceh, 046h, 01eh, 068h, 00bh, 004h, 016h ; 0x2b40
        DB 08dh, 046h, 09ah, 050h                      ; 0x2b50
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2b54 9a +st3 -> IMPORT#3:420 EMITTED
        DB 083h, 0c4h, 010h, 0ebh, 004h, 0c6h, 046h    ; 0x2b59
        DB 09ah, 000h, 056h, 068h, 092h, 001h, 016h, 08dh, 046h, 09ah, 050h ; 0x2b60
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2b6b 9a +st3 -> IMPORT#3:92 EMITTED
        DB 056h, 06ah, 002h                            ; 0x2b70
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2b73 9a +st3 -> IMPORT#3:91 EMITTED
        DB 050h                                        ; 0x2b78
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2b79 9a +st3 -> IMPORT#3:22 EMITTED
        DB 0b8h, 001h                                  ; 0x2b7e
        DB 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cah, 00ah, 000h, 0c7h, 006h, 0c4h, 000h, 001h ; 0x2b80
        DB 000h, 056h, 068h, 093h, 001h, 01eh, 068h, 017h, 004h ; 0x2b90
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2b99 9a +st3 -> IMPORT#3:92 EMITTED
        DB 0b8h, 001h                                  ; 0x2b9e
        DB 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cah, 00ah, 000h, 0ebh, 000h, 033h, 0c0h, 05eh ; 0x2ba0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cah, 00ah, 000h ; 0x2bb0
FN2bb9:
@Op3_2bb9$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x2bb9
        DB 01eh, 08eh, 0d8h, 0b8h, 03ch, 000h          ; 0x2bc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2bc6 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 01eh, 068h                ; 0x2bcb
        DB 039h, 004h, 016h, 08dh, 046h, 0c2h, 050h    ; 0x2bd0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2bd7 9a +st3 -> IMPORT#3:420 EMITTED
        DB 083h, 0c4h, 00ah, 0ffh                      ; 0x2bdc
        DB 036h, 0c8h, 046h, 068h, 093h, 001h, 016h, 08dh, 046h, 0c2h, 050h ; 0x2be0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x2beb 9a +st3 -> IMPORT#3:92 EMITTED
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x2bf0

; DEBT rows:
;   0x2752 st5 -> IMPORT#2:0
;   0x2759 st5 -> IMPORT#2:0
;   0x275d st5 -> IMPORT#2:0
;   0x2766 st5 -> IMPORT#2:0
;   0x276a st5 -> IMPORT#2:0
;   0x277f st5 -> IMPORT#2:0
;   0x2789 st5 -> IMPORT#2:0
;   0x278d st5 -> IMPORT#2:0
;   0x2790 st5 -> IMPORT#2:0
;   0x2882 st5 -> IMPORT#2:0
;   0x288f st5 -> IMPORT#2:0
;   0x2893 st5 -> IMPORT#2:0
;   0x28a2 st5 -> IMPORT#2:0
;   0x28a6 st5 -> IMPORT#2:0
;   0x28a9 st5 -> IMPORT#2:0
;   0x28ad st5 -> IMPORT#3:0
;   0x28b9 st5 -> IMPORT#2:0
;   0x28c7 st5 -> IMPORT#2:0
;   0x28cb st5 -> IMPORT#2:0
;   0x28da st5 -> IMPORT#2:0
;   0x28de st5 -> IMPORT#2:0
;   0x28e1 st5 -> IMPORT#2:0
;   0x28e6 st5 -> IMPORT#3:0
;   0x2919 st5 -> IMPORT#2:0
;   0x291d st5 -> IMPORT#2:0
;   0x2921 st5 -> IMPORT#2:0
;   0x293b st5 -> IMPORT#2:0
;   0x293f st5 -> IMPORT#2:0
;   0x2943 st5 -> IMPORT#2:0
;   0x2956 st5 -> IMPORT#2:0
;   0x2963 st5 -> IMPORT#2:0
;   0x2967 st5 -> IMPORT#2:0
;   0x296b st5 -> IMPORT#2:0
;   0x296e st5 -> IMPORT#2:0
;   0x2981 st5 -> IMPORT#2:0
;   0x298e st5 -> IMPORT#2:0
;   0x2992 st5 -> IMPORT#2:0
;   0x2996 st5 -> IMPORT#2:0
;   0x2999 st5 -> IMPORT#2:0

SEG03C  ENDS
        END
