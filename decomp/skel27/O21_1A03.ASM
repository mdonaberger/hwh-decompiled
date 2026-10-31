; O21_1A03.ASM - MAIN16.DLL ord-21 cell [0x1a03,0x1b84) (385 B of 7044; seg 21 gid 0x10a0, the 385-B tail run [0x1a03,0x1b84)).
; Segment md5 7d2b556a3c592d1a538cb05751481ec6. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st3 x26; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG21C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG21C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1a03 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=0, data=1, record-demand asserted):
;   @Op21_1b78$qnv@0x1b78
; MINTS 002-s2bconv (fn=0, data=1, record-demand asserted; probe s2b boot-3 EMITTABLE):
;   @Op21_1b10$qnv@0x1b10

        .286

        EXTRN   @Op1_4862$qnv:FAR
        EXTRN   @Op21_18fa$qnv:FAR
        EXTRN   @Op21_1962$qnv:FAR
        EXTRN   @Op21_19ce$qnv:FAR
        EXTRN   @Op2_1793$qnv:FAR
        EXTRN   @Op2_17d2$qnv:FAR
        EXTRN   @Op2_17f2$qnv:FAR
        EXTRN   @Op2_18d8$qnv:FAR
        EXTRN   @Op2_18ed$qnv:FAR
        EXTRN   @Op2_1902$qnv:FAR
        EXTRN   @Op2_1919$qnv:FAR
        EXTRN   @Op2_1954$qnv:FAR
        EXTRN   @Op2_1b92$qnv:FAR
        EXTRN   @Op2_1d86$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op51_1784$qnv:FAR
        EXTRN   @Op51_1821$qnv:FAR
        EXTRN   @Op51_1849$qnv:FAR
        EXTRN   @Op51_1871$qnv:FAR
        EXTRN   @Op51_1e72$qnv:FAR
        EXTRN   @Op9_0c1a$qnv:FAR

SEG21C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG21C

        PUBLIC  @Op21_1b10$qnv, @Op21_1b78$qnv

        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 03ch, 001h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h; 0x1a03
        DB 043h, 001h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h; 0x1a11
        DB 08dh, 046h, 0eeh, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 054h; 0x1a1f
        DB 083h, 0c4h, 008h, 08dh, 046h, 0eeh, 08ch, 056h, 0ceh, 089h, 046h, 0cch, 0c7h, 046h; 0x1a2d
        DB 0a2h, 000h, 000h, 0c7h, 046h, 0a4h, 000h, 000h, 0c7h, 046h, 0a6h, 000h, 000h, 0c7h; 0x1a3b
        DB 046h, 0a8h, 0ffh, 0ffh, 0c7h, 046h, 0aah, 0ffh, 0ffh, 0c7h, 046h, 0ach, 0ffh, 0ffh; 0x1a49
        DB 0c7h, 046h, 0aeh, 000h, 000h, 0c7h, 046h, 0b0h, 009h, 000h, 0c7h, 046h, 0b2h, 000h; 0x1a57
        DB 000h, 0c7h, 046h, 0b4h, 000h, 000h, 0c7h, 046h, 0b6h, 000h, 000h, 0c7h, 046h, 0b8h; 0x1a65
        DB 000h, 000h, 0c7h, 046h, 0beh, 0ffh, 0ffh, 0c7h, 046h, 0c2h, 001h, 000h, 0c7h, 046h; 0x1a73
        DB 0bch, 0ffh, 0ffh, 0c7h, 046h, 0c0h, 001h, 000h, 0c7h, 046h, 0bah, 000h, 000h, 01eh; 0x1a81
        DB 068h, 042h, 01bh, 016h, 08dh, 046h, 0a2h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x1a8f
        DB 09fh, 038h, 001h, 083h, 0c4h, 008h, 0c7h, 046h, 0bah, 004h, 000h, 0c7h, 046h, 0b0h; 0x1a9d
        DB 00eh, 000h, 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0c8h; 0x1aab
        DB 0c4h, 05eh, 0cch, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0c4h, 066h, 06ah; 0x1ab9
        DB 001h, 016h, 08dh, 046h, 0c8h, 050h, 016h, 08dh, 046h, 0a2h, 050h, 0ffh, 076h, 0c6h; 0x1ac7
        DB 0ffh, 076h, 0c4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h; 0x1ad5
        DB 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 014h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h; 0x1ae3
        DB 03ch, 000h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x1af1
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1afa st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh; 0x1aff
        DB 05dh, 04dh, 0cbh                                                                  ; 0x1b0d
@Op21_1b10$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                                    ; 0x1b10 | st3@ (8,0x2237) park @0x1b10
        DD     FAR PTR @Op21_18fa$qnv                                                        ; 0x1b18 st3@ (21,0x18fa) EMITTED
        DD     FAR PTR @Op2_1d86$qnv                                                         ; 0x1b1c st3@ (2,0x1d86) EMITTED
        DD     FAR PTR @Op51_1e72$qnv                                                        ; 0x1b20 st3@ (51,0x1e72) EMITTED
        DD     FAR PTR @Op2_17d2$qnv                                                         ; 0x1b24 st3@ (2,0x17d2) EMITTED
        DD     FAR PTR @Op2_1793$qnv                                                         ; 0x1b28 st3@ (2,0x1793) EMITTED
        DD     FAR PTR @Op2_17f2$qnv                                                         ; 0x1b2c st3@ (2,0x17f2) EMITTED
        DD     FAR PTR @Op2_18d8$qnv                                                         ; 0x1b30 st3@ (2,0x18d8) EMITTED
        DD     FAR PTR @Op2_18ed$qnv                                                         ; 0x1b34 st3@ (2,0x18ed) EMITTED
        DD     FAR PTR @Op2_1902$qnv                                                         ; 0x1b38 st3@ (2,0x1902) EMITTED
        DD     FAR PTR @Op2_1919$qnv                                                         ; 0x1b3c st3@ (2,0x1919) EMITTED
        DD     FAR PTR @Op2_1954$qnv                                                         ; 0x1b40 st3@ (2,0x1954) EMITTED
        DD     FAR PTR @Op21_1962$qnv                                                        ; 0x1b44 st3@ (21,0x1962) EMITTED
        DD     FAR PTR @Op2_1b92$qnv                                                         ; 0x1b48 st3@ (2,0x1b92) EMITTED
        DD     FAR PTR @Op21_19ce$qnv                                                        ; 0x1b4c st3@ (21,0x19ce) EMITTED
        DD     FAR PTR @Op51_1784$qnv                                                        ; 0x1b50 st3@ (51,0x1784) EMITTED
        DD     FAR PTR @Op1_4862$qnv                                                         ; 0x1b54 st3@ (1,0x4862) EMITTED
        DD     FAR PTR @Op51_1821$qnv                                                        ; 0x1b58 st3@ (51,0x1821) EMITTED
        DD     FAR PTR @Op51_1849$qnv                                                        ; 0x1b5c st3@ (51,0x1849) EMITTED
        DD     FAR PTR @Op51_1871$qnv                                                        ; 0x1b60 st3@ (51,0x1871) EMITTED
        DD     FAR PTR @Op9_0c1a$qnv                                                         ; 0x1b64 st3@ (9,0xc1a) EMITTED
        DD     FAR PTR @Op1_4862$qnv                                                         ; 0x1b68 st3@ (1,0x4862) EMITTED
        DD     FAR PTR @Op1_4862$qnv                                                         ; 0x1b6c st3@ (1,0x4862) EMITTED
        DB 018h, 000h, 05ch, 000h                                                            ; 0x1b70
        DD     FAR PTR @Op21_1b78$qnv                                                        ; 0x1b74 st3@ (21,0x1b78) EMITTED
@Op21_1b78$qnv:
        DB 08bh, 0dch, 036h, 083h, 047h                                                      ; 0x1b78
        DB 004h, 0e8h, 0eah, 0ffh, 0ffh, 000h, 000h        ; 0x1b7d | st3@ (21,0x18fa) park @0x1b80

SEG21C  ENDS
        END
