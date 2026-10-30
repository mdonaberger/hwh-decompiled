; O11_2933.ASM - MAIN16.DLL ord-11 cell [0x2933,0x2a58) (293 B of 10840; seg 11 gid 0x1050, fn [0x2933,0x2978) + tail run [0x2978,0x2a58) - BYTE at the odd seam, segment total 10840 even).
; Segment md5 a77fbb1e18e28511befce8f6fac653e1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 22: st2 x1, st3 x21; far-call sites 0.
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
; BYTE SEGDEF (start 0x2933 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

        EXTRN   @Op7_0977$qnv:FAR

SEG11C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG11C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h, 09ah; 0x2933 | st2@ (57,0x05ea) park @0x2934
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 005h, 002h; 0x2941 | st3@ (1,0x4106) park @0x2941
        DB 000h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh; 0x294f
        DB 008h, 001h, 083h, 0c4h, 006h, 066h, 08bh, 046h, 0fah, 066h, 0bbh, 002h, 000h, 000h; 0x295d
        DB 000h, 066h, 099h, 066h, 0f7h, 0fbh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; pre-split piece
; MINTS T4T5Ledger16 (readout 025): @Op11_2978$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op11_2978$qnv
@Op11_2978$qnv:
        DB 0ffh ; 0x296b | st3@ (11,0x29a0) park @0x2978

        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h; 0x2979 | st3@ (11,0x03e5) park @0x2984; st3@ (11,0x05c5) park @0x2980
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h                              ; 0x2987 | st3@ (11,0x1c66) park @0x2994; st3@ (7,0x08f2) park @0x298c; st3@ (11,0x26cc) park @0x2988
        DD     FAR PTR @Op7_0977$qnv                                                         ; 0x2990 st3@ (7,0x977) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0a6h, 000h; 0x2994 | st3@ (11,0x1c66) park @0x2994; st3@ (7,0x09dc) park @0x299c; st3@ (11,0x19b1) park @0x2998
        DB 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 036h, 000h, 042h, 000h, 000h, 000h; 0x29a2
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 019h, 000h, 019h, 000h; 0x29b0
        DB 0ffh, 0ffh, 000h, 000h, 005h, 000h, 046h, 000h, 043h, 068h, 061h, 072h, 061h, 063h; 0x29be | st3@ (11,0x05c5) park @0x29be
        DB 074h, 065h, 072h, 049h, 06dh, 061h, 067h, 065h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x29cc | st3@ (4,0x2cf1) park @0x29d6
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x29da | st3@ (4,0x2a35) park @0x29e6
        DB 000h, 000h, 008h, 000h, 0ffh, 0ffh, 000h, 000h, 017h, 000h, 0ffh, 0ffh, 000h, 000h; 0x29e8 | st3@ (4,0x2a35) park @0x29f2; st3@ (11,0x2a14) park @0x29ec
        DB 046h, 000h, 0ffh, 0ffh, 000h, 000h, 055h, 000h, 0ffh, 0ffh, 000h, 000h, 064h, 000h; 0x29f6 | st3@ (4,0x2a35) park @0x29fe; st3@ (4,0x2a35) park @0x29f8
        DB 0ffh, 0ffh, 000h, 000h, 073h, 000h, 0ffh, 0ffh, 000h, 000h, 082h, 000h, 000h, 000h; 0x2a04 | st3@ (4,0x2a35) park @0x2a04; st3@ (4,0x2a35) park @0x2a0a
        DB 000h, 000h, 02fh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h; 0x2a12
        DB 03ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x2a20
        DB 004h, 000h, 004h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 040h, 000h, 053h, 065h; 0x2a2e | st3@ (48,0x0308) park @0x2a32
        DB 071h, 075h, 065h, 06eh, 063h, 065h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h; 0x2a3c | st3@ (4,0x2a35) park @0x2a44
        DB 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x2a4a

SEG11C  ENDS
        END
