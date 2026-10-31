; O34_0F3C.ASM - MAIN16.DLL ord-34 cell [0x0f3c,0x10e3) (423 B of 7659; seg 34 gid 0x1108, fn [0x0f3c,0x0fa8) + fn [0x0fa8,0x105a) + fn [0x105a,0x1094) + fn [0x10a6,0x10e3) + run [0x1094,0x10a6)).
; Segment md5 c0cfcdfd1814d7f22e10398efc2b0c8f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x4, st2+add x2, st3 x12; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op34_0f3c$qnv@0x0f3c, @Op34_0fa8$qnv@0x0fa8.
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
; WORD SEGDEF (start 0x0f3c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op34_105a$qnv@0x105a, @Op34_10a6$qnv@0x10a6
; MINTS 092-mintall16 (fn=0, data=6; the 114-name carrier-vacate mint, iso-true):
;   @EntryRelease$qnvus@0x0 (iso-true 0022:0f3c)
;   @EntryInit10$qnvt1@0x6c (iso-true 0022:0fa8)
;   @RefArrayAppend$qusususus@0x6c (iso-true 0022:0fa8)
;   @EntryAdopt$qnvt1@0x16a (iso-true 0022:10a6)
;   @ListAppendStr$qnvl@0x16a (iso-true 0022:10a6)
;   @ListAppendStr$qnvt1@0x16a (iso-true 0022:10a6)


        .286

        EXTRN   @Op1_0f26$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_3fa4$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR

        PUBLIC  _O34_0f3c
        PUBLIC  _O34_0fa8
        PUBLIC  _O34_10a6
SEG34C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG34C

        PUBLIC  @Op34_0f3c$qnv
        PUBLIC  @Op34_0fa8$qnv
        PUBLIC  @Op34_105a$qnv, @Op34_10a6$qnv
        PUBLIC  @EntryRelease$qnvus
        PUBLIC  @EntryInit10$qnvt1
        PUBLIC  @RefArrayAppend$qusususus
        PUBLIC  @EntryAdopt$qnvt1
        PUBLIC  @ListAppendStr$qnvl
        PUBLIC  @ListAppendStr$qnvt1

@Op34_0f3c$qnv:
_O34_0f3c:
@EntryRelease$qnvus:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h  ; 0x0f3c | 0x0f3c | st2@ (57,0x2398) park @0x0f3d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f48 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0f4d
        DB 000h, 074h, 045h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0f5b | st2@ (34,0x1ddb) park @0x0f65
        DB 007h, 0e3h, 01dh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x0f69
        CALL   FAR PTR @Op1_3fa4$qnv                                                         ; 0x0f77 st3@ (1,0x3fa4) EMITTED
        DB 083h, 0c4h, 004h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x0f7c | st3@ (51,0x0058) park @0x0f88
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x0f8a
        DB 0ffh, 076h, 006h                                                                  ; 0x0f98
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0f9b st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0fa0
@Op34_0fa8$qnv:
_O34_0fa8:
@RefArrayAppend$qusususus:
@EntryInit10$qnvt1:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h  ; 0x0fa8 | 0x0fa8 | st2@ (57,0x2398) park @0x0fa9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0fb4 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x0fb9
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0fc2 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 076h, 0ffh; 0x0fc7
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x0fd5 | st3@ (51,0x0000) park @0x0fdb
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0e3h, 01dh, 0c4h; 0x0fe3 | st2@ (34,0x1ddb) park @0x0fe9
        DB 05eh, 00ah, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h; 0x0ff1
        DB 004h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 040h, 0c4h, 05eh, 006h; 0x0fff
        DB 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch            ; 0x100d
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x1019 st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h; 0x101e
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 05eh, 006h; 0x102c
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h                                    ; 0x103a
        CALL   FAR PTR @Op1_0f26$qnv                                                         ; 0x1042 st3@ (1,0xf26) EMITTED
        DB 083h, 0c4h, 008h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x1047
        DB 006h, 01fh, 05dh, 04dh, 0cbh                                                     ; 0x1055
@Op34_105a$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh                             ; 0x105a | st2@ (57,0x2398) park @0x105b
        DB 0d8h, 033h, 0c0h                                                                  ; 0x1063
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1066 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 00ah, 0ffh, 074h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h; 0x106b
        DB 004h, 066h, 03bh, 046h, 00ah, 077h, 014h, 01eh, 068h, 098h, 023h                  ; 0x1079
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x1084 st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h; 0x1089
        DB 026h, 08bh, 057h, 00ah, 026h, 08bh, 047h, 008h, 003h, 046h, 00ah, 01fh, 05dh, 04dh; 0x1097
        DB 0cbh                                                                             ; 0x10a5
@Op34_10a6$qnv:
_O34_10a6:
@ListAppendStr$qnvt1:
@ListAppendStr$qnvl:
@EntryAdopt$qnvt1:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 004h, 000h  ; 0x10a6 | 0x10a6 | st2@ (57,0x2398) park @0x10a7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x10b3 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 00ah, 000h, 075h, 024h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h; 0x10b8
        DB 004h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0c6h; 0x10c6
        DB 007h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh; 0x10d4
        DB 0cbh                                                                              ; 0x10e2

SEG34C  ENDS
        END
