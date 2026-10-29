; U0000684.ASM - UNLOCK.EXE ord-13 cell [0x0000,0x0684) (1668 B of 27621; seg 13 gid 0x1060, actor_manager (records)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 27,621; fixup TABLES DIFFER (541/541 records, identical soffset sets; 20 far-call targets shifted per binary: H -> 0x18e5, 0x447d, 0x18e5, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x18e5, 0x1938, 0x18e5, 0x18e5, 0x1938, 0x24b9, 0x4557, U -> 0x189d, 0x438d, 0x189d, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x189d, 0x18f0, 0x189d, 0x189d, 0x18f0, 0x2475, 0x4467); data differs at 18 B in 9 clusters of the per-binary DGROUP-immediate class (
;         [0x07cc,0x07ce) [0x40fe,0x4100) [0x4129,0x412b) [0x4192,0x4194)
;         [0x457c,0x457e) [0x4d2e,0x4d30) [0x4d88,0x4d8a) [0x4df2,0x4df4)
;         [0x4e43,0x4e45)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 93 fns (1E-class) 19,282 B + 34 runs 8,339 B = 27,621 checksum-true (both binaries, identical span tables); 541 fixups by-tgt 1:131 10:2 11:1 13:76 14:205 15:17 19:7 20:2 22:1 3:1 31:13 35:7 37:11 40:24 7:39 8:4; by-stype st2 16 / st3 495 / st5 30; 453 far-call sites.
; zone md5 40da3c28cf279383115438b7b23378da fixups 45 span 1668 B
; DEBT CLASSES: st3 -> (1,*) CRT x125, (10,*) x2, (11,*) x1, (14,*) x203, (15,*) x16, (19,*) x7, (20,*) x2, (22,*) x1, (3,*) x1, (31,*) x13, (35,*) x7, (37,*) x11, (40,*) x24, (7,*) x36, (8,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; standing @Op13_* scaffolds (x4, mid-fn) STAY - landed-provider debt (the W-6 @Op36_*/@Op37_* class)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x30 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG13C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA4A pad (now SEG12C only) and before the SEG14C cells; DEF ordinal 13 by first appearance); WORD SEGDEF at the 0x0000 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op14_0000$qnv:FAR
        EXTRN   @Op14_10a6$qnv:FAR
        EXTRN   @Op14_14ba$qnv:FAR
        EXTRN   @Op14_580c$qnv:FAR
        EXTRN   @Op14_5af6$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op31_438d$qnv:FAR
        EXTRN   @Op35_189d$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op7_03cb$qnv:FAR
        EXTRN   @Op7_081d$qnv:FAR
        EXTRN   @Op7_094a$qnv:FAR
        EXTRN   @Op7_1b58$qnv:FAR
        EXTRN   @Op7_1df3$qnv:FAR
        EXTRN   @Op13_690f$qnv:FAR
        EXTRN   @Op13_6aa1$qnv:FAR
        EXTRN   @Op7_1f64$qnv:FAR

        PUBLIC  @Op13_0000$qnv
        PUBLIC  @Op13_000e$qnv
        PUBLIC  @Op13_001c$qnv
        PUBLIC  @Op13_0042$qnv
        PUBLIC  @Op13_0313$qnv
        PUBLIC  @Op13_04f3$qnv
        PUBLIC  @Op13_0501$qnv
        PUBLIC  @Op13_050f$qnv
        PUBLIC  @Op13_0535$qnv
        PUBLIC  @Op13_0665$qnv
SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG13C

@Op13_0000$qnv LABEL BYTE                        ; = 0x0000 (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x0000 +st3 -> (13,0x690f) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0004
@Op13_000e$qnv LABEL BYTE                        ; = 0x000e (XL0715 mint)
        DD      FAR PTR @Op7_1f64$qnv                  ; 0x000e +st3 -> (7,0x1f64) EMITTED
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0012
@Op13_001c$qnv LABEL BYTE                        ; = 0x001c (XL0715 mint)
        DB 000h, 000h, 000h, 000h ; 0x001c
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h ; 0x0020
        DB 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h, 000h, 000h ; 0x0030; st5@0x0030 (13,0x0000) RAW/DEBT
        DB 0ffh, 0ffh                                  ; 0x0040; st5@0x0040 (13,0x000e) RAW/DEBT
FN0042:
@Op13_0042$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 032h, 000h ; 0x0042
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x004f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0b8h ; 0x0054
        DB      0ffh, 0ffh              ; 0x0059 +st2 -> (13,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op13_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x005b
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x005e 9a +st3 -> (40,0x0000) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 017h, 068h, 093h, 000h ; 0x0063
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x006d 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 077h ; 0x0072
        DB 002h, 0c4h, 05eh, 006h ; 0x0080
        MOV     WORD PTR ES:[BX+2], SEG @Op13_6aa1$qnv   ; 0x0088 +st2a1 -> (13,0x6aa1) EMITTED
        DB 026h, 0c7h, 007h, 0a9h, 06ah, 0c4h ; 0x008a
        DB 05eh, 006h, 026h, 089h, 077h, 004h, 06ah, 047h ; 0x0090
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x0098 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x009d
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 021h, 0c7h, 046h, 0e4h, 00eh, 000h, 0ffh ; 0x00a0
        DB 076h, 0fch, 0ffh, 076h, 0fah                ; 0x00b0
        CALL    FAR PTR @Op14_0000$qnv                 ; 0x00b5 9a +st3 -> (14,0x0000) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h          ; 0x00ba
        DB 02eh, 010h, 000h, 002h, 0c7h, 046h, 0e4h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h ; 0x00c0
        DB 0fah, 0c4h, 05eh, 006h, 026h, 089h, 057h, 008h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 006h, 026h ; 0x00d0
        DB 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h    ; 0x00e0
        CALL    FAR PTR @Op14_10a6$qnv                 ; 0x00e7 9a +st3 -> (14,0x10a6) EMITTED
        DB 083h, 0c4h, 004h, 089h                      ; 0x00ec
        DB 056h, 0d6h, 089h, 046h, 0d4h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h ; 0x00f0
        CALL    FAR PTR @Op14_10a6$qnv                 ; 0x00fb 9a +st3 -> (14,0x10a6) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h ; 0x0100
        CALL    FAR PTR @Op14_10a6$qnv                 ; 0x010f 9a +st3 -> (14,0x10a6) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 06ah, 059h ; 0x0114
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x011f 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h ; 0x0124
        DB 027h, 0c7h, 046h, 0e4h, 01eh, 000h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 0f8h, 0ffh ; 0x0130
        DB 076h, 0f6h                                  ; 0x0140
        CALL    FAR PTR @Op7_03cb$qnv                  ; 0x0142 9a +st3 -> (7,0x03cb) EMITTED
        DB 083h, 0c4h, 008h, 066h, 036h, 083h, 02eh, 010h, 000h ; 0x0147
        DB 002h, 0c7h, 046h, 0e4h, 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 089h, 056h ; 0x0150
        DB 0d2h, 089h, 046h, 0d0h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0d0h, 066h, 026h, 089h, 047h, 04bh ; 0x0160
        DB 066h, 08bh, 046h, 0d0h, 066h, 089h, 046h, 0cch, 0c4h, 05eh, 0d4h, 066h, 08bh, 046h, 0cch, 066h ; 0x0170
        DB 026h, 089h, 047h, 02dh, 066h, 06ah, 000h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 0ffh, 076h, 0d2h ; 0x0180
        DB 0ffh, 076h, 0d0h                            ; 0x0190
        CALL    FAR PTR @Op7_081d$qnv                  ; 0x0193 9a +st3 -> (7,0x081d) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 08bh, 046h ; 0x0198
        DB 018h, 026h, 089h, 047h, 027h, 066h, 083h, 07eh, 01ah, 000h, 075h, 031h, 0c4h, 05eh, 006h, 066h ; 0x01a0
        DB 033h, 0c0h, 066h, 026h, 089h, 047h, 017h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 013h, 0c4h ; 0x01b0
        DB 05eh, 006h, 066h, 026h, 089h, 047h, 00fh, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 00bh, 0c4h ; 0x01c0
        DB 05eh, 006h, 066h, 026h, 0c7h, 047h, 01bh, 000h, 000h, 000h, 000h, 0ebh, 030h, 08bh, 046h, 006h ; 0x01d0
        DB 005h, 00bh, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 01ch, 0ffh, 076h, 01ah, 0b9h, 010h, 000h ; 0x01e0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x01f0 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 017h, 0c4h, 05eh, 006h ; 0x01f5
        DB 066h, 026h, 02bh, 047h, 00fh, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 01bh, 0c4h, 05eh, 006h ; 0x0200
        DB 026h, 0c6h, 047h, 070h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 00ah, 001h, 0c4h, 05eh, 006h ; 0x0210
        DB 066h, 026h, 0c7h, 087h, 087h, 000h, 000h, 000h, 000h, 000h ; 0x0220
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x022a 9a +st3 -> (35,0x189d) EMITTED
        DB 0c4h                                        ; 0x022f
        DB 05eh, 006h, 026h, 089h, 057h, 076h, 026h, 089h, 047h, 074h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h ; 0x0230
        DB 071h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 07eh, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h ; 0x0240
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 068h, 020h, 083h, 0c4h, 00ch, 066h, 06ah ; 0x0250; e8 -> 0x22c3 cross-cell
        DB 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 00eh ; 0x0260
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 011h, 00dh, 083h, 0c4h ; 0x0270; e8 -> 0x0f8f cross-cell
        DB 01ch, 0c4h, 05eh, 006h, 066h, 033h, 0c0h, 066h, 026h, 089h, 047h, 053h, 0c4h, 05eh, 006h, 066h ; 0x0280
        DB 026h, 089h, 047h, 04fh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 08bh, 000h, 000h, 000h, 000h ; 0x0290
        DB 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 08fh, 000h, 000h, 000h, 000h, 000h, 083h, 0feh ; 0x02a0
        DB 0ffh, 074h, 027h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 013h, 0c4h, 05eh, 006h, 026h, 02bh, 047h ; 0x02b0
        DB 00bh, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 017h, 0c4h, 05eh, 006h, 026h, 02bh, 047h, 00fh ; 0x02c0
        DB 050h, 056h                                  ; 0x02d0
        CALL    FAR PTR @Op31_438d$qnv                 ; 0x02d2 9a +st3 -> (31,0x438d) EMITTED
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 033h, 0c0h, 026h ; 0x02d7
        DB 089h, 047h, 025h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 023h, 0c4h, 05eh, 006h, 026h, 089h, 047h ; 0x02e0
        DB 021h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 01fh, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 046h ; 0x02f0
        DB 0d8h, 036h, 0a3h, 014h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0300
        DB 05dh, 04dh, 0cbh                            ; 0x0310
FN0313:
@Op13_0313$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0313
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0320 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 017h, 068h, 093h, 000h ; 0x0325
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x032f 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh ; 0x0334
        DB 084h, 09dh, 001h, 0c4h, 05eh, 006h ; 0x0340
        MOV     WORD PTR ES:[BX+2], SEG @Op13_6aa1$qnv   ; 0x034a +st2a1 -> (13,0x6aa1) EMITTED
        DB 026h, 0c7h, 007h, 0a9h ; 0x034c
        DB 06ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh ; 0x0350
        DB 006h, 066h, 026h, 0ffh, 077h, 01dh, 066h, 06ah, 000h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 008h ; 0x0360
        DB 026h, 0ffh, 077h, 006h                      ; 0x0370
        CALL    FAR PTR @Op14_580c$qnv                 ; 0x0374 9a +st3 -> (14,0x580c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h    ; 0x0379
        DB 089h, 057h, 008h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h ; 0x0380
        DB 0ffh, 077h, 01dh, 066h, 06ah, 000h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 04dh, 026h, 0ffh, 077h ; 0x0390
        DB 04bh                                        ; 0x03a0
        CALL    FAR PTR @Op7_1b58$qnv                  ; 0x03a1 9a +st3 -> (7,0x1b58) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 089h, 057h, 04dh ; 0x03a6
        DB 026h, 089h, 047h, 04bh, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 026h ; 0x03b0
        DB 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h    ; 0x03c0
        CALL    FAR PTR @Op14_14ba$qnv                 ; 0x03c7 9a +st3 -> (14,0x14ba) EMITTED
        DB 083h, 0c4h, 00eh, 089h                      ; 0x03cc
        DB 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x03d0
        DB 077h, 04dh, 026h, 0ffh, 077h, 04bh          ; 0x03e0
        CALL    FAR PTR @Op7_1df3$qnv                  ; 0x03e6 9a +st3 -> (7,0x1df3) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh                ; 0x03eb
        DB 006h, 026h, 0ffh, 077h, 04dh, 026h, 0ffh, 077h, 04bh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x03f0
        CALL    FAR PTR @Op14_5af6$qnv                 ; 0x03ff 9a +st3 -> (14,0x5af6) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 027h, 0c4h, 05eh ; 0x0404
        DB 006h, 026h, 089h, 047h, 027h, 0c4h, 05eh, 006h, 066h, 033h, 0c0h, 066h, 026h, 089h, 047h, 017h ; 0x0410
        DB 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 013h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 00fh ; 0x0420
        DB 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 00bh, 0c4h, 05eh, 006h, 033h, 0c0h, 026h, 089h, 047h ; 0x0430
        DB 025h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 023h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 021h, 0c4h ; 0x0440
        DB 05eh, 006h, 026h, 089h, 047h, 01fh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 01bh, 000h, 000h ; 0x0450
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 070h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h ; 0x0460
        DB 00ah, 001h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 087h, 000h, 000h, 000h, 000h, 000h ; 0x0470
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x047f 9a +st3 -> (35,0x189d) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 089h, 057h, 076h, 026h, 089h, 047h, 074h, 0c4h ; 0x0484
        DB 05eh, 006h, 026h, 0c6h, 047h, 071h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 07eh, 000h, 066h ; 0x0490
        DB 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 013h, 01eh ; 0x04a0; e8 -> 0x22c3 cross-cell
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 033h, 0c0h, 066h, 026h, 089h, 047h, 053h, 0c4h, 05eh ; 0x04b0
        DB 006h, 066h, 026h, 089h, 047h, 04fh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 08bh, 000h, 000h ; 0x04c0
        DB 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 08fh, 000h, 000h, 000h, 000h, 000h ; 0x04d0
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh ; 0x04e0
        DB 05dh, 04dh, 0cbh ; 0x04f0
@Op13_04f3$qnv LABEL BYTE                        ; = 0x04f3 (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x04f3 +st3 -> (13,0x690f) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x04f7
        DB 000h ; 0x0500
@Op13_0501$qnv LABEL BYTE                        ; = 0x0501 (XL0715 mint)
        DD      FAR PTR @Op13_690f$qnv                  ; 0x0501 +st3 -> (13,0x690f) EMITTED
        DB 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0505
@Op13_050f$qnv LABEL BYTE                        ; = 0x050f (XL0715 mint)
        DB 000h ; 0x050f
        DB 000h, 000h, 000h, 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h ; 0x0510
        DB 000h, 0ffh, 0ffh, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h ; 0x0520; st5@0x0523 (13,0x04f3) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 0ffh, 0ffh                ; 0x0530; st5@0x0533 (13,0x0501) RAW/DEBT
FN0535:
@Op13_0535$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x0535
        DB 026h, 000h                                  ; 0x0540
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0542 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0b8h ; 0x0547
        DB      0ffh, 0ffh              ; 0x054c +st2 -> (13,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op13_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh ; 0x054e
        DB 0ffh                                        ; 0x0550
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x0551 9a +st3 -> (40,0x0000) EMITTED
        DB 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h ; 0x0556
        DB 000h, 00fh, 084h, 0f1h, 000h, 0c4h, 05eh, 006h ; 0x0560
        MOV     WORD PTR ES:[BX+2], SEG @Op13_6aa1$qnv   ; 0x056c +st2a1 -> (13,0x6aa1) EMITTED
        DB 026h, 0c7h ; 0x056e
        DB 007h, 0a9h, 06ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 04dh, 026h, 0ffh, 077h, 04bh ; 0x0570
        CALL    FAR PTR @Op7_094a$qnv                  ; 0x057e 9a +st3 -> (7,0x094a) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 006h, 066h, 089h ; 0x0583
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x0590
        DB 0fah                                        ; 0x05a0
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x05a1 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h ; 0x05a6
        DB 006h, 010h, 000h, 0c7h, 046h, 0e4h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x05b0
        DB 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 006h ; 0x05c0
        DB 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 08bh, 000h, 000h, 074h, 063h, 0c4h ; 0x05d0
        DB 05eh, 006h, 026h, 0ffh, 0b7h, 091h, 000h, 026h, 0ffh, 0b7h, 08fh, 000h ; 0x05e0
        CALL    FAR PTR @Op7_094a$qnv                  ; 0x05ec 9a +st3 -> (7,0x094a) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 08bh, 000h, 066h, 089h, 046h ; 0x05f1
        DB 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x0600
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x0610 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h ; 0x0615
        DB 010h, 000h, 0c7h, 046h, 0e4h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h ; 0x0620
        DB 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 016h, 000h ; 0x0630
        DB 0ebh, 000h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0640
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x064e 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 0d8h, 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h ; 0x0653
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x0660
FN0665:
@Op13_0665$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0665
        DB 0c0h                                        ; 0x0670
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0671 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 004h ; 0x0676
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0680

; DEBT rows:
;   0x0000 st3 -> (13,0x690f)
;   0x000e st3 -> (7,0x1f64)
;   0x0030 st5 -> (13,0x0000)
;   0x0040 st5 -> (13,0x000e)
;   0x0059 st2 -> (13,0x0000)
;   0x005c st5 -> (13,0x001c)
;   0x0088 st2 -> (13,0x6aa1)
;   0x034a st2 -> (13,0x6aa1)
;   0x04f3 st3 -> (13,0x690f)
;   0x0501 st3 -> (13,0x690f)
;   0x0523 st5 -> (13,0x04f3)
;   0x0533 st5 -> (13,0x0501)
;   0x054c st2 -> (13,0x0000)
;   0x054f st5 -> (13,0x050f)
;   0x056c st2 -> (13,0x6aa1)

SEG13C  ENDS
        END
