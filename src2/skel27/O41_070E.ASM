; O41_070E.ASM - MAIN16.DLL ord-41 cell [0x070e,0x0921) (531 B of 5595; seg 41 gid 0x1140, fns [0x070e..0x0921) - replica band 2 core (9 fns)).
; Segment md5 e0f850b1988be2ea0e1375c36cf59af1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 23: st2 x6, st2+add x2, st3 x15; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG41C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG41C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x070e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.

        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0f0e$qnv:FAR
        EXTRN   @Op5_06cc$qnv:FAR
        EXTRN   @Op5_075a$qnv:FAR
        EXTRN   @Op5_09c9$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR

SEG41C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG41C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h      ; 0x070e | st2@ (57,0x2958) park @0x070f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x071b st3@ (1,0x4106) EMITTED
        DB 056h, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 006h, 00fh, 084h, 0abh, 000h, 0c4h; 0x0720
        DB 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h; 0x072e
        DB 00ch, 076h, 041h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h; 0x073c
        DB 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh; 0x074a
        DB 077h, 008h                                                                        ; 0x0758
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x075a st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ch, 0c1h, 0e0h, 002h, 050h; 0x075f
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x076d st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h; 0x0772
        DB 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 089h; 0x0780
        DB 047h, 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 030h, 0c4h, 05eh; 0x078e
        DB 00ah, 026h, 0c4h, 05fh, 008h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h; 0x079c
        DB 08bh, 047h, 002h, 026h, 08bh, 017h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 08bh; 0x07aa
        DB 076h, 0fah, 0c1h, 0e6h, 002h, 003h, 0deh, 026h, 089h, 047h, 002h, 026h, 089h, 017h; 0x07b8
        DB 066h, 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh; 0x07c6
        DB 046h, 0fah, 077h, 0c2h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h, 0feh; 0x07d4
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x07e2 | st2@ (57,0x2958) park @0x07e7
        DB 033h, 0c0h                                                                        ; 0x07f0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x07f2 st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                        ; 0x07f7
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x0801 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0806 | st2@ (57,0x2958) park @0x080e
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x0814
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x081a st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h; 0x081f
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x082d
        CALL   FAR PTR @Op24_0f0e$qnv                                                        ; 0x0831 st3@ (24,0xf0e) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x0836 | st2@ (57,0x2958) park @0x0841
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x0844
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x084c st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x0851
        DB 076h, 006h                                                                        ; 0x085f
        CALL   FAR PTR @Op5_09c9$qnv                                                         ; 0x0861 st3@ (5,0x9c9) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0866 | st2@ (57,0x2958) park @0x086e
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0874
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0879 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x087e
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0887 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh; 0x088c
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x089a
        CALL   FAR PTR @Op5_06cc$qnv                                                         ; 0x089f st3@ (5,0x6cc) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x08a4 | st2@ (40,0x26a3) park @0x08ae
        DB 007h, 0abh, 026h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x08b2
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x08c0 | st2@ (57,0x2958) park @0x08c6
        DB 0d8h, 033h, 0c0h                                                                  ; 0x08ce
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x08d1 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x08d6
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x08df st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 020h, 066h; 0x08e4
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x08f2
        CALL   FAR PTR @Op5_075a$qnv                                                         ; 0x08fb st3@ (5,0x75a) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0900 | st2@ (40,0x26a3) park @0x090a
        DB 007h, 0abh, 026h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x090e
        DB 006h, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x091c

SEG41C  ENDS
        END
