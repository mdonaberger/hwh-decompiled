; O40_0BBB.ASM - MAIN16.DLL ord-40 cell [0x0bbb,0x0ddb) (544 B of 9975; seg 40 gid 0x1138, 9 fns [0x0bbb..0x0ddb] + 2 inter-fn runs - BYTE at the odd seam).
; Segment md5 09a5f3af5d93dc450cddc5279a3bcbd5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 34: st2 x10, st3 x20, st5 x4; far-call sites 0.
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
; BYTE SEGDEF (start 0x0bbb ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @SceneGet$qnv@0xf2 (iso-true 0028:0cad)

        .286

        EXTRN   @Op20_1cd0$qnv:FAR

        PUBLIC  @Op40_0cad$qnv
        PUBLIC  @O40_0cad$qususus
SEG40C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG40C
        PUBLIC  @SceneGet$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh; 0x0bbb | st3@ (1,0x4106) park @0x0bc8; st2@ (57,0x2958) park @0x0bbc
        DB 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0bc9 | st2@ (57,0x2958) park @0x0bd1
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h; 0x0bd7 | st3@ (1,0x4106) park @0x0bdd
        DB 0c4h, 05fh, 060h, 026h, 0c6h, 047h, 014h, 001h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh; 0x0be5 | st2@ (57,0x2958) park @0x0bf2
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h; 0x0bf3 | st3@ (1,0x4106) park @0x0bfe
        DB 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 072h, 000h, 076h, 008h, 0b0h, 001h; 0x0c01
        DB 01fh, 05dh, 04dh, 0cbh, 0ebh, 002h, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh; 0x0c0f | st2@ (57,0x2958) park @0x0c1c
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h; 0x0c1d | st3@ (1,0x4106) park @0x0c28
        DB 000h, 0c4h, 05eh, 006h, 026h, 08ah, 087h, 082h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h; 0x0c2b
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh; 0x0c39 | st3@ (1,0x4106) park @0x0c45; st2@ (57,0x2958) park @0x0c39
        DB 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 08ch, 000h, 0a8h, 004h, 075h; 0x0c47
        DB 011h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0bbh, 0ffh, 083h, 0c4h, 004h; 0x0c55
        DB 00ah, 0c0h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh; 0x0c63
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h; 0x0c71 | st2@ (57,0x2958) park @0x0c73
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x0c7f | st3@ (1,0x4106) park @0x0c80
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah; 0x0c8d | st3@ (42,0x1db5) park @0x0c8e
        DB 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 066h, 026h, 08bh, 047h, 064h, 08dh, 066h, 0feh; 0x0c9b
        DB      01Fh, 05Dh, 04Dh, 0CBh  ; 0x0ca9
@Op40_0cad$qnv:
@O40_0cad$qususus:
@SceneGet$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h  ; 0x0cad | 0x0cad | 0x0ca9 | st2@ (57,0x2958) park @0x0cae
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh; 0x0cb7 | st3@ (1,0x4106) park @0x0cba
        DB 028h, 000h, 075h, 027h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 030h, 0c4h, 05eh; 0x0cc5
        DB 006h, 066h, 026h, 089h, 047h, 028h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 030h; 0x0cd3
        DB 000h, 075h, 00ch, 01eh, 068h, 060h, 029h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x0ce1 | st3@ (29,0x1963) park @0x0ce9
        DB 004h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 02ah, 026h, 08bh, 047h, 028h, 01fh, 05dh; 0x0cef
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h; 0x0cfd | st2@ (57,0x2958) park @0x0d00
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 02ch, 000h; 0x0d0b | st3@ (1,0x4106) park @0x0d0c
        DB 075h, 00ch, 01eh, 068h, 08fh, 029h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h; 0x0d19 | st3@ (29,0x1963) park @0x0d20
        DB 0c4h, 05eh, 006h, 026h, 08bh, 057h, 02eh, 026h, 08bh, 047h, 02ch, 01fh, 05dh, 04dh; 0x0d27
        DB 0cbh, 0fah, 0ffh, 004h, 000h, 0ffh, 0ffh, 000h, 000h                              ; 0x0d35 | st3@ (40,0x0e87) park @0x0d3a
        DD     FAR PTR @Op20_1cd0$qnv                                                        ; 0x0d3e st3@ (20,0x1cd0) EMITTED
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0d42 | st3@ (40,0x2648) park @0x0d4e
        DB 000h, 000h, 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0d50 | st3@ (6,0x1749) park @0x0d5c
        DB 000h, 000h, 087h, 020h, 0f2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0d5e | st3@ (40,0x2648) park @0x0d6a
        DB 000h, 000h, 087h, 020h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0d6c
        DB 000h, 000h, 0d0h, 0ffh, 000h, 000h, 003h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h; 0x0d7a | st3@ (40,0x0d36) park @0x0d82
        DB 004h, 000h, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 012h, 000h, 005h, 000h; 0x0d88
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 022h, 000h; 0x0d96 | st5@ (40,0x0d4e) park @0x0d98
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 022h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0da4 | st5@ (40,0x0d6a) park @0x0db0; st5@ (40,0x0d5c) park @0x0da8
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 04ch, 000h, 09ah; 0x0db2 | st2@ (57,0x2958) park @0x0db3
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh; 0x0dc0 | st3@ (1,0x4106) park @0x0dc0; st3@ (55,0x0000) park @0x0dcd; st5@ (40,0x0d78) park @0x0dca; st2@ (40,0x0000) park @0x0dc7
        DB 0ffh, 000h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 089h, 046h, 0cah, 066h, 0c7h      ; 0x0dce | st3@ (12,0x066b) park @0x0dd2

SEG40C  ENDS
        END
