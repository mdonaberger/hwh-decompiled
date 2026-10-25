; O42_0D8B.ASM - MAIN16.DLL ord-42 cell [0x0d8b,0x11bd) (1074 B of 16078; seg 42 gid 0x1148, fn [0x0d8b,0x0e34) + fn [0x0f0f,0x104b) + fn [0x106f,0x11bd) + run [0x0e34,0x0f0f) + run [0x104b,0x106f) - BYTE at the odd seam).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 28: st2 x6, st3 x17, st5 x5; far-call sites 0.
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
; BYTE SEGDEF (start 0x0d8b ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG42C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG42C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03ah, 000h, 09ah ; 0x0d8b | st2@ (57,0x2a6e) park @0x0d8c
        DB 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 012h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x0d99 | st5@ (42,0x0d75) park @0x0da5; st2@ (42,0x0000) park @0x0da2; st3@ (1,0x4106) park @0x0d99
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 00eh, 066h, 026h, 0ffh, 077h, 004h, 066h ; 0x0da7 | st3@ (55,0x0000) park @0x0da8
        DB 06ah, 000h, 066h, 00fh, 0bfh, 046h, 014h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0db5
        DB 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h ; 0x0dc3 | st3@ (2,0x119e) park @0x0dca
        DB 089h, 056h, 0dah, 089h, 046h, 0d8h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh ; 0x0dd1
        DB 0d8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 089h, 056h, 0d6h ; 0x0ddf
        DB 089h, 046h, 0d4h, 066h, 0c7h, 046h, 0d0h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 00ah ; 0x0ded
        DB 066h, 026h, 0c7h, 007h, 0ffh, 0ffh, 0ffh, 0ffh, 0ebh, 078h, 0c4h, 05eh, 0d4h, 066h ; 0x0dfb
        DB 026h, 08bh, 047h, 044h, 066h, 089h, 046h, 0cch, 066h, 00fh, 0bfh, 0c6h, 066h, 089h ; 0x0e09
        DB 046h, 0c4h, 066h, 0ffh, 076h, 0c4h, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h ; 0x0e17
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0cah, 089h ; 0x0e25 | st3@ (24,0x0ec1) park @0x0e28
        DB 046h, 0c8h, 066h, 08bh, 046h, 0cch, 066h, 03bh, 046h, 0c8h, 075h, 025h, 066h, 08bh ; 0x0e33
        DB 046h, 0d4h, 066h, 089h, 046h, 0d0h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh ; 0x0e41
        DB 0d8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 004h, 0c4h, 05eh, 00ah ; 0x0e4f
        DB 026h, 089h, 057h, 002h, 026h, 089h, 007h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h ; 0x0e5d
        DB 05eh, 0d8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 089h, 056h ; 0x0e6b
        DB 0d6h, 089h, 046h, 0d4h, 066h, 083h, 07eh, 0d4h, 000h, 075h, 081h, 066h, 08bh, 046h ; 0x0e79
        DB 0d8h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h ; 0x0e87
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x0e95 | st3@ (55,0x030b) park @0x0e9c
        DB 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh ; 0x0ea3
        DB 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h ; 0x0eb1
        DB 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h ; 0x0ebf
        DB 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h, 08bh, 056h, 0d2h, 08bh, 046h, 0d0h ; 0x0ecd
        DB 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0edb
        DB 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h ; 0x0ee9 | st3@ (8,0x1c0e) park @0x0eeb
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x0ef7
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h ; 0x0f05 | st2@ (57,0x2a6e) park @0x0f10; st5@ (42,0x0eeb) park @0x0f0d
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 030h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0f13 | st3@ (1,0x4106) park @0x0f1d
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 06ah, 0ffh ; 0x0f21 | st3@ (55,0x0000) park @0x0f28; st5@ (42,0x0ef9) park @0x0f25; st2@ (42,0x0000) park @0x0f22
        DB 066h, 06ah, 000h, 066h, 06ah, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h ; 0x0f2f
        DB 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 089h, 056h, 0dah ; 0x0f3d | st3@ (2,0x119e) park @0x0f41
        DB 089h, 046h, 0d8h, 0c6h, 046h, 0d7h, 000h, 066h, 0c7h, 046h, 0d2h, 000h, 000h, 000h ; 0x0f4b
        DB 000h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h, 026h, 0c4h, 01fh, 026h ; 0x0f59
        DB 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 089h, 056h, 0d0h, 089h, 046h, 0ceh, 066h, 08bh ; 0x0f67
        DB 046h, 0ceh, 066h, 03bh, 046h, 00ah, 074h, 007h, 066h, 083h, 07eh, 0ceh, 000h, 075h ; 0x0f75
        DB 006h, 0c6h, 046h, 0d7h, 001h, 0ebh, 008h, 066h, 08bh, 046h, 0ceh, 066h, 089h, 046h ; 0x0f83
        DB 0d2h, 0ebh, 038h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h, 026h, 0c4h ; 0x0f91
        DB 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 089h, 056h, 0d0h, 089h, 046h, 0ceh ; 0x0f9f
        DB 066h, 08bh, 046h, 0ceh, 066h, 03bh, 046h, 00ah, 074h, 007h, 066h, 083h, 07eh, 0ceh ; 0x0fad
        DB 000h, 075h, 006h, 0c6h, 046h, 0d7h, 001h, 0ebh, 008h, 066h, 08bh, 046h, 0ceh, 066h ; 0x0fbb
        DB 089h, 046h, 0d2h, 080h, 07eh, 0d7h, 000h, 074h, 0c2h, 066h, 083h, 07eh, 0ceh, 000h ; 0x0fc9
        DB 075h, 00ch, 01eh, 068h, 06eh, 02ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0fd7 | st3@ (29,0x1963) park @0x0fde
        DB 066h, 08bh, 046h, 0d8h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h ; 0x0fe5
        DB 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0ff3 | st3@ (55,0x030b) park @0x0ffd
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h ; 0x1001
        DB 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh ; 0x100f
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h ; 0x101d
        DB 000h, 0ebh, 000h, 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h, 08bh, 056h, 0d4h ; 0x102b
        DB 08bh, 046h, 0d2h, 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh ; 0x1039
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h ; 0x1047 | st3@ (8,0x1c0e) park @0x104b
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h ; 0x1055
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh ; 0x1063 | st2@ (57,0x2a6e) park @0x1070; st5@ (42,0x104b) park @0x106d
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 030h, 000h, 09ah, 0ffh, 0ffh ; 0x1071 | st3@ (1,0x4106) park @0x107d
        DB 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h ; 0x107f | st3@ (55,0x0000) park @0x1088; st5@ (42,0x1059) park @0x1085; st2@ (42,0x0000) park @0x1082
        DB 06ah, 0ffh, 066h, 06ah, 000h, 066h, 06ah, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x108d
        DB 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 089h ; 0x109b | st3@ (2,0x119e) park @0x10a1
        DB 056h, 0dah, 089h, 046h, 0d8h, 0c6h, 046h, 0d7h, 000h, 066h, 0c7h, 046h, 0d2h, 000h ; 0x10a9
        DB 000h, 000h, 000h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h, 026h, 0c4h ; 0x10b7
        DB 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 089h, 056h, 0d0h, 089h, 046h, 0ceh ; 0x10c5
        DB 066h, 08bh, 046h, 0ceh, 066h, 03bh, 046h, 00ah, 074h, 007h, 066h, 083h, 07eh, 0ceh ; 0x10d3
        DB 000h, 075h, 004h, 0c6h, 046h, 0d7h, 001h, 0ebh, 02eh, 0ffh, 076h, 0dah, 0ffh, 076h ; 0x10e1
        DB 0d8h, 0c4h, 05eh, 0d8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h ; 0x10ef
        DB 089h, 056h, 0d0h, 089h, 046h, 0ceh, 066h, 08bh, 046h, 0ceh, 066h, 03bh, 046h, 00ah ; 0x10fd
        DB 074h, 007h, 066h, 083h, 07eh, 0ceh, 000h, 075h, 004h, 0c6h, 046h, 0d7h, 001h, 080h ; 0x110b
        DB 07eh, 0d7h, 000h, 074h, 0cch, 080h, 07eh, 0d7h, 000h, 074h, 020h, 066h, 083h, 07eh ; 0x1119
        DB 0ceh, 000h, 074h, 019h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h, 026h ; 0x1127
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 089h, 056h, 0d4h, 089h, 046h ; 0x1135
        DB 0d2h, 066h, 083h, 07eh, 0ceh, 000h, 075h, 00ch, 01eh, 068h, 09bh, 02ah, 09ah, 0ffh ; 0x1143 | st3@ (29,0x1963) park @0x1150
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 08bh, 046h, 0d8h, 066h, 089h, 046h, 0fah ; 0x1151
        DB 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x115f
        DB 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h ; 0x116d | st3@ (55,0x030b) park @0x116f
        DB 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h ; 0x117b
        DB 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h ; 0x1189
        DB 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 066h, 0c7h, 046h, 0d8h, 000h ; 0x1197
        DB 000h, 000h, 000h, 08bh, 056h, 0d4h, 08bh, 046h, 0d2h, 08bh, 05eh, 0dch, 036h, 089h ; 0x11a5
        DB 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x11b3

SEG42C  ENDS
        END
