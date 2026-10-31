; O41_0522.ASM - MAIN16.DLL ord-41 cell [0x0522,0x070e) (492 B of 5595; seg 41 gid 0x1140, fns [0x0522,0x0557)/[0x0558,0x056d) + run [0x056d,0x0591) + fns [0x0591,0x0635)/[0x0635,0x065e)/[0x065e,0x070e) - replica band 2 head).
; Segment md5 e0f850b1988be2ea0e1375c36cf59af1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 22: st2 x7, st2+add x1, st3 x14; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG41C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG41C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0522 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op41_0591$qnv@0x0591


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op5_07e8$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR
        EXTRN   @Op6_175f$qnv:FAR

SEG41C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG41C

        PUBLIC  @Op41_0591$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h      ; 0x0522 | st2@ (57,0x2958) park @0x0523
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x052f st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x0534
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x0542
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x0548 st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 000h, 0b8h, 0ffh, 0ffh; 0x054d | st2@ (57,0x2958) park @0x0559
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                              ; 0x055b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0564 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x0569
        DD     FAR PTR @Op6_175f$qnv                                                        ; 0x056d st3@ (6,0x175f) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0571
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x057f
        DB 000h, 000h, 06dh, 005h                                                           ; 0x058d
@Op41_0591$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x0591 | st2@ (57,0x2958) park @0x0592
        DB 033h, 0c0h                                                                       ; 0x059b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x059d st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x05a2
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x05b0 | st2@ (40,0x26a3) park @0x05ba
        DB 007h, 0abh, 026h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x05be
        CALL   FAR PTR @Op5_07e8$qnv                                                         ; 0x05c9 st3@ (5,0x7e8) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x05ce
        DB 006h                                                                              ; 0x05dc
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x05dd st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x05e2 | st2@ (57,0x2958) park @0x05eb
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                          ; 0x05f0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x05f7 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x05fc
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x060a
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x0610 st3@ (5,0xb5b) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h; 0x0615
        DB 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh; 0x0623
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0631 | st2@ (57,0x2958) park @0x0636
        DB 033h, 0c0h                                                                        ; 0x063f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0641 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0646
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x0652 st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0657 | st2@ (57,0x2958) park @0x065f
        DB 01eh, 08eh, 0d8h, 0b8h, 026h, 000h                                                ; 0x0665 | st2@ (41,0x0558) park @0x0671
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x066b st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 07bh, 005h                                                ; 0x0670 | st2@ (41,0x0558) park @0x0671
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0676 st3@ (55,0x0) EMITTED
        DB 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h, 0ebh, 061h, 0c4h, 05eh, 006h, 026h; 0x067b
        DB 0c4h, 05fh, 008h, 08bh, 046h, 0d8h, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 08bh, 047h; 0x0689
        DB 002h, 026h, 08bh, 017h, 089h, 046h, 0fch, 089h, 056h, 0fah, 066h, 083h, 07eh, 0fah; 0x0697
        DB 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                  ; 0x06a5
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x06b0 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x06b5
        DB 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh; 0x06c3
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h; 0x06d1
        DB 000h, 0ebh, 000h, 066h, 0ffh, 046h, 0d8h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h; 0x06df
        DB 004h, 066h, 03bh, 046h, 0d8h, 077h, 091h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h; 0x06ed
        DB 004h, 000h, 000h, 000h, 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h; 0x06fb
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x0709

SEG41C  ENDS
        END
