; U0627D23.ASM - UNLOCK.EXE ord-3 cell [0x0627,0x0d23) (1788 B of 11255; seg 3 gid 0x1010, module_utility (api band)).
; NEAR TWIN (re-measured this round, the exe_twin.py law): equal len 11,255; fixup tables IDENTICAL (359/359); data differs at 124 B in 37 clusters of the per-binary DGROUP-immediate class (
;         [0x0074,0x0076) [0x0081,0x0087) [0x00aa,0x00b8) [0x00c1,0x00c7)
;         [0x00de,0x00e0) [0x00fa,0x00fc) [0x0116,0x0118) [0x0125,0x0127)
;         [0x036a,0x036c) [0x1060,0x106a) [0x110e,0x1110) [0x1125,0x1127)
;         [0x2476,0x2478) [0x2487,0x2489) [0x250f,0x2518) [0x25a4,0x25a6)
;         [0x2601,0x2617) [0x261f,0x262d) [0x2635,0x2637) [0x2646,0x2648)
;         [0x2657,0x2659) [0x2693,0x26b7) [0x26bf,0x26c1) [0x2924,0x2926)
;         [0x2946,0x2948) [0x2971,0x2973) [0x299c,0x299e) [0x2a3a,0x2a42)
;         [0x2a76,0x2a7e) [0x2aa3,0x2aa5) [0x2abf,0x2ac1) [0x2afb,0x2afd)
;         [0x2b37,0x2b4f) [0x2b8d,0x2b8f) [0x2b97,0x2b99) [0x2bd0,0x2bd2)
;         [0x2be1,0x2be3)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 54 fns (1E-class) 5,558 B + 34 runs 5,697 B = 11,255 checksum-true (both binaries, identical span tables); 359 fixups by-tgt 1:70 21:1 3:4 IMP:284; by-stype st2 2 / st3 309 / st5 48; 309 far-call sites.; 284 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 855edb41590012b6ab6723076f92bc15 fixups 43 span 1788 B
; DEBT CLASSES: st3 -> (1,*) CRT x70, (21,*) x1, (IMP,*) x238 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no publics this round); IMP:x284 -> @OpIMP umbrellas (IMPORT#0/#1/#2/#3 band, 4 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x48 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w5): TASM /ml /t; SEG03C group in both EXE RSPs target-offset order (this chain slots between the shrunk S43PA2 pad (now SEG02C only) and the new S43PA2B pad (SEG04C..SEG06C); DEF ordinal 3 by first appearance); BYTE SEGDEF at the 0x0627 start; mints 0 (zero standing scaffolds - zero publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w5, org run 20261024-0800, lane ExeW5. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

SEG03C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG03C

FN0627:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0627
        DB 0d8h, 0b8h, 008h, 000h                      ; 0x0630
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0634 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 0c7h, 046h    ; 0x0639
        DB 0fah, 000h, 000h, 0c7h, 046h, 0f8h, 000h, 000h, 0c7h, 046h, 0f6h, 000h, 000h, 057h ; 0x0640
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x064e 9a +st3 -> IMPORT#1:52 EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 00bh, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh ; 0x0653
        DB 01fh, 05dh, 04dh, 0cbh, 083h, 07eh, 012h, 000h, 074h, 022h, 056h, 0ffh, 076h, 012h, 06ah, 001h ; 0x0660
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0670 9a +st3 -> IMPORT#3:282 EMITTED
        DB 089h, 046h, 0fah, 057h, 0ffh, 076h, 012h, 06ah, 001h ; 0x0675
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x067e 9a +st3 -> IMPORT#3:282 EMITTED
        DB 089h, 046h, 0f8h, 057h                      ; 0x0683
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0687 9a +st3 -> IMPORT#3:283 EMITTED
        DB 056h, 0ffh, 076h, 00ch                      ; 0x068c
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0690 9a +st3 -> IMPORT#1:45 EMITTED
        DB 089h, 046h, 0fch, 057h, 06ah, 003h          ; 0x0695
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x069b 9a +st3 -> IMPORT#1:7 EMITTED
        DB 0c4h, 05eh, 008h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 008h, 026h, 02bh, 007h, 0c4h, 05eh, 00eh ; 0x06a0
        DB 026h, 08bh, 057h, 004h, 0c4h, 05eh, 00eh, 026h, 02bh, 017h, 03bh, 0c2h, 075h, 066h, 0c4h, 05eh ; 0x06b0
        DB 008h, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 008h, 026h, 02bh, 047h, 002h, 0c4h, 05eh, 00eh, 026h ; 0x06c0
        DB 08bh, 057h, 006h, 0c4h, 05eh, 00eh, 026h, 02bh, 057h, 002h, 03bh, 0c2h, 075h, 046h, 057h, 0c4h ; 0x06d0
        DB 05eh, 008h, 026h, 0ffh, 037h, 0c4h, 05eh, 008h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 008h, 026h ; 0x06e0
        DB 08bh, 047h, 004h, 0c4h, 05eh, 008h, 026h, 02bh, 007h, 050h, 0c4h, 05eh, 008h, 026h, 08bh, 047h ; 0x06f0
        DB 006h, 0c4h, 05eh, 008h, 026h, 02bh, 047h, 002h, 050h, 056h, 0c4h, 05eh, 00eh, 026h, 0ffh, 037h ; 0x0700
        DB 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 002h, 066h, 068h, 020h, 000h, 0cch, 000h ; 0x0710
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x071d 9a +st3 -> IMPORT#1:34 EMITTED
        DB 0ebh, 061h, 057h, 0c4h, 05eh, 008h, 026h, 0ffh, 037h, 0c4h, 05eh, 008h, 026h, 0ffh ; 0x0722
        DB 077h, 002h, 0c4h, 05eh, 008h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 008h, 026h, 02bh, 007h, 050h ; 0x0730
        DB 0c4h, 05eh, 008h, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 008h, 026h, 02bh, 047h, 002h, 050h, 056h ; 0x0740
        DB 0c4h, 05eh, 00eh, 026h, 0ffh, 037h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 00eh ; 0x0750
        DB 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00eh, 026h, 02bh, 007h, 050h, 0c4h, 05eh, 00eh, 026h, 08bh ; 0x0760
        DB 047h, 006h, 0c4h, 05eh, 00eh, 026h, 02bh, 047h, 002h, 050h, 066h, 068h, 020h, 000h, 0cch, 000h ; 0x0770
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0780 9a +st3 -> IMPORT#1:35 EMITTED
        DB 089h, 046h, 0f6h, 056h, 0ffh, 076h, 0fch    ; 0x0785
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x078c 9a +st3 -> IMPORT#1:45 EMITTED
        DB 083h, 07eh, 0fah, 000h, 074h, 00bh, 056h, 0ffh, 076h, 0fah, 06ah, 000h ; 0x0791
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x079d 9a +st3 -> IMPORT#3:282 EMITTED
        DB 083h, 07eh, 0f8h, 000h, 074h, 00bh, 057h, 0ffh, 076h, 0f8h, 06ah, 000h ; 0x07a2
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x07ae 9a +st3 -> IMPORT#3:282 EMITTED
        DB 056h                                        ; 0x07b3
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x07b4 9a +st3 -> IMPORT#1:68 EMITTED
        DB 08bh, 046h, 0f6h, 05fh, 05eh, 08dh, 066h    ; 0x07b9
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x07c0
FN07c5:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x07c5
        DB 036h, 000h                                  ; 0x07d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07d2 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 083h, 07eh, 00eh, 001h, 077h, 007h, 0c7h ; 0x07d7
        DB 046h, 00eh, 001h, 000h, 0ebh, 027h, 083h, 07eh, 00eh, 004h, 077h, 002h, 0ebh, 01ah, 083h, 07eh ; 0x07e0
        DB 00eh, 008h, 077h, 007h, 0c7h, 046h, 00eh, 008h, 000h, 0ebh, 012h, 083h, 07eh, 00eh, 018h, 077h ; 0x07f0
        DB 007h, 0c7h, 046h, 00eh, 018h, 000h, 0ebh, 005h, 0c7h, 046h, 00eh, 004h, 000h, 066h, 0c7h, 046h ; 0x0800
        DB 0c8h, 028h, 000h, 000h, 000h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0cch, 066h, 08bh, 046h ; 0x0810
        DB 00ah, 066h, 089h, 046h, 0d0h, 0c7h, 046h, 0d4h, 001h, 000h, 08bh, 046h, 00eh, 089h, 046h, 0d6h ; 0x0820
        DB 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0dch, 000h, 000h, 000h, 000h ; 0x0830
        DB 066h, 0c7h, 046h, 0e0h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0e4h, 000h, 000h, 000h, 000h ; 0x0840
        DB 066h, 0c7h, 046h, 0e8h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0ech, 000h, 000h, 000h, 000h ; 0x0850; e8 -> 0x0856 intra-cell
        DB 066h, 00fh, 0b7h, 046h, 00eh, 066h, 00fh, 0afh, 046h, 006h, 066h, 083h, 0c0h, 01fh, 066h, 0c1h ; 0x0860
        DB 0e8h, 005h, 066h, 0c1h, 0e0h, 002h, 066h, 089h, 046h, 0f0h, 016h, 08dh, 046h, 0c8h, 050h, 090h ; 0x0870; e8 -> 0x6e78 cross-cell
        DB 00eh, 0e8h, 03dh, 001h, 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 066h, 003h, 046h, 0c8h, 066h ; 0x0880; e8 -> 0x09c1 intra-cell
        DB 08bh, 056h, 0f0h, 066h, 00fh, 0afh, 056h, 00ah, 066h, 003h, 0c2h, 066h, 089h, 046h, 0f6h, 06ah ; 0x0890
        DB 042h, 066h, 0ffh, 076h, 0f6h                ; 0x08a0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x08a5 9a +st3 -> IMPORT#2:15 EMITTED
        DB 089h, 046h, 0f4h, 083h, 07eh, 0f4h          ; 0x08aa
        DB 000h, 075h, 00bh, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h ; 0x08b0
        DB 0f4h                                        ; 0x08c0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x08c1 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 08dh, 076h, 0c8h, 08ch ; 0x08c6
        DB 0d0h, 0c4h, 07eh, 0fah, 01eh, 08eh, 0d8h, 0fch, 0b9h, 014h, 000h, 0f3h, 0a5h, 01fh, 0ffh, 076h ; 0x08d0
        DB 0f4h                                        ; 0x08e0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x08e1 9a +st3 -> IMPORT#2:19 EMITTED
        DB 08bh, 046h, 0f4h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x08e6
        DB 04dh, 0cbh                                  ; 0x08f0
FN08f2:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x08f2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08fe 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0b3h, 000h, 083h, 0c4h ; 0x0903; e8 -> 0x09c1 intra-cell
        DB 004h, 0c4h, 05eh, 006h, 08bh, 056h, 008h, 08bh, 04eh, 006h, 026h, 003h, 00fh, 003h, 0c1h, 01fh ; 0x0910
        DB 05dh, 04dh, 0cbh                            ; 0x0920
FN0923:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0923
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0930 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h ; 0x0935
        DB 006h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 03fh, 028h, 075h, 014h, 0c4h ; 0x0940
        DB 05eh, 0fah, 026h, 08bh, 057h, 006h, 026h, 08bh, 047h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0950
        DB 0cbh, 0ebh, 008h, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 004h, 099h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0960
        DB 04dh, 0cbh                                  ; 0x0970
FN0972:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0972
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x097f 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 006h ; 0x0984
        DB 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 03fh, 028h, 075h, 014h, 0c4h, 05eh ; 0x0990
        DB 0fah, 026h, 08bh, 057h, 00ah, 026h, 08bh, 047h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x09a0
        DB 0ebh, 008h, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 006h, 099h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x09b0
        DB 0cbh                                        ; 0x09c0
FN09c1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x09c1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09cd 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 03fh, 028h, 075h, 017h, 0ffh, 076h, 008h, 0ffh ; 0x09d2
        DB 076h, 006h, 090h, 00eh, 0e8h, 026h, 000h, 083h, 0c4h, 004h, 0c1h, 0e0h, 002h, 01fh, 05dh, 04dh ; 0x09e0; e8 -> 0x0a0d intra-cell
        DB 0cbh, 0ebh, 016h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 00fh, 000h, 083h, 0c4h ; 0x09f0; e8 -> 0x0a0d intra-cell
        DB 004h, 08bh, 0d0h, 003h, 0d2h, 003h, 0d0h, 08bh, 0c2h, 01fh, 05dh, 04dh, 0cbh ; 0x0a00
FN0a0d:
        DB 08ch, 0d0h, 090h                            ; 0x0a0d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0a10
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a1a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x0a1f
        DB 05eh, 006h, 066h, 026h, 083h, 03fh, 028h, 075h, 01dh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x0a20
        DB 020h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00ah, 08bh, 046h, 0fah, 08dh ; 0x0a30
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 03fh, 028h, 075h, 009h ; 0x0a40
        DB 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00eh, 0ebh, 007h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00ah ; 0x0a50
        DB 08bh, 0c2h, 03dh, 001h, 000h, 074h, 00ch, 03dh, 004h, 000h, 074h, 011h, 03dh, 008h, 000h, 074h ; 0x0a60
        DB 016h, 0ebh, 01eh, 0b8h, 002h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 010h, 000h ; 0x0a70
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 000h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0a80
        DB 0cbh, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0a90
FN0a9a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0a9a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 016h, 000h    ; 0x0aa0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0aa7 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c7h, 046h                      ; 0x0aac
        DB 0f8h, 000h, 000h, 083h, 07eh, 006h, 000h, 075h, 003h, 0e9h, 078h, 001h, 0ffh, 076h, 006h ; 0x0ab0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0abf 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0f4h, 089h, 046h, 0f2h, 066h, 08bh, 046h, 0f2h, 066h, 089h ; 0x0ac4
        DB 046h, 0eeh, 066h, 08bh, 046h, 0f2h, 066h, 089h, 046h, 0eah, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x0ad0
        DB 00eh, 0e8h, 029h, 0ffh, 083h, 0c4h, 004h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f2h, 066h, 026h, 083h ; 0x0ae0; e8 -> 0x0a0d intra-cell
        DB 03fh, 028h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 089h, 046h, 0e8h, 083h, 07eh ; 0x0af0; e8 -> 0x8983 cross-cell
        DB 0f6h, 000h, 00fh, 084h, 039h, 001h, 06ah, 042h, 08bh, 046h, 0f6h, 0c1h, 0e0h, 002h, 005h, 008h ; 0x0b00
        DB 000h, 066h, 00fh, 0b7h, 0c0h, 066h, 050h    ; 0x0b10
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0b17 9a +st3 -> IMPORT#2:15 EMITTED
        DB 08bh, 0f8h, 00bh, 0ffh                      ; 0x0b1c
        DB 075h, 013h, 0ffh, 076h, 006h                ; 0x0b20
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0b25 9a +st3 -> IMPORT#2:19 EMITTED
        DB 033h, 0c0h, 05fh, 05eh, 08dh, 066h          ; 0x0b2a
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 057h          ; 0x0b30
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0b36 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0fch, 089h, 046h                ; 0x0b3b
        DB 0fah, 0c4h, 05eh, 0fah, 026h, 0c7h, 007h, 000h, 003h, 0c4h, 05eh, 0fah, 08bh, 046h, 0f6h, 026h ; 0x0b40
        DB 089h, 047h, 002h, 033h, 0f6h, 0e9h, 0b5h, 000h, 083h, 07eh, 0e8h, 000h, 074h, 048h, 08bh, 0c6h ; 0x0b50; e8 -> 0x7f5d cross-cell
        DB 0c1h, 0e0h, 002h, 0c4h, 05eh, 0eeh, 003h, 0d8h, 026h, 08ah, 047h, 02ah, 08bh, 0d6h, 0c1h, 0e2h ; 0x0b60
        DB 002h, 0c4h, 05eh, 0fah, 003h, 0dah, 026h, 088h, 047h, 004h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h ; 0x0b70
        DB 05eh, 0eeh, 003h, 0d8h, 026h, 08ah, 047h, 029h, 08bh, 0d6h, 0c1h, 0e2h, 002h, 0c4h, 05eh, 0fah ; 0x0b80
        DB 003h, 0dah, 026h, 088h, 047h, 005h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 0eeh, 003h, 0d8h ; 0x0b90
        DB 026h, 08ah, 047h, 028h, 0ebh, 049h, 08bh, 0c6h, 003h, 0c0h, 003h, 0c6h, 0c4h, 05eh, 0eah, 003h ; 0x0ba0
        DB 0d8h, 026h, 08ah, 047h, 00eh, 08bh, 0d6h, 0c1h, 0e2h, 002h, 0c4h, 05eh, 0fah, 003h, 0dah, 026h ; 0x0bb0
        DB 088h, 047h, 004h, 08bh, 0c6h, 003h, 0c0h, 003h, 0c6h, 0c4h, 05eh, 0eah, 003h, 0d8h, 026h, 08ah ; 0x0bc0
        DB 047h, 00dh, 08bh, 0d6h, 0c1h, 0e2h, 002h, 0c4h, 05eh, 0fah, 003h, 0dah, 026h, 088h, 047h, 005h ; 0x0bd0
        DB 08bh, 0c6h, 003h, 0c0h, 003h, 0c6h, 0c4h, 05eh, 0eah, 003h, 0d8h, 026h, 08ah, 047h, 00ch, 08bh ; 0x0be0
        DB 0d6h, 0c1h, 0e2h, 002h, 0c4h, 05eh, 0fah, 003h, 0dah, 026h, 088h, 047h, 006h, 08bh, 0c6h, 0c1h ; 0x0bf0
        DB 0e0h, 002h, 0c4h, 05eh, 0fah, 003h, 0d8h, 026h, 0c6h, 047h, 007h, 000h, 046h, 03bh, 076h, 0f6h ; 0x0c00
        DB 00fh, 08ch, 044h, 0ffh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0c10
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0c1a 9a +st3 -> IMPORT#1:360 EMITTED
        DB 089h                                        ; 0x0c1f
        DB 046h, 0f8h, 083h, 07eh, 0f8h, 000h, 075h, 017h, 057h ; 0x0c20
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0c29 9a +st3 -> IMPORT#2:19 EMITTED
        DB 057h                                        ; 0x0c2e
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0c2f 9a +st3 -> IMPORT#2:17 EMITTED
        DB 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 057h ; 0x0c34
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0c40 9a +st3 -> IMPORT#2:19 EMITTED
        DB 057h                                        ; 0x0c45
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0c46 9a +st3 -> IMPORT#2:17 EMITTED
        DB 0ffh, 076h, 006h                            ; 0x0c4b
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0c4e 9a +st3 -> IMPORT#2:19 EMITTED
        DB 08bh, 046h, 0f8h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0c53
FN0c5f:
        DB 08ch                                        ; 0x0c5f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x0c60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c6c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 0c7h, 046h, 0f2h, 000h, 000h, 00bh, 0ffh, 075h, 002h, 0ebh ; 0x0c71
        DB 032h, 057h                                  ; 0x0c80
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0c82 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 0fch ; 0x0c87
        DB 0ffh, 076h, 0fah, 00eh, 0e8h, 05bh, 0fch, 083h, 0c4h, 004h, 089h, 056h, 0f8h, 089h, 046h, 0f6h ; 0x0c90; e8 -> 0x08f2 intra-cell
        DB 06ah, 000h                                  ; 0x0ca0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0ca2 9a +st3 -> IMPORT#3:66 EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 011h, 057h    ; 0x0ca7
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0cae 9a +st3 -> IMPORT#2:19 EMITTED
        DB 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 083h, 07eh ; 0x0cb3
        DB 008h, 000h, 074h, 00eh, 056h, 0ffh, 076h, 008h, 06ah, 000h ; 0x0cc0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0cca 9a +st3 -> IMPORT#3:282 EMITTED
        DB 089h                                        ; 0x0ccf
        DB 046h, 0f2h, 056h                            ; 0x0cd0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0cd3 9a +st3 -> IMPORT#3:283 EMITTED
        DB 056h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 066h ; 0x0cd8
        DB 06ah, 004h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 06ah, 000h ; 0x0ce0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0cf0 9a +st3 -> IMPORT#1:442 EMITTED
        DB 089h, 046h, 0f4h, 083h, 07eh, 0f2h, 000h, 074h, 00bh, 056h, 0ffh ; 0x0cf5
        DB 076h, 0f2h, 06ah, 000h                      ; 0x0d00
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0d04 9a +st3 -> IMPORT#3:282 EMITTED
        DB 06ah, 000h, 056h                            ; 0x0d09
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0d0c 9a +st3 -> IMPORT#3:68 EMITTED
        DB 057h                                        ; 0x0d11
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0d12 9a +st3 -> IMPORT#2:19 EMITTED
        DB 08bh, 046h, 0f4h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0d17
        DB 05dh, 04dh, 0cbh                            ; 0x0d20

SEG03C  ENDS
        END
