; O53_0000.ASM - MAIN16.DLL ord-53 cell [0x0000,0x025c) (604 B of 7383; seg 53 gid 0x11a0, head run [0x0000,0x0048) + fn [0x0048,0x00de) + run [0x00de,0x011a) + fn [0x011a,0x019d) + run [0x019d,0x01d9) + fn [0x01d9,0x025c)).
; Segment md5 0cb2b4dc6133372d06c8371d52c77446. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 39: st2 x6, st3 x23, st5 x10; far-call sites 0.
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
; WORD SEGDEF (start 0x0000 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.

        .286

        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op4_2908$qnv:FAR
        EXTRN   @Op4_294a$qnv:FAR

SEG53C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG53C

        PUBLIC  @Op53_0000$qnv, @Op53_000e$qnv, @Op53_001c$qnv, @Op53_002a$qnv
        PUBLIC  @Op53_00de$qnv, @Op53_00f6$qnv, @Op53_0104$qnv, @Op53_019d$qnv
        PUBLIC  @Op53_01b5$qnv, @Op53_01c3$qnv ; 111-lc54: st5 sidecar target mints (readout 111)

@Op53_0000$qnv:
        DD      FAR PTR @Op4_2908$qnv    ; 0x0000 EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0EEh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0004
@Op53_000e$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x000e EMITTED (m16tail) -> (4,0x294a)
        DB      094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0012
@Op53_001c$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x001c EMITTED (m16tail) -> (4,0x294a)
        DB      0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0020
@Op53_002a$qnv:
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x002a | st5@ (53,0x0000) park @0x0036
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h; 0x0038 | st5@ (53,0x000e) park @0x003e
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh; 0x0046 | st2@ (57,0x38cc) park @0x0049; st5@ (53,0x001c) park @0x0046
        DB      000h, 09Ah  ; 0x0054
        DD      FAR PTR @Op1_4106$qnv    ; 0x0056 EMITTED (m16tail) -> (1,0x4106)
        DB      0B8h, 0FFh, 0FFh, 0BBh, 0FFh, 0FFh  ; 0x005a | 0x0054 | st5@ (53,0x002a) park @0x005e; st2@ (53,0x0000) park @0x005b
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0060 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0065
        DB 0eeh, 050h                                                                        ; 0x0073
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0075 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x007a
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x0088
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x008d st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0092
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x009d st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x00a2
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x00b0
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x00b9 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x00be
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x00cc
        DB      01Fh, 05Dh, 04Dh, 0CBh  ; 0x00da
@Op53_00de$qnv:
        DD      FAR PTR @Op4_2908$qnv    ; 0x00de EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0EEh, 0FFh, 000h, 000h  ; 0x00e2
        DD      FAR PTR @Op4_294a$qnv    ; 0x00e8 EMITTED (m16tail) -> (4,0x294a)
        DB      094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x00ec
@Op53_00f6$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x00f6 EMITTED (m16tail) -> (4,0x294a)
        DB      0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x00fa
@Op53_0104$qnv:
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0104 | st5@ (53,0x00de) park @0x0110
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0112 | st2@ (57,0x38cc) park @0x011b; st5@ (53,0x00f6) park @0x0118
        DB      0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 02Eh, 000h, 09Ah  ; 0x0120
        DD      FAR PTR @Op1_4106$qnv    ; 0x0128 EMITTED (m16tail) -> (1,0x4106)
        DB      0B8h, 0FFh  ; 0x012c | 0x0120 | st2@ (53,0x0000) park @0x012d
        DB 0ffh, 0bbh, 0ffh, 0ffh                                                            ; 0x012e | st5@ (53,0x0104) park @0x0130
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0132 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0137
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0145
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x014d st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0152
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0160
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x016e
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0178 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x017d
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x018b
        DB      01Fh, 05Dh, 04Dh, 0CBh  ; 0x0199
@Op53_019d$qnv:
        DD      FAR PTR @Op4_2908$qnv    ; 0x019d EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0EEh, 0FFh, 000h, 000h  ; 0x01a1
        DD      FAR PTR @Op4_294a$qnv    ; 0x01a7 EMITTED (m16tail) -> (4,0x294a)
        DB      094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x01ab
@Op53_01b5$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x01b5 EMITTED (m16tail) -> (4,0x294a)
        DB      0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x01b9
@Op53_01c3$qnv:
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x01c3 | st5@ (53,0x019d) park @0x01cf
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x01d1 | st2@ (57,0x38cc) park @0x01da; st5@ (53,0x01b5) park @0x01d7
        DB      0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 02Eh, 000h, 09Ah  ; 0x01df
        DD      FAR PTR @Op1_4106$qnv    ; 0x01e7 EMITTED (m16tail) -> (1,0x4106)
        DB      0B8h, 0FFh  ; 0x01eb | st2@ (53,0x0000) park @0x01ec
        DB 0ffh, 0bbh, 0ffh, 0ffh                                                            ; 0x01ed | st5@ (53,0x01c3) park @0x01ef
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x01f1 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x01f6
        DB 0eeh, 050h                                                                        ; 0x0204
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0206 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x020b
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0219
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0227
        DB 0eeh, 050h                                                                        ; 0x0235
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0237 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x023c
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x024a
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0258

SEG53C  ENDS
        END
