; O13_023E.ASM - MAIN16.DLL ord-13 cell [0x023e,0x046c) (558 B of 7355; seg 13 gid 0x1060, the 2-fn chain [0x023e..0x0343) (023e/0315) + run [0x0343,0x034b) + the 3-fn chain [0x034b..0x046c) (034b/0381/040f)).
; Segment md5 60b82c4f479b3c06838d8dfae787a4b1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 17: st2 x6, st3 x10, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG13C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG13C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x023e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=3, data=0, record-demand asserted):
;   @Op13_0315$qnv@0x0315, @Op13_034b$qnv@0x034b, @Op13_040f$qnv@0x040f


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG13C

        PUBLIC  @Op13_0315$qnv, @Op13_034b$qnv, @Op13_040f$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h      ; 0x023e | st2@ (57,0x0794) park @0x023f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x024b st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0250 | st5@ (13,0x0228) park @0x0254; st2@ (13,0x0000) park @0x0251
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0256 st3@ (55,0x0) EMITTED
        DB 06ah, 00fh                                                                        ; 0x025b
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x025d st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 02dh, 0c7h; 0x0262
        DB 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 00eh, 0ffh, 076h, 010h, 0ffh, 076h, 00ch, 0ffh; 0x0270
        DB 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x027e | st3@ (12,0x1c58) park @0x0287
        DB 0c4h, 00ch, 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e8h, 006h, 000h; 0x028c
        DB 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 089h, 057h; 0x029a
        DB 00ch, 026h, 089h, 047h, 00ah, 0c4h, 05eh, 006h, 08bh, 046h, 014h, 026h, 089h, 047h; 0x02a8
        DB 00eh, 0c4h, 05eh, 006h, 08bh, 046h, 012h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 006h; 0x02b6
        DB 08bh, 046h, 016h, 026h, 089h, 047h, 012h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 014h; 0x02c4
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 008h, 000h, 0c4h, 05eh, 006h, 066h, 026h; 0x02d2
        DB 08bh, 047h, 00ah, 066h, 089h, 046h, 0d8h, 06ah, 001h, 0c4h, 05eh, 0d8h, 026h, 0ffh; 0x02e0
        DB 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h; 0x02ee
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 0d8h, 026h, 0c6h, 047h, 00eh, 000h, 08bh, 046h, 0dch; 0x02fc
        DB 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                 ; 0x030a
@Op13_0315$qnv:
        DB 0b8h, 0ffh, 0ffh                                                                 ; 0x0315 | st2@ (57,0x0794) park @0x0316
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                              ; 0x0318
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0321 st3@ (1,0x4106) EMITTED
        DB 080h, 07eh, 00ah, 000h, 074h, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh; 0x0326
        DB 0e8h, 04ah, 000h, 0ebh, 00bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h; 0x0334
        DB 0cbh, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                             ; 0x0342
@Op13_034b$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                                                     ; 0x034b | st2@ (57,0x0794) park @0x034c
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                          ; 0x0350
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0357 st3@ (1,0x4106) EMITTED
        DB 080h, 07eh, 00ah, 000h, 074h, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh; 0x035c
        DB 0e8h, 0ffh, 000h, 0ebh, 00bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h; 0x036a
        DB 077h, 001h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h; 0x0378 | st2@ (57,0x0794) park @0x0382
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h                                    ; 0x0386
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x038e st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 008h, 000h, 075h, 06bh, 0ffh, 076h, 008h, 0ffh; 0x0393
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h; 0x03a1 | st3@ (12,0x1ac4) park @0x03a4
        DB 080h, 07fh, 009h, 000h, 074h, 01ch, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 014h, 000h; 0x03af
        DB 074h, 009h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00eh, 0ebh, 007h, 0c4h, 05eh, 006h; 0x03bd
        DB 026h, 08bh, 047h, 010h, 0ebh, 007h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 012h, 089h; 0x03cb
        DB 046h, 0fch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ah, 066h, 089h, 046h, 0f8h; 0x03d9
        DB 0ffh, 076h, 0fch, 0c4h, 05eh, 0f8h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x03e7
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0f8h; 0x03f5
        DB 026h, 0c6h, 047h, 00eh, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh           ; 0x0403
@Op13_040f$qnv:
        DB 0b8h, 0ffh                                                                       ; 0x040f | st2@ (57,0x0794) park @0x0410
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                  ; 0x0411
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x041c st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 008h, 000h, 074h, 03ah, 0ffh, 076h, 008h, 0ffh; 0x0421
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h; 0x042f | st3@ (12,0x1b29) park @0x0432
        DB 026h, 08bh, 047h, 00ah, 066h, 089h, 046h, 0fah, 06ah, 001h, 0c4h, 05eh, 0fah, 026h; 0x043d
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh; 0x044b
        DB 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0fah, 026h, 0c6h, 047h, 00eh, 000h, 08dh, 066h; 0x0459
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x0467

SEG13C  ENDS
        END
