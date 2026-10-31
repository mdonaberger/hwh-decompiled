; O52_105E.ASM - MAIN16.DLL ord-52 cell [0x105e,0x126e) (528 B of 6693; seg 52 gid 0x1198, fns [0x105e,0x10cb)/[0x10cb,0x10e0)/[0x10e0,0x1147)/[0x1147,0x117f) + run [0x117f,0x11d8) + fn [0x11d8,0x126e)).
; Segment md5 98cdf2aee0256818e57b678eceea9484. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 31: st2 x6, st2+add x1, st3 x20, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG52C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG52C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x105e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op52_105e$qnv@0x105e, @Op52_10e0$qnv@0x10e0


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG52C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG52C

        PUBLIC  @Op52_105e$qnv, @Op52_10e0$qnv

@Op52_105e$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x105e | st2@ (57,0x3820) park @0x105f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x106a st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x106f
        DB 000h, 074h, 046h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x107d | st2@ (52,0x117f) park @0x1087
        DB 007h, 087h, 011h, 06ah, 002h, 08bh, 046h, 006h, 005h, 019h, 000h, 0ffh, 076h, 008h; 0x108b
        DB 050h                                                                              ; 0x1099
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x109a st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h; 0x109f
        DB 076h, 0f2h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x10ad
        DB 0ffh, 076h, 006h                                                                  ; 0x10bb
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x10be st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x10c3 | st2@ (57,0x3820) park @0x10cc
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x10d1
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x10d7 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x10dc
@Op52_10e0$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x10e0 | st2@ (57,0x3820) park @0x10e1
        DB 033h, 0c0h                                                                        ; 0x10ea
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x10ec st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 029h, 03dh, 001h, 000h, 074h, 00ch, 03dh, 002h; 0x10f1
        DB 000h, 074h, 023h, 03dh, 003h, 000h, 074h, 020h, 0ebh, 03ah, 08bh, 046h, 006h, 005h; 0x10ff
        DB 019h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh; 0x110d
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ebh, 01eh, 0ebh, 01ch, 08bh, 046h; 0x111b | st3@ (40,0x1ff8) park @0x111c
        DB 006h, 005h, 019h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h; 0x1129
        DB 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ebh, 000h, 01fh, 05dh; 0x1137 | st3@ (44,0x2ce3) park @0x113a
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h; 0x1145 | st2@ (57,0x3820) park @0x1148
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1153 st3@ (1,0x4106) EMITTED
        DB 08bh, 046h, 006h, 03dh, 001h, 000h, 074h, 00ch, 03dh, 002h, 000h, 074h, 00ch, 03dh; 0x1158
        DB 003h, 000h, 074h, 00bh, 0ebh, 00dh, 0bah, 007h, 000h, 0ebh, 008h, 033h, 0d2h, 0ebh; 0x1166
; MINTS TQ1 (readout 026): @Op52_117f$qnv (additive home at the standing row start; zero image bytes)
; FMWave boot-33: home CORRECTED to the iso additive target 0x117f (the
; row-start placement rendered 0x1174, eleven low); label rides after
; the 11-byte row. Zero image bytes.
        PUBLIC  @Op52_117f$qnv
        DB 004h, 033h, 0d2h, 0ebh, 000h, 08bh, 0c2h, 01fh, 05dh, 04dh, 0cbh ; 0x1174 | st3@ (44,0x4264) park @0x117f
@Op52_117f$qnv:
        DB 0ffh, 0ffh, 000h ; 0x117f (fm home)
        DB 000h, 000h, 000h, 000h, 000h                                                     ; 0x1182
        DD     FAR PTR @Op52_105e$qnv                                                       ; 0x1187 st3@ (52,0x105e) EMITTED
        DD     FAR PTR @Op52_10e0$qnv                                                       ; 0x118b st3@ (52,0x10e0) EMITTED
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x118f | st3@ (4,0x2908) park @0x1190
        DB 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h; 0x119d | st3@ (4,0x294a) park @0x119e
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h; 0x11ab | st3@ (4,0x294a) park @0x11ac
        DB 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh; 0x11b9 | st5@ (52,0x1190) park @0x11c6
        DB 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h; 0x11c7 | st5@ (52,0x119e) park @0x11ce
        DB 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h; 0x11d5 | st5@ (52,0x11ac) park @0x11d6; st2@ (57,0x3820) park @0x11d9
        DB 02eh, 000h                                                                       ; 0x11e3 | st5@ (52,0x11ba) park @0x11ee; st2@ (52,0x1190) park @0x11eb
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x11e5 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x11ea | st5@ (52,0x11ba) park @0x11ee; st2@ (52,0x1190) park @0x11eb
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x11f0 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x11f5
        DB 0eeh, 050h                                                                        ; 0x1203
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x1205 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x120a
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x1218
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x121d st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x1222
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x122d st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x1232
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x1240
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1249 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x124e
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x125c
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x126a

SEG52C  ENDS
        END
