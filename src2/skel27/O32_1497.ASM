; O32_1497.ASM - MAIN16.DLL ord-32 cell [0x1497,0x1736) (671 B of 7124; seg 32 gid 0x10f8, run [0x1497,0x14bb) + fn [0x14bb,0x151a) + the 540-B run [0x151a,0x1736)).
; Segment md5 82698bdc39420a84cf068d6ae0824ade. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 15: st2 x2, st3 x11, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG32C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG32C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1497 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op32_14bb$qnv@0x14bb


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op5_095b$qnv:FAR
        EXTRN   @Op5_09c9$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR
        EXTRN   @Op32_18c0$qnv:FAR

SEG32C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG32C

        PUBLIC  @Op32_14bb$qnv

        DD     FAR PTR @Op32_18c0$qnv                                                       ; 0x1497 st3@ (32,0x18c0) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x149b
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x14a9
        DB 000h, 000h, 0ffh, 0ffh                                                           ; 0x14b7
@Op32_14bb$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x14bb | st2@ (57,0x2200) park @0x14bc; st5@ (32,0x1497) park @0x14b9
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 048h, 000h                                          ; 0x14c1 | st2@ (32,0x0000) park @0x14ce
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x14c8 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x14cd | st2@ (32,0x0000) park @0x14ce; st5@ (32,0x14a5) park @0x14d1
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x14d3 st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh, 01eh, 0ffh, 00fh, 084h, 043h, 002h, 0c6h; 0x14d8
        DB 046h, 0d7h, 000h, 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h, 0e9h, 0a4h, 000h; 0x14e6
        DB 066h, 08bh, 046h, 0d8h, 066h, 089h, 046h, 0c6h, 066h, 0ffh, 076h, 0c6h, 08bh, 046h; 0x14f4
        DB 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h                                    ; 0x1502
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x150a st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0cch, 089h, 046h, 0cah, 0c4h, 05eh, 0cah, 066h, 026h; 0x150f
        DB 08bh, 047h, 008h, 066h, 089h, 046h, 0c2h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h; 0x151d
        DB 01eh, 066h, 089h, 046h, 0beh, 0c4h, 05eh, 0cah, 066h, 026h, 08bh, 047h, 008h, 0c4h; 0x152b
        DB 05eh, 0cah, 066h, 026h, 003h, 047h, 004h, 066h, 089h, 046h, 0bah, 0c4h, 05eh, 00ah; 0x1539
        DB 066h, 026h, 08bh, 047h, 01eh, 0c4h, 05eh, 00ah, 066h, 026h, 003h, 047h, 01ah, 066h; 0x1547
        DB 089h, 046h, 0b6h, 066h, 08bh, 046h, 0bah, 066h, 03bh, 046h, 0beh, 075h, 002h, 0ebh; 0x1555
        DB 01ah, 066h, 08bh, 046h, 0c2h, 066h, 03bh, 046h, 0b6h, 075h, 026h, 0c4h, 05eh, 00ah; 0x1563
        DB 066h, 026h, 08bh, 047h, 01ah, 0c4h, 05eh, 0cah, 066h, 026h, 029h, 047h, 008h, 0c4h; 0x1571
        DB 05eh, 00ah, 066h, 026h, 08bh, 047h, 01ah, 0c4h, 05eh, 0cah, 066h, 026h, 001h, 047h; 0x157f
        DB 004h, 0c6h, 046h, 0d7h, 001h, 0ebh, 014h, 066h, 0ffh, 046h, 0d8h, 0c4h, 05eh, 006h; 0x158d
        DB 066h, 026h, 08bh, 047h, 02bh, 066h, 03bh, 046h, 0d8h, 00fh, 087h, 04ch, 0ffh, 080h; 0x159b
        DB 07eh, 0d7h, 000h, 075h, 071h, 06ah, 00ch                                          ; 0x15a9
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x15b0 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 031h, 0c7h; 0x15b5
        DB 046h, 0e8h, 00eh, 000h, 0c4h, 05eh, 00ah, 066h, 026h, 0ffh, 077h, 01eh, 0c4h, 05eh; 0x15c3
        DB 00ah, 066h, 026h, 0ffh, 077h, 01ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 090h, 00eh; 0x15d1
        DB 0e8h, 0ech, 001h, 083h, 0c4h, 00ch, 066h, 036h, 083h, 02eh, 010h, 000h, 002h, 0c7h; 0x15df
        DB 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h; 0x15ed
        DB 0cch, 089h, 046h, 0cah, 066h, 08bh, 046h, 0cah, 066h, 089h, 046h, 0c6h, 0ffh, 076h; 0x15fb
        DB 0c8h, 0ffh, 076h, 0c6h, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h; 0x1609
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x1617 st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h, 0e9h, 0e0h, 000h; 0x161c
        DB 066h, 08bh, 046h, 0d8h, 066h, 089h, 046h, 0d2h, 066h, 0ffh, 076h, 0d2h, 08bh, 046h; 0x162a
        DB 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h                                    ; 0x1638
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x1640 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 066h, 026h, 08bh, 047h, 004h, 066h, 08bh; 0x1645
        DB 056h, 0d8h, 066h, 042h, 066h, 089h, 056h, 0ceh, 066h, 050h, 066h, 0ffh, 076h, 0ceh; 0x1653
        DB 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h                        ; 0x1661
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x166b st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 066h, 058h, 066h, 026h, 03bh, 047h, 004h; 0x1670
        DB 00fh, 08eh, 084h, 000h, 066h, 08bh, 046h, 0d8h, 066h, 089h, 046h, 0c6h, 066h, 0ffh; 0x167e
        DB 076h, 0c6h, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h            ; 0x168c
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x1698 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0cch, 089h, 046h, 0cah, 066h, 08bh, 046h, 0d8h, 066h; 0x169d
        DB 040h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 02bh, 072h, 022h, 066h, 08bh, 046h; 0x16ab
        DB 0cah, 066h, 089h, 046h, 0c2h, 0ffh, 076h, 0c4h, 0ffh, 076h, 0c2h, 08bh, 046h, 006h; 0x16b9
        DB 005h, 027h, 000h, 0ffh, 076h, 008h, 050h                                          ; 0x16c7
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x16ce st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 02eh, 066h, 08bh, 046h, 0d8h, 066h, 040h, 066h, 089h, 046h; 0x16d3
        DB 0beh, 066h, 08bh, 046h, 0cah, 066h, 089h, 046h, 0bah, 066h, 0ffh, 076h, 0beh, 0ffh; 0x16e1
        DB 076h, 0bch, 0ffh, 076h, 0bah, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h; 0x16ef
        DB 050h                                                                              ; 0x16fd
        CALL   FAR PTR @Op5_09c9$qnv                                                         ; 0x16fe st3@ (5,0x9c9) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 0ffh, 046h, 0d8h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h; 0x1703
        DB 02bh, 066h, 048h, 066h, 03bh, 046h, 0d8h, 00fh, 087h, 00eh, 0ffh, 0c4h, 05eh, 00ah; 0x1711
        DB 066h, 026h, 0c7h, 047h, 01eh, 0ffh, 0ffh, 0ffh, 0ffh, 08bh, 046h, 0dch, 036h, 0a3h; 0x171f
        DB 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                              ; 0x172d

SEG32C  ENDS
        END
