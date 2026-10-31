; O33_0E39.ASM - MAIN16.DLL ord-33 cell [0x0e39,0x1094) (603 B of 7496; seg 33 gid 0x1100, the 4-fn chain [0x0e39..0x1000) (0e39/0ebc/0f29/0f82) + run [0x1000,0x1094)).
; Segment md5 70c9bfd28c5d425107145d9e2e3cddb5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 33: st2 x5, st2+add x3, st3 x21, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG33C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG33C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0e39 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=1, data=1, record-demand asserted):
;   @Op33_0f29$qnv@0x0f29, @Op33_100c$qnv@0x100c


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG33C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG33C

        PUBLIC  @Op33_0f29$qnv, @Op33_100c$qnv, @Op33_1000$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x0e39 | st2@ (57,0x22bc) park @0x0e3a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e46 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0e4b | st5@ (33,0x0e23) park @0x0e4f; st2@ (33,0x0c60) park @0x0e4c
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0e51 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0e56
        DB 0eeh, 050h                                                                        ; 0x0e64
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0e66 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x0e6b
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0e79
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0e87
        DB 0eeh, 050h                                                                        ; 0x0e95
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0e97 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0e9c
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0eaa
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0eb8 | st2@ (57,0x22bc) park @0x0ebd
        DB 033h, 0c0h                                                                        ; 0x0ec6
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ec8 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 00ah                              ; 0x0ecd
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0ed6 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 031h, 0ffh; 0x0edb
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x0ee9 | st3@ (29,0x18d0) park @0x0eef
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 008h, 010h, 0c4h; 0x0ef7 | st2@ (33,0x1000) park @0x0efd
        DB 05eh, 006h, 026h, 0c7h, 047h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h; 0x0f05
        DB 047h, 006h, 000h, 000h, 000h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h; 0x0f13
        DB 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0f21
@Op33_0f29$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0f29 | st2@ (57,0x22bc) park @0x0f2a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f35 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0f3a
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0f48 | st2@ (33,0x1000) park @0x0f52
        DB 007h, 008h, 010h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x0f56 | st3@ (29,0x191a) park @0x0f62
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x0f64
        DB 0ffh, 076h, 006h                                                                  ; 0x0f72
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0f75 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0f7a | st2@ (57,0x22bc) park @0x0f83
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x0f88
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f8e st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 00ah                              ; 0x0f93
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0f9c st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 042h, 0ffh; 0x0fa1
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x0faf | st3@ (29,0x18d0) park @0x0fb5
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 008h, 010h, 0c4h; 0x0fbd | st2@ (33,0x1000) park @0x0fc3
        DB 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 004h, 06ah, 000h, 0c4h, 05eh, 006h; 0x0fcb
        DB 026h, 0ffh, 077h, 004h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh; 0x0fd9 | st3@ (48,0x105f) park @0x0fde
        DB 006h, 026h, 089h, 057h, 008h, 026h, 089h, 047h, 006h, 066h, 036h, 0ffh, 006h, 010h; 0x0fe7
        DB 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                  ; 0x0ff5
; MINTS TQ4Ledger16 (dev2 tail-of-queue, ord-33 additive home @0x1000 - the
; run start, zero image bytes, the 104 sec-2 edit class):
@Op33_1000$qnv:
        DD     FAR PTR @Op33_100c$qnv                                                        ; 0x1000 st3@ (33,0x100c) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x1004
        DD     FAR PTR @Op33_0f29$qnv                                                        ; 0x1008 st3@ (33,0xf29) EMITTED
@Op33_100c$qnv:
        DB 00ah, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ch, 000h, 038h, 000h; 0x100c
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 002h, 000h; 0x101a
        DB 002h, 000h                                                                        ; 0x1028
        DD     FAR PTR @Op33_0f29$qnv                                                        ; 0x102a st3@ (33,0xf29) EMITTED
        DB 005h, 000h, 03ch, 000h, 053h, 063h, 065h, 06eh, 065h, 000h, 0ffh, 0ffh, 000h, 000h; 0x102e | st3@ (4,0x2c69) park @0x1038
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x103c
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h; 0x104a | st3@ (4,0x2908) park @0x104c
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h; 0x1058 | st3@ (4,0x294a) park @0x105a
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h; 0x1066 | st3@ (4,0x294a) park @0x1068
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h; 0x1074
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h; 0x1082 | st5@ (33,0x104c) park @0x1082; st5@ (33,0x105a) park @0x108a
        DB 004h, 000h, 0ffh, 0ffh                                                            ; 0x1090 | st5@ (33,0x1068) park @0x1092

SEG33C  ENDS
        END
