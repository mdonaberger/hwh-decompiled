; O42_1DB5.ASM - MAIN16.DLL ord-42 cell [0x1db5,0x2087) (722 B of 16078; seg 42 gid 0x1148, fn [0x1db5,0x1e5d) + fn [0x1e81,0x1ec0) + fn [0x2023,0x2087) + run [0x1e5d,0x1e81) + run [0x1ec0,0x2023) - BYTE at the odd seam).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 28: st2 x5, st3 x16, st5 x7; far-call sites 0.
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
; BYTE SEGDEF (start 0x1db5 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG42C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG42C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah ; 0x1db5 | st2@ (57,0x2a6e) park @0x1db6
        DB 0ffh, 0ffh, 000h, 000h, 066h, 0c7h, 046h, 0f2h, 000h, 000h, 000h, 000h, 016h, 08dh ; 0x1dc3 | st3@ (1,0x4106) park @0x1dc3
        DB 046h, 0f6h, 050h, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1dd1
        DB 090h, 00eh, 0e8h, 001h, 01eh, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x1ddf
        DB 087h, 084h, 000h, 0a8h, 001h, 074h, 008h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h ; 0x1ded
        DB 0fah, 016h, 08dh, 046h, 0f6h, 050h, 066h, 06ah, 012h, 066h, 0ffh, 076h, 0fah, 0ffh ; 0x1dfb
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 033h, 01eh, 083h, 0c4h, 010h, 089h ; 0x1e09
        DB 056h, 0f4h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 074h, 007h, 066h, 083h ; 0x1e17
        DB 07eh, 0fah, 000h, 075h, 014h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 02ch, 066h ; 0x1e25
        DB 089h, 046h, 0f2h, 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h, 066h, 083h, 07eh ; 0x1e33
        DB 00ah, 000h, 074h, 00bh, 0c4h, 05eh, 00ah, 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h ; 0x1e41
        DB 007h, 08bh, 056h, 0f4h, 08bh, 046h, 0f2h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1e4f
        DB 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1e5d | st3@ (8,0x1b62) park @0x1e5d
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1e6b
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x1e79 | st2@ (57,0x2a6e) park @0x1e82; st5@ (42,0x1e5d) park @0x1e7f
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 030h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh ; 0x1e87 | st2@ (42,0x0000) park @0x1e94; st3@ (1,0x4106) park @0x1e8f
        DB 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 06ah, 0ffh, 0ffh, 076h ; 0x1e95 | st3@ (55,0x0000) park @0x1e9a; st5@ (42,0x1e6b) park @0x1e97
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 093h, 0f4h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h ; 0x1ea3
        DB 00eh, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1eb1
        DB 0cbh, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 0ffh, 066h ; 0x1ebf
        DB 06ah, 0ffh, 01eh, 068h, 0feh, 02ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h ; 0x1ecd
        DB 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 06ah, 068h, 09ah ; 0x1edb | st3@ (2,0x0d71) park @0x1edf
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh ; 0x1ee9 | st3@ (1,0x402a) park @0x1ee9
        DB 0c2h, 074h, 02ah, 0c7h, 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x1ef7
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1f05 | st3@ (35,0x0280) park @0x1f0f
        DB 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 019h, 0c7h, 046h, 0e8h, 006h ; 0x1f13
        DB 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0d2h, 089h, 046h ; 0x1f21
        DB 0d0h, 0c7h, 046h, 0ceh, 012h, 000h, 066h, 06ah, 0ffh, 0ffh, 076h, 0d2h, 0ffh, 076h ; 0x1f2f
        DB 0d0h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 05dh, 014h, 083h, 0c4h ; 0x1f3d
        DB 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0abh, 015h, 083h, 0c4h ; 0x1f4b
        DB 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 064h, 000h, 000h, 016h, 08dh, 046h, 0d4h ; 0x1f59
        DB 050h, 016h, 08dh, 046h, 0d8h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x1f67
        DB 0e8h, 06dh, 01ch, 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0d8h, 066h, 0ffh, 076h, 0d8h ; 0x1f75
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 00fh, 01ch, 083h, 0c4h, 00ch ; 0x1f83
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x1f91 | st3@ (44,0x025c) park @0x1f98
        DB 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1f9f
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1fad | st3@ (4,0x2908) park @0x1fad
        DB 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0eah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1fbb | st3@ (8,0x1ad9) park @0x1fbb
        DB 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0e6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1fc9 | st3@ (8,0x1a52) park @0x1fc9
        DB 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0e2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1fd7 | st3@ (8,0x1a37) park @0x1fd7
        DB 000h, 000h, 000h, 000h, 0c4h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1fe5 | st5@ (42,0x1fad) park @0x1ff1
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h ; 0x1ff3
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 01eh, 000h, 005h, 000h ; 0x2001 | st5@ (42,0x1fbb) park @0x2001
        DB 004h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 02eh, 000h ; 0x200f | st5@ (42,0x1fc9) park @0x2011
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x201d | st2@ (57,0x2a6e) park @0x2024; st5@ (42,0x1fd7) park @0x2021
        DB 08eh, 0d8h, 0b8h, 044h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh ; 0x202b | st2@ (42,0x0000) park @0x2036; st3@ (1,0x4106) park @0x2031
        DB 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0d0h, 006h, 000h, 066h, 06ah ; 0x2039 | st3@ (55,0x0000) park @0x203c; st5@ (42,0x1fe5) park @0x2039
        DB 000h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x2047 | st3@ (34,0x0e42) park @0x204e
        DB 066h, 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0dch, 0f2h, 083h ; 0x2055
        DB 0c4h, 008h, 00ah, 0c0h, 074h, 01eh, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah ; 0x2063
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 056h, 0c4h, 036h, 089h, 016h, 014h ; 0x2071 | st3@ (34,0x0f3c) park @0x2071
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh  ; 0x207f

SEG42C  ENDS
        END
