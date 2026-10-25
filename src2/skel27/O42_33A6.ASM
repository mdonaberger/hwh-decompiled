; O42_33A6.ASM - MAIN16.DLL ord-42 cell [0x33a6,0x357e) (472 B of 16078; seg 42 gid 0x1148, fn [0x33a6,0x3502) + fn [0x3502,0x3520) + fn [0x3544,0x357e) + run [0x3520,0x3544)).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 15: st2 x4, st3 x9, st5 x2; far-call sites 0.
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
; WORD SEGDEF (start 0x33a6 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG42C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG42C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah ; 0x33a6 | st2@ (57,0x2a6e) park @0x33a7
        DB 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 00ah, 000h, 075h, 00fh, 01eh, 068h, 006h ; 0x33b4 | st3@ (1,0x4106) park @0x33b4
        DB 02bh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0e9h, 02dh, 001h, 0ffh, 076h ; 0x33c2 | st3@ (29,0x1a6d) park @0x33c4
        DB 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 034h ; 0x33d0
        DB 083h, 0c4h, 004h, 06ah, 000h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x33de
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 09fh, 0e3h, 083h, 0c4h, 00eh ; 0x33ec
        DB 016h, 08dh, 046h, 0fah, 050h, 066h, 06ah, 0ffh, 066h, 08bh, 046h, 00eh, 066h, 040h ; 0x33fa
        DB 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah ; 0x3408
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h ; 0x3416 | st3@ (2,0x1165) park @0x3416
        DB 083h, 07eh, 0f6h, 000h, 074h, 046h, 066h, 08bh, 046h, 0f6h, 066h, 03bh, 046h, 00ah ; 0x3424
        DB 074h, 03ch, 066h, 06ah, 0ffh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh ; 0x3432 | st3@ (51,0x1be4) park @0x343e
        DB 000h, 000h, 083h, 0c4h, 008h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0f6h ; 0x3440
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 004h, 066h, 0ffh, 076h, 0fah ; 0x344e
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x345c
        DB 0e8h, 0deh, 006h, 083h, 0c4h, 00ch, 066h, 06ah, 0ffh, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x346a
        DB 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x3478 | st3@ (51,0x1be4) park @0x347a
        DB 00ah, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 004h ; 0x3486
        DB 066h, 083h, 07eh, 00eh, 0ffh, 075h, 020h, 016h, 08dh, 046h, 0f2h, 050h, 016h, 08dh ; 0x3494
        DB 046h, 0fah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 035h, 007h ; 0x34a2
        DB 083h, 0c4h, 00ch, 066h, 0ffh, 04eh, 0fah, 0ebh, 00ah, 0ebh, 008h, 066h, 08bh, 046h ; 0x34b0
        DB 00eh, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x34be
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 073h, 006h, 083h, 0c4h ; 0x34cc
        DB 00ch, 066h, 06ah, 0ffh, 066h, 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x34da
        DB 00eh, 0e8h, 0a1h, 008h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 060h ; 0x34e8
        DB 026h, 0c6h, 047h, 014h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x34f6 | st2@ (57,0x2a6e) park @0x3503
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x3504 | st3@ (1,0x4106) park @0x350f
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 083h, 000h, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x3512
        DB 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3520 | st3@ (8,0x1c0e) park @0x3520
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x352e
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x353c | st2@ (57,0x2a6e) park @0x3545; st5@ (42,0x3520) park @0x3542
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 040h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h ; 0x354a | st3@ (1,0x4106) park @0x3552
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h ; 0x3558 | st3@ (55,0x0000) park @0x355f; st5@ (42,0x352e) park @0x355c; st2@ (42,0x0000) park @0x3559
        DB 026h, 080h, 0bfh, 083h, 000h, 000h, 075h, 010h, 08bh, 046h, 0dch, 036h, 0a3h, 014h ; 0x3566
        DB 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3574

SEG42C  ENDS
        END
