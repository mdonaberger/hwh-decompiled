; O17_05B7.ASM - MAIN16.DLL ord-17 cell [0x05b7,0x085a) (675 B of 10040; seg 17 gid 0x1080, fn [0x05c9,0x0785) + fn [0x0785,0x085a) + head run [0x05b7,0x05c9) - BYTE at the odd seam).
; Segment md5 7be16c8d3e812eb33d21622076f3683b. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 5: st2 x2, st3 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op17_ rows in any
; skel27 cell; the landed inbound demand is 4
; records from 2 LANDED sources (by-st st2 3 / st3 1;
; distinct target offsets 2; top 0x26b0 x3, 0x0c51 x1) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O17_ cells take the provider PUBLICs at that round).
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
; BYTE SEGDEF (start 0x05b7 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG17C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG17C

        DB 001h, 000h, 000h, 000h, 002h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 03fh, 004h ; 0x05b7
        DB 0b1h, 004h, 022h, 005h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x05c5 | st2@ (57,0x087e) park @0x05ca
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 033h, 0d2h, 0e9h, 09bh, 001h, 08bh, 0c2h ; 0x05d3 | st3@ (1,0x4106) park @0x05d6
        DB 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 018h, 000h, 000h, 08bh ; 0x05e1
        DB 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 02ch, 000h, 000h ; 0x05ef
        DB 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 040h, 000h ; 0x05fd
        DB 000h, 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 054h ; 0x060b
        DB 000h, 000h, 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h ; 0x0619
        DB 068h, 000h, 000h, 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h ; 0x0627
        DB 047h, 07ch, 000h, 000h, 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h ; 0x0635
        DB 0c7h, 087h, 090h, 000h, 000h, 000h, 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h ; 0x0643
        DB 0d8h, 026h, 0c7h, 087h, 0a4h, 000h, 000h, 000h, 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh ; 0x0651
        DB 006h, 003h, 0d8h, 026h, 0c7h, 087h, 0b8h, 000h, 000h, 000h, 08bh, 0c2h, 003h, 0c0h ; 0x065f
        DB 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h, 0cch, 000h, 000h, 000h, 08bh, 0c2h ; 0x066d
        DB 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h, 0e0h, 000h, 000h, 000h ; 0x067b
        DB 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h, 0f4h, 000h ; 0x0689
        DB 000h, 000h, 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h ; 0x0697
        DB 008h, 001h, 000h, 000h, 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h ; 0x06a5
        DB 0c7h, 087h, 01ch, 001h, 000h, 000h, 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h ; 0x06b3
        DB 0d8h, 026h, 0c7h, 087h, 030h, 001h, 000h, 000h, 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh ; 0x06c1
        DB 006h, 003h, 0d8h, 026h, 0c7h, 087h, 044h, 001h, 000h, 000h, 08bh, 0c2h, 003h, 0c0h ; 0x06cf
        DB 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h, 058h, 001h, 000h, 000h, 08bh, 0c2h ; 0x06dd
        DB 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h, 06ch, 001h, 000h, 000h ; 0x06eb
        DB 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h, 080h, 001h ; 0x06f9
        DB 000h, 000h, 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h ; 0x0707
        DB 094h, 001h, 000h, 000h, 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h ; 0x0715
        DB 0c7h, 087h, 0a8h, 001h, 000h, 000h, 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h ; 0x0723
        DB 0d8h, 026h, 0c7h, 087h, 0bch, 001h, 000h, 000h, 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh ; 0x0731
        DB 006h, 003h, 0d8h, 026h, 0c7h, 087h, 0d0h, 001h, 000h, 000h, 08bh, 0c2h, 003h, 0c0h ; 0x073f
        DB 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h, 0e4h, 001h, 000h, 000h, 08bh, 0c2h ; 0x074d
        DB 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h, 0f8h, 001h, 000h, 000h ; 0x075b
        DB 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h, 00ch, 002h ; 0x0769
        DB 000h, 000h, 042h, 083h, 0fah, 00ah, 00fh, 08ch, 05eh, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0777
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 012h, 000h, 09ah ; 0x0785 | st2@ (57,0x087e) park @0x0786
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 028h, 002h ; 0x0793 | st3@ (1,0x4106) park @0x0793
        DB 026h, 0c6h, 007h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h ; 0x07a1
        DB 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h ; 0x07af | st3@ (40,0x0c72) park @0x07b1
        DB 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 006h, 066h, 089h, 046h, 0f6h, 066h ; 0x07bd
        DB 08bh, 046h, 0f6h, 066h, 089h, 046h, 0f2h, 0c4h, 05eh, 0f2h, 026h, 08bh, 07fh, 01eh ; 0x07cb
        DB 0beh, 0ffh, 0ffh, 06ah, 004h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 05ch, 005h ; 0x07d9
        DB 083h, 0c4h, 002h, 03dh, 001h, 000h, 075h, 00dh, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x07e7
        DB 087h, 020h, 002h, 066h, 089h, 046h, 0f2h, 0c4h, 05eh, 0f2h, 026h, 08bh, 047h, 024h ; 0x07f5
        DB 06bh, 0c0h, 064h, 089h, 046h, 0f0h, 0c4h, 05eh, 0f2h, 026h, 08bh, 07fh, 01eh, 08bh ; 0x0803
        DB 036h, 090h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 080h, 005h, 089h, 056h ; 0x0811
        DB 0eeh, 089h, 046h, 0ech, 0ebh, 010h, 057h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x081f
        DB 05ch, 005h, 083h, 0c4h, 002h, 040h, 08bh, 0f0h, 03bh, 036h, 090h, 008h, 075h, 01fh ; 0x082d
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 080h, 005h, 066h, 0c1h, 0e0h, 010h, 066h ; 0x083b
        DB 00fh, 0ach, 0d0h, 010h, 066h, 08bh, 056h, 0ech, 066h, 083h, 0c2h, 03ch, 066h, 03bh ; 0x0849
        DB 0c2h, 07ch, 0cbh                                ; 0x0857

SEG17C  ENDS
        END
