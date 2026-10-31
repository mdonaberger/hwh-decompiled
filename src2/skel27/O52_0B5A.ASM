; O52_0B5A.ASM - MAIN16.DLL ord-52 cell [0x0b5a,0x0d82) (552 B of 6693; seg 52 gid 0x1198, fns [0x0b5a,0x0bc6)/[0x0bc6,0x0c62) + run [0x0c62,0x0cec) + fn [0x0cec,0x0d82)).
; Segment md5 98cdf2aee0256818e57b678eceea9484. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 33: st2 x4, st2+add x1, st3 x24, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG52C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG52C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0b5a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op52_0b5a$qnv@0x0b5a, @Op52_0bc6$qnv@0x0bc6


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op18_0039$qnv:FAR
        EXTRN   @Op1_4862$qnv:FAR
        EXTRN   @Op52_0701$qnv:FAR
        EXTRN   @Op52_07db$qnv:FAR
        EXTRN   @Op52_0833$qnv:FAR

SEG52C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG52C

        PUBLIC  @Op52_0b5a$qnv, @Op52_0bc6$qnv

@Op52_0b5a$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0b5a | st2@ (57,0x37fc) park @0x0b5b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b66 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0b6b
        DB 000h, 074h, 045h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0b79 | st2@ (52,0x0c74) park @0x0b83
        DB 007h, 07ch, 00ch, 06ah, 002h, 08bh, 046h, 006h, 005h, 01dh, 000h, 0ffh, 076h, 008h; 0x0b87
        DB 050h                                                                             ; 0x0b95
        CALL   FAR PTR @Op18_0039$qnv                                                       ; 0x0b96 st3@ (18,0x39) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 057h; 0x0b9b
        DB 0fbh, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh; 0x0ba9
        DB 076h, 006h                                                                       ; 0x0bb7
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0bb9 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x0bbe
@Op52_0bc6$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x0bc6 | st2@ (57,0x37fc) park @0x0bc7
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                          ; 0x0bcc
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0bd3 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 02dh, 066h, 089h, 046h, 0fah, 0b9h, 003h; 0x0bd8
        DB 000h, 0bbh, 062h, 00ch, 066h, 02eh, 08bh, 007h, 066h, 03bh, 046h, 0fah, 074h, 007h; 0x0be6
        DB 083h, 0c3h, 004h, 0e2h, 0f1h, 0ebh, 023h, 003h, 0c9h, 003h, 0d9h, 02eh, 0ffh, 067h; 0x0bf4
        DB 006h, 0ebh, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 010h, 0ffh, 036h, 04eh, 04fh; 0x0c02
        DB 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0ebh, 03dh; 0x0c10 | st3@ (50,0x0c38) park @0x0c15
        DB 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 02dh, 01eh, 068h, 0fch, 037h, 0c4h, 01eh; 0x0c1e
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 04ch, 005h, 083h, 0c4h, 008h, 0ebh, 023h, 0c4h, 05eh; 0x0c2c
        DB 006h, 026h, 0ffh, 077h, 010h, 08bh, 046h, 006h, 005h, 01dh, 000h, 0ffh, 076h, 008h; 0x0c3a
        DB 050h, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h; 0x0c48 | st3@ (50,0x2055) park @0x0c52
        DB 083h, 0c4h, 00ah, 0ebh, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0feh, 0ffh; 0x0c56
        DB 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 012h, 000h, 000h, 000h, 005h, 00ch, 038h, 00ch; 0x0c64
; MINTS TQ1 (readout 026): @Op52_0c74$qnv (additive home at the standing row start; zero image bytes)
; FMWave boot-33: home CORRECTED to the iso additive target 0x0c74 (the
; row-start placement rendered 0x0c72, two low); label rides after the
; 2-byte row. Zero image bytes.
        PUBLIC  @Op52_0c74$qnv
        DB 003h, 00ch ; 0x0c72 | st3@ (44,0x4164) park @0x0c74
@Op52_0c74$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0c74 (fm home)
        DD     FAR PTR @Op52_0b5a$qnv                                                       ; 0x0c7c st3@ (52,0xb5a) EMITTED
        DD     FAR PTR @Op52_0bc6$qnv                                                       ; 0x0c80 st3@ (52,0xbc6) EMITTED
; MINTS TQ1 (readout 026): @Op52_0c84$qnv (additive home at the standing row start; zero image bytes)
        PUBLIC  @Op52_0c84$qnv
@Op52_0c84$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                                   ; 0x0c84 | st3@ (44,0x41bc) park @0x0c84
        DD     FAR PTR @Op52_07db$qnv                                                       ; 0x0c8c st3@ (52,0x7db) EMITTED
        DD     FAR PTR @Op52_0833$qnv                                                       ; 0x0c90 st3@ (52,0x833) EMITTED
; MINTS TQ1 (readout 026): @Op52_0c94$qnv (additive home at the standing row start; zero image bytes)
        PUBLIC  @Op52_0c94$qnv
@Op52_0c94$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                                   ; 0x0c94 | st3@ (44,0x4408) park @0x0c94
        DD     FAR PTR @Op52_0701$qnv                                                       ; 0x0c9c st3@ (52,0x701) EMITTED
        DD     FAR PTR @Op1_4862$qnv                                                        ; 0x0ca0 st3@ (1,0x4862) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x0ca4 | st3@ (4,0x2908) park @0x0ca4
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0cb2 | st3@ (4,0x294a) park @0x0cb2
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0cc0 | st3@ (4,0x294a) park @0x0cc0
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0cce | st5@ (52,0x0ca4) park @0x0cda
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h; 0x0cdc | st5@ (52,0x0cb2) park @0x0ce2
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh; 0x0cea | st2@ (57,0x3820) park @0x0ced; st5@ (52,0x0cc0) park @0x0cea
        DB 000h                                                                             ; 0x0cf8
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0cf9 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0cfe | st5@ (52,0x0cce) park @0x0d02; st2@ (52,0x0ca4) park @0x0cff
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0d04 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0d09
        DB 0eeh, 050h                                                                        ; 0x0d17
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0d19 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x0d1e
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x0d2c
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0d31 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0d36
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0d41 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0d46
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0d54
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0d5d st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0d62
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0d70
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0d7e

SEG52C  ENDS
        END
