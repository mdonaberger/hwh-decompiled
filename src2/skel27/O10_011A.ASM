; O10_011A.ASM - MAIN16.DLL ord-10 cell [0x011a,0x025c) (322 B of 5666; seg 10 gid 0x1048, fns [0x011a,0x019d)/[0x01d9,0x025c) + run [0x019d,0x01d9)).
; Segment md5 56a9c9d3bca5e6f91792603be698a177. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 19: st2 x4, st3 x11, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG10C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG10C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x011a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG10C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG10C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x011a | st2@ (57,0x05ba) park @0x011b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0127 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x012c | st5@ (10,0x0104) park @0x0130; st2@ (10,0x0000) park @0x012d
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0132 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0137
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0145
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x014d st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0152
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0160
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x016e
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0178 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x017d
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x018b
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0199 | st3@ (4,0x2908) park @0x019d
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x01a7 | st3@ (4,0x294a) park @0x01a7
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x01b5 | st3@ (4,0x294a) park @0x01b5
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x01c3 | st5@ (10,0x019d) park @0x01cf
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x01d1 | st2@ (57,0x05ba) park @0x01da; st5@ (10,0x01b5) park @0x01d7
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x01df | st2@ (10,0x0000) park @0x01ec
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x01e6 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x01eb | st5@ (10,0x01c3) park @0x01ef; st2@ (10,0x0000) park @0x01ec
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x01f1 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x01f6
        DB 0eeh, 050h                                                                        ; 0x0204
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0206 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x020b
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0219
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0227
        DB 0eeh, 050h                                                                        ; 0x0235
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0237 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x023c
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x024a
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0258

SEG10C  ENDS
        END
