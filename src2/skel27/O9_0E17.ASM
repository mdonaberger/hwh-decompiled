; O9_0E17.ASM - MAIN16.DLL ord-9 cell [0x0e17,0x0f8f) (376 B of 6003; seg 9 gid 0x1040, the 3-fn chain [0x0e17..0x0f8f) (0e17/0e9a/0f22)).
; Segment md5 87a46704aaf2d4d7178cd59102bf533e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 19: st2 x4, st2+add x2, st3 x12, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG09C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0e17 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op9_0f22$qnv@0x0f22


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op7_025c$qnv:FAR
        EXTRN   @Op7_0303$qnv:FAR

SEG09C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG09C

        PUBLIC  @Op9_0f22$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x0e17 | st2@ (57,0x054c) park @0x0e18
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e24 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0e29 | st5@ (9,0x0e01) park @0x0e2d; st2@ (9,0x0c3e) park @0x0e2a
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0e2f st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0e34
        DB 0eeh, 050h                                                                        ; 0x0e42
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0e44 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x0e49
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0e57
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0e65
        DB 0eeh, 050h                                                                        ; 0x0e73
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0e75 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0e7a
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0e88
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0e96 | st2@ (57,0x054c) park @0x0e9b
        DB 033h, 0c0h                                                                        ; 0x0ea4
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ea6 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 032h                              ; 0x0eab
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0eb4 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 04ch, 06ah; 0x0eb9
        DB 0ffh, 06ah, 002h, 06ah, 001h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x0ec7
        CALL   FAR PTR @Op7_025c$qnv                                                        ; 0x0ed5 st3@ (7,0x25c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0eda | st2@ (9,0x1707) park @0x0ee4
        DB 007h, 00fh, 017h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 01ch, 000h, 0ffh, 076h; 0x0ee8
        DB 008h, 050h                                                                       ; 0x0ef6
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0ef8 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 006h, 00eh, 000h, 0c4h, 05eh; 0x0efd
        DB 006h, 026h, 0c7h, 047h, 008h, 011h, 001h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh; 0x0f0b
        DB 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                             ; 0x0f19
@Op9_0f22$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                                                     ; 0x0f22 | st2@ (57,0x054c) park @0x0f23
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                          ; 0x0f27
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f2e st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0f33
        DB 000h, 074h, 046h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0f41 | st2@ (9,0x1707) park @0x0f4b
        DB 007h, 00fh, 017h, 06ah, 002h, 08bh, 046h, 006h, 005h, 01ch, 000h, 0ffh, 076h, 008h; 0x0f4f
        DB 050h                                                                              ; 0x0f5d
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0f5e st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                 ; 0x0f63
        CALL   FAR PTR @Op7_0303$qnv                                                        ; 0x0f6e st3@ (7,0x303) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0f73
        DB 006h                                                                             ; 0x0f81
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0f82 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0f87

SEG09C  ENDS
        END
