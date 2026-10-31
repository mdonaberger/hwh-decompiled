; O14_09C2.ASM - MAIN16.DLL ord-14 cell [0x09c2,0x0bc7) (517 B of 7953; seg 14 gid 0x1068, fn [0x0a72,0x0b08) + fn [0x0b44,0x0bc7) + head run [0x09c2,0x0a72) + run [0x0b08,0x0b44)).
; Segment md5 54c773c0c859156a9d09401837326f38. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 36: st2 x4, st3 x25, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG14C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x09c2 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.
; MINTS 004-recw3b (fn=0, data=1, record-demand asserted):
;   @Op14_09de$qnv@0x09de


        .286

        EXTRN   @Op7_03ae$qnv:FAR

SEG14C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG14C

; MINTS T2Ledger16 (readout 022): @Op14_09c2$qnv - the seg-14 0x09c2 additive (cell start)
; (zero image bytes: PUBLIC + LABEL at the cell start).
        PUBLIC  @Op14_09c2$qnv
@Op14_09c2$qnv  LABEL   BYTE

        PUBLIC  @Op14_09de$qnv

        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x09c2 | st3@ (14,0x0966) park @0x09ce; st3@ (14,0x08f9) park @0x09ca; st3@ (14,0x09de) park @0x09c2
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x09d0 | st3@ (14,0x0998) park @0x09d2
        DD     FAR PTR @Op7_03ae$qnv ; 0x09d6 st3@ (7,0x03ae) EMITTED
        DB 0ffh, 0ffh, 000h, 000h ; 0x09da | st3@ (14,0x09ad) park @0x09da
@Op14_09de$qnv:
        DB 026h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 032h, 000h, 03eh, 000h ; 0x09de
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 007h, 000h ; 0x09ec
        DB 007h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 042h, 000h, 041h, 06ch, 065h, 072h ; 0x09fa | st3@ (14,0x08f9) park @0x09fc
        DB 074h, 044h, 069h, 061h, 06ch, 06fh, 067h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h ; 0x0a08 | st3@ (4,0x29a5) park @0x0a10
        DB 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0a16 | st3@ (4,0x2908) park @0x0a20
        DB 016h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh ; 0x0a24 | st3@ (4,0x2908) park @0x0a2a
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h ; 0x0a32 | st3@ (4,0x294a) park @0x0a38
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h ; 0x0a40 | st3@ (4,0x294a) park @0x0a46
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h ; 0x0a4e
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x0a5c | st5@ (14,0x0a38) park @0x0a68; st5@ (14,0x0a2a) park @0x0a60
        DB 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0a6a | st2@ (57,0x07b6) park @0x0a73; st5@ (14,0x0a46) park @0x0a70
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh ; 0x0a78 | st2@ (14,0x0a2a) park @0x0a85; st3@ (1,0x4106) park @0x0a80
        DB 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h ; 0x0a86 | st3@ (55,0x0000) park @0x0a8b; st5@ (14,0x0a54) park @0x0a88
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh ; 0x0a94 | st3@ (34,0x0fa8) park @0x0aa0
        DB 000h, 000h, 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh ; 0x0aa2
        DB 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0ab0 | st3@ (34,0x1486) park @0x0ab8
        DB 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0abe | st3@ (34,0x0fa8) park @0x0ac8
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h ; 0x0acc
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0ada | st3@ (34,0x0f3c) park @0x0ae4
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h ; 0x0ae8
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh ; 0x0af6
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h ; 0x0b04 | st3@ (4,0x2908) park @0x0b08
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0b12 | st3@ (4,0x294a) park @0x0b12
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0b20 | st3@ (4,0x294a) park @0x0b20
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0b2e | st5@ (14,0x0b08) park @0x0b3a
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0b3c | st2@ (57,0x07b6) park @0x0b45; st5@ (14,0x0b20) park @0x0b42
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh ; 0x0b4a | st2@ (14,0x0a2a) park @0x0b57; st3@ (1,0x4106) park @0x0b52
        DB 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h ; 0x0b58 | st3@ (55,0x0000) park @0x0b5d; st5@ (14,0x0b2e) park @0x0b5a
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh ; 0x0b66
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh ; 0x0b74 | st3@ (34,0x0e42) park @0x0b78
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h ; 0x0b82
        DB 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h ; 0x0b90
        DB 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h ; 0x0b9e | st3@ (34,0x0f3c) park @0x0ba3
        DB 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h ; 0x0bac
        DB 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0bba

SEG14C  ENDS
        END
