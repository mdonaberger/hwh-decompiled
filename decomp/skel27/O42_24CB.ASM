; O42_24CB.ASM - MAIN16.DLL ord-42 cell [0x24cb,0x2815) (842 B of 16078; seg 42 gid 0x1148, fn [0x24cb,0x250a) + fn [0x2675,0x26b4) + fn [0x27d6,0x2815) + run [0x250a,0x2675) + run [0x26b4,0x27d6) - BYTE at the odd seam).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 33: st2 x6, st3 x21, st5 x6; far-call sites 0.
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
; BYTE SEGDEF (start 0x24cb ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG42C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG42C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 038h, 000h, 09ah ; 0x24cb | st2@ (57,0x2a6e) park @0x24cc
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x24d9 | st3@ (55,0x0000) park @0x24e4; st5@ (42,0x24ad) park @0x24e1; st2@ (42,0x0000) park @0x24de; st3@ (1,0x4106) park @0x24d9
        DB 000h, 066h, 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 049h, 0eeh ; 0x24e7
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 00eh, 08bh, 046h, 0d8h, 036h, 0a3h, 014h, 000h ; 0x24f5
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 06ah, 04ah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x2503 | st3@ (1,0x402a) park @0x250d
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 02fh, 0c7h ; 0x2511
        DB 046h, 0e4h, 00eh, 000h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah ; 0x251f
        DB 026h, 0ffh, 077h, 028h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h ; 0x252d | st3@ (30,0x11aa) park @0x2538
        DB 000h, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 00eh, 0c7h, 046h, 0e4h ; 0x253b
        DB 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0d6h, 089h ; 0x2549
        DB 046h, 0d4h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh, 077h, 028h, 09ah ; 0x2557
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 0c4h ; 0x2565 | st3@ (12,0x071c) park @0x2565
        DB 05eh, 0d0h, 026h, 08bh, 047h, 008h, 089h, 046h, 0ceh, 06ah, 04ah, 09ah, 0ffh, 0ffh ; 0x2573 | st3@ (1,0x402a) park @0x257f
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h ; 0x2581
        DB 02fh, 0c7h, 046h, 0e4h, 016h, 000h, 0ffh, 076h, 0ceh, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x258f
        DB 077h, 02ah, 026h, 0ffh, 077h, 028h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh ; 0x259d | st3@ (30,0x11aa) park @0x25aa
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 00eh, 0c7h ; 0x25ab
        DB 046h, 0e4h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 089h, 056h ; 0x25b9
        DB 0cch, 089h, 046h, 0cah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh, 077h ; 0x25c7
        DB 028h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 09ah ; 0x25d5
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h ; 0x25e3 | st3@ (30,0x16b2) park @0x25e3
        DB 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0c9h, 0c7h, 046h, 0c6h, 002h, 000h, 06ah, 001h ; 0x25f1
        DB 0ffh, 076h, 0cch, 0ffh, 076h, 0cah, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 08ah, 046h ; 0x25ff
        DB 0c9h, 050h, 0ffh, 076h, 0c6h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 00dh ; 0x260d
        DB 0f2h, 083h, 0c4h, 012h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h ; 0x261b | st3@ (44,0x025c) park @0x2626
        DB 000h, 083h, 0c4h, 004h, 08bh, 046h, 0d8h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh ; 0x2629
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h ; 0x2637 | st3@ (8,0x1a97) park @0x263b
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0f6h, 0ffh, 000h, 000h ; 0x2645 | st3@ (8,0x1a97) park @0x2649
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d8h, 0ffh, 000h, 000h, 005h, 000h ; 0x2653
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h ; 0x2661 | st5@ (42,0x263b) park @0x266b
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x266f | st2@ (57,0x2a6e) park @0x2676; st5@ (42,0x2649) park @0x2673
        DB 08eh, 0d8h, 0b8h, 036h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh ; 0x267d | st2@ (42,0x0000) park @0x2688; st3@ (1,0x4106) park @0x2683
        DB 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh ; 0x268b | st3@ (55,0x0000) park @0x268e; st5@ (42,0x2657) park @0x268b
        DB 076h, 006h, 00eh, 0e8h, 09fh, 0ech, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 00eh, 08bh ; 0x2699
        DB 046h, 0d8h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 06ah ; 0x26a7
        DB 04ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h ; 0x26b5 | st3@ (1,0x402a) park @0x26b7
        DB 0fah, 00bh, 0c2h, 074h, 02eh, 0c7h, 046h, 0e4h, 00eh, 000h, 0c4h, 05eh, 00eh, 066h ; 0x26c3
        DB 026h, 0ffh, 037h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x26d1
        DB 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h, 036h, 083h, 02eh, 010h ; 0x26df | st3@ (30,0x07f8) park @0x26e1
        DB 000h, 00eh, 0c7h, 046h, 0e4h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h ; 0x26ed
        DB 0fah, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 028h ; 0x26fb
        DB 066h, 026h, 08bh, 047h, 039h, 066h, 089h, 046h, 0d0h, 06ah, 04ch, 09ah, 0ffh, 0ffh ; 0x2709 | st3@ (1,0x402a) park @0x2715
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h ; 0x2717
        DB 02bh, 0c7h, 046h, 0e4h, 016h, 000h, 066h, 0ffh, 076h, 0d0h, 0ffh, 076h, 00ch, 0ffh ; 0x2725
        DB 076h, 00ah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x2733 | st3@ (30,0x07f8) park @0x273c
        DB 0c4h, 00ch, 066h, 036h, 083h, 02eh, 010h, 000h, 00eh, 0c7h, 046h, 0e4h, 006h, 000h ; 0x2741
        DB 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 089h, 056h, 0ceh, 089h, 046h, 0cch ; 0x274f
        DB 0c6h, 046h, 0cbh, 001h, 0c7h, 046h, 0c8h, 003h, 000h, 06ah, 001h, 0ffh, 076h, 0ceh ; 0x275d
        DB 0ffh, 076h, 0cch, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 08ah, 046h, 0cbh, 050h, 0ffh ; 0x276b
        DB 076h, 0c8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0a4h, 0f0h, 083h, 0c4h ; 0x2779
        DB 012h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x2787 | st3@ (44,0x025c) park @0x278f
        DB 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 061h, 00dh, 083h, 0c4h ; 0x2795
        DB 004h, 08bh, 046h, 0d8h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x27a3
        DB 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x27b1 | st3@ (8,0x1aee) park @0x27b2
        DB 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x27bf
        DB 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x27cd | st2@ (57,0x2a6e) park @0x27d7; st5@ (42,0x27b2) park @0x27d4
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 032h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h ; 0x27db | st3@ (1,0x4106) park @0x27e4
        DB 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 06ah, 0ffh, 0ffh ; 0x27e9 | st3@ (55,0x0000) park @0x27ef; st5@ (42,0x27c0) park @0x27ec; st2@ (42,0x0000) park @0x27e9
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 03eh, 0ebh, 083h, 0c4h, 008h, 00ah, 0c0h ; 0x27f7
        DB 074h, 00eh, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x2805
        DB 04dh, 0cbh                                      ; 0x2813

SEG42C  ENDS
        END
