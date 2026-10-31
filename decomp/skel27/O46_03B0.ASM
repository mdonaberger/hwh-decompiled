; O46_03B0.ASM - MAIN16.DLL ord-46 cell [0x03b0,0x05d4) (548 B of 3371; seg 46 gid 0x1168, runs [0x03b0,0x03d4)/[0x0480,0x04dc) + fns 5-6).
; Segment md5 813aa914f98f79b2db281aedc46130de. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st2 x4, st3 x16, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG46C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG46C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x03b0 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op46_03d4$qnv@0x03d4, @Op46_04dc$qnv@0x04dc


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG46C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG46C

        PUBLIC  @Op46_03d4$qnv, @Op46_04dc$qnv

        DB 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x03b0 | st3@ (8,0x1ad9) park @0x03b0
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x03be
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh                                   ; 0x03cc
@Op46_03d4$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x03d4 | st2@ (57,0x2c66) park @0x03d5; st5@ (46,0x03b0) park @0x03d2
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h                                          ; 0x03da | st2@ (46,0x0000) park @0x03e7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03e1 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x03e6 | st2@ (46,0x0000) park @0x03e7; st5@ (46,0x03be) park @0x03ea
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x03ec st3@ (55,0x0) EMITTED
        DB 066h, 083h, 07eh, 00ah, 000h, 075h, 049h, 06ah, 056h                              ; 0x03f1
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x03fa st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 027h, 0c7h; 0x03ff
        DB 046h, 0e8h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 044h, 0ffh, 076h, 0fch; 0x040d
        DB 0ffh, 076h, 0fah, 00eh, 0e8h, 03ah, 0feh, 083h, 0c4h, 006h, 066h, 036h, 083h, 02eh; 0x041b
        DB 010h, 000h, 011h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh; 0x0429
        DB 046h, 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 0ebh, 008h, 066h, 08bh, 046h, 00ah; 0x0437
        DB 066h, 089h, 046h, 0d8h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh; 0x0445
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h; 0x0453 | st3@ (21,0x1962) park @0x0456
        DB 08bh, 047h, 044h, 0c4h, 05eh, 0d8h, 026h, 089h, 047h, 044h, 08bh, 056h, 0dah, 08bh; 0x0461
        DB 046h, 0d8h, 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh; 0x046f
        DB 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh; 0x047d | st3@ (4,0x2908) park @0x0480; st3@ (4,0x2908) park @0x048a
        DB 0ffh, 000h, 000h, 004h, 000h, 0deh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h; 0x048b | st3@ (4,0x2908) park @0x0494
        DB 000h, 0ceh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h; 0x0499 | st3@ (4,0x294a) park @0x04a2
        DB 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h; 0x04a7 | st3@ (4,0x294a) park @0x04b0
        DB 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0b0h; 0x04b5
        DB 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 00ch; 0x04c3 | st5@ (46,0x0480) park @0x04ca
        DB 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 00ch, 000h, 0ffh, 0ffh                 ; 0x04d1 | st5@ (46,0x04a2) park @0x04d2; st2@ (57,0x2c66) park @0x04dd; st5@ (46,0x04b0) park @0x04da
@Op46_04dc$qnv:
        DB 0b8h, 0ffh, 0ffh                                                                 ; 0x04dc
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 052h, 000h                        ; 0x04df
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04e9 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x04ee | st2@ (46,0x0000) park @0x04ef; st5@ (46,0x04be) park @0x04f2
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x04f4 st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 081h, 07fh, 044h, 0e8h, 003h, 07ch, 012h, 0c4h, 05eh, 00ah; 0x04f9
        DB 026h, 081h, 07fh, 044h, 04bh, 004h, 07fh, 007h, 08ch, 0dah, 0b8h, 066h, 02ch, 0ebh; 0x0507
        DB 005h, 08ch, 0dah, 0b8h, 06bh, 02ch, 089h, 056h, 0aeh, 089h, 046h, 0ach, 0c7h, 046h; 0x0515
        DB 0bch, 006h, 000h, 08bh, 046h, 00ah, 005h, 02ch, 000h, 0ffh, 076h, 00ch, 050h, 016h; 0x0523
        DB 08bh, 046h, 00ah, 005h, 046h, 000h, 0ffh, 076h, 00ch, 050h, 016h, 0ffh, 076h, 0aeh; 0x0531
        DB 0ffh, 076h, 0ach, 08bh, 046h, 00ah, 005h, 01ch, 000h, 0ffh, 076h, 00ch, 050h, 016h; 0x053f
        DB 08dh, 046h, 0eeh, 050h, 00eh, 0e8h, 084h, 0fch, 083h, 0c4h, 00ch, 08dh, 046h, 0eeh; 0x054d
        DB 050h, 016h, 08dh, 046h, 0deh, 050h, 00eh, 0e8h, 0e3h, 0fah, 083h, 0c4h, 00ch, 08dh; 0x055b
        DB 046h, 0deh, 050h, 016h, 08dh, 046h, 0ceh, 050h, 00eh, 0e8h, 0d3h, 0fah, 083h, 0c4h; 0x0569
        DB 00ch, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h                                    ; 0x0577
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x057f st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0584
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x058e st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0bch, 00eh, 000h, 016h, 08dh, 046h, 0ceh, 050h, 0ffh; 0x0593
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x05a1
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x05a6 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0bch, 016h, 000h; 0x05ab
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0ceh, 050h                              ; 0x05b9
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x05c2 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0bch, 00eh, 000h, 083h, 046h, 0cah, 004h, 083h      ; 0x05c7

SEG46C  ENDS
        END
