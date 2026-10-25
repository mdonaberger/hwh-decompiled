; O21_0A64.ASM - MAIN16.DLL ord-21 cell [0x0a64,0x0c88) (548 B of 7044; seg 21 gid 0x10a0, the 6-fn chain [0x0a64..0x0c28) (0a64/0abd/0b5a/0b6f/0b8a/0bfc) + run [0x0c28,0x0c88)).
; Segment md5 7d2b556a3c592d1a538cb05751481ec6. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 35: st2 x6, st2+add x1, st3 x25, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG21C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG21C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0a64 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=4, data=0, record-demand asserted):
;   @Op21_0a64$qnv@0x0a64, @Op21_0abd$qnv@0x0abd, @Op21_0b5a$qnv@0x0b5a
;   @Op21_0b6f$qnv@0x0b6f
; MINTS 002-s2bconv (fn=0, data=1, record-demand asserted; probe s2b boot-3 EMITTABLE):
;   @Op21_0c28$qnv@0x0c28

        .286

        EXTRN   @Op14_11b9$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0727$qnv:FAR
        EXTRN   @Op24_07a5$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op30_1c73$qnv:FAR
        EXTRN   @Op7_0d36$qnv:FAR
        EXTRN   @Op7_0da3$qnv:FAR
        EXTRN   @Op7_0dcf$qnv:FAR
        EXTRN   @Op7_0e5e$qnv:FAR

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG21C

        PUBLIC  @Op21_0a64$qnv, @Op21_0abd$qnv, @Op21_0b5a$qnv, @Op21_0b6f$qnv, @Op21_0c28$qnv

@Op21_0a64$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0a64 | st2@ (57,0x1ace) park @0x0a65
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a70 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0a75
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0a83 | st2@ (21,0x0c28) park @0x0a8d
        DB 007h, 030h, 00ch, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0a91
        CALL   FAR PTR @Op7_0d36$qnv                                                         ; 0x0a9c st3@ (7,0xd36) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0aa1
        DB 006h                                                                              ; 0x0aaf
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0ab0 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0ab5
@Op21_0abd$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0abd | st2@ (57,0x1ace) park @0x0abe
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ac9 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 089h, 077h, 008h, 06ah, 000h, 066h; 0x0ace
        DB 0ffh, 076h, 00ch, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                        ; 0x0adc
        CALL   FAR PTR @Op7_0dcf$qnv                                                         ; 0x0ae6 st3@ (7,0xdcf) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x0aeb
        CALL   FAR PTR @Op7_0e5e$qnv                                                         ; 0x0af4 st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 01eh, 0ffh, 076h, 008h, 0ffh; 0x0af9
        DB 076h, 006h                                                                        ; 0x0b07
        CALL   FAR PTR @Op7_0e5e$qnv                                                         ; 0x0b09 st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 022h, 0ffh, 076h, 008h, 0ffh; 0x0b0e
        DB 076h, 006h                                                                        ; 0x0b1c
        CALL   FAR PTR @Op7_0e5e$qnv                                                         ; 0x0b1e st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 020h, 0c4h, 05eh, 006h, 026h; 0x0b23
        DB 0ffh, 077h, 01eh                                                                  ; 0x0b31
        CALL   FAR PTR @Op30_1c73$qnv                                                        ; 0x0b34 st3@ (30,0x1c73) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 026h, 026h, 089h, 047h, 024h; 0x0b39
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x0b47
        CALL   FAR PTR @Op7_0da3$qnv                                                         ; 0x0b4d st3@ (7,0xda3) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0b52
@Op21_0b5a$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0b5a | st2@ (57,0x1ace) park @0x0b5b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b66 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0b6b
@Op21_0b6f$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0b6f | st2@ (57,0x1ace) park @0x0b70
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b7b st3@ (1,0x4106) EMITTED
        DB 0bah, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x0b80 | st2@ (57,0x1ace) park @0x0b8b
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                              ; 0x0b8e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b97 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 033h, 0ffh, 033h, 0f6h, 033h, 0ffh, 0ebh, 03ch, 066h, 00fh, 0bfh, 0c6h; 0x0b9c
        DB 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 036h, 072h, 050h, 0ffh, 036h; 0x0baa
        DB 070h, 050h                                                                        ; 0x0bb8
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0bba st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h; 0x0bbf
        DB 06ah, 00ah, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h, 04fh                        ; 0x0bcd
        CALL   FAR PTR @Op24_0727$qnv                                                        ; 0x0bd7 st3@ (24,0x727) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 0f8h, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 01eh, 070h, 050h; 0x0bdc
        DB 066h, 026h, 03bh, 047h, 004h, 072h, 0b5h, 08bh, 0c7h, 05fh, 05eh, 08dh, 066h, 0feh; 0x0bea
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0bf8 | st2@ (57,0x1ace) park @0x0bfd
        DB 033h, 0c0h                                                                        ; 0x0c06
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c08 st3@ (1,0x4106) EMITTED
        DB 06ah, 000h, 06ah, 00ah, 0ffh, 076h, 006h, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h; 0x0c0d
        DB 04fh                                                                              ; 0x0c1b
        CALL   FAR PTR @Op24_07a5$qnv                                                        ; 0x0c1c st3@ (24,0x7a5) EMITTED
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh                                          ; 0x0c21
@Op21_0c28$qnv:
        DD     FAR PTR @Op14_11b9$qnv                                                        ; 0x0c28 st3@ (14,0x11b9) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x0c2c
        DD     FAR PTR @Op21_0a64$qnv                                                        ; 0x0c30 st3@ (21,0xa64) EMITTED
        DD     FAR PTR @Op21_0abd$qnv                                                        ; 0x0c34 st3@ (21,0xabd) EMITTED
        DD     FAR PTR @Op21_0b5a$qnv                                                        ; 0x0c38 st3@ (21,0xb5a) EMITTED
        DD     FAR PTR @Op21_0b6f$qnv                                                        ; 0x0c3c st3@ (21,0xb6f) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c40 | st3@ (4,0x2908) park @0x0c40
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c4e | st3@ (4,0x294a) park @0x0c4e
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c5c | st3@ (4,0x294a) park @0x0c5c
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0c6a | st5@ (21,0x0c40) park @0x0c76
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h; 0x0c78 | st5@ (21,0x0c4e) park @0x0c7e
        DB 0ffh, 0ffh                                                                        ; 0x0c86 | st5@ (21,0x0c5c) park @0x0c86

SEG21C  ENDS
        END
