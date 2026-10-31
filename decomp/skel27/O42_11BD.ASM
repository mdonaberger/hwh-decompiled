; O42_11BD.ASM - MAIN16.DLL ord-42 cell [0x11bd,0x15ab) (1006 B of 16078; seg 42 gid 0x1148, fn [0x11e1,0x133e) + fn [0x133e,0x1410) + fn [0x1410,0x14a0) + fn [0x14a0,0x1517) + fn [0x1517,0x15ab) + head run [0x11bd,0x11e1) - BYTE at the odd seam).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 20: st2 x6, st3 x12, st5 x2; far-call sites 0.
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
; BYTE SEGDEF (start 0x11bd ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG42C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG42C

        DB 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x11bd | st3@ (8,0x1c0e) park @0x11bd
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x11cb
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x11d9 | st2@ (57,0x2a6e) park @0x11e2; st5@ (42,0x11bd) park @0x11df
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 030h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh ; 0x11e7 | st2@ (42,0x0000) park @0x11f4; st3@ (1,0x4106) park @0x11ef
        DB 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 06ah, 0ffh, 066h, 06ah ; 0x11f5 | st3@ (55,0x0000) park @0x11fa; st5@ (42,0x11cb) park @0x11f7
        DB 000h, 066h, 06ah, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h ; 0x1203
        DB 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 089h, 056h, 0dah, 089h, 046h ; 0x1211 | st3@ (2,0x119e) park @0x1213
        DB 0d8h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h, 026h, 0c4h, 01fh, 026h ; 0x121f
        DB 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 0ffh, 076h ; 0x122d
        DB 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h ; 0x123b
        DB 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 0c6h, 046h, 0cfh, 000h, 066h ; 0x1249
        DB 08bh, 046h, 0d4h, 066h, 03bh, 046h, 00ah, 074h, 007h, 066h, 083h, 07eh, 0d4h, 000h ; 0x1257
        DB 075h, 004h, 0c6h, 046h, 0cfh, 001h, 0ebh, 047h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x1265
        DB 0c4h, 05eh, 0d8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 089h ; 0x1273
        DB 056h, 0d6h, 089h, 046h, 0d4h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h ; 0x1281
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h ; 0x128f
        DB 046h, 0d0h, 066h, 08bh, 046h, 0d4h, 066h, 03bh, 046h, 00ah, 074h, 007h, 066h, 083h ; 0x129d
        DB 07eh, 0d4h, 000h, 075h, 004h, 0c6h, 046h, 0cfh, 001h, 080h, 07eh, 0cfh, 000h, 074h ; 0x12ab
        DB 0b3h, 066h, 08bh, 046h, 0d4h, 066h, 03bh, 046h, 00ah, 074h, 014h, 01eh, 068h, 0c7h ; 0x12b9
        DB 02ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 0c7h, 046h, 0d0h, 0ffh ; 0x12c7 | st3@ (29,0x1963) park @0x12c9
        DB 0ffh, 0ffh, 0ffh, 066h, 08bh, 046h, 0d8h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x12d5
        DB 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh ; 0x12e3 | st3@ (55,0x030b) park @0x12f0
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h ; 0x12f1
        DB 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x12ff
        DB 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h ; 0x130d
        DB 046h, 0e8h, 006h, 000h, 0ebh, 000h, 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h ; 0x131b
        DB 08bh, 056h, 0d2h, 08bh, 046h, 0d0h, 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h ; 0x1329
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x1337 | st2@ (57,0x2a6e) park @0x133f
        DB 01eh, 08eh, 0d8h, 0b8h, 012h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c6h, 046h, 0f1h ; 0x1345 | st3@ (1,0x4106) park @0x134c
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1353 | st3@ (44,0x2a1c) park @0x135b
        DB 004h, 00ah, 0c0h, 074h, 004h, 0c6h, 046h, 0f1h, 001h, 066h, 083h, 07eh, 00ah, 0ffh ; 0x1361
        DB 075h, 03ah, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0bbh, 000h, 000h, 074h, 00fh, 0c4h ; 0x136f
        DB 05eh, 006h, 066h, 026h, 08bh, 087h, 09eh, 000h, 066h, 089h, 046h, 00ah, 0ebh, 020h ; 0x137d
        DB 016h, 08dh, 046h, 0f2h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x138b
        DB 076h, 006h, 090h, 00eh, 0e8h, 045h, 028h, 083h, 0c4h, 00ch, 066h, 08bh, 046h, 0f2h ; 0x1399
        DB 066h, 089h, 046h, 00ah, 016h, 08dh, 046h, 0fah, 050h, 066h, 06ah, 0ffh, 066h, 0ffh ; 0x13a7
        DB 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah ; 0x13b5
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 089h, 056h, 0eeh, 089h, 046h, 0ech, 066h ; 0x13c3 | st3@ (2,0x1165) park @0x13c3
        DB 083h, 07eh, 0ech, 000h, 074h, 02fh, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 0fah ; 0x13d1
        DB 075h, 025h, 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 0eeh, 0ffh, 076h, 0ech, 0c4h, 05eh ; 0x13df
        DB 0ech, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h ; 0x13ed
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0f1h, 08ah, 046h, 0f1h ; 0x13fb
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x1409 | st2@ (57,0x2a6e) park @0x1411
        DB 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c6h, 046h, 0f5h ; 0x1417 | st3@ (1,0x4106) park @0x141e
        DB 000h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0bbh, 000h, 000h, 074h, 01ch, 0c4h, 05eh ; 0x1425
        DB 006h, 066h, 026h, 08bh, 087h, 09ah, 000h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h ; 0x1433
        DB 066h, 026h, 08bh, 087h, 09eh, 000h, 066h, 089h, 046h, 0f6h, 0ebh, 018h, 016h, 08dh ; 0x1441
        DB 046h, 0f6h, 050h, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x144f
        DB 090h, 00eh, 0e8h, 083h, 027h, 083h, 0c4h, 00ch, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x145d
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 06ch, 0fdh, 083h, 0c4h, 008h, 089h ; 0x146b
        DB 056h, 0f2h, 089h, 046h, 0f0h, 066h, 08bh, 046h, 0f0h, 066h, 03bh, 046h, 0fah, 074h ; 0x1479
        DB 00ah, 066h, 08bh, 046h, 0f0h, 066h, 03bh, 046h, 0f6h, 075h, 004h, 0c6h, 046h, 0f5h ; 0x1487
        DB 001h, 08ah, 046h, 0f5h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x1495 | st2@ (57,0x2a6e) park @0x14a1
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x14a3 | st3@ (1,0x4106) park @0x14ae
        DB 000h, 0c6h, 046h, 0f5h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0bbh, 000h, 000h ; 0x14b1
        DB 074h, 01ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 09ah, 000h, 066h, 089h, 046h ; 0x14bf
        DB 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 09eh, 000h, 066h, 089h, 046h, 0f6h ; 0x14cd
        DB 0ebh, 018h, 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 076h ; 0x14db
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0f3h, 026h, 083h, 0c4h, 00ch, 066h, 08bh ; 0x14e9
        DB 046h, 00ah, 066h, 03bh, 046h, 0fah, 074h, 00ah, 066h, 08bh, 046h, 00ah, 066h, 03bh ; 0x14f7
        DB 046h, 0f6h, 075h, 004h, 0c6h, 046h, 0f5h, 001h, 08ah, 046h, 0f5h, 08dh, 066h, 0feh ; 0x1505
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1513 | st2@ (57,0x2a6e) park @0x1518
        DB 0b8h, 00eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c6h, 046h, 0f5h, 000h, 0c4h, 05eh ; 0x1521 | st3@ (1,0x4106) park @0x1525
        DB 006h, 026h, 080h, 0bfh, 0bbh, 000h, 000h, 074h, 01ch, 0c4h, 05eh, 006h, 066h, 026h ; 0x152f
        DB 08bh, 087h, 09ah, 000h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x153d
        DB 087h, 09eh, 000h, 066h, 089h, 046h, 0f6h, 0ebh, 018h, 016h, 08dh, 046h, 0f6h, 050h ; 0x154b
        DB 016h, 08dh, 046h, 0fah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x1559
        DB 07ch, 026h, 083h, 0c4h, 00ch, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x1567
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 065h, 0fch, 083h, 0c4h, 008h, 089h, 056h, 0f2h, 089h ; 0x1575
        DB 046h, 0f0h, 066h, 08bh, 046h, 0fah, 066h, 048h, 066h, 03bh, 046h, 0f0h, 074h, 00ch ; 0x1583
        DB 066h, 08bh, 046h, 0f6h, 066h, 048h, 066h, 03bh, 046h, 0f0h, 075h, 004h, 0c6h, 046h ; 0x1591
        DB 0f5h, 001h, 08ah, 046h, 0f5h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x159f

SEG42C  ENDS
        END
