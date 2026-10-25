; O42_15AB.ASM - MAIN16.DLL ord-42 cell [0x15ab,0x196e) (963 B of 16078; seg 42 gid 0x1148, 5 fns [0x15ab..0x196e] + 2 inter-fn runs - BYTE at the odd seam).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 23: st2 x6, st3 x14, st5 x3; far-call sites 0.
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
; BYTE SEGDEF (start 0x15ab ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

        EXTRN   @Op42_3ebc$qnv:FAR

SEG42C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG42C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h, 09ah; 0x15ab | st2@ (57,0x2a6e) park @0x15ac
        DB 0ffh, 0ffh, 000h, 000h, 0c6h, 046h, 0f5h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh; 0x15b9 | st3@ (1,0x4106) park @0x15b9
        DB 0bbh, 000h, 000h, 074h, 01ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 09ah, 000h; 0x15c7
        DB 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 09eh, 000h, 066h; 0x15d5
        DB 089h, 046h, 0f6h, 0ebh, 018h, 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0fah; 0x15e3
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0e8h, 025h, 083h, 0c4h; 0x15f1
        DB 00ch, 066h, 08bh, 046h, 0fah, 066h, 048h, 066h, 03bh, 046h, 00ah, 074h, 00ch, 066h; 0x15ff
        DB 08bh, 046h, 0f6h, 066h, 048h, 066h, 03bh, 046h, 00ah, 075h, 004h, 0c6h, 046h, 0f5h; 0x160d
        DB 001h, 08ah, 046h, 0f5h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh; 0x161b | st2@ (57,0x2a6e) park @0x1627
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h, 09ah, 0ffh, 0ffh, 000h; 0x1629 | st3@ (1,0x4106) park @0x1634
        DB 000h, 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 076h, 008h; 0x1637
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 098h, 025h, 083h, 0c4h, 00ch, 066h, 08bh, 046h; 0x1645
        DB 0fah, 066h, 003h, 046h, 00eh, 066h, 03bh, 046h, 0f6h, 07dh, 00ch, 066h, 08bh, 046h; 0x1653
        DB 0fah, 066h, 003h, 046h, 00eh, 066h, 089h, 046h, 0f6h, 066h, 06ah, 000h, 066h, 06ah; 0x1661
        DB 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 0f6h, 066h, 0ffh, 076h, 0fah, 0ffh, 076h; 0x166f
        DB 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h; 0x167d
        DB 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 08dh, 066h, 0feh, 01fh, 05dh; 0x168b | st3@ (2,0x0bde) park @0x168d
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch; 0x1699 | st2@ (57,0x2a6e) park @0x169c
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 080h, 07eh, 010h, 000h, 075h, 01bh, 066h, 06ah; 0x16a7 | st3@ (1,0x4106) park @0x16a9
        DB 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 07eh, 0fch, 083h, 0c4h, 008h; 0x16b5
        DB 00ah, 0c0h, 074h, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 016h, 08dh, 046h; 0x16c3
        DB 0f6h, 050h, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h; 0x16d1
        DB 00eh, 0e8h, 002h, 025h, 083h, 0c4h, 00ch, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h; 0x16df
        DB 06ah, 000h, 066h, 0ffh, 076h, 0f6h, 066h, 0ffh, 076h, 0fah, 0c4h, 05eh, 00ah, 026h; 0x16ed
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h; 0x16fb
        DB 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 080h, 07eh; 0x1709 | st3@ (2,0x0d71) park @0x170e
        DB 00eh, 000h, 074h, 036h, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h, 0f2h, 016h, 08dh; 0x1717
        DB 046h, 0f6h, 050h, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x1725
        DB 090h, 00eh, 0e8h, 0adh, 024h, 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0fah, 066h, 0ffh; 0x1733
        DB 076h, 0f2h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 04fh, 024h, 083h; 0x1741
        DB 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 060h, 026h, 0c6h, 047h, 014h, 001h; 0x174f
        DB 06ah, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h; 0x175d
        DB 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 080h, 07eh, 010h, 000h; 0x176b | st3@ (50,0x1941) park @0x176e
        DB 075h, 014h, 066h, 06ah, 0ffh, 066h, 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x1779
        DB 090h, 00eh, 0e8h, 001h, 026h, 083h, 0c4h, 00ch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh; 0x1787
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah; 0x1795 | st2@ (57,0x2a6e) park @0x1797
        DB 0ffh, 0ffh, 000h, 000h, 080h, 07eh, 012h, 000h, 075h, 019h, 066h, 0ffh, 076h, 00eh; 0x17a3 | st3@ (1,0x4106) park @0x17a3
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 083h, 0fbh, 083h, 0c4h, 008h, 00ah; 0x17b1
        DB 0c0h, 074h, 004h, 01fh, 05dh, 04dh, 0cbh, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x17bf
        DB 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h; 0x17cd
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh            ; 0x17db | st3@ (2,0x10f9) park @0x17dc
        DD     FAR PTR @Op42_3ebc$qnv                                                        ; 0x17e7 st3@ (42,0x3ebc) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x17eb | st3@ (42,0x3ebc) park @0x17f5
        DB 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x17f9
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1807
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x1815 | st5@ (42,0x17e7) park @0x1817
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x1823 | st2@ (57,0x2a6e) park @0x182a; st5@ (42,0x17f5) park @0x1827
        DB 08eh, 0d8h, 0b8h, 028h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah; 0x1831 | st3@ (1,0x4106) park @0x1837
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c6h, 046h, 0d7h; 0x183f | st3@ (55,0x0000) park @0x1846; st5@ (42,0x1803) park @0x1843; st2@ (42,0x0000) park @0x1840
        DB 000h, 080h, 07eh, 00ch, 000h, 074h, 038h, 08ah, 046h, 016h, 050h, 08ah, 046h, 00ch; 0x184d
        DB 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh, 077h, 028h, 0ffh, 076h; 0x185b
        DB 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 00fh, 0bfh, 0c6h; 0x1869
        DB 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0eah, 000h, 083h; 0x1877
        DB 0c4h, 018h, 088h, 046h, 0d7h, 0ebh, 027h, 0c6h, 046h, 0d7h, 000h, 08ah, 046h, 016h; 0x1885
        DB 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh, 077h, 028h, 066h, 00fh; 0x1893
        DB 0bfh, 0c6h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 066h; 0x18a1
        DB 002h, 083h, 0c4h, 00eh, 080h, 07eh, 00ch, 000h, 075h, 050h, 066h, 083h, 07eh, 00eh; 0x18af
        DB 000h, 074h, 049h, 066h, 08bh, 046h, 00eh, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh; 0x18bd
        DB 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh; 0x18cb | st3@ (55,0x030b) park @0x18d8
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h; 0x18d9
        DB 010h, 000h, 0c7h, 046h, 0e4h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h; 0x18e7
        DB 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h; 0x18f5
        DB 046h, 0e4h, 006h, 000h, 0ebh, 000h, 080h, 07eh, 0d7h, 000h, 075h, 050h, 066h, 083h; 0x1903
        DB 07eh, 012h, 000h, 074h, 049h, 066h, 08bh, 046h, 012h, 066h, 089h, 046h, 0f6h, 066h; 0x1911
        DB 083h, 07eh, 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h; 0x191f
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h; 0x192d | st3@ (55,0x030b) park @0x192e
        DB 001h, 006h, 010h, 000h, 0c7h, 046h, 0e4h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h; 0x193b
        DB 0ffh, 076h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h; 0x1949
        DB 006h, 0c7h, 046h, 0e4h, 016h, 000h, 0ebh, 000h, 08bh, 046h, 0d8h, 036h, 0a3h, 014h; 0x1957
        DB 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                              ; 0x1965

SEG42C  ENDS
        END
