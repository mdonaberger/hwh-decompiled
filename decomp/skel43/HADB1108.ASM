; HADB1108.ASM - HH16.EXE ord-2 cell [0x0adb,0x1108) (1581 B of 6085; seg 2 gid 0x1008, variant band; the H-side chain, per-binary content).
; ; VARIANT BAND (re-measured this round, the exe_twin.py law): len HH16
;         6,085 / UNLOCK 179; fn walks 48/3 (the variant class - fn counts
;         EXPECTED to differ, NO relay correspondence); per-binary
;         DB-verbatim chains, each gated against its OWN binary (obj_gate
;         0-drift + chain-length equality).
; ord-2 SPEC NOTE (readout 003-bespoke-scope sec 2, re-measured): HH16 seg 2 = 6,085-B live exported code (entry-table law T ENTRY 1 = (2,0x0289) WINNETSETUPDIALOGPROC; the seg carries 63 cb and 45 family-prologue occurrences); UNLOCK seg 2 = the 179-B stub trio: 3 retf-terminated blocks, each opening with the 10-B family prologue 8c d0 90 45 55 8b ec 1e 8e d8, 4 fixdelta rows (3 x (1,0x41cb) CRT + 1 x (4,0x717)); NO H==U byte correspondence - H bodies from HH16 bytes, U bodies from UNLOCK bytes.
; Segment census (per binary): fns 48 H (4,220 B in fns) / 3 U (179 B in fns); fixups 182 H / 4 U; by-stype H st2 2 / st3 178 / st5 2; U st3 4. THE VARIANT LAW (readout 003-bespoke-scope sec 2): per-binary content, per-side cells, per-side gates (chain length + obj_gate 0-drift); the H chain mints EXACTLY the entry-table public @Op2_0289$qnv; the U trio mints none.
; zone md5 af1a49cee1f61db4a4fd51ae1e7eccbd fixups 51 span 1581 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x74, (22,*) x4, (25,*) x1, (33,*) x3, (38,*) x1, (4,*) x1, (IMP,*) x63 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; the entry-table public @Op2_0289$qnv is this chain's only mint (no @Op2_* EXT43 scaffolds exist)); IMP:x63 -> @OpIMP umbrellas (IMPORT#0/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 31 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x2 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING HANDOFF (NOT applied this round - ticket 006-exe-f4-2; wiring is the CEO round): TASM /ml /t; SEG02C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PA2A pad sits - the first OBJ after EXT43.OBJ in both RSPs, S43H16.RSP line 4 / S43UNL.RSP line 3; the S43PA2AH/S43PA2AU pads RETIRE in that round; DEF entry-table row for the HH16 side: WINNETSETUPDIALOGPROC @1 = (2,0x0289), served by this chain's public @Op2_0289$qnv; UNLOCK.DEF carries NO seg-2 export - entry table 3 movable, none in seg 2; ticket 006-exe-f4-2, wiring is the CEO round); BYTE SEGDEF at the 0x0adb start; mints 0 (the entry-table mint law).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 006-exe-f4-2, org run 20261027-1100, lane ExeF4. THE VARIANT LAW: per-binary chains (HH16 live exported code vs UNLOCK stub trio), per-side obj_gate 0-drift + chain-length equality; wired by the CEO round (RSPs + S43.BAT + STAGE43.SH + DEF rows).

        .286

        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_1598$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_060b$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

SEG02C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG02C

FN0adb:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0adb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 016h, 000h ; 0x0ae0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ae8 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 06ah                            ; 0x0aed
        DB 000h                                        ; 0x0af0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0af1 9a ff ff 00 00 - st3 -> (2,0x11e4) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 002h, 08bh, 0f0h, 0ebh, 029h, 056h ; 0x0af6
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0afe 9a ff ff 00 00 - st3 -> (2,0x124d) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 002h, 08bh, 0f8h, 057h          ; 0x0b03
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0b09 9a +st3 -> IMPORT#3:47 EMITTED
        DB 00bh, 0c0h                                  ; 0x0b0e
        DB 074h, 009h, 057h, 056h, 00eh, 0e8h, 087h, 0ffh, 083h, 0c4h, 004h, 056h ; 0x0b10
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0b1c 9a ff ff 00 00 - st3 -> (2,0x11e4) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 002h, 08bh, 0f0h, 00bh, 0f6h, 075h, 0d3h ; 0x0b21
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0b2a 9a +st3 -> IMPORT#3:13 EMITTED
        DB 066h                                        ; 0x0b2f
        DB 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 005h, 010h, 027h, 000h, 000h, 066h, 089h ; 0x0b30
        DB 046h, 0fah, 0ebh, 032h, 016h, 08dh, 046h, 0e8h, 050h ; 0x0b40
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0b49 9a +st3 -> IMPORT#3:114 EMITTED
        DB 081h, 07eh                                  ; 0x0b4e
        DB 0eah, 0e1h, 003h, 075h, 00bh                ; 0x0b50
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0b55 9a ff ff 00 00 - st3 -> (2,0x10e5) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 00bh, 0c0h, 075h, 002h, 0ebh, 02eh          ; 0x0b5a
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0b60 9a +st3 -> IMPORT#3:13 EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 03bh ; 0x0b65
        DB 046h, 0fah, 076h, 002h, 0ebh, 018h, 016h, 08dh, 046h, 0e8h, 050h, 06ah, 000h, 068h, 0e0h, 003h ; 0x0b70
        DB 068h, 0e8h, 003h, 06ah, 001h                ; 0x0b80
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0b85 9a +st3 -> IMPORT#3:109 EMITTED
        DB 00bh, 0c0h, 075h, 0b6h, 05fh, 05eh          ; 0x0b8a
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0b90
FN0b97:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0b97
        DB 0d8h, 0b8h, 00ah, 001h                      ; 0x0ba0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ba4 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 008h, 066h, 08bh    ; 0x0ba9
        DB 046h, 00ah, 066h, 0c1h, 0e8h, 010h, 089h, 046h, 0f4h, 08bh, 07eh, 00ah, 056h, 0ffh, 076h, 006h ; 0x0bb0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0bc0 9a ff ff 00 00 - st3 -> (2,0x1347) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 004h, 00bh, 0c0h, 074h, 011h, 057h ; 0x0bc5
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0bcd 9a +st3 -> IMPORT#2:17 EMITTED
        DB 0ebh, 068h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 056h ; 0x0bd2
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0bde 9a ff ff 00 00 - st3 -> (2,0x120e) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 002h, 03dh, 004h, 000h, 075h, 014h, 06ah, 000h, 056h ; 0x0be3
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0bee 9a ff ff 00 00 - st3 -> (2,0x1504) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 004h, 0ffh, 076h, 006h, 056h    ; 0x0bf3
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0bfa 9a +st3 -> IMPORT#3:12 EMITTED
        DB 057h                                        ; 0x0bff
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0c00 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x0c05
        DB 075h, 044h, 056h, 068h, 0e4h, 003h, 0ffh, 076h, 006h, 066h, 08bh, 046h, 00ah, 066h, 0c1h, 0e8h ; 0x0c10
        DB 010h, 066h, 00fh, 0b7h, 0c0h, 066h, 0c1h, 0e0h, 010h, 066h, 083h, 0c8h, 000h, 066h, 050h ; 0x0c20
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0c2f 9a +st3 -> IMPORT#3:110 EMITTED
        DB 057h                                        ; 0x0c34
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0c35 9a +st3 -> IMPORT#2:17 EMITTED
        DB 033h, 0ffh, 0ffh, 076h, 0f4h                ; 0x0c3a
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0c3f 9a +st3 -> IMPORT#3:269 EMITTED
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 05fh, 05eh, 08dh ; 0x0c44
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 002h, 001h, 074h, 022h ; 0x0c50
        DB 056h, 068h, 0e4h, 003h, 0ffh, 076h, 006h, 066h, 08bh, 046h, 00ah, 066h, 0c1h, 0e8h, 010h, 066h ; 0x0c60
        DB 00fh, 0b7h, 0c0h, 066h, 0c1h, 0e0h, 010h, 066h, 083h, 0c8h, 000h, 066h, 050h ; 0x0c70
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0c7d 9a +st3 -> IMPORT#3:110 EMITTED
        DB 0c7h, 046h, 0f6h, 000h, 000h, 0ffh, 076h, 0f4h, 016h, 08dh, 086h, 0f4h, 0feh, 050h ; 0x0c82
        DB 068h, 0ffh, 000h                            ; 0x0c90
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0c93 9a +st3 -> IMPORT#3:271 EMITTED
        DB 08bh, 046h, 0fah, 005h, 004h, 000h, 0ffh, 076h ; 0x0c98
        DB 0fch, 050h, 016h, 08dh, 086h, 0f4h, 0feh, 050h, 056h ; 0x0ca0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0ca9 9a ff ff 00 00 - st3 -> (2,0x0efe) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h                                  ; 0x0cae
        DB 00ah, 089h, 046h, 0f6h, 0c4h, 05eh, 0fah, 026h, 0f6h, 047h, 001h, 080h, 00fh, 095h, 0c0h, 074h ; 0x0cb0
        DB 02bh, 056h, 068h, 0e4h, 003h, 0ffh, 076h, 006h, 083h, 07eh, 0f6h, 000h, 074h, 005h, 0b8h, 000h ; 0x0cc0
        DB 080h, 0ebh, 002h, 033h, 0c0h, 066h, 00fh, 0b7h, 0c0h, 066h, 00fh, 0b7h, 056h, 0f4h, 066h, 0c1h ; 0x0cd0
        DB 0e2h, 010h, 066h, 00bh, 0c2h, 066h, 050h    ; 0x0ce0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0ce7 9a +st3 -> IMPORT#3:110 EMITTED
        DB 066h, 083h, 07eh, 0fah                      ; 0x0cec
        DB 000h, 074h, 02ch, 0c4h, 05eh, 0fah, 026h, 0f6h, 047h, 001h, 020h, 00fh, 095h, 0c0h, 0b4h, 000h ; 0x0cf0
        DB 089h, 046h, 0f8h, 057h                      ; 0x0d00
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0d04 9a +st3 -> IMPORT#2:19 EMITTED
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h    ; 0x0d09
        DB 000h, 083h, 07eh, 0f8h, 000h, 074h, 008h, 057h ; 0x0d10
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0d18 9a +st3 -> IMPORT#2:17 EMITTED
        DB 033h, 0ffh, 0ffh                            ; 0x0d1d
        DB 036h, 0fch, 006h, 0ffh, 036h, 0fah, 006h, 056h, 0ffh, 076h, 006h ; 0x0d20
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0d2b 9a ff ff 00 00 - st3 -> (2,0x0ff2) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 074h, 00bh, 056h, 0ffh, 076h, 006h, 00eh, 0e8h, 060h, 0fdh, 083h ; 0x0d30
        DB 0c4h, 004h, 0ffh, 036h, 000h, 007h, 0ffh, 036h, 0feh, 006h, 056h, 0ffh, 076h, 006h ; 0x0d40
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0d4e 9a ff ff 00 00 - st3 -> (2,0x0ff2) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 074h, 00bh, 056h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x0d53
        DB 03dh, 0fdh, 083h, 0c4h, 004h, 066h, 083h, 07eh, 0fah, 000h, 074h, 02ch, 0c4h, 05eh, 0fah, 026h ; 0x0d60
        DB 0f6h, 047h, 001h, 020h, 00fh, 095h, 0c0h, 0b4h, 000h, 089h, 046h, 0f8h, 057h ; 0x0d70
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0d7d 9a +st3 -> IMPORT#2:19 EMITTED
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 083h, 07eh, 0f8h, 000h, 074h, 008h ; 0x0d82
        DB 057h                                        ; 0x0d90
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0d91 9a +st3 -> IMPORT#2:17 EMITTED
        DB 033h, 0ffh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0d96
        DB 0cbh                                        ; 0x0da0
FN0da1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0da1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0dae 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 08bh, 076h, 008h, 056h, 0e8h, 09fh, 0f9h, 083h ; 0x0db3
        DB 0c4h, 002h, 00bh, 0c0h, 074h, 009h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh ; 0x0dc0
        DB 076h, 00ch, 0ffh, 076h, 00ah                ; 0x0dd0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0dd5 9a +st3 -> IMPORT#3:268 EMITTED
        DB 089h, 046h, 0fch, 06ah, 004h, 056h          ; 0x0dda
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0de0 9a ff ff 00 00 - st3 -> (2,0x1504) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 004h, 057h, 056h, 068h, 010h, 027h, 066h, 06ah, 000h ; 0x0de5
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0df0 9a +st3 -> IMPORT#3:10 EMITTED
        DB 056h, 068h, 0e6h, 003h, 057h, 066h, 00fh, 0b7h, 046h, 0fch, 066h ; 0x0df5
        DB 0c1h, 0e0h, 010h, 066h, 083h, 0c8h, 001h, 066h, 050h ; 0x0e00
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0e09 9a +st3 -> IMPORT#3:110 EMITTED
        DB 00bh, 0c0h                                  ; 0x0e0e
        DB 075h, 00ah, 0ffh, 076h, 0fch                ; 0x0e10
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0e15 9a +st3 -> IMPORT#3:269 EMITTED
        DB 0ebh, 00fh, 0ffh, 076h, 00ch, 0ffh          ; 0x0e1a
        DB 076h, 00ah, 056h                            ; 0x0e20
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0e23 9a ff ff 00 00 - st3 -> (2,0x0e79) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 006h, 05fh, 05eh, 08dh, 066h, 0feh ; 0x0e28
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0e30
FN0e34:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0e34
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e40 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 06ch, 007h, 000h, 075h, 015h, 066h, 068h, 070h ; 0x0e45
        DB 014h, 000h, 000h                            ; 0x0e50
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x0e53 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h, 004h, 089h, 016h, 06eh, 007h, 0a3h ; 0x0e58
        DB 06ch, 007h, 066h, 083h, 03eh, 06ch, 007h, 000h, 075h, 00bh, 06ah, 000h, 01eh, 068h, 072h, 007h ; 0x0e60
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0e70 9a +st3 -> IMPORT#2:137 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0e75
FN0e79:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0e79
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h          ; 0x0e80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e86 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 0e8h, 013h                ; 0x0e8b
        DB 003h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h ; 0x0e90
        DB 002h, 0ebh, 00bh, 0c4h, 05eh, 0fah, 026h, 083h, 0bfh, 029h, 001h, 005h, 07ch, 009h, 033h, 0c0h ; 0x0ea0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 0fah, 026h, 08bh, 087h, 029h, 001h, 026h ; 0x0eb0
        DB 0ffh, 087h, 029h, 001h, 069h, 0c0h, 021h, 001h, 08bh, 056h, 0fch, 003h, 046h, 0fah, 005h, 02bh ; 0x0ec0
        DB 001h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 0f8h ; 0x0ed0
        DB 0ffh, 076h, 0f6h                            ; 0x0ee0
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x0ee3 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 0f6h, 026h, 0c6h ; 0x0ee8
        DB 087h, 000h, 001h, 000h, 0b8h, 001h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ef0
FN0efe:
        DB 08ch, 0d0h                                  ; 0x0efe
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0f00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f0b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0e8h, 066h, 000h, 083h, 0c4h, 006h, 089h ; 0x0f10; e8 -> 0x0f82 intra-cell
        DB 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 04dh, 08bh, 046h, 0fch, 08bh ; 0x0f20
        DB 056h, 0fah, 081h, 0c2h, 000h, 001h, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 0ebh, 012h, 0c4h, 05eh ; 0x0f30
        DB 00ch, 026h, 08ah, 007h, 0c4h, 05eh, 0f6h, 026h, 088h, 007h, 0ffh, 046h, 00ch, 0ffh, 046h, 0f6h ; 0x0f40
        DB 0c4h, 05eh, 00ch, 026h, 08ah, 007h, 098h, 03dh, 00dh, 000h, 074h, 009h, 0c4h, 05eh, 00ch, 026h ; 0x0f50
        DB 080h, 03fh, 000h, 075h, 0d9h, 0c4h, 05eh, 0f6h, 026h, 0c6h, 007h, 000h, 0ffh, 046h, 0f6h, 0b8h ; 0x0f60
        DB 001h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0f70
        DB 04dh, 0cbh                                  ; 0x0f80
FN0f82:
        DB 055h, 08bh, 0ech, 0b8h, 008h, 000h          ; 0x0f82
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f88 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0ffh, 076h                            ; 0x0f8d
        DB 004h, 0e8h, 010h, 002h, 083h, 0c4h, 002h, 089h, 056h, 0feh, 089h, 046h, 0fch, 066h, 083h, 07eh ; 0x0f90
        DB 0fch, 000h, 075h, 002h, 0ebh, 045h, 08bh, 046h, 0feh, 08bh, 056h, 0fch, 081h, 0c2h, 02bh, 001h ; 0x0fa0
        DB 089h, 046h, 0fah, 089h, 056h, 0f8h, 033h, 0f6h, 0ebh, 027h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h ; 0x0fb0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x0fc0
        CALL    FAR PTR @Op1_1598$qnv                  ; 0x0fc6 9a +st3 -> (1,0x1598) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h                ; 0x0fcb
        DB 075h, 009h, 08bh, 056h, 0fah, 08bh, 046h, 0f8h, 05eh, 0c9h, 0c3h, 081h, 046h, 0f8h, 021h, 001h ; 0x0fd0
        DB 046h, 0c4h, 05eh, 0fch, 026h, 039h, 0b7h, 029h, 001h, 07fh, 0cfh, 033h, 0d2h, 033h, 0c0h, 05eh ; 0x0fe0
        DB 0c9h, 0c3h                                  ; 0x0ff0
FN0ff2:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0ff2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0fff 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 066h, 0a1h, 06ch, 007h, 066h, 089h, 046h ; 0x1004
        DB 0fah, 033h, 0f6h, 0ebh, 043h, 0c4h, 05eh, 0fah, 026h, 039h, 07fh, 004h, 075h, 034h, 0c4h, 05eh ; 0x1010
        DB 0fah, 026h, 08bh, 047h, 006h, 03bh, 046h, 008h, 075h, 028h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1020
        DB 08bh, 046h, 0fah, 005h, 008h, 001h, 0ffh, 076h, 0fch, 050h ; 0x1030
        CALL    FAR PTR @Op1_1598$qnv                  ; 0x103a 9a +st3 -> (1,0x1598) EMITTED
        DB 083h                                        ; 0x103f
        DB 0c4h, 008h, 00bh, 0c0h, 075h, 00ch, 0b8h, 001h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1040
        DB 04dh, 0cbh, 081h, 046h, 0fah, 0d0h, 006h, 046h, 03bh, 036h, 070h, 007h, 07ch, 0b7h, 033h, 0c0h ; 0x1050
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1060
FN1069:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1069
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x1070
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1076 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 066h, 0a1h, 06ch, 007h                ; 0x107b
        DB 066h, 089h, 046h, 0fah, 033h, 0f6h, 0ebh, 04dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08bh, 046h ; 0x1080
        DB 0fah, 005h, 008h, 000h, 0ffh, 076h, 0fch, 050h ; 0x1090
        CALL    FAR PTR @Op1_1598$qnv                  ; 0x1098 9a +st3 -> (1,0x1598) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x109d
        DB 00bh, 0c0h, 075h, 02bh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h, 0fah, 005h, 008h, 001h ; 0x10a0
        DB 0ffh, 076h, 0fch, 050h                      ; 0x10b0
        CALL    FAR PTR @Op1_1598$qnv                  ; 0x10b4 9a +st3 -> (1,0x1598) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 00fh    ; 0x10b9
        DB 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 081h ; 0x10c0
        DB 046h, 0fah, 0d0h, 006h, 046h, 03bh, 036h, 070h, 007h, 07ch, 0adh, 033h, 0c0h, 05eh, 08dh, 066h ; 0x10d0
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x10e0
FN10e5:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x10e5
        DB 0c0h                                        ; 0x10f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x10f1 9a +st3 -> (1,0x41cb) EMITTED
        DB 083h, 03eh, 070h, 007h, 000h, 074h, 005h, 0b8h, 001h, 000h ; 0x10f6
        DB 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x1100

SEG02C  ENDS
        END
