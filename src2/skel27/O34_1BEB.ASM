; O34_1BEB.ASM - MAIN16.DLL ord-34 cell [0x1beb,0x1deb) (512 B of 7659; seg 34 gid 0x1108, fn [0x1c0f,0x1d4e) + fn [0x1d6a,0x1dc5) + head run [0x1beb,0x1c0f) + run [0x1d4e,0x1d6a) + tail run [0x1dc5,0x1deb) - BYTE at the odd seam, segment total 7659 odd).
; Segment md5 c0cfcdfd1814d7f22e10398efc2b0c8f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 22: st2 x4, st3 x14, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG34C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG34C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1beb ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 004-st3-mint (fn=2, data=1, record-demand asserted):
;   @Op34_1c0f$qnv@0x1c0f, @Op34_1d6a$qnv@0x1d6a, @Op34_1dc5$qnv@0x1dc5
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @DynListFetch$qnv@0x24 (iso-true 0022:1c0f)


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1963$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op10_12cd$qnv:FAR
        EXTRN   @Op34_105a$qnv:FAR

SEG34C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG34C

        PUBLIC  @Op34_1c0f$qnv, @Op34_1d6a$qnv, @Op34_1dc5$qnv, _O34_1c0f
        PUBLIC  @DynListFetch$qnv

        DB 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x1beb | st3@ (4,0x294a) park @0x1beb
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1bf9
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh                                   ; 0x1c07
@Op34_1c0f$qnv:
_O34_1c0f:
@DynListFetch$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x1c0f | st2@ (57,0x2398) park @0x1c10; st5@ (34,0x1beb) park @0x1c0d
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ch, 000h                                          ; 0x1c15 | st2@ (34,0x0be6) park @0x1c22
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1c1c st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1c21 | st2@ (34,0x0be6) park @0x1c22; st5@ (34,0x1bf9) park @0x1c25
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1c27 st3@ (55,0x0) EMITTED
        DB 06ah, 010h                                                                        ; 0x1c2c
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1c2e st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 028h, 0c7h; 0x1c33
        DB 046h, 0e8h, 00eh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 004h, 0ffh, 076h; 0x1c41
        DB 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 075h, 0f6h, 083h, 0c4h, 008h, 066h, 036h, 083h; 0x1c4f
        DB 02eh, 010h, 000h, 004h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch; 0x1c5d
        DB 08bh, 046h, 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 0c7h, 046h, 0d4h, 000h; 0x1c6b
        DB 000h, 000h, 000h, 0e9h, 097h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 003h; 0x1c79
        DB 05eh, 0d4h, 026h, 08ah, 007h, 088h, 046h, 0d3h, 08ah, 046h, 0d3h, 098h, 03dh, 05ch; 0x1c87
        DB 000h, 075h, 069h, 066h, 0ffh, 046h, 0d4h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h; 0x1c95
        DB 003h, 05eh, 0d4h, 026h, 08ah, 007h, 088h, 046h, 0d3h, 08ah, 046h, 0d3h, 098h, 03dh; 0x1ca3
        DB 073h, 000h, 075h, 006h, 0c6h, 046h, 0d3h, 020h, 0ebh, 046h, 08ah, 046h, 0d3h, 098h; 0x1cb1
        DB 03dh, 074h, 000h, 075h, 006h, 0c6h, 046h, 0d3h, 009h, 0ebh, 037h, 08ah, 046h, 0d3h; 0x1cbf
        DB 098h, 03dh, 072h, 000h, 075h, 006h, 0c6h, 046h, 0d3h, 00dh, 0ebh, 028h, 08ah, 046h; 0x1ccd
        DB 0d3h, 098h, 03dh, 05ch, 000h, 075h, 006h, 0c6h, 046h, 0d3h, 05ch, 0ebh, 019h, 08ah; 0x1cdb
        DB 046h, 0d3h, 098h, 03dh, 030h, 000h, 075h, 004h, 0ebh, 033h, 0ebh, 00ch, 01eh, 068h; 0x1ce9
        DB 0cdh, 023h                                                                        ; 0x1cf7
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x1cf9 st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 08ah, 046h, 0d3h, 050h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 00eh; 0x1cfe
        DB 0e8h, 072h, 0feh, 083h, 0c4h, 006h, 066h, 0ffh, 046h, 0d4h, 0c4h, 05eh, 006h, 066h; 0x1d0c
        DB 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0d4h, 00fh, 087h, 059h, 0ffh, 0c4h, 05eh; 0x1d1a
        DB 0d8h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h                             ; 0x1d28
        CALL   FAR PTR @Op10_12cd$qnv                                                       ; 0x1d31 st3@ (10,0x12cd) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 056h, 0dah, 08bh, 046h, 0d8h, 08bh, 05eh, 0dch, 036h, 089h; 0x1d36
        DB 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                       ; 0x1d44
        DD     FAR PTR @Op34_1dc5$qnv                                                       ; 0x1d4e st3@ (34,0x1dc5) EMITTED
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1d52
        DB 0e0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh                       ; 0x1d60
@Op34_1d6a$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h                                                           ; 0x1d6a | st2@ (57,0x2398) park @0x1d6b; st5@ (34,0x1d4e) park @0x1d68
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01eh, 000h                              ; 0x1d6e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1d77 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1d7c | st5@ (34,0x1d5c) park @0x1d80; st2@ (34,0x0be6) park @0x1d7d
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1d82 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0ech, 006h, 000h, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh; 0x1d87
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x1d95 | st3@ (33,0x12a8) park @0x1da1
        DB 000h, 000h, 083h, 0c4h, 010h, 08bh, 056h, 008h, 08bh, 046h, 006h, 083h, 046h, 0fah; 0x1da3
        DB 004h, 083h, 056h, 0fch, 000h, 08bh, 05eh, 0e0h, 036h, 089h, 01eh, 014h, 000h, 08dh; 0x1db1
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                               ; 0x1dbf
@Op34_1dc5$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh                                   ; 0x1dc5 | st3@ (8,0x1b7b) park @0x1dcb
        DB 000h, 000h, 053h, 075h, 062h, 053h, 074h, 072h, 069h, 06eh, 067h, 020h, 02ah, 000h; 0x1dcd
; MINTS Tq3Ledger16 (readout 028): @Op34_1ddb$qnv - the additive home at
; the standing DB row start (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op34_1ddb$qnv
@Op34_1ddb$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                                    ; 0x1ddb | st3@ (4,0x2908) park @0x1ddb
        DD     FAR PTR @Op34_0f3c$qnv                                                        ; 0x1de3 st3@ (34,0xf3c) EMITTED
        DD     FAR PTR @Op34_105a$qnv                                                       ; 0x1de7 st3@ (34,0x105a) EMITTED

SEG34C  ENDS
        END
