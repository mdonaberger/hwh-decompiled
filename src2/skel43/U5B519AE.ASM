; U5B519AE.ASM - UNLOCK.EXE ord-37 cell [0x15b5,0x19ae) (1017 B of 8140; seg 37 gid 0x1120, census band).
; NEAR TWIN (re-measured this round, the exe_twin.py law): equal len 8,140; fixup tables IDENTICAL (162/162); data differs at 188 B in 43 clusters of the per-binary DGROUP-immediate class (
;         [0x0027,0x0051) [0x006b,0x0087) [0x00ac,0x00ae) [0x00c9,0x00cb)
;         [0x00dd,0x00df) [0x0144,0x014d) [0x0182,0x018a) [0x019c,0x019e)
;         [0x01b1,0x01c3) [0x01d0,0x01da) [0x0208,0x0211) [0x0248,0x024a)
;         [0x027e,0x0280) [0x0296,0x0298) [0x02ae,0x02b0) [0x02c7,0x02c9)
;         [0x0301,0x0303) [0x030b,0x030d) [0x0318,0x0332) [0x033b,0x0340)
;         [0x0349,0x0350) [0x0379,0x037b) [0x03a4,0x03a6) [0x0430,0x0432)
;         [0x0449,0x044e) [0x0466,0x0468) [0x0471,0x0473) [0x059b,0x05d0)
;         [0x073c,0x073e) [0x08aa,0x08bc) [0x09e9,0x09f4) [0x0bab,0x0bc8)
;         [0x0dcb,0x0dcd) [0x0e84,0x0e86) [0x0eb4,0x0eb6) [0x0ed3,0x0ed5)
;         [0x0ef7,0x0ef9) [0x0f66,0x0f68) [0x14bd,0x14bf) [0x1516,0x1518)
;         [0x15ce,0x15d0) [0x15ec,0x15fb) [0x16a6,0x16a8)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 87 fns (1E-class) 7,208 B + 22 runs 932 B = 8,140 checksum-true (both binaries, identical span tables); 162 fixups by-tgt 1:102 20:1 21:1 22:2 25:2 33:1 IMP:53; by-stype st3 140 / st5 22; 140 far-call sites.; 53 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 63b1d0c05b4362cb32b37214c2c7ddb6 fixups 28 span 1017 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (20,*) x1, (21,*) x1, (22,*) x2, (25,*) x2, (33,*) x1, (IMP,*) x31 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op37_* set); IMP:x53 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ZERO self 9a far-calls (no fold sites); st5 x22 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w4): TASM /ml /t; SEG37C group in both EXE RSPs target-offset order (this chain slots after the SEG36C chain; the PB3 pad shrinks to SEG29C..SEG35C); BYTE SEGDEF at the 0x15b5 start; mints 1 (the EXT43 @Op37_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w4, org run 20261024-0705, lane ExeW4. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   FATALAPPEXIT:FAR
        EXTRN   MESSAGEBOX:FAR
        EXTRN   __AHSHIFT:FAR

        EXTRN   @Op1_1410$qnv:FAR
        EXTRN   @Op1_148f$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_1a82$qnv:FAR
        EXTRN   @Op25_0e35$qnv:FAR
        EXTRN   @Op33_05fc$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op37_15b5$qnv
        PUBLIC  @Op37_15d9$qnv
        PUBLIC  @Op37_162f$qnv
        PUBLIC  @Op37_16ba$qnv

SEG37C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG37C

FN15b5:
@Op37_15b5$qnv:                          ; = FN15B5 (the SEG37C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x15b5
        DB 0c0h                                        ; 0x15c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000d 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h, 0d6h, 0ffh, 06ah, 000h, 01eh, 068h, 012h, 034h ; 0x15c6; e8 -> 0x15a0 cross-cell
        CALL    FAR PTR FATALAPPEXIT              ; 0x001c 9a +st3 -> KERNEL.137 FATALAPPEXIT
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x15d5
FN15d9:
@Op37_15d9$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x15d9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x15e0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0031 9a +st3 -> (1,0x41cb) X2942
        DB 083h, 006h, 006h, 034h, 001h, 0a1h          ; 0x15ea
        DB 006h, 034h, 083h, 016h, 008h, 034h, 000h, 08bh, 016h, 008h, 034h, 01fh, 05dh, 04dh, 0cbh ; 0x15f0
FN15ff:
        DB 08ch                                        ; 0x15ff
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1600
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0057 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 066h, 068h, 063h, 06ch, 075h, 074h ; 0x1610
        CALL    FAR PTR @Op21_1a82$qnv                 ; 0x1619 9a +st3 -> (21,0x1a82) EMITTED
        DB 083h, 0c4h                                  ; 0x161e
        DB 006h, 052h, 050h                            ; 0x1620
        CALL    FAR PTR @Op33_05fc$qnv                 ; 0x1623 9a +st3 -> (33,0x05fc) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x1628
FN162f:
@Op37_162f$qnv:
        DB 08ch                                        ; 0x162f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1630
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0087 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 092h, 0f7h, 083h, 0c4h, 004h, 01fh, 05dh ; 0x1640; e8 -> 0x0ddd cross-cell
        DB 04dh, 0cbh                                  ; 0x1650
FN1652:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h, 001h ; 0x1652
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00ab 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 016h, 08dh, 086h, 0feh, 0feh, 050h, 0ffh, 076h, 008h, 0ffh ; 0x1664
        DB 076h, 006h                                  ; 0x1670
        CALL    FAR PTR @Op25_0e35$qnv                 ; 0x1672 9a +st3 -> (25,0x0e35) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 066h, 06ah, 000h, 06ah ; 0x1677
        DB 010h                                        ; 0x1680
        CALL    FAR PTR MESSAGEBOX                ; 0x00cd 9a +st3 -> USER.1 MESSAGEBOX
        DB 00eh, 0e8h, 016h, 0ffh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1686; e8 -> 0x15a0 cross-cell
        DB 0cbh                                        ; 0x1690
FN1691:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1691
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00e9 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 01eh, 068h, 01eh, 034h, 066h, 06ah, 000h, 06ah, 010h ; 0x16a2
        CALL    FAR PTR MESSAGEBOX                ; 0x00f9 9a +st3 -> USER.1 MESSAGEBOX
        DB 00eh, 0e8h, 0eah, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x16b2; e8 -> 0x15a0 cross-cell
FN16ba:
@Op37_16ba$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x16ba
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h    ; 0x16c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0113 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 00eh                      ; 0x16cc
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 00ah, 066h, 026h ; 0x16d0
        DB 08bh, 007h, 066h, 089h, 046h, 0f6h, 0e9h, 09ah, 000h, 0c4h, 05eh, 0fah, 026h, 08ah, 007h, 098h ; 0x16e0
        DB 08bh, 0d0h, 033h, 0c0h, 083h, 046h, 0fah, 001h, 015h, 000h, 000h, 0b9h  ; 0x16f0
        DB      0ffh, 0ffh                     ; 0x0147 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h                             ; 0x16fe
        DB 001h, 046h, 0fch, 00bh, 0d2h, 07ch, 03eh, 08bh, 0c2h, 040h, 02bh, 0f0h, 0ebh, 02eh, 0c4h, 05eh ; 0x1700
        DB 0fah, 026h, 08ah, 007h, 0c4h, 05eh, 0f6h, 026h, 088h, 007h, 033h, 0c0h, 083h, 046h, 0fah, 001h ; 0x1710
        DB 015h, 000h, 000h, 0b9h                 ; 0x1720
        DB      0ffh, 0ffh                     ; 0x016f +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 001h, 046h, 0fch, 033h, 0c0h, 083h, 046h, 0f6h  ; 0x1726
        DB 001h, 015h, 000h, 000h, 0b9h           ; 0x1730
        DB      0ffh, 0ffh                     ; 0x0180 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 001h, 046h, 0f8h, 08bh, 0c2h, 04ah, 00bh  ; 0x1737
        DB 0c0h, 07dh, 0cbh, 0ebh, 03eh, 0b8h, 001h, 000h, 02bh, 0c2h, 02bh, 0f0h, 0ebh, 01dh, 0c4h, 05eh ; 0x1740
        DB 0fah, 026h, 08ah, 007h, 0c4h, 05eh, 0f6h, 026h, 088h, 007h, 033h, 0c0h, 083h, 046h, 0f6h, 001h ; 0x1750
        DB 015h, 000h, 000h, 0b9h                 ; 0x1760
        DB      0ffh, 0ffh                     ; 0x01af +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 001h, 046h, 0f8h, 08bh, 0c2h, 042h, 00bh, 0c0h  ; 0x1766
        DB 07eh, 0dch, 033h, 0c0h, 083h, 046h, 0fah, 001h, 015h, 000h, 000h, 0b9h  ; 0x1770
        DB      0ffh, 0ffh                     ; 0x01c7 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h                             ; 0x177e
        DB 001h, 046h, 0fch, 00bh, 0f6h, 00fh, 08fh, 060h, 0ffh, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah ; 0x1780
        DB 066h, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h, 007h, 05eh ; 0x1790
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x17a0
FN17a7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x17a7
        DB 0d8h, 0b8h, 016h, 000h                      ; 0x17b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0200 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 0c4h, 05eh, 006h, 066h, 026h    ; 0x17b9
        DB 08bh, 007h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h ; 0x17c0
        DB 0f6h, 08bh, 07eh, 00eh, 08dh, 045h, 07eh, 0bbh, 07fh, 000h, 099h, 0f7h, 0fbh, 003h, 0c7h, 089h ; 0x17d0
        DB 046h, 0f4h, 066h, 00fh, 0b7h, 046h, 0fah, 066h, 0bah, 000h, 000h, 001h, 000h, 066h, 02bh, 0d0h ; 0x17e0
        DB 066h, 00fh, 0bfh, 046h, 0f4h, 066h, 03bh, 0d0h, 07ch, 019h, 066h, 00fh, 0b7h, 046h, 0f6h, 066h ; 0x17f0
        DB 0bah, 000h, 000h, 001h, 000h, 066h, 02bh, 0d0h, 066h, 00fh, 0bfh, 0c7h, 066h, 03bh, 0d0h, 00fh ; 0x1800
        DB 08dh, 0ach, 000h, 0e9h, 0a0h, 000h, 0c4h, 05eh, 0fah, 026h, 08ah, 007h, 098h, 08bh, 0d0h, 033h ; 0x1810
        DB 0c0h, 083h, 046h, 0fah, 001h, 015h, 000h, 000h, 0b9h  ; 0x1820
        DB      0ffh, 0ffh                     ; 0x0274 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 001h, 046h, 0fch           ; 0x182b
        DB 00bh, 0d2h, 07ch, 03eh, 08bh, 0c2h, 040h, 02bh, 0f8h, 0ebh, 02eh, 0c4h, 05eh, 0fah, 026h, 08ah ; 0x1830
        DB 007h, 0c4h, 05eh, 0f6h, 026h, 088h, 007h, 033h, 0c0h, 083h, 046h, 0fah, 001h, 015h, 000h, 000h ; 0x1840
        DB 0b9h                                   ; 0x1850
        DB      0ffh, 0ffh                     ; 0x029c +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 001h, 046h, 0fch, 033h, 0c0h, 083h, 046h, 0f6h, 001h, 015h, 000h  ; 0x1853
        DB 000h, 0b9h                             ; 0x1860
        DB      0ffh, 0ffh                     ; 0x02ad +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 001h, 046h, 0f8h, 08bh, 0c2h, 04ah, 00bh, 0c0h, 07dh, 0cbh  ; 0x1864
        DB 0ebh, 044h, 0b8h, 001h, 000h, 02bh, 0c2h, 02bh, 0f8h, 0c4h, 05eh, 0fah, 026h, 08ah, 007h, 088h ; 0x1870
        DB 046h, 0f3h, 033h, 0c0h, 083h, 046h, 0fah, 001h, 015h, 000h, 000h, 0b9h  ; 0x1880
        DB      0ffh, 0ffh                     ; 0x02d7 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h                             ; 0x188e
        DB 001h, 046h, 0fch, 0ebh, 01ah, 0c4h, 05eh, 0f6h, 08ah, 046h, 0f3h, 026h, 088h, 007h, 033h, 0c0h ; 0x1890
        DB 083h, 046h, 0f6h, 001h, 015h, 000h, 000h, 0b9h  ; 0x18a0
        DB      0ffh, 0ffh                     ; 0x02f3 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 001h, 046h, 0f8h, 08bh     ; 0x18aa
        DB 0c2h, 042h, 00bh, 0c0h, 07eh, 0dfh, 00bh, 0ffh, 00fh, 08fh, 05ah, 0ffh, 0e9h, 0d0h, 000h, 066h ; 0x18b0
        DB 08bh, 046h, 0f6h, 066h, 089h, 046h, 0f0h, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h, 0ech, 0ebh ; 0x18c0
        DB 05eh, 0c4h, 05eh, 0ech, 026h, 08ah, 007h, 098h, 08bh, 0f0h, 0ffh, 046h, 0ech, 00bh, 0f6h, 07ch ; 0x18d0
        DB 027h, 08dh, 044h, 001h, 02bh, 0f8h, 08dh, 044h, 001h, 08bh, 0f0h, 056h, 0ffh, 076h, 0eeh, 0ffh ; 0x18e0
        DB 076h, 0ech, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f0h ; 0x18f0
        CALL    FAR PTR @Op1_148f$qnv             ; 0x0344 9a +st3 -> (1,0x148f) X2942
        DB 083h, 0c4h, 00ah                            ; 0x18fd
        DB 001h, 076h, 0f0h, 001h, 076h, 0ech, 0ebh, 027h, 0b8h, 001h, 000h, 02bh, 0c6h, 08bh, 0f0h, 02bh ; 0x1900
        DB 0feh, 056h, 0c4h, 05eh, 0ech, 0ffh, 046h, 0ech, 026h, 08ah, 007h, 0b4h, 000h, 050h, 0ffh, 076h ; 0x1910
        DB 0f2h, 0ffh, 076h, 0f0h                      ; 0x1920
        CALL    FAR PTR @Op1_1410$qnv             ; 0x0370 9a +st3 -> (1,0x1410) X2942
        DB 083h, 0c4h, 008h, 001h, 076h, 0f0h, 00bh    ; 0x1929
        DB 0ffh, 07fh, 09eh, 066h, 08bh, 046h, 0ech, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0f0h, 066h ; 0x1930
        DB 089h, 046h, 0f6h, 083h, 07eh, 0f0h, 000h, 075h, 020h, 066h, 0c7h, 046h, 0e8h, 000h, 000h, 001h ; 0x1940; e8 -> 0x194f intra-cell
        DB 000h, 066h, 08bh, 046h, 0e8h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 001h, 046h, 0f6h, 013h ; 0x1950; e8 -> 0x28bd cross-cell
        DB 0dah, 0b9h                             ; 0x1960
        DB      0ffh, 0ffh                     ; 0x03ad +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e3h, 001h, 05eh, 0f8h, 083h, 07eh, 0ech, 000h, 075h, 020h, 066h  ; 0x1964
        DB 0c7h, 046h, 0e8h, 000h, 000h, 001h, 000h, 066h, 08bh, 046h, 0e8h, 066h, 00fh, 0a4h, 0c2h, 010h ; 0x1970; e8 -> 0x1975 intra-cell; e8 -> 0x28e3 cross-cell
        DB 033h, 0dbh, 001h, 046h, 0fah, 013h, 0dah, 0b9h  ; 0x1980
        DB      0ffh, 0ffh                     ; 0x03d3 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e3h, 001h, 05eh, 0fch, 0c4h     ; 0x198a
        DB 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 066h, 08bh, 046h ; 0x1990
        DB 0f6h, 066h, 026h, 089h, 007h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x19a0

; DEBT rows:
;   0x16fc st5 -> IMPORT#2:113
;   0x1724 st5 -> IMPORT#2:113
;   0x1735 st5 -> IMPORT#2:113
;   0x1764 st5 -> IMPORT#2:113
;   0x177c st5 -> IMPORT#2:113
;   0x1829 st5 -> IMPORT#2:113
;   0x1851 st5 -> IMPORT#2:113
;   0x1862 st5 -> IMPORT#2:113
;   0x188c st5 -> IMPORT#2:113
;   0x18a8 st5 -> IMPORT#2:113
;   0x1962 st5 -> IMPORT#2:113
;   0x1988 st5 -> IMPORT#2:113

SEG37C  ENDS
        END
