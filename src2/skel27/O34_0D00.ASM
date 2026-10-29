; O34_0D00.ASM - MAIN16.DLL ord-34 cell [0x0d00,0x0f3c) (572 B of 7659; seg 34 gid 0x1108, fn [0x0d00,0x0d83) + fn [0x0dbf,0x0e42) + fn [0x0e42,0x0f3c) + run [0x0d83,0x0dbf)).
; Segment md5 c0cfcdfd1814d7f22e10398efc2b0c8f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 28: st2 x5, st2+add x1, st3 x18, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op34_0e42$qnv@0x0e42.
; MINTS (the landed-EMITTED law; the O10_14DF/O5_0000/
; O7_12DC precedents): landed cells carry 69 real CALL FAR
; PTR rows into this segment -- @Op34_0e42$qnv EXTRN'd x7
; (O5_0000, O22_0000, O43_0000 + the ord-24 T-cells),
; @Op34_0f3c$qnv x9, @Op34_0fa8$qnv x7, @Op34_1486$qnv x8,
; and @Op34_1a28$qnvt1 x1 (seg-1 spine TU1724 @0x183b/
; 0x1853).  All five bind today to the inert EXT27A/
; EXT27AV scaffold publics; the landing MINTS the real
; offset-pinned PUBLICs at those exact offsets (exact
; scaffold spellings; all five fn starts, generator-
; asserted); the five scaffold trios retire at wiring
; (EXT27AV.ASM link-A round, name-matched; EXT27A stays
; link-B-only) -- duplicate-public fatal otherwise.  The
; other 1,288 cross-segment inbound records (of 1,357;
; 69 live-emitted, 365 parked at source) are parked-debt
; / not-yet-landed (G2 ledger, zero demand today).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG34C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG34C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0d00 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @TextListInit$qnvt1@0x142 (iso-true 0022:0e42)

        .286

        EXTRN   @Op1_0f26$qnv:FAR
        EXTRN   @Op1_0f52$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

        PUBLIC  _O34_0e42
SEG34C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG34C

        PUBLIC  @Op34_0e42$qnv
        PUBLIC  @TextListInit$qnvt1

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x0d00 | st2@ (57,0x2398) park @0x0d01
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d0d st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0d12 | st5@ (34,0x0cea) park @0x0d16; st2@ (34,0x0be6) park @0x0d13
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0d18 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0d1d
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x0d2b | st3@ (34,0x0e42) park @0x0d34
        DB 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h, 0feh; 0x0d39
        DB 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h; 0x0d47
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x0d55 | st3@ (34,0x0f3c) park @0x0d5f
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0d63
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0d71
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0d7f | st3@ (4,0x2908) park @0x0d83
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0d8d | st3@ (4,0x294a) park @0x0d8d
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0d9b | st3@ (4,0x294a) park @0x0d9b
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0da9 | st5@ (34,0x0d83) park @0x0db5
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0db7 | st2@ (57,0x2398) park @0x0dc0; st5@ (34,0x0d9b) park @0x0dbd
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0dc5 | st2@ (34,0x0be6) park @0x0dd2
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0dcc st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0dd1 | st5@ (34,0x0da9) park @0x0dd5; st2@ (34,0x0be6) park @0x0dd2
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0dd7 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0ddc
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h; 0x0dea | st3@ (34,0x0e42) park @0x0ded
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh; 0x0df8
        DB 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h; 0x0e06
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x0e14 | st3@ (34,0x0f3c) park @0x0e1e
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0e22
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0e30
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0e3e
@Op34_0e42$qnv:
_O34_0e42:
@TextListInit$qnvt1:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h  ; 0x0e42 | 0x0e42 | st2@ (57,0x2398) park @0x0e43
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e4e st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 010h                              ; 0x0e53
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0e5c st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0bch; 0x0e61
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x0e6f | st3@ (51,0x0000) park @0x0e77
        DB 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0e3h; 0x0e7d | st2@ (34,0x1ddb) park @0x0e85
        DB 01dh, 066h, 083h, 07eh, 00ah, 000h, 074h, 061h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah; 0x0e8b
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x0e99 st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h; 0x0e9e
        DB 004h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 040h, 0c4h, 05eh, 006h; 0x0eac
        DB 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch            ; 0x0eba
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x0ec6 st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h; 0x0ecb
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h; 0x0ed9
        DB 0ffh, 077h, 008h                                                                  ; 0x0ee7
        CALL   FAR PTR @Op1_0f26$qnv                                                         ; 0x0eea st3@ (1,0xf26) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 038h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 004h, 000h; 0x0eef
        DB 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 00ch, 001h, 000h, 000h; 0x0efd
        DB 000h, 06ah, 001h                                                                  ; 0x0f0b
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x0f0e st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h; 0x0f13
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0c6h, 007h, 000h, 066h, 036h, 0ffh; 0x0f21
        DB 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh      ; 0x0f2f

SEG34C  ENDS
        END
