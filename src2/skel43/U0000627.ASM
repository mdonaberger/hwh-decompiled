; U0000627.ASM - UNLOCK.EXE ord-3 cell [0x0000,0x0627) (1575 B of 11255; seg 3 gid 0x1010, module_utility (api band)).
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
; zone md5 113799ae8d3f7f46c96c6097a55f9ccc fixups 48 span 1575 B
; DEBT CLASSES: st3 -> (1,*) CRT x70, (21,*) x1, (IMP,*) x238 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no publics this round); IMP:x284 -> @OpIMP umbrellas (IMPORT#0/#1/#2/#3 band, 4 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x48 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w5): TASM /ml /t; SEG03C group in both EXE RSPs target-offset order (this chain slots between the shrunk S43PA2 pad (now SEG02C only) and the new S43PA2B pad (SEG04C..SEG06C); DEF ordinal 3 by first appearance); WORD SEGDEF at the 0x0000 start; mints 0 standing scaffolds + the @Op3_0000 offset-0 FP base (052 Â§3.3 / readout 054).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w5, org run 20261024-0800, lane ExeW5. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_12cc$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op3_0000$qnv

SEG03C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG03C

FN0000:
@Op3_0000$qnv:                          ; = FN0000 (the SEG03C offset-0 FP base, 052 Â§3.3 / readout 054)
; FICRQQ re-homed to the frame-0 ABSOLUTE public 00e32h (readout 091):
; the segment-relative (3,0) form overflowed TLINK's fixup x438 (boot 8);
; fp_sidecar.py synthesizes the S1FPINI2-shape absolute PUBDEF at window.
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 056h, 066h, 06ah, 000h, 06ah, 001h ; 0x0012
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x001c 9a +st3 -> IMPORT#2:84 EMITTED
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 056h, 066h, 06ah, 000h, 06ah, 002h ; 0x0021
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x002d 9a +st3 -> IMPORT#2:84 EMITTED
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 056h, 066h, 0ffh, 076h, 0fah, 06ah, 000h ; 0x0032
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x003f 9a +st3 -> IMPORT#2:84 EMITTED
        DB 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0044
        DB 04dh, 0cbh                                  ; 0x0050
FN0052:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0052
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x005e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 00bh, 0f6h, 07ch, 005h, 083h, 0feh, 016h, 07ch, 008h ; 0x0063
        DB 06ah, 000h, 01eh, 068h, 052h, 003h, 0ebh, 00fh, 06ah, 000h, 08bh, 0deh, 0c1h, 0e3h, 002h, 0ffh ; 0x0070
        DB 0b7h, 0c8h, 000h, 0ffh, 0b7h, 0c6h, 000h, 066h, 06ah, 000h, 06ah, 010h ; 0x0080
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x008c 9a +st3 -> IMPORT#3:1 EMITTED
        DB 05eh, 01fh, 05dh, 04dh, 0cbh                ; 0x0091
FN0096:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0096
        DB 0b8h, 00ch, 000h                            ; 0x00a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00a3 9a +st3 -> (1,0x41cb) EMITTED
        DB 01eh, 068h, 063h, 003h, 01eh, 068h, 06bh, 003h ; 0x00a8
        DB 01eh, 068h, 072h, 003h, 01eh, 068h, 032h, 047h, 06ah, 040h ; 0x00b0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x00ba 9a +st3 -> IMPORT#2:58 EMITTED
        DB 01eh                                        ; 0x00bf
        DB 068h, 073h, 003h, 01eh, 068h, 032h, 047h    ; 0x00c0
        CALL    FAR PTR @Op1_12cc$qnv                  ; 0x00c7 9a +st3 -> (1,0x12cc) EMITTED
        DB 083h, 0c4h, 008h, 089h                      ; 0x00cc
        DB 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 077h, 01eh, 068h, 075h, 003h ; 0x00d0
        DB 066h, 06ah, 000h                            ; 0x00e0
        CALL    FAR PTR @Op1_12cc$qnv                  ; 0x00e3 9a +st3 -> (1,0x12cc) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h ; 0x00e8
        DB 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 05bh, 01eh, 068h, 078h, 003h, 066h, 06ah, 000h ; 0x00f0
        CALL    FAR PTR @Op1_12cc$qnv                  ; 0x00ff 9a +st3 -> (1,0x12cc) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 066h, 083h, 07eh ; 0x0104
        DB 0f2h, 000h, 074h, 03fh, 01eh, 068h, 0ceh, 046h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0110
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x011e 9a +st3 -> IMPORT#2:88 EMITTED
        DB 01eh, 068h, 000h, 047h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x0123
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x012d 9a +st3 -> IMPORT#2:88 EMITTED
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h ; 0x0132
        DB 0f4h, 0ffh, 076h, 0f2h, 066h, 06ah, 000h    ; 0x0140
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0147 9a +st3 -> IMPORT#1:53 EMITTED
        DB 08dh, 066h, 0feh, 01fh                      ; 0x014c
        DB 05dh, 04dh, 0cbh, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0150
FN015c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x015c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x0160
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0169 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h                                  ; 0x016e
        DB 08bh, 076h, 006h, 033h, 0ffh, 00bh, 0f6h, 075h, 003h, 0e9h, 087h, 000h, 08bh, 046h, 008h, 03dh ; 0x0170
        DB 001h, 000h, 074h, 007h, 03dh, 002h, 000h, 074h, 016h, 0ebh, 078h, 056h, 016h, 08dh, 046h, 0f6h ; 0x0180
        DB 050h                                        ; 0x0190
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0191 9a +st3 -> IMPORT#3:32 EMITTED
        DB 016h, 08dh, 046h, 0f6h, 050h, 0ebh, 058h, 0ebh, 06fh, 056h ; 0x0196
        DB 016h, 08dh, 046h, 0f6h, 050h                ; 0x01a0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x01a5 9a +st3 -> IMPORT#3:33 EMITTED
        DB 08bh, 046h, 0f6h, 089h, 046h, 0f2h          ; 0x01aa
        DB 08bh, 046h, 0f8h, 089h, 046h, 0f4h, 08bh, 046h, 0fah, 089h, 046h, 0eeh, 08bh, 046h, 0fch, 089h ; 0x01b0
        DB 046h, 0f0h, 056h, 016h, 08dh, 046h, 0f2h, 050h ; 0x01c0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x01c8 9a +st3 -> IMPORT#3:28 EMITTED
        DB 056h, 016h, 08dh                            ; 0x01cd
        DB 046h, 0eeh, 050h                            ; 0x01d0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x01d3 9a +st3 -> IMPORT#3:28 EMITTED
        DB 08bh, 046h, 0f2h, 089h, 046h, 0f6h, 08bh, 046h ; 0x01d8
        DB 0f4h, 089h, 046h, 0f8h, 08bh, 046h, 0eeh, 089h, 046h, 0fah, 08bh, 046h, 0f0h, 089h, 046h, 0fch ; 0x01e0
        DB 016h, 08dh, 046h, 0f6h, 050h, 090h, 00eh, 0e8h, 01fh, 000h, 083h, 0c4h, 004h, 08bh, 0f8h, 0ebh ; 0x01f0; e8 -> 0x0219 intra-cell
        DB 00dh, 0ebh, 00bh, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 08bh, 0c7h ; 0x0200
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0210
FN0219:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0219
        DB 01eh, 08eh, 0d8h, 0b8h, 002h, 000h          ; 0x0220
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0226 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c7h, 046h, 0fch                ; 0x022b
        DB 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0fdh, 000h, 083h, 0c4h, 004h ; 0x0230; e8 -> 0x033a intra-cell
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 00bh, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0240
        DB 0cbh, 090h, 00eh, 0e8h, 024h, 00eh, 08bh, 0f8h, 057h, 056h, 090h, 00eh, 0e8h, 0c4h, 00ah, 083h ; 0x0250; e8 -> 0x107a cross-cell; e8 -> 0x0d23 cross-cell
        DB 0c4h, 004h, 089h, 046h, 0fch, 057h          ; 0x0260
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0266 9a +st3 -> IMPORT#1:69 EMITTED
        DB 056h                                        ; 0x026b
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x026c 9a +st3 -> IMPORT#1:69 EMITTED
        DB 08bh, 046h, 0fch, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0271
FN027d:
        DB 08ch, 0d0h, 090h                            ; 0x027d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x0280
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x028a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x028f
        DB 057h, 08bh, 076h, 006h, 033h, 0ffh, 00bh, 0f6h, 075h, 003h, 0e9h, 087h, 000h, 08bh, 046h, 008h ; 0x0290
        DB 03dh, 001h, 000h, 074h, 007h, 03dh, 002h, 000h, 074h, 016h, 0ebh, 078h, 056h, 016h, 08dh, 046h ; 0x02a0
        DB 0f6h, 050h                                  ; 0x02b0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x02b2 9a +st3 -> IMPORT#3:32 EMITTED
        DB 016h, 08dh, 046h, 0f6h, 050h, 0ebh, 058h, 0ebh, 06fh ; 0x02b7
        DB 056h, 016h, 08dh, 046h, 0f6h, 050h          ; 0x02c0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x02c6 9a +st3 -> IMPORT#3:33 EMITTED
        DB 08bh, 046h, 0f6h, 089h, 046h                ; 0x02cb
        DB 0f2h, 08bh, 046h, 0f8h, 089h, 046h, 0f4h, 08bh, 046h, 0fah, 089h, 046h, 0eeh, 08bh, 046h, 0fch ; 0x02d0
        DB 089h, 046h, 0f0h, 056h, 016h, 08dh, 046h, 0f2h, 050h ; 0x02e0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x02e9 9a +st3 -> IMPORT#3:28 EMITTED
        DB 056h, 016h                                  ; 0x02ee
        DB 08dh, 046h, 0eeh, 050h                      ; 0x02f0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x02f4 9a +st3 -> IMPORT#3:28 EMITTED
        DB 08bh, 046h, 0f2h, 089h, 046h, 0f6h, 08bh    ; 0x02f9
        DB 046h, 0f4h, 089h, 046h, 0f8h, 08bh, 046h, 0eeh, 089h, 046h, 0fah, 08bh, 046h, 0f0h, 089h, 046h ; 0x0300
        DB 0fch, 016h, 08dh, 046h, 0f6h, 050h, 090h, 00eh, 0e8h, 01fh, 000h, 083h, 0c4h, 004h, 08bh, 0f8h ; 0x0310; e8 -> 0x033a intra-cell
        DB 0ebh, 00dh, 0ebh, 00bh, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 08bh ; 0x0320
        DB 0c7h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0330
FN033a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x033a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h    ; 0x0340
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0347 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0ffh, 076h                      ; 0x034c
        DB 008h, 0ffh, 076h, 006h                      ; 0x0350
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0354 9a +st3 -> IMPORT#3:75 EMITTED
        DB 00bh, 0c0h, 074h, 00bh, 033h, 0c0h, 05fh    ; 0x0359
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 01eh, 068h, 07bh, 003h, 066h, 06ah, 000h, 066h ; 0x0360
        DB 06ah, 000h, 066h, 06ah, 000h                ; 0x0370
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0375 9a +st3 -> IMPORT#1:53 EMITTED
        DB 08bh, 0f0h, 056h                            ; 0x037a
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x037d 9a +st3 -> IMPORT#1:52 EMITTED
        DB 08bh, 0f8h, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 089h, 046h, 0f8h, 0c4h, 05eh, 006h ; 0x0382
        DB 026h, 08bh, 047h, 002h, 089h, 046h, 0f6h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 089h, 046h ; 0x0390
        DB 0f4h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h, 089h, 046h, 0f2h, 056h, 06ah, 008h ; 0x03a0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x03ae 9a +st3 -> IMPORT#1:80 EMITTED
        DB 089h, 046h, 0ech, 056h, 06ah, 00ah          ; 0x03b3
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x03b9 9a +st3 -> IMPORT#1:80 EMITTED
        DB 089h, 046h                                  ; 0x03be
        DB 0eah, 083h, 07eh, 0f8h, 000h, 07dh, 005h, 0c7h, 046h, 0f8h, 000h, 000h, 083h, 07eh, 0f6h, 000h ; 0x03c0
        DB 07dh, 005h, 0c7h, 046h, 0f6h, 000h, 000h, 08bh, 046h, 0f4h, 03bh, 046h, 0ech, 07eh, 006h, 08bh ; 0x03d0
        DB 046h, 0ech, 089h, 046h, 0f4h, 08bh, 046h, 0f2h, 03bh, 046h, 0eah, 07eh, 006h, 08bh, 046h, 0eah ; 0x03e0
        DB 089h, 046h, 0f2h, 08bh, 046h, 0f4h, 02bh, 046h, 0f8h, 089h, 046h, 0f0h, 08bh, 046h, 0f2h, 02bh ; 0x03f0
        DB 046h, 0f6h, 089h, 046h, 0eeh, 056h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh ; 0x0400
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x040c 9a +st3 -> IMPORT#1:51 EMITTED
        DB 089h, 046h, 0fch, 057h, 0ffh, 076h, 0fch    ; 0x0411
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0418 9a +st3 -> IMPORT#1:45 EMITTED
        DB 089h, 046h, 0fah                            ; 0x041d
        DB 057h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 056h, 0ffh, 076h, 0f8h, 0ffh ; 0x0420
        DB 076h, 0f6h, 066h, 068h, 020h, 000h, 0cch, 000h ; 0x0430
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0438 9a +st3 -> IMPORT#1:34 EMITTED
        DB 057h, 0ffh, 076h                            ; 0x043d
        DB 0fah                                        ; 0x0440
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0441 9a +st3 -> IMPORT#1:45 EMITTED
        DB 089h, 046h, 0fch, 056h                      ; 0x0446
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x044a 9a +st3 -> IMPORT#1:68 EMITTED
        DB 057h                                        ; 0x044f
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x0450 9a +st3 -> IMPORT#1:68 EMITTED
        DB 08bh, 046h, 0fch, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0455
        DB 0cbh                                        ; 0x0460
FN0461:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x0461
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x046e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 006h, 08bh, 07eh, 00ch, 0c7h, 046h, 0f4h, 000h, 000h ; 0x0473
        DB 0c7h, 046h, 0f2h, 000h, 000h, 00bh, 0ffh, 075h, 00bh, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh ; 0x0480
        DB 01fh, 05dh, 04dh, 0cbh, 057h                ; 0x0490
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0495 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0fch, 089h, 046h, 0fah          ; 0x049a
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 090h, 00eh, 0e8h, 047h, 004h, 083h, 0c4h, 004h, 089h, 056h ; 0x04a0; e8 -> 0x08f2 cross-cell
        DB 0f8h, 089h, 046h, 0f6h, 083h, 07eh, 012h, 000h, 074h, 014h, 056h, 0ffh, 076h, 012h, 06ah, 001h ; 0x04b0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x04c0 9a +st3 -> IMPORT#3:282 EMITTED
        DB 089h, 046h, 0f2h, 056h                      ; 0x04c5
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x04c9 9a +st3 -> IMPORT#3:283 EMITTED
        DB 056h, 06ah                                  ; 0x04ce
        DB 003h                                        ; 0x04d0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x04d1 9a +st3 -> IMPORT#1:7 EMITTED
        DB 0c4h, 05eh, 008h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 008h ; 0x04d6
        DB 026h, 02bh, 007h, 0c4h, 05eh, 00eh, 026h, 08bh, 057h, 004h, 0c4h, 05eh, 00eh, 026h, 02bh, 017h ; 0x04e0
        DB 03bh, 0c2h, 00fh, 085h, 09dh, 000h, 0c4h, 05eh, 008h, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 008h ; 0x04f0
        DB 026h, 02bh, 047h, 002h, 0c4h, 05eh, 00eh, 026h, 08bh, 057h, 006h, 0c4h, 05eh, 00eh, 026h, 02bh ; 0x0500
        DB 057h, 002h, 03bh, 0c2h, 075h, 07dh, 056h, 0c4h, 05eh, 008h, 026h, 0ffh, 037h, 0c4h, 05eh, 008h ; 0x0510
        DB 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 008h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 008h, 026h, 02bh ; 0x0520
        DB 007h, 050h, 0c4h, 05eh, 008h, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 008h, 026h, 02bh, 047h, 002h ; 0x0530
        DB 050h, 0c4h, 05eh, 00eh, 026h, 0ffh, 037h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 090h, 00eh, 0e8h ; 0x0540; e8 -> 0x0972 cross-cell
        DB 020h, 004h, 083h, 0c4h, 004h, 0c4h, 05eh, 00eh, 026h, 02bh, 047h, 002h, 0c4h, 05eh, 00eh, 026h ; 0x0550
        DB 08bh, 057h, 006h, 0c4h, 05eh, 00eh, 026h, 02bh, 057h, 002h, 02bh, 0c2h, 050h, 06ah, 000h, 0ffh ; 0x0560
        DB 076h, 0fch, 0ffh, 076h, 0fah, 090h, 00eh, 0e8h, 0f8h, 003h, 083h, 0c4h, 004h, 050h, 0ffh, 076h ; 0x0570; e8 -> 0x0972 cross-cell
        DB 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 06ah, 000h ; 0x0580
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x058c 9a +st3 -> IMPORT#1:443 EMITTED
        DB 0ebh, 06eh, 056h, 0c4h, 05eh, 008h, 026h, 0ffh, 037h, 0c4h, 05eh, 008h, 026h, 0ffh, 077h ; 0x0591
        DB 002h, 0c4h, 05eh, 008h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 008h, 026h, 02bh, 007h, 050h, 0c4h ; 0x05a0
        DB 05eh, 008h, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 008h, 026h, 02bh, 047h, 002h, 050h, 0c4h, 05eh ; 0x05b0
        DB 00eh, 026h, 0ffh, 037h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 00eh, 026h, 08bh ; 0x05c0
        DB 047h, 004h, 0c4h, 05eh, 00eh, 026h, 02bh, 007h, 050h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 006h ; 0x05d0
        DB 0c4h, 05eh, 00eh, 026h, 02bh, 047h, 002h, 050h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h ; 0x05e0
        DB 0fch, 0ffh, 076h, 0fah, 06ah, 000h, 066h, 068h, 020h, 000h, 0cch, 000h ; 0x05f0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x05fc 9a +st3 -> IMPORT#1:439 EMITTED
        DB 089h, 046h, 0f4h, 057h                      ; 0x0601
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0605 9a +st3 -> IMPORT#2:19 EMITTED
        DB 083h, 07eh, 0f2h, 000h, 074h, 00bh          ; 0x060a
        DB 056h, 0ffh, 076h, 0f2h, 06ah, 000h          ; 0x0610
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0616 9a +st3 -> IMPORT#3:282 EMITTED
        DB 08bh, 046h, 0f4h, 05fh, 05eh                ; 0x061b
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0620

SEG03C  ENDS
        END
