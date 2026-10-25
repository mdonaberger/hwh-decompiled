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

        PUBLIC  @Op11_0cf8$qnv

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
        DB 083h, 0c4h, 010h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0cch ; 0x0d40; st2@0x0d4a (11,0x10c4) RAW/DEBT
        DB 010h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 008h ; 0x0d50
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 064h, 083h, 0c4h, 010h ; 0x0d60
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0d70
FN0d80:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0d80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d8c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h ; 0x0d91
        DB 074h, 031h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0cch, 010h ; 0x0da0; st2@0x0da9 (11,0x10c4) RAW/DEBT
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
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x10c0; st3@0x10c4 (11,0x1148) RAW/DEBT; st3@0x10cc (11,0x0d80) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x10d0; st3@0x10d0 (28,0x00d9) RAW/DEBT; st3@0x10d4 (28,0x00fa) RAW/DEBT; st3@0x10d8 (28,0x011a) RAW/DEBT; st3@0x10dc (28,0x015a) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x10e0; st3@0x10e0 (28,0x01c3) RAW/DEBT; st3@0x10e4 (28,0x0219) RAW/DEBT; st3@0x10e8 (28,0x031e) RAW/DEBT; st3@0x10ec (28,0x03b8) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x10f0; st3@0x10f0 (28,0x03ed) RAW/DEBT; st3@0x10f4 (28,0x045d) RAW/DEBT; st3@0x10f8 (28,0x04a8) RAW/DEBT; st3@0x10fc (28,0x0506) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1100; st3@0x1100 (28,0x0617) RAW/DEBT; st3@0x1104 (28,0x0728) RAW/DEBT; st3@0x1108 (28,0x07cd) RAW/DEBT; st3@0x110c (28,0x086e) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1110; st3@0x1110 (11,0x0a87) RAW/DEBT; st3@0x1114 (11,0x0a9c) RAW/DEBT; st3@0x1118 (11,0x0ad1) RAW/DEBT; st3@0x111c (11,0x0b59) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1120; st3@0x1120 (11,0x0b91) RAW/DEBT; st3@0x1124 (11,0x0bd1) RAW/DEBT; st3@0x1128 (11,0x0bfe) RAW/DEBT; st3@0x112c (11,0x0c85) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1130; st3@0x1130 (11,0x00f7) RAW/DEBT; st3@0x1134 (11,0x0eaf) RAW/DEBT; st3@0x1138 (11,0x0549) RAW/DEBT; st3@0x113c (11,0x060e) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 06eh, 000h, 003h, 000h, 026h, 000h, 000h, 000h ; 0x1140; st3@0x1140 (11,0x0653) RAW/DEBT; st3@0x1144 (11,0x0e67) RAW/DEBT
        DB 077h, 010h, 038h, 000h, 044h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1150
        DB 000h, 000h, 003h, 000h, 003h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 048h, 000h, 043h, 047h ; 0x1160; st3@0x1166 (11,0x0d80) RAW/DEBT
        DB 065h, 06eh, 065h, 072h, 069h, 063h, 053h, 063h, 072h, 06fh, 06ch, 06ch, 042h, 061h, 072h, 000h ; 0x1170
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1180; st3@0x1180 (11,0x1214) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1190; st3@0x1194 (11,0x1214) RAW/DEBT; st3@0x119c (11,0x008b) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x11a0; st3@0x11a0 (28,0x00d9) RAW/DEBT; st3@0x11a4 (28,0x00fa) RAW/DEBT; st3@0x11a8 (28,0x011a) RAW/DEBT; st3@0x11ac (28,0x015a) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x11b0; st3@0x11b0 (28,0x01c3) RAW/DEBT; st3@0x11b4 (28,0x0219) RAW/DEBT; st3@0x11b8 (28,0x031e) RAW/DEBT; st3@0x11bc (28,0x03b8) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x11c0; st3@0x11c0 (28,0x03ed) RAW/DEBT; st3@0x11c4 (28,0x045d) RAW/DEBT; st3@0x11c8 (28,0x04a8) RAW/DEBT; st3@0x11cc (28,0x0506) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x11d0; st3@0x11d0 (28,0x0617) RAW/DEBT; st3@0x11d4 (28,0x0728) RAW/DEBT; st3@0x11d8 (28,0x07cd) RAW/DEBT; st3@0x11dc (28,0x086e) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x11e0; st3@0x11e0 (11,0x0a87) RAW/DEBT; st3@0x11e4 (11,0x0a9c) RAW/DEBT; st3@0x11e8 (11,0x0ad1) RAW/DEBT; st3@0x11ec (11,0x0b59) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x11f0; st3@0x11f0 (11,0x0b91) RAW/DEBT; st3@0x11f4 (11,0x0bd1) RAW/DEBT; st3@0x11f8 (11,0x0bfe) RAW/DEBT; st3@0x11fc (11,0x0c85) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1200; st3@0x1200 (11,0x00f7) RAW/DEBT; st3@0x1204 (11,0x0148) RAW/DEBT; st3@0x1208 (11,0x0549) RAW/DEBT; st3@0x120c (11,0x060e) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 056h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 038h, 000h ; 0x1210; st3@0x1210 (11,0x0653) RAW/DEBT
        DB 044h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 002h, 000h ; 0x1220
        DB 002h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 048h, 000h, 043h, 043h, 075h, 073h, 074h, 06fh ; 0x1230; st3@0x1232 (11,0x008b) RAW/DEBT
        DB 06dh, 053h, 063h, 072h, 06fh, 06ch, 06ch, 042h, 061h, 072h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1240; st3@0x124c (11,0x1260) RAW/DEBT
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1250
        DB 023h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 073h, 010h, 032h, 000h, 036h, 000h, 000h, 000h ; 0x1260
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 001h, 000h, 001h, 000h, 0ffh, 0ffh ; 0x1270; st3@0x127e (28,0x0090) RAW/DEBT
        DB 000h, 000h, 005h, 000h, 03ah, 000h, 043h, 053h, 063h, 072h, 06fh, 06ch, 06ch, 042h, 061h, 072h ; 0x1280
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1290
FN129e:
        DB 08ch, 0d0h                                  ; 0x129e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x12a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x12aa 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x12af
        DB 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x12b0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x12bc 9a ff ff 00 00 - st3 -> (11,0x136f) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 008h, 08bh, 0f0h, 0c4h, 05eh, 016h, 026h, 0c6h, 007h, 000h, 00bh, 0f6h, 074h ; 0x12c1
        DB 05dh, 081h, 0feh, 039h, 0ffh, 074h, 005h, 083h, 0feh, 0d9h, 075h, 010h, 0ffh, 076h, 008h, 0ffh ; 0x12d0
        DB 076h, 006h                                  ; 0x12e0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x12e2 9a ff ff 00 00 - st3 -> (11,0x134c) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 004h, 08bh, 0f0h, 083h, 0feh, 0d5h, 074h ; 0x12e7
        DB 004h, 00bh, 0f6h, 075h, 039h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x12f0
        DB 0ffh, 076h, 006h                            ; 0x1300
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x1303 9a ff ff 00 00 - st3 -> (11,0x1335) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 00ch, 08bh, 0f0h, 00bh, 0f6h, 075h ; 0x1308
        DB 01dh, 0c4h, 05eh, 016h, 026h, 0c6h, 007h, 001h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h ; 0x1310
        DB 008h, 0ffh, 076h, 006h                      ; 0x1320
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x1324 9a ff ff 00 00 - st3 -> (11,0x136f) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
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
