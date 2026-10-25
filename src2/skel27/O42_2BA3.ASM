; O42_2BA3.ASM - MAIN16.DLL ord-42 cell [0x2ba3,0x2faf) (1036 B of 16078; seg 42 gid 0x1148, fn [0x2dee,0x2e2f) + fn [0x2f70,0x2faf) + head run [0x2ba3,0x2dee) + run [0x2e2f,0x2f70) - BYTE at the odd seam).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 33: st2 x4, st3 x24, st5 x5; far-call sites 0.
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
; BYTE SEGDEF (start 0x2ba3 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG42C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG42C

        DB 016h, 08dh, 046h, 0d0h, 050h, 016h, 08dh, 046h, 0d4h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x2ba3
        DB 076h, 006h, 090h, 00eh, 0e8h, 02dh, 010h, 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0d0h ; 0x2bb1
        DB 050h, 016h, 08dh, 046h, 0d4h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x2bbf
        DB 0e8h, 015h, 010h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h ; 0x2bcd
        DB 0ffh, 077h, 028h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 075h ; 0x2bdb | st3@ (12,0x0b95) park @0x2bdf
        DB 044h, 066h, 08bh, 046h, 0d4h, 066h, 03bh, 046h, 0d0h, 075h, 03ah, 06ah, 001h, 0c4h ; 0x2be9
        DB 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh, 077h, 028h, 09ah, 0ffh, 0ffh, 000h ; 0x2bf7 | st3@ (12,0x11df) park @0x2c02
        DB 000h, 083h, 0c4h, 004h, 03dh, 002h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x2c05
        DB 033h, 0c0h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh, 077h, 028h ; 0x2c13
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0abh, 0fbh, 083h, 0c4h, 00ch, 06ah ; 0x2c21
        DB 04ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h ; 0x2c2f | st3@ (1,0x402a) park @0x2c31
        DB 0fah, 00bh, 0c2h, 074h, 02fh, 0c7h, 046h, 0e4h, 00eh, 000h, 0ffh, 076h, 00ah, 0c4h ; 0x2c3d
        DB 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh, 077h, 028h, 0ffh, 076h, 0fch, 0ffh ; 0x2c4b
        DB 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh ; 0x2c59 | st3@ (27,0x06d8) park @0x2c5c
        DB 010h, 000h, 00eh, 0c7h, 046h, 0e4h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh ; 0x2c67
        DB 046h, 0fah, 089h, 056h, 0ceh, 089h, 046h, 0cch, 066h, 0c7h, 046h, 0c8h, 000h, 000h ; 0x2c75
        DB 000h, 000h, 016h, 08dh, 046h, 0d0h, 050h, 066h, 06ah, 004h, 066h, 08bh, 046h, 0d4h ; 0x2c83
        DB 066h, 048h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h ; 0x2c91
        DB 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 089h, 056h, 0cah, 089h, 046h ; 0x2c9f | st3@ (2,0x1165) park @0x2ca1
        DB 0c8h, 066h, 08bh, 046h, 0d0h, 066h, 089h, 046h, 0d4h, 066h, 083h, 07eh, 0c8h, 000h ; 0x2cad
        DB 074h, 022h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh, 077h, 028h, 0ffh ; 0x2cbb
        DB 076h, 0cah, 0ffh, 076h, 0c8h, 0c4h, 05eh, 0c8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x2cc9
        DB 048h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 0a6h, 066h, 0c7h, 046h, 0c4h, 000h, 000h ; 0x2cd7
        DB 000h, 000h, 066h, 083h, 07eh, 0c8h, 000h, 074h, 047h, 06ah, 04ah, 09ah, 0ffh, 0ffh ; 0x2ce5 | st3@ (1,0x402a) park @0x2cf1
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h ; 0x2cf3
        DB 027h, 0c7h, 046h, 0e4h, 01eh, 000h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 0ffh, 076h ; 0x2d01
        DB 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 036h ; 0x2d0f | st3@ (27,0x075a) park @0x2d14
        DB 083h, 02eh, 010h, 000h, 00eh, 0c7h, 046h, 0e4h, 016h, 000h, 0ebh, 000h, 08bh, 056h ; 0x2d1d
        DB 0f8h, 08bh, 046h, 0f6h, 089h, 056h, 0c6h, 089h, 046h, 0c4h, 0c4h, 05eh, 006h, 026h ; 0x2d2b
        DB 0ffh, 077h, 02ah, 026h, 0ffh, 077h, 028h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah ; 0x2d39
        DB 026h, 0ffh, 077h, 028h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h ; 0x2d47 | st3@ (12,0x0764) park @0x2d4c
        DB 0ffh, 076h, 0ceh, 0ffh, 076h, 0cch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch ; 0x2d55 | st3@ (27,0x0c6a) park @0x2d5c
        DB 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0c3h ; 0x2d63
        DB 0c7h, 046h, 0c0h, 004h, 000h, 06ah, 001h, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h, 0ffh ; 0x2d71
        DB 076h, 0ceh, 0ffh, 076h, 0cch, 08ah, 046h, 0c3h, 050h, 0ffh, 076h, 0c0h, 0ffh, 076h ; 0x2d7f
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 094h, 0eah, 083h, 0c4h, 012h, 0ffh, 076h, 008h ; 0x2d8d
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 0d8h ; 0x2d9b | st3@ (44,0x025c) park @0x2d9f
        DB 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h ; 0x2da9 | st3@ (8,0x1ac3) park @0x2db4
        DB 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x2db7 | st3@ (8,0x1ac3) park @0x2dc2
        DB 000h, 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2dc5
        DB 000h, 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h ; 0x2dd3
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h ; 0x2de1 | st5@ (42,0x2dc2) park @0x2dec; st5@ (42,0x2db4) park @0x2de4
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 032h, 000h, 09ah, 0ffh ; 0x2def | st3@ (1,0x4106) park @0x2dfc; st2@ (57,0x2a6e) park @0x2def
        DB 0ffh, 000h, 000h, 056h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x2dfd | st3@ (55,0x0000) park @0x2e08; st5@ (42,0x2dd0) park @0x2e05; st2@ (42,0x0000) park @0x2e02
        DB 000h, 066h, 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 025h, 0e5h ; 0x2e0b
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 00fh, 08bh, 046h, 0d8h, 036h, 0a3h, 014h, 000h ; 0x2e19
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 06ah, 04ah, 09ah, 0ffh, 0ffh, 000h ; 0x2e27 | st3@ (1,0x402a) park @0x2e32
        DB 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 02fh ; 0x2e35
        DB 0c7h, 046h, 0e4h, 00eh, 000h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x2e43
        DB 02ah, 026h, 0ffh, 077h, 028h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh ; 0x2e51 | st3@ (19,0x0b84) park @0x2e5d
        DB 000h, 000h, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 00eh, 0c7h, 046h ; 0x2e5f
        DB 0e4h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0d6h ; 0x2e6d
        DB 089h, 046h, 0d4h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh, 077h, 028h ; 0x2e7b
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0f0h, 06ah, 04ah, 09ah, 0ffh ; 0x2e89 | st3@ (1,0x402a) park @0x2e96; st3@ (12,0x11df) park @0x2e8a
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h ; 0x2e97
        DB 074h, 02dh, 0c7h, 046h, 0e4h, 016h, 000h, 056h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x2ea5
        DB 02ah, 026h, 0ffh, 077h, 028h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh ; 0x2eb3 | st3@ (19,0x0b84) park @0x2ebf
        DB 000h, 000h, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 00eh, 0c7h, 046h ; 0x2ec1
        DB 0e4h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 089h, 056h, 0d2h ; 0x2ecf
        DB 089h, 046h, 0d0h, 056h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh, 077h ; 0x2edd
        DB 028h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x2eeb | st3@ (19,0x10cc) park @0x2ef3
        DB 00ah, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h ; 0x2ef9
        DB 0cfh, 0c7h, 046h, 0cch, 013h, 000h, 06ah, 001h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h ; 0x2f07
        DB 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 08ah, 046h, 0cfh, 050h, 0ffh, 076h, 0cch, 0ffh ; 0x2f15
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0fdh, 0e8h, 083h, 0c4h, 012h, 0ffh, 076h ; 0x2f23
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h ; 0x2f31 | st3@ (44,0x025c) park @0x2f36
        DB 0d8h, 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh ; 0x2f3f | st3@ (8,0x1b1b) park @0x2f4c
        DB 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x2f4d
        DB 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h ; 0x2f5b
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x2f69 | st2@ (57,0x2a6e) park @0x2f71; st5@ (42,0x2f4c) park @0x2f6e
        DB 01eh, 08eh, 0d8h, 0b8h, 026h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh ; 0x2f77 | st2@ (42,0x0000) park @0x2f83; st3@ (1,0x4106) park @0x2f7e
        DB 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 06ah, 0ffh, 0ffh, 076h, 008h ; 0x2f85 | st3@ (55,0x0000) park @0x2f89; st5@ (42,0x2f5a) park @0x2f86
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0a4h, 0e3h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 00eh ; 0x2f93
        DB 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2fa1

SEG42C  ENDS
        END
