; O38_114D.ASM - MAIN16.DLL ord-38 cell [0x114d,0x1345) (504 B of 6947; seg 38 gid 0x1128, fn [0x1189,0x120c) + fn [0x120c,0x1288) + fn [0x1288,0x1321) + head run [0x114d,0x1189) + tail run [0x1321,0x1345) - BYTE at the odd seam).
; Segment md5 ff3d367806f36c7f49224855847bdc6c. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 28: st2 x4, st2+add x2, st3 x18, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG38C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x114d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op38_120c$qnv@0x120c, @Op38_1288$qnv@0x1288


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op28_0039$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op28_02e2$qnv:FAR
        EXTRN   @Op7_0ca8$qnv:FAR
        EXTRN   @Op7_0d36$qnv:FAR

SEG38C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG38C

        PUBLIC  @Op38_120c$qnv, @Op38_1288$qnv

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x114d | st3@ (4,0x294a) park @0x1157; st3@ (4,0x2908) park @0x114d
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x115b | st3@ (4,0x294a) park @0x1165
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1169
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1177 | st5@ (38,0x114d) park @0x117f
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x1185 | st2@ (57,0x28ee) park @0x118a; st5@ (38,0x1165) park @0x1187
        DB 0b8h, 02eh, 000h                                                                  ; 0x1193 | st5@ (38,0x1173) park @0x119f; st2@ (38,0x0fb0) park @0x119c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1196 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x119b | st5@ (38,0x1173) park @0x119f; st2@ (38,0x0fb0) park @0x119c
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x11a1 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x11a6
        DB 0eeh, 050h                                                                        ; 0x11b4
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x11b6 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x11bb
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x11c9
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x11d7
        DB 0eeh, 050h                                                                        ; 0x11e5
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x11e7 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x11ec
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x11fa
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1208
@Op38_120c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x120c | st2@ (57,0x28ee) park @0x120d
        DB 033h, 0c0h                                                                        ; 0x1216
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1218 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 040h                              ; 0x121d
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1226 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 040h, 0ffh; 0x122b
        DB 076h, 008h, 0ffh, 076h, 006h                                                     ; 0x1239
        CALL   FAR PTR @Op7_0ca8$qnv                                                        ; 0x123e st3@ (7,0xca8) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x1243 | st2@ (38,0x1641) park @0x124d
        DB 007h, 049h, 016h, 08bh, 046h, 006h, 005h, 020h, 000h, 0ffh, 076h, 008h, 050h     ; 0x1251
        CALL   FAR PTR @Op28_02e2$qnv                                                       ; 0x125e st3@ (28,0x2e2) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 030h, 000h, 0ffh, 076h, 008h, 050h, 09ah; 0x1263
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh; 0x1271 | st3@ (38,0x170e) park @0x1271
        DB 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                             ; 0x127f
@Op38_1288$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                                                     ; 0x1288 | st2@ (57,0x28ee) park @0x1289
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                          ; 0x128d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1294 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x1299
        DB 000h, 074h, 072h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x12a7 | st2@ (38,0x1641) park @0x12b1
        DB 007h, 049h, 016h, 08bh, 046h, 006h, 005h, 020h, 000h, 0ffh, 076h, 008h, 050h, 0c4h; 0x12b5
        DB 05eh, 006h, 026h, 0c4h, 05fh, 020h, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 06ah; 0x12c3
        DB 002h, 08bh, 046h, 006h, 005h, 030h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh; 0x12d1 | st3@ (38,0x166f) park @0x12dd
        DB 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 020h, 000h, 0ffh; 0x12df
        DB 076h, 008h, 050h                                                                  ; 0x12ed
        CALL   FAR PTR @Op28_0039$qnv                                                        ; 0x12f0 st3@ (28,0x39) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                 ; 0x12f5
        CALL   FAR PTR @Op7_0d36$qnv                                                        ; 0x1300 st3@ (7,0xd36) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x1305
        DB 006h                                                                             ; 0x1313
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x1314 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h; 0x1319 | st3@ (4,0x294a) park @0x1321
        DB 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh; 0x1327
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h; 0x1335
        DB 0ffh, 0ffh                                                                        ; 0x1343 | st5@ (38,0x1321) park @0x1343

SEG38C  ENDS
        END
