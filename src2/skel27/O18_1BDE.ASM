; O18_1BDE.ASM - MAIN16.DLL ord-18 cell [0x1bde,0x1e06) (552 B of 7962; seg 18 gid 0x1088, the 6-fn chain [0x1bde..0x1e06) (1bde/1c5f/1d33/1d48/1d63/1d8f)).
; Segment md5 e4133980c8da009cce8bf5fd64226851. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 30: st2 x6, st2+add x1, st3 x23; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG18C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG18C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1bde even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=6, data=0, record-demand asserted):
;   @Op18_1bde$qnv@0x1bde, @Op18_1c5f$qnv@0x1c5f, @Op18_1d33$qnv@0x1d33
;   @Op18_1d48$qnv@0x1d48, @Op18_1d63$qnv@0x1d63, @Op18_1d8f$qnv@0x1d8f


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0727$qnv:FAR
        EXTRN   @Op24_07a5$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op7_0d36$qnv:FAR
        EXTRN   @Op7_0da3$qnv:FAR
        EXTRN   @Op7_0dcf$qnv:FAR
        EXTRN   @Op7_0e5e$qnv:FAR
        EXTRN   @Op7_0f37$qnv:FAR

SEG18C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG18C

        PUBLIC  @Op18_1bde$qnv, @Op18_1c5f$qnv, @Op18_1d33$qnv, @Op18_1d48$qnv
        PUBLIC  @Op18_1d63$qnv, @Op18_1d8f$qnv

@Op18_1bde$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x1bde | st2@ (57,0x127c) park @0x1bdf
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1bea st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x1bef
        DB 000h, 074h, 05ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x1bfd | st2@ (18,0x1eb6) park @0x1c07
        DB 007h, 0beh, 01eh, 06ah, 002h, 08bh, 046h, 006h, 005h, 02eh, 000h, 0ffh, 076h, 008h; 0x1c0b
        DB 050h                                                                              ; 0x1c19
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1c1a st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 01eh, 000h, 0ffh, 076h, 008h; 0x1c1f
        DB 050h                                                                              ; 0x1c2d
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1c2e st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                 ; 0x1c33
        CALL   FAR PTR @Op7_0d36$qnv                                                        ; 0x1c3e st3@ (7,0xd36) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x1c43
        DB 006h                                                                             ; 0x1c51
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x1c52 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x1c57
@Op18_1c5f$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x1c5f | st2@ (57,0x127c) park @0x1c60
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x1c65
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1c6b st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 089h, 077h, 008h, 06ah, 000h, 066h; 0x1c70
        DB 0ffh, 076h, 00ch, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                       ; 0x1c7e
        CALL   FAR PTR @Op7_0dcf$qnv                                                        ; 0x1c88 st3@ (7,0xdcf) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x1c8d
        CALL   FAR PTR @Op7_0f37$qnv                                                        ; 0x1c96 st3@ (7,0xf37) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 08bh, 046h, 006h, 005h, 00eh, 000h, 0ffh, 076h, 008h; 0x1c9b
        DB 050h                                                                             ; 0x1ca9
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x1caa st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x1caf
        CALL   FAR PTR @Op7_0f37$qnv                                                        ; 0x1cb8 st3@ (7,0xf37) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 08bh, 046h, 006h, 005h, 01eh, 000h, 0ffh, 076h, 008h; 0x1cbd
        DB 050h                                                                             ; 0x1ccb
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x1ccc st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x1cd1
        CALL   FAR PTR @Op7_0f37$qnv                                                        ; 0x1cda st3@ (7,0xf37) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 08bh, 046h, 006h, 005h, 02eh, 000h, 0ffh, 076h, 008h; 0x1cdf
        DB 050h                                                                             ; 0x1ced
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x1cee st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x1cf3
        CALL   FAR PTR @Op7_0e5e$qnv                                                        ; 0x1cfc st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 03eh, 0ffh, 076h, 008h, 0ffh; 0x1d01
        DB 076h, 006h                                                                       ; 0x1d0f
        CALL   FAR PTR @Op7_0e5e$qnv                                                        ; 0x1d11 st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 040h, 0ffh, 076h, 008h, 0ffh; 0x1d16
        DB 076h, 006h                                                                       ; 0x1d24
        CALL   FAR PTR @Op7_0da3$qnv                                                        ; 0x1d26 st3@ (7,0xda3) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x1d2b
@Op18_1d33$qnv:
        DB 0b8h                                                                             ; 0x1d33
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x1d34 | st2@ (57,0x127c) park @0x1d34
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1d3f st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1d44
@Op18_1d48$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x1d48 | st2@ (57,0x127c) park @0x1d49
        DB 033h, 0c0h                                                                        ; 0x1d52
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1d54 st3@ (1,0x4106) EMITTED
        DB 0bah, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh                       ; 0x1d59
@Op18_1d63$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h                                                           ; 0x1d63 | st2@ (57,0x127c) park @0x1d64
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x1d67
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1d6f st3@ (1,0x4106) EMITTED
        DB 06ah, 000h, 06ah, 006h, 0ffh, 076h, 006h, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h; 0x1d74
        DB 04fh                                                                              ; 0x1d82
        CALL   FAR PTR @Op24_07a5$qnv                                                        ; 0x1d83 st3@ (24,0x7a5) EMITTED
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh                                         ; 0x1d88
@Op18_1d8f$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x1d8f | st2@ (57,0x127c) park @0x1d90
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h                                                ; 0x1d96
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1d9c st3@ (1,0x4106) EMITTED
        DB 056h, 033h, 0f6h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 03fh, 066h; 0x1da1
        DB 08bh, 046h, 0fah, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h, 0ffh, 036h, 082h; 0x1daf
        DB 050h, 0ffh, 036h, 080h, 050h                                                      ; 0x1dbd
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x1dc2 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h; 0x1dc7
        DB 06ah, 006h, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h, 04fh                        ; 0x1dd5
        CALL   FAR PTR @Op24_0727$qnv                                                        ; 0x1ddf st3@ (24,0x727) EMITTED
        DB 083h, 0c4h, 00ah, 003h, 0f0h, 066h, 0ffh, 046h, 0fah, 0c4h, 01eh, 080h, 050h, 066h; 0x1de4
        DB 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0fah, 077h, 0b2h, 08bh, 0c6h, 05eh, 08dh; 0x1df2
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                                ; 0x1e00

SEG18C  ENDS
        END
