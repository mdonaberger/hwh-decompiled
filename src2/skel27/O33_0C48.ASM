; O33_0C48.ASM - MAIN16.DLL ord-33 cell [0x0c48,0x0e39) (497 B of 7496; seg 33 gid 0x1100, run [0x0c48,0x0ca8) + fn [0x0ca8,0x0d3e) + run [0x0d3e,0x0d7a) + fn [0x0d7a,0x0dfd) + run [0x0dfd,0x0e39)).
; Segment md5 70c9bfd28c5d425107145d9e2e3cddb5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 37: st2 x4, st3 x24, st5 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG33C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG33C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0c48 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 002-s2bconv (fn=0, data=1, record-demand asserted; probe s2b boot-3 EMITTABLE):
;   @Op33_0c48$qnv@0x0c48

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op25_19ca$qnv:FAR
        EXTRN   @Op33_0970$qnv:FAR
        EXTRN   @Op33_09f1$qnv:FAR
        EXTRN   @Op33_0ac5$qnv:FAR
        EXTRN   @Op33_0ada$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG33C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG33C

        PUBLIC  @Op33_0c48$qnv

@Op33_0c48$qnv:
        DD     FAR PTR @Op25_19ca$qnv                                                        ; 0x0c48 st3@ (25,0x19ca) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x0c4c
        DD     FAR PTR @Op33_0970$qnv                                                        ; 0x0c50 st3@ (33,0x970) EMITTED
        DD     FAR PTR @Op33_09f1$qnv                                                        ; 0x0c54 st3@ (33,0x9f1) EMITTED
        DD     FAR PTR @Op33_0ac5$qnv                                                        ; 0x0c58 st3@ (33,0xac5) EMITTED
        DD     FAR PTR @Op33_0ada$qnv                                                        ; 0x0c5c st3@ (33,0xada) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c60 | st3@ (4,0x2908) park @0x0c60
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c6e | st3@ (4,0x294a) park @0x0c6e
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c7c | st3@ (4,0x294a) park @0x0c7c
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0c8a | st5@ (33,0x0c60) park @0x0c96
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h; 0x0c98 | st5@ (33,0x0c6e) park @0x0c9e
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh; 0x0ca6 | st2@ (57,0x22bc) park @0x0ca9; st5@ (33,0x0c7c) park @0x0ca6
        DB 000h                                                                              ; 0x0cb4 | st5@ (33,0x0c8a) park @0x0cbe; st2@ (33,0x0c60) park @0x0cbb
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0cb5 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0cba | st5@ (33,0x0c8a) park @0x0cbe; st2@ (33,0x0c60) park @0x0cbb
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0cc0 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0cc5
        DB 0eeh, 050h                                                                        ; 0x0cd3
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0cd5 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x0cda
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x0ce8
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0ced st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0cf2
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0cfd st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0d02
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0d10
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0d19 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0d1e
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0d2c
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0d3a | st3@ (4,0x2908) park @0x0d3e
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0d48 | st3@ (4,0x294a) park @0x0d48
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0d56 | st3@ (4,0x294a) park @0x0d56
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0d64 | st5@ (33,0x0d3e) park @0x0d70
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0d72 | st2@ (57,0x22bc) park @0x0d7b; st5@ (33,0x0d56) park @0x0d78
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0d80 | st2@ (33,0x0c60) park @0x0d8d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d87 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0d8c | st5@ (33,0x0d64) park @0x0d90; st2@ (33,0x0c60) park @0x0d8d
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0d92 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0d97
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0da5
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0dad st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0db2
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0dc0
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0dce
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0dd8 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0ddd
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0deb
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0df9 | st3@ (4,0x2908) park @0x0dfd
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0e07 | st3@ (4,0x294a) park @0x0e07
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0e15 | st3@ (4,0x294a) park @0x0e15
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0e23 | st5@ (33,0x0dfd) park @0x0e2f
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh                                    ; 0x0e31 | st5@ (33,0x0e15) park @0x0e37

SEG33C  ENDS
        END
