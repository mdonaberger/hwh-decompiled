; O42_3BE5.ASM - MAIN16.DLL ord-42 cell [0x3be5,0x3df9) (532 B of 16078; seg 42 gid 0x1148, fn [0x3be5,0x3c46) + fn [0x3c46,0x3ca1) + fn [0x3ca1,0x3ce9) + fn [0x3d8d,0x3df9) + run [0x3ce9,0x3d8d) - BYTE at the odd seam).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 12: st2 x4, st3 x8; far-call sites 0.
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
; BYTE SEGDEF (start 0x3be5 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG42C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG42C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x3be5 | st3@ (1,0x4106) park @0x3bf2; st2@ (57,0x2a6e) park @0x3be6
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0bbh, 000h, 000h, 074h, 022h ; 0x3bf3
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 09ah, 000h, 0c4h, 05eh, 00ah, 066h, 026h ; 0x3c01
        DB 089h, 007h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 09eh, 000h, 0c4h, 05eh, 00eh ; 0x3c0f
        DB 066h, 026h, 089h, 007h, 0ebh, 01fh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x3c1d
        DB 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h ; 0x3c2b
        DB 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x3c39 | st3@ (2,0x0ec1) park @0x3c3b
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh ; 0x3c47 | st3@ (1,0x4106) park @0x3c54; st2@ (57,0x2a6e) park @0x3c47
        DB 0ffh, 000h, 000h, 066h, 0ffh, 04eh, 00ah, 066h, 083h, 07eh, 00ah, 000h, 07dh, 00ah ; 0x3c55
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 027h, 0ffh, 076h, 014h, 0ffh ; 0x3c63
        DB 076h, 012h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h ; 0x3c71
        DB 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x3c7f | st3@ (2,0x1165) park @0x3c87
        DB 010h, 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh ; 0x3c8d
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x3c9b | st2@ (57,0x2a6e) park @0x3ca2
        DB 08eh, 0d8h, 0b8h, 012h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 00ah, 066h ; 0x3ca9 | st3@ (1,0x4106) park @0x3caf
        DB 026h, 08bh, 007h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 007h ; 0x3cb7
        DB 066h, 089h, 046h, 0f2h, 066h, 08bh, 046h, 0f2h, 066h, 03bh, 046h, 0f6h, 07dh, 008h ; 0x3cc5
        DB 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f6h, 000h, 07dh ; 0x3cd3
        DB 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c6h, 046h, 0edh, 001h, 0ebh, 069h ; 0x3ce1
        DB 016h, 08dh, 046h, 0eeh, 050h, 066h, 06ah, 0ffh, 066h, 08bh, 046h, 0f6h, 066h, 040h ; 0x3cef
        DB 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 03dh, 0ffh, 083h, 0c4h ; 0x3cfd
        DB 010h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 031h ; 0x3d0b
        DB 066h, 08bh, 046h, 0eeh, 066h, 03bh, 046h, 0f6h, 075h, 027h, 066h, 0ffh, 076h, 0eeh ; 0x3d19
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x3d27
        DB 05fh, 024h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 006h, 0c6h, 046h, 0edh, 000h, 0ebh ; 0x3d35
        DB 004h, 0c6h, 046h, 0edh, 001h, 0ebh, 004h, 0c6h, 046h, 0edh, 000h, 080h, 07eh, 0edh ; 0x3d43
        DB 000h, 074h, 004h, 066h, 0ffh, 046h, 0f6h, 080h, 07eh, 0edh, 000h, 075h, 091h, 066h ; 0x3d51
        DB 08bh, 046h, 0f2h, 066h, 03bh, 046h, 0f6h, 07dh, 008h, 066h, 08bh, 046h, 0f6h, 066h ; 0x3d5f
        DB 089h, 046h, 0f2h, 0c4h, 05eh, 00ah, 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h, 007h ; 0x3d6d
        DB 0c4h, 05eh, 00eh, 066h, 08bh, 046h, 0f2h, 066h, 026h, 089h, 007h, 08dh, 066h, 0feh ; 0x3d7b
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x3d89 | st2@ (57,0x2a6e) park @0x3d8e
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 00ah, 0ffh, 075h, 01eh ; 0x3d97 | st3@ (1,0x4106) park @0x3d9a
        DB 066h, 083h, 07eh, 00eh, 0ffh, 075h, 017h, 016h, 08dh, 046h, 00eh, 050h, 016h, 08dh ; 0x3da5
        DB 046h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 025h, 0feh, 083h ; 0x3db3
        DB 0c4h, 00ch, 066h, 0ffh, 076h, 00eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h ; 0x3dc1
        DB 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h ; 0x3dcf | st3@ (2,0x100d) park @0x3dd3
        DB 017h, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh ; 0x3ddd
        DB 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x3deb | st3@ (2,0x103c) park @0x3dee

SEG42C  ENDS
        END
