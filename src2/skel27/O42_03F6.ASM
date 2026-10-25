; O42_03F6.ASM - MAIN16.DLL ord-42 cell [0x03f6,0x0d8b) (2453 B of 16078; seg 42 gid 0x1148, run [0x03f6,0x0d8b)).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 17: st3 x16, st5 x1; far-call sites 0.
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
; WORD SEGDEF (start 0x03f6 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG42C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG42C

        DB 0c8h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 0c4h, 05eh, 0c8h, 026h, 0c4h, 01fh, 026h ; 0x03f6
        DB 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 089h, 056h, 0c6h, 089h, 046h, 0c4h, 0ffh, 076h ; 0x0404
        DB 0cah, 0ffh, 076h, 0c8h, 0c4h, 05eh, 0c8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h ; 0x0412
        DB 083h, 0c4h, 004h, 089h, 056h, 0beh, 089h, 046h, 0bch, 0ffh, 076h, 0cah, 0ffh, 076h ; 0x0420
        DB 0c8h, 0c4h, 05eh, 0c8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h ; 0x042e
        DB 089h, 056h, 0c2h, 089h, 046h, 0c0h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 0c4h, 05eh ; 0x043c
        DB 0c8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 004h, 089h, 056h, 0bah ; 0x044a
        DB 089h, 046h, 0b8h, 066h, 083h, 07eh, 0c4h, 000h, 074h, 02ch, 066h, 08bh, 046h, 0b0h ; 0x0458
        DB 066h, 048h, 066h, 03bh, 046h, 0bch, 075h, 020h, 066h, 08bh, 046h, 0c4h, 066h, 089h ; 0x0466
        DB 046h, 0c0h, 066h, 08bh, 046h, 0bch, 066h, 089h, 046h, 0b8h, 066h, 0c7h, 046h, 0c4h ; 0x0474
        DB 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0bch, 0ffh, 0ffh, 0ffh, 0ffh, 066h, 083h ; 0x0482
        DB 07eh, 0c0h, 000h, 074h, 078h, 066h, 08bh, 046h, 0b0h, 066h, 048h, 066h, 03bh, 046h ; 0x0490
        DB 0b8h, 075h, 06ch, 0c6h, 046h, 0afh, 000h, 066h, 083h, 07eh, 0c4h, 000h, 074h, 01bh ; 0x049e
        DB 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h, 0c4h, 05eh, 0c4h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x04ac
        DB 05fh, 04ch, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 004h, 06ah, 001h, 0ebh, 002h, 06ah ; 0x04ba
        DB 000h, 06ah, 000h, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x04c8 | st3@ (51,0x1888) park @0x04d2
        DB 083h, 0c4h, 008h, 088h, 046h, 0afh, 080h, 07eh, 0afh, 000h, 074h, 02bh, 0ffh, 076h ; 0x04d6
        DB 0c2h, 0ffh, 076h, 0c0h, 0c4h, 05eh, 0c0h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 034h ; 0x04e4
        DB 083h, 0c4h, 004h, 066h, 0ffh, 076h, 0b8h, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 0ffh ; 0x04f2
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 041h, 036h, 083h, 0c4h, 00ch, 066h ; 0x0500
        DB 083h, 07eh, 0c4h, 000h, 074h, 076h, 066h, 08bh, 046h, 0bch, 066h, 03bh, 046h, 0b4h ; 0x050e
        DB 075h, 06ch, 0c6h, 046h, 0afh, 000h, 066h, 083h, 07eh, 0c0h, 000h, 074h, 01bh, 0ffh ; 0x051c
        DB 076h, 0c2h, 0ffh, 076h, 0c0h, 0c4h, 05eh, 0c0h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x052a
        DB 04ch, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 004h, 06ah, 001h, 0ebh, 002h, 06ah, 000h ; 0x0538
        DB 06ah, 000h, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0546 | st3@ (51,0x194e) park @0x054f
        DB 0c4h, 008h, 088h, 046h, 0afh, 080h, 07eh, 0afh, 000h, 074h, 02bh, 0ffh, 076h, 0c6h ; 0x0554
        DB 0ffh, 076h, 0c4h, 0c4h, 05eh, 0c4h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 034h, 083h ; 0x0562
        DB 0c4h, 004h, 066h, 0ffh, 076h, 0bch, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h, 0ffh, 076h ; 0x0570
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0c4h, 035h, 083h, 0c4h, 00ch, 0c4h, 05eh ; 0x057e
        DB 006h, 066h, 026h, 08bh, 087h, 0a6h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 087h ; 0x058c
        DB 0aah, 000h, 00fh, 084h, 059h, 002h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 0aah ; 0x059a
        DB 000h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 087h, 09eh, 000h, 00fh, 084h, 043h, 002h ; 0x05a8
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 0aah, 000h, 066h, 048h, 066h, 083h, 0f8h ; 0x05b6
        DB 000h, 07ch, 00dh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 0aah, 000h, 066h, 048h ; 0x05c4
        DB 0ebh, 003h, 066h, 033h, 0c0h, 066h, 089h, 046h, 0b4h, 0c4h, 05eh, 006h, 066h, 026h ; 0x05d2
        DB 08bh, 087h, 0aah, 000h, 066h, 040h, 066h, 089h, 046h, 0b0h, 066h, 083h, 07eh, 0c8h ; 0x05e0
        DB 000h, 074h, 051h, 066h, 08bh, 046h, 0c8h, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh ; 0x05ee
        DB 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh ; 0x05fc | st3@ (55,0x030b) park @0x0609
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h ; 0x060a
        DB 010h, 000h, 0c7h, 046h, 0d8h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h ; 0x0618
        DB 0f6h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h ; 0x0626
        DB 046h, 0d8h, 016h, 000h, 0ebh, 000h, 066h, 0c7h, 046h, 0c8h, 000h, 000h, 000h, 000h ; 0x0634
        DB 066h, 0ffh, 076h, 0b0h, 066h, 0ffh, 076h, 0b4h, 066h, 06ah, 0ffh, 0c4h, 05eh, 006h ; 0x0642
        DB 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0650 | st3@ (2,0x119e) park @0x0659
        DB 0c4h, 010h, 089h, 056h, 0cah, 089h, 046h, 0c8h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h ; 0x065e
        DB 0c4h, 05eh, 0c8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 089h ; 0x066c
        DB 056h, 0c6h, 089h, 046h, 0c4h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 0c4h, 05eh, 0c8h ; 0x067a
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 004h, 089h, 056h, 0beh, 089h ; 0x0688
        DB 046h, 0bch, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 0c4h, 05eh, 0c8h, 026h, 0c4h, 01fh ; 0x0696
        DB 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 089h, 056h, 0c2h, 089h, 046h, 0c0h, 0ffh ; 0x06a4
        DB 076h, 0cah, 0ffh, 076h, 0c8h, 0c4h, 05eh, 0c8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x06b2
        DB 010h, 083h, 0c4h, 004h, 089h, 056h, 0bah, 089h, 046h, 0b8h, 066h, 083h, 07eh, 0c4h ; 0x06c0
        DB 000h, 074h, 02ch, 066h, 08bh, 046h, 0b0h, 066h, 048h, 066h, 03bh, 046h, 0bch, 075h ; 0x06ce
        DB 020h, 066h, 08bh, 046h, 0c4h, 066h, 089h, 046h, 0c0h, 066h, 08bh, 046h, 0bch, 066h ; 0x06dc
        DB 089h, 046h, 0b8h, 066h, 0c7h, 046h, 0c4h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h ; 0x06ea
        DB 0bch, 0ffh, 0ffh, 0ffh, 0ffh, 066h, 083h, 07eh, 0c0h, 000h, 074h, 078h, 066h, 08bh ; 0x06f8
        DB 046h, 0b0h, 066h, 048h, 066h, 03bh, 046h, 0b8h, 075h, 06ch, 0c6h, 046h, 0afh, 000h ; 0x0706
        DB 066h, 083h, 07eh, 0c4h, 000h, 074h, 01bh, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h, 0c4h ; 0x0714
        DB 05eh, 0c4h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 004h, 00ah, 0c0h ; 0x0722
        DB 074h, 004h, 06ah, 001h, 0ebh, 002h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 0c2h, 0ffh ; 0x0730
        DB 076h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 088h, 046h, 0afh, 080h ; 0x073e | st3@ (51,0x1888) park @0x0741
        DB 07eh, 0afh, 000h, 074h, 02bh, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 0c4h, 05eh, 0c0h ; 0x074c
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 004h, 066h, 0ffh, 076h, 0b8h ; 0x075a
        DB 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x0768
        DB 0e8h, 0d2h, 033h, 083h, 0c4h, 00ch, 066h, 083h, 07eh, 0c4h, 000h, 074h, 076h, 066h ; 0x0776
        DB 08bh, 046h, 0bch, 066h, 03bh, 046h, 0b4h, 075h, 06ch, 0c6h, 046h, 0afh, 000h, 066h ; 0x0784
        DB 083h, 07eh, 0c0h, 000h, 074h, 01bh, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 0c4h, 05eh ; 0x0792
        DB 0c0h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 004h, 00ah, 0c0h, 074h ; 0x07a0
        DB 004h, 06ah, 001h, 0ebh, 002h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 0c6h, 0ffh, 076h ; 0x07ae
        DB 0c4h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 088h, 046h, 0afh, 080h, 07eh ; 0x07bc | st3@ (51,0x194e) park @0x07be
        DB 0afh, 000h, 074h, 02bh, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h, 0c4h, 05eh, 0c4h, 026h ; 0x07ca
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 004h, 066h, 0ffh, 076h, 0bch, 0ffh ; 0x07d8
        DB 076h, 0c6h, 0ffh, 076h, 0c4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x07e6
        DB 055h, 033h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 0a6h, 000h ; 0x07f4
        DB 0c4h, 05eh, 006h, 066h, 026h, 03bh, 087h, 09ah, 000h, 00fh, 084h, 043h, 002h, 0c4h ; 0x0802
        DB 05eh, 006h, 066h, 026h, 08bh, 087h, 09ah, 000h, 066h, 048h, 066h, 083h, 0f8h, 000h ; 0x0810
        DB 07ch, 00dh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 09ah, 000h, 066h, 048h, 0ebh ; 0x081e
        DB 003h, 066h, 033h, 0c0h, 066h, 089h, 046h, 0b4h, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x082c
        DB 087h, 09ah, 000h, 066h, 040h, 066h, 089h, 046h, 0b0h, 066h, 083h, 07eh, 0c8h, 000h ; 0x083a
        DB 074h, 051h, 066h, 08bh, 046h, 0c8h, 066h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f2h ; 0x0848
        DB 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 09ah, 0ffh, 0ffh ; 0x0856 | st3@ (55,0x030b) park @0x0862
        DB 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h ; 0x0864
        DB 000h, 0c7h, 046h, 0d8h, 02eh, 000h, 06ah, 003h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x0872
        DB 0c4h, 05eh, 0f2h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h ; 0x0880
        DB 0d8h, 026h, 000h, 0ebh, 000h, 066h, 0c7h, 046h, 0c8h, 000h, 000h, 000h, 000h, 066h ; 0x088e
        DB 0ffh, 076h, 0b0h, 066h, 0ffh, 076h, 0b4h, 066h, 06ah, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x089c
        DB 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x08aa | st3@ (2,0x119e) park @0x08b2
        DB 010h, 089h, 056h, 0cah, 089h, 046h, 0c8h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 0c4h ; 0x08b8
        DB 05eh, 0c8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 089h, 056h ; 0x08c6
        DB 0c6h, 089h, 046h, 0c4h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 0c4h, 05eh, 0c8h, 026h ; 0x08d4
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 004h, 089h, 056h, 0beh, 089h, 046h ; 0x08e2
        DB 0bch, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 0c4h, 05eh, 0c8h, 026h, 0c4h, 01fh, 026h ; 0x08f0
        DB 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 089h, 056h, 0c2h, 089h, 046h, 0c0h, 0ffh, 076h ; 0x08fe
        DB 0cah, 0ffh, 076h, 0c8h, 0c4h, 05eh, 0c8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h ; 0x090c
        DB 083h, 0c4h, 004h, 089h, 056h, 0bah, 089h, 046h, 0b8h, 066h, 083h, 07eh, 0c4h, 000h ; 0x091a
        DB 074h, 02ch, 066h, 08bh, 046h, 0b0h, 066h, 048h, 066h, 03bh, 046h, 0bch, 075h, 020h ; 0x0928
        DB 066h, 08bh, 046h, 0c4h, 066h, 089h, 046h, 0c0h, 066h, 08bh, 046h, 0bch, 066h, 089h ; 0x0936
        DB 046h, 0b8h, 066h, 0c7h, 046h, 0c4h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0bch ; 0x0944
        DB 0ffh, 0ffh, 0ffh, 0ffh, 066h, 083h, 07eh, 0c0h, 000h, 074h, 078h, 066h, 08bh, 046h ; 0x0952
        DB 0b0h, 066h, 048h, 066h, 03bh, 046h, 0b8h, 075h, 06ch, 0c6h, 046h, 0afh, 000h, 066h ; 0x0960
        DB 083h, 07eh, 0c4h, 000h, 074h, 01bh, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h, 0c4h, 05eh ; 0x096e
        DB 0c4h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 004h, 00ah, 0c0h, 074h ; 0x097c
        DB 004h, 06ah, 001h, 0ebh, 002h, 06ah, 000h, 06ah, 001h, 0ffh, 076h, 0c2h, 0ffh, 076h ; 0x098a
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 088h, 046h, 0afh, 080h, 07eh ; 0x0998 | st3@ (51,0x1888) park @0x099a
        DB 0afh, 000h, 074h, 02bh, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 0c4h, 05eh, 0c0h, 026h ; 0x09a6
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 004h, 066h, 0ffh, 076h, 0b8h, 0ffh ; 0x09b4
        DB 076h, 0c2h, 0ffh, 076h, 0c0h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x09c2
        DB 079h, 031h, 083h, 0c4h, 00ch, 066h, 083h, 07eh, 0c4h, 000h, 074h, 076h, 066h, 08bh ; 0x09d0
        DB 046h, 0bch, 066h, 03bh, 046h, 0b4h, 075h, 06ch, 0c6h, 046h, 0afh, 000h, 066h, 083h ; 0x09de
        DB 07eh, 0c0h, 000h, 074h, 01bh, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 0c4h, 05eh, 0c0h ; 0x09ec
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 004h ; 0x09fa
        DB 06ah, 001h, 0ebh, 002h, 06ah, 000h, 06ah, 001h, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h ; 0x0a08
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 088h, 046h, 0afh, 080h, 07eh, 0afh ; 0x0a16 | st3@ (51,0x194e) park @0x0a17
        DB 000h, 074h, 02bh, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h, 0c4h, 05eh, 0c4h, 026h, 0c4h ; 0x0a24
        DB 01fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 004h, 066h, 0ffh, 076h, 0bch, 0ffh, 076h ; 0x0a32
        DB 0c6h, 0ffh, 076h, 0c4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0fch ; 0x0a40
        DB 030h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 09ah, 000h, 0c4h ; 0x0a4e
        DB 05eh, 006h, 066h, 026h, 03bh, 087h, 09eh, 000h, 00fh, 084h, 059h, 002h, 0c4h, 05eh ; 0x0a5c
        DB 006h, 066h, 026h, 08bh, 087h, 0aah, 000h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 087h ; 0x0a6a
        DB 09eh, 000h, 00fh, 084h, 043h, 002h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 09eh ; 0x0a78
        DB 000h, 066h, 048h, 066h, 083h, 0f8h, 000h, 07ch, 00dh, 0c4h, 05eh, 006h, 066h, 026h ; 0x0a86
        DB 08bh, 087h, 09eh, 000h, 066h, 048h, 0ebh, 003h, 066h, 033h, 0c0h, 066h, 089h, 046h ; 0x0a94
        DB 0b4h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 09eh, 000h, 066h, 040h, 066h, 089h ; 0x0aa2
        DB 046h, 0b0h, 066h, 083h, 07eh, 0c8h, 000h, 074h, 051h, 066h, 08bh, 046h, 0c8h, 066h ; 0x0ab0
        DB 089h, 046h, 0eeh, 066h, 083h, 07eh, 0eeh, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h ; 0x0abe
        DB 0f0h, 0ffh, 076h, 0eeh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh ; 0x0acc | st3@ (55,0x030b) park @0x0ad1
        DB 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0d8h, 03eh, 000h, 06ah ; 0x0ada
        DB 003h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 0c4h, 05eh, 0eeh, 026h, 0c4h, 01fh, 026h ; 0x0ae8
        DB 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d8h, 036h, 000h, 0ebh, 000h, 066h, 0c7h ; 0x0af6
        DB 046h, 0c8h, 000h, 000h, 000h, 000h, 066h, 0ffh, 076h, 0b0h, 066h, 0ffh, 076h, 0b4h ; 0x0b04
        DB 066h, 06ah, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h ; 0x0b12
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 089h, 056h, 0cah, 089h, 046h, 0c8h ; 0x0b20 | st3@ (2,0x119e) park @0x0b21
        DB 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 0c4h, 05eh, 0c8h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x0b2e
        DB 05fh, 004h, 083h, 0c4h, 004h, 089h, 056h, 0c6h, 089h, 046h, 0c4h, 0ffh, 076h, 0cah ; 0x0b3c
        DB 0ffh, 076h, 0c8h, 0c4h, 05eh, 0c8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h ; 0x0b4a
        DB 0c4h, 004h, 089h, 056h, 0beh, 089h, 046h, 0bch, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h ; 0x0b58
        DB 0c4h, 05eh, 0c8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 089h ; 0x0b66
        DB 056h, 0c2h, 089h, 046h, 0c0h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 0c4h, 05eh, 0c8h ; 0x0b74
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 004h, 089h, 056h, 0bah, 089h ; 0x0b82
        DB 046h, 0b8h, 066h, 083h, 07eh, 0c4h, 000h, 074h, 02ch, 066h, 08bh, 046h, 0b0h, 066h ; 0x0b90
        DB 048h, 066h, 03bh, 046h, 0bch, 075h, 020h, 066h, 08bh, 046h, 0c4h, 066h, 089h, 046h ; 0x0b9e
        DB 0c0h, 066h, 08bh, 046h, 0bch, 066h, 089h, 046h, 0b8h, 066h, 0c7h, 046h, 0c4h, 000h ; 0x0bac
        DB 000h, 000h, 000h, 066h, 0c7h, 046h, 0bch, 0ffh, 0ffh, 0ffh, 0ffh, 066h, 083h, 07eh ; 0x0bba
        DB 0c0h, 000h, 074h, 078h, 066h, 08bh, 046h, 0b0h, 066h, 048h, 066h, 03bh, 046h, 0b8h ; 0x0bc8
        DB 075h, 06ch, 0c6h, 046h, 0afh, 000h, 066h, 083h, 07eh, 0c4h, 000h, 074h, 01bh, 0ffh ; 0x0bd6
        DB 076h, 0c6h, 0ffh, 076h, 0c4h, 0c4h, 05eh, 0c4h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x0be4
        DB 04ch, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 004h, 06ah, 001h, 0ebh, 002h, 06ah, 000h ; 0x0bf2
        DB 06ah, 001h, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0c00 | st3@ (51,0x1888) park @0x0c09
        DB 0c4h, 008h, 088h, 046h, 0afh, 080h, 07eh, 0afh, 000h, 074h, 02bh, 0ffh, 076h, 0c2h ; 0x0c0e
        DB 0ffh, 076h, 0c0h, 0c4h, 05eh, 0c0h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 034h, 083h ; 0x0c1c
        DB 0c4h, 004h, 066h, 0ffh, 076h, 0b8h, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 0ffh, 076h ; 0x0c2a
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 00ah, 02fh, 083h, 0c4h, 00ch, 066h, 083h ; 0x0c38
        DB 07eh, 0c4h, 000h, 074h, 076h, 066h, 08bh, 046h, 0bch, 066h, 03bh, 046h, 0b4h, 075h ; 0x0c46
        DB 06ch, 0c6h, 046h, 0afh, 000h, 066h, 083h, 07eh, 0c0h, 000h, 074h, 01bh, 0ffh, 076h ; 0x0c54
        DB 0c2h, 0ffh, 076h, 0c0h, 0c4h, 05eh, 0c0h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 04ch ; 0x0c62
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 004h, 06ah, 001h, 0ebh, 002h, 06ah, 000h, 06ah ; 0x0c70
        DB 001h, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0c7e | st3@ (51,0x194e) park @0x0c86
        DB 008h, 088h, 046h, 0afh, 080h, 07eh, 0afh, 000h, 074h, 02bh, 0ffh, 076h, 0c6h, 0ffh ; 0x0c8c
        DB 076h, 0c4h, 0c4h, 05eh, 0c4h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h ; 0x0c9a
        DB 004h, 066h, 0ffh, 076h, 0bch, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h, 0ffh, 076h, 008h ; 0x0ca8
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 08dh, 02eh, 083h, 0c4h, 00ch, 08bh, 046h, 008h ; 0x0cb6
        DB 08bh, 056h, 006h, 081h, 0c2h, 096h, 000h, 089h, 046h, 0ach, 089h, 056h, 0aah, 08bh ; 0x0cc4
        DB 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 0a2h, 000h, 089h, 046h, 0a8h, 089h, 056h ; 0x0cd2
        DB 0a6h, 0c4h, 05eh, 0aah, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 0a6h, 066h, 026h ; 0x0ce0
        DB 089h, 047h, 004h, 0c4h, 05eh, 0aah, 066h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 0a6h ; 0x0cee
        DB 066h, 026h, 089h, 047h, 008h, 066h, 083h, 07eh, 0c8h, 000h, 074h, 051h, 066h, 08bh ; 0x0cfc
        DB 046h, 0c8h, 066h, 089h, 046h, 0eah, 066h, 083h, 07eh, 0eah, 000h, 074h, 03ah, 06ah ; 0x0d0a
        DB 000h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0d18 | st3@ (55,0x030b) park @0x0d20
        DB 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0d8h ; 0x0d26
        DB 04eh, 000h, 06ah, 003h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 0c4h, 05eh, 0eah, 026h ; 0x0d34
        DB 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d8h, 046h, 000h, 0ebh ; 0x0d42
        DB 000h, 066h, 0c7h, 046h, 0c8h, 000h, 000h, 000h, 000h, 08bh, 046h, 0cch, 036h, 0a3h ; 0x0d50
        DB 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh ; 0x0d5e | st3@ (8,0x1c0e) park @0x0d67
        DB 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch ; 0x0d6c
        DB 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h ; 0x0d7a
        DB 000h, 0ffh, 0ffh                                ; 0x0d88 | st5@ (42,0x0d67) park @0x0d89

SEG42C  ENDS
        END
