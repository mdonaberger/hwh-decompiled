; O38_0000.ASM - MAIN16.DLL ord-38 cell [0x0000,0x0235) (565 B of 6947; seg 38 gid 0x1128, fn [0x0000,0x0015) + fn [0x0039,0x0084) + fn [0x0084,0x00ad) + fn [0x00ad,0x015d) + fn [0x015d,0x0235) + run [0x0015,0x0039)).
; Segment md5 ff3d367806f36c7f49224855847bdc6c. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x6, st3 x12; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG38C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0000 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.

        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR

SEG38C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG38C

; MINTS T4T5Ledger16 (readout 024/025): @Op38_0000$qnv - the seg offset-0 anchor
; (zero image bytes: PUBLIC + LABEL at the cell start).
        PUBLIC  @Op38_0000$qnv
@Op38_0000$qnv  LABEL   BYTE

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0000 | st2@ (57,0x26f0) park @0x0001
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x000c st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h; 0x0011 | st3@ (37,0x2000) park @0x0015
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h; 0x001f
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 015h, 000h, 0b8h, 0ffh; 0x002d | st2@ (57,0x26f0) park @0x003a
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                  ; 0x003b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0046 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x004b
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x0059
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x005f st3@ (5,0xb5b) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h; 0x0064
        DB 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh; 0x0072
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0080 | st2@ (57,0x26f0) park @0x0085
        DB 033h, 0c0h                                                                        ; 0x008e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0090 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0095
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x00a1 st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x00a6 | st2@ (57,0x26f0) park @0x00ae
        DB 01eh, 08eh, 0d8h, 0b8h, 026h, 000h                                                ; 0x00b4 | st2@ (38,0x0000) park @0x00c0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x00ba st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 023h, 000h                                                ; 0x00bf | st2@ (38,0x0000) park @0x00c0
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x00c5 st3@ (55,0x0) EMITTED
        DB 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h, 0ebh, 061h, 0c4h, 05eh, 006h, 026h; 0x00ca
        DB 0c4h, 05fh, 008h, 08bh, 046h, 0d8h, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 08bh, 047h; 0x00d8
        DB 002h, 026h, 08bh, 017h, 089h, 046h, 0fch, 089h, 056h, 0fah, 066h, 083h, 07eh, 0fah; 0x00e6
        DB 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                  ; 0x00f4
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x00ff st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x0104
        DB 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh; 0x0112
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h; 0x0120
        DB 000h, 0ebh, 000h, 066h, 0ffh, 046h, 0d8h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h; 0x012e
        DB 004h, 066h, 03bh, 046h, 0d8h, 077h, 091h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h; 0x013c
        DB 004h, 000h, 000h, 000h, 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h; 0x014a
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x0158 | st2@ (57,0x26f0) park @0x015e
        DB 0d8h, 0b8h, 004h, 000h                                                            ; 0x0166
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x016a st3@ (1,0x4106) EMITTED
        DB 056h, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 006h, 00fh, 084h, 0abh, 000h, 0c4h; 0x016f
        DB 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h; 0x017d
        DB 00ch, 076h, 041h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h; 0x018b
        DB 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh; 0x0199
        DB 077h, 008h                                                                        ; 0x01a7
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x01a9 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ch, 0c1h, 0e0h, 002h, 050h; 0x01ae
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x01bc st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h; 0x01c1
        DB 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 089h; 0x01cf
        DB 047h, 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 030h, 0c4h, 05eh; 0x01dd
        DB 00ah, 026h, 0c4h, 05fh, 008h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h; 0x01eb
        DB 08bh, 047h, 002h, 026h, 08bh, 017h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 08bh; 0x01f9
        DB 076h, 0fah, 0c1h, 0e6h, 002h, 003h, 0deh, 026h, 089h, 047h, 002h, 026h, 089h, 017h; 0x0207
        DB 066h, 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh; 0x0215
        DB 046h, 0fah, 077h, 0c2h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h, 0feh; 0x0223
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0231

SEG38C  ENDS
        END
