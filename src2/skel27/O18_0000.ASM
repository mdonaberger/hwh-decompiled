; O18_0000.ASM - MAIN16.DLL ord-18 cell [0x0000,0x028e) (654 B of 7962; seg 18 gid 0x1088, fn [0x0000,0x0015) + run [0x0015,0x0039) + the 5-fn chain [0x0039..0x028e) (0039/0092/00dd/0106/01b6)).
; Segment md5 e4133980c8da009cce8bf5fd64226851. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 23: st2 x7, st2+add x1, st3 x15; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG18C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG18C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0000 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op18_0039$qnv@0x0039


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op5_07e8$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR
        EXTRN   @Op6_1749$qnv:FAR

SEG18C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG18C
; MINTS TQ2Ledger16 (readout 027): @Op18_0000$qnv - the seg offset-0 anchor
; (zero image bytes: PUBLIC + LABEL at the cell start).
        PUBLIC  @Op18_0000$qnv
@Op18_0000$qnv  LABEL   BYTE


        PUBLIC  @Op18_0039$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0000 | st2@ (57,0x087e) park @0x0001
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x000c st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x0011
        DD     FAR PTR @Op6_1749$qnv                                                        ; 0x0015 st3@ (6,0x1749) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0019
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0027
        DB 000h, 000h, 015h, 000h                                                           ; 0x0035
@Op18_0039$qnv:
        DB 0b8h, 0ffh                                                                       ; 0x0039 | st2@ (57,0x087e) park @0x003a
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                        ; 0x003b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0045 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x004a
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0058 | st2@ (17,0x26b0) park @0x0062
        DB 007h, 0b8h, 026h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0066
        CALL   FAR PTR @Op5_07e8$qnv                                                         ; 0x0071 st3@ (5,0x7e8) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0076
        DB 006h                                                                              ; 0x0084
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0085 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x008a | st2@ (57,0x087e) park @0x0093
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                          ; 0x0098
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x009f st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x00a4
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x00b2
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x00b8 st3@ (5,0xb5b) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h; 0x00bd
        DB 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh; 0x00cb
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x00d9 | st2@ (57,0x087e) park @0x00de
        DB 033h, 0c0h                                                                        ; 0x00e7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x00e9 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x00ee
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x00fa st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x00ff | st2@ (57,0x087e) park @0x0107
        DB 01eh, 08eh, 0d8h, 0b8h, 026h, 000h                                                ; 0x010d | st2@ (18,0x0000) park @0x0119
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0113 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 023h, 000h                                                ; 0x0118 | st2@ (18,0x0000) park @0x0119
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x011e st3@ (55,0x0) EMITTED
        DB 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h, 0ebh, 061h, 0c4h, 05eh, 006h, 026h; 0x0123
        DB 0c4h, 05fh, 008h, 08bh, 046h, 0d8h, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 08bh, 047h; 0x0131
        DB 002h, 026h, 08bh, 017h, 089h, 046h, 0fch, 089h, 056h, 0fah, 066h, 083h, 07eh, 0fah; 0x013f
        DB 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                  ; 0x014d
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x0158 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x015d
        DB 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh; 0x016b
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h; 0x0179
        DB 000h, 0ebh, 000h, 066h, 0ffh, 046h, 0d8h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h; 0x0187
        DB 004h, 066h, 03bh, 046h, 0d8h, 077h, 091h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h; 0x0195
        DB 004h, 000h, 000h, 000h, 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h; 0x01a3
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x01b1 | st2@ (57,0x087e) park @0x01b7
        DB 0d8h, 0b8h, 004h, 000h                                                            ; 0x01bf
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x01c3 st3@ (1,0x4106) EMITTED
        DB 056h, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 006h, 00fh, 084h, 0abh, 000h, 0c4h; 0x01c8
        DB 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h; 0x01d6
        DB 00ch, 076h, 041h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h; 0x01e4
        DB 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh; 0x01f2
        DB 077h, 008h                                                                        ; 0x0200
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0202 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ch, 0c1h, 0e0h, 002h, 050h; 0x0207
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x0215 st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h; 0x021a
        DB 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 089h; 0x0228
        DB 047h, 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 030h, 0c4h, 05eh; 0x0236
        DB 00ah, 026h, 0c4h, 05fh, 008h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h; 0x0244
        DB 08bh, 047h, 002h, 026h, 08bh, 017h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 08bh; 0x0252
        DB 076h, 0fah, 0c1h, 0e6h, 002h, 003h, 0deh, 026h, 089h, 047h, 002h, 026h, 089h, 017h; 0x0260
        DB 066h, 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh; 0x026e
        DB 046h, 0fah, 077h, 0c2h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h, 0feh; 0x027c
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x028a

SEG18C  ENDS
        END
