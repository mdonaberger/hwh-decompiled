; O34_0ACD.ASM - MAIN16.DLL ord-34 cell [0x0acd,0x0d00) (563 B of 7659; seg 34 gid 0x1108, fn [0x0b3f,0x0b8c) + fn [0x0b8c,0x0bd9) + fn [0x0c2e,0x0cc4) + head run [0x0acd,0x0b3f) + run [0x0bd9,0x0c2e) + tail run [0x0cc4,0x0d00) - BYTE at the odd seam).
; Segment md5 c0cfcdfd1814d7f22e10398efc2b0c8f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 29: st2 x4, st3 x19, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG34C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG34C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0acd ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op16_0a3e$qnv:FAR
        EXTRN   @Op34_0356$qnv:FAR

SEG34C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG34C
        PUBLIC  @Op34_0bd9$qnv

        DB 0c8h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x0acd
        DB 09fh, 07ch, 001h, 083h, 0c4h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh; 0x0adb | st3@ (34,0x1668) park @0x0ae7
        DB 000h, 000h, 083h, 0c4h, 004h, 0c7h, 046h, 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh; 0x0ae9
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x0af7 | st3@ (34,0x0fa8) park @0x0aff
        DB 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h; 0x0b05
        DB 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x0b13 | st3@ (34,0x0f3c) park @0x0b1b
        DB 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h; 0x0b21
        DB 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh; 0x0b2f
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h; 0x0b3d | st2@ (57,0x2396) park @0x0b40
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b4b st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 001h, 047h, 012h, 0c4h, 05eh, 006h, 08bh; 0x0b50
        DB 046h, 00ch, 026h, 001h, 047h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 0c4h; 0x0b5e
        DB 05eh, 006h, 026h, 0ffh, 077h, 012h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h; 0x0b6c
        DB 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 044h, 083h, 0c4h, 008h; 0x0b7a
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0b88 | st2@ (57,0x2396) park @0x0b8d
        DB 033h, 0c0h                                                                        ; 0x0b96
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b98 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 012h, 0c4h, 05eh, 006h, 08bh; 0x0b9d
        DB 046h, 00ch, 026h, 089h, 047h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 0c4h; 0x0bab
        DB 05eh, 006h, 026h, 0ffh, 077h, 012h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h; 0x0bb9
        DB 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 044h, 083h, 0c4h, 008h; 0x0bc7
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x0bd5
; MINTS Tq3Ledger16 (readout 028): @Op34_0bd9$qnv - the additive home at
; the standing DD row start (zero image bytes, the 104 sec-2 class).
@Op34_0bd9$qnv:
        DD     FAR PTR @Op16_0a3e$qnv                                                       ; 0x0bd9 st3@ (16,0xa3e) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x0bdd | st3@ (4,0x2908) park @0x0be6
        DD     FAR PTR @Op34_0356$qnv                                                       ; 0x0be1 st3@ (34,0x356) EMITTED
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x0be5 | st3@ (4,0x2908) park @0x0be6
        DB 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0bf3 | st3@ (4,0x294a) park @0x0bf4
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c01 | st3@ (4,0x294a) park @0x0c02
        DB 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh; 0x0c0f | st5@ (34,0x0be6) park @0x0c1c
        DB 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h; 0x0c1d | st5@ (34,0x0bf4) park @0x0c24
        DB 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h; 0x0c2b | st2@ (57,0x2398) park @0x0c2f; st5@ (34,0x0c02) park @0x0c2c
        DB 02eh, 000h                                                                       ; 0x0c39 | st5@ (34,0x0c10) park @0x0c44; st2@ (34,0x0be6) park @0x0c41
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c3b st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0c40 | st5@ (34,0x0c10) park @0x0c44; st2@ (34,0x0be6) park @0x0c41
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0c46 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0c4b
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh; 0x0c59 | st3@ (34,0x0fa8) park @0x0c5c
        DB 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh; 0x0c67 | st3@ (34,0x1486) park @0x0c74
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x0c75
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h; 0x0c83 | st3@ (34,0x0fa8) park @0x0c84
        DB 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h; 0x0c91
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h; 0x0c9f | st3@ (34,0x0f3c) park @0x0ca0
        DB 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h; 0x0cad
        DB 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h; 0x0cbb | st3@ (4,0x2908) park @0x0cc4
        DB 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h; 0x0cc9 | st3@ (4,0x294a) park @0x0cce
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h; 0x0cd7 | st3@ (4,0x294a) park @0x0cdc
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h; 0x0ce5
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh      ; 0x0cf3 | st5@ (34,0x0cc4) park @0x0cf6; st5@ (34,0x0cdc) park @0x0cfe

SEG34C  ENDS
        END
