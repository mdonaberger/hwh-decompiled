; O40_260D.ASM - MAIN16.DLL ord-40 cell [0x260d,0x26f7) (234 B of 9975; seg 40 gid 0x1138, fn [0x260d,0x2634) + tail run [0x2634,0x26f7) - BYTE at the odd seam, segment total 9975 odd).
; Segment md5 09a5f3af5d93dc450cddc5279a3bcbd5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x1, st3 x24; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op40_ rows in any
; skel27 cell; the landed inbound demand is 79
; records from 13 LANDED sources (by-st st2 12 / st3 67;
; distinct target offsets 30; top 0x0cad x21, 0x0c72 x5, 0x204a x4, 0x0cff x4) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O40_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes; lane WireW4c owns
; the wire files): TASM /ml /t; the SEG40C block then the SEG42C
; block as the wave-W4D group AFTER the wave-W4C group (uniform
; cost-rank order: ord 40 rank 43, then ord 42 rank 45; after the
; W1/W2/W3A/W3B/W3C/W3D/W3E/W4A/W4B/W4C groups - all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in
; S27CUT-A.RSP); LINK A ONLY; SEG27B.ASM's SEG40C stub byte (lines
; 100-102) AND SEG42C stub byte (lines 111-113) retire (empty
; SEGDEFs retained - the stub-byte retirement law; the SEG41C/
; SEG43C blocks in the same file are the in-file precedent).  The
; pre-flight found NO PQ0E6E-class partial carrier for either
; segment - zero -zCSEG40C/-zCSEG42C tokens exist; nothing else
; to pull from any RSP tail.  See src2/target/w4d-manifest.md for
; the full choreography, the per-ord DD-flags note, census
; reconciliation, and the hub verdicts.
; BYTE SEGDEF (start 0x260d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

        PUBLIC  @Op40_260d$qnv, @Op40_2683$qnv, @Op40_2693$qnv, @Op40_26a3$qnv, @Op40_26b3$qnv
        PUBLIC  @O40_260d$qusus
SEG40C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG40C

@Op40_260d$qnv:
@O40_260d$qusus:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah, 0FFh  ; 0x260d | 0x260d | 0x260d | st3@ (1,0x4106) park @0x261a; st2@ (57,0x2958) park @0x260e
        DB 0ffh, 000h, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 090h, 002h, 0c4h, 05eh ; 0x261b
        DB 006h, 026h, 0c6h, 087h, 0bch, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 004h, 000h, 090h ; 0x2629
        DB 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 053h, 06eh, 064h, 04ch, 069h, 073h, 074h ; 0x2637 | st3@ (38,0x0a44) park @0x263a
        DB 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 04dh ; 0x2645 | st3@ (33,0x0646) park @0x264e
        DB 061h, 069h, 06eh, 074h, 065h, 06eh, 061h, 06eh, 063h, 065h, 052h, 065h, 063h, 06fh ; 0x2653
        DB 072h, 064h, 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h ; 0x2661 | st3@ (35,0x226a) park @0x266c
        DB 000h, 054h, 06fh, 06bh, 065h, 06eh, 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h ; 0x266f
        DB 069h, 06fh, 06eh, 020h, 02ah, 000h                                                ; 0x267d
; MINTS TQ4Ledger16 (dev2 tail-of-queue, ord-41 additive homes - the 0x10-stride
; quad, true-splits at +6/+8/+10/+12, zero image bytes, the 104 sec-2 edit class):
@Op40_2683$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                                    ; 0x2683 tail of the split row | st3@ (8,0x21e9) park @0x2683
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h                                    ; 0x268b
@Op40_2693$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h                                                ; 0x2693 tail of the split row | st3@ (41,0x1118) park @0x268f; st3@ (41,0x104b) park @0x268b; st3@ (20,0x1e39) park @0x2693
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h                        ; 0x2699
@Op40_26a3$qnv:
        DB 0ffh, 0ffh, 000h, 000h                                                            ; 0x26a3 tail of the split row | st3@ (41,0x0b82) park @0x269f; st3@ (41,0x0ab5) park @0x269b; st3@ (20,0x1deb) park @0x26a3
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h            ; 0x26a7
@Op40_26b3$qnv:
        DB 0ffh, 0ffh                                                                        ; 0x26b3 tail of the split row | st3@ (41,0x065e) park @0x26af; st3@ (41,0x0591) park @0x26ab; st3@ (20,0x1d91) park @0x26b3
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x26b5 | st3@ (41,0x0106) park @0x26bf; st3@ (41,0x0039) park @0x26bb
; MINTS T4T5Ledger16 (readout 024/025): @Op40_26c3$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op40_26c3$qnv
@Op40_26c3$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x26c3 | st3@ (40,0x0a6f) park @0x26cf; st3@ (40,0x0bd0) park @0x26cb; st3@ (20,0x1d19) park @0x26c3
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x26d1 | st3@ (40,0x0bbb) park @0x26db; st3@ (40,0x0aa5) park @0x26d7; st3@ (40,0x0a90) park @0x26d3
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 01ch, 000h, 0ffh, 0ffh, 000h, 000h, 08bh, 0dch ; 0x26df | st3@ (40,0x26eb) park @0x26e7; st3@ (40,0x07bf) park @0x26df
        DB 036h, 083h, 047h, 004h, 0fch, 090h, 090h, 0e9h, 0c8h, 0e0h ; 0x26ed

SEG40C  ENDS
        END
