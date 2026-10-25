; O20_0D44.ASM - MAIN16.DLL ord-20 cell [0x0d44,0x0f2b) (487 B of 7893; seg 20 gid 0x1098, fn [0x0d44,0x0ed3) + run [0x0ed3,0x0f2b)).
; Segment md5 2572cb20e4eecb9a41a88fbb48292181. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 23: st2 x2, st3 x17, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG20C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG20C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0d44 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op20_1c45$qnv:FAR
        EXTRN   @Op20_1c5a$qnv:FAR
        EXTRN   @Op51_03e4$qnv:FAR
        EXTRN   @Op51_03fc$qnv:FAR
        EXTRN   @Op51_041f$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op6_025c$qnv:FAR
        EXTRN   @Op6_09cb$qnv:FAR
        EXTRN   @Op6_0dcb$qnv:FAR

SEG20C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG20C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 028h, 001h      ; 0x0d44 | st2@ (57,0x139e) park @0x0d45
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d51 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0d56 | st5@ (20,0x0d1e) park @0x0d5a; st2@ (20,0x0000) park @0x0d57
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0d5c st3@ (55,0x0) EMITTED
        DB 0c6h, 046h, 0d7h, 001h                                                            ; 0x0d61
        CALL   FAR PTR @Op51_03e4$qnv                                                        ; 0x0d65 st3@ (51,0x3e4) EMITTED
        DB 088h, 046h, 0d6h                                                                  ; 0x0d6a
        CALL   FAR PTR @Op51_03fc$qnv                                                        ; 0x0d6d st3@ (51,0x3fc) EMITTED
        DB 066h, 083h, 03eh, 050h, 04fh, 000h, 074h, 008h, 090h, 00eh, 0e8h, 0ach, 001h, 088h; 0x0d72
        DB 046h, 0d7h, 080h, 07eh, 0d7h, 000h, 00fh, 084h, 02ch, 001h, 0c4h, 01eh, 00ch, 04fh; 0x0d80
        DB 026h, 0ffh, 09fh, 094h, 002h, 068h, 019h, 001h                                    ; 0x0d8e
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0d96 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 021h, 0c7h; 0x0d9b
        DB 046h, 0e4h, 00eh, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                        ; 0x0da9
        CALL   FAR PTR @Op6_025c$qnv                                                         ; 0x0db3 st3@ (6,0x25c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e4h, 006h; 0x0db8
        DB 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 016h, 04ah, 04fh, 0a3h; 0x0dc6
        DB 048h, 04fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h; 0x0dd4
        DB 048h, 04fh                                                                        ; 0x0de2
        CALL   FAR PTR @Op6_0dcb$qnv                                                         ; 0x0de4 st3@ (6,0xdcb) EMITTED
        DB 083h, 0c4h, 008h, 068h, 0bdh, 000h                                                ; 0x0de9
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0def st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 021h, 0c7h; 0x0df4
        DB 046h, 0e4h, 01eh, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h; 0x0e02 | st3@ (40,0x02d2) park @0x0e0d
        DB 000h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 026h, 0c7h, 046h, 0e4h; 0x0e10
        DB 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 089h, 016h, 052h, 04fh; 0x0e1e
        DB 0a3h, 050h, 04fh, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh; 0x0e2c | st3@ (40,0x0db2) park @0x0e38
        DB 000h, 000h, 083h, 0c4h, 004h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 0ffh; 0x0e3a
        DB 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 0c4h, 01eh, 04ch, 04fh, 026h, 0c4h, 01fh; 0x0e48
        DB 026h, 0ffh, 05fh, 020h, 083h, 0c4h, 008h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h; 0x0e56
        DB 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 06ah, 002h, 0ffh, 036h, 04eh; 0x0e64 | st3@ (42,0x3502) park @0x0e66
        DB 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah; 0x0e72 | st3@ (50,0x0e6e) park @0x0e78
        DB 001h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh                              ; 0x0e80
        CALL   FAR PTR @Op6_09cb$qnv                                                         ; 0x0e89 st3@ (6,0x9cb) EMITTED
        DB 083h, 0c4h, 006h, 016h, 08dh, 086h, 0d6h, 0feh, 050h, 08bh, 046h, 006h, 005h, 006h; 0x0e8e
        DB 000h, 0ffh, 076h, 008h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 060h, 005h; 0x0e9c
        DB 083h, 0c4h, 008h, 052h, 050h, 00eh, 0e8h, 0cfh, 0f3h, 083h, 0c4h, 004h, 080h, 07eh; 0x0eaa
        DB 0d6h, 000h, 074h, 005h                                                            ; 0x0eb8
        CALL   FAR PTR @Op51_041f$qnv                                                        ; 0x0ebc st3@ (51,0x41f) EMITTED
        DB 08ah, 046h, 0d7h, 08bh, 056h, 0d8h, 036h, 089h, 016h, 014h, 000h, 08dh, 066h, 0feh; 0x0ec1
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0ecf | st3@ (4,0x2908) park @0x0ed3
        DB 000h, 000h, 000h, 000h                                                            ; 0x0edd
        DD     FAR PTR @Op20_1c45$qnv                                                        ; 0x0ee1 st3@ (20,0x1c45) EMITTED
        DB 08fh, 040h, 0eah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x0ee5
        DD     FAR PTR @Op20_1c5a$qnv                                                        ; 0x0eef st3@ (20,0x1c5a) EMITTED
        DB 08fh, 040h, 0e6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0ef3
        DB 0c8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h; 0x0f01 | st5@ (20,0x0ed3) park @0x0f09
        DB 000h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x0f0f | st5@ (20,0x0ee1) park @0x0f19
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 01eh, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0f1d | st5@ (20,0x0eef) park @0x0f29

SEG20C  ENDS
        END
