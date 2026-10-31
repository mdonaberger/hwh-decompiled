; UCF81335.ASM - UNLOCK.EXE ord-11 cell [0x0cf8,0x1335) (1597 B of 7680; seg 11 gid 0x1050, census (prefs band)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,680; fixup TABLES DIFFER (221/221 records, identical soffset sets; 27 far-call targets shifted per binary: H -> 0x2a0f, 0x2a0f, 0x2a0f, 0x2a0f, 0x20ba, 0x20ba, 0x20ba, 0x20ba, 0x1784, 0x17cb, 0x1784, 0x17cb, 0x3e52, 0x1784, 0x3e52, 0x17cb, 0x1784, 0x3e52, 0x17cb, 0x1784, 0x3e52, 0x17cb, 0x1784, 0x3e52, 0x17cb, 0x32e6, 0x3404, U -> 0x2994, 0x2994, 0x2994, 0x2994, 0x21e2, 0x21e2, 0x21e2, 0x21e2, 0x173c, 0x1783, 0x173c, 0x1783, 0x3d62, 0x173c, 0x3d62, 0x1783, 0x173c, 0x3d62, 0x1783, 0x173c, 0x3d62, 0x1783, 0x173c, 0x3d62, 0x1783, 0x3253, 0x3371); data differs at 66 B in 21 clusters of the per-binary DGROUP-immediate class (
;         [0x138d,0x138f) [0x1399,0x139b) [0x13b3,0x13b5) [0x13fe,0x1400)
;         [0x140b,0x140d) [0x1440,0x1442) [0x144e,0x1450) [0x1479,0x147f)
;         [0x148d,0x148f) [0x1618,0x161a) [0x1631,0x1633) [0x16da,0x16dc)
;         [0x19f0,0x1a05) [0x1a25,0x1a32) [0x1a3d,0x1a3f) [0x1b03,0x1b05)
;         [0x1c6a,0x1c70) [0x1ca8,0x1cae) [0x1ce6,0x1cec) [0x1d1b,0x1d21)
;         [0x1d82,0x1d88)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 55 fns (1E-class) 5,710 B + 10 runs 1,970 B = 7,680 checksum-true (both binaries, identical span tables); 221 fixups by-tgt 1:66 11:50 12:3 22:6 28:35 31:11 35:12 36:2 37:5 5:29 IMP:2; by-stype st2 4 / st3 217; 149 far-call sites.; 2 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 da4195a1b7cd61eb19278ed1694649dd fixups 85 span 1597 B
; DEBT CLASSES: st3 -> (1,*) CRT x66, (12,*) x3, (22,*) x6, (28,*) x2, (31,*) x11, (35,*) x12, (36,*) x2, (37,*) x5, (5,*) x29, (IMP,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op11_* set); IMP:x2 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; 11 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG11C group in both EXE RSPs target-offset order (this chain slots after the SEG10C cells and before the shrunk S43PA4A pad (now SEG12C only; ticket 001-exe-w7, the PA4A head+tail shrinks); DEF ordinal 11 by first appearance); WORD SEGDEF at the 0x0cf8 start; mints 1 (the EXT43 @Op11_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op31_3253$qnv:FAR
        EXTRN   @Op31_3371$qnv:FAR
        EXTRN   @Op11_008b$qnv:FAR
        EXTRN   @Op11_00f7$qnv:FAR
        EXTRN   @Op11_0148$qnv:FAR
        EXTRN   @Op11_0549$qnv:FAR
        EXTRN   @Op11_060e$qnv:FAR
        EXTRN   @Op11_0653$qnv:FAR
        EXTRN   @Op11_0a87$qnv:FAR
        EXTRN   @Op11_0a9c$qnv:FAR
        EXTRN   @Op11_0ad1$qnv:FAR
        EXTRN   @Op11_0b59$qnv:FAR
        EXTRN   @Op11_0b91$qnv:FAR
        EXTRN   @Op11_0bd1$qnv:FAR
        EXTRN   @Op11_0bfe$qnv:FAR
        EXTRN   @Op11_0c85$qnv:FAR
        EXTRN   @Op11_1335$qnv:FAR
        EXTRN   @Op11_134c$qnv:FAR
        EXTRN   @Op11_136f$qnv:FAR
        EXTRN   @Op28_0090$qnv:FAR
        EXTRN   @Op28_00d9$qnv:FAR
        EXTRN   @Op28_00fa$qnv:FAR
        EXTRN   @Op28_011a$qnv:FAR
        EXTRN   @Op28_015a$qnv:FAR
        EXTRN   @Op28_01c3$qnv:FAR
        EXTRN   @Op28_0219$qnv:FAR
        EXTRN   @Op28_031e$qnv:FAR
        EXTRN   @Op28_03b8$qnv:FAR
        EXTRN   @Op28_03ed$qnv:FAR
        EXTRN   @Op28_045d$qnv:FAR
        EXTRN   @Op28_04a8$qnv:FAR
        EXTRN   @Op28_0506$qnv:FAR
        EXTRN   @Op28_0617$qnv:FAR
        EXTRN   @Op28_0728$qnv:FAR
        EXTRN   @Op28_07cd$qnv:FAR
        EXTRN   @Op28_086e$qnv:FAR

        PUBLIC  @Op11_0cf8$qnv
        PUBLIC  @Op11_0d80$qnv
        PUBLIC  @Op11_0e67$qnv
        PUBLIC  @Op11_0eaf$qnv
        PUBLIC  @Op11_10c4$qnv
        PUBLIC  @Op11_1148$qnv
        PUBLIC  @Op11_1194$qnv
        PUBLIC  @Op11_1214$qnv
        PUBLIC  @Op11_1260$qnv
        PUBLIC  @Op11_129e$qnv

SEG11C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG11C

FN0cf8:
@Op11_0cf8$qnv:                          ; = FN0CF8 (the SEG11C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0cf8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0d00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d04 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h    ; 0x0d09
        DB 06ah, 06eh                                  ; 0x0d10
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x0d12 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h ; 0x0d17
        DB 00bh, 0c2h, 074h, 04ch, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x0d20
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c0h, 0f2h ; 0x0d30; e8 -> 0x0000 cross-cell
        DB 083h, 0c4h, 010h, 0c4h, 05eh, 006h ; 0x0d40
        DB      026h, 0c7h, 047h, 002h, 000h, 000h ; 0x0d4a +st2a1 -> (11,0x10c4) EMITTED (BandDrift43-117: was MOV WORD PTR ES:[BX+2], SEG @Op11_10c4$qnv; iso placeholder + st2_sites.json loc2 fd52 disp0 row)
        DB 026h, 0c7h, 007h, 0cch ; 0x0d4c
        DB 010h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 008h ; 0x0d50
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 064h, 083h, 0c4h, 010h ; 0x0d60
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0d70
FN0d80:
@Op11_0d80$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0d80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d8c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h ; 0x0d91
        DB 074h, 031h, 0c4h, 05eh, 006h ; 0x0da0
        DB      026h, 0c7h, 047h, 002h, 000h, 000h ; 0x0da9 +st2a1 -> (11,0x10c4) EMITTED (BandDrift43-117: was MOV WORD PTR ES:[BX+2], SEG @Op11_10c4$qnv; iso placeholder + st2_sites.json loc2 fd52 disp0 row)
        DB 026h, 0c7h, 007h, 0cch, 010h ; 0x0dab
        DB 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0cfh, 0f2h, 083h, 0c4h, 006h, 0f7h ; 0x0db0; e8 -> 0x008b cross-cell
        DB 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0dc0
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x0dcb 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0dd0
FN0dd8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0dd8
        DB 08eh, 0d8h, 0b8h, 01ch, 000h                ; 0x0de0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0de5 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c7h, 046h, 0f8h, 000h, 000h          ; 0x0dea
        DB 0c7h, 046h, 0f6h, 000h, 000h, 08bh, 046h, 006h, 089h, 046h, 0fch, 08bh, 046h, 008h, 089h, 046h ; 0x0df0
        DB 0fah, 08bh, 046h, 0f8h, 089h, 046h, 0e4h, 08bh, 046h, 0f6h, 089h, 046h, 0e2h, 08bh, 046h, 0fch ; 0x0e00
        DB 089h, 046h, 0e8h, 08bh, 046h, 0f6h, 089h, 046h, 0e6h, 08bh, 046h, 0fch, 089h, 046h, 0ech, 08bh ; 0x0e10; e8 -> 0x54a0 cross-cell
        DB 046h, 0fah, 089h, 046h, 0eah, 08bh, 046h, 0f8h, 089h, 046h, 0f0h, 08bh, 046h, 0fah, 089h, 046h ; 0x0e20
        DB 0eeh, 08bh, 046h, 0f8h, 089h, 046h, 0f4h, 08bh, 046h, 0f6h, 089h, 046h, 0f2h, 016h, 08dh, 046h ; 0x0e30
        DB 0e2h, 050h, 06ah, 005h                      ; 0x0e40
        CALL    FAR PTR @Op31_3253$qnv                 ; 0x0e44 9a +st3 -> (31,0x3253) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 0f0h, 0ffh, 076h    ; 0x0e49
        DB 00ch, 0ffh, 076h, 00ah, 056h                ; 0x0e50
        CALL    FAR PTR @Op31_3371$qnv                 ; 0x0e55 9a +st3 -> (31,0x3371) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 0c6h, 05eh          ; 0x0e5a
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0e60
FN0e67:
@Op11_0e67$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0e67
        DB 0d8h, 033h, 0c0h                            ; 0x0e70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e73 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 00ah, 06bh, 0c0h, 006h, 08bh, 056h ; 0x0e78
        DB 006h, 003h, 0d0h, 083h, 0c2h, 056h, 0ffh, 076h, 008h, 052h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x0e80
        DB 0b9h, 006h, 000h                            ; 0x0e90
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0e93 9a +st3 -> (1,0x480f) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; 0x0e98
        DB 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 070h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0ea0
FN0eaf:
@Op11_0eaf$qnv:
        DB 08ch                                        ; 0x0eaf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0eb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ebb 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 038h, 0c4h, 05eh, 006h, 026h, 02bh, 047h, 034h ; 0x0ec0
        DB 08bh, 0f0h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 036h, 0c4h, 05eh, 006h, 026h, 02bh, 047h, 032h ; 0x0ed0
        DB 08bh, 0f8h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 023h, 001h, 00fh, 085h, 0e3h, 000h, 0c4h, 05eh ; 0x0ee0
        DB 006h, 026h, 083h, 07fh, 025h, 000h, 075h, 022h, 08bh, 046h, 006h, 005h, 056h, 000h, 0ffh, 076h ; 0x0ef0
        DB 008h, 050h, 08bh, 0c6h, 003h, 0c0h, 08bh, 0d7h, 02bh, 0d0h, 052h, 056h, 00eh, 0e8h, 0c8h, 0feh ; 0x0f00; e8 -> 0x0dd8 intra-cell
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 025h, 0c4h, 05eh, 006h, 026h, 083h, 07fh ; 0x0f10
        DB 027h, 000h, 075h, 01ah, 08bh, 046h, 006h, 005h, 05ch, 000h, 0ffh, 076h, 008h, 050h, 056h, 056h ; 0x0f20
        DB 00eh, 0e8h, 0a4h, 0feh, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 027h, 0c4h, 05eh ; 0x0f30; e8 -> 0x0dd8 intra-cell
        DB 006h, 026h, 083h, 07fh, 029h, 000h, 075h, 01ah, 08bh, 046h, 006h, 005h, 062h, 000h, 0ffh, 076h ; 0x0f40
        DB 008h, 050h, 056h, 056h, 00eh, 0e8h, 080h, 0feh, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 089h ; 0x0f50; e8 -> 0x0dd8 intra-cell
        DB 047h, 029h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 02bh, 000h, 075h, 01ah, 08bh, 046h, 006h, 005h ; 0x0f60
        DB 068h, 000h, 0ffh, 076h, 008h, 050h, 056h, 056h, 00eh, 0e8h, 05ch, 0feh, 083h, 0c4h, 008h, 0c4h ; 0x0f70; e8 -> 0x0dd8 intra-cell
        DB 05eh, 006h, 026h, 089h, 047h, 02bh, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 02dh, 000h, 075h, 01ah ; 0x0f80
        DB 08bh, 046h, 006h, 005h, 062h, 000h, 0ffh, 076h, 008h, 050h, 056h, 056h, 00eh, 0e8h, 038h, 0feh ; 0x0f90; e8 -> 0x0dd8 intra-cell
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 02dh, 0c4h, 05eh, 006h, 026h, 083h, 07fh ; 0x0fa0
        DB 02fh, 000h, 075h, 01ah, 08bh, 046h, 006h, 005h, 068h, 000h, 0ffh, 076h, 008h, 050h, 056h, 056h ; 0x0fb0
        DB 00eh, 0e8h, 014h, 0feh, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 02fh, 0e9h, 0e0h ; 0x0fc0; e8 -> 0x0dd8 intra-cell
        DB 000h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 025h, 000h, 075h, 022h, 08bh, 046h, 006h, 005h, 056h ; 0x0fd0
        DB 000h, 0ffh, 076h, 008h, 050h, 057h, 08bh, 0c7h, 003h, 0c0h, 08bh, 0d6h, 02bh, 0d0h, 052h, 00eh ; 0x0fe0
        DB 0e8h, 0e5h, 0fdh, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 025h, 0c4h, 05eh, 006h ; 0x0ff0; e8 -> 0x0dd8 intra-cell
        DB 026h, 083h, 07fh, 027h, 000h, 075h, 01ah, 08bh, 046h, 006h, 005h, 05ch, 000h, 0ffh, 076h, 008h ; 0x1000
        DB 050h, 057h, 057h, 00eh, 0e8h, 0c1h, 0fdh, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 047h ; 0x1010; e8 -> 0x0dd8 intra-cell
        DB 027h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 029h, 000h, 075h, 01ah, 08bh, 046h, 006h, 005h, 062h ; 0x1020
        DB 000h, 0ffh, 076h, 008h, 050h, 057h, 057h, 00eh, 0e8h, 09dh, 0fdh, 083h, 0c4h, 008h, 0c4h, 05eh ; 0x1030; e8 -> 0x0dd8 intra-cell
        DB 006h, 026h, 089h, 047h, 029h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 02bh, 000h, 075h, 01ah, 08bh ; 0x1040
        DB 046h, 006h, 005h, 068h, 000h, 0ffh, 076h, 008h, 050h, 057h, 057h, 00eh, 0e8h, 079h, 0fdh, 083h ; 0x1050; e8 -> 0x0dd8 intra-cell
        DB 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 02bh, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 02dh ; 0x1060
        DB 000h, 075h, 01ah, 08bh, 046h, 006h, 005h, 062h, 000h, 0ffh, 076h, 008h, 050h, 057h, 057h, 00eh ; 0x1070
        DB 0e8h, 055h, 0fdh, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 02dh, 0c4h, 05eh, 006h ; 0x1080; e8 -> 0x0dd8 intra-cell
        DB 026h, 083h, 07fh, 02fh, 000h, 075h, 01ah, 08bh, 046h, 006h, 005h, 068h, 000h, 0ffh, 076h, 008h ; 0x1090
        DB 050h, 057h, 057h, 00eh, 0e8h, 031h, 0fdh, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 047h ; 0x10a0; e8 -> 0x0dd8 intra-cell
        DB 02fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 08dh, 0f0h, 083h, 0c4h, 004h, 05fh, 05eh ; 0x10b0; e8 -> 0x0148 cross-cell
        DB 01fh, 05dh, 04dh, 0cbh ; 0x10c0
@Op11_10c4$qnv LABEL BYTE                        ; = 0x10c4 (XL0715 mint)
        DD      FAR PTR @Op11_1148$qnv                  ; 0x10c4 +st3 -> (11,0x1148) EMITTED
        DB 000h, 000h, 000h, 000h ; 0x10c8
        DD      FAR PTR @Op11_0d80$qnv                  ; 0x10cc +st3 -> (11,0x0d80) EMITTED
        DD      FAR PTR @Op28_00d9$qnv                  ; 0x10d0 +st3 -> (28,0x00d9) EMITTED
        DD      FAR PTR @Op28_00fa$qnv                  ; 0x10d4 +st3 -> (28,0x00fa) EMITTED
        DD      FAR PTR @Op28_011a$qnv                  ; 0x10d8 +st3 -> (28,0x011a) EMITTED
        DD      FAR PTR @Op28_015a$qnv                  ; 0x10dc +st3 -> (28,0x015a) EMITTED
        DD      FAR PTR @Op28_01c3$qnv                  ; 0x10e0 +st3 -> (28,0x01c3) EMITTED
        DD      FAR PTR @Op28_0219$qnv                  ; 0x10e4 +st3 -> (28,0x0219) EMITTED
        DD      FAR PTR @Op28_031e$qnv                  ; 0x10e8 +st3 -> (28,0x031e) EMITTED
        DD      FAR PTR @Op28_03b8$qnv                  ; 0x10ec +st3 -> (28,0x03b8) EMITTED
        DD      FAR PTR @Op28_03ed$qnv                  ; 0x10f0 +st3 -> (28,0x03ed) EMITTED
        DD      FAR PTR @Op28_045d$qnv                  ; 0x10f4 +st3 -> (28,0x045d) EMITTED
        DD      FAR PTR @Op28_04a8$qnv                  ; 0x10f8 +st3 -> (28,0x04a8) EMITTED
        DD      FAR PTR @Op28_0506$qnv                  ; 0x10fc +st3 -> (28,0x0506) EMITTED
        DD      FAR PTR @Op28_0617$qnv                  ; 0x1100 +st3 -> (28,0x0617) EMITTED
        DD      FAR PTR @Op28_0728$qnv                  ; 0x1104 +st3 -> (28,0x0728) EMITTED
        DD      FAR PTR @Op28_07cd$qnv                  ; 0x1108 +st3 -> (28,0x07cd) EMITTED
        DD      FAR PTR @Op28_086e$qnv                  ; 0x110c +st3 -> (28,0x086e) EMITTED
        DD      FAR PTR @Op11_0a87$qnv                  ; 0x1110 +st3 -> (11,0x0a87) EMITTED
        DD      FAR PTR @Op11_0a9c$qnv                  ; 0x1114 +st3 -> (11,0x0a9c) EMITTED
        DD      FAR PTR @Op11_0ad1$qnv                  ; 0x1118 +st3 -> (11,0x0ad1) EMITTED
        DD      FAR PTR @Op11_0b59$qnv                  ; 0x111c +st3 -> (11,0x0b59) EMITTED
        DD      FAR PTR @Op11_0b91$qnv                  ; 0x1120 +st3 -> (11,0x0b91) EMITTED
        DD      FAR PTR @Op11_0bd1$qnv                  ; 0x1124 +st3 -> (11,0x0bd1) EMITTED
        DD      FAR PTR @Op11_0bfe$qnv                  ; 0x1128 +st3 -> (11,0x0bfe) EMITTED
        DD      FAR PTR @Op11_0c85$qnv                  ; 0x112c +st3 -> (11,0x0c85) EMITTED
        DD      FAR PTR @Op11_00f7$qnv                  ; 0x1130 +st3 -> (11,0x00f7) EMITTED
        DD      FAR PTR @Op11_0eaf$qnv                  ; 0x1134 +st3 -> (11,0x0eaf) EMITTED
        DD      FAR PTR @Op11_0549$qnv                  ; 0x1138 +st3 -> (11,0x0549) EMITTED
        DD      FAR PTR @Op11_060e$qnv                  ; 0x113c +st3 -> (11,0x060e) EMITTED
        DD      FAR PTR @Op11_0653$qnv                  ; 0x1140 +st3 -> (11,0x0653) EMITTED
        DD      FAR PTR @Op11_0e67$qnv                  ; 0x1144 +st3 -> (11,0x0e67) EMITTED
@Op11_1148$qnv LABEL BYTE                        ; = 0x1148 (XL0715 mint)
        DB 06eh, 000h, 003h, 000h, 026h, 000h, 000h, 000h ; 0x1148
        DB 077h, 010h, 038h, 000h, 044h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1150
        DB 000h, 000h, 003h, 000h, 003h, 000h ; 0x1160
        DD      FAR PTR @Op11_0d80$qnv                  ; 0x1166 +st3 -> (11,0x0d80) EMITTED
        DB 005h, 000h, 048h, 000h, 043h, 047h ; 0x116a
        DB 065h, 06eh, 065h, 072h, 069h, 063h, 053h, 063h, 072h, 06fh, 06ch, 06ch, 042h, 061h, 072h, 000h ; 0x1170
        DD      FAR PTR @Op11_1214$qnv                  ; 0x1180 +st3 -> (11,0x1214) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1184
        DB 000h, 000h, 000h, 000h ; 0x1190
@Op11_1194$qnv LABEL BYTE                        ; = 0x1194 (XL0715 mint)
        DD      FAR PTR @Op11_1214$qnv                  ; 0x1194 +st3 -> (11,0x1214) EMITTED
        DB 000h, 000h, 000h, 000h ; 0x1198
        DD      FAR PTR @Op11_008b$qnv                  ; 0x119c +st3 -> (11,0x008b) EMITTED
        DD      FAR PTR @Op28_00d9$qnv                  ; 0x11a0 +st3 -> (28,0x00d9) EMITTED
        DD      FAR PTR @Op28_00fa$qnv                  ; 0x11a4 +st3 -> (28,0x00fa) EMITTED
        DD      FAR PTR @Op28_011a$qnv                  ; 0x11a8 +st3 -> (28,0x011a) EMITTED
        DD      FAR PTR @Op28_015a$qnv                  ; 0x11ac +st3 -> (28,0x015a) EMITTED
        DD      FAR PTR @Op28_01c3$qnv                  ; 0x11b0 +st3 -> (28,0x01c3) EMITTED
        DD      FAR PTR @Op28_0219$qnv                  ; 0x11b4 +st3 -> (28,0x0219) EMITTED
        DD      FAR PTR @Op28_031e$qnv                  ; 0x11b8 +st3 -> (28,0x031e) EMITTED
        DD      FAR PTR @Op28_03b8$qnv                  ; 0x11bc +st3 -> (28,0x03b8) EMITTED
        DD      FAR PTR @Op28_03ed$qnv                  ; 0x11c0 +st3 -> (28,0x03ed) EMITTED
        DD      FAR PTR @Op28_045d$qnv                  ; 0x11c4 +st3 -> (28,0x045d) EMITTED
        DD      FAR PTR @Op28_04a8$qnv                  ; 0x11c8 +st3 -> (28,0x04a8) EMITTED
        DD      FAR PTR @Op28_0506$qnv                  ; 0x11cc +st3 -> (28,0x0506) EMITTED
        DD      FAR PTR @Op28_0617$qnv                  ; 0x11d0 +st3 -> (28,0x0617) EMITTED
        DD      FAR PTR @Op28_0728$qnv                  ; 0x11d4 +st3 -> (28,0x0728) EMITTED
        DD      FAR PTR @Op28_07cd$qnv                  ; 0x11d8 +st3 -> (28,0x07cd) EMITTED
        DD      FAR PTR @Op28_086e$qnv                  ; 0x11dc +st3 -> (28,0x086e) EMITTED
        DD      FAR PTR @Op11_0a87$qnv                  ; 0x11e0 +st3 -> (11,0x0a87) EMITTED
        DD      FAR PTR @Op11_0a9c$qnv                  ; 0x11e4 +st3 -> (11,0x0a9c) EMITTED
        DD      FAR PTR @Op11_0ad1$qnv                  ; 0x11e8 +st3 -> (11,0x0ad1) EMITTED
        DD      FAR PTR @Op11_0b59$qnv                  ; 0x11ec +st3 -> (11,0x0b59) EMITTED
        DD      FAR PTR @Op11_0b91$qnv                  ; 0x11f0 +st3 -> (11,0x0b91) EMITTED
        DD      FAR PTR @Op11_0bd1$qnv                  ; 0x11f4 +st3 -> (11,0x0bd1) EMITTED
        DD      FAR PTR @Op11_0bfe$qnv                  ; 0x11f8 +st3 -> (11,0x0bfe) EMITTED
        DD      FAR PTR @Op11_0c85$qnv                  ; 0x11fc +st3 -> (11,0x0c85) EMITTED
        DD      FAR PTR @Op11_00f7$qnv                  ; 0x1200 +st3 -> (11,0x00f7) EMITTED
        DD      FAR PTR @Op11_0148$qnv                  ; 0x1204 +st3 -> (11,0x0148) EMITTED
        DD      FAR PTR @Op11_0549$qnv                  ; 0x1208 +st3 -> (11,0x0549) EMITTED
        DD      FAR PTR @Op11_060e$qnv                  ; 0x120c +st3 -> (11,0x060e) EMITTED
        DD      FAR PTR @Op11_0653$qnv                  ; 0x1210 +st3 -> (11,0x0653) EMITTED
@Op11_1214$qnv LABEL BYTE                        ; = 0x1214 (XL0715 mint)
        DB 056h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 038h, 000h ; 0x1214
        DB 044h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 002h, 000h ; 0x1220
        DB 002h, 000h ; 0x1230
        DD      FAR PTR @Op11_008b$qnv                  ; 0x1232 +st3 -> (11,0x008b) EMITTED
        DB 005h, 000h, 048h, 000h, 043h, 043h, 075h, 073h, 074h, 06fh ; 0x1236
        DB 06dh, 053h, 063h, 072h, 06fh, 06ch, 06ch, 042h, 061h, 072h, 000h, 000h ; 0x1240
        DD      FAR PTR @Op11_1260$qnv                  ; 0x124c +st3 -> (11,0x1260) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1250
@Op11_1260$qnv LABEL BYTE                        ; = 0x1260 (XL0715 mint)
        DB 023h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 073h, 010h, 032h, 000h, 036h, 000h, 000h, 000h ; 0x1260
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 001h, 000h, 001h, 000h ; 0x1270
        DD      FAR PTR @Op28_0090$qnv                  ; 0x127e +st3 -> (28,0x0090) EMITTED
        DB 005h, 000h, 03ah, 000h, 043h, 053h, 063h, 072h, 06fh, 06ch, 06ch, 042h, 061h, 072h ; 0x1282
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1290
FN129e:
@Op11_129e$qnv:
        DB 08ch, 0d0h                                  ; 0x129e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x12a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x12aa 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x12af
        DB 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x12b0
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x1325 9a ff ff 00 00 - st3 -> (11,0x136f) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 008h, 08bh, 0f0h, 0c4h, 05eh, 016h, 026h, 0c6h, 007h, 000h, 00bh, 0f6h, 074h ; 0x12c1
        DB 05dh, 081h, 0feh, 039h, 0ffh, 074h, 005h, 083h, 0feh, 0d9h, 075h, 010h, 0ffh, 076h, 008h, 0ffh ; 0x12d0
        DB 076h, 006h                                  ; 0x12e0
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x12e3 9a ff ff 00 00 - st3 -> (11,0x134c) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 004h, 08bh, 0f0h, 083h, 0feh, 0d5h, 074h ; 0x12e7
        DB 004h, 00bh, 0f6h, 075h, 039h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x12f0
        DB 0ffh, 076h, 006h                            ; 0x1300
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x1304 9a ff ff 00 00 - st3 -> (11,0x1335) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 00ch, 08bh, 0f0h, 00bh, 0f6h, 075h ; 0x1308
        DB 01dh, 0c4h, 05eh, 016h, 026h, 0c6h, 007h, 001h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h ; 0x1310
        DB 008h, 0ffh, 076h, 006h                      ; 0x1320
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x12bd 9a ff ff 00 00 - st3 -> (11,0x136f) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 008h, 08bh, 0f0h, 08bh, 0c6h    ; 0x1329
        DB 05eh, 01fh, 05dh, 04dh, 0cbh                ; 0x1330

; DEBT rows:
;   0x0d4a st2 -> (11,0x10c4)
;   0x0da9 st2 -> (11,0x10c4)
;   0x10c4 st3 -> (11,0x1148)
;   0x10cc st3 -> (11,0x0d80)
;   0x10d0 st3 -> (28,0x00d9)
;   0x10d4 st3 -> (28,0x00fa)
;   0x10d8 st3 -> (28,0x011a)
;   0x10dc st3 -> (28,0x015a)
;   0x10e0 st3 -> (28,0x01c3)
;   0x10e4 st3 -> (28,0x0219)
;   0x10e8 st3 -> (28,0x031e)
;   0x10ec st3 -> (28,0x03b8)
;   0x10f0 st3 -> (28,0x03ed)
;   0x10f4 st3 -> (28,0x045d)
;   0x10f8 st3 -> (28,0x04a8)
;   0x10fc st3 -> (28,0x0506)
;   0x1100 st3 -> (28,0x0617)
;   0x1104 st3 -> (28,0x0728)
;   0x1108 st3 -> (28,0x07cd)
;   0x110c st3 -> (28,0x086e)
;   0x1110 st3 -> (11,0x0a87)
;   0x1114 st3 -> (11,0x0a9c)
;   0x1118 st3 -> (11,0x0ad1)
;   0x111c st3 -> (11,0x0b59)
;   0x1120 st3 -> (11,0x0b91)
;   0x1124 st3 -> (11,0x0bd1)
;   0x1128 st3 -> (11,0x0bfe)
;   0x112c st3 -> (11,0x0c85)
;   0x1130 st3 -> (11,0x00f7)
;   0x1134 st3 -> (11,0x0eaf)
;   0x1138 st3 -> (11,0x0549)
;   0x113c st3 -> (11,0x060e)
;   0x1140 st3 -> (11,0x0653)
;   0x1144 st3 -> (11,0x0e67)
;   0x1166 st3 -> (11,0x0d80)
;   0x1180 st3 -> (11,0x1214)
;   0x1194 st3 -> (11,0x1214)
;   0x119c st3 -> (11,0x008b)
;   0x11a0 st3 -> (28,0x00d9)
;   0x11a4 st3 -> (28,0x00fa)
;   0x11a8 st3 -> (28,0x011a)
;   0x11ac st3 -> (28,0x015a)
;   0x11b0 st3 -> (28,0x01c3)
;   0x11b4 st3 -> (28,0x0219)
;   0x11b8 st3 -> (28,0x031e)
;   0x11bc st3 -> (28,0x03b8)
;   0x11c0 st3 -> (28,0x03ed)
;   0x11c4 st3 -> (28,0x045d)
;   0x11c8 st3 -> (28,0x04a8)
;   0x11cc st3 -> (28,0x0506)
;   0x11d0 st3 -> (28,0x0617)
;   0x11d4 st3 -> (28,0x0728)
;   0x11d8 st3 -> (28,0x07cd)
;   0x11dc st3 -> (28,0x086e)
;   0x11e0 st3 -> (11,0x0a87)
;   0x11e4 st3 -> (11,0x0a9c)
;   0x11e8 st3 -> (11,0x0ad1)
;   0x11ec st3 -> (11,0x0b59)
;   0x11f0 st3 -> (11,0x0b91)
;   0x11f4 st3 -> (11,0x0bd1)
;   0x11f8 st3 -> (11,0x0bfe)
;   0x11fc st3 -> (11,0x0c85)
;   0x1200 st3 -> (11,0x00f7)
;   0x1204 st3 -> (11,0x0148)
;   0x1208 st3 -> (11,0x0549)
;   0x120c st3 -> (11,0x060e)
;   0x1210 st3 -> (11,0x0653)
;   0x1232 st3 -> (11,0x008b)
;   0x124c st3 -> (11,0x1260)
;   0x127e st3 -> (28,0x0090)

SEG11C  ENDS
        END
