; O42_196E.ASM - MAIN16.DLL ord-42 cell [0x196e,0x1db5) (1095 B of 16078; seg 42 gid 0x1148, fn [0x196e,0x1af2) + fn [0x1b16,0x1ba1) + run [0x1af2,0x1b16) + tail run [0x1ba1,0x1db5)).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 19: st2 x3, st3 x14, st5 x2; far-call sites 0.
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
; WORD SEGDEF (start 0x196e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG42C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG42C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h, 09ah ; 0x196e | st2@ (57,0x2a6e) park @0x196f
        DB 0ffh, 0ffh, 000h, 000h, 0c6h, 046h, 0fdh, 000h, 08ah, 046h, 01ch, 050h, 0ffh, 076h ; 0x197c | st3@ (1,0x4106) park @0x197c
        DB 018h, 0ffh, 076h, 016h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x198a
        DB 090h, 00eh, 0e8h, 079h, 001h, 083h, 0c4h, 00eh, 016h, 08dh, 046h, 0f4h, 050h, 016h ; 0x1998
        DB 08dh, 046h, 0f8h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 030h ; 0x19a6
        DB 022h, 083h, 0c4h, 00ch, 080h, 07eh, 01ah, 000h, 074h, 05ch, 066h, 083h, 07eh, 00ah ; 0x19b4
        DB 007h, 074h, 007h, 066h, 083h, 07eh, 00ah, 012h, 075h, 030h, 066h, 06ah, 000h, 066h ; 0x19c2
        DB 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 0f8h, 066h, 0ffh, 076h, 0f8h, 01eh ; 0x19d0
        DB 068h, 0f4h, 02ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h ; 0x19de
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 066h, 0ffh, 046h, 0f8h, 066h, 0ffh ; 0x19ec | st3@ (2,0x0d71) park @0x19ed
        DB 046h, 0f4h, 066h, 0ffh, 076h, 0f8h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x19fa
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 095h, 019h, 083h, 0c4h, 00ch, 066h, 0ffh ; 0x1a08
        DB 046h, 0f4h, 0ebh, 000h, 066h, 083h, 07eh, 012h, 000h, 00fh, 084h, 09dh, 000h, 066h ; 0x1a16
        DB 083h, 07eh, 00ah, 007h, 075h, 00ah, 066h, 08bh, 046h, 0f8h, 066h, 083h, 0c0h, 003h ; 0x1a24
        DB 0ebh, 008h, 066h, 08bh, 046h, 0f8h, 066h, 083h, 0c0h, 002h, 066h, 03bh, 046h, 0f4h ; 0x1a32
        DB 07dh, 05ch, 066h, 083h, 07eh, 012h, 000h, 074h, 055h, 0c6h, 046h, 0fdh, 001h, 066h ; 0x1a40
        DB 083h, 07eh, 00ah, 007h, 075h, 02ch, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah ; 0x1a4e
        DB 000h, 066h, 0ffh, 076h, 0f4h, 066h, 0ffh, 076h, 0f4h, 01eh, 068h, 0f8h, 02ah, 0c4h ; 0x1a5c
        DB 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h ; 0x1a6a | st3@ (2,0x0d71) park @0x1a75
        DB 000h, 083h, 0c4h, 01ch, 066h, 0ffh, 046h, 0f4h, 066h, 0ffh, 076h, 0f4h, 0ffh, 076h ; 0x1a78
        DB 014h, 0ffh, 076h, 012h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 011h ; 0x1a86
        DB 019h, 083h, 0c4h, 00ch, 066h, 0ffh, 046h, 0f4h, 0ebh, 022h, 080h, 07eh, 01ah, 000h ; 0x1a94
        DB 074h, 01ch, 066h, 08bh, 046h, 0f8h, 066h, 040h, 066h, 050h, 0ffh, 076h, 010h, 0ffh ; 0x1aa2
        DB 076h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1ab0 | st3@ (44,0x11fa) park @0x1ab9
        DB 0c4h, 00ch, 066h, 08bh, 046h, 0f4h, 066h, 083h, 0c0h, 0feh, 066h, 03bh, 046h, 0f8h ; 0x1abe
        DB 07eh, 01ah, 066h, 0ffh, 076h, 0f4h, 066h, 08bh, 046h, 0f8h, 066h, 040h, 066h, 050h ; 0x1acc
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0b8h, 020h, 083h, 0c4h, 00ch ; 0x1ada
        DB 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h ; 0x1ae8 | st3@ (8,0x1c0e) park @0x1af2
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1af6
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x1b04
        DB 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1b12 | st2@ (57,0x2a6e) park @0x1b17; st5@ (42,0x1af2) park @0x1b14
        DB 0b8h, 03ah, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x1b20 | st5@ (42,0x1b00) park @0x1b2c; st2@ (42,0x0000) park @0x1b29; st3@ (1,0x4106) park @0x1b24
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 016h, 08dh, 046h, 0d4h, 050h, 016h, 08dh, 046h, 0d8h ; 0x1b2e | st3@ (55,0x0000) park @0x1b2f
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 09dh, 020h, 083h, 0c4h ; 0x1b3c
        DB 00ch, 066h, 0ffh, 076h, 0d4h, 066h, 0ffh, 076h, 0d8h, 066h, 0ffh, 076h, 00ah, 0c4h ; 0x1b4a
        DB 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h ; 0x1b58 | st3@ (2,0x119e) park @0x1b63
        DB 000h, 083h, 0c4h, 010h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 0ffh, 076h, 0d2h, 0ffh ; 0x1b66
        DB 076h, 0d0h, 0c4h, 05eh, 0d0h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h ; 0x1b74
        DB 004h, 089h, 056h, 0ceh, 089h, 046h, 0cch, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 0c4h ; 0x1b82
        DB 05eh, 0d0h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 004h, 089h, 056h ; 0x1b90
        DB 0cah, 089h, 046h, 0c8h, 0e9h, 088h, 001h, 080h, 07eh, 012h, 000h, 074h, 027h, 080h ; 0x1b9e
        DB 07eh, 012h, 000h, 00fh, 084h, 048h, 001h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh ; 0x1bac
        DB 076h, 0ceh, 0ffh, 076h, 0cch, 0c4h, 05eh, 0cch, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x1bba
        DB 048h, 083h, 0c4h, 008h, 00ah, 0c0h, 00fh, 084h, 029h, 001h, 0c6h, 046h, 0c5h, 000h ; 0x1bc8
        DB 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 08bh, 046h, 0c8h, 066h ; 0x1bd6
        DB 083h, 0c0h, 002h, 066h, 050h, 066h, 08bh, 046h, 0c8h, 066h, 040h, 066h, 050h, 016h ; 0x1be4
        DB 08dh, 046h, 0c6h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h ; 0x1bf2
        DB 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 08ah, 046h, 0c6h, 098h, 03dh ; 0x1c00 | st3@ (2,0x0bde) park @0x1c02
        DB 020h, 000h, 075h, 004h, 0c6h, 046h, 0c5h, 001h, 066h, 06ah, 000h, 066h, 06ah, 000h ; 0x1c0e
        DB 066h, 06ah, 000h, 066h, 0ffh, 076h, 0c8h, 066h, 08bh, 046h, 0c8h, 066h, 048h, 066h ; 0x1c1c
        DB 050h, 016h, 08dh, 046h, 0c6h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h ; 0x1c2a
        DB 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 08ah, 046h, 0c6h ; 0x1c38 | st3@ (2,0x0bde) park @0x1c3c
        DB 098h, 03dh, 020h, 000h, 075h, 004h, 0c6h, 046h, 0c5h, 001h, 080h, 07eh, 0c5h, 000h ; 0x1c46
        DB 074h, 032h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 08bh, 046h ; 0x1c54
        DB 0c8h, 066h, 040h, 066h, 050h, 066h, 0ffh, 076h, 0c8h, 01eh, 068h, 0fah, 02ah, 0c4h ; 0x1c62
        DB 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h ; 0x1c70 | st3@ (2,0x0d71) park @0x1c7b
        DB 000h, 083h, 0c4h, 01ch, 066h, 0ffh, 04eh, 0d4h, 0ebh, 02ch, 066h, 06ah, 000h, 066h ; 0x1c7e
        DB 06ah, 000h, 066h, 06ah, 000h, 066h, 08bh, 046h, 0c8h, 066h, 040h, 066h, 050h, 066h ; 0x1c8c
        DB 0ffh, 076h, 0c8h, 01eh, 068h, 0fbh, 02ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h ; 0x1c9a
        DB 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 066h, 083h ; 0x1ca8 | st3@ (2,0x0d71) park @0x1cad
        DB 07eh, 00ah, 007h, 075h, 040h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h ; 0x1cb6
        DB 066h, 0ffh, 076h, 0c8h, 066h, 08bh, 046h, 0c8h, 066h, 048h, 066h, 050h, 01eh, 068h ; 0x1cc4
        DB 0fdh, 02ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah ; 0x1cd2
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 066h, 08bh, 046h, 0c8h, 066h, 048h, 066h ; 0x1ce0 | st3@ (2,0x0d71) park @0x1ce0
        DB 03bh, 046h, 0d8h, 07dh, 004h, 066h, 0ffh, 04eh, 0d8h, 066h, 0ffh, 04eh, 0d4h, 0ffh ; 0x1cee
        DB 076h, 0d2h, 0ffh, 076h, 0d0h, 0c4h, 05eh, 0d0h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x1cfc
        DB 008h, 083h, 0c4h, 004h, 089h, 056h, 0ceh, 089h, 046h, 0cch, 0ffh, 076h, 0d2h, 0ffh ; 0x1d0a
        DB 076h, 0d0h, 0c4h, 05eh, 0d0h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h ; 0x1d18
        DB 004h, 089h, 056h, 0cah, 089h, 046h, 0c8h, 066h, 083h, 07eh, 0cch, 000h, 074h, 00ch ; 0x1d26
        DB 066h, 08bh, 046h, 0c8h, 066h, 03bh, 046h, 0d4h, 00fh, 08ch, 065h, 0feh, 066h, 0ffh ; 0x1d34
        DB 076h, 0d4h, 066h, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x1d42
        DB 0e8h, 04ah, 01eh, 083h, 0c4h, 00ch, 066h, 08bh, 046h, 0d0h, 066h, 089h, 046h, 0fah ; 0x1d50
        DB 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x1d5e
        DB 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h ; 0x1d6c | st3@ (55,0x030b) park @0x1d6e
        DB 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h ; 0x1d7a
        DB 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h ; 0x1d88
        DB 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 066h, 0c7h, 046h, 0d0h, 000h ; 0x1d96
        DB 000h, 000h, 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh ; 0x1da4
        DB 05dh, 04dh, 0cbh                                ; 0x1db2

SEG42C  ENDS
        END
