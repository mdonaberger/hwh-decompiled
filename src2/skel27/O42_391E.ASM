; O42_391E.ASM - MAIN16.DLL ord-42 cell [0x391e,0x3be5) (711 B of 16078; seg 42 gid 0x1148, fn [0x391e,0x3b4b) + fn [0x3b4b,0x3b9d) + fn [0x3b9d,0x3be5)).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 16: st2 x4, st3 x11, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op42_3b4b$qnvt1ul@0x3b4b.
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
; WORD SEGDEF (start 0x391e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG42C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG42C

        PUBLIC  @Op42_3b4b$qnvt1ul

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03eh, 000h, 09ah ; 0x391e | st2@ (57,0x2a6e) park @0x391f
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x392c | st3@ (55,0x0000) park @0x3937; st5@ (42,0x3908) park @0x3934; st2@ (42,0x0000) park @0x3931; st3@ (1,0x4106) park @0x392c
        DB 000h, 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0d4h, 000h ; 0x393a
        DB 000h, 000h, 000h, 066h, 0c7h, 046h, 0d0h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h ; 0x3948
        DB 0cch, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0c8h, 000h, 000h, 000h, 000h, 066h ; 0x3956
        DB 0c7h, 046h, 0c4h, 000h, 000h, 000h, 000h, 066h, 06ah, 0ffh, 066h, 06ah, 000h, 066h ; 0x3964
        DB 06ah, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah ; 0x3972
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 089h, 056h, 0c2h, 089h, 046h, 0c0h, 0ffh ; 0x3980 | st3@ (2,0x119e) park @0x3980
        DB 076h, 0c2h, 0ffh, 076h, 0c0h, 0c4h, 05eh, 0c0h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x398e
        DB 004h, 083h, 0c4h, 004h, 089h, 056h, 0dah, 089h, 046h, 0d8h, 0ffh, 076h, 0c2h, 0ffh ; 0x399c
        DB 076h, 0c0h, 0c4h, 05eh, 0c0h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h ; 0x39aa
        DB 004h, 089h, 056h, 0ceh, 089h, 046h, 0cch, 066h, 083h, 07eh, 0d8h, 000h, 075h, 006h ; 0x39b8
        DB 033h, 0d2h, 033h, 0c0h, 0ebh, 013h, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 0c4h, 05eh ; 0x39c6
        DB 0c0h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 089h, 056h, 0d2h ; 0x39d4
        DB 089h, 046h, 0d0h, 066h, 083h, 07eh, 0d8h, 000h, 075h, 005h, 066h, 033h, 0c0h, 0ebh ; 0x39e2
        DB 01ch, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 0c4h, 05eh, 0c0h, 026h, 0c4h, 01fh, 026h ; 0x39f0
        DB 0ffh, 05fh, 010h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h ; 0x39fe
        DB 004h, 0e9h, 0cfh, 000h, 066h, 083h, 07eh, 00ah, 000h, 074h, 01dh, 0ffh, 076h, 00ch ; 0x3a0c
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h, 026h, 0c4h ; 0x3a1a
        DB 01fh, 026h, 0ffh, 05fh, 048h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 03dh, 066h, 0ffh ; 0x3a28
        DB 076h, 0cch, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x3a36 | st3@ (51,0x1be4) park @0x3a3f
        DB 0c4h, 008h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h, 026h, 0c4h, 01fh ; 0x3a44
        DB 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 004h, 066h, 0ffh, 076h, 0cch, 0ffh, 076h, 0dah ; 0x3a52
        DB 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0ddh, 000h ; 0x3a60
        DB 083h, 0c4h, 00ch, 066h, 08bh, 046h, 0d8h, 066h, 089h, 046h, 0d4h, 066h, 08bh, 046h ; 0x3a6e
        DB 0cch, 066h, 089h, 046h, 0c8h, 066h, 08bh, 046h, 0d0h, 066h, 089h, 046h, 0d8h, 066h ; 0x3a7c
        DB 08bh, 046h, 0c4h, 066h, 089h, 046h, 0cch, 066h, 083h, 07eh, 0d0h, 000h, 075h, 006h ; 0x3a8a
        DB 033h, 0d2h, 033h, 0c0h, 0ebh, 013h, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 0c4h, 05eh ; 0x3a98
        DB 0c0h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 089h, 056h, 0d2h ; 0x3aa6
        DB 089h, 046h, 0d0h, 066h, 083h, 07eh, 0d0h, 000h, 075h, 005h, 066h, 033h, 0c0h, 0ebh ; 0x3ab4
        DB 01ch, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 0c4h, 05eh, 0c0h, 026h, 0c4h, 01fh, 026h ; 0x3ac2
        DB 0ffh, 05fh, 010h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h ; 0x3ad0
        DB 004h, 066h, 089h, 046h, 0c4h, 066h, 083h, 07eh, 0d8h, 000h, 00fh, 085h, 024h, 0ffh ; 0x3ade
        DB 066h, 08bh, 046h, 0c0h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h ; 0x3aec
        DB 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x3afa | st3@ (55,0x030b) park @0x3b04
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h ; 0x3b08
        DB 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh ; 0x3b16
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h ; 0x3b24
        DB 000h, 0ebh, 000h, 066h, 0c7h, 046h, 0c0h, 000h, 000h, 000h, 000h, 08bh, 046h, 0dch ; 0x3b32
        DB 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3b40
@Op42_3b4b$qnvt1ul:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x3b4b | st3@ (1,0x4106) park @0x3b58; st2@ (57,0x2a6e) park @0x3b4c
        DB 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x3b59 | st3@ (51,0x1e56) park @0x3b63
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 02bh, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x3b67
        DB 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h ; 0x3b75
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x3b83 | st3@ (2,0x112f) park @0x3b84
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x3b91 | st2@ (57,0x2a6e) park @0x3b9e; st3@ (51,0x1de1) park @0x3b92
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x3b9f | st3@ (1,0x4106) park @0x3baa
        DB 000h, 016h, 08dh, 046h, 00eh, 050h, 016h, 08dh, 046h, 00ah, 050h, 0ffh, 076h, 008h ; 0x3bad
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0deh, 000h, 083h, 0c4h, 00ch, 066h, 0ffh, 076h ; 0x3bbb
        DB 00eh, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh ; 0x3bc9
        DB 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x3bd7 | st3@ (2,0x0ef8) park @0x3bda

SEG42C  ENDS
        END
