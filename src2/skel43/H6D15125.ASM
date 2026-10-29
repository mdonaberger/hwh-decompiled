; H6D15125.ASM - HH16.EXE ord-14 cell [0x46d1,0x5125) (2644 B of 26256; seg 14 gid 0x1068, census band).
; NEAR TWIN (measured this session): fixup tables identical (272/272); data differs at SEVEN per-binary immediate sites (14 B in 7 clusters of 2 B: [0x19c7,0x19c9) H=44 61 U=2c 58; [0x65e0,0x65e2) H=48 61 U=30 58; [0x65e4,0x65e6) same pair; [0x65ee,0x65f0) H=50 61 U=38 58; [0x65f2,0x65f4) H=4c 61 U=34 58; [0x65f7,0x65f9) H=54 61 U=3c 58; [0x6600,0x6602) H=58 61 U=40 58) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 57 fns (1E-class) 11,715 B + 36 runs 14,541 B = 26,256 checksum-true (both binaries, identical span tables); 272 fixups by-tgt 1:90 13:15 16:6 25:7 28:24 7:36 d:18 e:72 f:4; by-stype st2 19 / st3 216 / st5 37; 182 far-call sites.
; zone md5 60e73c42108190713ae46335ec050386 fixups 15 span 2644 B
; DEBT CLASSES: st3 -> (13,{690f,6944,69cb,6a59}) + (22,03b1) neighbor providers (NEW EXT43 scaffold mints); (7,*)(15,*)(19,*)(22,03dd)(37,0ddd)(37,103c)(40,*)(1,*) real providers (landed); st2 (14,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); BYTE SEGDEF at the 0x46d1 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op19_18c2$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op7_081d$qnv:FAR
        EXTRN   @Op7_0ed2$qnv:FAR
        EXTRN   @Op7_18e8$qnv:FAR
        EXTRN   @Op14_0000$qnv:FAR

        PUBLIC  @Op14_46d1$qnv
        PUBLIC  @Op14_4e4e$qnv

SEG14C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG14C

FN46d1:
@Op14_46d1$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 064h, 000h ; ; 0x46d1
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x46de 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; ; 0x46e3
        DB      0ffh, 0ffh              ; ; 0x46e4 +st2 -> (14,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op14_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; ; 0x46e6
        CALL    FAR PTR @Op40_0000$qnv                 ; ; 0x46e9 9a +st3 -> (40,0x0000) EMITTED
        DB 066h, 083h                                  ; ; 0x46ee
        DB 07eh, 00eh, 000h, 07fh, 00eh, 08bh, 046h, 0d4h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh ; ; 0x46f0
        DB 05dh, 04dh, 0cbh, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0d0h, 0ffh, 076h, 008h, 0ffh, 076h ; ; 0x4700
        DB 006h, 00eh, 0e8h, 058h, 0c4h, 083h, 0c4h, 004h, 089h, 056h, 0ceh, 089h, 046h, 0cch, 0ffh, 076h ; ; 0x4710; e8 -> 0x0b6d cross-cell
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 062h, 0cch, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h ; ; 0x4720; e8 -> 0x138a cross-cell
        DB 010h, 083h, 0c4h, 004h, 066h, 003h, 046h, 00ah, 066h, 089h, 046h, 0bch, 0c4h, 05eh, 006h, 066h ; ; 0x4730
        DB 026h, 08bh, 047h, 02dh, 066h, 089h, 046h, 0b8h, 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h ; ; 0x4740
        CALL    FAR PTR @Op7_0ed2$qnv                  ; ; 0x474e 9a +st3 -> (7,0x0ed2) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0b6h, 089h, 046h, 0b4h, 066h, 08bh, 046h, 00eh ; ; 0x4753
        DB 066h, 089h, 046h, 0b0h, 066h, 083h, 07eh, 00ah, 000h, 075h, 02dh, 0c4h, 05eh, 006h, 066h, 026h ; ; 0x4760
        DB 08bh, 047h, 01dh, 066h, 03bh, 046h, 00eh, 07fh, 01fh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 02dh ; ; 0x4770
        DB 026h, 08bh, 047h, 014h, 026h, 08bh, 057h, 012h, 03bh, 046h, 008h, 075h, 00bh, 03bh, 056h, 006h ; ; 0x4780
        DB 075h, 006h, 0c6h, 046h, 0afh, 001h, 0ebh, 004h, 0c6h, 046h, 0afh, 000h, 066h, 08bh, 046h, 0b4h ; ; 0x4790
        DB 066h, 003h, 046h, 0b0h, 066h, 03bh, 046h, 0bch, 07eh, 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h ; ; 0x47a0
        DB 03dh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 02bh, 046h, 00ah, 066h, 03bh ; ; 0x47b0
        DB 046h, 00eh, 00fh, 08ch, 002h, 002h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 08bh ; ; 0x47c0
        DB 056h, 00ah, 066h, 003h, 056h, 00eh, 066h, 02bh, 0c2h, 066h, 089h, 046h, 0aah, 0c4h, 05eh, 006h ; ; 0x47d0
        DB 026h, 0c4h, 05fh, 043h, 026h, 08bh, 047h, 002h, 026h, 08bh, 017h, 003h, 056h, 00ah, 089h, 046h ; ; 0x47e0
        DB 0a8h, 089h, 056h, 0a6h, 08bh, 046h, 0a8h, 08bh, 056h, 0a6h, 003h, 056h, 00eh, 089h, 046h, 0a4h ; ; 0x47f0
        DB 089h, 056h, 0a2h, 0ebh, 012h, 0c4h, 05eh, 0a2h, 026h, 08ah, 007h, 0c4h, 05eh, 0a6h, 026h, 088h ; ; 0x4800
        DB 007h, 0ffh, 046h, 0a2h, 0ffh, 046h, 0a6h, 066h, 08bh, 046h, 0aah, 066h, 0ffh, 04eh, 0aah, 066h ; ; 0x4810
        DB 083h, 0f8h, 000h, 07fh, 0e0h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 02bh, 046h ; ; 0x4820
        DB 00eh, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 07bh, 0cfh, 083h, 0c4h, 008h ; ; 0x4830; e8 -> 0x17b8 cross-cell
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 00ah, 075h, 040h, 0c4h, 05eh ; ; 0x4840
        DB 006h, 066h, 026h, 083h, 07fh, 010h, 000h, 075h, 035h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; ; 0x4850
        DB 00eh, 0e8h, 028h, 00dh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 010h, 000h ; ; 0x4860; e8 -> 0x558c cross-cell
        DB 074h, 01ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 010h, 066h, 026h, 0c7h, 047h, 03eh, 000h, 000h ; ; 0x4870
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 010h, 026h, 0c6h, 047h, 042h, 001h, 0c4h, 05eh ; ; 0x4880
        DB 006h, 066h, 026h, 083h, 07fh, 01dh, 000h, 00fh, 085h, 0f1h, 000h, 0c4h, 05eh, 0d0h, 066h, 026h ; ; 0x4890
        DB 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0d0h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h ; ; 0x48a0
        DB 010h, 0ebh, 00dh, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 00eh, 0e8h, 0d5h, 0c3h, 083h, 0c4h, 004h ; ; 0x48b0; e8 -> 0x0c92 cross-cell
        DB 089h, 056h, 0c6h, 089h, 046h, 0c4h, 00bh, 0c2h, 075h, 031h, 0c4h, 05eh, 0d0h, 066h, 026h, 083h ; ; 0x48c0
        DB 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0d0h, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch ; ; 0x48d0
        DB 0ebh, 00dh, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 00eh, 0e8h, 044h, 0c4h, 083h, 0c4h, 004h, 089h ; ; 0x48e0; e8 -> 0x0d30 cross-cell
        DB 056h, 0c2h, 089h, 046h, 0c0h, 00bh, 0c2h, 00fh, 084h, 091h, 000h, 066h, 083h, 07eh, 0c4h, 000h ; ; 0x48f0
        DB 074h, 016h, 0c4h, 05eh, 0c4h, 066h, 026h, 0c7h, 047h, 03eh, 000h, 000h, 000h, 000h, 0c4h, 05eh ; ; 0x4900
        DB 0c4h, 026h, 0c6h, 047h, 042h, 001h, 0ebh, 014h, 0c4h, 05eh, 0c0h, 066h, 026h, 0c7h, 047h, 03eh ; ; 0x4910
        DB 000h, 000h, 000h, 000h, 0c4h, 05eh, 0c0h, 026h, 0c6h, 047h, 042h, 001h, 0ffh, 076h, 008h, 0ffh ; ; 0x4920
        DB 076h, 006h, 00eh, 0e8h, 007h, 0c9h, 083h, 0c4h, 004h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h ; ; 0x4930; e8 -> 0x123d cross-cell
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; ; 0x4940
        CALL    FAR PTR @Op40_030b$qnv                 ; ; 0x4950 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h ; ; 0x4955
        DB 010h, 000h, 0c7h, 046h, 0e0h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h ; ; 0x4960
        DB 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e0h, 006h, 000h ; ; 0x4970
        DB 0ebh, 000h, 066h, 0c7h, 046h, 0d0h, 000h, 000h, 000h, 000h, 0ebh, 00ch, 0c4h, 05eh, 006h, 066h ; ; 0x4980
        DB 026h, 0c7h, 047h, 03eh, 000h, 000h, 000h, 000h, 066h, 083h, 07eh, 0d0h, 000h, 074h, 026h, 0c4h ; ; 0x4990
        DB 05eh, 0b8h, 066h, 026h, 08bh, 047h, 040h, 066h, 003h, 046h, 0b4h, 066h, 03bh, 046h, 00ah, 07eh ; ; 0x49a0
        DB 014h, 0c4h, 05eh, 0d0h, 026h, 0c6h, 047h, 03dh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h ; ; 0x49b0
        DB 03eh, 000h, 000h, 000h, 000h, 0e9h, 0a7h, 002h, 066h, 08bh, 046h, 0b8h, 066h, 089h, 046h, 0aah ; ; 0x49c0
        DB 066h, 08bh, 046h, 0b4h, 066h, 089h, 046h, 0a6h, 0ebh, 018h, 0c4h, 05eh, 0aah, 066h, 026h, 08bh ; ; 0x49d0
        DB 047h, 040h, 066h, 001h, 046h, 0a6h, 0c4h, 05eh, 0aah, 066h, 026h, 08bh, 047h, 008h, 066h, 089h ; ; 0x49e0
        DB 046h, 0aah, 066h, 083h, 07eh, 0aah, 000h, 074h, 019h, 0c4h, 05eh, 0aah, 066h, 026h, 08bh, 047h ; ; 0x49f0
        DB 040h, 066h, 003h, 046h, 0a6h, 066h, 08bh, 056h, 0bch, 066h, 003h, 056h, 00eh, 066h, 03bh, 0c2h ; ; 0x4a00
        DB 07eh, 0c8h, 066h, 083h, 07eh, 00ah, 000h, 07eh, 065h, 0c4h, 05eh, 0d0h, 066h, 026h, 08bh, 047h ; ; 0x4a10
        DB 01dh, 066h, 02bh, 046h, 00ah, 066h, 029h, 046h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 0d2h ; ; 0x4a20
        DB 0ffh, 076h, 0d0h, 00eh, 0e8h, 081h, 0cdh, 083h, 0c4h, 008h, 0c4h, 05eh, 0d0h, 066h, 026h, 083h ; ; 0x4a30; e8 -> 0x17b8 cross-cell
        DB 07fh, 010h, 000h, 075h, 00eh, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 090h, 00eh, 0e8h, 03ch, 00bh ; ; 0x4a40; e8 -> 0x558c cross-cell
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0d0h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh ; ; 0x4a50
        DB 0d0h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00dh, 0ffh, 076h, 0d2h, 0ffh, 076h ; ; 0x4a60
        DB 0d0h, 00eh, 0e8h, 01dh, 0c2h, 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 0e9h, 022h ; ; 0x4a70; e8 -> 0x0c92 cross-cell
        DB 001h, 0c4h, 05eh, 0d0h, 066h, 026h, 08bh, 047h, 01dh, 066h, 029h, 046h, 00eh, 066h, 08bh, 046h ; ; 0x4a80
        DB 0d0h, 066h, 089h, 046h, 0a2h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 00eh, 0e8h, 00eh, 0c1h, 083h ; ; 0x4a90; e8 -> 0x0bad cross-cell
        DB 0c4h, 004h, 089h, 056h, 0a0h, 089h, 046h, 09eh, 0c4h, 05eh, 0d0h, 066h, 026h, 083h, 07fh, 010h ; ; 0x4aa0
        DB 000h, 075h, 00eh, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 090h, 00eh, 0e8h, 0ceh, 00ah, 083h, 0c4h ; ; 0x4ab0; e8 -> 0x558c cross-cell
        DB 004h, 0c4h, 05eh, 0d0h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0d0h, 026h ; ; 0x4ac0
        DB 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00dh, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 00eh ; ; 0x4ad0
        DB 0e8h, 0afh, 0c1h, 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 0ffh, 076h, 0a4h, 0ffh ; ; 0x4ae0; e8 -> 0x0c92 cross-cell
        DB 076h, 0a2h, 00eh, 0e8h, 047h, 0c7h, 083h, 0c4h, 004h, 066h, 08bh, 046h, 0a2h, 066h, 089h, 046h ; ; 0x4af0; e8 -> 0x123d cross-cell
        DB 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; ; 0x4b00
        CALL    FAR PTR @Op40_030b$qnv                 ; ; 0x4b10 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h ; ; 0x4b15
        DB 010h, 000h, 0c7h, 046h, 0e0h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h ; ; 0x4b20
        DB 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e0h, 016h, 000h ; ; 0x4b30
        DB 0ebh, 000h, 0c4h, 05eh, 09eh, 066h, 026h, 083h, 07fh, 014h, 000h, 075h, 056h, 0ffh, 076h, 0a0h ; ; 0x4b40
        DB 0ffh, 076h, 09eh, 00eh, 0e8h, 0e6h, 0c6h, 083h, 0c4h, 004h, 066h, 08bh, 046h, 09eh, 066h, 089h ; ; 0x4b50; e8 -> 0x123d cross-cell
        DB 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h ; ; 0x4b60
        DB 0f2h                                        ; ; 0x4b70
        CALL    FAR PTR @Op40_030b$qnv                 ; ; 0x4b71 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h ; ; 0x4b76
        DB 006h, 010h, 000h, 0c7h, 046h, 0e0h, 02eh, 000h, 06ah, 003h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; ; 0x4b80
        DB 0c4h, 05eh, 0f2h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e0h, 026h ; ; 0x4b90
        DB 000h, 0ebh, 000h, 066h, 083h, 07eh, 0d0h, 000h, 074h, 010h, 0c4h, 05eh, 0d0h, 066h, 026h, 08bh ; ; 0x4ba0
        DB 047h, 01dh, 066h, 03bh, 046h, 00eh, 00fh, 08eh, 0c7h, 0feh, 066h, 083h, 07eh, 00eh, 000h, 00fh ; ; 0x4bb0
        DB 08eh, 0a4h, 000h, 0c4h, 05eh, 0d0h, 066h, 026h, 08bh, 047h, 01dh, 066h, 02bh, 046h, 00eh, 066h ; ; 0x4bc0
        DB 089h, 046h, 0a2h, 0c4h, 05eh, 0d0h, 026h, 0c4h, 05fh, 043h, 066h, 026h, 08bh, 007h, 066h, 089h ; ; 0x4bd0
        DB 046h, 09eh, 08bh, 046h, 0a0h, 08bh, 056h, 09eh, 003h, 056h, 00eh, 089h, 046h, 09ch, 089h, 056h ; ; 0x4be0
        DB 09ah, 0ebh, 012h, 0c4h, 05eh, 09ah, 026h, 08ah, 007h, 0c4h, 05eh, 09eh, 026h, 088h, 007h, 0ffh ; ; 0x4bf0
        DB 046h, 09ah, 0ffh, 046h, 09eh, 066h, 08bh, 046h, 0a2h, 066h, 0ffh, 04eh, 0a2h, 066h, 083h, 0f8h ; ; 0x4c00
        DB 000h, 07fh, 0e0h, 0c4h, 05eh, 0d0h, 066h, 026h, 08bh, 047h, 01dh, 066h, 02bh, 046h, 00eh, 066h ; ; 0x4c10
        DB 050h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 00eh, 0e8h, 08dh, 0cbh, 083h, 0c4h, 008h, 0c4h, 05eh ; ; 0x4c20; e8 -> 0x17b8 cross-cell
        DB 0d0h, 026h, 0c6h, 047h, 03dh, 000h, 0c4h, 05eh, 0d0h, 066h, 08bh, 046h, 0aah, 066h, 026h, 089h ; ; 0x4c30
        DB 047h, 02dh, 0c4h, 05eh, 0aah, 066h, 026h, 08bh, 047h, 012h, 066h, 03bh, 046h, 0d0h, 075h, 017h ; ; 0x4c40
        DB 066h, 06ah, 000h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 0ffh, 076h, 0ach, 0ffh, 076h, 0aah ; ; 0x4c50
        CALL    FAR PTR @Op7_081d$qnv                  ; ; 0x4c5f 9a +st3 -> (7,0x081d) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 0c7h, 046h, 00ah, 000h, 000h, 000h, 000h, 066h ; ; 0x4c64
        DB 083h, 07eh, 0bch, 000h, 074h, 043h, 066h, 083h, 07eh, 0d0h, 000h, 074h, 00bh, 0c4h, 05eh, 0d0h ; ; 0x4c70
        DB 066h, 026h, 083h, 07fh, 01dh, 000h, 075h, 031h, 06ah, 001h, 016h, 08dh, 046h, 0aah, 050h, 066h ; ; 0x4c80
        DB 0ffh, 076h, 0bch, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 00eh, 0e8h, 01dh, 0c8h, 083h, 0c4h, 00eh ; ; 0x4c90; e8 -> 0x14ba cross-cell
        DB 089h, 056h, 0d2h, 089h, 046h, 0d0h, 066h, 083h, 07eh, 0d0h, 000h, 074h, 00ch, 0c4h, 05eh, 0d0h ; ; 0x4ca0
        DB 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h, 00ah, 066h, 083h, 07eh, 0d0h, 000h, 00fh, 084h ; ; 0x4cb0
        DB 02fh, 001h, 0c4h, 05eh, 0d0h, 066h, 026h, 0c7h, 047h, 03eh, 000h, 000h, 000h, 000h, 0c4h, 05eh ; ; 0x4cc0
        DB 0d0h, 066h, 026h, 08bh, 047h, 02dh, 066h, 089h, 046h, 0c8h, 0c4h, 05eh, 0d0h, 066h, 026h, 08bh ; ; 0x4cd0
        DB 047h, 01dh, 066h, 03bh, 046h, 00ah, 075h, 07eh, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 00eh, 0e8h ; ; 0x4ce0; e8 -> 0x0bf7 cross-cell
        DB 005h, 0bfh, 083h, 0c4h, 004h, 089h, 056h, 0ach, 089h, 046h, 0aah, 066h, 083h, 07eh, 0aah, 000h ; ; 0x4cf0
        DB 074h, 064h, 0c4h, 05eh, 0aah, 066h, 026h, 083h, 07fh, 01dh, 000h, 075h, 059h, 066h, 08bh, 046h ; ; 0x4d00
        DB 0c8h, 066h, 089h, 046h, 0a2h, 0c4h, 05eh, 0c8h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h ; ; 0x4d10
        DB 0a6h, 0ebh, 014h, 066h, 08bh, 046h, 0a6h, 066h, 089h, 046h, 0a2h, 0c4h, 05eh, 0a6h, 066h, 026h ; ; 0x4d20
        DB 08bh, 047h, 008h, 066h, 089h, 046h, 0a6h, 066h, 083h, 07eh, 0a6h, 000h, 074h, 01ch, 0c4h, 05eh ; ; 0x4d30
        DB 0a6h, 066h, 026h, 08bh, 047h, 012h, 066h, 03bh, 046h, 0d0h, 075h, 00eh, 0c4h, 05eh, 0a6h, 066h ; ; 0x4d40
        DB 026h, 08bh, 047h, 016h, 066h, 03bh, 046h, 00ah, 07ch, 0c9h, 0c4h, 05eh, 0aah, 066h, 08bh, 046h ; ; 0x4d50
        DB 0a2h, 066h, 026h, 089h, 047h, 02dh, 0c4h, 05eh, 0c8h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h ; ; 0x4d60
        DB 046h, 0c8h, 0ebh, 068h, 066h, 083h, 07eh, 00ah, 000h, 075h, 01ah, 0c4h, 05eh, 0c8h, 066h, 026h ; ; 0x4d70
        DB 08bh, 047h, 016h, 066h, 03bh, 046h, 00eh, 075h, 00ch, 0c4h, 05eh, 0d0h, 066h, 08bh, 046h, 0c8h ; ; 0x4d80
        DB 066h, 026h, 089h, 047h, 02dh, 066h, 083h, 07eh, 00eh, 000h, 07eh, 034h, 0c4h, 05eh, 0c8h, 066h ; ; 0x4d90
        DB 08bh, 046h, 00ah, 066h, 003h, 046h, 00eh, 066h, 026h, 039h, 047h, 016h, 07ch, 022h, 0c4h, 05eh ; ; 0x4da0
        DB 0c8h, 066h, 026h, 08bh, 047h, 016h, 066h, 02bh, 046h, 00eh, 066h, 050h, 0ffh, 076h, 0d2h, 0ffh ; ; 0x4db0
        DB 076h, 0d0h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h ; ; 0x4dc0
        CALL    FAR PTR @Op7_081d$qnv                  ; ; 0x4dc8 9a +st3 -> (7,0x081d) EMITTED
        DB 083h, 0c4h, 00ch                            ; ; 0x4dcd
        DB 0c4h, 05eh, 0c8h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0c8h, 066h, 083h, 07eh, 0c8h ; ; 0x4dd0
        DB 000h, 074h, 00eh, 0c4h, 05eh, 0c8h, 066h, 026h, 08bh, 047h, 012h, 066h, 03bh, 046h, 0d0h, 074h ; ; 0x4de0
        DB 083h, 080h, 07eh, 0afh, 000h, 074h, 029h, 066h, 06ah, 000h, 06ah, 000h, 066h, 06ah, 000h, 066h ; ; 0x4df0
        DB 0ffh, 076h, 0bch, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 00eh, 0e8h, 0adh, 0c6h, 083h, 0c4h, 00eh ; ; 0x4e00; e8 -> 0x14ba cross-cell
        DB 052h, 050h, 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h ; ; 0x4e10
        CALL    FAR PTR @Op7_081d$qnv                  ; ; 0x4e18 9a +st3 -> (7,0x081d) EMITTED
        DB 083h, 0c4h, 00ch                            ; ; 0x4e1d
        DB 066h, 0ffh, 076h, 0b0h, 066h, 08bh, 046h, 0bch, 066h, 02bh, 046h, 0b4h, 066h, 050h, 066h, 0ffh ; ; 0x4e20
        DB 076h, 0b4h, 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h ; ; 0x4e30
        CALL    FAR PTR @Op7_18e8$qnv                  ; ; 0x4e38 9a +st3 -> (7,0x18e8) EMITTED
        DB 083h, 0c4h, 010h                            ; ; 0x4e3d
        DB 08bh, 046h, 0d4h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x4e40
FN4e4e:
@Op14_4e4e$qnv:
        DB 08ch, 0d0h                                  ; ; 0x4e4e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 036h, 000h ; ; 0x4e50
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x4e5b 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 0c6h, 046h, 0f9h, 001h, 066h, 0b8h, 0f0h, 0d8h ; ; 0x4e60
        DB 0ffh, 0ffh, 066h, 089h, 046h, 0cch, 066h, 089h, 046h, 0c8h, 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh ; ; 0x4e70
        DB 066h, 089h, 046h, 0d4h, 066h, 089h, 046h, 0d0h, 066h, 0c7h, 046h, 0d8h, 0f0h, 0d8h, 0ffh, 0ffh ; ; 0x4e80
        DB 066h, 0c7h, 046h, 0dch, 0f0h, 0d8h, 0ffh, 0ffh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h ; ; 0x4e90; e8 -> 0x138a cross-cell
        DB 0e8h, 0c4h, 083h, 0c4h, 004h, 089h, 056h, 0f6h, 089h, 046h, 0f4h, 0c4h, 05eh, 0fah, 066h, 026h ; ; 0x4ea0; e8 -> 0x-2d99 cross-cell
        DB 08bh, 047h, 02dh, 066h, 089h, 046h, 0f0h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f0h ; ; 0x4eb0
        CALL    FAR PTR @Op7_0ed2$qnv                  ; ; 0x4ebd 9a +st3 -> (7,0x0ed2) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0eeh, 089h, 046h, 0ech, 066h, 00fh, 0bfh, 046h, 00eh ; ; 0x4ec2
        DB 066h, 089h, 046h, 0e8h, 066h, 00fh, 0bfh, 046h, 010h, 066h, 089h, 046h, 0e4h, 066h, 00fh, 0bfh ; ; 0x4ed0; e8 -> 0x5e3c cross-cell
        DB 046h, 014h, 066h, 089h, 046h, 0e0h, 06ah, 001h, 016h, 08dh, 046h, 0c8h, 050h, 0ffh, 076h, 0fch ; ; 0x4ee0
        DB 0ffh, 076h, 0fah, 00eh, 0e8h, 089h, 0cah, 083h, 0c4h, 00ah, 0c4h, 05eh, 0fah, 066h, 026h, 083h ; ; 0x4ef0; e8 -> 0x1980 cross-cell
        DB 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch ; ; 0x4f00
        DB 0ebh, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 014h, 0beh, 083h, 0c4h, 004h, 00bh ; ; 0x4f10; e8 -> 0x0d30 cross-cell
        DB 0c2h, 075h, 010h, 066h, 081h, 07eh, 0c8h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 006h, 08bh, 046h, 0c8h ; ; 0x4f20
        DB 001h, 046h, 00eh, 0e9h, 0bbh, 001h, 066h, 081h, 07eh, 0d0h, 0f0h, 0d8h, 0ffh, 0ffh, 075h, 004h ; ; 0x4f30
        DB 033h, 0c0h, 0ebh, 003h, 08bh, 046h, 0d0h, 003h, 046h, 0e4h, 089h, 046h, 010h, 0c4h, 05eh, 0fah ; ; 0x4f40
        DB 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 00eh, 026h ; ; 0x4f50
        DB 08bh, 047h, 00ch, 0ebh, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0c1h, 0bdh, 083h ; ; 0x4f60; e8 -> 0x0d30 cross-cell
        DB 0c4h, 004h, 00bh, 0c2h, 075h, 010h, 066h, 081h, 07eh, 0d8h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 006h ; ; 0x4f70
        DB 08bh, 046h, 0d8h, 001h, 046h, 010h, 066h, 081h, 07eh, 0d4h, 0f0h, 0d8h, 0ffh, 0ffh, 075h, 004h ; ; 0x4f80
        DB 033h, 0c0h, 0ebh, 003h, 08bh, 046h, 0d4h, 08bh, 056h, 0e0h, 02bh, 0d0h, 089h, 056h, 014h, 0c4h ; ; 0x4f90
        DB 05eh, 0fah, 066h, 026h, 0ffh, 077h, 01dh, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 043h, 000h ; ; 0x4fa0
        DB 074h, 010h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 043h, 026h, 08bh, 057h, 002h, 026h, 08bh, 007h ; ; 0x4fb0
        DB 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 052h, 050h, 08bh, 046h, 0fah, 005h, 035h, 000h, 0ffh, 076h ; ; 0x4fc0
        DB 0fch, 050h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 040h, 066h, 08bh, 056h, 0f4h, 066h, 02bh ; ; 0x4fd0
        DB 056h, 0ech, 066h, 02bh, 0c2h, 066h, 050h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f0h, 016h, 08dh, 046h ; ; 0x4fe0
        DB 00eh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; ; 0x4ff0
        CALL    FAR PTR @Op19_18c2$qnv                 ; ; 0x4ff8 9a +st3 -> (19,0x18c2) EMITTED
        DB 083h, 0c4h, 01ch                            ; ; 0x4ffd
        DB 0c6h, 046h, 0f9h, 000h, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 021h, 001h, 046h, 00eh, 0c4h, 05eh ; ; 0x5000
        DB 0fah, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 012h ; ; 0x5010
        DB 026h, 08bh, 047h, 010h, 0ebh, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 062h, 0bch ; ; 0x5020; e8 -> 0x0c92 cross-cell
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 010h, 066h, 081h, 07eh, 0cch, 0f0h, 0d8h, 0ffh, 0ffh, 074h ; ; 0x5030
        DB 006h, 08bh, 046h, 0cch, 001h, 046h, 00eh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 01dh, 066h ; ; 0x5040
        DB 001h, 046h, 0f4h, 0ebh, 018h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 040h, 066h, 001h, 046h ; ; 0x5050
        DB 0ech, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0f0h, 0c4h, 05eh, 0f0h ; ; 0x5060
        DB 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 012h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 040h ; ; 0x5070
        DB 066h, 003h, 046h, 0ech, 066h, 03bh, 046h, 0f4h, 07eh, 0cbh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; ; 0x5080
        DB 00eh, 0e8h, 063h, 0bbh, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh ; ; 0x5090; e8 -> 0x0bf7 cross-cell
        DB 0fah, 000h, 074h, 04dh, 06ah, 001h, 016h, 08dh, 046h, 0c8h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h ; ; 0x50a0
        DB 0fah, 00eh, 0e8h, 0cbh, 0c8h, 083h, 0c4h, 00ah, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 00ch ; ; 0x50b0; e8 -> 0x1980 cross-cell
        DB 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 0ebh, 00dh ; ; 0x50c0
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 056h, 0bch, 083h, 0c4h, 004h, 00bh, 0c2h, 075h ; ; 0x50d0; e8 -> 0x0d30 cross-cell
        DB 010h, 066h, 081h, 07eh, 0c8h, 0f0h, 0d8h, 0ffh, 0ffh, 074h, 006h, 08bh, 046h, 0c8h, 001h, 046h ; ; 0x50e0
        DB 00eh, 066h, 083h, 07eh, 0fah, 000h, 074h, 01ch, 08bh, 046h, 012h, 02bh, 046h, 00eh, 066h, 098h ; ; 0x50f0
        DB 0c4h, 05eh, 0fah, 066h, 026h, 03bh, 047h, 021h, 00fh, 08dh, 02ah, 0feh, 080h, 07eh, 0f9h, 000h ; ; 0x5100
        DB 00fh, 085h, 022h, 0feh, 08bh, 046h, 00eh, 099h, 02bh, 046h, 0e8h, 01bh, 056h, 0eah, 08dh, 066h ; ; 0x5110; e8 -> 0xa738 cross-cell
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; ; 0x5120

; DEBT rows:
;   0x46e4 st2 -> (14,0x0000)
;   0x46e7 st5 -> (14,0x469b)

SEG14C  ENDS
        END
