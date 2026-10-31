; O11_05C5.ASM - MAIN16.DLL ord-11 cell [0x05c5,0x0817) (594 B of 10840; seg 11 gid 0x1050, fn [0x05c5,0x06ac) + fn [0x06ac,0x06c1) + fn [0x06c1,0x0734) + fn [0x0734,0x0762) + fn [0x0762,0x0817) - BYTE at the odd seam).
; Segment md5 a77fbb1e18e28511befce8f6fac653e1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 23: st2 x5, st2+add x1, st3 x17; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op11_ rows in any
; skel27 cell; the landed inbound demand is 47
; records from 3 LANDED sources (by-st st3 47;
; distinct target offsets 28; top 0x2855 x6, 0x2882 x6, 0x098f x5, 0x2933 x4) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O11_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; the
; SEG17C block then the SEG11C block as the wave-W4B group AFTER
; the wave-W4A group (uniform cost-rank order: ord 17 rank 39,
; then ord 11 rank 41; after the W1/W2/W3A/W3B/W3C/W3D/W3E/W4A
; groups - all between the wave-W1B block at O54_0EA8.OBJ+ and
; T50TRIO.OBJ in S27CUT-A.RSP); LINK A ONLY; SEG27A.ASM's
; SEG17C/SEG11C stub bytes retire (empty SEGDEFs retained - the
; stub-byte retirement law).  See src2/target/w4b-manifest.md for
; the full choreography, census reconciliation, and the hub
; verdicts.
; BYTE SEGDEF (start 0x05c5 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG11C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG11C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x05c5 | st3@ (1,0x4106) park @0x05d2; st2@ (57,0x05ea) park @0x05c6
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h ; 0x05d3
        DB 083h, 07eh, 006h, 000h, 00fh, 084h, 0beh, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x05e1
        DB 002h, 000h, 000h, 026h, 0c7h, 007h, 080h, 029h, 06ah, 002h, 08bh, 046h, 006h, 005h ; 0x05ef | st2@ (11,0x2978) park @0x05f0
        DB 082h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x05fd | st3@ (12,0x1d01) park @0x0604
        DB 06ah, 002h, 08bh, 046h, 006h, 005h, 073h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x060b | st3@ (12,0x1d01) park @0x0618
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 064h, 000h ; 0x0619
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h ; 0x0627 | st3@ (12,0x1d01) park @0x062c
        DB 08bh, 046h, 006h, 005h, 055h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0635 | st3@ (12,0x1d01) park @0x0640
        DB 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 046h, 000h, 0ffh, 076h ; 0x0643
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h ; 0x0651 | st3@ (12,0x1d01) park @0x0654
        DB 006h, 005h, 017h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x065f | st3@ (48,0x0308) park @0x0668
        DB 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h ; 0x066d
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x067b | st3@ (12,0x1d01) park @0x067c
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h ; 0x0689 | st3@ (7,0x0876) park @0x068c
        DB 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0697 | st3@ (1,0x3f8a) park @0x06a0
        DB 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x06a5 | st2@ (57,0x05ea) park @0x06ad
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x06b3 | st3@ (1,0x4106) park @0x06b9
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x06c1 | st2@ (57,0x05ea) park @0x06c2
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 095h, 000h, 066h ; 0x06cf | st3@ (1,0x4106) park @0x06cf
        DB 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x06dd | st3@ (12,0x0b95) park @0x06e7
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 024h, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 03dh ; 0x06eb
        DB 000h, 074h, 01ah, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h ; 0x06f9
        DB 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh ; 0x0707
        DB 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 011h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0715
        DB 076h, 006h, 090h, 00eh, 0e8h, 038h, 000h, 083h, 0c4h, 006h, 08dh, 066h, 0feh, 01fh ; 0x0723
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0731 | st2@ (57,0x05ea) park @0x0735
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 001h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x073f | st3@ (52,0x1147) park @0x0748; st3@ (1,0x4106) park @0x0741
        DB 0c4h, 002h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 010h, 001h ; 0x074d
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x075b | st2@ (57,0x05ea) park @0x0763
        DB 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 05eh ; 0x0769 | st3@ (1,0x4106) park @0x0770
        DB 00ah, 083h, 0fbh, 029h, 077h, 01ch, 003h, 0dbh, 02eh, 0ffh, 0a7h, 017h, 008h, 033h ; 0x0777
        DB 0f6h, 0ebh, 020h, 0beh, 001h, 000h, 0ebh, 01bh, 0beh, 002h, 000h, 0ebh, 016h, 0beh ; 0x0785
        DB 003h, 000h, 0ebh, 011h, 0ebh, 00ch, 01eh, 068h, 0eah, 005h, 09ah, 0ffh, 0ffh, 000h ; 0x0793 | st3@ (29,0x1963) park @0x079e
        DB 000h, 083h, 0c4h, 004h, 0beh, 004h, 000h, 0c4h, 05eh, 006h, 026h, 039h, 0b7h, 099h ; 0x07a1
        DB 000h, 074h, 05dh, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 0c4h, 05eh, 006h ; 0x07af
        DB 026h, 0c4h, 09fh, 095h, 000h, 026h, 0c4h, 05fh, 055h, 026h, 08bh, 057h, 020h, 06bh ; 0x07bd
        DB 0d2h, 005h, 003h, 0c2h, 003h, 0c6h, 005h, 01eh, 000h, 089h, 046h, 0fch, 08bh, 046h ; 0x07cb
        DB 008h, 08bh, 056h, 006h, 083h, 0c2h, 073h, 089h, 046h, 0fah, 089h, 056h, 0f8h, 0ffh ; 0x07d9
        DB 076h, 0fch, 0c4h, 05eh, 0f8h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h ; 0x07e7
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 006h, 0c4h, 05eh, 0f8h, 026h ; 0x07f5
        DB 0c6h, 047h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 089h, 0b7h, 099h, 000h, 05eh, 08dh ; 0x0803
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh              ; 0x0811

SEG11C  ENDS
        END
