; O8_190F.ASM - MAIN16.DLL ord-8 cell [0x190f,0x1a20) (273 B of 9192; seg 8 gid 0x1038, 6 fns [0x190f..0x1a20] + 1 inter-fn runs - BYTE at the odd seam).
; Segment md5 3e49b65f8d6b0e534a71e5f2c45879f4. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 16: st2 x6, st3 x10; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op8_ rows in any
; skel27 cell; the landed inbound demand is 197
; records from 27 LANDED sources (by-st st2 87 / st3 68 / st5 42;
; distinct target offsets 47; top 0x1a05 x50, 0x1bf3 x34, 0x19d1 x26, 0x1bbf x18) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O8_ cells take the provider PUBLICs at that round).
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
; BYTE SEGDEF (start 0x190f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.
; MINTS 002-s2bconv (fn=0, data=2, record-demand asserted; probe s2b boot-3 EMITTABLE):
;   @Op8_19d1$qnv@0x19d1, @Op8_1a05$qnv@0x1a05

        .286

        EXTRN   @Op6_189f$qnv:FAR

SEG08C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG08C

        PUBLIC  @Op8_19d1$qnv, @Op8_1a05$qnv, _O8_1a05, _O8_19d1

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh; 0x190f | st3@ (1,0x4106) park @0x191c; st2@ (57,0x04e4) park @0x1910
        DB 0ffh, 000h, 000h, 06ah, 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 015h, 0ffh, 036h; 0x191d
        DB 04ah, 04fh, 0ffh, 036h, 048h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h; 0x192b | st3@ (6,0x0e3e) park @0x1932
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x1939 | st2@ (57,0x04e4) park @0x193e
        DB 0b8h, 002h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 002h, 0ffh, 036h, 04ah, 04fh; 0x1947 | st3@ (1,0x4106) park @0x194b
        DB 0ffh, 036h, 048h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 089h, 046h; 0x1955 | st3@ (6,0x0602) park @0x195a
        DB 0fch, 08bh, 046h, 0fch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh; 0x1963 | st2@ (57,0x04e4) park @0x196f
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x1971 | st3@ (1,0x4106) park @0x197b
        DB 06ah, 002h, 0ffh, 076h, 006h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh, 09ah; 0x197f
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh; 0x198d | st2@ (57,0x04e4) park @0x1999; st3@ (6,0x06c4) park @0x198d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x199b | st3@ (1,0x4106) park @0x19a5
        DB 066h, 08bh, 046h, 006h, 066h, 0a3h, 03ch, 04fh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh; 0x19a9 | st2@ (57,0x04e4) park @0x19b6
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h; 0x19b7 | st3@ (1,0x4106) park @0x19c2
        DB 000h, 08bh, 016h, 03eh, 04fh, 0a1h, 03ch, 04fh, 01fh, 05dh, 04dh, 0cbh            ; 0x19c5
@Op8_19d1$qnv:
_O8_19d1:
        DB 001h, 000h                                                                        ; 0x19d1
        DB 003h, 000h, 01ah, 000h, 0ffh, 0ffh, 005h, 000h, 024h, 000h, 030h, 000h, 000h, 000h; 0x19d3
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 058h, 050h, 061h, 072h; 0x19e1
        DB 073h, 065h, 049h, 06eh, 000h, 000h                                                ; 0x19ef
        DD     FAR PTR @Op6_189f$qnv                                                         ; 0x19f5 st3@ (6,0x189f) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h            ; 0x19f9
@Op8_1a05$qnv:
_O8_1a05:
        DB 0b8h, 0ffh                                                                        ; 0x1a05 | st2@ (57,0x04e4) park @0x1a06
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h; 0x1a07 | st3@ (1,0x4106) park @0x1a12
        DB 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                  ; 0x1a15

SEG08C  ENDS
        END
