; O38_0466.ASM - MAIN16.DLL ord-38 cell [0x0466,0x068f) (553 B of 6947; seg 38 gid 0x1128, fn [0x0466,0x0493) + fn [0x0493,0x04bc) + fn [0x04bc,0x04f1) + fn [0x053a,0x05d0) + fn [0x060c,0x068f) + run [0x04f1,0x053a) + run [0x05d0,0x060c)).
; Segment md5 ff3d367806f36c7f49224855847bdc6c. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 36: st2 x7, st3 x22, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG38C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0466 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR
        EXTRN   @Op5_0cd2$qnv:FAR
        EXTRN   @Op5_0d30$qnv:FAR

SEG38C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG38C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0466 | st2@ (57,0x26f0) park @0x0467
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0472 st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x0477
        DB 076h, 006h                                                                        ; 0x0485
        CALL   FAR PTR @Op5_0cd2$qnv                                                         ; 0x0487 st3@ (5,0xcd2) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x048c | st2@ (57,0x26f0) park @0x0494
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x049a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x049f st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x04a4
        CALL   FAR PTR @Op5_0d30$qnv                                                         ; 0x04b0 st3@ (5,0xd30) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x04b5 | st2@ (57,0x26f0) park @0x04bd
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x04c3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04c9 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x04ce
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x04dc
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x04e2 st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 000h, 0ffh, 0ffh, 000h; 0x04e7 | st3@ (4,0x2908) park @0x04f2
        DB 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h; 0x04f5 | st3@ (4,0x294a) park @0x0500
        DB 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h; 0x0503 | st3@ (4,0x294a) park @0x050e
        DB 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0511
        DB 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h; 0x051f | st5@ (38,0x04f2) park @0x0528
        DB 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h; 0x052d | st5@ (38,0x0500) park @0x0530; st5@ (38,0x050e) park @0x0538
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h            ; 0x053b | st2@ (57,0x28ee) park @0x053b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0547 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x054c | st5@ (38,0x051c) park @0x0550; st2@ (38,0x04f2) park @0x054d
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0552 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0557
        DB 0eeh, 050h                                                                        ; 0x0565
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0567 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x056c
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x057a
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x057f st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0584
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x058f st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0594
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x05a2
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x05ab st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x05b0
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x05be
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x05cc | st3@ (4,0x2908) park @0x05d0
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x05da | st3@ (4,0x294a) park @0x05da
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x05e8 | st3@ (4,0x294a) park @0x05e8
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x05f6 | st5@ (38,0x05d0) park @0x0602
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0604 | st2@ (57,0x28ee) park @0x060d; st5@ (38,0x05e8) park @0x060a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0612 | st2@ (38,0x04f2) park @0x061f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0619 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x061e | st5@ (38,0x05f6) park @0x0622; st2@ (38,0x04f2) park @0x061f
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0624 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0629
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0637
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x063f st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0644
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0652
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0660
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x066a st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x066f
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x067d
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x068b

SEG38C  ENDS
        END
