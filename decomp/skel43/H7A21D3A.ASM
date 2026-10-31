; H7A21D3A.ASM - HH16.EXE ord-10 cell [0x17a2,0x1d3a) (1432 B of 7836; seg 10 gid 0x1048, census band).
; NEAR TWIN (measured this session): fixup tables identical (185/185); data differs at EIGHT per-binary immediate sites (16 B in 8 clusters of 2 B: [0x1535,0x1537) H=32 12 U=26 0b; [0x157a,0x157c) same pair; [0x1dcf,0x1dd1) H=1c 34 U=04 2d; [0x1dd3,0x1dd5) H=38 12 U=2c 0b; [0x1dea,0x1dec) same pair; [0x1dee,0x1df0) H=45 12 U=39 0b; [0x1e40,0x1e42) H=36 12 U=2a 0b; [0x1e65,0x1e67) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 64 fns (1E-class) 7,017 B + 17 runs 819 B = 7,836 checksum-true (both binaries, identical span tables); 185 fixups by-tgt 1:70 12:1 14:6 24:1 25:19 28:5 8:5 9:6 IMP:8 a:64; by-stype st2 7 / st3 170 / st5 8; 118 far-call sites.; 8 of the st5/st3 rows are IMPORT-band imm/call sites (@OpIMP_0003 umbrella; parked RAW where not 9a)
; zone md5 ff61106da68eebec76881ec34f92d349 fixups 22 span 1432 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41b4 class, landed); (18,12f7)(20,0e39)(20,10bd)(20,19ce)(20,1e01)(37,0269)(37,0284)(37,147c)(8,0352)(8,0b95)(8,0c2a)(8,0d9a) neighbor providers (NEW EXT43 scaffold mints); (9,*)(40,*)(36,0de0)(37,0ddd)(37,103c) real providers (landed); IMP:8 -> @OpIMP_0003 umbrella (landed, no IMPORT.LIB rows); st2 (10,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG10C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); WORD SEGDEF at the 0x17a2 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.
; W-3 fold fix (ticket 002-exe-w3, run 20261024-0401): the 0x1ce1 self 9a parks RAW (TLINK same-seg fold defeats EMITTED - the W3 boot 5-diff root cause; site comment below) + the @Op10_17a2 wiring public (ord-8 demand). WIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_0e39$qnv:FAR
        EXTRN   @Op20_10bd$qnv:FAR
        EXTRN   @Op20_19ce$qnv:FAR
        EXTRN   @Op20_1e01$qnv:FAR
        EXTRN   @Op37_147c$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR
        EXTRN   @Op10_1e29$qnv:FAR

        PUBLIC  @Op10_17a2$qnv
        PUBLIC  @Op10_1cce$qnv
        PUBLIC  @Op10_1ced$qnv

SEG10C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG10C

FN17a2:
@Op10_17a2$qnv:                          ; = FN17A2 (the SEG10C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x17a2
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x17ae 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 05eh, 00ah, 081h, 0fbh, 005h, 001h, 074h, 04dh, 07fh, 021h, 081h, 0fbh ; ; 0x17b3
        DB 003h, 001h, 074h, 07eh, 07fh, 010h, 083h, 0fbh, 0feh, 00fh, 084h, 083h, 000h, 081h, 0fbh, 002h ; ; 0x17c0
        DB 001h, 074h, 04eh, 0e9h, 09fh, 000h, 081h, 0fbh, 004h, 001h, 074h, 015h, 0e9h, 096h, 000h, 081h ; ; 0x17d0
        DB 0ebh, 006h, 001h, 083h, 0fbh, 003h, 00fh, 087h, 08bh, 000h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 079h ; ; 0x17e0
        DB 018h, 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h ; ; 0x17f0
        DB 026h, 0ffh, 05fh, 060h, 083h, 0c4h, 006h, 0ebh, 06ch, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h ; ; 0x1800
        DB 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 060h, 083h, 0c4h, 006h, 0ebh ; ; 0x1810
        DB 054h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 022h, 048h, 0f7h, 0d8h, 050h, 0ffh, 076h, 008h, 0ffh ; ; 0x1820
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 060h, 083h, 0c4h, 006h ; ; 0x1830
        DB 0ebh, 033h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 022h, 048h, 0ebh, 0dfh, 06ah, 000h, 0ebh, 00fh ; ; 0x1840
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 018h, 0c4h, 05eh, 006h, 026h, 02bh, 047h, 022h, 050h, 0ffh ; ; 0x1850
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 064h ; ; 0x1860
        DB 083h, 0c4h, 006h, 0ebh, 000h, 01fh, 05dh, 04dh, 0cbh, 021h, 018h, 042h, 018h, 04ch, 018h, 050h ; ; 0x1870
        DB 018h                                        ; ; 0x1880
FN1881:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1881
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x188d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h ; ; 0x1892
        DB 0ffh, 05fh, 068h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; ; 0x18a0
FN18aa:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; ; 0x18aa
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; ; 0x18b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x18b6 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh                ; ; 0x18bb
        DB 047h, 02ah, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 002h, 0c4h, 05eh, 00eh, 026h, 0c7h, 047h, 006h ; ; 0x18c0
        DB 000h, 07dh, 08bh, 046h, 00ah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 057h, 01ch, 02bh, 0c2h, 0c4h ; ; 0x18d0
        DB 05eh, 006h, 026h, 0f7h, 06fh, 024h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 026h, 0c4h, 05eh, 00eh ; ; 0x18e0
        DB 026h, 089h, 007h, 08bh, 046h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 057h, 01ch, 02bh, 0c2h ; ; 0x18f0
        DB 0c4h, 05eh, 006h, 026h, 0f7h, 06fh, 024h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 026h, 0c4h, 05eh ; ; 0x1900
        DB 006h, 026h, 003h, 047h, 024h, 0c4h, 05eh, 00eh, 026h, 089h, 047h, 004h, 01fh, 05dh, 04dh, 0cbh ; ; 0x1910
FN1920:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1920
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x192c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 006h, 0c4h, 076h, 00ah, 026h, 08bh, 004h, 007h, 026h, 02bh, 047h ; ; 0x1931
        DB 026h, 0c4h, 05eh, 006h, 099h, 026h, 0f7h, 07fh, 024h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 01ch ; ; 0x1940
        DB 0c4h, 05eh, 00eh, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h ; ; 0x1950
        DB 026h, 02bh, 047h, 026h, 048h, 0c4h, 05eh, 006h, 099h, 026h, 0f7h, 07fh, 024h, 0c4h, 05eh, 006h ; ; 0x1960
        DB 026h, 003h, 047h, 01ch, 0c4h, 05eh, 012h, 026h, 089h, 007h, 05eh, 01fh, 05dh, 04dh, 0cbh ; ; 0x1970
FN197f:
        DB 08ch                                        ; ; 0x197f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 016h, 000h ; ; 0x1980
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x198c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00ah, 00bh, 0ffh, 00fh, 084h, 069h, 001h, 0ffh, 076h, 008h, 0ffh ; ; 0x1991
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 044h, 083h, 0c4h, 004h ; ; 0x19a0
        DB 00ah, 0c0h, 00fh, 084h, 04fh, 001h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh ; ; 0x19b0
        DB 077h, 016h, 026h, 0ffh, 077h, 014h          ; ; 0x19c0
        CALL    FAR PTR @Op20_0e39$qnv                 ; ; 0x19c6 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 046h                ; ; 0x19cb
        DB 0fah, 089h, 046h, 0ech, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 026h, 001h, 046h, 0f6h, 0c4h, 05eh ; ; 0x19d0
        DB 006h, 026h, 08bh, 047h, 022h, 0c4h, 05eh, 006h, 026h, 0f7h, 06fh, 024h, 003h, 046h, 0f6h, 089h ; ; 0x19e0
        DB 046h, 0fah, 016h, 08dh, 046h, 0eeh, 050h, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; ; 0x19f0
        DB 024h, 0f7h, 0efh, 050h, 06ah, 000h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh ; ; 0x1a00
        DB 077h, 016h, 026h, 0ffh, 077h, 014h          ; ; 0x1a10
        CALL    FAR PTR @Op20_1e01$qnv                 ; ; 0x1a16 9a +st3 -> (20,0x1e01) EMITTED
        DB 083h, 0c4h, 014h, 016h, 08dh                ; ; 0x1a1b
        DB 046h, 0e8h, 050h, 016h, 08dh, 046h, 0eah, 050h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 008h ; ; 0x1a20; e8 -> 0x3074 cross-cell
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 058h, 083h, 0c4h ; ; 0x1a30
        DB 010h, 066h, 083h, 07eh, 00ch, 000h, 074h, 01bh, 066h, 083h, 07eh, 010h, 000h, 074h, 014h, 0c4h ; ; 0x1a40
        DB 05eh, 00ch, 08bh, 046h, 0eah, 026h, 089h, 007h, 0c4h, 05eh, 010h, 08bh, 046h, 0e8h, 026h, 089h ; ; 0x1a50; e8 -> 0x-5c7a cross-cell
        DB 007h, 0ebh, 071h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 022h, 0c4h, 05eh, 006h, 066h ; ; 0x1a60
        DB 026h, 003h, 047h, 01ch, 066h, 048h, 066h, 00fh, 0bfh, 056h, 0e8h, 066h, 03bh, 0c2h, 07dh, 01ch ; ; 0x1a70; e8 -> 0x55e3 cross-cell
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01ch, 0c4h, 05eh, 006h, 026h, 003h, 047h, 022h, 048h, 089h ; ; 0x1a80
        DB 046h, 0e8h, 06ah, 01eh                      ; ; 0x1a90; e8 -> 0x38fe cross-cell
        CALL    FAR PTR @Op37_147c$qnv                 ; ; 0x1a94 9a +st3 -> (37,0x147c) EMITTED
        DB 083h, 0c4h, 002h, 08bh, 076h, 0eah, 0ebh    ; ; 0x1a99
        DB 016h, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h ; ; 0x1aa0
        DB 0ffh, 05fh, 06ch, 083h, 0c4h, 006h, 046h, 03bh, 076h, 0e8h, 07eh, 0e5h, 016h, 08dh, 046h, 0eeh ; ; 0x1ab0; e8 -> 0x003a cross-cell
        DB 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; ; 0x1ac0
        CALL    FAR PTR @Op20_10bd$qnv                 ; ; 0x1acc 9a +st3 -> (20,0x10bd) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 046h, 0f6h, 089h, 046h, 0eeh, 08bh, 046h, 0f8h, 089h, 046h, 0f0h ; ; 0x1ad1
        DB 08bh, 046h, 0fah, 089h, 046h, 0f2h, 08bh, 046h, 0fch, 089h, 046h, 0f4h, 08bh, 046h, 0f2h, 089h ; ; 0x1ae0
        DB 046h, 0eeh, 08bh, 046h, 0ech, 089h, 046h, 0f2h, 016h, 08dh, 046h, 0eeh, 050h ; ; 0x1af0
        CALL    FAR PTR @Op20_19ce$qnv                 ; ; 0x1afd 9a +st3 -> (20,0x19ce) EMITTED
        DB 083h, 0c4h, 004h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x1b02
FN1b0e:
        DB 08ch, 0d0h                                  ; ; 0x1b0e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1b10
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1b1a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; ; 0x1b1f
        DB 057h, 08bh, 07eh, 00ah, 066h, 00fh, 0bfh, 0c7h, 0c4h, 05eh, 006h, 066h, 026h, 001h, 047h, 01ch ; ; 0x1b20
        DB 0c4h, 05eh, 006h, 006h, 0c4h, 076h, 006h, 066h, 026h, 08bh, 044h, 018h, 066h, 048h, 007h, 066h ; ; 0x1b30
        DB 026h, 039h, 047h, 01ch, 07eh, 027h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01ch, 0c4h, 05eh, 006h ; ; 0x1b40
        DB 026h, 02bh, 047h, 018h, 048h, 08bh, 0d7h, 02bh, 0d0h, 08bh, 0fah, 0c4h, 05eh, 006h, 066h, 026h ; ; 0x1b50
        DB 08bh, 047h, 018h, 066h, 048h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 01ch, 0c4h, 05eh, 006h ; ; 0x1b60
        DB 066h, 026h, 083h, 07fh, 01ch, 000h, 07dh, 017h, 0c4h, 05eh, 006h, 08bh, 0c7h, 026h, 02bh, 047h ; ; 0x1b70
        DB 01ch, 08bh, 0f8h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 01ch, 000h, 000h, 000h, 000h, 0c4h ; ; 0x1b80
        DB 05eh, 006h, 026h, 08bh, 047h, 018h, 0c4h, 05eh, 006h, 026h, 02bh, 047h, 01ch, 0c4h, 05eh, 006h ; ; 0x1b90
        DB 026h, 089h, 047h, 020h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 020h, 0c4h, 05eh, 006h, 026h, 03bh ; ; 0x1ba0
        DB 047h, 022h, 07eh, 00eh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 022h, 0c4h, 05eh, 006h, 026h, 089h ; ; 0x1bb0
        DB 047h, 020h, 066h, 06ah, 000h, 066h, 06ah, 000h, 08bh, 0c7h, 0f7h, 0d8h, 050h, 0ffh, 076h, 008h ; ; 0x1bc0
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 05ch, 083h, 0c4h ; ; 0x1bd0
        DB 00eh, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh    ; ; 0x1be0
FN1be7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; ; 0x1be7
        DB 0d8h, 033h, 0c0h                            ; ; 0x1bf0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1bf3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 02bh ; ; 0x1bf8
        DB 047h, 01ch, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h ; ; 0x1c00
        DB 026h, 0ffh, 05fh, 060h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; ; 0x1c10
FN1c1b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; ; 0x1c1b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; ; 0x1c20
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1c28 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 016h                            ; ; 0x1c2d
        DB 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; ; 0x1c30
        CALL    FAR PTR @Op20_0e39$qnv                 ; ; 0x1c3f 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 026h, 001h, 046h ; ; 0x1c44
        DB 0f6h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 028h, 029h, 046h, 0fah, 0c4h, 05eh, 006h, 08bh, 046h ; ; 0x1c50
        DB 0fah, 02bh, 046h, 0f6h, 099h, 026h, 0f7h, 07fh, 024h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 022h ; ; 0x1c60
        DB 0c4h, 05eh, 006h, 026h, 08bh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 039h, 077h, 022h, 07dh, 007h ; ; 0x1c70
        DB 0c4h, 05eh, 006h, 026h, 08bh, 077h, 022h, 0c4h, 05eh, 006h, 08bh, 0c6h, 026h, 02bh, 047h, 020h ; ; 0x1c80
        DB 08bh, 0f8h, 00bh, 0ffh, 074h, 019h, 08bh, 0c7h, 0f7h, 0d8h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; ; 0x1c90
        DB 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 060h, 083h, 0c4h, 006h, 05fh ; ; 0x1ca0
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x1cb0
FN1cb8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; ; 0x1cb8
        DB 08eh, 0d8h, 033h, 0c0h                      ; ; 0x1cc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1cc4 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 000h                ; ; 0x1cc9
FN1cce:
@Op10_1cce$qnv:
        DB 08ch, 0d0h                                  ; ; 0x1cce
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1cd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1cda 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah                                        ; ; 0x1cdf
        DB 002h                                        ; ; 0x1ce0
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; ; 0x1ce1 9a ff ff 00 00 - st3 -> (10,0x1e29) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh    ; ; 0x1ce6
FN1ced:
@Op10_1ced$qnv:
        DB 08ch, 0d0h, 090h                            ; ; 0x1ced
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1cf0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1cf9 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh                                  ; ; 0x1cfe
        DB 04dh, 0cbh                                  ; ; 0x1d00
FN1d02:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1d02
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1d0e 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h                                  ; ; 0x1d13
        CALL    FAR PTR @OpIMP_0003$qnv                ; ; 0x1d15 9a +st3 -> IMPORT#3:71 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; ; 0x1d1a
FN1d1e:
        DB 08ch, 0d0h                                  ; ; 0x1d1e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1d20
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1d2a 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah                                        ; ; 0x1d2f
        DB 000h                                        ; ; 0x1d30
        CALL    FAR PTR @OpIMP_0003$qnv                ; ; 0x1d31 9a +st3 -> IMPORT#3:71 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; ; 0x1d36

SEG10C  ENDS
        END
