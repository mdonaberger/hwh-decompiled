; O41_0AB5.ASM - MAIN16.DLL ord-41 cell [0x0ab5,0x0d0a) (597 B of 5595; seg 41 gid 0x1140, fns [0x0ab5,0x0b0e)/[0x0b0e,0x0b59)/[0x0b59,0x0b82)/[0x0b82,0x0c32)/[0x0c32,0x0d0a) - replica band 3 head).
; Segment md5 e0f850b1988be2ea0e1375c36cf59af1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 20: st2 x6, st2+add x1, st3 x13; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG41C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG41C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0ab5 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op41_0ab5$qnv@0x0ab5


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op5_07e8$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR

SEG41C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG41C

        PUBLIC  @Op41_0ab5$qnv

@Op41_0ab5$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0ab5 | st2@ (57,0x2958) park @0x0ab6
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ac1 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0ac6
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0ad4 | st2@ (40,0x2693) park @0x0ade
        DB 007h, 09bh, 026h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0ae2
        CALL   FAR PTR @Op5_07e8$qnv                                                         ; 0x0aed st3@ (5,0x7e8) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0af2
        DB 006h                                                                              ; 0x0b00
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0b01 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0b06 | st2@ (57,0x2958) park @0x0b0f
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                          ; 0x0b14
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b1b st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x0b20
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x0b2e
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x0b34 st3@ (5,0xb5b) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h; 0x0b39
        DB 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh; 0x0b47
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0b55 | st2@ (57,0x2958) park @0x0b5a
        DB 033h, 0c0h                                                                        ; 0x0b63
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b65 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0b6a
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x0b76 st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0b7b | st2@ (57,0x2958) park @0x0b83
        DB 01eh, 08eh, 0d8h, 0b8h, 026h, 000h                                                ; 0x0b89 | st2@ (41,0x0a7c) park @0x0b95
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b8f st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 09fh, 00ah                                                ; 0x0b94 | st2@ (41,0x0a7c) park @0x0b95
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0b9a st3@ (55,0x0) EMITTED
        DB 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h, 0ebh, 061h, 0c4h, 05eh, 006h, 026h; 0x0b9f
        DB 0c4h, 05fh, 008h, 08bh, 046h, 0d8h, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 08bh, 047h; 0x0bad
        DB 002h, 026h, 08bh, 017h, 089h, 046h, 0fch, 089h, 056h, 0fah, 066h, 083h, 07eh, 0fah; 0x0bbb
        DB 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                  ; 0x0bc9
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x0bd4 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x0bd9
        DB 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh; 0x0be7
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h; 0x0bf5
        DB 000h, 0ebh, 000h, 066h, 0ffh, 046h, 0d8h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h; 0x0c03
        DB 004h, 066h, 03bh, 046h, 0d8h, 077h, 091h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h; 0x0c11
        DB 004h, 000h, 000h, 000h, 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h; 0x0c1f
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x0c2d | st2@ (57,0x2958) park @0x0c33
        DB 0d8h, 0b8h, 004h, 000h                                                            ; 0x0c3b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c3f st3@ (1,0x4106) EMITTED
        DB 056h, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 006h, 00fh, 084h, 0abh, 000h, 0c4h; 0x0c44
        DB 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h; 0x0c52
        DB 00ch, 076h, 041h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h; 0x0c60
        DB 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh; 0x0c6e
        DB 077h, 008h                                                                        ; 0x0c7c
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0c7e st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ch, 0c1h, 0e0h, 002h, 050h; 0x0c83
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x0c91 st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h; 0x0c96
        DB 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 089h; 0x0ca4
        DB 047h, 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 030h, 0c4h, 05eh; 0x0cb2
        DB 00ah, 026h, 0c4h, 05fh, 008h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h; 0x0cc0
        DB 08bh, 047h, 002h, 026h, 08bh, 017h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 08bh; 0x0cce
        DB 076h, 0fah, 0c1h, 0e6h, 002h, 003h, 0deh, 026h, 089h, 047h, 002h, 026h, 089h, 017h; 0x0cdc
        DB 066h, 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh; 0x0cea
        DB 046h, 0fah, 077h, 0c2h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h, 0feh; 0x0cf8
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0d06

SEG41C  ENDS
        END
