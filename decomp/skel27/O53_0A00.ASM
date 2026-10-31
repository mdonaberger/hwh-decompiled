; O53_0A00.ASM - MAIN16.DLL ord-53 cell [0x0a00,0x0cb2) (690 B of 7383; seg 53 gid 0x11a0, fn [0x0a00,0x0a96) + run [0x0a96,0x0ad2) + fn [0x0ad2,0x0b55) + run [0x0b55,0x0b91) + the 2-fn chain [0x0b91..0x0cb2) (0b91/0c14)).
; Segment md5 0cb2b4dc6133372d06c8371d52c77446. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 41: st2 x7, st2+add x2, st3 x25, st5 x7; far-call sites 0.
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
; WORD SEGDEF (start 0x0a00 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.

        .286

        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op21_1884$qnv:FAR
        EXTRN   @Op4_2908$qnv:FAR
        EXTRN   @Op4_294a$qnv:FAR
        EXTRN   @Op53_13f7$qnv:FAR
        EXTRN   @Op53_1676$qnv:FAR

SEG53C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG53C

        PUBLIC  @Op53_0a96$qnv, @Op53_0aae$qnv, @Op53_0abc$qnv
        PUBLIC  @Op53_0b55$qnv, @Op53_0b6d$qnv, @Op53_0b7b$qnv ; 111-lc54: st5 sidecar target mints (readout 111)

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah; 0x0a00 | st2@ (57,0x38cc) park @0x0a01
        DD      FAR PTR @Op1_4106$qnv    ; 0x0a0e EMITTED (m16tail) -> (1,0x4106)
        DB      0B8h, 0FFh, 0FFh, 0BBh, 0FFh, 0FFh  ; 0x0a12 | 0x0a0e | st5@ (53,0x09e2) park @0x0a16; st2@ (53,0x09b8) park @0x0a13
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0a18 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0a1d
        DB 0eeh, 050h                                                                        ; 0x0a2b
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0a2d st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x0a32
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x0a40
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0a45 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0a4a
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0a55 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0a5a
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0a68
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0a71 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0a76
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0a84
        DB      01Fh, 05Dh, 04Dh, 0CBh  ; 0x0a92
@Op53_0a96$qnv:
        DD      FAR PTR @Op4_2908$qnv    ; 0x0a96 EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0EEh, 0FFh, 000h, 000h  ; 0x0a9a
        DD      FAR PTR @Op4_294a$qnv    ; 0x0aa0 EMITTED (m16tail) -> (4,0x294a)
        DB      094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0aa4
@Op53_0aae$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x0aae EMITTED (m16tail) -> (4,0x294a)
        DB      0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0ab2
@Op53_0abc$qnv:
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0abc | st5@ (53,0x0a96) park @0x0ac8
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0aca | st5@ (53,0x0aae) park @0x0ad0; st2@ (57,0x38cc) park @0x0ad3
        DB      0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 02Eh, 000h, 09Ah  ; 0x0ad8
        DD      FAR PTR @Op1_4106$qnv    ; 0x0ae0 EMITTED (m16tail) -> (1,0x4106)
        DB      0B8h, 0FFh  ; 0x0ae4 | 0x0ad8 | st2@ (53,0x09b8) park @0x0ae5
        DB 0ffh, 0bbh, 0ffh, 0ffh                                                            ; 0x0ae6 | st5@ (53,0x0abc) park @0x0ae8
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0aea st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0aef
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0afd
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0b05 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0b0a
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0b18
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0b26
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0b30 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0b35
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0b43
        DB      01Fh, 05Dh, 04Dh, 0CBh  ; 0x0b51
@Op53_0b55$qnv:
        DD      FAR PTR @Op4_2908$qnv    ; 0x0b55 EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0EEh, 0FFh, 000h, 000h  ; 0x0b59
        DD      FAR PTR @Op4_294a$qnv    ; 0x0b5f EMITTED (m16tail) -> (4,0x294a)
        DB      094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0b63
@Op53_0b6d$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x0b6d EMITTED (m16tail) -> (4,0x294a)
        DB      0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0b71
@Op53_0b7b$qnv:
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0b7b | st5@ (53,0x0b55) park @0x0b87
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0b89 | st2@ (57,0x38cc) park @0x0b92; st5@ (53,0x0b6d) park @0x0b8f
        DB      0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 02Eh, 000h, 09Ah  ; 0x0b97
        DD      FAR PTR @Op1_4106$qnv    ; 0x0b9f EMITTED (m16tail) -> (1,0x4106)
        DB      0B8h, 0FFh  ; 0x0ba3 | st2@ (53,0x09b8) park @0x0ba4
        DB 0ffh, 0bbh, 0ffh, 0ffh                                                            ; 0x0ba5 | st5@ (53,0x0b7b) park @0x0ba7
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0ba9 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0bae
        DB 0eeh, 050h                                                                        ; 0x0bbc
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0bbe st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x0bc3
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0bd1
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0bdf
        DB 0eeh, 050h                                                                        ; 0x0bed
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0bef st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0bf4
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0c02
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0c10 | st2@ (57,0x38cc) park @0x0c15
        DB      033h, 0C0h, 09Ah  ; 0x0c1e
        DD      FAR PTR @Op1_4106$qnv    ; 0x0c21 EMITTED (m16tail) -> (1,0x4106)
        DB      066h, 083h, 07Eh, 006h, 000h, 075h, 014h  ; 0x0c25
        DB      06Ah, 057h, 09Ah  ; 0x0c2c
        DD      FAR PTR @Op1_402a$qnv    ; 0x0c2f EMITTED (m16tail) -> (1,0x402a)
        DB      083h, 0C4h, 002h, 089h, 056h, 008h, 089h  ; 0x0c33
        DB      046h, 006h, 00Bh, 0C2h, 074h, 062h, 09Ah  ; 0x0c3a
        DB      0FFh, 0FFh, 000h, 000h    ; 0x0c41 | st3@ (53,0x13f7) park @0x0c41 (P2: TLINK folds a loc3 fixup at a 9A/EA site when the EXTDEF target is same-seg - no record + image rewrite; the 11:51 boot proof; o53resid)
        DB      066h, 098h, 066h  ; 0x0c45
        DB      050h, 06Ah, 009h, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 09Ah  ; 0x0c48
        DD      FAR PTR @Op21_1884$qnv    ; 0x0c52 EMITTED (m16tail) -> (21,0x1884)
        DB      083h, 0C4h, 00Ah, 0C4h, 05Eh, 006h  ; 0x0c56
        MOV     WORD PTR ES:[BX+2], SEG @Op53_1676$qnv    ; 0x0c5c EMITTED (m16tail) -> (53,0x1676)
        DB      026h, 0C7h  ; 0x0c62
        DB      007h, 07Eh, 016h, 0C4h, 05Eh, 006h  ; 0x0c64
        MOV     WORD PTR ES:[BX+1AH], SEG @Op53_1676$qnv    ; 0x0c6a EMITTED (m16tail) -> (53,0x1676)
        DB      026h, 0C7h  ; 0x0c70
        DB 047h, 018h, 0dah, 016h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h, 006h, 005h; 0x0c72
        DB 044h, 000h, 0ffh, 076h, 008h, 050h                                                ; 0x0c80
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0c86 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 08ah, 046h, 010h, 026h, 088h, 047h, 056h, 0c4h; 0x0c8b
        DB 05eh, 006h, 08bh, 046h, 00eh, 026h, 089h, 047h, 054h, 066h, 036h, 0ffh, 006h, 010h; 0x0c99
        DB 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                  ; 0x0ca7

SEG53C  ENDS
        END
