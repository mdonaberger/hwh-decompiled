; O42_2815.ASM - MAIN16.DLL ord-42 cell [0x2815,0x2ba3) (910 B of 16078; seg 42 gid 0x1148, fn [0x2944,0x2983) + fn [0x2a4a,0x2a75) + fn [0x2b64,0x2ba3) + head run [0x2815,0x2944) + run [0x2983,0x2a4a) + run [0x2a75,0x2b64) - BYTE at the odd seam).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 37: st2 x6, st3 x24, st5 x7; far-call sites 0.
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
; BYTE SEGDEF (start 0x2815 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG42C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG42C

        DB 080h, 07eh, 00eh, 000h, 074h, 025h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 028h ; 0x2815
        DB 066h, 089h, 046h, 0d4h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 0c4h, 01eh, 04ch, 04fh ; 0x2823
        DB 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 0ebh ; 0x2831 | st3@ (37,0x1472) park @0x283a
        DB 023h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 028h, 066h, 089h, 046h, 0d0h, 0ffh ; 0x283f
        DB 076h, 0d2h, 0ffh, 076h, 0d0h, 0c4h, 01eh, 04ch, 04fh, 026h, 0ffh, 077h, 01eh, 026h ; 0x284d
        DB 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh ; 0x285b | st3@ (37,0x152a) park @0x285f
        DB 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 089h, 046h, 0d8h, 06ah, 04dh, 09ah, 0ffh ; 0x2869 | st3@ (1,0x402a) park @0x2876
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h ; 0x2877
        DB 074h, 02fh, 0c7h, 046h, 0e8h, 00eh, 000h, 08ah, 046h, 00eh, 050h, 066h, 0ffh, 076h ; 0x2885
        DB 0d8h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah ; 0x2893
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00eh, 066h, 036h, 083h, 02eh, 010h, 000h, 00eh ; 0x28a1 | st3@ (22,0x081e) park @0x28a1
        DB 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h ; 0x28af
        DB 056h, 0ceh, 089h, 046h, 0cch, 066h, 06ah, 0ffh, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch ; 0x28bd
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0d0h, 00ah, 083h, 0c4h, 00ch ; 0x28cb
        DB 066h, 06ah, 000h, 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 0ffh, 076h, 008h, 0ffh, 076h ; 0x28d9
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 080h, 07eh, 010h, 000h, 075h ; 0x28e7 | st3@ (44,0x11fa) park @0x28e9
        DB 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x28f5 | st3@ (44,0x025c) park @0x28fd
        DB 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0f3h, 00bh, 083h, 0c4h ; 0x2903
        DB 004h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x2911
        DB 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x291f | st3@ (8,0x1b05) park @0x2920
        DB 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x292d
        DB 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x293b | st2@ (57,0x2a6e) park @0x2945; st5@ (42,0x2920) park @0x2942
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h ; 0x2949 | st3@ (1,0x4106) park @0x2952
        DB 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 06ah, 0ffh, 0ffh ; 0x2957 | st3@ (55,0x0000) park @0x295d; st5@ (42,0x292e) park @0x295a; st2@ (42,0x0000) park @0x2957
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0d0h, 0e9h, 083h, 0c4h, 008h, 00ah, 0c0h ; 0x2965
        DB 074h, 00eh, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x2973
        DB 04dh, 0cbh, 06ah, 049h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h ; 0x2981 | st3@ (1,0x402a) park @0x2986
        DB 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 02bh, 0c7h, 046h, 0e8h, 00eh, 000h, 08ah ; 0x298f
        DB 046h, 00eh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x299d
        DB 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h ; 0x29ab | st3@ (21,0x0f04) park @0x29ad
        DB 000h, 00eh, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h ; 0x29b9
        DB 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 06ah, 0ffh, 0ffh, 076h, 0dah, 0ffh ; 0x29c7
        DB 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0c4h, 009h, 083h ; 0x29d5
        DB 0c4h, 00ch, 066h, 06ah, 000h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h ; 0x29e3
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0ffh, 076h, 008h ; 0x29f1 | st3@ (44,0x11fa) park @0x29f5
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh, 076h, 008h ; 0x29ff | st3@ (44,0x025c) park @0x2a03
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0edh, 00ah, 083h, 0c4h, 004h, 08bh, 046h, 0dch ; 0x2a0d
        DB 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h ; 0x2a1b | st3@ (8,0x1a69) park @0x2a26
        DB 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2a29
        DB 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h ; 0x2a37
        DB 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2a45 | st2@ (57,0x2a6e) park @0x2a4b; st5@ (42,0x2a26) park @0x2a48
        DB 0d8h, 0b8h, 026h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh ; 0x2a53 | st5@ (42,0x2a34) park @0x2a60; st2@ (42,0x0000) park @0x2a5d; st3@ (1,0x4106) park @0x2a58
        DB 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h ; 0x2a61 | st3@ (55,0x0000) park @0x2a63
        DB 006h, 00eh, 0e8h, 0cah, 0e8h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 00eh, 08bh, 046h ; 0x2a6f
        DB 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 06ah, 04ah ; 0x2a7d
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x2a8b | st3@ (1,0x402a) park @0x2a8c
        DB 00bh, 0c2h, 074h, 02fh, 0c7h, 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 00ah, 0c4h, 05eh ; 0x2a99
        DB 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh, 077h, 028h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x2aa7
        DB 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h ; 0x2ab5 | st3@ (15,0x0780) park @0x2ab7
        DB 000h, 00eh, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h ; 0x2ac3
        DB 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 06ah, 0ffh, 0ffh, 076h, 0dah, 0ffh ; 0x2ad1
        DB 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0bah, 008h, 083h ; 0x2adf
        DB 0c4h, 00ch, 066h, 06ah, 000h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h ; 0x2aed
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0ffh, 076h, 008h ; 0x2afb | st3@ (44,0x11fa) park @0x2aff
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 0dch ; 0x2b09 | st3@ (44,0x025c) park @0x2b0d
        DB 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h ; 0x2b17 | st3@ (8,0x1aad) park @0x2b22
        DB 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x2b25 | st3@ (8,0x1aad) park @0x2b30
        DB 000h, 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2b33
        DB 000h, 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h ; 0x2b41
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h ; 0x2b4f | st5@ (42,0x2b22) park @0x2b52
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x2b5d | st2@ (57,0x2a6e) park @0x2b65; st5@ (42,0x2b30) park @0x2b62
        DB 01eh, 08eh, 0d8h, 0b8h, 03eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh ; 0x2b6b | st2@ (42,0x0000) park @0x2b77; st3@ (1,0x4106) park @0x2b72
        DB 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 06ah, 0ffh, 0ffh, 076h, 008h ; 0x2b79 | st3@ (55,0x0000) park @0x2b7d; st5@ (42,0x2b3e) park @0x2b7a
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0b0h, 0e7h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 00eh ; 0x2b87
        DB 08bh, 046h, 0d8h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2b95

SEG42C  ENDS
        END
