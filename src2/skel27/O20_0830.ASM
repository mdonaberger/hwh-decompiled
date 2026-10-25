; O20_0830.ASM - MAIN16.DLL ord-20 cell [0x0830,0x0a2b) (507 B of 7893; seg 20 gid 0x1098, fn [0x0830,0x0997) + run [0x0997,0x0a2b)).
; Segment md5 2572cb20e4eecb9a41a88fbb48292181. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x2, st3 x17, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG20C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG20C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0830 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op20_1c45$qnv:FAR
        EXTRN   @Op20_1c5a$qnv:FAR
        EXTRN   @Op45_02ca$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op6_025c$qnv:FAR
        EXTRN   @Op6_0cbc$qnv:FAR
        EXTRN   @Op6_15fe$qnv:FAR

SEG20C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG20C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 028h, 000h      ; 0x0830 | st2@ (57,0x139e) park @0x0831
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x083d st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0842 | st5@ (20,0x080a) park @0x0846; st2@ (20,0x0000) park @0x0843
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0848 st3@ (55,0x0) EMITTED
        DB 0c6h, 046h, 0d7h, 001h, 066h, 083h, 03eh, 050h, 04fh, 000h, 074h, 008h, 090h, 00eh; 0x084d
        DB 0e8h, 0cdh, 006h, 088h, 046h, 0d7h, 080h, 07eh, 0d7h, 000h, 00fh, 084h, 01ch, 001h; 0x085b
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h, 002h, 068h, 019h, 001h            ; 0x0869
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0875 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 021h, 0c7h; 0x087a
        DB 046h, 0e4h, 00eh, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                        ; 0x0888
        CALL   FAR PTR @Op6_025c$qnv                                                         ; 0x0892 st3@ (6,0x25c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e4h, 006h; 0x0897
        DB 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 016h, 04ah, 04fh, 0a3h; 0x08a5
        DB 048h, 04fh, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh                        ; 0x08b3
        CALL   FAR PTR @Op6_0cbc$qnv                                                         ; 0x08bd st3@ (6,0xcbc) EMITTED
        DB 083h, 0c4h, 004h, 068h, 0bdh, 000h                                                ; 0x08c2
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x08c8 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 021h, 0c7h; 0x08cd
        DB 046h, 0e4h, 01eh, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h; 0x08db | st3@ (40,0x02d2) park @0x08e6
        DB 000h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 026h, 0c7h, 046h, 0e4h; 0x08e9
        DB 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 089h, 016h, 052h, 04fh; 0x08f7
        DB 0a3h, 050h, 04fh, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh; 0x0905 | st3@ (40,0x1213) park @0x0911
        DB 000h, 000h, 083h, 0c4h, 004h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 0ffh; 0x0913
        DB 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 0c4h, 01eh, 04ch, 04fh, 026h, 0c4h, 01fh; 0x0921
        DB 026h, 0ffh, 05fh, 020h, 083h, 0c4h, 008h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h; 0x092f
        DB 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 06ah, 001h, 0ffh, 036h, 04eh; 0x093d | st3@ (42,0x3502) park @0x093f
        DB 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah; 0x094b | st3@ (50,0x0e6e) park @0x0951
        DB 001h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh                              ; 0x0959
        CALL   FAR PTR @Op45_02ca$qnv                                                        ; 0x0962 st3@ (45,0x2ca) EMITTED
        DB 083h, 0c4h, 006h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh                  ; 0x0967
        CALL   FAR PTR @Op6_15fe$qnv                                                         ; 0x0972 st3@ (6,0x15fe) EMITTED
        DB 083h, 0c4h, 004h, 01eh, 068h, 054h, 015h, 00eh, 0e8h, 000h, 0f9h, 083h, 0c4h, 004h; 0x0977
        DB 08ah, 046h, 0d7h, 08bh, 056h, 0d8h, 036h, 089h, 016h, 014h, 000h, 08dh, 066h, 0feh; 0x0985
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0993 | st3@ (4,0x2908) park @0x0997
        DB 000h, 000h, 000h, 000h                                                            ; 0x09a1
        DD     FAR PTR @Op20_1c45$qnv                                                        ; 0x09a5 st3@ (20,0x1c45) EMITTED
        DB 08fh, 040h, 0eah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x09a9
        DD     FAR PTR @Op20_1c5a$qnv                                                        ; 0x09b3 st3@ (20,0x1c5a) EMITTED
        DB 08fh, 040h, 0e6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x09b7
        DD     FAR PTR @Op20_1c45$qnv                                                        ; 0x09c1 st3@ (20,0x1c45) EMITTED
        DB 087h, 020h, 0e2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x09c5
        DD     FAR PTR @Op20_1c5a$qnv                                                        ; 0x09cf st3@ (20,0x1c5a) EMITTED
        DB 087h, 020h, 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x09d3
        DB 0c0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h; 0x09e1 | st5@ (20,0x0997) park @0x09e9
        DB 000h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x09ef | st5@ (20,0x09a5) park @0x09f9
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 01eh, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x09fd | st5@ (20,0x09b3) park @0x0a09
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 02eh, 000h, 005h, 000h, 000h, 000h; 0x0a0b
        DB 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 03eh, 000h, 005h, 000h; 0x0a19 | st5@ (20,0x09c1) park @0x0a19
        DB 000h, 000h, 0ffh, 0ffh                                                            ; 0x0a27 | st5@ (20,0x09cf) park @0x0a29

SEG20C  ENDS
        END
