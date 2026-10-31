; O52_195B.ASM - MAIN16.DLL ord-52 cell [0x195b,0x1a25) (202 B of 6693; seg 52 gid 0x1198, fns [0x195b,0x19b4)/[0x19b4,0x19e5) + tail run [0x19e5,0x1a25) - BYTE at the odd seam, segment total 6693 odd).
; Segment md5 98cdf2aee0256818e57b678eceea9484. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x2, st2+add x1, st3 x15; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG52C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG52C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x195b ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op52_195b$qnv@0x195b, @Op52_19b4$qnv@0x19b4


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op52_145d$qnv:FAR
        EXTRN   @Op52_14b6$qnv:FAR
        EXTRN   @Op52_1550$qnv:FAR
        EXTRN   @Op52_15a9$qnv:FAR
        EXTRN   @Op52_1662$qnv:FAR
        EXTRN   @Op52_16bb$qnv:FAR

SEG52C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG52C

        PUBLIC  @Op52_195b$qnv, @Op52_19b4$qnv

@Op52_195b$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x195b | st2@ (57,0x3820) park @0x195c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1967 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x196c
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x197a | st2@ (52,0x19e5) park @0x1984
        DB 007h, 0edh, 019h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h; 0x1988
        DB 08dh, 0e9h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x1996
        DB 0ffh, 076h, 006h                                                                  ; 0x19a4
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x19a7 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x19ac
@Op52_19b4$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x19b4 | st2@ (57,0x3820) park @0x19b5
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x19ba
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x19c0 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch, 0c4h, 05eh, 006h; 0x19c5
        DB 026h, 0c4h, 05fh, 00ch, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 044h, 083h, 0c4h, 004h; 0x19d3
; MINTS TQ1 (readout 026): @Op52_19e5$qnv (additive home at the standing row start; zero image bytes)
; FMWave boot-33: home CORRECTED to the iso additive target 0x19e5 (the
; row-start placement rendered 0x19e1, four low); label rides after the
; 4-byte row. Zero image bytes.
        PUBLIC  @Op52_19e5$qnv
        DB 01fh, 05dh, 04dh, 0cbh ; 0x19e1 | st3@ (44,0x42bc) park @0x19e5
@Op52_19e5$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x19e5 (fm home)
        DD     FAR PTR @Op52_195b$qnv                                                       ; 0x19ed st3@ (52,0x195b) EMITTED
        DD     FAR PTR @Op52_19b4$qnv                                                       ; 0x19f1 st3@ (52,0x19b4) EMITTED
; MINTS TQ1 (readout 026): @Op52_19f5$qnv (additive home at the standing row start; zero image bytes)
        PUBLIC  @Op52_19f5$qnv
@Op52_19f5$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                                   ; 0x19f5 | st3@ (44,0x435e) park @0x19f5
        DD     FAR PTR @Op52_1662$qnv                                                       ; 0x19fd st3@ (52,0x1662) EMITTED
        DD     FAR PTR @Op52_16bb$qnv                                                       ; 0x1a01 st3@ (52,0x16bb) EMITTED
; MINTS TQ1 (readout 026): @Op52_1a05$qnv (additive home at the standing row start; zero image bytes)
        PUBLIC  @Op52_1a05$qnv
@Op52_1a05$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                                   ; 0x1a05 | st3@ (44,0x430e) park @0x1a05
        DD     FAR PTR @Op52_1550$qnv                                                       ; 0x1a0d st3@ (52,0x1550) EMITTED
        DD     FAR PTR @Op52_15a9$qnv                                                       ; 0x1a11 st3@ (52,0x15a9) EMITTED
; MINTS TQ1 (readout 026): @Op52_1a15$qnv (additive home at the standing row start; zero image bytes)
        PUBLIC  @Op52_1a15$qnv
@Op52_1a15$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                                   ; 0x1a15 | st3@ (35,0x2192) park @0x1a15
        DD     FAR PTR @Op52_145d$qnv                                                       ; 0x1a1d st3@ (52,0x145d) EMITTED
        DD     FAR PTR @Op52_14b6$qnv                                                       ; 0x1a21 st3@ (52,0x14b6) EMITTED

SEG52C  ENDS
        END
