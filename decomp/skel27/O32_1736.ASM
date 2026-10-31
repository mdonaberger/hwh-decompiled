; O32_1736.ASM - MAIN16.DLL ord-32 cell [0x1736,0x18c0) (394 B of 7124; seg 32 gid 0x10f8, the 4-fn chain [0x1736..0x18c0) (1736/17ce/183e/1897)).
; Segment md5 82698bdc39420a84cf068d6ae0824ade. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 16: st2 x4, st2+add x2, st3 x10; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG32C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG32C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1736 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op32_1736$qnv@0x1736, @Op32_183e$qnv@0x183e


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR

SEG32C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG32C
; MINTS T7 (boot-32 tranche, lane Tq7): @Op32_1897$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op32_1897$qnv

        PUBLIC  @Op32_1736$qnv, @Op32_183e$qnv

@Op32_1736$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h     ; 0x1736 | st2@ (57,0x2200) park @0x1737
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1743 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 033h, 0ffh, 0ebh, 072h, 066h, 00fh, 0bfh, 0c7h, 066h, 050h, 08bh, 046h; 0x1748
        DB 006h, 005h, 017h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x1756 | st3@ (32,0x1aab) park @0x175f
        DB 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 033h, 0f6h, 0ebh, 041h, 066h, 00fh; 0x1764
        DB 0bfh, 0c6h, 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0fch, 0ffh; 0x1772
        DB 076h, 0fah                                                                        ; 0x1780
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x1782 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h; 0x1787
        DB 074h, 019h, 0c4h, 05eh, 0f6h, 066h, 026h, 083h, 07fh, 016h, 000h, 074h, 00eh, 0c4h; 0x1795
        DB 05eh, 0f6h, 026h, 0c4h, 05fh, 016h, 026h, 0c6h, 047h, 014h, 001h, 0ebh, 000h, 046h; 0x17a3
        DB 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 0fah, 066h, 026h, 03bh, 047h, 004h, 072h, 0b1h; 0x17b1
        DB 047h, 083h, 0ffh, 005h, 07ch, 089h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh; 0x17bf
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h      ; 0x17cd | st2@ (57,0x2200) park @0x17cf
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x17da st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 00ch                              ; 0x17df
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x17e8 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 034h, 0ffh; 0x17ed
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x17fb | st3@ (29,0x18d0) park @0x1801
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 084h, 019h, 0c4h; 0x1809 | st2@ (32,0x197c) park @0x180f
        DB 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h; 0x1817
        DB 066h, 08bh, 046h, 00eh, 066h, 026h, 089h, 047h, 008h, 066h, 036h, 0ffh, 006h, 010h; 0x1825
        DB 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                 ; 0x1833
@Op32_183e$qnv:
        DB 0b8h, 0ffh, 0ffh                                                                 ; 0x183e | st2@ (57,0x2200) park @0x183f
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                              ; 0x1841
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x184a st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x184f
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x185d | st2@ (32,0x197c) park @0x1867
        DB 007h, 084h, 019h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x186b | st3@ (29,0x191a) park @0x1877
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x1879
        DB 0ffh, 076h, 006h                                                                  ; 0x1887
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x188a st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                   ; 0x188f | st2@ (57,0x2200) park @0x1898
@Op32_1897$qnv  LABEL   BYTE
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                               ; 0x1897 (split tail)
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x189d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x18a3 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 001h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 001h; 0x18a8
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                        ; 0x18b6

SEG32C  ENDS
        END
