; O42_2087.ASM - MAIN16.DLL ord-42 cell [0x2087,0x24cb) (1092 B of 16078; seg 42 gid 0x1148, fn [0x22ee,0x232d) + head run [0x2087,0x22ee) + tail run [0x232d,0x24cb) - BYTE at the odd seam).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 33: st2 x2, st3 x26, st5 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; MINT x1 (the landed-EMITTED law; the w4c ord-29 two-mint
; precedent; the 003-w4c sec.5 pre-authorization CONFIRMED
; this lane's live EXTRN sweep):
;   @Op42_3b4b$qnvt1ul  x1: T349A64 (EXTRN line 200; the
;       EMITTED `call FAR PTR @Op42_3b4b$qnvt1ul` row at
;       line 405)
; The demanding row is the EMITTED CALL FAR PTR st3 record
; ((42,0x3b4b)) from wired ord 26 at source offset 0x9cf
; (the operand of the 0x9A opcode at 0x9ce; generator
; re-verified the record from the NE fixup table -- the
; landed set's ONLY row into (42,0x3b4b)).  The offset is
; a census6 fn start (generator-asserted).  The name binds
; today to the inert retf scaffold trio in EXT27AM.ASM
; (PUBLIC/label/DB lines 370-372); the landing MINTS the
; real offset-pinned PUBLIC and the EXT27AM trio retires
; at wiring, name-matched, ATOMIC -- duplicate-public
; fatal otherwise.  EXT27AM.OBJ is LINK-A ONLY (S27CUT-A.RSP
; line 187; no link-B row) -- link B untouched.  The
; demanding EMITTED row re-resolves from the inert
; scaffold to REAL ord-42 code (consuming bytes untouched;
; only the provider side re-binds).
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
; BYTE SEGDEF (start 0x2087 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG42C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG42C

        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 021h, 0fdh, 083h ; 0x2087
        DB 0c4h, 008h, 089h, 056h, 0c0h, 089h, 046h, 0beh, 0ffh, 076h, 0c0h, 0ffh, 076h, 0beh ; 0x2095
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 093h, 000h ; 0x20a3 | st3@ (35,0x08e4) park @0x20a4
        DB 0c4h, 05eh, 0beh, 026h, 0c4h, 05fh, 064h, 026h, 0c4h, 05fh, 006h, 026h, 08bh, 047h ; 0x20b1
        DB 028h, 089h, 046h, 0c2h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h ; 0x20bf
        DB 06ah, 0ffh, 066h, 06ah, 0ffh, 01eh, 068h, 000h, 02bh, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x20cd
        DB 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch ; 0x20db | st3@ (2,0x0d71) park @0x20e2
        DB 06ah, 056h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0ech, 089h ; 0x20e9 | st3@ (1,0x402a) park @0x20ec
        DB 046h, 0eah, 00bh, 0c2h, 074h, 024h, 0c7h, 046h, 0d0h, 016h, 000h, 0ffh, 076h, 0c2h ; 0x20f7
        DB 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x2105 | st3@ (46,0x025c) park @0x210c
        DB 066h, 036h, 083h, 02eh, 010h, 000h, 011h, 0c7h, 046h, 0d0h, 00eh, 000h, 0ebh, 000h ; 0x2113
        DB 08bh, 056h, 0ech, 08bh, 046h, 0eah, 089h, 056h, 0bch, 089h, 046h, 0bah, 066h, 06ah ; 0x2121
        DB 0ffh, 0ffh, 076h, 0bch, 0ffh, 076h, 0bah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x212f
        DB 00eh, 0e8h, 065h, 012h, 083h, 0c4h, 00ch, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh ; 0x213d
        DB 004h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 00fh ; 0x214b
        DB 085h, 089h, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah ; 0x2159
        DB 0ffh, 066h, 06ah, 0ffh, 01eh, 068h, 002h, 02bh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x2167
        DB 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 06ah ; 0x2175 | st3@ (2,0x0d71) park @0x217b
        DB 057h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0e8h, 089h, 046h ; 0x2183 | st3@ (1,0x402a) park @0x2185
        DB 0e6h, 00bh, 0c2h, 074h, 02ch, 0c7h, 046h, 0d0h, 026h, 000h, 06ah, 000h, 0ffh, 076h ; 0x2191
        DB 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 09ah ; 0x219f
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h, 036h, 083h, 02eh, 010h, 000h, 011h ; 0x21ad | st3@ (53,0x0c14) park @0x21ad
        DB 0c7h, 046h, 0d0h, 01eh, 000h, 0ebh, 000h, 08bh, 056h, 0e8h, 08bh, 046h, 0e6h, 089h ; 0x21bb
        DB 056h, 0bch, 089h, 046h, 0bah, 066h, 06ah, 0ffh, 0ffh, 076h, 0bch, 0ffh, 076h, 0bah ; 0x21c9
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0c4h, 011h, 083h, 0c4h, 00ch ; 0x21d7
        DB 066h, 083h, 07eh, 010h, 000h, 00fh, 084h, 093h, 000h, 066h, 06ah, 000h, 066h, 06ah ; 0x21e5
        DB 000h, 066h, 06ah, 000h, 066h, 06ah, 0ffh, 066h, 06ah, 0ffh, 01eh, 068h, 004h, 02bh ; 0x21f3
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh ; 0x2201 | st3@ (2,0x0d71) park @0x220d
        DB 000h, 000h, 083h, 0c4h, 01ch, 06ah, 049h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x220f | st3@ (1,0x402a) park @0x2217
        DB 002h, 089h, 056h, 0e4h, 089h, 046h, 0e2h, 00bh, 0c2h, 074h, 036h, 0c7h, 046h, 0d0h ; 0x221d
        DB 036h, 000h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x222b | st3@ (12,0x0b95) park @0x2234
        DB 0c4h, 004h, 050h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 0e4h, 0ffh, 076h ; 0x2239
        DB 0e2h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h ; 0x2247 | st3@ (10,0x025c) park @0x2249
        DB 000h, 00dh, 0c7h, 046h, 0d0h, 02eh, 000h, 0ebh, 000h, 08bh, 056h, 0e4h, 08bh, 046h ; 0x2255
        DB 0e2h, 089h, 056h, 0bch, 089h, 046h, 0bah, 066h, 06ah, 0ffh, 0ffh, 076h, 0bch, 0ffh ; 0x2263
        DB 076h, 0bah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 028h, 011h, 083h ; 0x2271
        DB 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x227f | st3@ (44,0x025c) park @0x2288
        DB 0c4h, 004h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x228d | st3@ (34,0x0f3c) park @0x2297
        DB 083h, 0c4h, 006h, 08bh, 046h, 0c4h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh ; 0x229b
        DB 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h ; 0x22a9 | st3@ (8,0x1a37) park @0x22ac
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h ; 0x22b7 | st3@ (8,0x1a37) park @0x22ba
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h ; 0x22c5
        DB 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h ; 0x22d3 | st5@ (42,0x22ac) park @0x22dc
        DB 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h ; 0x22e1 | st5@ (42,0x22ba) park @0x22ec
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03ah, 000h, 09ah, 0ffh ; 0x22ef | st3@ (1,0x4106) park @0x22fc; st2@ (57,0x2a6e) park @0x22ef
        DB 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x22fd | st3@ (55,0x0000) park @0x2307; st5@ (42,0x22c8) park @0x2304; st2@ (42,0x0000) park @0x2301
        DB 066h, 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 026h, 0f0h, 083h ; 0x230b
        DB 0c4h, 008h, 00ah, 0c0h, 074h, 00eh, 08bh, 046h, 0d8h, 036h, 0a3h, 014h, 000h, 08dh ; 0x2319
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 016h, 08dh, 046h, 0d0h, 050h, 016h, 08dh, 046h ; 0x2327
        DB 0d4h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0a3h, 018h, 083h ; 0x2335
        DB 0c4h, 00ch, 06ah, 049h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h ; 0x2343 | st3@ (1,0x402a) park @0x2348
        DB 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 036h, 0c7h, 046h, 0e4h, 00eh, 000h, 0ffh ; 0x2351
        DB 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 050h ; 0x235f | st3@ (12,0x0b95) park @0x2365
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh ; 0x236d | st3@ (10,0x025c) park @0x237a
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 00dh, 0c7h ; 0x237b
        DB 046h, 0e4h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h ; 0x2389
        DB 0ceh, 089h, 046h, 0cch, 066h, 0c7h, 046h, 0c8h, 000h, 000h, 000h, 000h, 0c4h, 05eh ; 0x2397
        DB 006h, 066h, 026h, 083h, 07fh, 028h, 000h, 074h, 060h, 06ah, 049h, 09ah, 0ffh, 0ffh ; 0x23a5 | st3@ (1,0x402a) park @0x23b1
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h ; 0x23b3
        DB 040h, 0c7h, 046h, 0e4h, 01eh, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h ; 0x23c1
        DB 0ffh, 077h, 028h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 050h, 0c4h, 05eh ; 0x23cf | st3@ (12,0x0b95) park @0x23d3
        DB 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh, 077h, 028h, 0ffh, 076h, 0f8h, 0ffh, 076h ; 0x23dd
        DB 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h ; 0x23eb | st3@ (10,0x025c) park @0x23ed
        DB 000h, 00dh, 0c7h, 046h, 0e4h, 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h ; 0x23f9
        DB 0f6h, 089h, 056h, 0cah, 089h, 046h, 0c8h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah ; 0x2407
        DB 026h, 0ffh, 077h, 028h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 0c4h, 05eh, 0cch, 026h ; 0x2415
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 048h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 005h, 0b8h ; 0x2423
        DB 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0c7h, 0c7h, 046h, 0c4h, 007h, 000h ; 0x2431
        DB 06ah, 000h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch ; 0x243f
        DB 08ah, 046h, 0c7h, 050h, 0ffh, 076h, 0c4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x244d
        DB 0e8h, 0cbh, 0f3h, 083h, 0c4h, 012h, 080h, 07eh, 00eh, 000h, 074h, 00eh, 0ffh, 076h ; 0x245b
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh, 076h ; 0x2469 | st3@ (44,0x025c) park @0x246e
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 082h, 010h, 083h, 0c4h, 004h, 08bh, 046h ; 0x2477
        DB 0d8h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh ; 0x2485 | st3@ (8,0x1a81) park @0x2491
        DB 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x2493 | st3@ (8,0x1a81) park @0x249f
        DB 000h, 000h, 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x24a1
        DB 000h, 000h, 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h ; 0x24af
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x24bd | st5@ (42,0x249f) park @0x24c9; st5@ (42,0x2491) park @0x24c1

SEG42C  ENDS
        END
