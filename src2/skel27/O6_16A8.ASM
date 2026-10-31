; O6_16A8.ASM - MAIN16.DLL ord-6 cell [0x16a8,0x189f) (503 B of 7219; seg 6 gid 0x1028, fn [0x16a8,0x1726) + run [0x1726,0x17e5) + fn [0x17e5,0x182a) + run [0x182a,0x185a) + fn [0x185a,0x189f)).
; Segment md5 dcdf50143ece252c80ca3a5d1d84e88d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 21: st2 x3, st2+add x2, st3 x15, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG06C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG06C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x16a8 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=0, data=5, record-demand asserted):
;   @Op6_1726$qnv@0x1726, @Op6_1739$qnv@0x1739, @Op6_1749$qnv@0x1749
;   @Op6_175f$qnv@0x175f, @Op6_1771$qnv@0x1771
; MINTS 004-recw3b (fn=0, data=2, record-demand asserted):
;   @Op6_17b5$qnv@0x17b5, @Op6_182a$qnv@0x182a



        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op1_47c9$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op25_0e7f$qnv:FAR
        EXTRN   @Op54_0d36$qnv:FAR
        EXTRN   @Op6_189f$qnv:FAR
        EXTRN   @Op6_18c3$qnv:FAR
        EXTRN   @Op6_1903$qnv:FAR
        EXTRN   @Op6_1943$qnv:FAR
        EXTRN   @Op6_198d$qnv:FAR
        EXTRN   @Op6_19d7$qnv:FAR

SEG06C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG06C
; MINTS T7 (boot-32 tranche, lane Tq7): @Op6_17e5$qnv, @Op6_185a$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op6_17e5$qnv, @Op6_185a$qnv

        PUBLIC  @Op6_1726$qnv, @Op6_1739$qnv, @Op6_1749$qnv, @Op6_175f$qnv
        PUBLIC  @Op6_1771$qnv
        PUBLIC  @Op6_17b5$qnv, @Op6_182a$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 001h      ; 0x16a8 | st2@ (57,0x02b4) park @0x16a9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x16b5 st3@ (1,0x4106) EMITTED
        DB 056h, 016h, 08dh, 046h, 0fah, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00fh, 0c4h; 0x16ba
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 00ch, 005h, 083h, 0c4h, 006h, 08bh, 0f0h, 00bh; 0x16c8
        DB 0f6h, 074h, 03fh, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h; 0x16d6 | st2@ (6,0x17e5) park @0x16e3
        DB 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 056h, 08bh, 046h, 006h, 005h, 011h, 000h; 0x16e4 | st5@ (6,0x17e5) park @0x16e6
        DB 0ffh, 076h, 008h, 050h, 016h, 08dh, 086h, 0f0h, 0feh, 050h                       ; 0x16f2
        CALL   FAR PTR @Op54_0d36$qnv                                                       ; 0x16fc st3@ (54,0xd36) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 086h, 0f0h, 0feh, 016h, 050h, 068h, 000h, 000h, 068h, 0b5h; 0x1701 | st2@ (6,0x17b5) park @0x170b
        DB 017h                                                                             ; 0x170f
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x1710 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh; 0x1715
        DB 05dh, 04dh, 0cbh                                                                 ; 0x1723
@Op6_1726$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                               ; 0x1726
        DD     FAR PTR @Op6_19d7$qnv                                                        ; 0x172c st3@ (6,0x19d7) EMITTED
        DB 048h, 065h, 061h, 064h, 065h, 072h, 020h, 02ah, 000h                             ; 0x1730
@Op6_1739$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                               ; 0x1739
        DD     FAR PTR @Op6_198d$qnv                                                        ; 0x173f st3@ (6,0x198d) EMITTED
        DB 04dh, 061h, 070h, 020h, 02ah, 000h                                               ; 0x1743
@Op6_1749$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                               ; 0x1749
        DD     FAR PTR @Op6_1943$qnv                                                        ; 0x174f st3@ (6,0x1943) EMITTED
        DB 043h, 068h, 061h, 072h, 061h, 063h, 074h, 065h, 072h, 020h, 02ah, 000h           ; 0x1753
@Op6_175f$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                               ; 0x175f
        DD     FAR PTR @Op6_1903$qnv                                                        ; 0x1765 st3@ (6,0x1903) EMITTED
        DB 043h, 068h, 075h, 06eh, 06bh, 020h, 02ah, 000h                                   ; 0x1769
@Op6_1771$qnv:
        DB 022h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h, 03ch, 000h; 0x1771
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h; 0x177f
        DB 003h, 000h                                                                       ; 0x178d
        DD     FAR PTR @Op25_0e7f$qnv                                                       ; 0x178f st3@ (25,0xe7f) EMITTED
        DB 005h, 000h, 040h, 000h, 046h, 069h, 06ch, 065h, 050h, 072h, 06fh, 078h, 079h, 000h; 0x1793
        DD     FAR PTR @Op6_18c3$qnv                                                        ; 0x17a1 st3@ (6,0x18c3) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x17a5
        DB 000h, 000h                                                                       ; 0x17b3
@Op6_17b5$qnv:
        DB 009h, 001h, 003h, 000h, 01ah, 000h, 0ffh, 0ffh, 005h, 000h, 020h, 000h           ; 0x17b5
        DB 02ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x17c1
        DB 058h, 04ch, 06fh, 061h, 064h, 000h                                               ; 0x17cf
        DD     FAR PTR @Op6_189f$qnv                                                        ; 0x17d5 st3@ (6,0x189f) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x17d9 | st2@ (57,0x02b4) park @0x17e6
@Op6_17e5$qnv  LABEL   BYTE
        DB 0b8h, 0ffh                                                       ; 0x17e5 (split tail)
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                       ; 0x17e7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x17f1 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 001h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 001h; 0x17f6
        DB 08bh, 046h, 006h, 005h, 003h, 000h, 0ffh, 076h, 008h, 050h, 08bh, 046h, 00ah, 005h; 0x1804
        DB 003h, 000h, 0ffh, 076h, 00ch, 050h, 0b9h, 006h, 001h                              ; 0x1812
        CALL   FAR PTR @Op1_47c9$qnv                                                         ; 0x181b st3@ (1,0x47c9) EMITTED
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                       ; 0x1820
@Op6_182a$qnv:
        DB 009h, 001h, 003h, 000h                                                           ; 0x182a
        DB 01ah, 000h, 0ffh, 0ffh, 005h, 000h, 020h, 000h, 02ch, 000h, 000h, 000h, 000h, 000h; 0x182e
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 058h, 053h, 061h, 076h, 065h, 000h; 0x183c
        DD     FAR PTR @Op6_189f$qnv                                                        ; 0x184a st3@ (6,0x189f) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x184e | st2@ (57,0x02b4) park @0x185b
@Op6_185a$qnv  LABEL   BYTE
        DB 0b8h, 0ffh                                                       ; 0x185a (split tail)
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                       ; 0x185c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1866 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 001h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 001h; 0x186b
        DB 08bh, 046h, 006h, 005h, 003h, 000h, 0ffh, 076h, 008h, 050h, 08bh, 046h, 00ah, 005h; 0x1879
        DB 003h, 000h, 0ffh, 076h, 00ch, 050h, 0b9h, 006h, 001h                              ; 0x1887
        CALL   FAR PTR @Op1_47c9$qnv                                                         ; 0x1890 st3@ (1,0x47c9) EMITTED
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                        ; 0x1895

SEG06C  ENDS
        END
