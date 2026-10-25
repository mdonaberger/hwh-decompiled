; U895201F.ASM - UNLOCK.EXE ord-3 cell [0x1895,0x201f) (1930 B of 11255; seg 3 gid 0x1010, module_utility (api band)).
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
; zone md5 8d83f564eab422567ee36465a47f454f fixups 47 span 1930 B
; DEBT CLASSES: st3 -> (1,*) CRT x70, (21,*) x1, (IMP,*) x238 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no publics this round); IMP:x284 -> @OpIMP umbrellas (IMPORT#0/#1/#2/#3 band, 4 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x48 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w5): TASM /ml /t; SEG03C group in both EXE RSPs target-offset order (this chain slots between the shrunk S43PA2 pad (now SEG02C only) and the new S43PA2B pad (SEG04C..SEG06C); DEF ordinal 3 by first appearance); BYTE SEGDEF at the 0x1895 start; mints 0 (zero standing scaffolds - zero publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w5, org run 20261024-0800, lane ExeW5. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR

SEG03C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG03C

FN1895:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1895
        DB 0a6h, 000h                                  ; 0x18a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x18a2 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 006h, 00bh, 0f6h, 075h, 00ch ; 0x18a7
        DB 0b8h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h, 00ah, 0ffh ; 0x18b0
        DB 076h, 008h, 016h, 08dh, 086h, 058h, 0ffh, 050h, 068h, 002h, 010h ; 0x18c0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x18cb 9a +st3 -> IMPORT#2:74 EMITTED
        DB 08bh, 0f8h, 083h, 0ffh, 0ffh, 075h, 003h, 0e9h, 02ah, 001h, 056h ; 0x18d0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x18db 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 00ch, 0b8h, 003h, 000h ; 0x18e0
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 03fh ; 0x18f0
        DB 028h, 074h, 011h, 056h                      ; 0x1900
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1904 9a +st3 -> IMPORT#2:19 EMITTED
        DB 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh    ; 0x1909
        DB 01fh, 05dh, 04dh, 0cbh, 0c7h, 046h, 0e0h, 042h, 04dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh ; 0x1910
        DB 0e8h, 09eh, 0f0h, 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 0c4h, 05eh, 0fah, 066h, 026h, 003h ; 0x1920; e8 -> 0x09c1 cross-cell
        DB 007h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 010h, 001h, 074h, 00bh ; 0x1930
        DB 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 010h, 002h, 075h, 00eh, 0c4h, 05eh, 0fah, 066h, 026h ; 0x1940
        DB 08bh, 047h, 014h, 066h, 001h, 046h, 0f6h, 0ebh, 03fh, 0c4h, 05eh, 0fah, 066h, 026h, 00fh, 0b7h ; 0x1950
        DB 047h, 00eh, 0c4h, 05eh, 0fah, 066h, 026h, 00fh, 0afh, 047h, 004h, 066h, 083h, 0c0h, 01fh, 066h ; 0x1960
        DB 0c1h, 0e8h, 005h, 066h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 0fah, 066h, 026h, 00fh, 0afh, 047h, 008h ; 0x1970; e8 -> 0x7f79 cross-cell
        DB 066h, 089h, 046h, 0eeh, 066h, 08bh, 046h, 0eeh, 066h, 001h, 046h, 0f6h, 0c4h, 05eh, 0fah, 066h ; 0x1980
        DB 08bh, 046h, 0eeh, 066h, 026h, 089h, 047h, 014h, 066h, 08bh, 046h, 0f6h, 066h, 083h, 0c0h, 00eh ; 0x1990
        DB 066h, 089h, 046h, 0e2h, 0c7h, 046h, 0e6h, 000h, 000h, 0c7h, 046h, 0e8h, 000h, 000h, 0ffh, 076h ; 0x19a0; e8 -> 0x19ae intra-cell
        DB 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 009h, 0f0h, 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 0c4h ; 0x19b0; e8 -> 0x09c1 cross-cell
        DB 05eh, 0fah, 066h, 026h, 003h, 007h, 066h, 083h, 0c0h, 00eh, 066h, 089h, 046h, 0eah, 057h, 016h ; 0x19c0
        DB 08dh, 046h, 0e0h, 050h, 06ah, 00eh          ; 0x19d0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x19d6 9a +st3 -> IMPORT#2:86 EMITTED
        DB 057h, 0ffh, 076h, 0fch, 0ffh                ; 0x19db
        DB 076h, 0fah, 066h, 0ffh, 076h, 0f6h, 090h, 00eh, 0e8h, 03fh, 005h, 089h, 056h, 0f4h, 089h, 046h ; 0x19e0; e8 -> 0x1f2a intra-cell
        DB 0f2h, 056h                                  ; 0x19f0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x19f2 9a +st3 -> IMPORT#2:19 EMITTED
        DB 057h                                        ; 0x19f7
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x19f8 9a +st3 -> IMPORT#2:81 EMITTED
        DB 066h, 083h, 07eh                            ; 0x19fd
        DB 0f2h, 000h, 075h, 00eh, 0b8h, 004h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1a00
        DB 0ebh, 002h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1a10
FN1a1d:
        DB 08ch, 0d0h, 090h                            ; 0x1a1d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1a20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1a29 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h                                  ; 0x1a2e
        DB 006h                                        ; 0x1a30
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1a31 9a +st3 -> IMPORT#2:17 EMITTED
        DB 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh          ; 0x1a36
FN1a3c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x1a3c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01eh, 000h ; 0x1a40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1a49 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h                                  ; 0x1a4e
        DB 08bh, 07eh, 006h, 057h, 00eh, 0e8h, 0a8h, 0e5h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h ; 0x1a50; e8 -> 0x0000 cross-cell
        DB 010h, 083h, 0c4h, 002h, 066h, 089h, 046h, 0fah, 06ah, 002h, 066h, 068h, 028h, 004h, 000h, 000h ; 0x1a60
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1a70 9a +st3 -> IMPORT#2:15 EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 003h, 0e9h, 095h, 001h, 056h ; 0x1a75
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1a7f 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0f4h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 075h ; 0x1a84
        DB 011h, 056h                                  ; 0x1a90
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1a92 9a +st3 -> IMPORT#2:17 EMITTED
        DB 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1a97
        DB 04dh, 0cbh, 057h, 016h, 08dh, 046h, 0e0h, 050h, 06ah, 00eh ; 0x1aa0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1aaa 9a +st3 -> IMPORT#2:82 EMITTED
        DB 03dh                                        ; 0x1aaf
        DB 00eh, 000h, 074h, 003h, 0e9h, 050h, 001h, 081h, 07eh, 0e0h, 042h, 04dh, 074h, 003h, 0e9h, 046h ; 0x1ab0
        DB 001h, 057h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 06ah, 028h ; 0x1ac0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1aca 9a +st3 -> IMPORT#2:82 EMITTED
        DB 03dh                                        ; 0x1acf
        DB 028h, 000h, 074h, 003h, 0e9h, 030h, 001h, 0c4h, 05eh, 0f2h, 066h, 026h, 083h, 03fh, 00ch, 075h ; 0x1ad0
        DB 003h, 0e9h, 023h, 001h, 0c4h, 05eh, 0f2h, 026h, 08bh, 047h, 020h, 089h, 046h, 0f8h, 083h, 07eh ; 0x1ae0
        DB 0f8h, 000h, 075h, 019h, 0c4h, 05eh, 0f2h, 026h, 083h, 07fh, 00eh, 018h, 074h, 00fh, 0c4h, 05eh ; 0x1af0
        DB 0f2h, 026h, 08ah, 04fh, 00eh, 0b8h, 001h, 000h, 0d3h, 0e0h, 089h, 046h, 0f8h, 0c4h, 05eh, 0f2h ; 0x1b00
        DB 066h, 026h, 083h, 07fh, 020h, 000h, 075h, 00dh, 066h, 00fh, 0b7h, 046h, 0f8h, 0c4h, 05eh, 0f2h ; 0x1b10
        DB 066h, 026h, 089h, 047h, 020h, 0c4h, 05eh, 0f2h, 066h, 026h, 083h, 07fh, 014h, 000h, 075h, 02fh ; 0x1b20
        DB 0c4h, 05eh, 0f2h, 066h, 026h, 00fh, 0b7h, 047h, 00eh, 0c4h, 05eh, 0f2h, 066h, 026h, 00fh, 0afh ; 0x1b30
        DB 047h, 004h, 066h, 083h, 0c0h, 01fh, 066h, 083h, 0e0h, 0e0h, 066h, 0c1h, 0e8h, 003h, 0c4h, 05eh ; 0x1b40; e8 -> 0x-20ae cross-cell
        DB 0f2h, 066h, 026h, 00fh, 0afh, 047h, 008h, 0c4h, 05eh, 0f2h, 066h, 026h, 089h, 047h, 014h, 056h ; 0x1b50
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1b60 9a +st3 -> IMPORT#2:19 EMITTED
        DB 056h, 08bh, 046h, 0f8h, 0c1h, 0e0h, 002h, 066h, 00fh, 0b7h, 0c0h ; 0x1b65
        DB 0c4h, 05eh, 0f2h, 066h, 026h, 003h, 007h, 0c4h, 05eh, 0f2h, 066h, 026h, 003h, 047h, 014h, 066h ; 0x1b70
        DB 050h, 06ah, 000h                            ; 0x1b80
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1b83 9a +st3 -> IMPORT#2:16 EMITTED
        DB 089h, 046h, 0f6h, 083h, 07eh, 0f6h, 000h, 075h ; 0x1b88
        DB 004h, 0ebh, 07ah, 0ebh, 003h, 08bh, 076h, 0f6h, 056h ; 0x1b90
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1b99 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h                                  ; 0x1b9e
        DB 0f4h, 089h, 046h, 0f2h, 057h, 0c4h, 05eh, 0f2h, 08bh, 046h, 0f2h, 026h, 003h, 007h, 0ffh, 076h ; 0x1ba0
        DB 0f4h, 050h, 08bh, 046h, 0f8h, 0c1h, 0e0h, 002h, 050h ; 0x1bb0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1bb9 9a +st3 -> IMPORT#2:82 EMITTED
        DB 08bh, 046h                                  ; 0x1bbe
        DB 0f8h, 0c1h, 0e0h, 002h, 066h, 00fh, 0b7h, 0c0h, 0c4h, 05eh, 0f2h, 066h, 026h, 003h, 007h, 066h ; 0x1bc0
        DB 089h, 046h, 0eeh, 066h, 083h, 07eh, 0eah, 000h, 074h, 00ch, 057h, 066h, 0ffh, 076h, 0eah, 06ah ; 0x1bd0
        DB 000h                                        ; 0x1be0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1be1 9a +st3 -> IMPORT#2:84 EMITTED
        DB 0c4h, 05eh, 0f2h, 066h, 026h, 0ffh, 077h, 014h, 08bh, 046h ; 0x1be6
        DB 0f2h, 003h, 046h, 0eeh, 0ffh, 076h, 0f4h, 050h, 057h, 090h, 00eh, 0e8h, 0a8h, 002h, 083h, 0c4h ; 0x1bf0; e8 -> 0x1ea6 intra-cell
        DB 00ah, 00bh, 0c0h, 074h, 002h, 0ebh, 017h, 056h ; 0x1c00
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1c08 9a +st3 -> IMPORT#2:19 EMITTED
        DB 056h                                        ; 0x1c0d
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1c0e 9a +st3 -> IMPORT#2:17 EMITTED
        DB 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 056h ; 0x1c13
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1c1f 9a +st3 -> IMPORT#2:19 EMITTED
        DB 08bh, 0c6h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1c24
FN1c2f:
        DB 08ch                                        ; 0x1c2f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c3b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ebh, 02eh, 0c4h, 05eh, 00ah, 026h, 08ah, 007h, 0c4h, 05eh, 006h, 026h, 088h, 007h, 033h, 0c0h ; 0x1c40
        DB 083h, 046h, 00ah, 001h, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 001h, 046h, 00ch, 033h ; 0x1c50; st5@0x1c58 IMPORT#2:113 RAW/DEBT
        DB 0c0h, 083h, 046h, 006h, 001h, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 001h, 046h, 008h ; 0x1c60; st5@0x1c69 IMPORT#2:113 RAW/DEBT
        DB 066h, 08bh, 046h, 00eh, 066h, 0ffh, 04eh, 00eh, 066h, 083h, 0f8h, 000h, 075h, 0c4h, 01fh, 05dh ; 0x1c70
        DB 04dh, 0cbh                                  ; 0x1c80
FN1c82:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ch, 000h ; 0x1c82
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c8f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 06ah, 002h, 066h, 068h, 028h, 004h, 000h, 000h ; 0x1c94
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1c9e 9a +st3 -> IMPORT#2:15 EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 003h, 0e9h, 0deh, 001h, 056h ; 0x1ca3
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1cad 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0fah, 089h, 046h, 0f8h, 066h, 083h, 07eh, 0f8h, 000h, 075h, 011h, 056h ; 0x1cb2
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1cc0 9a +st3 -> IMPORT#2:17 EMITTED
        DB 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1cc5
        DB 066h, 06ah, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 0e2h, 050h, 00eh, 0e8h ; 0x1cd0; e8 -> 0x1c2f intra-cell
        DB 04dh, 0ffh, 083h, 0c4h, 00ch, 066h, 0c7h, 046h, 0f0h, 00eh, 000h, 000h, 000h, 081h, 07eh, 0e2h ; 0x1ce0
        DB 042h, 04dh, 074h, 003h, 0e9h, 087h, 001h, 066h, 06ah, 028h, 08bh, 046h, 0f2h, 08bh, 056h, 0f0h ; 0x1cf0
        DB 003h, 056h, 006h, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 003h, 046h, 008h, 050h, 052h ; 0x1d00; st5@0x1d07 IMPORT#2:113 RAW/DEBT
        DB 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 00eh, 0e8h, 015h, 0ffh, 083h, 0c4h, 00ch, 066h, 083h, 046h ; 0x1d10; e8 -> 0x1c2f intra-cell
        DB 0f0h, 028h, 0c4h, 05eh, 0f8h, 066h, 026h, 083h, 03fh, 00ch, 075h, 003h, 0e9h, 04fh, 001h, 0c4h ; 0x1d20
        DB 05eh, 0f8h, 026h, 08bh, 07fh, 020h, 00bh, 0ffh, 075h, 018h, 0c4h, 05eh, 0f8h, 026h, 083h, 07fh ; 0x1d30
        DB 00eh, 018h, 074h, 00eh, 0c4h, 05eh, 0f8h, 026h, 08ah, 04fh, 00eh, 0b8h, 001h, 000h, 0d3h, 0e0h ; 0x1d40
        DB 08bh, 0f8h, 0c4h, 05eh, 0f8h, 066h, 026h, 083h, 07fh, 020h, 000h, 075h, 00ch, 066h, 00fh, 0b7h ; 0x1d50
        DB 0c7h, 0c4h, 05eh, 0f8h, 066h, 026h, 089h, 047h, 020h, 0c4h, 05eh, 0f8h, 066h, 026h, 083h, 07fh ; 0x1d60
        DB 014h, 000h, 075h, 02fh, 0c4h, 05eh, 0f8h, 066h, 026h, 00fh, 0b7h, 047h, 00eh, 0c4h, 05eh, 0f8h ; 0x1d70
        DB 066h, 026h, 00fh, 0afh, 047h, 004h, 066h, 083h, 0c0h, 01fh, 066h, 083h, 0e0h, 0e0h, 066h, 0c1h ; 0x1d80
        DB 0e8h, 003h, 0c4h, 05eh, 0f8h, 066h, 026h, 00fh, 0afh, 047h, 008h, 0c4h, 05eh, 0f8h, 066h, 026h ; 0x1d90; e8 -> 0x-1e6a cross-cell
        DB 089h, 047h, 014h, 056h                      ; 0x1da0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1da4 9a +st3 -> IMPORT#2:19 EMITTED
        DB 056h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 066h    ; 0x1da9
        DB 00fh, 0b7h, 0c0h, 0c4h, 05eh, 0f8h, 066h, 026h, 003h, 007h, 0c4h, 05eh, 0f8h, 066h, 026h, 003h ; 0x1db0
        DB 047h, 014h, 066h, 050h, 06ah, 000h          ; 0x1dc0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1dc6 9a +st3 -> IMPORT#2:16 EMITTED
        DB 089h, 046h, 0fch, 083h, 07eh                ; 0x1dcb
        DB 0fch, 000h, 075h, 005h, 0e9h, 0adh, 000h, 0ebh, 003h, 08bh, 076h, 0fch, 056h ; 0x1dd0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1ddd 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0fah, 089h, 046h, 0f8h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 066h, 00fh, 0b7h ; 0x1de2
        DB 0c0h, 066h, 050h, 08bh, 046h, 0f2h, 08bh, 056h, 0f0h, 003h, 056h, 006h, 015h, 000h, 000h, 0b9h ; 0x1df0
        DB 0ffh, 0ffh, 0d3h, 0e0h, 003h, 046h, 008h, 050h, 052h, 0c4h, 05eh, 0f8h, 08bh, 046h, 0f8h, 026h ; 0x1e00; st5@0x1e00 IMPORT#2:113 RAW/DEBT
        DB 003h, 007h, 0ffh, 076h, 0fah, 050h, 00eh, 0e8h, 015h, 0feh, 083h, 0c4h, 00ch, 08bh, 0c7h, 0c1h ; 0x1e10; e8 -> 0x1c2f intra-cell
        DB 0e0h, 002h, 066h, 00fh, 0b7h, 0c0h, 066h, 001h, 046h, 0f0h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 066h ; 0x1e20
        DB 00fh, 0b7h, 0c0h, 0c4h, 05eh, 0f8h, 066h, 026h, 003h, 007h, 066h, 089h, 046h, 0f4h, 066h, 083h ; 0x1e30
        DB 07eh, 0ech, 000h, 074h, 008h, 066h, 08bh, 046h, 0ech, 066h, 089h, 046h, 0f0h, 0c4h, 05eh, 0f8h ; 0x1e40
        DB 066h, 026h, 0ffh, 077h, 014h, 08bh, 046h, 0f2h, 08bh, 056h, 0f0h, 003h, 056h, 006h, 015h, 000h ; 0x1e50
        DB 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 003h, 046h, 008h, 050h, 052h, 08bh, 046h, 0f8h, 003h, 046h ; 0x1e60; st5@0x1e62 IMPORT#2:113 RAW/DEBT
        DB 0f4h, 0ffh, 076h, 0fah, 050h, 00eh, 0e8h, 0b6h, 0fdh, 083h, 0c4h, 00ch, 0ebh, 017h, 056h ; 0x1e70; e8 -> 0x1c2f intra-cell
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1e7f 9a +st3 -> IMPORT#2:19 EMITTED
        DB 056h                                        ; 0x1e84
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1e85 9a +st3 -> IMPORT#2:17 EMITTED
        DB 033h, 0c0h, 05fh, 05eh, 08dh, 066h          ; 0x1e8a
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 056h          ; 0x1e90
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1e96 9a +st3 -> IMPORT#2:19 EMITTED
        DB 08bh, 0c6h, 05fh, 05eh, 08dh                ; 0x1e9b
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x1ea0
FN1ea6:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1ea6
        DB 0b8h, 004h, 000h                            ; 0x1eb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1eb3 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 066h, 08bh, 046h ; 0x1eb8
        DB 008h, 066h, 089h, 046h, 0fah, 0ebh, 050h, 066h, 081h, 07eh, 00ch, 0ffh, 07fh, 000h, 000h, 076h ; 0x1ec0
        DB 005h, 0b8h, 0ffh, 07fh, 0ebh, 003h, 08bh, 046h, 00ch, 08bh, 0f0h, 057h, 0ffh, 076h, 0fch, 0ffh ; 0x1ed0
        DB 076h, 0fah, 056h                            ; 0x1ee0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1ee3 9a +st3 -> IMPORT#2:82 EMITTED
        DB 03bh, 0c6h, 074h, 00bh, 033h, 0c0h, 05fh, 05eh ; 0x1ee8
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 00fh, 0bfh, 0c6h, 066h, 029h, 046h, 00ch, 066h ; 0x1ef0
        DB 00fh, 0bfh, 0c6h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 001h, 046h, 0fah, 013h, 0dah, 0b9h ; 0x1f00
        DB 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 0fch, 066h, 083h, 07eh, 00ch, 000h, 075h, 0a9h, 0b8h, 001h ; 0x1f10; st5@0x1f10 IMPORT#2:113 RAW/DEBT
        DB 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1f20
FN1f2a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x1f2a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h    ; 0x1f30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1f37 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00eh                      ; 0x1f3c
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f6h ; 0x1f40
        DB 0ebh, 030h, 056h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 068h, 0ffh, 07fh ; 0x1f50
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1f5c 9a +st3 -> IMPORT#2:86 EMITTED
        DB 03dh, 0ffh, 07fh, 074h, 002h, 0ebh, 038h, 066h, 081h, 06eh, 006h, 0ffh, 07fh, 000h, 000h ; 0x1f61
        DB 033h, 0c0h, 081h, 046h, 0f6h, 0ffh, 07fh, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 001h ; 0x1f70; st5@0x1f7b IMPORT#2:113 RAW/DEBT
        DB 046h, 0f8h, 066h, 081h, 07eh, 006h, 0ffh, 07fh, 000h, 000h, 077h, 0c6h, 056h, 0ffh, 076h, 0f8h ; 0x1f80
        DB 0ffh, 076h, 0f6h, 0ffh, 076h, 006h          ; 0x1f90
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1f96 9a +st3 -> IMPORT#2:86 EMITTED
        DB 03bh, 046h, 006h, 074h, 00eh                ; 0x1f9b
        DB 033h, 0d2h, 033h, 0c0h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cah, 00ah, 000h, 08bh, 056h ; 0x1fa0
        DB 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cah, 00ah, 000h ; 0x1fb0
FN1fbe:
        DB 08ch, 0d0h                                  ; 0x1fbe
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x1fc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1fcb 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 00fh, 0b7h, 047h ; 0x1fd0
        DB 00eh, 0c4h, 05eh, 0fah, 066h, 026h, 00fh, 0afh, 047h, 004h, 066h, 083h, 0c0h, 01fh, 066h, 0bbh ; 0x1fe0
        DB 020h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 0c1h, 0e0h, 002h, 066h, 089h, 046h ; 0x1ff0
        DB 0f6h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 008h, 066h, 00fh, 0afh, 046h, 0f6h, 066h, 089h ; 0x2000
        DB 046h, 0f2h, 08bh, 056h, 0f4h, 08bh, 046h, 0f2h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2010

; DEBT rows:
;   0x1c58 st5 -> IMPORT#2:113
;   0x1c69 st5 -> IMPORT#2:113
;   0x1d07 st5 -> IMPORT#2:113
;   0x1e00 st5 -> IMPORT#2:113
;   0x1e62 st5 -> IMPORT#2:113
;   0x1f10 st5 -> IMPORT#2:113
;   0x1f7b st5 -> IMPORT#2:113

SEG03C  ENDS
        END
