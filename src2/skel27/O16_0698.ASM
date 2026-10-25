; O16_0698.ASM - MAIN16.DLL ord-16 cell [0x0698,0x081b) (387 B of 3503; seg 16 gid 0x1078, fns 12-13).
; Segment md5 415b63988e4571d15bf77133385af2f9. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 6: st2 x2, st3 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG16C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG16C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0698 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.

        .286

        EXTRN   @Op1_4106$qnv:FAR

SEG16C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG16C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h      ; 0x0698 | st2@ (57,0x087e) park @0x0699
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x06a5 st3@ (1,0x4106) EMITTED
        DB 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 03fh, 089h, 046h, 0fch, 089h, 056h; 0x06aa
        DB 0fah, 06ah, 001h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x06b8
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0fah; 0x06c6
        DB 026h, 0c6h, 047h, 00eh, 000h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 04eh; 0x06d4
        DB 089h, 046h, 0f8h, 089h, 056h, 0f6h, 06ah, 001h, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h; 0x06e2
        DB 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h; 0x06f0
        DB 0c4h, 006h, 0c4h, 05eh, 0f6h, 026h, 0c6h, 047h, 00eh, 000h, 08bh, 046h, 008h, 08bh; 0x06fe
        DB 056h, 006h, 083h, 0c2h, 05dh, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 06ah, 001h, 0c4h; 0x070c
        DB 05eh, 0f2h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh; 0x071a
        DB 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0f2h, 026h, 0c6h, 047h, 00eh; 0x0728
        DB 000h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh; 0x0736 | st3@ (21,0x049a) park @0x0742
        DB 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 03eh, 001h, 08dh; 0x0744
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x0752 | st2@ (57,0x087e) park @0x0759
        DB 08eh, 0d8h, 0b8h, 00ch, 000h                                                      ; 0x0760
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0765 st3@ (1,0x4106) EMITTED
        DB 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 03fh, 089h, 046h, 0fch, 089h, 056h; 0x076a
        DB 0fah, 068h, 0bbh, 003h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h; 0x0778
        DB 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh; 0x0786
        DB 0fah, 026h, 0c6h, 047h, 00eh, 000h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h; 0x0794
        DB 04eh, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 068h, 0bch, 003h, 0c4h, 05eh, 0f6h, 026h; 0x07a2
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh; 0x07b0
        DB 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0f6h, 026h, 0c6h, 047h, 00eh, 000h, 08bh, 046h; 0x07be
        DB 008h, 08bh, 056h, 006h, 083h, 0c2h, 05dh, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 068h; 0x07cc
        DB 0bdh, 003h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h; 0x07da
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0f2h, 026h; 0x07e8
        DB 0c6h, 047h, 00eh, 000h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h; 0x07f6
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h; 0x0804 | st3@ (21,0x04f4) park @0x0805
        DB 03eh, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                              ; 0x0812

SEG16C  ENDS
        END
