; O17_25A8.ASM - MAIN16.DLL ord-17 cell [0x25a8,0x2633) (139 B of 10040; seg 17 gid 0x1080, fn [0x25a8,0x25e5) + fn [0x25e5,0x2633)).
; Segment md5 7be16c8d3e812eb33d21622076f3683b. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 4: st2 x2, st3 x2; far-call sites 0.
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
; WORD SEGDEF (start 0x25a8 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG17C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG17C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x25a8 | st2@ (57,0x087e) park @0x25a9
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 023h, 000h, 083h, 0c4h ; 0x25b6 | st3@ (1,0x4106) park @0x25b6
        DB 002h, 089h, 046h, 0fah, 0ffh, 076h, 0fah, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x25c4
        DB 05ch, 005h, 083h, 0c4h, 002h, 040h, 089h, 046h, 0fch, 08bh, 046h, 0fch, 08dh, 066h ; 0x25d2
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x25e0 | st2@ (57,0x087e) park @0x25e6
        DB 0d8h, 0b8h, 000h, 001h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 07eh, 006h ; 0x25ee | st3@ (1,0x4106) park @0x25f3
        DB 0beh, 001h, 000h, 0c6h, 086h, 0feh, 0feh, 001h, 0ebh, 018h, 068h, 000h, 001h, 016h ; 0x25fc
        DB 08dh, 086h, 0feh, 0feh, 050h, 056h, 057h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x260a
        DB 0cch, 004h, 083h, 0c4h, 00ah, 046h, 080h, 0beh, 0feh, 0feh, 000h, 075h, 0e1h, 083h ; 0x2618
        DB 0eeh, 002h, 08bh, 0c6h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2626

SEG17C  ENDS
        END
