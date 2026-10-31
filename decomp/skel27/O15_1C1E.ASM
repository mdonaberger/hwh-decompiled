; O15_1C1E.ASM - MAIN16.DLL ord-15 cell [0x1c1e,0x1c90) (114 B of 8028; seg 15 gid 0x1070, fn [0x1c1e,0x1c90)).
; Segment md5 aa1aa0490c03dab9228ec23dcaf7a99f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 4: st2 x1, st3 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG15C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG15C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1c1e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG15C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG15C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x1c1e | st2@ (57,0x0846) park @0x1c1f
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 033h, 0ffh, 033h, 0f6h, 033h, 0ffh, 0ebh, 03ch ; 0x1c2c | st3@ (1,0x4106) park @0x1c2c
        DB 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 036h ; 0x1c3a
        DB 06eh, 050h, 0ffh, 036h, 06ch, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1c48 | st3@ (24,0x0ec1) park @0x1c4f
        DB 08bh, 0d8h, 08eh, 0c2h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 06ah, 007h, 0ffh ; 0x1c56
        DB 036h, 046h, 04fh, 0ffh, 036h, 044h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1c64 | st3@ (24,0x0727) park @0x1c6c
        DB 00ah, 003h, 0f8h, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 01eh, 06ch, 050h, 066h, 026h ; 0x1c72
        DB 03bh, 047h, 004h, 072h, 0b5h, 08bh, 0c7h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1c80
        DB 04dh, 0cbh                                      ; 0x1c8e

SEG15C  ENDS
        END
