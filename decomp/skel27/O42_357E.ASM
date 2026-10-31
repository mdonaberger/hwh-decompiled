; O42_357E.ASM - MAIN16.DLL ord-42 cell [0x357e,0x391e) (928 B of 16078; seg 42 gid 0x1148, run [0x357e,0x391e)).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 22: st3 x21, st5 x1; far-call sites 0.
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
; WORD SEGDEF (start 0x357e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG42C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG42C

        DB 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 083h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08ah ; 0x357e
        DB 087h, 0bch, 000h, 088h, 046h, 0dbh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x358c | st3@ (40,0x25e6) park @0x3599
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ch ; 0x359a
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0d0h, 089h, 046h ; 0x35a8 | st3@ (1,0x4080) park @0x35aa
        DB 0ceh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ch, 066h, 089h, 046h, 0cah, 033h ; 0x35b6
        DB 0ffh, 066h, 06ah, 0ffh, 066h, 06ah, 000h, 066h, 06ah, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x35c4
        DB 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x35d2 | st3@ (2,0x119e) park @0x35da
        DB 010h, 089h, 056h, 0d4h, 089h, 046h, 0d2h, 033h, 0f6h, 0ebh, 00ah, 0c4h, 05eh, 0ceh ; 0x35e0
        DB 003h, 0deh, 026h, 0c6h, 007h, 000h, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h ; 0x35ee
        DB 066h, 026h, 03bh, 047h, 00ch, 072h, 0e8h, 0ffh, 076h, 0d4h, 0ffh, 076h, 0d2h, 0c4h ; 0x35fc
        DB 05eh, 0d2h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 0e9h, 015h, 002h, 0c4h, 05eh ; 0x360a
        DB 0d6h, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0c2h, 0b9h, 005h, 000h, 0bbh ; 0x3618
        DB 0dch, 038h, 066h, 02eh, 08bh, 007h, 066h, 03bh, 046h, 0c2h, 074h, 008h, 083h, 0c3h ; 0x3626
        DB 004h, 0e2h, 0f1h, 0e9h, 0e1h, 001h, 003h, 0c9h, 003h, 0d9h, 02eh, 0ffh, 067h, 00ah ; 0x3634
        DB 033h, 0f6h, 0ebh, 00ah, 0c4h, 05eh, 0ceh, 003h, 0deh, 026h, 0c6h, 007h, 000h, 046h ; 0x3642
        DB 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 00ch, 072h, 0e8h ; 0x3650
        DB 033h, 0f6h, 0ebh, 064h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0c6h, 066h, 0ffh ; 0x365e
        DB 076h, 0c6h, 08bh, 046h, 0d6h, 005h, 054h, 000h, 0ffh, 076h, 0d8h, 050h, 09ah, 0ffh ; 0x366c | st3@ (24,0x0ec1) park @0x3679
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 08bh, 046h, 006h, 005h, 008h, 000h ; 0x367a
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0f8h ; 0x3688 | st3@ (18,0x00dd) park @0x368d
        DB 083h, 0ffh, 0ffh, 074h, 009h, 0c4h, 05eh, 0ceh, 003h, 0dfh, 026h, 0c6h, 007h, 001h ; 0x3696
        DB 066h, 00fh, 0bfh, 0c6h, 066h, 03bh, 046h, 0cah, 07fh, 00bh, 01eh, 068h, 040h, 02bh ; 0x36a4
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0ebh, 009h, 01eh, 068h, 060h, 02bh, 09ah, 0ffh, 0ffh ; 0x36b2 | st3@ (29,0x1963) park @0x36be; st3@ (51,0x06a4) park @0x36b3
        DB 000h, 000h, 083h, 0c4h, 004h, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 0d6h, 066h ; 0x36c0
        DB 026h, 03bh, 047h, 058h, 072h, 08eh, 0e9h, 044h, 001h, 0c4h, 05eh, 0d6h, 066h, 026h ; 0x36ce
        DB 08bh, 047h, 044h, 066h, 089h, 046h, 0beh, 0ffh, 076h, 0c0h, 0ffh, 076h, 0beh, 08bh ; 0x36dc
        DB 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x36ea | st3@ (18,0x00dd) park @0x36f4
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h ; 0x36f8
        DB 0f8h, 0ffh, 074h, 026h, 0ffh, 076h, 0c0h, 0ffh, 076h, 0beh, 08bh, 046h, 006h, 005h ; 0x3706
        DB 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x3714 | st3@ (18,0x00dd) park @0x371b
        DB 08eh, 046h, 0d0h, 003h, 046h, 0ceh, 08bh, 0d8h, 026h, 0c6h, 007h, 000h, 0ebh, 00ch ; 0x3722
        DB 01eh, 068h, 081h, 02bh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0e9h, 0dch ; 0x3730 | st3@ (29,0x1963) park @0x3735
        DB 000h, 0c4h, 05eh, 0d6h, 066h, 026h, 08bh, 047h, 044h, 066h, 089h, 046h, 0beh, 0ffh ; 0x373e
        DB 076h, 0c0h, 0ffh, 076h, 0beh, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h ; 0x374c
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h ; 0x375a | st3@ (18,0x00dd) park @0x375c
        DB 010h, 083h, 0c4h, 008h, 066h, 083h, 0f8h, 0ffh, 074h, 026h, 0ffh, 076h, 0c0h, 0ffh ; 0x3768
        DB 076h, 0beh, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x3776 | st3@ (18,0x00dd) park @0x3783
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08eh, 046h, 0d0h, 003h, 046h, 0ceh, 08bh, 0d8h ; 0x3784
        DB 026h, 0c6h, 007h, 001h, 0ebh, 00ch, 01eh, 068h, 0b0h, 02bh, 09ah, 0ffh, 0ffh, 000h ; 0x3792 | st3@ (29,0x1963) park @0x379d
        DB 000h, 083h, 0c4h, 004h, 0ebh, 075h, 0c4h, 05eh, 0d6h, 066h, 026h, 08bh, 047h, 044h ; 0x37a0
        DB 066h, 089h, 046h, 0beh, 0ffh, 076h, 0c0h, 0ffh, 076h, 0beh, 08bh, 046h, 006h, 005h ; 0x37ae
        DB 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h ; 0x37bc | st3@ (18,0x00dd) park @0x37c3
        DB 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h, 0f8h, 0ffh, 074h ; 0x37ca
        DB 034h, 0ffh, 076h, 0c0h, 0ffh, 076h, 0beh, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh ; 0x37d8
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08eh, 046h, 0d0h ; 0x37e6 | st3@ (18,0x00dd) park @0x37ea
        DB 003h, 046h, 0ceh, 08bh, 0d8h, 026h, 08ah, 007h, 050h, 0ffh, 076h, 0d8h, 0ffh, 076h ; 0x37f4
        DB 0d6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0ebh, 00ch, 01eh, 068h, 0dfh ; 0x3802 | st3@ (10,0x091d) park @0x3804
        DB 02bh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ebh, 000h, 0ffh, 076h, 0d4h ; 0x3810 | st3@ (29,0x1963) park @0x3812
        DB 0ffh, 076h, 0d2h, 0c4h, 05eh, 0d2h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h ; 0x381e
        DB 0c4h, 004h, 089h, 056h, 0d8h, 089h, 046h, 0d6h, 066h, 083h, 07eh, 0d6h, 000h, 00fh ; 0x382c
        DB 085h, 0d9h, 0fdh, 0ffh, 076h, 0d0h, 0ffh, 076h, 0ceh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x383a | st3@ (1,0x3fa4) park @0x3844
        DB 083h, 0c4h, 004h, 066h, 08bh, 046h, 0d2h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x3848
        DB 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh ; 0x3856 | st3@ (55,0x030b) park @0x3863
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h ; 0x3864
        DB 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x3872
        DB 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h ; 0x3880
        DB 046h, 0e8h, 006h, 000h, 0ebh, 000h, 066h, 0c7h, 046h, 0d2h, 000h, 000h, 000h, 000h ; 0x388e
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 074h, 000h ; 0x389c
        DB 083h, 0c4h, 008h, 080h, 07eh, 0dbh, 000h, 075h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h ; 0x38aa
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 08ah, 046h ; 0x38b8 | st3@ (40,0x260d) park @0x38ba
        DB 0dbh, 026h, 088h, 087h, 0bch, 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 05fh ; 0x38c6
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 003h, 000h, 000h, 000h, 007h, 000h ; 0x38d4
        DB 000h, 000h, 00fh, 000h, 000h, 000h, 010h, 000h, 000h, 000h, 012h, 000h, 000h, 000h ; 0x38e2
        DB 03fh, 037h, 0a6h, 037h, 03fh, 037h, 0d7h, 036h, 042h, 036h, 0ffh, 0ffh, 000h, 000h ; 0x38f0 | st3@ (8,0x1c0e) park @0x38fa
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x38fe
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x390c
        DB 000h, 000h, 0ffh, 0ffh                          ; 0x391a | st5@ (42,0x38fa) park @0x391c

SEG42C  ENDS
        END
