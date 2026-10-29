; U00006BE.ASM - UNLOCK.EXE ord-32 cell [0x0000,0x06be) (1726 B of 6315; seg 32 gid 0x10f8, census (roster)).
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
; zone md5 c936e55d6eaa4e73dfdcd2e75e74f39a fixups 22 span 1726 B
; DEBT CLASSES: st3 -> (1,*) CRT x74, (13,*) x42, (20,*) x6, (22,*) x16, (23,*) x1, (29,*) x2, (31,*) x3, (37,*) x3, (40,*) x4, (5,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op32_* set); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x55 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG32C group in both EXE RSPs target-offset order (this chain slots between the S43PB3A pad (SEG31C) and the S43PB3B pad (SEG33C..SEG35C; ticket 001-exe-w7, the S43PB3 split); DEF ordinal 32 by first appearance); WORD SEGDEF at the 0x0000 start; mints 3 (the EXT43 @Op32_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op22_03b1$qnv:FAR
        EXTRN   @Op22_04ae$qnv:FAR
        EXTRN   @Op37_0284$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR

        PUBLIC  @Op32_035c$qnv
        PUBLIC  @Op32_05e4$qnv
        PUBLIC  @Op32_0695$qnv
        PUBLIC  @Op32_0021$qnv
        PUBLIC  @Op32_0088$qnv
        PUBLIC  @Op32_00f1$qnv
        PUBLIC  @Op32_01ec$qnv
        PUBLIC  @Op32_02b6$qnv
        PUBLIC  @Op32_0324$qnv

SEG32C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG32C

FN0000:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000d 9a +st3 -> (1,0x41cb) X2942
        DB 08bh, 046h, 006h, 040h, 0c1h, 0e0h, 002h, 005h, 004h, 000h, 033h, 0d2h, 01fh, 05dh, 04dh ; 0x0011
        DB 0cbh                                        ; 0x0020
FN0021:
@Op32_0021$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0021
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x002f 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h, 056h, 00eh, 0e8h, 0c4h, 0ffh, 083h, 0c4h, 002h, 089h ; 0x0033; e8 -> 0x0000 intra-cell
        DB 056h, 0fch, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah ; 0x0040
        CALL    FAR PTR @Op22_04ae$qnv            ; 0x004a 9a +st3 -> (22,0x04ae) X2942
        DB 083h, 0c4h                                  ; 0x004e
        DB 004h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 089h, 077h ; 0x0050
        DB 002h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 08bh, 0c6h, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 0c7h ; 0x0060
        DB 047h, 006h, 0ffh, 0ffh, 026h, 0c7h, 047h, 004h, 0ffh, 0ffh, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h ; 0x0070
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0080
FN0088:
@Op32_0088$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0088
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x0090
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0096 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 08bh, 046h, 00ah, 066h, 089h          ; 0x009a
        DB 046h, 00ah, 033h, 0c9h, 0ebh, 036h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 08bh, 0c1h, 0c1h, 0e0h ; 0x00a0
        DB 002h, 003h, 0d8h, 026h, 08bh, 047h, 006h, 026h, 08bh, 057h, 004h, 089h, 046h, 0fch, 089h, 056h ; 0x00b0
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 013h, 066h, 08bh, 046h, 0fah, 066h, 03bh, 046h, 00ah ; 0x00c0
        DB 075h, 009h, 08bh, 0c1h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 041h, 0c4h, 05eh, 006h, 026h ; 0x00d0
        DB 0c4h, 01fh, 026h, 039h, 00fh, 07fh, 0bfh, 0b8h, 0ffh, 0ffh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x00e0
        DB 0cbh                                        ; 0x00f0
FN00f1:
@Op32_00f1$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x00f1
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00fe 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0102
        DB 00eh, 0e8h, 074h, 0ffh, 083h, 0c4h, 008h, 08bh, 0f0h, 083h, 0feh, 0ffh, 00fh, 085h, 0c4h, 000h ; 0x0110; e8 -> 0x0088 intra-cell
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h ; 0x0120
        DB 03bh, 047h, 002h, 075h, 06ch, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 002h, 005h ; 0x0130
        DB 00ah, 000h, 08bh, 0f8h, 057h, 00eh, 0e8h, 0b7h, 0feh, 083h, 0c4h, 002h, 052h, 050h, 0ffh, 076h ; 0x0140; e8 -> 0x0000 intra-cell
        DB 008h, 0ffh, 076h, 006h                      ; 0x0150
        CALL    FAR PTR @Op22_03b1$qnv                 ; 0x0154 9a +st3 -> (22,0x03b1) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x0159
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x015c 9a +st3 -> (37,0x0284) EMITTED
        DB 00bh, 0c0h, 075h, 03ch, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 089h, 07fh, 002h, 0c4h ; 0x0161
        DB 05eh, 006h, 026h, 0c4h, 01fh, 08bh, 0c7h, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 0c7h, 047h, 0deh ; 0x0170
        DB 000h, 000h, 026h, 0c7h, 047h, 0dch, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 08bh, 0c7h ; 0x0180
        DB 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 0c7h, 047h, 006h, 0ffh, 0ffh, 026h, 0c7h, 047h, 004h, 0ffh ; 0x0190
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh ; 0x01a0
        DB 026h, 03bh, 047h, 002h, 075h, 005h, 0beh, 0ffh, 0ffh, 0ebh, 029h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x01b0
        DB 01fh, 026h, 08bh, 007h, 026h, 0ffh, 007h, 08bh, 0f0h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 08bh ; 0x01c0
        DB 0c6h, 0c1h, 0e0h, 002h, 003h, 0d8h, 08bh, 046h, 00ch, 08bh, 056h, 00ah, 026h, 089h, 047h, 006h ; 0x01d0
        DB 026h, 089h, 057h, 004h, 08bh, 0c6h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x01e0
FN01ec:
@Op32_01ec$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x01ec
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x01f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01fa 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h                                  ; 0x01fe
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 078h, 0feh ; 0x0200; e8 -> 0x0088 intra-cell
        DB 083h, 0c4h, 008h, 089h, 046h, 0fch, 083h, 07eh, 0fch, 0ffh, 00fh, 084h, 08fh, 000h, 0c4h, 05eh ; 0x0210
        DB 006h, 026h, 0c4h, 01fh, 08bh, 046h, 0fch, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 0c7h, 047h, 006h ; 0x0220
        DB 000h, 000h, 026h, 0c7h, 047h, 004h, 000h, 000h, 08bh, 07eh, 0fch, 0ebh, 05bh, 0c4h, 05eh, 006h ; 0x0230
        DB 026h, 0c4h, 01fh, 08bh, 0c7h, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 08bh, 047h, 008h, 026h, 00bh ; 0x0240
        DB 047h, 00ah, 074h, 043h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 08bh, 0c7h, 0c1h, 0e0h, 002h, 003h ; 0x0250
        DB 0d8h, 026h, 08bh, 047h, 00ah, 026h, 08bh, 057h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 08bh ; 0x0260
        DB 0f7h, 0c1h, 0e6h, 002h, 003h, 0deh, 026h, 089h, 047h, 006h, 026h, 089h, 057h, 004h, 0c4h, 05eh ; 0x0270
        DB 006h, 026h, 0c4h, 01fh, 08bh, 0c7h, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 0c7h, 047h, 00ah, 000h ; 0x0280
        DB 000h, 026h, 0c7h, 047h, 008h, 000h, 000h, 047h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 039h ; 0x0290
        DB 07fh, 002h, 07fh, 099h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 00fh, 05fh, 05eh, 08dh ; 0x02a0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x02b0
FN02b6:
@Op32_02b6$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x02b6
        DB 0b8h, 004h, 000h                            ; 0x02c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02c4 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 007h, 08dh ; 0x02c8
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c9h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 026h ; 0x02d0
        DB 08bh, 017h, 083h, 0c2h, 004h, 089h, 046h, 0fch, 089h, 056h, 0fah, 0ebh, 01ah, 0c4h, 05eh, 0fah ; 0x02e0
        DB 066h, 026h, 083h, 03fh, 000h, 074h, 00bh, 0c4h, 05eh, 0fah, 066h, 026h, 0c7h, 007h, 000h, 000h ; 0x02f0
        DB 000h, 000h, 041h, 083h, 046h, 0fah, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 039h, 00fh ; 0x0300
        DB 07fh, 0dbh, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0c7h, 007h, 000h, 000h, 08dh, 066h, 0feh ; 0x0310
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0320
FN0324:
@Op32_0324$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0324
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0331 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 01bh, 0ffh, 076h, 008h, 0ffh ; 0x0335
        DB 076h, 006h, 00eh, 0e8h, 070h, 0ffh, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0340; e8 -> 0x02b6 intra-cell
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x034f 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 000h ; 0x0354
FN035c:
@Op32_035c$qnv:                          ; = FN035C (the SEG32C wiring public)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x035c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0360
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0369 9a +st3 -> (1,0x41cb) X2942
        DB 01fh, 05dh, 04dh                            ; 0x036d
        DB 0cbh                                        ; 0x0370
FN0371:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x0371
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x037f 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h, 08bh, 007h, 0c1h, 0e8h, 008h, 0c4h, 05eh, 00ah, 026h ; 0x0383; e8 -> 0x-386b cross-cell
        DB 08ah, 017h, 0b6h, 000h, 02bh, 0c2h, 089h, 046h, 0fch, 08bh, 046h, 0fch, 099h, 033h, 0c2h, 02bh ; 0x0390
        DB 0c2h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 002h, 0c1h, 0eah, 008h, 0c4h, 05eh, 00ah, 026h, 08ah ; 0x03a0
        DB 05fh, 001h, 0b7h, 000h, 02bh, 0d3h, 089h, 056h, 0fah, 050h, 08bh, 046h, 0fah, 099h, 033h, 0c2h ; 0x03b0
        DB 02bh, 0c2h, 08bh, 0d0h, 058h, 003h, 0c2h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 004h, 0c1h, 0eah ; 0x03c0
        DB 008h, 0c4h, 05eh, 00ah, 026h, 08ah, 05fh, 002h, 0b7h, 000h, 02bh, 0d3h, 089h, 056h, 0f8h, 050h ; 0x03d0
        DB 08bh, 046h, 0f8h, 099h, 033h, 0c2h, 02bh, 0c2h, 08bh, 0d0h, 058h, 003h, 0c2h, 08dh, 066h, 0feh ; 0x03e0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x03f0
FN03f4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah ; 0x03f4
        DB 000h                                        ; 0x0400
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0402 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 08bh ; 0x0406
        DB 047h, 006h, 040h, 08bh, 0f8h, 066h, 0c7h, 046h, 0f8h, 000h, 07dh, 000h, 000h, 0c7h, 046h, 0fch ; 0x0410
        DB 0ffh, 0ffh, 081h, 0ffh, 000h, 001h, 07ch, 003h, 0bfh, 0ffh, 000h, 0beh, 001h, 000h, 0ebh, 04ch ; 0x0420
        DB 0c4h, 05eh, 00eh, 003h, 0deh, 026h, 08ah, 007h, 0b4h, 000h, 03bh, 0c6h, 075h, 03dh, 0ffh, 076h ; 0x0430
        DB 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 08bh, 0d6h, 0c1h, 0e2h, 003h, 003h ; 0x0440
        DB 0c2h, 005h, 00ah, 000h, 026h, 0ffh, 077h, 002h, 050h, 00eh, 0e8h, 014h, 0ffh, 083h, 0c4h, 008h ; 0x0450; e8 -> 0x0371 intra-cell
        DB 066h, 098h, 066h, 089h, 046h, 0f4h, 066h, 08bh, 046h, 0f4h, 066h, 03bh, 046h, 0f8h, 07dh, 00bh ; 0x0460
        DB 066h, 08bh, 046h, 0f4h, 066h, 089h, 046h, 0f8h, 089h, 076h, 0fch, 046h, 03bh, 0f7h, 07ch, 0b0h ; 0x0470
        DB 08bh, 046h, 0fch, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0480
FN048c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x048c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x0490
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x049a 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h                                  ; 0x049e
        DB 08bh, 076h, 00eh, 08dh, 046h, 0fah, 016h, 050h, 083h, 0feh, 00ah, 07dh, 00dh, 08bh, 0c6h, 003h ; 0x04a0
        DB 0c0h, 003h, 0c6h, 08ch, 0dah, 005h, 0e2h, 02ah, 0ebh, 00bh, 08bh, 0c6h, 003h, 0c0h, 003h, 0c6h ; 0x04b0
        DB 08ch, 0dah, 005h, 01eh, 028h, 052h, 050h, 0b9h, 003h, 000h ; 0x04c0
        CALL    FAR PTR @Op1_480f$qnv             ; 0x04cb 9a +st3 -> (1,0x480f) X2942
        DB 0ffh                                        ; 0x04cf
        DB 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x04d0
        DB 00eh, 0e8h, 010h, 0ffh, 083h, 0c4h, 00ch, 08bh, 0f8h, 083h, 0ffh, 0ffh, 074h, 02ah, 03bh, 0feh ; 0x04e0; e8 -> 0x03f4 intra-cell
        DB 074h, 026h, 0c4h, 05eh, 00ah, 003h, 0deh, 026h, 08ah, 007h, 088h, 046h, 0f9h, 0c4h, 05eh, 00ah ; 0x04f0
        DB 003h, 0dfh, 026h, 08ah, 007h, 0c4h, 05eh, 00ah, 003h, 0deh, 026h, 088h, 007h, 0c4h, 05eh, 00ah ; 0x0500
        DB 003h, 0dfh, 08ah, 046h, 0f9h, 026h, 088h, 007h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0510
        DB 0cbh                                        ; 0x0520
FN0521:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0521
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x052e 9a +st3 -> (1,0x41cb) X2942
        DB 033h, 0d2h, 0ebh, 013h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 08ah, 007h, 0b4h, 000h ; 0x0532
        DB 0c4h, 05eh, 00ah, 003h, 0d8h, 026h, 088h, 017h, 042h, 081h, 0fah, 000h, 001h, 07ch, 0e7h, 01fh ; 0x0540
        DB 05dh, 04dh, 0cbh                            ; 0x0550
FN0553:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h, 006h ; 0x0553
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0561 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 033h, 0f6h, 0ebh, 02bh, 08bh, 0c6h, 06bh, 0c0h, 006h, 08dh ; 0x0565
        DB 096h, 0feh, 0f9h, 003h, 0c2h, 016h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 08bh, 0d6h, 0c1h ; 0x0570
        DB 0e2h, 003h, 003h, 0c2h, 005h, 00ah, 000h, 026h, 0ffh, 077h, 002h, 050h, 0b9h, 006h, 000h ; 0x0580
        CALL    FAR PTR @Op1_480f$qnv             ; 0x0590 9a +st3 -> (1,0x480f) X2942
        DB 046h, 081h, 0feh, 000h, 001h, 07ch, 0cfh, 033h, 0f6h, 0ebh, 037h, 0c4h ; 0x0594
        DB 05eh, 006h, 026h, 08bh, 007h, 053h, 006h, 0c4h, 05eh, 00ah, 003h, 0deh, 026h, 08ah, 017h, 0b6h ; 0x05a0
        DB 000h, 0c1h, 0e2h, 003h, 003h, 0c2h, 005h, 00ah, 000h, 007h, 05bh, 026h, 0ffh, 077h, 002h, 050h ; 0x05b0
        DB 08bh, 0c6h, 06bh, 0c0h, 006h, 08dh, 096h, 0feh, 0f9h, 003h, 0c2h, 016h, 050h, 0b9h, 006h, 000h ; 0x05c0
        CALL    FAR PTR @Op1_480f$qnv             ; 0x05d1 9a +st3 -> (1,0x480f) X2942
        DB 046h, 081h, 0feh, 000h, 001h, 07ch, 0c3h, 05eh, 08dh, 066h, 0feh ; 0x05d5
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x05e0
FN05e4:
@Op32_05e4$qnv:                          ; = FN05E4 (the SEG32C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h ; 0x05e4
        DB 001h                                        ; 0x05f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x05f2 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 0beh, 00ah, 000h, 0c7h, 046h, 0fch, 000h, 000h, 0ebh ; 0x05f6
        DB 010h, 08dh, 09eh, 0fch, 0feh, 003h, 05eh, 0fch, 08ah, 046h, 0fch, 036h, 088h, 007h, 0ffh, 046h ; 0x0600
        DB 0fch, 081h, 07eh, 0fch, 000h, 001h, 07ch, 0e9h, 0c7h, 046h, 0fch, 001h, 000h, 0ebh, 019h, 0ffh ; 0x0610
        DB 076h, 0fch, 016h, 08dh, 086h, 0fch, 0feh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x0620; e8 -> 0x048c intra-cell
        DB 05ah, 0feh, 083h, 0c4h, 00ah, 0ffh, 046h, 0fch, 039h, 076h, 0fch, 07ch, 0e2h, 0b8h, 000h, 001h ; 0x0630
        DB 02bh, 0c6h, 089h, 046h, 0fch, 0ebh, 019h, 0ffh, 076h, 0fch, 016h, 08dh, 086h, 0fch, 0feh, 050h ; 0x0640
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 032h, 0feh, 083h, 0c4h, 00ah, 0ffh, 046h, 0fch ; 0x0650; e8 -> 0x048c intra-cell
        DB 081h, 07eh, 0fch, 0ffh, 000h, 07ch, 0e0h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 086h ; 0x0660
        DB 0fch, 0feh, 050h, 00eh, 0e8h, 0aah, 0feh, 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0670; e8 -> 0x0521 intra-cell
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c9h, 0feh, 083h, 0c4h, 008h, 05eh, 08dh, 066h ; 0x0680; e8 -> 0x0553 intra-cell
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x0690
FN0695:
@Op32_0695$qnv:                          ; = FN0695 (the SEG32C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0695
        DB 0c0h                                        ; 0x06a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x06a2 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x06a6
        DB 076h, 006h, 00eh, 0e8h, 09dh, 0feh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 000h ; 0x06b0; e8 -> 0x0553 intra-cell

SEG32C  ENDS
        END
