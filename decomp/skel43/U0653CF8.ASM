; U0653CF8.ASM - UNLOCK.EXE ord-11 cell [0x0653,0x0cf8) (1701 B of 7680; seg 11 gid 0x1050, census (prefs band)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,680; fixup TABLES DIFFER (221/221 records, identical soffset sets; 27 far-call targets shifted per binary: H -> 0x2a0f, 0x2a0f, 0x2a0f, 0x2a0f, 0x20ba, 0x20ba, 0x20ba, 0x20ba, 0x1784, 0x17cb, 0x1784, 0x17cb, 0x3e52, 0x1784, 0x3e52, 0x17cb, 0x1784, 0x3e52, 0x17cb, 0x1784, 0x3e52, 0x17cb, 0x1784, 0x3e52, 0x17cb, 0x32e6, 0x3404, U -> 0x2994, 0x2994, 0x2994, 0x2994, 0x21e2, 0x21e2, 0x21e2, 0x21e2, 0x173c, 0x1783, 0x173c, 0x1783, 0x3d62, 0x173c, 0x3d62, 0x1783, 0x173c, 0x3d62, 0x1783, 0x173c, 0x3d62, 0x1783, 0x173c, 0x3d62, 0x1783, 0x3253, 0x3371); data differs at 66 B in 21 clusters of the per-binary DGROUP-immediate class (
;         [0x138d,0x138f) [0x1399,0x139b) [0x13b3,0x13b5) [0x13fe,0x1400)
;         [0x140b,0x140d) [0x1440,0x1442) [0x144e,0x1450) [0x1479,0x147f)
;         [0x148d,0x148f) [0x1618,0x161a) [0x1631,0x1633) [0x16da,0x16dc)
;         [0x19f0,0x1a05) [0x1a25,0x1a32) [0x1a3d,0x1a3f) [0x1b03,0x1b05)
;         [0x1c6a,0x1c70) [0x1ca8,0x1cae) [0x1ce6,0x1cec) [0x1d1b,0x1d21)
;         [0x1d82,0x1d88)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 55 fns (1E-class) 5,710 B + 10 runs 1,970 B = 7,680 checksum-true (both binaries, identical span tables); 221 fixups by-tgt 1:66 11:50 12:3 22:6 28:35 31:11 35:12 36:2 37:5 5:29 IMP:2; by-stype st2 4 / st3 217; 149 far-call sites.; 2 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 388e7b9dd3df84a7b977763c7f8128a3 fixups 52 span 1701 B
; DEBT CLASSES: st3 -> (1,*) CRT x66, (12,*) x3, (22,*) x6, (28,*) x2, (31,*) x11, (35,*) x12, (36,*) x2, (37,*) x5, (5,*) x29, (IMP,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op11_* set); IMP:x2 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; 11 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG11C group in both EXE RSPs target-offset order (this chain slots after the SEG10C cells and before the shrunk S43PA4A pad (now SEG12C only; ticket 001-exe-w7, the PA4A head+tail shrinks); DEF ordinal 11 by first appearance); BYTE SEGDEF at the 0x0653 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op12_03a0$qnv:FAR
        EXTRN   @Op12_0a8d$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op31_3d62$qnv:FAR
        EXTRN   @Op35_173c$qnv:FAR
        EXTRN   @Op35_1783$qnv:FAR
        EXTRN   @Op5_0021$qnv:FAR
        EXTRN   @Op5_07bc$qnv:FAR
        EXTRN   @Op5_08e4$qnv:FAR
        EXTRN   @Op5_0eb7$qnv:FAR

SEG11C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG11C

FN0653:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h ; 0x0653
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0660 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 03eh, 066h, 03bh, 046h ; 0x0665
        DB 00ah, 00fh, 085h, 0a5h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0670
        DB 01fh, 026h, 0ffh, 05fh, 050h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 06ah, 000h ; 0x0680
        CALL    FAR PTR @Op12_03a0$qnv                 ; 0x0690 9a +st3 -> (12,0x03a0) EMITTED
        DB 083h, 0c4h, 002h, 089h, 046h, 0f8h, 06ah, 000h, 06ah, 000h, 08bh ; 0x0695
        DB 046h, 006h, 005h, 04eh, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x06a0
        CALL    FAR PTR @Op12_0a8d$qnv                 ; 0x06af 9a +st3 -> (12,0x0a8d) EMITTED
        DB 083h, 0c4h, 00ch, 00ah, 0c0h, 074h, 04bh, 0ffh, 076h, 008h, 0ffh, 076h ; 0x06b4
        DB 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 050h, 083h, 0c4h, 004h, 089h, 056h ; 0x06c0
        DB 0f6h, 089h, 046h, 0f4h, 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; 0x06d0
        DB 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 008h, 06ah, 003h, 06ah, 002h, 066h ; 0x06e0
        DB 0ffh, 076h, 0f4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h ; 0x06f0
        DB 0ffh, 05fh, 020h, 083h, 0c4h, 00ch, 0ffh, 076h, 0f8h ; 0x0700
        CALL    FAR PTR @Op12_03a0$qnv                 ; 0x0709 9a +st3 -> (12,0x03a0) EMITTED
        DB 083h, 0c4h                                  ; 0x070e
        DB 002h, 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x0710
        DB 047h, 042h, 066h, 03bh, 046h, 00ah, 00fh, 085h, 080h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0720
        DB 02bh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah    ; 0x0730
        CALL    FAR PTR @Op5_07bc$qnv                  ; 0x0737 9a +st3 -> (5,0x07bc) EMITTED
        DB 083h, 0c4h, 006h                            ; 0x073c
        CALL    FAR PTR @Op5_0eb7$qnv                  ; 0x073f 9a +st3 -> (5,0x0eb7) EMITTED
        DB 0ebh, 03dh, 016h, 08dh, 046h, 00eh, 050h    ; 0x0744
        CALL    FAR PTR @Op35_173c$qnv                 ; 0x074b 9a +st3 -> (35,0x173c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0ffh, 076h, 00eh    ; 0x0750
        CALL    FAR PTR @Op5_0021$qnv                  ; 0x0757 9a +st3 -> (5,0x0021) EMITTED
        DB 083h, 0c4h, 004h, 03bh                      ; 0x075c
        DB 056h, 00ch, 075h, 01fh, 03bh, 046h, 00ah, 075h, 01ah, 06ah, 000h, 06ah, 003h, 066h, 06ah, 0ffh ; 0x0760
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 020h ; 0x0770
        DB 083h, 0c4h, 00ch                            ; 0x0780
        CALL    FAR PTR @Op35_1783$qnv                 ; 0x0783 9a +st3 -> (35,0x1783) EMITTED
        DB 00ah, 0c0h, 075h, 0bah, 0c4h, 05eh, 006h, 026h ; 0x0788
        DB 0ffh, 077h, 029h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0790
        CALL    FAR PTR @Op5_07bc$qnv                  ; 0x0799 9a +st3 -> (5,0x07bc) EMITTED
        DB 083h, 0c4h                                  ; 0x079e
        DB 006h, 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x07a0
        DB 047h, 046h, 066h, 03bh, 046h, 00ah, 00fh, 085h, 080h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x07b0
        DB 02fh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah    ; 0x07c0
        CALL    FAR PTR @Op5_07bc$qnv                  ; 0x07c7 9a +st3 -> (5,0x07bc) EMITTED
        DB 083h, 0c4h, 006h                            ; 0x07cc
        CALL    FAR PTR @Op5_0eb7$qnv                  ; 0x07cf 9a +st3 -> (5,0x0eb7) EMITTED
        DB 0ebh, 03dh, 016h, 08dh, 046h, 00eh, 050h    ; 0x07d4
        CALL    FAR PTR @Op35_173c$qnv                 ; 0x07db 9a +st3 -> (35,0x173c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0ffh, 076h, 00eh    ; 0x07e0
        CALL    FAR PTR @Op5_0021$qnv                  ; 0x07e7 9a +st3 -> (5,0x0021) EMITTED
        DB 083h, 0c4h, 004h, 03bh                      ; 0x07ec
        DB 056h, 00ch, 075h, 01fh, 03bh, 046h, 00ah, 075h, 01ah, 06ah, 000h, 06ah, 003h, 066h, 06ah, 001h ; 0x07f0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 020h ; 0x0800
        DB 083h, 0c4h, 00ch                            ; 0x0810
        CALL    FAR PTR @Op35_1783$qnv                 ; 0x0813 9a +st3 -> (35,0x1783) EMITTED
        DB 00ah, 0c0h, 075h, 0bah, 0c4h, 05eh, 006h, 026h ; 0x0818
        DB 0ffh, 077h, 02dh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0820
        CALL    FAR PTR @Op5_07bc$qnv                  ; 0x0829 9a +st3 -> (5,0x07bc) EMITTED
        DB 083h, 0c4h                                  ; 0x082e
        DB 006h, 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x0830
        DB 047h, 03ah, 066h, 03bh, 046h, 00ah, 00fh, 085h, 034h, 002h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h ; 0x0840
        DB 05eh, 006h, 026h, 0c4h, 05fh, 03eh, 066h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0850
        DB 05fh, 03eh, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x0860
        CALL    FAR PTR @Op31_3d62$qnv                 ; 0x086a 9a +st3 -> (31,0x3d62) EMITTED
        DB 083h                                        ; 0x086f
        DB 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 023h, 001h, 00fh, 085h, 0fdh, 000h, 08bh, 046h ; 0x0870
        DB 00eh, 03bh, 046h, 0f6h, 07dh, 07ah, 0ebh, 06dh, 016h, 08dh, 046h, 00eh, 050h ; 0x0880
        CALL    FAR PTR @Op35_173c$qnv                 ; 0x088d 9a +st3 -> (35,0x173c) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x0892
        DB 03eh, 066h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 03eh, 026h, 0ffh, 077h ; 0x08a0
        DB 016h, 026h, 0ffh, 077h, 014h                ; 0x08b0
        CALL    FAR PTR @Op31_3d62$qnv                 ; 0x08b5 9a +st3 -> (31,0x3d62) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 0ffh, 076h          ; 0x08ba
        DB 00eh                                        ; 0x08c0
        CALL    FAR PTR @Op5_0021$qnv                  ; 0x08c1 9a +st3 -> (5,0x0021) EMITTED
        DB 083h, 0c4h, 004h, 03bh, 056h, 00ch, 075h, 027h, 03bh, 046h ; 0x08c6
        DB 00ah, 075h, 022h, 08bh, 046h, 00eh, 03bh, 046h, 0f6h, 07dh, 01ah, 06ah, 000h, 06ah, 004h, 066h ; 0x08d0
        DB 06ah, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x08e0
        DB 05fh, 020h, 083h, 0c4h, 00ch                ; 0x08f0
        CALL    FAR PTR @Op35_1783$qnv                 ; 0x08f5 9a +st3 -> (35,0x1783) EMITTED
        DB 00ah, 0c0h, 075h, 08ah, 0ebh, 078h          ; 0x08fa
        DB 0ebh, 06dh, 016h, 08dh, 046h, 00eh, 050h    ; 0x0900
        CALL    FAR PTR @Op35_173c$qnv                 ; 0x0907 9a +st3 -> (35,0x173c) EMITTED
        DB 083h, 0c4h, 004h, 016h                      ; 0x090c
        DB 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 03eh, 066h, 026h, 0ffh, 077h, 018h ; 0x0910
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 03eh, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x0920
        CALL    FAR PTR @Op31_3d62$qnv                 ; 0x092f 9a +st3 -> (31,0x3d62) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 00eh    ; 0x0934
        CALL    FAR PTR @Op5_0021$qnv                  ; 0x093b 9a +st3 -> (5,0x0021) EMITTED
        DB 083h, 0c4h, 004h, 03bh, 056h, 00ch, 075h, 027h, 03bh, 046h, 00ah, 075h, 022h, 08bh, 046h, 00eh ; 0x0940
        DB 03bh, 046h, 0fah, 07eh, 01ah, 06ah, 000h, 06ah, 004h, 066h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh ; 0x0950
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 020h, 083h, 0c4h, 00ch ; 0x0960
        CALL    FAR PTR @Op35_1783$qnv                 ; 0x096f 9a +st3 -> (35,0x1783) EMITTED
        DB 00ah, 0c0h, 075h, 08ah, 0e9h, 0fah, 000h, 08bh, 046h, 010h, 03bh, 046h ; 0x0974
        DB 0f8h, 07dh, 07ah, 0ebh, 06dh, 016h, 08dh, 046h, 00eh, 050h ; 0x0980
        CALL    FAR PTR @Op35_173c$qnv                 ; 0x098a 9a +st3 -> (35,0x173c) EMITTED
        DB 083h                                        ; 0x098f
        DB 0c4h, 004h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 03eh, 066h, 026h ; 0x0990
        DB 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 03eh, 026h, 0ffh, 077h, 016h, 026h, 0ffh ; 0x09a0
        DB 077h, 014h                                  ; 0x09b0
        CALL    FAR PTR @Op31_3d62$qnv                 ; 0x09b2 9a +st3 -> (31,0x3d62) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 00eh    ; 0x09b7
        CALL    FAR PTR @Op5_0021$qnv                  ; 0x09be 9a +st3 -> (5,0x0021) EMITTED
        DB 083h, 0c4h, 004h, 03bh, 056h, 00ch, 075h, 027h, 03bh, 046h, 00ah, 075h, 022h ; 0x09c3
        DB 08bh, 046h, 010h, 03bh, 046h, 0f8h, 07dh, 01ah, 06ah, 000h, 06ah, 004h, 066h, 06ah, 0ffh, 0ffh ; 0x09d0
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 020h, 083h ; 0x09e0
        DB 0c4h, 00ch                                  ; 0x09f0
        CALL    FAR PTR @Op35_1783$qnv                 ; 0x09f2 9a +st3 -> (35,0x1783) EMITTED
        DB 00ah, 0c0h, 075h, 08ah, 0ebh, 078h, 0ebh, 06dh, 016h ; 0x09f7
        DB 08dh, 046h, 00eh, 050h                      ; 0x0a00
        CALL    FAR PTR @Op35_173c$qnv                 ; 0x0a04 9a +st3 -> (35,0x173c) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0f6h    ; 0x0a09
        DB 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 03eh, 066h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h ; 0x0a10
        DB 026h, 0c4h, 05fh, 03eh, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x0a20
        CALL    FAR PTR @Op31_3d62$qnv                 ; 0x0a2c 9a +st3 -> (31,0x3d62) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 00eh    ; 0x0a31
        CALL    FAR PTR @Op5_0021$qnv                  ; 0x0a38 9a +st3 -> (5,0x0021) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x0a3d
        DB 03bh, 056h, 00ch, 075h, 027h, 03bh, 046h, 00ah, 075h, 022h, 08bh, 046h, 010h, 03bh, 046h, 0fch ; 0x0a40
        DB 07eh, 01ah, 06ah, 000h, 06ah, 004h, 066h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; 0x0a50
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 020h, 083h, 0c4h, 00ch ; 0x0a60
        CALL    FAR PTR @Op35_1783$qnv                 ; 0x0a6c 9a +st3 -> (35,0x1783) EMITTED
        DB 00ah, 0c0h, 075h, 08ah, 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h ; 0x0a71
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0a80
FN0a87:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0a87
        DB 0d8h, 033h, 0c0h                            ; 0x0a90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a93 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0a98
FN0a9c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0a9c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0aa0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0aa8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h                            ; 0x0aad
        DB 066h, 026h, 00fh, 0bfh, 047h, 04ah, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 007h, 0c4h, 05eh, 006h ; 0x0ab0
        DB 066h, 026h, 00fh, 0bfh, 047h, 04ch, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 007h, 01fh, 05dh, 04dh ; 0x0ac0
        DB 0cbh                                        ; 0x0ad0
FN0ad1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0ad1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0add 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 04ah, 066h, 03bh, 046h, 00ah, 07eh ; 0x0ae2
        DB 00dh, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 04ah, 066h, 089h, 046h, 00ah, 0c4h, 05eh ; 0x0af0
        DB 006h, 066h, 026h, 00fh, 0bfh, 047h, 04ch, 066h, 03bh, 046h, 00ah, 07dh, 00dh, 0c4h, 05eh, 006h ; 0x0b00
        DB 066h, 026h, 00fh, 0bfh, 047h, 04ch, 066h, 089h, 046h, 00ah, 0c4h, 05eh, 006h, 026h, 083h, 07fh ; 0x0b10
        DB 023h, 001h, 075h, 010h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 03eh, 026h, 0ffh ; 0x0b20
        DB 077h, 01ah, 0ebh, 00eh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 03eh, 026h, 0ffh, 077h, 018h, 0ffh ; 0x0b30
        DB 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 040h, 026h, 0ffh, 077h, 03eh ; 0x0b40
        CALL    FAR PTR @Op5_08e4$qnv                  ; 0x0b4d 9a +st3 -> (5,0x08e4) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x0b52
FN0b59:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0b59
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0b60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b65 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh          ; 0x0b6a
        DB 023h, 001h, 075h, 00dh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 03eh, 026h, 08bh, 047h, 018h, 0ebh ; 0x0b70
        DB 00bh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 03eh, 026h, 08bh, 047h, 01ah, 099h, 01fh, 05dh, 04dh ; 0x0b80
        DB 0cbh                                        ; 0x0b90
FN0b91:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0b91
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b9d 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 006h, 005h, 032h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 00ch, 0ffh ; 0x0ba2
        DB 076h, 00ah, 0b9h, 008h, 000h                ; 0x0bb0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0bb5 9a +st3 -> (1,0x480f) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0bba
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 070h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh ; 0x0bc0
        DB 0cbh                                        ; 0x0bd0
FN0bd1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0bd1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0bdd 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h, 006h, 005h, 032h, 000h, 0ffh, 076h ; 0x0be2
        DB 008h, 050h, 0b9h, 008h, 000h                ; 0x0bf0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0bf5 9a +st3 -> (1,0x480f) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0bfa
FN0bfe:
        DB 08ch, 0d0h                                  ; 0x0bfe
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0c00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c0a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x0c0f
        DB 05eh, 006h, 026h, 080h, 07fh, 031h, 000h, 074h, 068h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 025h ; 0x0c10
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 03ch, 026h, 0ffh, 077h, 03ah ; 0x0c20
        CALL    FAR PTR @Op5_07bc$qnv                  ; 0x0c2b 9a +st3 -> (5,0x07bc) EMITTED
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 027h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0c30
        DB 040h, 026h, 0ffh, 077h, 03eh                ; 0x0c40
        CALL    FAR PTR @Op5_07bc$qnv                  ; 0x0c45 9a +st3 -> (5,0x07bc) EMITTED
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 006h          ; 0x0c4a
        DB 026h, 0ffh, 077h, 029h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 044h, 026h, 0ffh, 077h, 042h ; 0x0c50
        CALL    FAR PTR @Op5_07bc$qnv                  ; 0x0c5f 9a +st3 -> (5,0x07bc) EMITTED
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02dh, 0c4h, 05eh ; 0x0c64
        DB 006h, 026h, 0ffh, 077h, 048h, 026h, 0ffh, 077h, 046h ; 0x0c70
        CALL    FAR PTR @Op5_07bc$qnv                  ; 0x0c79 9a +st3 -> (5,0x07bc) EMITTED
        DB 083h, 0c4h                                  ; 0x0c7e
        DB 006h, 01fh, 05dh, 04dh, 0cbh                ; 0x0c80
FN0c85:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0c85
        DB 0c0h                                        ; 0x0c90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c91 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 031h, 000h, 074h, 054h ; 0x0c96
        DB 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 03ch, 026h, 0ffh, 077h, 03ah ; 0x0ca0
        CALL    FAR PTR @Op5_07bc$qnv                  ; 0x0cad 9a +st3 -> (5,0x07bc) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 040h, 026h, 0ffh ; 0x0cb2
        DB 077h, 03eh                                  ; 0x0cc0
        CALL    FAR PTR @Op5_07bc$qnv                  ; 0x0cc2 9a +st3 -> (5,0x07bc) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 001h, 0c4h, 05eh, 006h, 026h ; 0x0cc7
        DB 0ffh, 077h, 044h, 026h, 0ffh, 077h, 042h    ; 0x0cd0
        CALL    FAR PTR @Op5_07bc$qnv                  ; 0x0cd7 9a +st3 -> (5,0x07bc) EMITTED
        DB 083h, 0c4h, 006h, 06ah                      ; 0x0cdc
        DB 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 048h, 026h, 0ffh, 077h, 046h ; 0x0ce0
        CALL    FAR PTR @Op5_07bc$qnv                  ; 0x0cec 9a +st3 -> (5,0x07bc) EMITTED
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh    ; 0x0cf1

SEG11C  ENDS
        END
