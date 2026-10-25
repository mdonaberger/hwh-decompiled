; O21_1670.ASM - MAIN16.DLL ord-21 cell [0x1670,0x1801) (401 B of 7044; seg 21 gid 0x10a0, fn [0x1670,0x1706) + run [0x1706,0x1742) + fn [0x1742,0x17c5) + run [0x17c5,0x1801)).
; Segment md5 7d2b556a3c592d1a538cb05751481ec6. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st2 x4, st3 x16, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG21C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG21C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1670 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG21C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x1670 | st2@ (57,0x1b06) park @0x1671
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x167d st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1682 | st5@ (21,0x1652) park @0x1686; st2@ (21,0x1628) park @0x1683
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1688 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x168d
        DB 0eeh, 050h                                                                        ; 0x169b
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x169d st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x16a2
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x16b0
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x16b5 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x16ba
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x16c5 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x16ca
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x16d8
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x16e1 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x16e6
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x16f4
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x1702 | st3@ (4,0x2908) park @0x1706
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1710 | st3@ (4,0x294a) park @0x1710
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x171e | st3@ (4,0x294a) park @0x171e
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x172c | st5@ (21,0x1706) park @0x1738
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x173a | st5@ (21,0x171e) park @0x1740; st2@ (57,0x1b06) park @0x1743
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x1748 | st2@ (21,0x1628) park @0x1755
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x174f st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1754 | st5@ (21,0x172c) park @0x1758; st2@ (21,0x1628) park @0x1755
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x175a st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x175f
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x176d
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1775 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x177a
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x1788
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x1796
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x17a0 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x17a5
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x17b3
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x17c1 | st3@ (4,0x2908) park @0x17c5
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x17cf | st3@ (4,0x294a) park @0x17cf
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x17dd | st3@ (4,0x294a) park @0x17dd
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x17eb | st5@ (21,0x17c5) park @0x17f7
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh                                    ; 0x17f9 | st5@ (21,0x17dd) park @0x17ff

SEG21C  ENDS
        END
