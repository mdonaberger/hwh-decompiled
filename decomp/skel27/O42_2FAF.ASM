; O42_2FAF.ASM - MAIN16.DLL ord-42 cell [0x2faf,0x33a6) (1015 B of 16078; seg 42 gid 0x1148, 4 fns [0x2faf..0x33a6] + 5 inter-fn runs - BYTE at the odd seam).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 43: st2 x8, st3 x27, st5 x8; far-call sites 0.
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
; BYTE SEGDEF (start 0x2faf ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @ScenePair6$qnvt1t2t3@0x338 (iso-true 002a:32e7)

        .286

        PUBLIC  @Op42_3205$qnv
SEG42C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG42C
        PUBLIC  @ScenePair6$qnvt1t2t3

        DB 06ah, 049h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h ; 0x2faf | st3@ (1,0x402a) park @0x2fb2
        DB 046h, 0fah, 00bh, 0c2h, 074h, 02bh, 0c7h, 046h, 0e8h, 00eh, 000h, 08ah, 046h, 00eh ; 0x2fbd
        DB 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah ; 0x2fcb
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 00eh ; 0x2fd9 | st3@ (49,0x12a8) park @0x2fd9
        DB 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h ; 0x2fe7
        DB 056h, 0dah, 089h, 046h, 0d8h, 066h, 06ah, 0ffh, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x2ff5
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 098h, 003h, 083h, 0c4h, 00ch ; 0x3003
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x3011 | st3@ (44,0x025c) park @0x3018
        DB 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x301f
        DB 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x302d | st3@ (8,0x1ad9) park @0x302d
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x303b
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x3049 | st2@ (57,0x2a6e) park @0x3052; st5@ (42,0x302d) park @0x304f
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh ; 0x3057 | st2@ (42,0x0000) park @0x3064; st3@ (1,0x4106) park @0x305f
        DB 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 06ah, 0ffh, 0ffh, 076h ; 0x3065 | st3@ (55,0x0000) park @0x306a; st5@ (42,0x303b) park @0x3067
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c3h, 0e2h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h ; 0x3073
        DB 00eh, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x3081
        DB 0cbh, 06ah, 056h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch ; 0x308f | st3@ (1,0x402a) park @0x3093
        DB 089h, 046h, 0fah, 00bh, 0c2h, 074h, 024h, 0c7h, 046h, 0e8h, 00eh, 000h, 0ffh, 076h ; 0x309d
        DB 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x30ab | st3@ (46,0x025c) park @0x30b3
        DB 006h, 066h, 036h, 083h, 02eh, 010h, 000h, 011h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh ; 0x30b9
        DB 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h ; 0x30c7
        DB 06ah, 0ffh, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x30d5
        DB 090h, 00eh, 0e8h, 0beh, 002h, 083h, 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x30e3
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 0dch, 036h, 0a3h, 014h ; 0x30f1 | st3@ (44,0x025c) park @0x30f2
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h ; 0x30ff | st3@ (8,0x1b30) park @0x3107
        DB 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh ; 0x310d
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h ; 0x311b
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h ; 0x3129 | st2@ (57,0x2a6e) park @0x312c; st5@ (42,0x3107) park @0x3129
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x3137 | st3@ (55,0x0000) park @0x3144; st5@ (42,0x3115) park @0x3141; st2@ (42,0x0000) park @0x313e; st3@ (1,0x4106) park @0x3139
        DB 0ffh, 000h, 000h, 066h, 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x3145
        DB 0e9h, 0e1h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 00eh, 08bh, 046h, 0dch, 036h, 0a3h ; 0x3153
        DB 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 06ah, 046h, 09ah, 0ffh, 0ffh ; 0x3161 | st3@ (1,0x402a) park @0x316d
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h ; 0x316f
        DB 024h, 0c7h, 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x317d
        DB 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 036h, 083h, 02eh, 010h ; 0x318b | st3@ (28,0x07ba) park @0x318d
        DB 000h, 00dh, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h ; 0x3199
        DB 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 06ah, 0ffh, 0ffh, 076h, 0dah, 0ffh ; 0x31a7
        DB 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0e4h, 001h, 083h ; 0x31b5
        DB 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x31c3 | st3@ (44,0x025c) park @0x31cc
        DB 0c4h, 004h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x31d1
        DB 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h ; 0x31df | st3@ (8,0x1a52) park @0x31e1
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x31ed
        DB      0FFh, 0FFh, 006h, 000h, 005h, 000h, 000h, 000h, 0FFh, 0FFh  ; 0x31fb | st5@ (42,0x31e1) park @0x3203
        PUBLIC  _O42_3205                   ; T32MINT T2 re-home mint (readout 102): iso-true 42:0x3205 = base 0x2faf + idx 0x256 (iso demand record 53:0x1c61)
_O42_3205:
@Op42_3205$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h  ; 0x3205 | 0x31fb | st2@ (57,0x2a6e) park @0x3206
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x3209 | st3@ (1,0x4106) park @0x3213
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 06ah, 0ffh ; 0x3217 | st3@ (55,0x0000) park @0x321e; st5@ (42,0x31ef) park @0x321b; st2@ (42,0x0000) park @0x3218
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 00fh, 0e1h, 083h, 0c4h, 008h, 00ah ; 0x3225
        DB 0c0h, 074h, 00eh, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh ; 0x3233
        DB 05dh, 04dh, 0cbh, 06ah, 057h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h ; 0x3241 | st3@ (1,0x402a) park @0x3247
        DB 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 02ch, 0c7h, 046h, 0e8h, 00eh, 000h ; 0x324f
        DB 06ah, 000h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch ; 0x325d
        DB 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h, 036h, 083h ; 0x326b | st3@ (53,0x0c14) park @0x326f
        DB 02eh, 010h, 000h, 011h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch ; 0x3279
        DB 08bh, 046h, 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 06ah, 0ffh, 0ffh, 076h ; 0x3287
        DB 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 002h ; 0x3295
        DB 001h, 083h, 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h ; 0x32a3 | st3@ (44,0x025c) park @0x32ae
        DB 000h, 083h, 0c4h, 004h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh ; 0x32b1
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h ; 0x32bf | st3@ (8,0x1b47) park @0x32c3
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h ; 0x32cd
        DB 000h,000h,0ffh,0ffh,006h,000h,005h,000h,000h,000h,0ffh,0ffh
@ScenePair6$qnvt1t2t3:
        DB 0b8h,0ffh
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h, 09ah, 0ffh, 0ffh ; 0x32e9 | st3@ (1,0x4106) park @0x32f5
        DB 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h ; 0x32f7 | st3@ (55,0x0000) park @0x3300; st5@ (42,0x32d1) park @0x32fd; st2@ (42,0x0000) park @0x32fa
        DB 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 02dh, 0e0h, 083h, 0c4h ; 0x3305
        DB 008h, 00ah, 0c0h, 074h, 00eh, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h ; 0x3313
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 06ah, 064h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x3321 | st3@ (1,0x402a) park @0x3329
        DB 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 02dh, 0c7h, 046h, 0e8h ; 0x332f
        DB 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x333d
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch ; 0x334b | st3@ (26,0x1354) park @0x3352
        DB 066h, 036h, 083h, 02eh, 010h, 000h, 015h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h ; 0x3359
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 06ah ; 0x3367
        DB 0ffh, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x3375
        DB 00eh, 0e8h, 01fh, 000h, 083h, 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x3383
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h ; 0x3391 | st3@ (44,0x025c) park @0x3391
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh        ; 0x339f

SEG42C  ENDS
        END
