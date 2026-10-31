; O18_1721.ASM - MAIN16.DLL ord-18 cell [0x1721,0x1948) (551 B of 7962; seg 18 gid 0x1088, the 3-fn chain [0x1721..0x1883) (1721/176a/17af) + run [0x1883,0x1948)).
; Segment md5 e4133980c8da009cce8bf5fd64226851. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 13: st2 x3, st3 x7, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG18C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG18C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1721 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=0, data=1, record-demand asserted):
;   @Op18_18e4$qnv@0x18e4


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op18_11a8$qnv:FAR

SEG18C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG18C

        PUBLIC  @Op18_18e4$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x1721 | st2@ (57,0x0f42) park @0x1722
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x172d st3@ (1,0x4106) EMITTED
        DB 0b2h, 001h, 066h, 083h, 07eh, 006h, 004h, 074h, 023h, 066h, 083h, 07eh, 006h, 007h; 0x1732
        DB 074h, 01ch, 066h, 083h, 07eh, 006h, 00eh, 074h, 015h, 066h, 083h, 07eh, 006h, 003h; 0x1740
        DB 074h, 00eh, 066h, 083h, 07eh, 006h, 00dh, 074h, 007h, 066h, 083h, 07eh, 006h, 00bh; 0x174e
        DB 075h, 004h, 0b2h, 001h, 0ebh, 002h, 0b2h, 000h, 08ah, 0c2h, 01fh, 05dh, 04dh, 0cbh; 0x175c
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x176a | st2@ (57,0x0f42) park @0x176b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1776 st3@ (1,0x4106) EMITTED
        DB 066h, 068h, 001h, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh; 0x177b
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 002h, 083h, 0c4h, 008h, 066h, 068h, 06fh, 032h; 0x1789
        DB 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x1797
        DB 09fh, 06ch, 002h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x17a5 | st2@ (57,0x0f42) park @0x17b0
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x17b3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x17bb st3@ (1,0x4106) EMITTED
        DB 066h, 068h, 065h, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh; 0x17c0
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 068h, 066h, 032h; 0x17ce
        DB 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x17dc
        DB 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 068h, 067h, 032h, 000h, 000h, 0ffh, 076h; 0x17ea
        DB 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h; 0x17f8
        DB 0c4h, 008h, 066h, 068h, 069h, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x1806
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 068h; 0x1814
        DB 06ah, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh; 0x1822
        DB 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 068h, 06ch, 032h, 000h, 000h; 0x1830
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 070h; 0x183e
        DB 002h, 083h, 0c4h, 008h, 066h, 068h, 06dh, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh; 0x184c
        DB 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h; 0x185a
        DB 066h, 068h, 0c9h, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh; 0x1868
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 068h, 0cbh, 032h; 0x1876
        DB 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x1884
        DB 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 068h, 0cch, 032h, 000h, 000h, 0ffh, 076h; 0x1892
        DB 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h; 0x18a0
        DB 0c4h, 008h, 066h, 068h, 0ceh, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x18ae
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 068h; 0x18bc
        DB 0cdh, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh; 0x18ca
        DB 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh           ; 0x18d8
@Op18_18e4$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                               ; 0x18e4
        DD     FAR PTR @Op18_11a8$qnv                                                       ; 0x18ea st3@ (18,0x11a8) EMITTED
        DB 048h, 06fh, 062h, 06fh, 04ch, 069h, 074h, 065h, 044h, 069h, 061h, 06ch, 06fh, 067h; 0x18ee
        DB 020h, 02ah, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x18fc | st3@ (4,0x2908) park @0x1900
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h; 0x190a | st3@ (4,0x294a) park @0x190e
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h; 0x1918 | st3@ (4,0x294a) park @0x191c
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h; 0x1926
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h; 0x1934 | st5@ (18,0x1900) park @0x1936; st5@ (18,0x190e) park @0x193e
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh                                               ; 0x1942 | st5@ (18,0x191c) park @0x1946

SEG18C  ENDS
        END
