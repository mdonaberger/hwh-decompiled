; O34_0000.ASM - MAIN16.DLL ord-34 cell [0x0000,0x025c) (604 B of 7659; seg 34 gid 0x1108, fn [0x0048,0x00de) + fn [0x011a,0x019d) + fn [0x01d9,0x025c) + head run [0x0000,0x0048) + run [0x00de,0x011a) + run [0x019d,0x01d9)).
; Segment md5 c0cfcdfd1814d7f22e10398efc2b0c8f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 39: st2 x6, st3 x23, st5 x10; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG34C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG34C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0000 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG34C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG34C
        PUBLIC  @Op34_0000$qnv

; MINTS Tq3Ledger16 (readout 028): @Op34_0000$qnv - the seg-34 offset-0
; anchor (the amendment-A base-0 seat; zero image bytes).
@Op34_0000$qnv  LABEL   BYTE

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x0000 | st3@ (4,0x2908) park @0x0000
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x000e | st3@ (4,0x294a) park @0x000e
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x001c | st3@ (4,0x294a) park @0x001c
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x002a | st5@ (34,0x0000) park @0x0036
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h; 0x0038 | st5@ (34,0x000e) park @0x003e
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh; 0x0046 | st2@ (57,0x2396) park @0x0049; st5@ (34,0x001c) park @0x0046
        DB 000h                                                                              ; 0x0054 | st5@ (34,0x002a) park @0x005e; st2@ (34,0x0000) park @0x005b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0055 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x005a | st5@ (34,0x002a) park @0x005e; st2@ (34,0x0000) park @0x005b
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0060 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0065
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh; 0x0073 | st3@ (34,0x0fa8) park @0x0076
        DB 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh; 0x0081 | st3@ (34,0x1486) park @0x008e
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x008f
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h; 0x009d | st3@ (34,0x0fa8) park @0x009e
        DB 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h; 0x00ab
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h; 0x00b9 | st3@ (34,0x0f3c) park @0x00ba
        DB 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h; 0x00c7
        DB 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h; 0x00d5 | st3@ (4,0x2908) park @0x00de
        DB 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h; 0x00e3 | st3@ (4,0x294a) park @0x00e8
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h; 0x00f1 | st3@ (4,0x294a) park @0x00f6
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h; 0x00ff
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h; 0x010d | st5@ (34,0x00de) park @0x0110; st5@ (34,0x00f6) park @0x0118
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h            ; 0x011b | st2@ (57,0x2396) park @0x011b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0127 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x012c | st5@ (34,0x0104) park @0x0130; st2@ (34,0x0000) park @0x012d
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0132 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0137
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x0145 | st3@ (34,0x0e42) park @0x014e
        DB 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h, 0feh; 0x0153
        DB 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h; 0x0161
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x016f | st3@ (34,0x0f3c) park @0x0179
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x017d
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x018b
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0199 | st3@ (4,0x2908) park @0x019d
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x01a7 | st3@ (4,0x294a) park @0x01a7
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x01b5 | st3@ (4,0x294a) park @0x01b5
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x01c3 | st5@ (34,0x019d) park @0x01cf
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x01d1 | st2@ (57,0x2396) park @0x01da; st5@ (34,0x01b5) park @0x01d7
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x01df | st2@ (34,0x0000) park @0x01ec
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x01e6 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x01eb | st5@ (34,0x01c3) park @0x01ef; st2@ (34,0x0000) park @0x01ec
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x01f1 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x01f6
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h; 0x0204 | st3@ (34,0x0e42) park @0x0207
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh; 0x0212
        DB 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h; 0x0220
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x022e | st3@ (34,0x0f3c) park @0x0238
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x023c
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x024a
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0258

SEG34C  ENDS
        END
