; O32_044D.ASM - MAIN16.DLL ord-32 cell [0x044d,0x064a) (509 B of 7124; seg 32 gid 0x10f8, the 509-B fn [0x044d,0x064a)).
; Segment md5 82698bdc39420a84cf068d6ae0824ade. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x2, st3 x15, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG32C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG32C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x044d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op32_044d$qnv@0x044d


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op5_095b$qnv:FAR
        EXTRN   @Op25_163a$qnv:FAR
        EXTRN   @Op34_14fa$qnv:FAR
        EXTRN   @Op34_15e2$qnv:FAR
        EXTRN   @Op34_1d6a$qnv:FAR

SEG32C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG32C

        PUBLIC  @Op32_044d$qnv

@Op32_044d$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 062h, 000h     ; 0x044d | st2@ (57,0x2200) park @0x044e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x045a st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x045f | st5@ (32,0x043f) park @0x0463; st2@ (32,0x0000) park @0x0460
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0465 st3@ (55,0x0) EMITTED
        DB 066h, 0c7h, 046h, 0b8h, 000h, 000h, 000h, 000h, 066h, 0ffh, 076h, 0b8h, 06ah, 03ch; 0x046a
        DB 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h, 050h                       ; 0x0478
        CALL   FAR PTR @Op34_15e2$qnv                                                       ; 0x0482 st3@ (34,0x15e2) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 056h, 0b6h, 089h, 046h, 0b4h, 0e9h, 099h, 001h, 066h, 08bh; 0x0487
        DB 046h, 0b4h, 066h, 040h, 066h, 050h, 06ah, 03ch, 08bh, 046h, 006h, 005h, 004h, 000h; 0x0495
        DB 0ffh, 076h, 008h, 050h                                                           ; 0x04a3
        CALL   FAR PTR @Op34_15e2$qnv                                                       ; 0x04a7 st3@ (34,0x15e2) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 056h, 0b2h, 089h, 046h, 0b0h, 066h, 08bh, 046h, 0b4h, 066h; 0x04ac
        DB 040h, 066h, 050h, 06ah, 03eh, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h; 0x04ba
        DB 050h                                                                             ; 0x04c8
        CALL   FAR PTR @Op34_15e2$qnv                                                       ; 0x04c9 st3@ (34,0x15e2) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 056h, 0aeh, 089h, 046h, 0ach, 066h, 08bh, 046h, 0ach, 066h; 0x04ce
        DB 040h, 066h, 050h, 06ah, 03eh, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h; 0x04dc
        DB 050h                                                                             ; 0x04ea
        CALL   FAR PTR @Op34_15e2$qnv                                                       ; 0x04eb st3@ (34,0x15e2) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 056h, 0aah, 089h, 046h, 0a8h, 066h, 08bh, 046h, 0b4h, 066h; 0x04f0
        DB 040h, 066h, 03bh, 046h, 0b0h, 00fh, 085h, 01dh, 001h, 066h, 08bh, 046h, 0ach, 066h; 0x04fe
        DB 040h, 066h, 03bh, 046h, 0a8h, 00fh, 085h, 0ebh, 000h, 0c7h, 046h, 0c8h, 006h, 000h; 0x050c
        DB 016h, 066h, 0ffh, 076h, 0ach, 066h, 08bh, 046h, 0b0h, 066h, 040h, 066h, 050h, 08bh; 0x051a
        DB 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 046h, 0eah, 050h; 0x0528
        CALL   FAR PTR @Op34_1d6a$qnv                                                       ; 0x0536 st3@ (34,0x1d6a) EMITTED
        DB 083h, 0c4h, 010h, 08dh, 046h, 0eah, 050h, 016h, 08dh, 046h, 0dah, 050h           ; 0x053b
        CALL   FAR PTR @Op34_14fa$qnv                                                       ; 0x0547 st3@ (34,0x14fa) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0dah, 050h                                   ; 0x054c
        CALL   FAR PTR @Op25_163a$qnv                                                       ; 0x0554 st3@ (25,0x163a) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0a6h, 089h, 046h, 0a4h, 0c4h, 05eh, 0a4h, 066h, 026h; 0x0559
        DB 00fh, 0bfh, 047h, 014h, 066h, 050h, 08bh, 046h, 006h, 005h, 017h, 000h, 0ffh, 076h; 0x0567
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0a2h, 089h; 0x0575 | st3@ (32,0x1aab) park @0x0578
        DB 046h, 0a0h, 066h, 08bh, 046h, 0a4h, 066h, 089h, 046h, 09ch, 0ffh, 076h, 09eh, 0ffh; 0x0583
        DB 076h, 09ch, 0ffh, 076h, 0a2h, 0ffh, 076h, 0a0h                                   ; 0x0591
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x0599 st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 0a8h, 066h, 040h, 066h, 089h, 046h, 0b8h, 066h; 0x059e
        DB 0ffh, 076h, 0b8h, 06ah, 03ch, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h; 0x05ac
        DB 050h                                                                             ; 0x05ba
        CALL   FAR PTR @Op34_15e2$qnv                                                       ; 0x05bb st3@ (34,0x15e2) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 056h, 0b6h, 089h, 046h, 0b4h, 066h, 083h, 07eh, 0b4h, 0ffh; 0x05c0
        DB 075h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 066h, 040h, 066h, 089h; 0x05ce
        DB 046h, 0b8h, 06ah, 002h, 016h, 08dh, 046h, 0dah, 050h                             ; 0x05dc
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x05e5 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0eah, 050h, 09ah, 0ffh, 0ffh, 000h; 0x05ea | st3@ (33,0x136b) park @0x05f5
        DB 000h, 083h, 0c4h, 006h, 0ebh, 024h, 0ebh, 022h, 066h, 08bh, 046h, 0ach, 066h, 040h; 0x05f8
        DB 066h, 050h, 06ah, 03ch, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h, 050h; 0x0606
        CALL   FAR PTR @Op34_15e2$qnv                                                       ; 0x0614 st3@ (34,0x15e2) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 056h, 0b6h, 089h, 046h, 0b4h, 0ebh, 008h, 066h, 08bh, 046h; 0x0619
        DB 0b0h, 066h, 089h, 046h, 0b4h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 066h; 0x0627
        DB 03bh, 046h, 0b8h, 00fh, 087h, 057h, 0feh, 08bh, 046h, 0bch, 036h, 0a3h, 014h, 000h; 0x0635
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                         ; 0x0643

SEG32C  ENDS
        END
