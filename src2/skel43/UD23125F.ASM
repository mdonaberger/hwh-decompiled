; UD23125F.ASM - UNLOCK.EXE ord-3 cell [0x0d23,0x125f) (1340 B of 11255; seg 3 gid 0x1010, module_utility (api band)).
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
; zone md5 328feaa020d7da60a52038c22a0c9677 fixups 52 span 1340 B
; DEBT CLASSES: st3 -> (1,*) CRT x70, (21,*) x1, (IMP,*) x238 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no publics this round); IMP:x284 -> @OpIMP umbrellas (IMPORT#0/#1/#2/#3 band, 4 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x48 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w5): TASM /ml /t; SEG03C group in both EXE RSPs target-offset order (this chain slots between the shrunk S43PA2 pad (now SEG02C only) and the new S43PA2B pad (SEG04C..SEG06C); DEF ordinal 3 by first appearance); BYTE SEGDEF at the 0x0d23 start; mints 0 (zero standing scaffolds - zero publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w5, org run 20261024-0800, lane ExeW5. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op1_48ac$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op3_0d23$qnv
        PUBLIC  @Op3_107a$qnv

SEG03C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG03C

FN0d23:
@Op3_0d23$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 046h, 000h ; 0x0d23
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d30 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 083h, 07eh, 006h, 000h, 075h, 003h, 0e9h, 096h, 002h ; 0x0d35
        DB 0ffh, 076h, 006h, 06ah, 00eh, 016h, 08dh, 046h, 0e0h, 050h ; 0x0d40
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0d4a 9a +st3 -> IMPORT#1:82 EMITTED
        DB 00bh                                        ; 0x0d4f
        DB 0c0h, 075h, 003h, 0e9h, 080h, 002h, 083h, 07eh, 008h, 000h, 075h, 00ah, 06ah, 00fh ; 0x0d50
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0d5e 9a +st3 -> IMPORT#1:87 EMITTED
        DB 089h, 046h, 008h, 08ah, 046h, 0e8h, 0b4h, 000h, 08ah, 056h, 0e9h, 0b6h, 000h ; 0x0d63; e8 -> 0x0e1f intra-cell
        DB 0f7h, 0eah, 089h, 046h, 0eeh, 083h, 07eh, 0eeh, 001h, 077h, 007h, 0c7h, 046h, 0eeh, 001h, 000h ; 0x0d70
        DB 0ebh, 01fh, 083h, 07eh, 0eeh, 004h, 077h, 007h, 0c7h, 046h, 0eeh, 004h, 000h, 0ebh, 012h, 083h ; 0x0d80
        DB 07eh, 0eeh, 008h, 077h, 007h, 0c7h, 046h, 0eeh, 008h, 000h, 0ebh, 005h, 0c7h, 046h, 0eeh, 018h ; 0x0d90
        DB 000h, 066h, 0c7h, 046h, 0b8h, 028h, 000h, 000h, 000h, 066h, 00fh, 0bfh, 046h, 0e2h, 066h, 089h ; 0x0da0
        DB 046h, 0bch, 066h, 00fh, 0bfh, 046h, 0e4h, 066h, 089h, 046h, 0c0h, 0c7h, 046h, 0c4h, 001h, 000h ; 0x0db0
        DB 08bh, 046h, 0eeh, 089h, 046h, 0c6h, 066h, 0c7h, 046h, 0c8h, 000h, 000h, 000h, 000h, 066h, 0c7h ; 0x0dc0
        DB 046h, 0cch, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0d0h, 000h, 000h, 000h, 000h, 066h, 0c7h ; 0x0dd0
        DB 046h, 0d4h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h, 066h, 0c7h ; 0x0de0
        DB 046h, 0dch, 000h, 000h, 000h, 000h, 016h, 08dh, 046h, 0b8h, 050h, 00eh, 0e8h, 0c2h, 0fbh, 083h ; 0x0df0; e8 -> 0x09c1 cross-cell
        DB 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 066h, 003h, 046h, 0b8h, 066h, 089h, 046h, 0f6h, 06ah, 000h ; 0x0e00
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0e10 9a +st3 -> IMPORT#3:66 EMITTED
        DB 089h, 046h, 0f0h, 0ffh, 076h, 0f0h, 0ffh, 076h, 008h, 06ah, 000h ; 0x0e15
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0e20 9a +st3 -> IMPORT#3:282 EMITTED
        DB 089h, 046h, 008h, 0ffh, 076h, 0f0h          ; 0x0e25
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0e2b 9a +st3 -> IMPORT#3:283 EMITTED
        DB 06ah, 042h, 066h, 0ffh, 076h, 0f6h          ; 0x0e30
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0e36 9a +st3 -> IMPORT#2:15 EMITTED
        DB 089h, 046h, 0f4h, 083h, 07eh                ; 0x0e3b
        DB 0f4h, 000h, 075h, 02ah, 0ffh, 076h, 0f0h, 0ffh, 076h, 008h, 06ah, 001h ; 0x0e40
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0e4c 9a +st3 -> IMPORT#3:282 EMITTED
        DB 0ffh, 076h, 0f0h                            ; 0x0e51
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0e54 9a +st3 -> IMPORT#3:283 EMITTED
        DB 06ah, 000h, 0ffh, 076h, 0f0h                ; 0x0e59
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0e5e 9a +st3 -> IMPORT#3:68 EMITTED
        DB 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h ; 0x0e63
        DB 0f4h                                        ; 0x0e70
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0e71 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 08dh, 076h, 0b8h, 08ch ; 0x0e76
        DB 0d0h, 0c4h, 07eh, 0fah, 01eh, 08eh, 0d8h, 0fch, 0b9h, 014h, 000h, 0f3h, 0a5h, 01fh, 0ffh, 076h ; 0x0e80
        DB 0f0h, 0ffh, 076h, 006h, 06ah, 000h, 0ffh, 076h, 0c0h, 066h, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh ; 0x0e90
        DB 076h, 0fah, 06ah, 000h                      ; 0x0ea0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0ea4 9a +st3 -> IMPORT#1:441 EMITTED
        DB 08dh, 046h, 0b8h, 016h, 050h, 0ffh, 076h    ; 0x0ea9
        DB 0fch, 0ffh, 076h, 0fah, 0b9h, 028h, 000h    ; 0x0eb0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0eb7 9a +st3 -> (1,0x480f) EMITTED
        DB 0ffh, 076h, 0f4h                            ; 0x0ebc
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0ebf 9a +st3 -> IMPORT#2:19 EMITTED
        DB 066h, 083h, 07eh, 0cch, 000h, 075h, 027h, 066h, 00fh, 0bfh, 046h, 0e2h ; 0x0ec4
        DB 066h, 00fh, 0b7h, 056h, 0eeh, 066h, 00fh, 0afh, 0c2h, 066h, 083h, 0c0h, 01fh, 066h, 0c1h, 0e8h ; 0x0ed0; e8 -> 0x74e7 cross-cell
        DB 005h, 066h, 0c1h, 0e0h, 002h, 066h, 00fh, 0bfh, 056h, 0e4h, 066h, 00fh, 0afh, 0c2h, 066h, 089h ; 0x0ee0
        DB 046h, 0cch, 016h, 08dh, 046h, 0b8h, 050h, 00eh, 0e8h, 0c6h, 0fah, 083h, 0c4h, 004h, 066h, 00fh ; 0x0ef0; e8 -> 0x09c1 cross-cell
        DB 0b7h, 0c0h, 066h, 003h, 046h, 0b8h, 066h, 003h, 046h, 0cch, 066h, 089h, 046h, 0f6h, 0ffh, 076h ; 0x0f00
        DB 0f4h, 066h, 0ffh, 076h, 0f6h, 06ah, 000h    ; 0x0f10
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0f17 9a +st3 -> IMPORT#2:16 EMITTED
        DB 089h, 046h, 0f2h, 083h                      ; 0x0f1c
        DB 07eh, 0f2h, 000h, 074h, 008h, 08bh, 046h, 0f2h, 089h, 046h, 0f4h, 0ebh, 037h, 0ffh, 076h, 0f4h ; 0x0f20
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0f30 9a +st3 -> IMPORT#2:17 EMITTED
        DB 0c7h, 046h, 0f4h, 000h, 000h, 0ffh, 076h, 0f0h, 0ffh, 076h, 008h ; 0x0f35
        DB 06ah, 001h                                  ; 0x0f40
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0f42 9a +st3 -> IMPORT#3:282 EMITTED
        DB 0ffh, 076h, 0f0h                            ; 0x0f47
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0f4a 9a +st3 -> IMPORT#3:283 EMITTED
        DB 06ah                                        ; 0x0f4f
        DB 000h, 0ffh, 076h, 0f0h                      ; 0x0f50
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0f54 9a +st3 -> IMPORT#3:68 EMITTED
        DB 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh    ; 0x0f59
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h, 0f4h    ; 0x0f60
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0f67 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0fch, 089h                      ; 0x0f6c
        DB 046h, 0fah, 0ffh, 076h, 0f0h, 0ffh, 076h, 006h, 06ah, 000h, 0ffh, 076h, 0c0h, 0ffh, 076h, 0fch ; 0x0f70
        DB 0ffh, 076h, 0fah, 00eh, 0e8h, 03ah, 0fah, 083h, 0c4h, 004h, 0c4h, 05eh, 0fah, 08bh, 056h, 0fah ; 0x0f80; e8 -> 0x09c1 cross-cell
        DB 026h, 003h, 017h, 003h, 0c2h, 0ffh, 076h, 0fch, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 06ah ; 0x0f90
        DB 000h                                        ; 0x0fa0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0fa1 9a +st3 -> IMPORT#1:441 EMITTED
        DB 00bh, 0c0h, 075h, 037h, 0ffh, 076h, 0f4h    ; 0x0fa6
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0fad 9a +st3 -> IMPORT#2:19 EMITTED
        DB 0c7h, 046h, 0f4h, 000h, 000h, 0ffh, 076h, 0f0h, 0ffh, 076h, 008h, 06ah, 001h ; 0x0fb2
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0fbf 9a +st3 -> IMPORT#3:282 EMITTED
        DB 0ffh, 076h, 0f0h                            ; 0x0fc4
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0fc7 9a +st3 -> IMPORT#3:283 EMITTED
        DB 06ah, 000h, 0ffh, 076h                      ; 0x0fcc
        DB 0f0h                                        ; 0x0fd0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0fd1 9a +st3 -> IMPORT#3:68 EMITTED
        DB 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0fd6
        DB 0cbh, 08dh, 046h, 0b8h, 016h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0b9h, 028h, 000h ; 0x0fe0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0fef 9a +st3 -> (1,0x480f) EMITTED
        DB 0ffh, 076h, 0f4h                            ; 0x0ff4
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0ff7 9a +st3 -> IMPORT#2:19 EMITTED
        DB 0ffh, 076h, 0f0h, 0ffh                      ; 0x0ffc
        DB 076h, 008h, 06ah, 001h                      ; 0x1000
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1004 9a +st3 -> IMPORT#3:282 EMITTED
        DB 0ffh, 076h, 0f0h                            ; 0x1009
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x100c 9a +st3 -> IMPORT#3:283 EMITTED
        DB 06ah, 000h, 0ffh, 076h, 0f0h                ; 0x1011
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1016 9a +st3 -> IMPORT#3:68 EMITTED
        DB 08bh, 046h, 0f4h, 05fh, 05eh                ; 0x101b
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x1020
FN1027:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1027
        DB 0d8h, 033h, 0c0h                            ; 0x1030
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1033 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 057h, 06ah, 068h ; 0x1038
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x1040 9a +st3 -> IMPORT#1:80 EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 00ah, 057h, 06ah, 018h ; 0x1045
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x104e 9a +st3 -> IMPORT#1:80 EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 074h, 002h, 0ebh, 017h, 068h, 0e4h, 003h, 01eh, 068h ; 0x1053
        DB 0b2h, 003h, 01eh, 068h, 0aah, 003h, 01eh, 068h, 083h, 003h ; 0x1060
        CALL    FAR PTR @Op1_48ac$qnv                  ; 0x106a 9a +st3 -> (1,0x48ac) EMITTED
        DB 083h                                        ; 0x106f
        DB 0c4h, 00eh, 08bh, 0c6h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1070
FN107a:
@Op3_107a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x107a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h    ; 0x1080
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1087 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 06ah, 000h                      ; 0x108c
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1090 9a +st3 -> IMPORT#3:66 EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 002h, 0ebh, 027h, 056h, 00eh, 0e8h ; 0x1095; e8 -> 0x1027 intra-cell
        DB 085h, 0ffh, 083h, 0c4h, 002h, 089h, 046h, 0f8h, 06ah, 042h, 08bh, 046h, 0f8h, 0c1h, 0e0h, 002h ; 0x10a0
        DB 005h, 008h, 000h, 066h, 00fh, 0b7h, 0c0h, 066h, 050h ; 0x10b0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x10b9 9a +st3 -> IMPORT#2:15 EMITTED
        DB 08bh, 0f8h                                  ; 0x10be
        DB 00bh, 0ffh, 075h, 00bh, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 057h ; 0x10c0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x10d0 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c7h ; 0x10d5
        DB 007h, 000h, 003h, 0c4h, 05eh, 0fah, 08bh, 046h, 0f8h, 026h, 089h, 047h, 002h, 056h, 06ah, 000h ; 0x10e0
        DB 0ffh, 076h, 0f8h, 08bh, 046h, 0fah, 005h, 004h, 000h, 0ffh, 076h, 0fch, 050h ; 0x10f0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x10fd 9a +st3 -> IMPORT#1:375 EMITTED
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah          ; 0x1102
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x1108 9a +st3 -> IMPORT#1:360 EMITTED
        DB 0a3h, 01eh, 001h                            ; 0x110d
        DB 057h                                        ; 0x1110
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1111 9a +st3 -> IMPORT#2:19 EMITTED
        DB 057h                                        ; 0x1116
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1117 9a +st3 -> IMPORT#2:17 EMITTED
        DB 06ah, 000h, 056h                            ; 0x111c
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x111f 9a +st3 -> IMPORT#3:68 EMITTED
        DB 0a1h, 01eh, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1124
FN1130:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h ; 0x1130
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x113d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 016h, 08dh, 046h, 006h, 050h, 00eh, 0e8h, 074h, 0f8h, 083h, 0c4h, 004h ; 0x1142; e8 -> 0x09c1 cross-cell
        DB 066h, 00fh, 0b7h, 0c0h, 066h, 003h, 046h, 006h, 066h, 089h, 046h, 0fah, 06ah, 042h, 066h, 0ffh ; 0x1150
        DB 076h, 0fah                                  ; 0x1160
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1162 9a +st3 -> IMPORT#2:15 EMITTED
        DB 089h, 046h, 0f8h, 083h, 07eh, 0f8h, 000h, 075h, 003h ; 0x1167
        DB 0e9h, 0e1h, 000h, 0ffh, 076h, 0f8h          ; 0x1170
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1176 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0f4h, 089h, 046h                ; 0x117b
        DB 0f2h, 08dh, 076h, 006h, 08ch, 0d0h, 0c4h, 07eh, 0f2h, 01eh, 08eh, 0d8h, 0fch, 0b9h, 014h, 000h ; 0x1180
        DB 0f3h, 0a5h, 01fh, 06ah, 000h                ; 0x1190
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1195 9a +st3 -> IMPORT#3:66 EMITTED
        DB 089h, 046h, 0f6h, 0ffh, 076h, 0f6h          ; 0x119a
        DB 0ffh, 076h, 02eh, 06ah, 000h, 0ffh, 076h, 00eh, 066h, 06ah, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h ; 0x11a0
        DB 0f2h, 06ah, 000h                            ; 0x11b0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x11b3 9a +st3 -> IMPORT#1:441 EMITTED
        DB 06ah, 000h, 0ffh, 076h, 0f6h                ; 0x11b8
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x11bd 9a +st3 -> IMPORT#3:68 EMITTED
        DB 0c4h, 05eh, 0f2h, 066h, 026h, 083h, 07fh, 014h, 000h, 075h, 02fh, 0c4h, 05eh, 0f2h ; 0x11c2
        DB 066h, 026h, 00fh, 0b7h, 047h, 00eh, 0c4h, 05eh, 0f2h, 066h, 026h, 00fh, 0afh, 047h, 004h, 066h ; 0x11d0
        DB 083h, 0c0h, 01fh, 066h, 0c1h, 0e8h, 005h, 066h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 0f2h, 066h, 026h ; 0x11e0; e8 -> 0x77ed cross-cell
        DB 00fh, 0afh, 047h, 008h, 0c4h, 05eh, 0f2h, 066h, 026h, 089h, 047h, 014h, 016h, 08dh, 046h, 006h ; 0x11f0
        DB 050h, 00eh, 0e8h, 0bch, 0f7h, 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 0c4h, 05eh, 0f2h, 066h ; 0x1200; e8 -> 0x09c1 cross-cell
        DB 026h, 003h, 007h, 0c4h, 05eh, 0f2h, 066h, 026h, 003h, 047h, 014h, 066h, 089h, 046h, 0fah, 0ffh ; 0x1210
        DB 076h, 0f8h                                  ; 0x1220
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1222 9a +st3 -> IMPORT#2:19 EMITTED
        DB 0ffh, 076h, 0f8h, 066h, 0ffh, 076h, 0fah, 06ah, 000h ; 0x1227
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1230 9a +st3 -> IMPORT#2:16 EMITTED
        DB 089h, 046h, 0f0h, 083h, 07eh, 0f0h, 000h, 074h, 00eh, 08bh, 046h ; 0x1235
        DB 0f0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 00ah, 0ffh, 076h, 0f8h ; 0x1240
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x124f 9a +st3 -> IMPORT#2:17 EMITTED
        DB 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1254

SEG03C  ENDS
        END
