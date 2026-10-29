; O12_054D.ASM - MAIN16.DLL ord-12 cell [0x054d,0x07a4) (599 B of 8139; seg 12 gid 0x1058, fn [0x054d,0x05d4) + fn [0x05d4,0x0641) + fn [0x0641,0x066b) + fn [0x066b,0x069c) + fn [0x069c,0x06bc) + fn [0x06bc,0x06dc) + fn [0x06dc,0x06fc) + fn [0x06fc,0x071c) + fn [0x071c,0x0740) + fn [0x0740,0x0764) + fn [0x0764,0x0784) + fn [0x0784,0x07a4) - BYTE at the odd seam).
; Segment md5 cb71a503d44326a33c103b3e897d52cc. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 34: st2 x12, st2+add x2, st3 x20; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG12C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG12C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x054d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op12_0641$qnv@0x0641
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @ThingFetch12$qus@0xf4 (iso-true 000c:0641)


        .286

SEG12C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG12C

        PUBLIC  @Op12_0641$qnv
        PUBLIC  @ThingFetch12$qus

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x054d | st3@ (1,0x4106) park @0x055a; st2@ (57,0x0620) park @0x054e
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 059h, 09ah, 0ffh ; 0x055b | st3@ (1,0x402a) park @0x0568
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h ; 0x0569
        DB 074h, 04bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0577 | st3@ (19,0x1518) park @0x0580
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h ; 0x0585 | st2@ (12,0x1271) park @0x058e
        DB 079h, 012h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 019h, 000h, 0ffh, 076h, 008h ; 0x0593
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x05a1 | st3@ (34,0x0e42) park @0x05a3
        DB 047h, 017h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 03fh, 000h, 000h, 0c4h ; 0x05af
        DB 05eh, 006h, 026h, 0c6h, 047h, 03eh, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh ; 0x05bd
        DB 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x05cb | st2@ (57,0x0620) park @0x05d5
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh ; 0x05d9 | st3@ (1,0x4106) park @0x05e1
        DB 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h ; 0x05e7
        DB 046h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 079h ; 0x05f5 | st2@ (12,0x1271) park @0x05fd
        DB 012h, 06ah, 002h, 08bh, 046h, 006h, 005h, 019h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x0603
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0611 | st3@ (34,0x0f3c) park @0x0611
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h ; 0x061f | st3@ (19,0x1596) park @0x0621
        DB 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x062d | st3@ (1,0x3f8a) park @0x0635
        DB 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                                ; 0x063b
@Op12_0641$qnv:
@ThingFetch12$qus:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh                                    ; 0x0641 | st2@ (57,0x0620) park @0x0642
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 001h, 0ffh, 076h, 006h ; 0x0649 | st3@ (1,0x4106) park @0x064e
        DB 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0657 | st3@ (6,0x06c4) park @0x0660
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x0665 | st2@ (57,0x0620) park @0x066c
        DB 08eh, 0d8h, 0b8h, 002h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 001h, 0ffh, 036h ; 0x0673 | st3@ (1,0x4106) park @0x0679
        DB 04ah, 04fh, 0ffh, 036h, 048h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x0681 | st3@ (6,0x0602) park @0x0688
        DB 089h, 046h, 0fch, 08bh, 046h, 0fch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x068f
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x069d | st3@ (1,0x4106) park @0x06a9; st2@ (57,0x0620) park @0x069d
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 047h, 026h, 08bh, 047h, 045h, 01fh ; 0x06ab
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x06b9 | st2@ (57,0x0620) park @0x06bd
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 047h, 026h ; 0x06c7 | st3@ (1,0x4106) park @0x06c9
        DB 08bh, 047h, 045h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x06d5 | st2@ (57,0x0620) park @0x06dd
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h ; 0x06e3 | st3@ (1,0x4106) park @0x06e9
        DB 08bh, 057h, 04bh, 026h, 08bh, 047h, 049h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x06f1 | st2@ (57,0x0620) park @0x06fd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x06ff | st3@ (1,0x4106) park @0x0709
        DB 0c4h, 05eh, 006h, 026h, 08bh, 057h, 04bh, 026h, 08bh, 047h, 049h, 01fh, 05dh, 04dh ; 0x070d
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x071b | st2@ (57,0x0620) park @0x071d
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 055h, 026h, 08bh, 057h ; 0x0729 | st3@ (1,0x4106) park @0x0729
        DB 026h, 026h, 08bh, 047h, 024h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x0737 | st2@ (57,0x0620) park @0x0741
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh ; 0x0745 | st3@ (1,0x4106) park @0x074d
        DB 006h, 026h, 0c4h, 05fh, 055h, 026h, 08bh, 057h, 026h, 026h, 08bh, 047h, 024h, 01fh ; 0x0753
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0761 | st2@ (57,0x0620) park @0x0765
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 053h, 026h ; 0x076f | st3@ (1,0x4106) park @0x0771
        DB 08bh, 047h, 051h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x077d | st2@ (57,0x0620) park @0x0785
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h ; 0x078b | st3@ (1,0x4106) park @0x0791
        DB 08bh, 057h, 053h, 026h, 08bh, 047h, 051h, 01fh, 05dh, 04dh, 0cbh ; 0x0799

SEG12C  ENDS
        END
