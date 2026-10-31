; O21_1801.ASM - MAIN16.DLL ord-21 cell [0x1801,0x1a03) (514 B of 7044; seg 21 gid 0x10a0, the 4-fn chain [0x1801..0x19b2) (1801/1884/18fa/1962) + run [0x19b2,0x19ce) + fn [0x19ce,0x1a03)).
; Segment md5 7d2b556a3c592d1a538cb05751481ec6. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 30: st2 x7, st2+add x4, st3 x16, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG21C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG21C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1801 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=3, data=0, record-demand asserted):
;   @Op21_18fa$qnv@0x18fa, @Op21_1962$qnv@0x1962, @Op21_19ce$qnv@0x19ce
; MINTS 092-mintall16 (fn=0, data=3; the 114-name carrier-vacate mint, iso-true):
;   @CastInit$qnvusul@0x83 (iso-true 0015:1884)
;   @CastDrop$qnvus@0xf9 (iso-true 0015:18fa)
;   @CastBind$qnvt1t1@0x161 (iso-true 0015:1962)


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op21_1b10$qnv:FAR
        EXTRN   @Op29_1963$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op51_14de$qnv:FAR
        EXTRN   @Op51_15da$qnv:FAR
        EXTRN   @Op51_167e$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

        PUBLIC  @Op21_1884$qnv, _O21_1884
SEG21C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG21C

        PUBLIC  @Op21_18fa$qnv, @Op21_1962$qnv, @Op21_19ce$qnv, _O21_18fa, _O21_1962, _O21_19ce
        PUBLIC  @CastInit$qnvusul
        PUBLIC  @CastDrop$qnvus
        PUBLIC  @CastBind$qnvt1t1

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x1801 | st2@ (57,0x1b06) park @0x1802
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x180e st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1813 | st5@ (21,0x17eb) park @0x1817; st2@ (21,0x1628) park @0x1814
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1819 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x181e
        DB 0eeh, 050h                                                                        ; 0x182c
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x182e st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x1833
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x1841
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x184f
        DB 0eeh, 050h                                                                        ; 0x185d
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x185f st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x1864
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x1872
        DB      01Fh, 05Dh, 04Dh, 0CBh  ; 0x1880
@Op21_1884$qnv:
_O21_1884:
@CastInit$qnvusul:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h  ; 0x1884 | 0x1880 | st2@ (57,0x1b06) park @0x1885
        DB 033h, 0c0h                                                                        ; 0x188e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1890 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 044h                              ; 0x1895
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x189e st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 03ah, 066h; 0x18a3
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x18b1
        CALL   FAR PTR @Op51_14de$qnv                                                        ; 0x18bd st3@ (51,0x14de) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h                                                ; 0x18c2
        MOV    WORD PTR ES:[BX+2], SEG @Op21_1b10$qnv                                        ; 0x18c8 st2@ (21,0x1b10) EMITTED
        DB 026h, 0c7h                                                                        ; 0x18ce
        DB 007h, 018h, 01bh, 0c4h, 05eh, 006h                                                ; 0x18d0
        MOV    WORD PTR ES:[BX+1ah], SEG @Op21_1b10$qnv                                      ; 0x18d6 st2@ (21,0x1b10) EMITTED
        DB 026h, 0c7h                                                                        ; 0x18dc
        DB 047h, 018h, 074h, 01bh, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 03ch, 000h, 066h, 036h; 0x18de
        DB 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh; 0x18ec
@Op21_18fa$qnv:
_O21_18fa:
@CastDrop$qnvus:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x18fa | st2@ (57,0x1b06) park @0x18fb
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1906 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x190b
        DB 000h, 074h, 041h, 0c4h, 05eh, 006h                                                ; 0x1919
        MOV    WORD PTR ES:[BX+2], SEG @Op21_1b10$qnv                                        ; 0x191f st2@ (21,0x1b10) EMITTED
        DB 026h, 0c7h                                                                        ; 0x1925
        DB 007h, 018h, 01bh, 0c4h, 05eh, 006h                                                ; 0x1927
        MOV    WORD PTR ES:[BX+1ah], SEG @Op21_1b10$qnv                                      ; 0x192d st2@ (21,0x1b10) EMITTED
        DB 026h, 0c7h                                                                        ; 0x1933
        DB 047h, 018h, 074h, 01bh, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x1935
        CALL   FAR PTR @Op51_15da$qnv                                                        ; 0x1941 st3@ (51,0x15da) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x1946
        DB 006h                                                                              ; 0x1954
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x1955 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x195a
@Op21_1962$qnv:
_O21_1962:
@CastBind$qnvt1t1:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h      ; 0x1962 | st2@ (57,0x1b06) park @0x1963
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x196f st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 00ah, 000h, 075h, 00eh, 01eh, 068h, 006h, 01bh                  ; 0x1974
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x197f st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh; 0x1984
        DB 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x1992
        CALL   FAR PTR @Op51_167e$qnv                                                        ; 0x199d st3@ (51,0x167e) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh; 0x19a2
        DB 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h; 0x19b0 | st3@ (4,0x2908) park @0x19b2
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h; 0x19be
        DB 0ffh, 0ffh                                                                        ; 0x19cc | st5@ (21,0x19b2) park @0x19cc
@Op21_19ce$qnv:
_O21_19ce:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 05ch, 000h      ; 0x19ce | st2@ (57,0x1b06) park @0x19cf
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x19db st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x19e0 | st5@ (21,0x19c0) park @0x19e4; st2@ (21,0x1628) park @0x19e1
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x19e6 st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 03ch, 000h, 074h, 00eh, 08bh, 046h, 0d0h, 036h; 0x19eb
        DB 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                        ; 0x19f9

SEG21C  ENDS
        END
