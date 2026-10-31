; O4_025C.ASM - MAIN16.DLL ord-4 cell [0x025c,0x0403) (423 B of 11791; seg 4 gid 0x1018, fn [0x02f8,0x0403) + head run [0x025c,0x02f8)).
; Segment md5 1a95d09a1a9be709712cf6ca95b11539. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 23: st2 x2, st2+add x1, st3 x14, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op4_ rows in any
; skel27 cell; the landed inbound demand is 1037
; records from 39 LANDED sources (by-st st3 1037;
; distinct target offsets 18; top 0x294a x587, 0x2908 x384, 0x2d35 x12, 0x2c69 x12) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O4_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; the
; SEG08C block then the SEG04C block as the wave-W4A group AFTER
; the wave-W3E group (uniform cost-rank order: ord 8 rank 42, then
; ord 4 rank 44; after the W1/W2/W3A/W3B/W3C/W3D/W3E groups - all
; between the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in
; S27CUT-A.RSP); LINK A ONLY; SEG27A.ASM's SEG08C/SEG04C stub
; bytes retire (empty SEGDEFs retained - the stub-byte retirement
; law).  See src2/target/w4a-manifest.md for the full
; choreography, census reconciliation, and the hub verdicts.
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

        EXTRN   @Op2_1c54$qnv:FAR

SEG04C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG04C

        DB 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x025c | st3@ (2,0x1c54) park @0x025c
        DD     FAR PTR @Op2_1c54$qnv                                                         ; 0x026a st3@ (2,0x1c54) EMITTED
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x026e | st3@ (2,0x1c54) park @0x0278
        DB 087h, 020h, 0f2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x027c | st3@ (2,0x1c54) park @0x0286
        DB 087h, 020h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x028a | st3@ (4,0x295d) park @0x0294
        DB 087h, 020h, 0eah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0298
        DB 0cch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x02a6
        DB 021h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x02b4 | st5@ (4,0x025c) park @0x02b6
        DB 005h, 000h, 021h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x02c2 | st5@ (4,0x026a) park @0x02c6
        DB 026h, 000h, 005h, 000h, 021h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h; 0x02d0 | st5@ (4,0x0278) park @0x02d6
        DB 0ffh, 0ffh, 036h, 000h, 005h, 000h, 021h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h; 0x02de | st5@ (4,0x0286) park @0x02e6
        DB 000h, 000h, 0ffh, 0ffh, 046h, 000h, 005h, 000h, 021h, 000h, 0ffh, 0ffh, 0b8h, 0ffh; 0x02ec | st2@ (57,0x01c6) park @0x02f9; st5@ (4,0x0294) park @0x02f6
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 086h, 000h, 09ah, 0ffh, 0ffh; 0x02fa | st3@ (1,0x4106) park @0x0306
        DB 000h, 000h, 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h; 0x0308 | st5@ (4,0x02a2) park @0x0310; st2@ (4,0x0000) park @0x030d; st3@ (55,0x0000) park @0x0313
        DB 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 017h, 068h, 000h, 001h, 09ah, 0ffh, 0ffh; 0x0316 | st3@ (1,0x402a) park @0x0322
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh; 0x0324
        DB 084h, 0b6h, 006h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h; 0x0332
        DB 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah; 0x0340
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h; 0x034e | st3@ (48,0x1c38) park @0x034e
        DB 000h, 000h, 026h, 0c7h, 007h, 0c9h, 02ah, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 008h; 0x035c | st2@ (4,0x2ac1) park @0x035c
        DB 0ffh, 076h, 006h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah; 0x036a
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 08bh, 046h, 014h, 005h, 002h, 000h, 050h; 0x0378 | st3@ (12,0x1c58) park @0x0378
        DB 08bh, 046h, 012h, 005h, 006h, 000h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh; 0x0386
        DB 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x0394 | st3@ (12,0x1c58) park @0x039e
        DB 083h, 0c4h, 00ch, 08bh, 046h, 006h, 005h, 048h, 000h, 0ffh, 076h, 008h, 050h, 09ah; 0x03a2
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 073h, 000h, 0ffh; 0x03b0 | st3@ (27,0x1594) park @0x03b0
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h; 0x03be | st3@ (27,0x1594) park @0x03c2
        DB 005h, 0ceh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x03cc | st3@ (27,0x1594) park @0x03d4
        DB 004h, 066h, 08bh, 046h, 006h, 066h, 0a3h, 038h, 04fh, 0c4h, 05eh, 006h, 026h, 0c6h; 0x03da
        DB 087h, 0fah, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0fbh, 000h, 000h, 08bh; 0x03e8
        DB 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 018h, 089h, 046h, 0cah, 089h, 056h      ; 0x03f6

SEG04C  ENDS
        END
