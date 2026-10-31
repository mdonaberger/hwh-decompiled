; UDEC6391.ASM - UNLOCK.EXE ord-14 cell [0x5dec,0x6391) (1445 B of 26256; seg 14 gid 0x1068, census band).
; NEAR TWIN (measured this session): fixup tables identical (272/272); data differs at SEVEN per-binary immediate sites (14 B in 7 clusters of 2 B: [0x19c7,0x19c9) H=44 61 U=2c 58; [0x65e0,0x65e2) H=48 61 U=30 58; [0x65e4,0x65e6) same pair; [0x65ee,0x65f0) H=50 61 U=38 58; [0x65f2,0x65f4) H=4c 61 U=34 58; [0x65f7,0x65f9) H=54 61 U=3c 58; [0x6600,0x6602) H=58 61 U=40 58) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 57 fns (1E-class) 11,715 B + 36 runs 14,541 B = 26,256 checksum-true (both binaries, identical span tables); 272 fixups by-tgt 1:90 13:15 16:6 25:7 28:24 7:36 d:18 e:72 f:4; by-stype st2 19 / st3 216 / st5 37; 182 far-call sites.
; zone md5 280d0fca681fbb476756c2dc28ae463f fixups 18 span 1445 B
; DEBT CLASSES: st3 -> (13,{690f,6944,69cb,6a59}) + (22,03b1) neighbor providers (NEW EXT43 scaffold mints); (7,*)(15,*)(19,*)(22,03dd)(37,0ddd)(37,103c)(40,*)(1,*) real providers (landed); st2 (14,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); WORD SEGDEF at the 0x5dec start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op15_0000$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op7_0126$qnv:FAR
        EXTRN   @Op7_0177$qnv:FAR
        EXTRN   @Op7_0225$qnv:FAR
        EXTRN   @Op14_665c$qnv:FAR

        PUBLIC  @Op14_5dec$qnv
        PUBLIC  @Op14_5f4d$qnv
        PUBLIC  @Op14_5fd0$qnv
        PUBLIC  @Op14_613d$qnv
        PUBLIC  @Op14_6310$qnv
        PUBLIC  @Op14_632c$qnv
        PUBLIC  @Op14_634c$qnv
SEG14C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG14C

FN5dec:
@Op14_5dec$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x5dec
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x5df0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5df9 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h                                  ; 0x5dfe
        DB 07eh, 006h, 000h, 075h, 016h, 06ah, 025h    ; 0x5e00
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x5e07 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h                      ; 0x5e0c
        DB 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 01fh, 001h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x5e10
        DB 006h                                        ; 0x5e20
        CALL    FAR PTR @Op15_0000$qnv                 ; 0x5e21 9a +st3 -> (15,0x0000) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h ; 0x5e26
        MOV     WORD PTR ES:[BX+2], SEG @Op14_665c$qnv   ; 0x5e30 +st2a1 -> (14,0x665c) EMITTED
        DB 026h, 0c7h, 007h, 064h, 066h, 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h ; 0x5e32
        DB 023h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 010h, 066h, 026h, 089h, 047h, 007h, 0c4h, 05eh, 006h ; 0x5e40
        DB 066h, 08bh, 046h, 014h, 066h, 026h, 089h, 047h, 013h, 066h, 083h, 07eh, 014h, 0ffh, 074h, 00ah ; 0x5e50
        DB 066h, 08bh, 046h, 014h, 066h, 03bh, 046h, 010h, 07eh, 00ch, 066h, 083h, 07eh, 010h, 0ffh, 074h ; 0x5e60
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 0c4h, 05eh, 006h, 026h, 088h, 047h, 005h, 0c4h ; 0x5e70
        DB 05eh, 006h, 026h, 0c6h, 047h, 006h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 004h, 001h, 06ah ; 0x5e80
        DB 000h, 066h, 06ah, 000h, 066h, 083h, 07eh, 010h, 0ffh, 075h, 00ah, 0c4h, 05eh, 00ch, 066h, 026h ; 0x5e90
        DB 08bh, 047h, 01dh, 0ebh, 004h, 066h, 08bh, 046h, 010h, 066h, 050h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x5ea0
        DB 00ch, 00eh, 0e8h, 005h, 0b6h, 083h, 0c4h, 00eh, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh ; 0x5eb0; e8 -> 0x14ba cross-cell
        DB 006h, 026h, 083h, 07fh, 023h, 004h, 074h, 030h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h ; 0x5ec0; e8 -> 0x0bad cross-cell
        DB 0dbh, 0ach, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 083h ; 0x5ed0
        DB 07fh, 023h, 003h, 074h, 013h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0beh, 0ach, 083h ; 0x5ee0; e8 -> 0x0bad cross-cell
        DB 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h ; 0x5ef0
        DB 026h, 089h, 047h, 01fh, 066h, 083h, 07eh, 010h, 0ffh, 075h, 00ah, 0c4h, 05eh, 00ch, 066h, 026h ; 0x5f00
        DB 08bh, 047h, 01dh, 0ebh, 004h, 066h, 08bh, 046h, 010h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h ; 0x5f10
        DB 00bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh ; 0x5f20
        DB 077h, 01fh                                  ; 0x5f30
        CALL    FAR PTR @Op7_0126$qnv                  ; 0x5f32 9a +st3 -> (7,0x0126) EMITTED
        DB 083h, 0c4h, 008h, 066h, 036h, 0ffh, 006h, 010h, 000h ; 0x5f37
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5f40
FN5f4d:
@Op14_5f4d$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x5f4d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x5f50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5f59 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh                                  ; 0x5f5e
        DB 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 05ch, 0c4h ; 0x5f60
        DB 05eh, 006h ; 0x5f70
        MOV     WORD PTR ES:[BX+2], SEG @Op14_665c$qnv   ; 0x5f76 +st2a1 -> (14,0x665c) EMITTED
        DB 026h, 0c7h, 007h, 064h, 066h, 0c4h, 05eh, 006h ; 0x5f78
        DB 026h, 080h, 07fh, 004h, 000h, 074h, 024h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 01fh, 000h ; 0x5f80
        DB 074h, 019h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h ; 0x5f90
        DB 0ffh, 077h, 01fh                            ; 0x5fa0
        CALL    FAR PTR @Op7_0177$qnv                  ; 0x5fa3 9a +st3 -> (7,0x0177) EMITTED
        DB 083h, 0c4h, 008h, 066h, 036h, 0ffh, 00eh, 010h ; 0x5fa8
        DB 000h, 066h, 036h, 0ffh, 00eh, 010h, 000h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h ; 0x5fb0
        DB 0ffh, 076h, 006h                            ; 0x5fc0
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x5fc3 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x5fc8
FN5fd0:
@Op14_5fd0$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x5fd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5fdd 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 004h, 000h, 074h, 00bh, 0c4h, 05eh, 006h, 066h ; 0x5fe2
        DB 026h, 083h, 07fh, 01fh, 000h, 075h, 017h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 00bh, 0ffh ; 0x5ff0
        DB 0ffh, 0ffh, 0ffh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh ; 0x6000
        DB 006h, 066h, 026h, 08bh, 047h, 01fh, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x6010
        DB 021h, 026h, 0ffh, 077h, 01fh, 00eh, 0e8h, 044h, 0abh, 083h, 0c4h, 004h, 089h, 056h, 0f8h, 089h ; 0x6020; e8 -> 0x0b6d cross-cell
        DB 046h, 0f6h, 06ah, 000h, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 007h, 0ffh ; 0x6030
        DB 075h, 00ah, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 01dh, 0ebh, 047h, 0c4h, 05eh, 006h, 026h ; 0x6040
        DB 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh, 00eh, 0e8h, 052h, 0abh, 083h, 0c4h, 004h, 00bh, 0c2h ; 0x6050; e8 -> 0x0bad cross-cell
        DB 074h, 026h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh, 00eh, 0e8h, 03ch ; 0x6060; e8 -> 0x0bad cross-cell
        DB 0abh, 083h, 0c4h, 004h, 052h, 050h, 00eh, 0e8h, 010h, 0b3h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh ; 0x6070; e8 -> 0x138a cross-cell
        DB 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 0ebh, 003h, 066h, 033h, 0c0h, 0c4h, 05eh, 006h, 066h, 026h ; 0x6080
        DB 003h, 047h, 007h, 066h, 050h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 00eh, 0e8h, 01bh, 0b4h, 083h ; 0x6090; e8 -> 0x14ba cross-cell
        DB 0c4h, 00eh, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 023h, 004h ; 0x60a0
        DB 074h, 030h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 0f1h, 0aah, 083h, 0c4h, 004h, 089h ; 0x60b0; e8 -> 0x0bad cross-cell
        DB 056h, 0f4h, 089h, 046h, 0f2h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 023h, 003h, 074h, 013h, 0ffh ; 0x60c0
        DB 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 0d4h, 0aah, 083h, 0c4h, 004h, 089h, 056h, 0f4h, 089h ; 0x60d0; e8 -> 0x0bad cross-cell
        DB 046h, 0f2h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0f2h, 066h, 026h, 089h, 047h, 01fh, 0ffh, 076h ; 0x60e0
        DB 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x60f0
        DB 021h, 026h, 0ffh, 077h, 01fh                ; 0x6100
        CALL    FAR PTR @Op7_0225$qnv                  ; 0x6105 9a +st3 -> (7,0x0225) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h          ; 0x610a
        DB 026h, 0c6h, 047h, 006h, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x6110
        DB 00eh, 0e8h, 066h, 0b2h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00dh, 026h, 089h ; 0x6120; e8 -> 0x138a cross-cell
        DB 047h, 00bh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x6130
FN613d:
@Op14_613d$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x613d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x6140
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x614a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x614f
        DB 05eh, 006h, 026h, 080h, 07fh, 004h, 000h, 075h, 017h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h ; 0x6150
        DB 00bh, 0ffh, 0ffh, 0ffh, 0ffh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x6160
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 00bh, 0ffh, 075h, 003h, 0e9h, 087h, 001h, 0c4h, 05eh ; 0x6170
        DB 006h, 066h, 026h, 08bh, 047h, 01fh, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 080h, 07fh ; 0x6180
        DB 006h, 000h, 00fh, 084h, 084h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 01fh, 000h, 074h ; 0x6190
        DB 079h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 005h, 000h, 074h, 033h, 0c4h, 05eh, 006h, 066h, 026h ; 0x61a0
        DB 08bh, 047h, 01fh, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 066h, 026h, 083h, 07fh, 010h, 000h ; 0x61b0
        DB 074h, 00dh, 0c4h, 05eh, 0f6h, 026h, 08bh, 057h, 012h, 026h, 08bh, 047h, 010h, 0ebh, 00dh, 0ffh ; 0x61c0
        DB 076h, 0f8h, 0ffh, 076h, 0f6h, 00eh, 0e8h, 0b9h, 0aah, 083h, 0c4h, 004h, 0ebh, 031h, 0c4h, 05eh ; 0x61d0; e8 -> 0x0c92 cross-cell
        DB 006h, 066h, 026h, 08bh, 047h, 01fh, 066h, 089h, 046h, 0f2h, 0c4h, 05eh, 0f2h, 066h, 026h, 083h ; 0x61e0
        DB 07fh, 00ch, 000h, 074h, 00dh, 0c4h, 05eh, 0f2h, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch ; 0x61f0
        DB 0ebh, 00dh, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 024h, 0abh, 083h, 0c4h, 004h, 0c4h ; 0x6200; e8 -> 0x0d30 cross-cell
        DB 05eh, 006h, 026h, 089h, 057h, 021h, 026h, 089h, 047h, 01fh, 0c4h, 05eh, 006h, 026h, 0c6h, 047h ; 0x6210
        DB 006h, 001h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 01fh, 000h, 00fh, 084h, 0afh, 000h, 0c4h ; 0x6220
        DB 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh, 00eh, 0e8h, 04ch, 0b1h, 083h, 0c4h ; 0x6230; e8 -> 0x138a cross-cell
        DB 004h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00dh, 026h, 089h, 047h, 00bh, 0c4h, 05eh, 006h, 026h ; 0x6240
        DB 080h, 07fh, 005h, 000h, 074h, 01dh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00bh, 0c4h, 05eh ; 0x6250
        DB 006h, 066h, 026h, 03bh, 047h, 013h, 07eh, 00bh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 013h ; 0x6260
        DB 0ffh, 075h, 01ch, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 005h, 000h, 075h, 01eh, 0c4h, 05eh, 006h ; 0x6270
        DB 066h, 026h, 08bh, 047h, 00bh, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 013h, 07dh, 00ch, 0c4h ; 0x6280
        DB 05eh, 006h, 066h, 026h, 0c7h, 047h, 00bh, 0ffh, 0ffh, 0ffh, 0ffh, 066h, 083h, 07eh, 0fah, 000h ; 0x6290
        DB 074h, 021h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; 0x62a0
        DB 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x62b0
        CALL    FAR PTR @Op7_0225$qnv                  ; 0x62b9 9a +st3 -> (7,0x0225) EMITTED
        DB 083h, 0c4h                                  ; 0x62be
        DB 00ch, 0ebh, 019h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h ; 0x62c0
        DB 026h, 0ffh, 077h, 01fh                      ; 0x62d0
        CALL    FAR PTR @Op7_0126$qnv                  ; 0x62d4 9a +st3 -> (7,0x0126) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 027h, 066h, 083h    ; 0x62d9
        DB 07eh, 0fah, 000h, 074h, 014h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x62e0
        DB 0fah                                        ; 0x62f0
        CALL    FAR PTR @Op7_0177$qnv                  ; 0x62f1 9a +st3 -> (7,0x0177) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h ; 0x62f6
        DB 00bh, 0ffh, 0ffh, 0ffh, 0ffh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x6300
FN6310:
@Op14_6310$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x6310
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x631c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 023h, 01fh, 05dh, 04dh, 0cbh ; 0x6321
FN632c:
@Op14_632c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x632c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x6330
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6338 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h                            ; 0x633d
        DB 026h, 08bh, 057h, 00dh, 026h, 08bh, 047h, 00bh, 01fh, 05dh, 04dh, 0cbh ; 0x6340
FN634c:
@Op14_634c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x634c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x6350
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6358 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h                            ; 0x635d
        DB 026h, 080h, 07fh, 004h, 000h, 074h, 020h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00dh, 026h, 08bh ; 0x6360
        DB 047h, 00bh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01fh, 026h, 003h, 047h, 01dh, 026h, 013h, 057h ; 0x6370
        DB 01fh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 006h, 0bah, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 01fh, 05dh, 04dh ; 0x6380
        DB 0cbh                                        ; 0x6390

; DEBT rows:
;   0x5e30 st2 -> (14,0x665c)
;   0x5f76 st2 -> (14,0x665c)

SEG14C  ENDS
        END
