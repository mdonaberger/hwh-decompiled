; O16_012B.ASM - MAIN16.DLL ord-16 cell [0x012b,0x0339) (526 B of 3503; seg 16 gid 0x1078, fn2 + runs [0x0160,0x01a8)/[0x023e,0x027a)/[0x02fd,0x0339) + fns 3-4).
; Segment md5 415b63988e4571d15bf77133385af2f9. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 34: st2 x5, st3 x20, st5 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG16C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG16C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x012b ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op16_012b$qnv@0x012b


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG16C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG16C

        PUBLIC  @Op16_012b$qnv

@Op16_012b$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x012b | st2@ (57,0x087e) park @0x012c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0137 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 066h, 0d1h, 0e0h, 066h, 050h, 0ffh; 0x013c
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh; 0x014a
        DB 004h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h; 0x0158 | st3@ (4,0x2908) park @0x0160
        DB 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h; 0x0166 | st3@ (4,0x294a) park @0x016e
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h; 0x0174 | st3@ (4,0x294a) park @0x017c
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh; 0x0182
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h; 0x0190 | st5@ (16,0x0160) park @0x0196
        DB 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h; 0x019e | st5@ (16,0x017c) park @0x01a6; st5@ (16,0x016e) park @0x019e; st2@ (57,0x087e) park @0x01a9
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                              ; 0x01ac
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x01b5 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x01ba | st5@ (16,0x018a) park @0x01be; st2@ (16,0x0160) park @0x01bb
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x01c0 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x01c5
        DB 0eeh, 050h                                                                        ; 0x01d3
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x01d5 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x01da
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x01e8
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x01ed st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x01f2
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x01fd st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0202
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0210
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0219 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x021e
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x022c
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x023a | st3@ (4,0x2908) park @0x023e
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0248 | st3@ (4,0x294a) park @0x0248
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0256 | st3@ (4,0x294a) park @0x0256
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0264 | st5@ (16,0x023e) park @0x0270
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0272 | st5@ (16,0x0256) park @0x0278; st2@ (57,0x087e) park @0x027b
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0280 | st2@ (16,0x0160) park @0x028d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0287 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x028c | st5@ (16,0x0264) park @0x0290; st2@ (16,0x0160) park @0x028d
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0292 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0297
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x02a5
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x02ad st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x02b2
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x02c0
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x02ce
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x02d8 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x02dd
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x02eb
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x02f9 | st3@ (4,0x2908) park @0x02fd
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0307 | st3@ (4,0x294a) park @0x0307
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0315 | st3@ (4,0x294a) park @0x0315
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0323 | st5@ (16,0x02fd) park @0x032f
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh                                    ; 0x0331 | st5@ (16,0x0315) park @0x0337

SEG16C  ENDS
        END
