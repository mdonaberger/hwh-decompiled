; O53_19B9.ASM - MAIN16.DLL ord-53 cell [0x19b9,0x1cd7) (798 B of 7383; seg 53 gid 0x11a0, fn [0x19b9,0x1a12) + run [0x1a12,0x1a2e) + fn [0x1a2e,0x1b08) + run [0x1b08,0x1b51) + fn [0x1b51,0x1b66) + run [0x1b66,0x1b8c) + fn [0x1b8c,0x1cb1) + the 38-B tail run [0x1cb1,0x1cd7)).
; Segment md5 0cb2b4dc6133372d06c8371d52c77446. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 43: st2 x6, st2+add x1, st3 x32, st5 x4; far-call sites 0.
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
; BYTE SEGDEF (start 0x19b9 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=4, data=0, record-demand asserted):
;   @Op53_19b9$qnv@0x19b9, @Op53_1a2e$qnv@0x1a2e, @Op53_1b51$qnv@0x1b51
;   @Op53_1b8c$qnv@0x1b8c


        .286

        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op34_1790$qnv:FAR
        EXTRN   @Op43_08ce$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op7_0303$qnv:FAR
        EXTRN   @Op7_03ae$qnv:FAR
        EXTRN   @Op7_04db$qnv:FAR
        EXTRN   @Op7_0520$qnv:FAR
        EXTRN   @Op7_0635$qnv:FAR
        EXTRN   @Op7_06ab$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_16ef$qnv:FAR
        EXTRN   @Op42_3205$qnv:FAR
        EXTRN   @Op42_3df9$qnv:FAR
        EXTRN   @Op4_2908$qnv:FAR

SEG53C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG53C

        PUBLIC  @Op53_1a12$qnv, @Op53_1a20$qnv, @Op53_1b66$qnv, @Op53_1b7e$qnv ; 111-lc54: st5 sidecar target mints (readout 111)

        PUBLIC  @Op53_19b9$qnv, @Op53_1a2e$qnv, @Op53_1b51$qnv, @Op53_1b8c$qnv
        PUBLIC  @Op53_1cbb$qnv ; 104-g2record53: the Q4 0x1990 s2b SEG target

@Op53_19b9$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x19b9 | st2@ (57,0x3cfc) park @0x19ba | 0x19c7
        DD      FAR PTR @Op1_4106$qnv    ; 0x19c6 EMITTED (m16tail) -> (1,0x4106)
        DB      056h, 08Bh, 076h, 00Ah, 066h, 036h, 0FFh, 00Eh, 010h, 000h, 066h  ; 0x19ca
        DB 083h, 07eh, 006h, 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h; 0x19d5 | st2@ (53,0x1cbb) park @0x19e2 | L-A CLOSED 108: same-mod SEG renders fd14-T4 tgtB=0x19b9 cell base (RECPRB errexit 0x16d6 -> tgt=1:16aa contrib base) != iso 1cbb -> form-mismatch
        DB 000h, 026h, 0c7h, 007h, 0c3h, 01ch, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x19e3
        CALL   FAR PTR @Op7_0303$qnv                                                         ; 0x19f1 st3@ (7,0x303) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x19f6
        DB      006h, 09Ah  ; 0x1a04
        DD      FAR PTR @Op1_3f8a$qnv    ; 0x1a06 EMITTED (m16tail) -> (1,0x3f8a)
        DB      083h, 0C4h, 004h, 05Eh, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x1a0a
@Op53_1a12$qnv:
        DD      FAR PTR @Op4_2908$qnv    ; 0x1a12 EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0EEh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x1a16
@Op53_1a20$qnv:
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1a20
@Op53_1a2e$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03ch, 000h, 09ah; 0x1a2e | st2@ (57,0x3cfc) park @0x1a2f
        DD      FAR PTR @Op1_4106$qnv    ; 0x1a3c EMITTED (m16tail) -> (1,0x4106)
        DB      056h, 0B8h, 0FFh, 0FFh, 0BBh, 0FFh, 0FFh  ; 0x1a40 | 0x1a3c | st2@ (53,0x16ea) park @0x1a42; st5@ (53,0x1a20) park @0x1a45
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1a47 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 066h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h      ; 0x1a4c
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1a59 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 01eh, 04ch, 04fh, 026h, 08bh, 047h, 014h, 03dh, 001h, 000h; 0x1a5e
        DB 074h, 05ah, 03dh, 002h, 000h, 074h, 003h, 0e9h, 084h, 000h, 0ffh, 036h, 052h, 04fh; 0x1a6c
        DB      0FFh, 036h, 050h, 04Fh, 09Ah  ; 0x1a7a
        DD      FAR PTR @Op42_3df9$qnv    ; 0x1a7f EMITTED (m16tail) -> (42,0x3df9)
        DB      083h, 0C4h, 004h, 089h, 056h  ; 0x1a83
        DB 0c8h, 089h, 046h, 0c6h, 066h, 083h, 07eh, 0c6h, 000h, 074h, 030h, 08bh, 046h, 0c8h; 0x1a88
        DB 08bh, 056h, 0c6h, 083h, 0c2h, 044h, 089h, 046h, 0c4h, 089h, 056h, 0c2h, 0c4h, 05eh; 0x1a96
        DB 0c2h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 016h, 08dh, 046h, 0eeh, 050h; 0x1aa4
        CALL   FAR PTR @Op34_10a6$qnv                                                        ; 0x1ab2 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 0c6h, 026h, 08bh, 077h, 054h, 0ebh, 003h, 0beh, 004h; 0x1ab7
        DB 000h, 0ebh, 034h, 0a1h, 08eh, 02ch, 08bh, 016h, 08ch, 02ch, 083h, 0c2h, 01ch, 089h; 0x1ac5
        DB 046h, 0ceh, 089h, 056h, 0cch, 0c4h, 05eh, 0cch, 026h, 0ffh, 077h, 00ah, 026h, 0ffh; 0x1ad3
        DB 077h, 008h, 016h, 08dh, 046h, 0eeh, 050h                                          ; 0x1ae1
        CALL   FAR PTR @Op34_10a6$qnv                                                        ; 0x1ae8 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 01eh, 08ch, 02ch, 026h, 08bh, 077h, 02ch, 0ebh, 002h, 0ebh; 0x1aed
        DB 000h, 08bh, 0c6h, 099h, 02bh, 0c2h, 0d1h, 0f8h, 089h, 046h, 0cah, 016h, 08dh, 046h; 0x1afb
        DB 0eeh, 050h, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                        ; 0x1b09
        CALL   FAR PTR @Op7_04db$qnv                                                         ; 0x1b13 st3@ (7,0x4db) EMITTED
        DB 083h, 0c4h, 00ah, 0ffh, 076h, 0cah, 06ah, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x1b18
        CALL   FAR PTR @Op7_0520$qnv                                                         ; 0x1b26 st3@ (7,0x520) EMITTED
        DB 083h, 0c4h, 008h, 0b8h, 001h, 000h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h; 0x1b2b
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1b39 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05eh, 08dh, 066h; 0x1b3e
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x1b4c
@Op53_1b51$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x1b51 | st2@ (57,0x3cfc) park @0x1b52
        DB      09Ah  ; 0x1b5d
        DD      FAR PTR @Op1_4106$qnv    ; 0x1b5e EMITTED (m16tail) -> (1,0x4106)
        DB      01Fh, 05Dh, 04Dh, 0CBh  ; 0x1b62
@Op53_1b66$qnv:
        DD      FAR PTR @Op4_2908$qnv    ; 0x1b66 EMITTED (m16tail) -> (4,0x2908)
        DB      004h  ; 0x1b6a
        DB      000h, 0EEh, 0FFh, 000h, 000h  ; 0x1b6b
        DD      FAR PTR @Op4_2908$qnv    ; 0x1b70 EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0DEh, 0FFh, 000h  ; 0x1b74
        DB 000h, 000h, 000h, 000h, 000h; 0x1b79
@Op53_1b7e$qnv:
        DB 000h, 000h, 000h, 000h, 0c0h, 0ffh, 000h, 000h, 005h; 0x1b7e
        DB 000h, 000h, 000h, 0ffh, 0ffh                                                      ; 0x1b87
@Op53_1b8c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03eh, 000h, 09ah; 0x1b8c | st2@ (57,0x3cfc) park @0x1b8d
        DD      FAR PTR @Op1_4106$qnv    ; 0x1b9a EMITTED (m16tail) -> (1,0x4106)
        DB      056h, 0B8h, 0FFh, 0FFh, 0BBh, 0FFh, 0FFh  ; 0x1b9e | 0x1b9a | st2@ (53,0x16ea) park @0x1ba0; st5@ (53,0x1b7e) park @0x1ba3
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1ba5 st3@ (55,0x0) EMITTED
        DB 0beh, 004h, 000h, 0c7h, 046h, 0cch, 006h, 000h, 06ah, 003h, 0ffh, 076h, 008h, 0ffh; 0x1baa
        DB 076h, 006h, 016h, 08dh, 046h, 0eeh, 050h                                          ; 0x1bb8
        CALL   FAR PTR @Op7_0635$qnv                                                         ; 0x1bbf st3@ (7,0x635) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 06ah, 000h, 016h, 08dh, 046h, 0deh, 050h                  ; 0x1bc4
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1bcf st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0deh, 050h, 06ah, 00ah, 016h, 08dh, 046h, 0eeh; 0x1bd4
        DB 050h                                                                              ; 0x1be2
        CALL   FAR PTR @Op34_1790$qnv                                                        ; 0x1be3 st3@ (34,0x1790) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 083h, 07eh, 0f2h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh; 0x1be8
        DB 002h, 033h, 0c0h, 00ah, 0c0h, 00fh, 085h, 085h, 000h, 06ah, 001h, 06ah, 004h, 0ffh; 0x1bf6
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x1c04
        CALL   FAR PTR @Op7_06ab$qnv                                                         ; 0x1c09 st3@ (7,0x6ab) EMITTED
        DB 083h, 0c4h, 008h, 048h, 08bh, 0d8h, 083h, 0fbh, 004h, 077h, 020h, 003h, 0dbh, 02eh; 0x1c0e
        DB 0ffh, 0a7h, 0b1h, 01ch, 0beh, 002h, 000h, 0ebh, 019h, 0beh, 004h, 000h, 0ebh, 014h; 0x1c1c
        DB 0beh, 006h, 000h, 0ebh, 00fh, 0beh, 008h, 000h, 0ebh, 00ah, 0beh, 00ah, 000h, 0ebh; 0x1c2a
        DB 005h, 0beh, 004h, 000h, 0ebh, 000h, 0c4h, 01eh, 04ch, 04fh, 026h, 08bh, 047h, 014h; 0x1c38
        DB 03dh, 001h, 000h, 074h, 01fh, 03dh, 002h, 000h, 074h, 002h, 0ebh, 030h, 056h, 016h; 0x1c46
        DB      08Dh, 046h, 0EEh, 050h, 0FFh, 036h, 052h, 04Fh, 0FFh, 036h, 050h, 04Fh, 09Ah  ; 0x1c54 | 0x1c62
        DD      FAR PTR @Op42_3205$qnv    ; 0x1c61 EMITTED (m16tail) -> (42,0x3205)
        DB      083h, 0C4h, 00Ah, 0EBh, 01Ah, 056h, 016h, 08Dh, 046h, 0EEh, 050h  ; 0x1c65
        DB 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh                                    ; 0x1c70
        CALL   FAR PTR @Op43_08ce$qnv                                                        ; 0x1c78 st3@ (43,0x8ce) EMITTED
        DB 083h, 0c4h, 00ah, 0ebh, 002h, 0ebh, 000h, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h; 0x1c7d
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1c8b st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x1c90
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1c9a st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 0c0h, 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h, 0feh; 0x1c9f
        DB 01fh, 05dh, 04dh, 0cbh, 020h, 01ch, 025h, 01ch, 02ah, 01ch, 02fh, 01ch, 034h, 01ch; 0x1cad
@Op53_1cbb$qnv:
        DD      FAR PTR @Op29_16ef$qnv    ; 0x1cbb EMITTED (m16tail) -> (29,0x16ef)
        DB      000h, 000h, 000h, 000h  ; 0x1cbf
        DD     FAR PTR @Op53_19b9$qnv                                                        ; 0x1cc3 st3@ (53,0x19b9) EMITTED
        DD     FAR PTR @Op53_1a2e$qnv                                                        ; 0x1cc7 st3@ (53,0x1a2e) EMITTED
        DD     FAR PTR @Op53_1b51$qnv                                                        ; 0x1ccb st3@ (53,0x1b51) EMITTED
        DD     FAR PTR @Op7_03ae$qnv                                                         ; 0x1ccf st3@ (7,0x3ae) EMITTED
        DD     FAR PTR @Op53_1b8c$qnv                                                        ; 0x1cd3 st3@ (53,0x1b8c) EMITTED

SEG53C  ENDS
        END
