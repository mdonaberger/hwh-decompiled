; O53_0CB2.ASM - MAIN16.DLL ord-53 cell [0x0cb2,0x10a5) (1011 B of 7383; seg 53 gid 0x11a0, fn [0x0cb2,0x0d2e) + run [0x0d2e,0x0d52) + fn [0x0d52,0x0e3c) + run [0x0e3c,0x0eb8) + the 493-B fn [0x0eb8,0x10a5)).
; Segment md5 0cb2b4dc6133372d06c8371d52c77446. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 43: st2 x5, st2+add x2, st3 x29, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG53C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform
; cost-rank order; both after the W3A/W2 groups - all between the wave-W1B
; block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG53C
; stub byte retires AND THE SEG53C PARKING LOT VACATES (see w3c-manifest.md
; SS1: SKELD53C/EXT27AV/EXT27AM/EXIT/IOERROR/PERROR/PUTC/SETARGV0/SUBALLOC
; rows drop from the link; the five carrier publics join the documented
; unresolved set - see w3c-manifest.md SS1/SS3).
; WORD SEGDEF (start 0x0cb2 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=3, data=0, record-demand asserted):
;   @Op53_0cb2$qnv@0x0cb2, @Op53_0d52$qnv@0x0d52, @Op53_0eb8$qnv@0x0eb8


        .286

        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op34_11fd$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op21_18fa$qnv:FAR
        EXTRN   @Op21_1962$qnv:FAR
        EXTRN   @Op4_2908$qnv:FAR
        EXTRN   @Op4_294a$qnv:FAR
        EXTRN   @Op8_1a52$qnv:FAR
        EXTRN   @Op53_1676$qnv:FAR

SEG53C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG53C

        PUBLIC  @Op53_0d2e$qnv, @Op53_0d3c$qnv, @Op53_0e3c$qnv, @Op53_0e68$qnv
        PUBLIC  @Op53_0e76$qnv, @Op53_0e84$qnv, @Op53_0e92$qnv ; 111-lc54: st5 sidecar target mints (readout 111)

        PUBLIC  @Op53_0cb2$qnv, @Op53_0d52$qnv, @Op53_0eb8$qnv

@Op53_0cb2$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x0cb2 | st2@ (57,0x38cc) park @0x0cb3 | 0x0cc0
        DD      FAR PTR @Op1_4106$qnv    ; 0x0cbf EMITTED (m16tail) -> (1,0x4106)
        DB      056h, 08Bh, 076h, 00Ah, 066h, 036h, 0FFh, 00Eh, 010h, 000h, 066h  ; 0x0cc3
        DB      083h, 07Eh, 006h, 000h, 074h, 055h, 0C4h, 05Eh, 006h  ; 0x0cce | 0x0cea
        MOV     WORD PTR ES:[BX+2], SEG @Op53_1676$qnv    ; 0x0cd7 EMITTED (m16tail) -> (53,0x1676)
        DB      026h, 0C7h, 007h, 07Eh, 016h, 0C4h, 05Eh, 006h  ; 0x0cdd
        MOV     WORD PTR ES:[BX+1AH], SEG @Op53_1676$qnv    ; 0x0ce5 EMITTED (m16tail) -> (53,0x1676)
        DB      026h, 0C7h, 047h, 018h, 0DAh, 016h, 06Ah, 002h, 08Bh, 046h, 006h, 005h, 044h  ; 0x0ceb
        DB 000h, 0ffh, 076h, 008h, 050h                                                      ; 0x0cf8
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0cfd st3@ (34,0xf3c) EMITTED
        DB      083h, 0C4h, 006h, 06Ah, 000h, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 09Ah  ; 0x0d02 | 0x0d10
        DD      FAR PTR @Op21_18fa$qnv    ; 0x0d0e EMITTED (m16tail) -> (21,0x18fa)
        DB      083h, 0C4h, 006h, 0F7h, 0C6h, 001h, 000h, 074h, 00Eh, 0FFh, 076h, 008h  ; 0x0d12
        DB      0FFh, 076h, 006h, 09Ah  ; 0x0d1e
        DD      FAR PTR @Op1_3f8a$qnv    ; 0x0d22 EMITTED (m16tail) -> (1,0x3f8a)
        DB      083h, 0C4h, 004h, 05Eh, 01Fh, 05Dh  ; 0x0d26
        DB      04Dh, 0CBh  ; 0x0d2c
@Op53_0d2e$qnv:
        DD      FAR PTR @Op8_1a52$qnv    ; 0x0d2e EMITTED (m16tail) -> (8,0x1a52)
        DB      087h, 020h, 0FAh, 0FFh, 000h, 000h, 000h, 000h  ; 0x0d32
        DB 000h, 000h; 0x0d3a
@Op53_0d3c$qnv:
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h; 0x0d3c
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh                        ; 0x0d48
@Op53_0d52$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ah, 000h, 09ah; 0x0d52 | st2@ (57,0x38cc) park @0x0d53
        DD      FAR PTR @Op1_4106$qnv    ; 0x0d60 EMITTED (m16tail) -> (1,0x4106)
        DB      0B8h, 0FFh, 0FFh, 0BBh, 0FFh, 0FFh  ; 0x0d64 | 0x0d60 | st2@ (53,0x09b8) park @0x0d65; st5@ (53,0x0d3c) park @0x0d68
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0d6a st3@ (55,0x0) EMITTED
        DB      066h, 083h, 07Eh, 00Ah, 000h, 075h, 05Bh, 06Ah, 057h, 09Ah  ; 0x0d6f
        DD      FAR PTR @Op1_402a$qnv    ; 0x0d79 EMITTED (m16tail) -> (1,0x402a)
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 039h, 0c7h; 0x0d7d
        DB 046h, 0e8h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 056h, 050h, 0c4h, 05eh; 0x0d8b
        DB 006h, 026h, 0ffh, 077h, 054h, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h; 0x0d99
        DB 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 062h, 0feh, 083h, 0c4h, 00ch; 0x0da7
        DB 066h, 036h, 083h, 02eh, 010h, 000h, 011h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h; 0x0db5
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 0ebh, 008h; 0x0dc3
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0d8h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h; 0x0dd1
        DB      0FFh, 076h, 008h, 0FFh, 076h, 006h, 09Ah  ; 0x0ddf
        DD      FAR PTR @Op21_1962$qnv    ; 0x0de6 EMITTED (m16tail) -> (21,0x1962)
        DB      083h, 0C4h, 008h  ; 0x0dea
        DB 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 044h, 089h, 046h, 0d6h, 089h, 056h; 0x0ded
        DB 0d4h, 0c4h, 05eh, 0d4h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h; 0x0dfb
        DB 0d8h, 005h, 044h, 000h, 0ffh, 076h, 0dah, 050h                                    ; 0x0e09
        CALL   FAR PTR @Op34_10a6$qnv                                                        ; 0x0e11 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 056h, 0c4h, 05eh, 0d8h, 026h; 0x0e16
        DB 088h, 047h, 056h, 08bh, 056h, 0dah, 08bh, 046h, 0d8h, 08bh, 05eh, 0dch, 036h, 089h; 0x0e24
        DB      01Eh, 014h, 000h, 08Dh, 066h, 0FEh, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x0e32
@Op53_0e3c$qnv:
        DD      FAR PTR @Op4_2908$qnv    ; 0x0e3c EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0EEh, 0FFh, 000h, 000h  ; 0x0e40
        DD      FAR PTR @Op4_2908$qnv    ; 0x0e46 EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0DEh, 0FFh  ; 0x0e4a
        DB      000h, 000h  ; 0x0e4e | 0x0e86
        DD      FAR PTR @Op4_2908$qnv    ; 0x0e50 EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0CEh, 0FFh, 000h, 000h  ; 0x0e54
        DD      FAR PTR @Op4_2908$qnv    ; 0x0e5a EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0BEh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0e5e
@Op53_0e68$qnv:
        DD      FAR PTR @Op4_2908$qnv    ; 0x0e68 EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0AEh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0e6c
@Op53_0e76$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x0e76 EMITTED (m16tail) -> (4,0x294a)
        DB      094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0e7a
@Op53_0e84$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x0e84 EMITTED (m16tail) -> (4,0x294a)
        DB      0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0e88
@Op53_0e92$qnv:
        DB      000h, 000h  ; 0x0e92
        DB 000h, 000h, 090h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h; 0x0e94 | st5@ (53,0x0e3c) park @0x0e9e
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 010h, 000h, 0ffh, 0ffh; 0x0ea2 | st5@ (53,0x0e68) park @0x0ea6; st5@ (53,0x0e76) park @0x0eae
        DB 016h, 000h, 005h, 000h, 010h, 000h, 0ffh, 0ffh                                    ; 0x0eb0 | st5@ (53,0x0e84) park @0x0eb6
@Op53_0eb8$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 076h, 000h, 09ah; 0x0eb8 | st2@ (57,0x38cc) park @0x0eb9
        DD      FAR PTR @Op1_4106$qnv    ; 0x0ec6 EMITTED (m16tail) -> (1,0x4106)
        DB      056h, 0B8h, 0FFh, 0FFh, 0BBh, 0FFh, 0FFh  ; 0x0eca | 0x0ec6 | st5@ (53,0x0e92) park @0x0ecf; st2@ (53,0x09b8) park @0x0ecc
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0ed1 st3@ (55,0x0) EMITTED
        DB 08ch, 05eh, 08eh, 0c7h, 046h, 08ch, 0cdh, 03ch, 0c7h, 046h, 09ch, 006h, 000h, 066h; 0x0ed6
        DB 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h                                          ; 0x0ee4
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0eeb st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 033h, 0f6h, 0e9h, 0c7h, 000h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h; 0x0ef0
        DB 08bh, 046h, 00ah, 005h, 044h, 000h, 0ffh, 076h, 00ch, 050h, 0c4h, 05eh, 00ah, 026h; 0x0efe
        DB 0c4h, 05fh, 044h, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h; 0x0f0c
        DB 026h, 08ah, 007h, 098h, 03dh, 00dh, 000h, 074h, 02bh, 066h, 00fh, 0bfh, 0c6h, 066h; 0x0f1a
        DB 050h, 08bh, 046h, 00ah, 005h, 044h, 000h, 0ffh, 076h, 00ch, 050h, 0c4h, 05eh, 00ah; 0x0f28
        DB 026h, 0c4h, 05fh, 044h, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh; 0x0f36
        DB 0c2h, 026h, 08ah, 007h, 098h, 03dh, 00ah, 000h, 075h, 03dh, 0c7h, 046h, 09ch, 00eh; 0x0f44
        DB 000h, 01eh, 068h, 0d5h, 03ch, 016h, 08dh, 046h, 0aeh, 050h                        ; 0x0f52
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0f5c st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 08ah, 089h, 046h, 088h, 0ffh, 076h, 08ah, 0ffh, 076h; 0x0f61
        DB 088h, 016h, 08dh, 046h, 0eeh, 050h                                                ; 0x0f6f
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0f75 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0aeh, 050h                        ; 0x0f7a
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0f84 st3@ (34,0xf3c) EMITTED
        DB 0ebh, 030h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 08bh, 046h, 00ah, 005h, 044h, 000h; 0x0f89
        DB 0ffh, 076h, 00ch, 050h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 044h, 026h, 0ffh, 05fh; 0x0f97
        DB 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 050h, 016h, 08dh; 0x0fa5
        DB 046h, 0eeh, 050h                                                                  ; 0x0fb3
        CALL   FAR PTR @Op34_11fd$qnv                                                        ; 0x0fb6 st3@ (34,0x11fd) EMITTED
        DB 083h, 0c4h, 006h, 046h, 083h, 0feh, 028h, 07dh, 010h, 066h, 00fh, 0bfh, 0c6h, 0c4h; 0x0fbb
        DB 05eh, 00ah, 066h, 026h, 03bh, 047h, 048h, 00fh, 082h, 024h, 0ffh, 0c7h, 046h, 09ch; 0x0fc9
        DB 006h, 000h, 08bh, 046h, 00ah, 005h, 02ch, 000h, 0ffh, 076h, 00ch, 050h, 016h, 016h; 0x0fd7
        DB 08dh, 046h, 0eeh, 050h, 016h, 0ffh, 076h, 08eh, 0ffh, 076h, 08ch, 08bh, 046h, 00ah; 0x0fe5
        DB 005h, 01ch, 000h, 0ffh, 076h, 00ch, 050h, 016h, 08dh, 046h, 0deh, 050h, 00eh, 0e8h; 0x0ff3
        DB 08eh, 0fbh, 083h, 0c4h, 00ch, 08dh, 046h, 0deh, 050h, 016h, 08dh, 046h, 0ceh, 050h; 0x1001
        DB 00eh, 0e8h, 0edh, 0f9h, 083h, 0c4h, 00ch, 08dh, 046h, 0ceh, 050h, 016h, 08dh, 046h; 0x100f
        DB 0beh, 050h, 00eh, 0e8h, 0ddh, 0f9h, 083h, 0c4h, 00ch, 06ah, 002h, 016h, 08dh, 046h; 0x101d
        DB 0ceh, 050h                                                                        ; 0x102b
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x102d st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h                        ; 0x1032
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x103c st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 09ch, 016h, 000h, 016h, 08dh, 046h, 0beh, 050h, 0ffh; 0x1041
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x104f
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x1054 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 09ch, 01eh, 000h; 0x1059
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0beh, 050h                              ; 0x1067
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1070 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x1075
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x107f st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 09ch, 016h, 000h, 083h, 046h, 0aah, 004h, 083h, 056h; 0x1084
        DB 0ach, 000h, 08bh, 046h, 090h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 05eh, 08dh, 066h; 0x1092
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x10a0

SEG53C  ENDS
        END
