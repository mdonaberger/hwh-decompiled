; O10_115F.ASM - MAIN16.DLL ord-10 cell [0x115f,0x1294) (309 B of 5666; seg 10 gid 0x1048, fns [0x115f,0x11a9)/[0x11a9,0x11e8)/[0x11e8,0x121c) + run [0x121c,0x1230) + fns [0x1230,0x125a)/[0x1262,0x128c) + run [0x128c,0x1294)).
; Segment md5 56a9c9d3bca5e6f91792603be698a177. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 12: st2 x5, st3 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG10C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG10C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x115f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.
; MINTS 092-mintall16 (fn=0, data=2; the 114-name carrier-vacate mint, iso-true):
;   @IsAlpha$quc@0x4a (iso-true 000a:11a9)
;   @IsDigit$quc@0x89 (iso-true 000a:11e8)

        .286

        EXTRN   @Op1_4106$qnv:FAR

SEG10C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG10C
        PUBLIC  @IsAlpha$quc
        PUBLIC  @IsDigit$quc

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h      ; 0x115f | st2@ (57,0x05ea) park @0x1160
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x116c st3@ (1,0x4106) EMITTED
        DB 0c6h, 046h, 0fdh, 000h, 08ah, 046h, 006h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x1171 | st3@ (10,0x11e8) park @0x117a
        DB 0c4h, 002h, 00ah, 0c0h, 075h, 010h, 08ah, 046h, 006h, 050h, 09ah, 0ffh, 0ffh, 000h; 0x117f | st3@ (10,0x11a9) park @0x118a
        DB 000h, 083h, 0c4h, 002h, 00ah, 0c0h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h; 0x118d
        DB 0c0h, 088h, 046h, 0fdh, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x119b
@IsAlpha$quc:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x11a9 | st2@ (57,0x05ea) park @0x11aa
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x11b5 st3@ (1,0x4106) EMITTED
        DB 08ah, 056h, 006h, 08ah, 0c2h, 098h, 03dh, 061h, 000h, 07ch, 008h, 08ah, 0c2h, 098h; 0x11ba
        DB 03dh, 07ah, 000h, 07eh, 010h, 08ah, 0c2h, 098h, 03dh, 041h, 000h, 07ch, 00dh, 08ah; 0x11c8
        DB 0c2h, 098h, 03dh, 05ah, 000h, 07fh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h; 0x11d6
        DB 01fh,05dh,04dh,0cbh
@IsDigit$quc:
        DB 0b8h,0ffh,0ffh,045h,055h,08bh,0ech,01eh,08eh,0d8h
        DB 033h, 0c0h                                                                        ; 0x11f2
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x11f4 st3@ (1,0x4106) EMITTED
        DB 08ah, 046h, 006h, 098h, 02dh, 030h, 000h, 08bh, 0d8h, 083h, 0fbh, 009h, 077h, 00bh; 0x11f9
        DB 003h, 0dbh, 02eh, 0ffh, 0a7h, 01ch, 012h, 0b2h, 001h, 0ebh, 004h, 0b2h, 000h, 0ebh; 0x1207
        DB 000h, 08ah, 0c2h, 01fh, 05dh, 04dh, 0cbh, 00eh, 012h, 00eh, 012h, 00eh, 012h, 00eh; 0x1215
        DB 012h, 00eh, 012h, 00eh, 012h, 00eh, 012h, 00eh, 012h, 00eh, 012h, 00eh, 012h, 0b8h; 0x1223
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x1231 | st2@ (57,0x05ea) park @0x1231
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x123c st3@ (1,0x4106) EMITTED
        DB 08ah, 056h, 006h, 08ah, 0c2h, 098h, 03dh, 041h, 000h, 07ch, 010h, 08ah, 0c2h, 098h; 0x1241
        DB 03dh, 05ah, 000h, 07fh, 008h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 002h, 0b0h; 0x124f
        DB 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x125d | st2@ (57,0x05ea) park @0x1263
        DB 0d8h, 033h, 0c0h                                                                  ; 0x126b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x126e st3@ (1,0x4106) EMITTED
        DB 08ah, 056h, 006h, 08ah, 0c2h, 098h, 03dh, 061h, 000h, 07ch, 010h, 08ah, 0c2h, 098h; 0x1273
        DB 03dh, 07ah, 000h, 07fh, 008h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 002h, 0b0h; 0x1281
        DB 000h, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x128f

SEG10C  ENDS
        END
