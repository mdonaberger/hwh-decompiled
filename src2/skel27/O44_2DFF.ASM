; O44_2DFF.ASM - MAIN16.DLL ord-44 cell [0x2dff,0x30ea) (747 B of 17498; seg 44 gid 0x1158, fn [0x2f79,0x2ff5) + fn [0x2ff5,0x304e) + fn [0x3080,0x30ea) + head run [0x2dff,0x2f79) + run [0x304e,0x3080) - BYTE at the odd seam).
; Segment md5 45e64cab508f37b1dcd8e360148eea8e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x4, st3 x18, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; MINT x1 (the landed-EMITTED law; the w4c ord-29 / w4d
; ord-42 precedents; the 003-w4c/w4d sec.5
; pre-authorization CONFIRMED by this lane's live EXTRN
; sweep):
;   @Op44_2c2b$qnv  x1: TB9BCC6 (EXTRN line 16; the
;       EMITTED `call FAR PTR @Op44_2c2b$qnv` row at
;       line 36)
; The demanding row is the EMITTED CALL FAR PTR st3 record
; ((44,0x2c2b)) from wired ord 28 at source offset 0x0bdc
; (the operand of the 0x9A opcode at 0x0bdb; generator
; re-verified the record from the NE fixup table).  The
; offset is a census6 fn start (generator-asserted).  The
; name binds today to the inert retf scaffold trios:
; EXT27AV.ASM (PUBLIC/label/DB lines 377-379; the LINK-A
; provider per S27CUT-A.RSP line 192) retires at wiring,
; name-matched, ATOMIC -- duplicate-public fatal
; otherwise; EXT27A.ASM (lines 408-410) is LINK-B-ONLY
; (S27CUT-B.RSP line 2) and STAYS -- the W3A law; link B
; never links the O44 cells, so its trio is inert there
; (its retirement joins any future link-B re-ticket
; round); EXT27AM carries NO @Op44 trio (checked).  A
; second landed row into (44,0x2c2b) -- ord 53, st3, soff
; 0x0724 -- rides PARKED at source (the O53_06FB
; annotation row; not a link demand) and re-binds at the
; record-parity passes.  The demanding EMITTED row
; re-resolves from the inert scaffold to REAL ord-44 code
; (consuming bytes untouched; only the provider side
; re-binds).
; WIRING (documented, NOT applied - CEO routes; the wire lane
; owns the wire files): TASM /ml /t; the SEG35C block then the
; SEG44C block as the wave-W4E group, LINK A ONLY (S27CUT-A.RSP),
; in the FINAL W4 rank order recomputed from
; segments-manifest.json:
;   29(24) < 50(38) < 17(39) < 35(40) < 11(41) < 8(42) < 40(43)
;   < 4(44) < 42(45) < 44(46)   (Sigma 110,320 B; the full W4
;   wave)
; i.e. the O35_ block slots BETWEEN the O17 group and the O11
; group (current RSP lines 163/164) and the O44_ block slots
; AFTER the O42 group and BEFORE the T-cell tail (current lines
; 183/184; the O42_3DF9.OBJ+ row continues into the O44 block).
; GLOB-SORT HAZARD: O44_*/O35_* sort lexically BEFORE the
; O4_*/O3_* files ('4'/'5' < '_' at position 3), so a naive glob
; scatters the W4E band INTO the W4A/W3 blocks - the group order
; is EXPLICIT.  The pre-flight found NO PQ0E6E-class partial
; carrier for either segment - zero -zCSEG35C/-zCSEG44C tokens
; exist; the SEG27B.ASM stub bytes retire (SEG35C block lines
; 68-70, stub byte line 69; SEG44C block lines 125-127, stub
; byte line 126; empty SEGDEFs retained - the stub-byte
; retirement law; the SEG41C/SEG43C blocks in the same file are
; the in-file precedent).  The EXT27AV.ASM @Op44_2c2b$qnv trio
; (lines 377-379) retires name-matched, ATOMIC (the LINK-A
; provider; duplicate-public fatal otherwise); the EXT27A.ASM
; trio (lines 408-410) STAYS (LINK-B-ONLY, the W3A law).  See
; src2/target/w4e-manifest.md for the full choreography, the
; per-ord DD-flags note, census reconciliation, and the hub
; verdicts.
; BYTE SEGDEF (start 0x2dff ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG44C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG44C

        DB 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 092h, 000h, 000h, 074h, 05bh, 0c4h, 05eh, 006h ; 0x2dff
        DB 026h, 0c6h, 087h, 092h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 084h ; 0x2e0d
        DB 000h, 0a8h, 001h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x2e1b
        DB 0cah, 001h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 084h, 000h ; 0x2e29
        DB 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 095h, 000h, 000h, 075h ; 0x2e37
        DB 009h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 091h, 000h, 001h, 09ah, 0ffh, 0ffh, 000h ; 0x2e45 | st3@ (51,0x03fc) park @0x2e50
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 08ch, 0d4h, 083h, 0c4h, 004h ; 0x2e53
        DB 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 084h, 000h, 000h ; 0x2e61
        DB 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 094h, 000h, 000h, 074h, 01ah ; 0x2e6f
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 094h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x2e7d
        DB 006h, 00eh, 0e8h, 039h, 0ddh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh ; 0x2e8b
        DB 006h, 026h, 080h, 0bfh, 091h, 000h, 000h, 074h, 01fh, 0c4h, 05eh, 006h, 026h, 0c6h ; 0x2e99
        DB 087h, 091h, 000h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x2ea7 | st3@ (51,0x03fc) park @0x2eac
        DB 006h, 00eh, 0e8h, 057h, 0ddh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh ; 0x2eb5
        DB 006h, 026h, 0c6h, 087h, 081h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x2ec3
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h ; 0x2ed1 | st3@ (40,0x260d) park @0x2ed1
        DB 088h, 000h, 000h, 000h, 000h, 000h, 0ebh, 015h, 066h, 06ah, 000h, 08bh, 046h, 006h ; 0x2edf
        DB 005h, 038h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x2eed | st3@ (5,0x0aa1) park @0x2ef5
        DB 008h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 03ch, 000h, 077h, 0e0h, 0c4h, 05eh ; 0x2efb
        DB 006h, 026h, 080h, 07fh, 07eh, 000h, 074h, 048h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h ; 0x2f09
        DB 07eh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 08fh, 084h, 000h, 001h, 09ah, 0ffh ; 0x2f17 | st3@ (51,0x041f) park @0x2f24
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 092h, 000h, 001h, 0c4h, 05eh ; 0x2f25
        DB 006h, 026h, 0c6h, 087h, 091h, 000h, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x2f33
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x2f41 | st3@ (45,0x025c) park @0x2f41
        DB 0e8h, 074h, 0ddh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h, 008h, 0ffh ; 0x2f4f
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh ; 0x2f5d | st3@ (42,0x3544) park @0x2f60
        DB 076h, 006h, 090h, 00eh, 0e8h, 007h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x2f6b
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x2f79 | st3@ (1,0x4106) park @0x2f86; st2@ (57,0x2c14) park @0x2f7a
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 08ch, 000h, 000h, 000h ; 0x2f87
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 080h, 000h, 000h, 0ffh, 076h, 008h ; 0x2f95
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 04ah, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h ; 0x2fa3
        DB 026h, 080h, 0bfh, 0bah, 000h, 000h, 075h, 00bh, 0c4h, 01eh, 04ch, 04fh, 026h, 083h ; 0x2fb1
        DB 07fh, 014h, 003h, 075h, 000h, 0c4h, 01eh, 04ch, 04fh, 026h, 083h, 07fh, 014h, 001h ; 0x2fbf
        DB 074h, 014h, 066h, 06ah, 0ffh, 066h, 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x2fcd
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h ; 0x2fdb | st3@ (51,0x041f) park @0x2fe4; st3@ (42,0x3d8d) park @0x2fdc
        DB 05eh, 006h, 026h, 0c6h, 087h, 095h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x2fe9 | st2@ (57,0x2c14) park @0x2ff6
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x2ff7 | st3@ (1,0x4106) park @0x3002
        DB 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 0b2h, 000h, 0ffh, 074h, 038h, 0c4h ; 0x3005
        DB 05eh, 006h, 066h, 026h, 0ffh, 0b7h, 0b6h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh ; 0x3013
        DB 0b7h, 0b2h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x3021 | st3@ (42,0x3b9d) park @0x302b
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 0b8h, 0ffh, 0ffh, 0ffh, 0ffh, 066h, 026h ; 0x302f
        DB 089h, 087h, 0b6h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 087h, 0b2h, 000h, 01fh ; 0x303d
        DB 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h ; 0x304b | st3@ (4,0x2908) park @0x304e
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0deh, 0ffh, 000h, 000h, 000h ; 0x3059 | st3@ (4,0x2908) park @0x305c
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0c0h, 0ffh, 000h, 000h, 005h, 000h, 000h ; 0x3067
        DB 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh ; 0x3075 | st2@ (57,0x2c14) park @0x3081; st5@ (44,0x305c) park @0x307e; st5@ (44,0x304e) park @0x3076
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 040h, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x3083 | st3@ (1,0x4106) park @0x308e
        DB 000h, 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x3091 | st3@ (55,0x0000) park @0x309b; st5@ (44,0x306a) park @0x3098; st2@ (44,0x0000) park @0x3095
        DB 033h, 0ffh, 0c6h, 046h, 0bfh, 000h, 0c7h, 046h, 0cch, 006h, 000h, 066h, 06ah, 000h ; 0x309f
        DB 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h ; 0x30ad | st3@ (34,0x0e42) park @0x30b3
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 048h, 066h, 083h, 0f8h, 0ffh, 075h ; 0x30bb
        DB 020h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x30c9 | st3@ (34,0x0f3c) park @0x30d2
        DB 0c4h, 006h, 08bh, 056h, 0c0h, 036h, 089h, 016h, 014h, 000h, 05fh, 05eh, 08dh, 066h ; 0x30d7
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                    ; 0x30e5

SEG44C  ENDS
        END
