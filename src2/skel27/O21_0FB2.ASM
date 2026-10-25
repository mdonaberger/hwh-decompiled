; O21_0FB2.ASM - MAIN16.DLL ord-21 cell [0x0fb2,0x1204) (594 B of 7044; seg 21 gid 0x10a0, fn [0x0fb2,0x106a) + run [0x106a,0x10c6) + fn [0x10c6,0x11a9) + run [0x11a9,0x1204)).
; Segment md5 7d2b556a3c592d1a538cb05751481ec6. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 30: st2 x4, st3 x18, st5 x8; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG21C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG21C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0fb2 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=2, data=0, record-demand asserted):
;   @Op21_0fb2$qnv@0x0fb2, @Op21_10c6$qnv@0x10c6


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op9_0b32$qnv:FAR

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG21C

        PUBLIC  @Op21_0fb2$qnv, @Op21_10c6$qnv

@Op21_0fb2$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h      ; 0x0fb2 | st2@ (57,0x1ace) park @0x0fb3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0fbf st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0fc4 | st5@ (21,0x0f9c) park @0x0fc8; st2@ (21,0x0c40) park @0x0fc5
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0fca st3@ (55,0x0) EMITTED
        DB 066h, 083h, 07eh, 00ah, 000h, 075h, 055h, 06ah, 049h                              ; 0x0fcf
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0fd8 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 033h, 0c7h; 0x0fdd
        DB 046h, 0e8h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 048h, 050h, 0c4h, 05eh; 0x0feb
        DB 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 076h, 0fch, 0ffh, 076h; 0x0ff9
        DB 0fah, 00eh, 0e8h, 0f8h, 0feh, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h; 0x1007
        DB 00eh, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah; 0x1015
        DB 089h, 056h, 0dah, 089h, 046h, 0d8h, 0ebh, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h; 0x1023
        DB 046h, 0d8h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x1031
        CALL   FAR PTR @Op9_0b32$qnv                                                         ; 0x103f st3@ (9,0xb32) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 048h, 0c4h, 05eh, 0d8h, 026h; 0x1044
        DB 088h, 047h, 048h, 08bh, 056h, 0dah, 08bh, 046h, 0d8h, 08bh, 05eh, 0dch, 036h, 089h; 0x1052
        DB 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h; 0x1060 | st3@ (4,0x2908) park @0x106a
        DB 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0deh, 0ffh; 0x106e | st3@ (4,0x2908) park @0x1074
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0ceh, 0ffh, 000h, 000h, 000h, 000h; 0x107c | st3@ (4,0x2908) park @0x107e
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h; 0x108a | st3@ (4,0x294a) park @0x108c
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h; 0x1098 | st3@ (4,0x294a) park @0x109a
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0b0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h; 0x10a6
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 00ch, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h; 0x10b4 | st5@ (21,0x106a) park @0x10b4
        DB 00ch, 000h, 0ffh, 0ffh                                                            ; 0x10c2
@Op21_10c6$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 04eh, 000h      ; 0x10c6 | st2@ (57,0x1ace) park @0x10c7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x10d3 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x10d8 | st5@ (21,0x10a8) park @0x10dc; st2@ (21,0x0c40) park @0x10d9
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x10de st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0bch, 006h, 000h, 08bh, 046h, 00ah, 005h, 02ch, 000h, 0ffh, 076h, 00ch; 0x10e3
        DB 050h, 016h, 01eh, 0c4h, 05eh, 00ah, 026h, 080h, 07fh, 048h, 000h, 074h, 005h, 0b8h; 0x10f1
        DB 0ceh, 01ah, 0ebh, 003h, 0b8h, 0dah, 01ah, 050h, 016h, 0c4h, 05eh, 00ah, 026h, 08bh; 0x10ff
        DB 047h, 044h, 005h, 019h, 000h, 026h, 0ffh, 077h, 046h, 050h, 08bh, 046h, 00ah, 005h; 0x110d
        DB 01ch, 000h, 0ffh, 076h, 00ch, 050h, 016h, 08dh, 046h, 0eeh, 050h, 00eh, 0e8h, 05eh; 0x111b
        DB 0fbh, 083h, 0c4h, 00ch, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h, 0deh, 050h, 00eh; 0x1129
        DB 0e8h, 0dfh, 0fch, 083h, 0c4h, 00ch, 08dh, 046h, 0deh, 050h, 016h, 08dh, 046h, 0ceh; 0x1137
        DB 050h, 00eh, 0e8h, 03eh, 0fbh, 083h, 0c4h, 00ch, 06ah, 002h, 016h, 08dh, 046h, 0deh; 0x1145
        DB 050h                                                                              ; 0x1153
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1154 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x1159
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1163 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0bch, 00eh, 000h, 016h, 08dh, 046h, 0ceh, 050h, 0ffh; 0x1168
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x1176
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x117b st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0bch, 016h, 000h; 0x1180
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0ceh, 050h                              ; 0x118e
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1197 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0bch, 00eh, 000h, 083h, 046h, 0cah, 004h, 083h, 056h; 0x119c
        DB 0cch, 000h, 08bh, 046h, 0b0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x11aa
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x11b8 | st3@ (4,0x2908) park @0x11bc
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h; 0x11c6 | st3@ (4,0x294a) park @0x11ca
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h; 0x11d4 | st3@ (4,0x294a) park @0x11d8
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h; 0x11e2
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h; 0x11f0 | st5@ (21,0x11ca) park @0x11fa; st5@ (21,0x11bc) park @0x11f2
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh                                                ; 0x11fe | st5@ (21,0x11d8) park @0x1202

SEG21C  ENDS
        END
