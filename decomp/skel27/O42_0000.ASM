; O42_0000.ASM - MAIN16.DLL ord-42 cell [0x0000,0x03f6) (1014 B of 16078; seg 42 gid 0x1148, 4 fns [0x0000..0x03f6] + 4 inter-fn runs).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 56: st2 x8, st3 x32, st5 x16; far-call sites 0.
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
; WORD SEGDEF (start 0x0000 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG42C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG42C

; MINTS T1Ledger16 (readout 021): @Op42_0000$qnv - the seg-42 offset-0 cross anchor home
; (zero image bytes: one PUBLIC + one LABEL line, the O8_0000
; cell-start mint precedent).
        PUBLIC  @Op42_0000$qnv
@Op42_0000$qnv  LABEL   BYTE

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0000 | st3@ (4,0x2908) park @0x0000
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x000e | st3@ (4,0x294a) park @0x000e
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x001c | st3@ (4,0x294a) park @0x001c
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x002a | st5@ (42,0x0000) park @0x0036
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h ; 0x0038 | st5@ (42,0x000e) park @0x003e
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh ; 0x0046 | st2@ (57,0x2a6e) park @0x0049; st5@ (42,0x001c) park @0x0046
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x0054 | st3@ (55,0x0000) park @0x0061; st5@ (42,0x002a) park @0x005e; st2@ (42,0x0000) park @0x005b; st3@ (1,0x4106) park @0x0056
        DB 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0062
        DB 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h ; 0x0070 | st3@ (34,0x0fa8) park @0x0076
        DB 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh ; 0x007e
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h ; 0x008c | st3@ (34,0x1486) park @0x008e
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h ; 0x009a | st3@ (34,0x0fa8) park @0x009e
        DB 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh ; 0x00a8
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch ; 0x00b6 | st3@ (34,0x0f3c) park @0x00ba
        DB 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h ; 0x00c4
        DB 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh ; 0x00d2 | st3@ (4,0x2908) park @0x00de
        DB 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h ; 0x00e0 | st3@ (4,0x294a) park @0x00e8
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h ; 0x00ee | st3@ (4,0x294a) park @0x00f6
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh ; 0x00fc
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h ; 0x010a | st5@ (42,0x00de) park @0x0110
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh ; 0x0118 | st2@ (57,0x2a6e) park @0x011b; st5@ (42,0x00f6) park @0x0118
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x0126 | st3@ (55,0x0000) park @0x0133; st5@ (42,0x0104) park @0x0130; st2@ (42,0x0000) park @0x012d; st3@ (1,0x4106) park @0x0128
        DB 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x0134
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh ; 0x0142 | st3@ (34,0x0e42) park @0x014e
        DB 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x0150
        DB 0e8h, 0e7h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h ; 0x015e
        DB 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh ; 0x016c | st3@ (34,0x0f3c) park @0x0179
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah ; 0x017a
        DB 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah ; 0x0188
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh ; 0x0196 | st3@ (4,0x2908) park @0x019d
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h ; 0x01a4 | st3@ (4,0x294a) park @0x01a7
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h ; 0x01b2 | st3@ (4,0x294a) park @0x01b5
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h ; 0x01c0
        DB 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh ; 0x01ce | st2@ (57,0x2a6e) park @0x01da; st5@ (42,0x01b5) park @0x01d7; st5@ (42,0x019d) park @0x01cf
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x01dc | st3@ (1,0x4106) park @0x01e7
        DB 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h ; 0x01ea | st3@ (55,0x0000) park @0x01f2; st5@ (42,0x01c3) park @0x01ef; st2@ (42,0x0000) park @0x01ec
        DB 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h ; 0x01f8
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh ; 0x0206 | st3@ (34,0x0e42) park @0x0207
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h ; 0x0214
        DB 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h ; 0x0222
        DB 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0230 | st3@ (34,0x0f3c) park @0x0238
        DB 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h ; 0x023e
        DB 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh ; 0x024c
        DB 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h ; 0x025a | st3@ (8,0x1c0e) park @0x025c
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h ; 0x0268 | st3@ (8,0x1c0e) park @0x026a
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0f2h, 0ffh, 000h, 000h, 000h, 000h ; 0x0276 | st3@ (8,0x1c0e) park @0x0278
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0eeh, 0ffh, 000h, 000h, 000h, 000h ; 0x0284 | st3@ (8,0x1c0e) park @0x0286
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0eah, 0ffh, 000h, 000h, 000h, 000h ; 0x0292 | st3@ (8,0x1c0e) park @0x0294
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0cch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x02a0
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h ; 0x02ae | st5@ (42,0x025c) park @0x02b6
        DB 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x02bc | st5@ (42,0x026a) park @0x02c6
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 026h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x02ca | st5@ (42,0x0278) park @0x02d6
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 036h, 000h, 005h, 000h, 000h, 000h ; 0x02d8
        DB 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 046h, 000h, 005h, 000h ; 0x02e6 | st5@ (42,0x0286) park @0x02e6
        DB 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x02f4 | st2@ (57,0x2a6e) park @0x02f9; st5@ (42,0x0294) park @0x02f6
        DB 0b8h, 058h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x0302 | st5@ (42,0x02a2) park @0x030e; st2@ (42,0x0000) park @0x030b; st3@ (1,0x4106) park @0x0306
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c7h, 046h, 0c8h, 000h, 000h, 000h, 000h, 066h ; 0x0310 | st3@ (55,0x0000) park @0x0311
        DB 0c7h, 046h, 0c4h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0c0h, 000h, 000h, 000h ; 0x031e
        DB 000h, 0c6h, 046h, 0afh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 0a6h, 000h ; 0x032c
        DB 0c4h, 05eh, 006h, 066h, 026h, 03bh, 087h, 09ah, 000h, 00fh, 084h, 043h, 002h, 0c4h ; 0x033a
        DB 05eh, 006h, 066h, 026h, 08bh, 087h, 0a6h, 000h, 066h, 048h, 066h, 083h, 0f8h, 000h ; 0x0348
        DB 07ch, 00dh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 0a6h, 000h, 066h, 048h, 0ebh ; 0x0356
        DB 003h, 066h, 033h, 0c0h, 066h, 089h, 046h, 0b4h, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x0364
        DB 087h, 0a6h, 000h, 066h, 040h, 066h, 089h, 046h, 0b0h, 066h, 083h, 07eh, 0c8h, 000h ; 0x0372
        DB 074h, 051h, 066h, 08bh, 046h, 0c8h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah ; 0x0380
        DB 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh ; 0x038e | st3@ (55,0x030b) park @0x039a
        DB 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h ; 0x039c
        DB 000h, 0c7h, 046h, 0d8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x03aa
        DB 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h ; 0x03b8
        DB 0d8h, 006h, 000h, 0ebh, 000h, 066h, 0c7h, 046h, 0c8h, 000h, 000h, 000h, 000h, 066h ; 0x03c6
        DB 0ffh, 076h, 0b0h, 066h, 0ffh, 076h, 0b4h, 066h, 06ah, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x03d4
        DB 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x03e2 | st3@ (2,0x119e) park @0x03ea
        DB 010h, 089h, 056h, 0cah, 089h, 046h              ; 0x03f0

SEG42C  ENDS
        END
