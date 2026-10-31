; O46_088C.ASM - MAIN16.DLL ord-46 cell [0x088c,0x0ad9) (589 B of 3371; seg 46 gid 0x1168, run [0x088c,0x0948) 188 B + fns 11-12 + runs [0x09de,0x0a1a)/[0x0a9d,0x0ad9)).
; Segment md5 813aa914f98f79b2db281aedc46130de. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 56: st2 x4, st3 x43, st5 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG46C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG46C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x088c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.
; MINTS 004-st3-mint (fn=0, data=1, record-demand asserted):
;   @Op46_08f4$qnv@0x08f4


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op2_1793$qnv:FAR
        EXTRN   @Op2_17d2$qnv:FAR
        EXTRN   @Op2_17f2$qnv:FAR
        EXTRN   @Op2_18d8$qnv:FAR
        EXTRN   @Op2_18ed$qnv:FAR
        EXTRN   @Op2_1902$qnv:FAR
        EXTRN   @Op2_1919$qnv:FAR
        EXTRN   @Op2_1954$qnv:FAR
        EXTRN   @Op2_1b92$qnv:FAR
        EXTRN   @Op2_1d86$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op46_0334$qnv:FAR
        EXTRN   @Op46_03d4$qnv:FAR
        EXTRN   @Op46_04dc$qnv:FAR
        EXTRN   @Op46_062f$qnv:FAR
        EXTRN   @Op46_0723$qnv:FAR
        EXTRN   @Op9_0c1a$qnv:FAR

SEG46C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG46C

        PUBLIC  @Op46_08f4$qnv

; MINTS TQ5B (readout 028): @Op46_088c$qnv @0x088c - the cell-start
; additive home (zero image bytes).
        PUBLIC  @Op46_088c$qnv
@Op46_088c$qnv  LABEL   BYTE

        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                                   ; 0x088c | st3@ (8,0x1e3f) park @0x088c
        DD     FAR PTR @Op46_0334$qnv                                                       ; 0x0894 st3@ (46,0x334) EMITTED
        DD     FAR PTR @Op2_1d86$qnv                                                         ; 0x0898 st3@ (2,0x1d86) EMITTED
        DB 0ffh, 0ffh, 000h, 000h                                                            ; 0x089c | st3@ (51,0x1e72) park @0x089c
        DD     FAR PTR @Op2_17d2$qnv                                                         ; 0x08a0 st3@ (2,0x17d2) EMITTED
        DD     FAR PTR @Op2_1793$qnv                                                         ; 0x08a4 st3@ (2,0x1793) EMITTED
        DD     FAR PTR @Op2_17f2$qnv                                                         ; 0x08a8 st3@ (2,0x17f2) EMITTED
        DD     FAR PTR @Op2_18d8$qnv                                                         ; 0x08ac st3@ (2,0x18d8) EMITTED
        DD     FAR PTR @Op2_18ed$qnv                                                         ; 0x08b0 st3@ (2,0x18ed) EMITTED
        DD     FAR PTR @Op2_1902$qnv                                                         ; 0x08b4 st3@ (2,0x1902) EMITTED
        DD     FAR PTR @Op2_1919$qnv                                                         ; 0x08b8 st3@ (2,0x1919) EMITTED
        DD     FAR PTR @Op2_1954$qnv                                                         ; 0x08bc st3@ (2,0x1954) EMITTED
        DD     FAR PTR @Op46_03d4$qnv                                                       ; 0x08c0 st3@ (46,0x3d4) EMITTED
        DD     FAR PTR @Op2_1b92$qnv                                                         ; 0x08c4 st3@ (2,0x1b92) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h                                   ; 0x08c8 | st3@ (51,0x1784) park @0x08cc; st3@ (21,0x19ce) park @0x08c8; st3@ (51,0x1821) park @0x08d4
        DD     FAR PTR @Op46_0723$qnv                                                       ; 0x08d0 st3@ (46,0x723) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h           ; 0x08d4 | st3@ (51,0x1821) park @0x08d4; st3@ (51,0x1871) park @0x08dc; st3@ (51,0x1849) park @0x08d8
        DD     FAR PTR @Op9_0c1a$qnv                                                        ; 0x08e0 st3@ (9,0xc1a) EMITTED
        DD     FAR PTR @Op46_062f$qnv                                                       ; 0x08e4 st3@ (46,0x62f) EMITTED
        DD     FAR PTR @Op46_04dc$qnv                                                       ; 0x08e8 st3@ (46,0x4dc) EMITTED
        DB 018h, 000h, 05ch, 000h                                                           ; 0x08ec
        DD     FAR PTR @Op46_08f4$qnv                                                       ; 0x08f0 st3@ (46,0x8f4) EMITTED
@Op46_08f4$qnv:
        DB 08bh, 0dch, 036h, 083h, 047h, 004h, 0e8h, 090h, 090h, 0e9h, 034h, 0fah           ; 0x08f4
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x0900 | st3@ (4,0x2908) park @0x0900
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x090e | st3@ (4,0x294a) park @0x090e
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x091c | st3@ (4,0x294a) park @0x091c
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x092a | st5@ (46,0x0900) park @0x0936
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h; 0x0938 | st5@ (46,0x090e) park @0x093e
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh; 0x0946 | st2@ (57,0x2c88) park @0x0949; st5@ (46,0x091c) park @0x0946
        DB 000h                                                                              ; 0x0954 | st2@ (46,0x0900) park @0x095b; st5@ (46,0x092a) park @0x095e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0955 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x095a | st2@ (46,0x0900) park @0x095b; st5@ (46,0x092a) park @0x095e
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0960 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0965
        DB 0eeh, 050h                                                                        ; 0x0973
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0975 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x097a
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x0988
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x098d st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0992
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x099d st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x09a2
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x09b0
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x09b9 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x09be
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x09cc
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x09da | st3@ (4,0x2908) park @0x09de
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x09e8 | st3@ (4,0x294a) park @0x09e8
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x09f6 | st3@ (4,0x294a) park @0x09f6
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0a04 | st5@ (46,0x09de) park @0x0a10
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0a12 | st2@ (57,0x2c88) park @0x0a1b; st5@ (46,0x09f6) park @0x0a18
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0a20 | st2@ (46,0x0900) park @0x0a2d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a27 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0a2c | st2@ (46,0x0900) park @0x0a2d; st5@ (46,0x0a04) park @0x0a30
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0a32 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0a37
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0a45
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0a4d st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0a52
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0a60
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0a6e
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0a78 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0a7d
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0a8b
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0a99 | st3@ (4,0x2908) park @0x0a9d
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0aa7 | st3@ (4,0x294a) park @0x0aa7
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0ab5 | st3@ (4,0x294a) park @0x0ab5
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0ac3 | st5@ (46,0x0a9d) park @0x0acf
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh                                    ; 0x0ad1 | st5@ (46,0x0ab5) park @0x0ad7

SEG46C  ENDS
        END
