; O32_1A09.ASM - MAIN16.DLL ord-32 cell [0x1a09,0x1bd4) (459 B of 7124; seg 32 gid 0x10f8, the 3-fn tail chain [0x1a09..0x1bd4) (1a09/1aab/1aed) - BYTE at the odd seam, segment total 7124 even).
; Segment md5 82698bdc39420a84cf068d6ae0824ade. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x5, st2+add x4, st3 x14, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG32C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG32C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1a09 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op32_1a09$qnv@0x1a09, @Op32_1aab$qnv@0x1aab


        .286

        EXTRN   @Op1_3bea$qnv:FAR
        EXTRN   @Op1_3cc8$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   @Op51_00be$qnv:FAR
        EXTRN   @Op51_0122$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG32C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG32C

        PUBLIC  @Op32_1a09$qnv, @Op32_1aab$qnv

@Op32_1a09$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h     ; 0x1a09 | st2@ (57,0x2200) park @0x1a0a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1a16 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0b8h, 0ffh, 0ffh, 0bbh, 0f3h, 019h                        ; 0x1a1b | st2@ (32,0x19ac) park @0x1a20
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1a25 st3@ (55,0x0) EMITTED
        DB 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 065h, 0c4h; 0x1a2a
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 078h, 019h, 0c4h; 0x1a38 | st2@ (32,0x1970) park @0x1a3e
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0fah, 0c7h, 046h, 0e8h; 0x1a46
        DB 00eh, 000h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 06ah, 01dh, 066h, 06ah, 000h, 06ah; 0x1a54 | st5@ (9,0x0235) park @0x1a5a; st2@ (9,0x0235) park @0x1a57
        DB 010h, 06ah, 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                              ; 0x1a62
        CALL   FAR PTR @Op1_3bea$qnv                                                         ; 0x1a6b st3@ (1,0x3bea) EMITTED
        DB 083h, 0c4h, 012h, 0c7h, 046h, 0e8h, 006h, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh; 0x1a70
        DB 076h, 006h                                                                        ; 0x1a7e
        CALL   FAR PTR @Op51_0122$qnv                                                        ; 0x1a80 st3@ (51,0x122) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x1a85
        DB 006h                                                                              ; 0x1a93
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x1a94 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h, 0feh; 0x1a99
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1aa7
@Op32_1aab$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x1aab | st2@ (57,0x2200) park @0x1aac
        DB 033h, 0c0h                                                                        ; 0x1ab5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1ab7 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 00ah, 077h, 00ch; 0x1abc
        DB 01eh, 068h, 094h, 022h                                                            ; 0x1aca
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x1ace st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00ah, 026h, 08bh, 047h, 008h; 0x1ad3
        DB 08bh, 05eh, 00ah, 0c1h, 0e3h, 004h, 003h, 0c3h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh; 0x1ae1 | st2@ (57,0x2200) park @0x1aee
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h                  ; 0x1aef
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1afa st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0cfh, 019h                                                ; 0x1aff | st2@ (32,0x19ac) park @0x1b00
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1b05 st3@ (55,0x0) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 00ch                              ; 0x1b0a
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1b13 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 093h; 0x1b18
        DB 000h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x1b26
        CALL   FAR PTR @Op51_00be$qnv                                                        ; 0x1b31 st3@ (51,0xbe) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x1b36 | st2@ (32,0x1970) park @0x1b40
        DB 007h, 078h, 019h, 08bh, 046h, 00ah, 0c1h, 0e0h, 004h, 005h, 004h, 000h, 050h      ; 0x1b44
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x1b51 st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h; 0x1b56
        DB 074h, 02ch, 0c7h, 046h, 0e8h, 00eh, 000h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 068h; 0x1b64 | st5@ (9,0x0348) park @0x1b6f; st2@ (9,0x0348) park @0x1b6c
        DB 015h, 002h, 066h, 00fh, 0b7h, 046h, 00ah, 066h, 050h, 06ah, 010h, 0ffh, 076h, 0fch; 0x1b72
        DB 0ffh, 076h, 0fah                                                                  ; 0x1b80
        CALL   FAR PTR @Op1_3cc8$qnv                                                         ; 0x1b83 st3@ (1,0x3cc8) EMITTED
        DB 083h, 0c4h, 010h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 006h, 08bh, 056h, 0fch, 08bh; 0x1b88
        DB 046h, 0fah, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h, 0c4h; 0x1b96
        DB 05eh, 006h, 066h, 026h, 083h, 07fh, 008h, 000h, 075h, 00ch, 01eh, 068h, 085h, 022h; 0x1ba4
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x1bb2 st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 046h, 0dch, 036h, 0a3h; 0x1bb7
        DB 014h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh; 0x1bc5
        DB 0cbh                                                                              ; 0x1bd3

SEG32C  ENDS
        END
