; H00004CC.ASM - HH16.EXE ord-2 cell [0x0000,0x04cc) (1228 B of 6085; seg 2 gid 0x1008, variant band; the H-side chain, per-binary content).
; ; VARIANT BAND (re-measured this round, the exe_twin.py law): len HH16
;         6,085 / UNLOCK 179; fn walks 48/3 (the variant class - fn counts
;         EXPECTED to differ, NO relay correspondence); per-binary
;         DB-verbatim chains, each gated against its OWN binary (obj_gate
;         0-drift + chain-length equality).
; ord-2 SPEC NOTE (readout 003-bespoke-scope sec 2, re-measured): HH16 seg 2 = 6,085-B live exported code (entry-table law T ENTRY 1 = (2,0x0289) WINNETSETUPDIALOGPROC; the seg carries 63 cb and 45 family-prologue occurrences); UNLOCK seg 2 = the 179-B stub trio: 3 retf-terminated blocks, each opening with the 10-B family prologue 8c d0 90 45 55 8b ec 1e 8e d8, 4 fixdelta rows (3 x (1,0x41cb) CRT + 1 x (4,0x717)); NO H==U byte correspondence - H bodies from HH16 bytes, U bodies from UNLOCK bytes.
; Segment census (per binary): fns 48 H (4,220 B in fns) / 3 U (179 B in fns); fixups 182 H / 4 U; by-stype H st2 2 / st3 178 / st5 2; U st3 4. THE VARIANT LAW (readout 003-bespoke-scope sec 2): per-binary content, per-side cells, per-side gates (chain length + obj_gate 0-drift); the H chain mints EXACTLY the entry-table public @Op2_0289$qnv; the U trio mints none.
; zone md5 abf6bce1bf425a1a4ac886fd721c7fc3 fixups 44 span 1228 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x74, (22,*) x4, (25,*) x1, (33,*) x3, (38,*) x1, (4,*) x1, (IMP,*) x63 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; the entry-table public @Op2_0289$qnv is this chain's entry-table mint (no @Op2_* EXT43 scaffolds exist) + the @Op2_0000 offset-0 FP base (054)); IMP:x63 -> @OpIMP umbrellas (IMPORT#0/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 31 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x2 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING HANDOFF (NOT applied this round - ticket 006-exe-f4-2; wiring is the CEO round): TASM /ml /t; SEG02C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PA2A pad sits - the first OBJ after EXT43.OBJ in both RSPs, S43H16.RSP line 4 / S43UNL.RSP line 3; the S43PA2AH/S43PA2AU pads RETIRE in that round; DEF entry-table row for the HH16 side: WINNETSETUPDIALOGPROC @1 = (2,0x0289), served by this chain's public @Op2_0289$qnv; UNLOCK.DEF carries NO seg-2 export - entry table 3 movable, none in seg 2; ticket 006-exe-f4-2, wiring is the CEO round); WORD SEGDEF at the 0x0000 start; mints 2 (the entry-table mint law + the @Op2_0000 offset-0 FP base, 052 Â§3.3 / readout 054).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 006-exe-f4-2, org run 20261027-1100, lane ExeF4. THE VARIANT LAW: per-binary chains (HH16 live exported code vs UNLOCK stub trio), per-side obj_gate 0-drift + chain-length equality; wired by the CEO round (RSPs + S43.BAT + STAGE43.SH + DEF rows).

        .286

        EXTRN   @Op1_1410$qnv:FAR
        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_15dc$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op25_0ede$qnv:FAR
        EXTRN   @Op38_0f01$qnv:FAR
        EXTRN   @OpIMP_0000$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op2_0000$qnv
        PUBLIC  @Op2_0289$qnv

SEG02C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG02C

FN0000:
@Op2_0000$qnv:                          ; = FN0000 (the SEG02C offset-0 FP base, 052 Â§3.3 / readout 054)
; FISRQQ re-homed to the frame-0 ABSOLUTE public 00632h (readout 091):
; the segment-relative (2,0) form overflowed TLINK's fixup x438 (boot 8);
; fp_sidecar.py synthesizes the S1FPINI2-shape absolute PUBDEF at window.
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 08ah, 000h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 086h, 074h, 0ffh, 050h, 068h, 000h ; 0x0012
        DB 040h                                        ; 0x0020
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0021 9a +st3 -> IMPORT#2:74 EMITTED
        DB 089h, 046h, 0fch, 083h, 07eh, 0fch, 0ffh, 074h, 005h, 0b8h ; 0x0026
        DB 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0030
FN003d:
        DB 08ch, 0d0h, 090h                            ; 0x003d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0040
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0049 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c7h, 006h                                  ; 0x004e
        DB 0c0h, 001h, 001h, 000h, 01eh, 068h, 0cah, 001h, 01eh, 068h, 0d2h, 001h, 01eh, 068h, 0dah, 001h ; 0x0050
        DB 01eh, 068h, 0bah, 000h, 068h, 004h, 001h, 01eh, 068h, 0f3h, 001h ; 0x0060
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x006b 9a +st3 -> IMPORT#2:128 EMITTED
        DB 080h, 03eh, 0bah, 000h, 000h, 074h, 014h, 01eh, 068h, 0bah, 000h, 00eh, 0e8h, 081h, 0ffh, 083h ; 0x0070; e8 -> 0x0000 intra-cell
        DB 0c4h, 004h, 00ah, 0c0h, 075h, 005h, 0c6h, 006h, 0bah, 000h, 000h, 080h, 03eh, 0bah, 000h, 000h ; 0x0080
        DB 075h, 024h, 01eh, 068h, 000h, 002h, 01eh, 068h, 0bah, 000h ; 0x0090
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x009a 9a +st3 -> (1,0x156c) EMITTED
        DB 083h                                        ; 0x009f
        DB 0c4h, 008h, 01eh, 068h, 0bah, 000h, 00eh, 0e8h, 056h, 0ffh, 083h, 0c4h, 004h, 00ah, 0c0h, 075h ; 0x00a0; e8 -> 0x0000 intra-cell
        DB 005h, 0c6h, 006h, 0bah, 000h, 000h, 080h, 03eh, 0bah, 000h, 000h, 075h, 024h, 01eh, 068h, 019h ; 0x00b0
        DB 002h, 01eh, 068h, 0bah, 000h                ; 0x00c0
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x00c5 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 01eh, 068h, 0bah          ; 0x00ca
        DB 000h, 00eh, 0e8h, 02bh, 0ffh, 083h, 0c4h, 004h, 00ah, 0c0h, 075h, 005h, 0c6h, 006h, 0bah, 000h ; 0x00d0; e8 -> 0x0000 intra-cell
        DB 000h, 0ffh, 036h, 01ch, 034h                ; 0x00e0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x00e5 9a ff ff 00 00 - st3 -> (2,0x0420) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x00ea
FN00ee:
        DB 08ch, 0d0h                                  ; 0x00ee
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x00f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00fa 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x00ff
        DB 057h, 033h, 0ffh, 0beh, 0d5h, 0ffh, 083h, 03eh, 0c0h, 001h, 000h, 075h, 004h, 00eh, 0e8h, 02ch ; 0x0100; e8 -> 0x003d intra-cell
        DB 0ffh, 080h, 03eh, 0bah, 000h, 000h, 075h, 005h, 090h, 00eh, 0e8h, 0ddh, 000h, 080h, 03eh, 0bah ; 0x0110; e8 -> 0x01fa intra-cell
        DB 000h, 000h, 074h, 03fh, 01eh, 068h, 0bah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0120
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x012e 9a ff ff 00 00 - st3 -> (2,0x04cc) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 08bh, 0f8h, 08bh, 0dfh, 083h, 0ebh, 0fbh, 083h, 0fbh, 005h, 077h, 024h, 003h ; 0x0133
        DB 0dbh, 02eh, 0ffh, 0a7h, 06bh, 001h, 033h, 0f6h, 0ebh, 019h, 0beh, 0d5h, 0ffh, 0ebh, 014h, 0beh ; 0x0140
        DB 0d5h, 0ffh, 0ebh, 00fh, 0beh, 0dch, 0ffh, 0ebh, 00ah, 0beh, 0dch, 0ffh, 0ebh, 005h, 0beh, 094h ; 0x0150
        DB 0ffh, 0ebh, 000h, 08bh, 0c6h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh, 05eh, 001h, 059h, 001h, 054h ; 0x0160
        DB 001h, 04fh, 001h, 04ah, 001h, 046h, 001h    ; 0x0170
FN0177:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0177
        DB 0d8h, 033h, 0c0h                            ; 0x0180
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0183 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 083h, 03eh, 0c0h, 001h, 000h ; 0x0188
        DB 075h, 004h, 00eh, 0e8h, 0a7h, 0feh, 066h, 081h, 07eh, 00ah, 0ffh, 000h, 000h, 000h, 07eh, 008h ; 0x0190; e8 -> 0x003d intra-cell
        DB 066h, 0c7h, 046h, 00ah, 0ffh, 000h, 000h, 000h, 01eh, 068h, 0bah, 000h ; 0x01a0
        CALL    FAR PTR @Op1_15dc$qnv                  ; 0x01ac 9a +st3 -> (1,0x15dc) EMITTED
        DB 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 066h, 03bh, 046h, 00ah, 07eh, 005h, 0beh, 094h ; 0x01b1
        DB 0ffh, 0ebh, 030h, 080h, 03eh, 0bah, 000h, 000h, 075h, 017h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x01c0
        DB 01eh, 068h, 0bah, 000h                      ; 0x01d0
        CALL    FAR PTR @Op25_0ede$qnv                 ; 0x01d4 9a +st3 -> (25,0x0ede) EMITTED
        DB 083h, 0c4h, 008h, 0beh, 0d5h, 0ffh, 0ebh    ; 0x01d9
        DB 012h, 01eh, 068h, 0bah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x01e0
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x01eb 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x01f0
FN01fa:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x01fa
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h    ; 0x0200
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0207 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c7h, 046h, 0f8h                      ; 0x020c
        DB 000h, 000h, 0ffh, 036h, 0d0h, 062h, 0ffh, 036h, 0ceh, 062h ; 0x0210
        CALL    FAR PTR @Op38_0f01$qnv                 ; 0x021a 9a +st3 -> (38,0x0f01) EMITTED
        DB 083h                                        ; 0x021f
        DB 0c4h, 004h, 08bh, 0f0h, 083h, 03eh, 0c0h, 001h, 000h, 075h, 004h, 00eh, 0e8h, 00eh, 0feh, 068h ; 0x0220; e8 -> 0x003d intra-cell
        DB 0ffh, 0ffh, 068h, 0ffh, 0ffh, 0ffh, 036h, 01ch, 034h ; 0x0230
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0239 9a +st3 -> IMPORT#2:51 EMITTED
        DB 089h, 056h                                  ; 0x023e
        DB 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 024h, 0ffh, 036h, 01ch, 034h, 01eh ; 0x0240
        DB 068h, 043h, 002h, 056h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0250
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x025a 9a +st3 -> IMPORT#3:87 EMITTED
        DB 089h                                        ; 0x025f
        DB 046h, 0f8h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0260
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0268 9a +st3 -> IMPORT#2:52 EMITTED
        DB 0ebh, 010h, 056h                            ; 0x026d
        DB 01eh, 068h, 04ch, 002h, 01eh, 068h, 068h, 002h, 06ah, 010h ; 0x0270
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x027a 9a +st3 -> IMPORT#3:1 EMITTED
        DB 033h                                        ; 0x027f
        DB 0c0h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0280
FN0289:
        PUBLIC  WINNETSETUPDIALOGPROC
@Op2_0289$qnv:
WINNETSETUPDIALOGPROC:
                         ; = FN0289 (the SEG02C entry-table public, T ENTRY 1 WINNETSETUPDIALOGPROC)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0289
        DB 01eh, 08eh, 0d8h, 0b8h, 0d0h, 001h          ; 0x0290
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0296 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00eh                ; 0x029b
        DB 033h, 0ffh, 08bh, 046h, 00ch, 03dh, 010h, 001h, 074h, 008h, 03dh, 011h, 001h, 074h, 025h, 0e9h ; 0x02a0
        DB 056h, 001h, 056h, 06ah, 063h, 0ffh, 036h, 0c8h, 001h, 0ffh, 036h, 0c6h, 001h ; 0x02b0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x02bd 9a +st3 -> IMPORT#3:92 EMITTED
        DB 056h, 06ah, 064h, 01eh, 068h, 0bah, 000h    ; 0x02c2
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x02c9 9a +st3 -> IMPORT#3:92 EMITTED
        DB 0bfh, 001h                                  ; 0x02ce
        DB 000h, 0e9h, 036h, 001h, 08bh, 05eh, 00ah, 04bh, 083h, 0fbh, 003h, 00fh, 087h, 025h, 001h, 003h ; 0x02d0
        DB 0dbh, 02eh, 0ffh, 0a7h, 017h, 004h, 056h, 06ah, 064h, 016h, 08dh, 086h, 02eh, 0feh, 050h, 068h ; 0x02e0
        DB 000h, 001h                                  ; 0x02f0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x02f2 9a +st3 -> IMPORT#3:93 EMITTED
        DB 016h, 08dh, 086h, 02eh, 0feh, 050h, 016h, 08dh, 086h ; 0x02f7
        DB 02eh, 0ffh, 050h, 068h, 000h, 040h          ; 0x0300
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0306 9a +st3 -> IMPORT#2:74 EMITTED
        DB 03dh, 0ffh, 0ffh, 075h, 012h                ; 0x030b
        DB 056h, 01eh, 068h, 0e8h, 005h, 01eh, 068h, 00eh, 006h, 06ah, 010h ; 0x0310
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x031b 9a +st3 -> IMPORT#3:1 EMITTED
        DB 0ebh, 02fh, 016h, 08dh, 086h, 02eh, 0feh, 050h, 01eh, 068h, 0bah, 000h ; 0x0320
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x032c 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 01eh, 068h, 021h, 006h, 01eh, 068h, 029h, 006h, 01eh, 068h, 0bah, 000h ; 0x0331
        DB 01eh, 068h, 031h, 006h                      ; 0x0340
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x0344 9a +st3 -> IMPORT#2:129 EMITTED
        DB 056h, 06ah, 001h                            ; 0x0349
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x034c 9a +st3 -> IMPORT#3:88 EMITTED
        DB 0bfh, 001h, 000h, 0e9h, 0afh, 000h, 056h, 06ah, 000h ; 0x0351
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x035a 9a +st3 -> IMPORT#3:88 EMITTED
        DB 0bfh                                        ; 0x035f
        DB 001h, 000h, 0e9h, 0a1h, 000h, 06ah, 048h, 06ah, 000h, 016h, 08dh, 046h, 0b6h, 050h ; 0x0360
        CALL    FAR PTR @Op1_1410$qnv                  ; 0x036e 9a +st3 -> (1,0x1410) EMITTED
        DB 083h, 0c4h, 008h, 056h, 06ah, 064h, 016h, 08dh, 086h, 02eh, 0feh, 050h, 068h ; 0x0373
        DB 000h, 001h                                  ; 0x0380
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0382 9a +st3 -> IMPORT#3:93 EMITTED
        DB 066h, 0c7h, 046h, 0b6h, 048h, 000h, 000h, 000h, 089h ; 0x0387
        DB 076h, 0bah, 0a1h, 01ch, 034h, 089h, 046h, 0bch, 08ch, 05eh, 0c0h, 0c7h, 046h, 0beh, 03eh, 006h ; 0x0390
        DB 08dh, 086h, 02eh, 0feh, 08ch, 056h, 0d0h, 089h, 046h, 0ceh, 066h, 0c7h, 046h, 0d2h, 000h, 001h ; 0x03a0
        DB 000h, 000h, 08ch, 05eh, 0e4h, 0c7h, 046h, 0e2h, 070h, 006h, 066h, 0c7h, 046h, 0e6h, 004h, 058h ; 0x03b0
        DB 000h, 000h, 08ch, 05eh, 0f0h, 0c7h, 046h, 0eeh, 085h, 006h, 016h, 08dh, 046h, 0b6h, 050h ; 0x03c0
        CALL    FAR PTR @OpIMP_0000$qnv                ; 0x03cf 9a +st3 -> IMPORT#0:1 EMITTED
        DB 00bh, 0c0h, 074h, 00eh, 056h, 06ah, 064h, 016h, 08dh, 086h, 02eh, 0feh ; 0x03d4
        DB 050h                                        ; 0x03e0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x03e1 9a +st3 -> IMPORT#3:92 EMITTED
        DB 0bfh, 001h, 000h, 0ebh, 01bh, 056h, 0ffh, 036h, 0c4h, 001h ; 0x03e6
        DB 0ffh, 036h, 0c2h, 001h, 01eh, 068h, 089h, 006h, 06ah, 040h ; 0x03f0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x03fa 9a +st3 -> IMPORT#3:1 EMITTED
        DB 0bfh                                        ; 0x03ff
        DB 001h, 000h, 0ebh, 002h, 0ebh, 000h, 0ebh, 002h, 0ebh, 000h, 08bh, 0c7h, 05fh, 05eh, 08dh, 066h ; 0x0400
        DB 0feh, 01fh, 05dh, 04dh, 0cah, 00ah, 000h, 0e6h, 002h, 057h, 003h, 065h, 003h, 0ebh, 003h, 000h ; 0x0410
FN0420:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ah, 000h ; 0x0420
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x042d 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 006h, 0a3h, 0b6h, 04eh          ; 0x0432
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0438 9a +st3 -> IMPORT#3:60 EMITTED
        DB 0a3h, 0b8h, 04eh                            ; 0x043d
        DB 0c7h, 046h, 0e4h, 000h, 000h, 0c7h, 046h, 0e8h, 000h, 000h, 0c7h, 046h, 0e6h, 0ffh, 0ffh, 0c7h ; 0x0440; e8 -> 0x044a intra-cell
        DB 046h, 0eah, 000h, 000h, 0c7h, 046h, 0ech, 000h, 000h, 0a1h, 0b6h, 04eh, 089h, 046h, 0eeh, 0c7h ; 0x0450
        DB 046h, 0f0h, 000h, 000h, 0c7h, 046h, 0f2h, 000h, 000h, 0c7h, 046h, 0f4h, 000h, 000h, 066h, 0c7h ; 0x0460
        DB 046h, 0f6h, 000h, 000h, 000h, 000h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 0a2h, 006h, 016h, 08dh ; 0x0470
        DB 046h, 0e4h, 050h                            ; 0x0480
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0483 9a +st3 -> IMPORT#3:57 EMITTED
        DB 00bh, 0c0h, 075h, 00bh, 033h, 0c0h, 08dh, 066h ; 0x0488
        DB 0feh, 01fh, 05dh, 04dh, 0cah, 002h, 000h    ; 0x0490
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0497 9a ff ff 00 00 - st3 -> (2,0x0e34) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 0b8h, 001h, 000h, 08dh                      ; 0x049c
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cah, 002h, 000h ; 0x04a0
FN04a8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x04a8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x04b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04b4 9a +st3 -> (1,0x41cb) EMITTED
        DB 01eh, 068h, 0b6h, 006h, 0ffh, 036h, 0b6h    ; 0x04b9
        DB 04eh                                        ; 0x04c0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x04c1 9a +st3 -> IMPORT#3:403 EMITTED
        DB 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh          ; 0x04c6

; DEBT rows:
;   0x0233 st5 -> (2,0x0289) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0230 st2 -> (2,0x0000) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x044d st5 -> (2,0x0914) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0448 st2 -> (2,0x0914) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

SEG02C  ENDS
        END
