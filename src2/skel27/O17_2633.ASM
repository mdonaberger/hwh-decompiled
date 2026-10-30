; O17_2633.ASM - MAIN16.DLL ord-17 cell [0x2633,0x2738) (261 B of 10040; seg 17 gid 0x1080, fn [0x2633,0x26b0) + tail run [0x26b0,0x2738) - BYTE at the odd seam, segment total 10040 even).
; Segment md5 7be16c8d3e812eb33d21622076f3683b. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x1, st3 x17; far-call sites 0.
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
; BYTE SEGDEF (start 0x2633 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

        EXTRN   @Op7_08cf$qnv:FAR

SEG17C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG17C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah; 0x2633 | st2@ (57,0x087e) park @0x2634
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 07eh, 00ah, 0beh, 0ffh, 0ffh, 08bh, 036h; 0x2641 | st3@ (1,0x4106) park @0x2641
        DB 094h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 080h, 005h, 089h, 056h, 0fch; 0x264f
        DB 089h, 046h, 0fah, 0ebh, 00ah, 057h, 00eh, 0e8h, 041h, 0ffh, 083h, 0c4h, 002h, 08bh; 0x265d
        DB 0f0h, 03bh, 036h, 094h, 008h, 075h, 01fh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh; 0x266b
        DB 080h, 005h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 08bh, 056h; 0x2679
        DB 0fah, 066h, 083h, 0c2h, 03ch, 066h, 03bh, 0c2h, 07ch, 0d1h, 089h, 036h, 094h, 008h; 0x2687
        DB 068h, 000h, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 056h, 057h, 00eh, 0e8h, 042h; 0x2695
        DB 0feh, 083h, 0c4h, 00ah, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; pre-split piece
; MINTS TQ2Ledger16 (readout 027): @Op17_26b0$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op17_26b0$qnv
@Op17_26b0$qnv:
        DB 0ffh ; 0x26a3 | st3@ (8,0x2197) park @0x26b0

        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h; 0x26b1 | st3@ (18,0x0106) park @0x26bc; st3@ (18,0x0039) park @0x26b8
        DB 000h ; pre-split piece
; MINTS T4T5Ledger16 (readout 025): @Op17_26c0$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op17_26c0$qnv
@Op17_26c0$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x26bf | st3@ (17,0x030c) park @0x26c8; st3@ (17,0x26f0) park @0x26c0

        DD     FAR PTR @Op7_08cf$qnv                                                         ; 0x26cc st3@ (7,0x8cf) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh; 0x26d0 | st3@ (7,0x0977) park @0x26d8; st3@ (7,0x08f2) park @0x26d4; st3@ (7,0x09ff) park @0x26d0; st3@ (7,0x099a) park @0x26dc
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x26de | st3@ (48,0x1d29) park @0x26e8; st3@ (17,0x03ee) park @0x26e4; st3@ (7,0x09bb) park @0x26e0
        DB 0ffh, 0ffh, 000h, 000h, 02ch, 002h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h; 0x26ec | st3@ (48,0x1d4a) park @0x26ec
        DB 034h, 000h, 040h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x26fa
        DB 000h, 000h, 004h, 000h, 004h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 044h, 000h; 0x2708 | st3@ (17,0x030c) park @0x270e
        DB 049h, 064h, 065h, 061h, 047h, 065h, 06eh, 065h, 072h, 061h, 074h, 06fh, 072h, 000h; 0x2716
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x2724 | st3@ (4,0x2b4f) park @0x2724
        DB 000h, 000h, 000h, 000h, 000h, 000h                                                ; 0x2732

SEG17C  ENDS
        END
