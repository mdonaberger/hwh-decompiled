; UC161172.ASM - UNLOCK.EXE ord-32 cell [0x0c16,0x1172) (1372 B of 6315; seg 32 gid 0x10f8, census (roster)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 6,315; fixup TABLES DIFFER (262/262 records, identical soffset sets; 7 far-call targets shifted per binary: H -> 0x0c3b, 0x6b4e, 0x6b6f, 0x6b6f, 0x6b6f, 0x31ed, 0x501b, U -> 0x0c32, 0x6a5e, 0x6a7f, 0x6a7f, 0x6a7f, 0x315a, 0x4f2b); data differs at 76 B in 25 clusters of the per-binary DGROUP-immediate class (
;         [0x04b6,0x04b8) [0x04c3,0x04c5) [0x06d7,0x06d9) [0x06ec,0x06ee)
;         [0x0701,0x0703) [0x0716,0x0718) [0x072b,0x072d) [0x0740,0x0742)
;         [0x0755,0x0757) [0x076a,0x076c) [0x077f,0x0781) [0x0794,0x0796)
;         [0x07a9,0x07ab) [0x07f2,0x07f8) [0x080a,0x0810) [0x0837,0x083d)
;         [0x0851,0x085f) [0x0870,0x0876) [0x088a,0x0898) [0x08a9,0x08ab)
;         [0x08b6,0x08be) [0x08c9,0x08cb) [0x090a,0x090c) [0x0925,0x092e)
;         [0x1527,0x152d)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 68 fns (1E-class) 5,743 B + 30 runs 572 B = 6,315 checksum-true (both binaries, identical span tables); 262 fixups by-tgt 1:74 13:42 19:2 20:6 22:16 23:1 29:2 31:6 32:105 37:3 40:4 5:1; by-stype st2 52 / st3 155 / st5 55; 152 far-call sites.
; zone md5 01f7b0a9c23bf3797593fcca3c99fa92 fixups 41 span 1372 B
; DEBT CLASSES: st3 -> (1,*) CRT x74, (13,*) x42, (20,*) x6, (22,*) x16, (23,*) x1, (29,*) x2, (31,*) x3, (37,*) x3, (40,*) x4, (5,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op32_* set); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x55 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG32C group in both EXE RSPs target-offset order (this chain slots between the S43PB3A pad (SEG31C) and the S43PB3B pad (SEG33C..SEG35C; ticket 001-exe-w7, the S43PB3 split); DEF ordinal 32 by first appearance); WORD SEGDEF at the 0x0c16 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op13_0905$qnv:FAR
        EXTRN   @Op13_0929$qnv:FAR
        EXTRN   @Op13_0b02$qnv:FAR
        EXTRN   @Op13_0bc7$qnv:FAR
        EXTRN   @Op13_0caa$qnv:FAR
        EXTRN   @Op13_0cc3$qnv:FAR
        EXTRN   @Op13_0d89$qnv:FAR
        EXTRN   @Op13_0e88$qnv:FAR
        EXTRN   @Op13_0f29$qnv:FAR
        EXTRN   @Op13_0f8f$qnv:FAR
        EXTRN   @Op13_1bed$qnv:FAR
        EXTRN   @Op13_1dbd$qnv:FAR
        EXTRN   @Op13_2269$qnv:FAR
        EXTRN   @Op13_22c3$qnv:FAR
        EXTRN   @Op13_26f9$qnv:FAR
        EXTRN   @Op13_2781$qnv:FAR
        EXTRN   @Op13_2834$qnv:FAR
        EXTRN   @Op13_2a45$qnv:FAR
        EXTRN   @Op13_2adf$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR

        PUBLIC  @Op32_113e$qnv
        PUBLIC  @Op32_0c16$qnv
        PUBLIC  @Op32_0c4a$qnv
        PUBLIC  @Op32_0c7f$qnv
        PUBLIC  @Op32_0cc7$qnv
        PUBLIC  @Op32_0d01$qnv
        PUBLIC  @Op32_0dbb$qnv
        PUBLIC  @Op32_0df7$qnv
        PUBLIC  @Op32_0e32$qnv
        PUBLIC  @Op32_0e6e$qnv
        PUBLIC  @Op32_0ea6$qnv
        PUBLIC  @Op32_0eee$qnv
        PUBLIC  @Op32_0f26$qnv
        PUBLIC  @Op32_0f61$qnv
        PUBLIC  @Op32_0f98$qnv
        PUBLIC  @Op32_0fc3$qnv
        PUBLIC  @Op32_0ff3$qnv
        PUBLIC  @Op32_1031$qnv
        PUBLIC  @Op32_1063$qnv
        PUBLIC  @Op32_109f$qnv
        PUBLIC  @Op32_10d6$qnv
        PUBLIC  @Op32_110a$qnv
SEG32C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG32C

@Op32_0c16$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x0c16)
FN0c16:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0c16
        DB 033h, 0c0h                                  ; 0x0c20
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000d 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 014h, 0ffh, 076h ; 0x0c27
        DB 008h, 0ffh, 076h, 006h                      ; 0x0c30
        CALL    FAR PTR @Op13_0905$qnv            ; 0x001f 9a +st3 -> (13,0x0905) X2942
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0c39
        DB 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x0c40
@Op32_0c4a$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x0c4a)
FN0c4a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0c4a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0c50
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0041 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h                ; 0x0c5b
        DB 074h, 015h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 026h, 08bh, 057h, 023h, 026h, 08bh, 047h ; 0x0c60
        DB 021h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x0c70
@Op32_0c7f$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x0c7f)
FN0c7f:
        DB 08ch                                        ; 0x0c7f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0c80
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0076 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 02ch, 066h, 0ffh, 076h, 01eh, 0ffh, 076h, 01ch, 0ffh, 076h ; 0x0c90
        DB 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh ; 0x0ca0
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0cb0
        CALL    FAR PTR @Op13_0929$qnv            ; 0x00a6 9a +st3 -> (13,0x0929) X2942
        DB 083h, 0c4h, 01ch, 01fh, 05dh, 04dh, 0cbh    ; 0x0cc0
@Op32_0cc7$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x0cc7)
FN0cc7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0cc7
        DB 0d8h, 033h, 0c0h                            ; 0x0cd0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00be 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 01ch, 066h ; 0x0cd8
        DB 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0ce0
        CALL    FAR PTR @Op13_0b02$qnv            ; 0x00d8 9a +st3 -> (13,0x0b02) X2942
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh ; 0x0cf2
        DB 0cbh                                        ; 0x0d00
@Op32_0d01$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x0d01)
FN0d01:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h ; 0x0d01
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00f9 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 066h, 083h, 07eh, 00ah, 000h, 074h, 029h, 066h, 0ffh, 076h, 00eh ; 0x0d13
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0d20
        CALL    FAR PTR @Op13_0bc7$qnv            ; 0x0117 9a +st3 -> (13,0x0bc7) X2942
        DB 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0d31
        DB 05dh, 04dh, 0cbh, 0ebh, 06dh, 0c7h, 046h, 0dch, 000h, 000h, 0c7h, 046h, 0deh, 000h, 000h, 0c7h ; 0x0d40
        DB 046h, 0e0h, 000h, 000h, 0c7h, 046h, 0e2h, 0ffh, 0ffh, 0c7h, 046h, 0e4h, 0ffh, 0ffh, 0c7h, 046h ; 0x0d50
        DB 0e6h, 0ffh, 0ffh, 0c7h, 046h, 0e8h, 000h, 000h, 0c7h, 046h, 0eah, 009h, 000h, 0c7h, 046h, 0ech ; 0x0d60; e8 -> 0x0d68 intra-cell
        DB 000h, 000h, 0c7h, 046h, 0eeh, 000h, 000h, 0c7h, 046h, 0f0h, 000h, 000h, 0c7h, 046h, 0f2h, 000h ; 0x0d70
        DB 000h, 0c7h, 046h, 0f8h, 0ffh, 0ffh, 0c7h, 046h, 0fch, 001h, 000h, 0c7h, 046h, 0f6h, 0ffh, 0ffh ; 0x0d80
        DB 0c7h, 046h, 0fah, 001h, 000h, 0c7h, 046h, 0f4h, 000h, 000h, 08dh, 076h, 0dch, 08ch, 0d0h, 0c4h ; 0x0d90
        DB 07eh, 006h, 01eh, 08eh, 0d8h, 0fch, 0b9h, 011h, 000h, 0f3h, 0a5h, 01fh, 08bh, 056h, 008h, 08bh ; 0x0da0
        DB 046h, 006h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0db0
@Op32_0dbb$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x0dbb)
FN0dbb:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0dbb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0dc0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01b2 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h                      ; 0x0dcc
        DB 000h, 074h, 01ch, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0dd0
        DB 006h                                        ; 0x0de0
        CALL    FAR PTR @Op13_0caa$qnv            ; 0x01cc 9a +st3 -> (13,0x0caa) X2942
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0ebh, 004h, 033h ; 0x0de6
        DB 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh    ; 0x0df0
@Op32_0df7$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x0df7)
FN0df7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0df7
        DB 0d8h, 033h, 0c0h                            ; 0x0e00
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01ee 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 01fh, 08ah ; 0x0e08
        DB 046h, 014h, 050h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah ; 0x0e10
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0e20
        CALL    FAR PTR @Op13_0cc3$qnv            ; 0x0211 9a +st3 -> (13,0x0cc3) X2942
        DB 083h, 0c4h, 010h, 01fh, 05dh                ; 0x0e2b
        DB 04dh, 0cbh                                  ; 0x0e30
@Op32_0e32$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x0e32)
FN0e32:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0e32
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0229 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 01ch, 066h, 0ffh, 076h, 00eh, 066h, 0ffh ; 0x0e43
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0e50
        CALL    FAR PTR @Op13_0e88$qnv            ; 0x0243 9a +st3 -> (13,0x0e88) X2942
        DB 083h, 0c4h, 00ch                            ; 0x0e5d
        DB 01fh, 05dh, 04dh, 0cbh, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x0e60
@Op32_0e6e$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x0e6e)
FN0e6e:
        DB 08ch, 0d0h                                  ; 0x0e6e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0e70
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0265 9a +st3 -> (1,0x41cb) X2942
        DB 066h                                        ; 0x0e7f
        DB 083h, 07eh, 006h, 000h, 074h, 01ch, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x0e80
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0e90
        CALL    FAR PTR @Op13_0f29$qnv            ; 0x0285 9a +st3 -> (13,0x0f29) X2942
        DB 083h                                        ; 0x0e9f
        DB 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh          ; 0x0ea0
@Op32_0ea6$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x0ea6)
FN0ea6:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0ea6
        DB 033h, 0c0h                                  ; 0x0eb0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x029d 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 02ch, 066h, 0ffh ; 0x0eb7
        DB 076h, 01eh, 0ffh, 076h, 01ch, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 066h, 0ffh ; 0x0ec0
        DB 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0ed0
        DB 076h, 006h                                  ; 0x0ee0
        CALL    FAR PTR @Op13_0f8f$qnv            ; 0x02cd 9a +st3 -> (13,0x0f8f) X2942
        DB 083h, 0c4h, 01ch, 01fh, 05dh, 04dh, 0cbh    ; 0x0ee7
@Op32_0eee$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x0eee)
FN0eee:
        DB 08ch, 0d0h                                  ; 0x0eee
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0ef0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02e5 9a +st3 -> (1,0x41cb) X2942
        DB 066h                                        ; 0x0eff
        DB 083h, 07eh, 006h, 000h, 074h, 01ch, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x0f00
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0f10
        CALL    FAR PTR @Op13_1bed$qnv            ; 0x0305 9a +st3 -> (13,0x1bed) X2942
        DB 083h                                        ; 0x0f1f
        DB 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh          ; 0x0f20
@Op32_0f26$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x0f26)
FN0f26:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0f26
        DB 033h, 0c0h                                  ; 0x0f30
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x031d 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 01fh, 066h, 0ffh ; 0x0f37
        DB 076h, 014h, 066h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x0f40
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x0f50
        CALL    FAR PTR @Op13_1dbd$qnv            ; 0x0340 9a +st3 -> (13,0x1dbd) X2942
        DB 083h, 0c4h, 012h, 01fh, 05dh, 04dh          ; 0x0f5a
        DB 0cbh                                        ; 0x0f60
@Op32_0f61$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x0f61)
FN0f61:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f61
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0358 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 01bh, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh ; 0x0f72
        DB 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0f80
        CALL    FAR PTR @Op13_0d89$qnv            ; 0x0377 9a +st3 -> (13,0x0d89) X2942
        DB 083h, 0c4h, 00eh, 01fh, 05dh, 04dh, 0cbh    ; 0x0f91
@Op32_0f98$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x0f98)
FN0f98:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0f98
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0fa0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x038f 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 00dh    ; 0x0fa9
        DB 0c4h, 05eh, 006h, 026h, 08ah, 047h, 00ah, 01fh, 05dh, 04dh, 0cbh, 0ebh, 002h, 0b0h, 000h, 01fh ; 0x0fb0
        DB 05dh, 04dh, 0cbh                            ; 0x0fc0
@Op32_0fc3$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x0fc3)
FN0fc3:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0fc3
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03bb 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 010h, 08ah, 046h, 00ah, 088h ; 0x0fd5
        DB 046h, 0fdh, 0c4h, 05eh, 006h, 08ah, 046h, 0fdh, 026h, 088h, 047h, 00ah, 08dh, 066h, 0feh, 01fh ; 0x0fe0
        DB 05dh, 04dh, 0cbh                            ; 0x0ff0
@Op32_0ff3$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x0ff3)
FN0ff3:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0ff3
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03ea 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 020h, 0ffh, 076h, 010h, 0ffh, 076h ; 0x1004
        DB 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1010
        CALL    FAR PTR @Op13_2269$qnv            ; 0x0408 9a +st3 -> (13,0x2269) X2942
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0ebh, 002h, 0b0h, 000h, 01fh, 05dh, 04dh ; 0x1022
        DB 0cbh                                        ; 0x1030
@Op32_1031$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x1031)
FN1031:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1031
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0428 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 016h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h ; 0x1042
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x1050
        CALL    FAR PTR @Op13_22c3$qnv            ; 0x0442 9a +st3 -> (13,0x22c3) X2942
        DB 083h, 0c4h, 00ch, 01fh                      ; 0x105c
        DB 05dh, 04dh, 0cbh                            ; 0x1060
@Op32_1063$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x1063)
FN1063:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1063
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x045a 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 01ch, 066h, 0ffh, 076h, 00eh, 066h ; 0x1074
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1080
        CALL    FAR PTR @Op13_26f9$qnv            ; 0x0474 9a +st3 -> (13,0x26f9) X2942
        DB 083h, 0c4h                                  ; 0x108e
        DB 00ch, 01fh, 05dh, 04dh, 0cbh, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x1090
@Op32_109f$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x109f)
FN109f:
        DB 08ch                                        ; 0x109f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x10a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0496 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 017h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x10b0
        CALL    FAR PTR @Op13_2781$qnv            ; 0x04ab 9a +st3 -> (13,0x2781) X2942
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 004h, 033h, 0d2h ; 0x10c5
        DB 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh          ; 0x10d0
@Op32_10d6$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x10d6)
FN10d6:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x10d6
        DB 033h, 0c0h                                  ; 0x10e0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x04cd 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 014h, 0ffh, 076h ; 0x10e7
        DB 008h, 0ffh, 076h, 006h                      ; 0x10f0
        CALL    FAR PTR @Op13_2834$qnv            ; 0x04df 9a +st3 -> (13,0x2834) X2942
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x10f9
        DB 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x1100
@Op32_110a$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x110a)
FN110a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x110a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1110
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0501 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h                ; 0x111b
        DB 074h, 014h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1120
        CALL    FAR PTR @Op13_2a45$qnv            ; 0x0513 9a +st3 -> (13,0x2a45) X2942
        DB 083h, 0c4h, 004h                            ; 0x112d
        DB 01fh, 05dh, 04dh, 0cbh, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x1130
@Op32_113e$qnv:                         ; = the X2942 provider mint (seg 32 offset 0x113e)
FN113e:
        DB 08ch, 0d0h                                  ; 0x113e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1140
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0535 9a +st3 -> (1,0x41cb) X2942
        DB 066h                                        ; 0x114f
        DB 083h, 07eh, 006h, 000h, 074h, 014h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1150
        CALL    FAR PTR @Op13_2adf$qnv            ; 0x0547 9a +st3 -> (13,0x2adf) X2942
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh ; 0x1161
        DB 04dh, 0cbh                                  ; 0x1170

SEG32C  ENDS
        END
