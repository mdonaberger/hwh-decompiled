; H04CCADB.ASM - HH16.EXE ord-2 cell [0x04cc,0x0adb) (1551 B of 6085; seg 2 gid 0x1008, variant band; the H-side chain, per-binary content).
; ; VARIANT BAND (re-measured this round, the exe_twin.py law): len HH16
;         6,085 / UNLOCK 179; fn walks 48/3 (the variant class - fn counts
;         EXPECTED to differ, NO relay correspondence); per-binary
;         DB-verbatim chains, each gated against its OWN binary (obj_gate
;         0-drift + chain-length equality).
; ord-2 SPEC NOTE (readout 003-bespoke-scope sec 2, re-measured): HH16 seg 2 = 6,085-B live exported code (entry-table law T ENTRY 1 = (2,0x0289) WINNETSETUPDIALOGPROC; the seg carries 63 cb and 45 family-prologue occurrences); UNLOCK seg 2 = the 179-B stub trio: 3 retf-terminated blocks, each opening with the 10-B family prologue 8c d0 90 45 55 8b ec 1e 8e d8, 4 fixdelta rows (3 x (1,0x41cb) CRT + 1 x (4,0x717)); NO H==U byte correspondence - H bodies from HH16 bytes, U bodies from UNLOCK bytes.
; Segment census (per binary): fns 48 H (4,220 B in fns) / 3 U (179 B in fns); fixups 182 H / 4 U; by-stype H st2 2 / st3 178 / st5 2; U st3 4. THE VARIANT LAW (readout 003-bespoke-scope sec 2): per-binary content, per-side cells, per-side gates (chain length + obj_gate 0-drift); the H chain mints EXACTLY the entry-table public @Op2_0289$qnv; the U trio mints none.
; zone md5 0e5cac2cdd9f2e6a20b3d4441baf8a04 fixups 56 span 1551 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x74, (22,*) x4, (25,*) x1, (33,*) x3, (38,*) x1, (4,*) x1, (IMP,*) x63 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; the entry-table public @Op2_0289$qnv is this chain's only mint (no @Op2_* EXT43 scaffolds exist)); IMP:x63 -> @OpIMP umbrellas (IMPORT#0/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 31 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x2 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING HANDOFF (NOT applied this round - ticket 006-exe-f4-2; wiring is the CEO round): TASM /ml /t; SEG02C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PA2A pad sits - the first OBJ after EXT43.OBJ in both RSPs, S43H16.RSP line 4 / S43UNL.RSP line 3; the S43PA2AH/S43PA2AU pads RETIRE in that round; DEF entry-table row for the HH16 side: WINNETSETUPDIALOGPROC @1 = (2,0x0289), served by this chain's public @Op2_0289$qnv; UNLOCK.DEF carries NO seg-2 export - entry table 3 movable, none in seg 2; ticket 006-exe-f4-2, wiring is the CEO round); WORD SEGDEF at the 0x04cc start; mints 0 (the entry-table mint law).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 006-exe-f4-2, org run 20261027-1100, lane ExeF4. THE VARIANT LAW: per-binary chains (HH16 live exported code vs UNLOCK stub trio), per-side obj_gate 0-drift + chain-length equality; wired by the CEO round (RSPs + S43.BAT + STAGE43.SH + DEF rows).

        .286

        EXTRN   @Op1_14b6$qnv:FAR
        EXTRN   @Op1_14f8$qnv:FAR
        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_32f7$qnv:FAR
        EXTRN   @Op1_392a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_4598$qnv:FAR
        EXTRN   @Op1_45f7$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

SEG02C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG02C

FN04cc:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x04cc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 032h, 001h ; 0x04d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04d9 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h                                  ; 0x04de
        DB 033h, 0f6h, 06ah, 05ch, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x04e0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x04ea 9a ff ff 00 00 - st3 -> (2,0x0649) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h                                        ; 0x04ef
        DB 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 008h, 0ffh ; 0x04f0
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ebh, 009h, 0ffh, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0500
        DB 016h, 08dh, 086h, 0cch, 0feh, 050h          ; 0x0510
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x0516 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 02eh                ; 0x051b
        DB 016h, 08dh, 086h, 0cch, 0feh, 050h          ; 0x0520
        CALL    FAR PTR @Op1_14f8$qnv                  ; 0x0526 9a +st3 -> (1,0x14f8) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h                ; 0x052b
        DB 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 007h, 0c4h, 05eh, 0fah, 026h, 0c6h ; 0x0530
        DB 007h, 000h, 08dh, 086h, 0cch, 0feh, 08ch, 056h, 0fch, 089h, 046h, 0fah, 0ebh, 019h, 0c4h, 05eh ; 0x0540
        DB 0fah, 026h, 08ah, 007h, 098h, 050h          ; 0x0550
        CALL    FAR PTR @Op1_392a$qnv                  ; 0x0556 9a +st3 -> (1,0x392a) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh                ; 0x055b
        DB 0fah, 026h, 088h, 007h, 0ffh, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 080h, 03fh, 000h, 075h, 0deh ; 0x0560
        DB 06ah, 000h, 01eh, 068h, 0cah, 006h, 016h, 08dh, 086h, 0cch, 0feh, 050h ; 0x0570
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x057c 9a ff ff 00 00 - st3 -> (2,0x09c4) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 00ah, 08bh, 0f0h, 00bh, 0f6h, 075h, 002h, 0ebh, 053h, 056h ; 0x0581
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x058d 9a ff ff 00 00 - st3 -> (2,0x124d) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 002h, 08bh, 0f8h, 00bh, 0ffh, 075h, 06fh, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0592
        DB 006h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah    ; 0x05a0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x05a7 9a ff ff 00 00 - st3 -> (2,0x06ba) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 008h, 089h                      ; 0x05ac
        DB 046h, 0f8h, 083h, 07eh, 0f8h, 020h, 073h, 00eh, 08bh, 046h, 0f8h, 05fh, 05eh, 08dh, 066h, 0feh ; 0x05b0
        DB 01fh, 05dh, 04dh, 0cah, 008h, 000h, 056h, 01eh, 068h, 0d6h, 006h, 016h, 08dh, 086h, 0cch, 0feh ; 0x05c0
        DB 050h                                        ; 0x05d0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x05d1 9a ff ff 00 00 - st3 -> (2,0x09c4) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 00ah, 08bh, 0f0h, 00bh, 0f6h, 075h, 00eh, 0b8h ; 0x05d6
        DB 0fbh, 0ffh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cah, 008h, 000h, 056h ; 0x05e0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x05ee 9a ff ff 00 00 - st3 -> (2,0x124d) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 002h, 08bh, 0f8h, 00bh, 0ffh, 075h, 00eh, 0b8h, 0fdh, 0ffh, 05fh ; 0x05f3
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cah, 008h, 000h ; 0x0600
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x060a 9a +st3 -> IMPORT#3:112 EMITTED
        DB 0ffh                                        ; 0x060f
        DB 076h, 008h, 0ffh, 076h, 006h, 01eh, 068h, 0e2h, 006h, 016h, 08dh, 086h, 0cch, 0feh, 050h ; 0x0610
        CALL    FAR PTR @Op1_32f7$qnv                  ; 0x061f 9a +st3 -> (1,0x32f7) EMITTED
        DB 083h, 0c4h, 00ch, 016h, 08dh, 086h, 0cch, 0feh, 050h, 057h, 056h ; 0x0624
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x062f 9a ff ff 00 00 - st3 -> (2,0x0da1) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 008h                            ; 0x0634
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0637 9a +st3 -> IMPORT#3:112 EMITTED
        DB 033h, 0c0h, 05fh, 05eh                      ; 0x063c
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cah, 008h, 000h ; 0x0640
FN0649:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0649
        DB 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h          ; 0x0650
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0656 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0c7h, 046h, 0f2h, 000h                ; 0x065b
        DB 000h, 000h, 000h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 0ebh, 015h, 066h, 08bh, 046h ; 0x0660
        DB 0f6h, 066h, 089h, 046h, 0f2h, 08bh, 046h, 0f8h, 08bh, 056h, 0f6h, 042h, 089h, 046h, 0fch, 089h ; 0x0670
        DB 056h, 0fah, 08ah, 046h, 00ah, 098h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0680
        CALL    FAR PTR @Op1_14f8$qnv                  ; 0x068d 9a +st3 -> (1,0x14f8) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h ; 0x0692
        DB 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 0c0h, 08bh, 056h, 0f4h ; 0x06a0
        DB 08bh, 046h, 0f2h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x06b0
FN06ba:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x06ba
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x06c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06c7 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 066h, 083h, 07eh                      ; 0x06cc
        DB 00ah, 000h, 074h, 071h, 068h, 006h, 002h    ; 0x06d0
        CALL    FAR PTR @Op1_4598$qnv                  ; 0x06d7 9a +st3 -> (1,0x4598) EMITTED
        DB 083h, 0c4h, 002h, 089h                      ; 0x06dc
        DB 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 057h, 0ffh, 076h, 008h, 0ffh ; 0x06e0
        DB 076h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x06f0
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x06f8 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x06fd
        DB 01eh, 068h, 0f5h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0700
        CALL    FAR PTR @Op1_14b6$qnv                  ; 0x070a 9a +st3 -> (1,0x14b6) EMITTED
        DB 083h                                        ; 0x070f
        DB 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0710
        CALL    FAR PTR @Op1_14b6$qnv                  ; 0x071e 9a +st3 -> (1,0x14b6) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 06ah, 005h ; 0x0723
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x072e 9a +st3 -> IMPORT#2:166 EMITTED
        DB 08bh, 0f0h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0733
        CALL    FAR PTR @Op1_45f7$qnv                  ; 0x073b 9a +st3 -> (1,0x45f7) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 00fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 06ah, 005h ; 0x0740
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x074d 9a +st3 -> IMPORT#2:166 EMITTED
        DB 08bh, 0f0h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0752
FN075e:
        DB 055h, 08bh                                  ; 0x075e
        DB 0ech, 033h, 0c0h                            ; 0x0760
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0763 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 004h                            ; 0x0768
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x076b 9a ff ff 00 00 - st3 -> (2,0x120e) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 002h, 00bh, 0c0h, 075h, 004h, 033h, 0c0h, 05dh, 0c3h, 0b8h, 001h, 000h, 05dh, 0c3h ; 0x0770
FN0780:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 072h, 001h ; 0x0780
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x078d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 008h, 057h          ; 0x0792
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0798 9a ff ff 00 00 - st3 -> (2,0x120e) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 002h                            ; 0x079d
        DB 08bh, 0f0h, 06ah, 000h, 057h                ; 0x07a0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x07a5 9a ff ff 00 00 - st3 -> (2,0x1504) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 004h, 0ffh, 076h, 006h          ; 0x07aa
        DB 057h                                        ; 0x07b0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x07b1 9a +st3 -> IMPORT#3:12 EMITTED
        DB 083h, 03eh, 0f8h, 006h, 000h, 074h, 04ch, 0ffh, 076h, 00ah ; 0x07b6
        DB 016h, 08dh, 086h, 0feh, 0feh, 050h, 068h, 0ffh, 000h ; 0x07c0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x07c9 9a +st3 -> IMPORT#3:271 EMITTED
        DB 066h, 08bh                                  ; 0x07ce
        DB 046h, 00ah, 066h, 0c1h, 0e8h, 010h, 050h, 016h, 08dh, 086h, 0dch, 0feh, 050h, 06ah, 020h ; 0x07d0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x07df 9a +st3 -> IMPORT#3:271 EMITTED
        DB 016h, 08dh, 086h, 0dch, 0feh, 050h, 016h, 08dh, 086h, 0feh, 0feh, 050h ; 0x07e4
        DB 057h, 0ffh, 076h, 006h                      ; 0x07f0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x07f4 9a ff ff 00 00 - st3 -> (2,0x1108) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 00ch, 00bh, 0c0h, 075h, 000h    ; 0x07f9
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0f7h, 046h, 00ah, 000h, 080h, 075h, 057h ; 0x0800
        DB 01eh, 068h, 01bh, 007h, 016h, 08dh, 086h, 08ch, 0feh, 050h ; 0x0810
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x081a 9a +st3 -> (1,0x156c) EMITTED
        DB 083h                                        ; 0x081f
        DB 0c4h, 008h, 01eh, 083h, 0feh, 001h, 075h, 005h, 0b8h, 020h, 007h, 0ebh, 02bh, 083h, 0feh, 002h ; 0x0820
        DB 075h, 005h, 0b8h, 028h, 007h, 0ebh, 021h, 083h, 0feh, 003h, 075h, 005h, 0b8h, 032h, 007h, 0ebh ; 0x0830
        DB 017h, 083h, 0feh, 004h, 075h, 005h, 0b8h, 038h, 007h, 0ebh, 00dh, 083h, 0feh, 005h, 075h, 005h ; 0x0840
        DB 0b8h, 041h, 007h, 0ebh, 003h, 0b8h, 04ah, 007h, 050h, 016h, 08dh, 086h, 08ch, 0feh, 050h ; 0x0850
        CALL    FAR PTR @Op1_14b6$qnv                  ; 0x085f 9a +st3 -> (1,0x14b6) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0deh, 04bh, 083h, 0fbh, 004h, 077h, 033h, 003h ; 0x0864
        DB 0dbh, 02eh, 0ffh, 0a7h, 0abh, 008h, 066h, 08bh, 046h, 00ah, 066h, 0c1h, 0e8h, 010h, 00bh, 0c0h ; 0x0870
        DB 074h, 00eh, 066h, 08bh, 046h, 00ah, 066h, 0c1h, 0e8h, 010h, 050h ; 0x0880
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x088b 9a +st3 -> IMPORT#3:269 EMITTED
        DB 0ebh, 010h, 066h, 08bh, 046h, 00ah, 066h, 0c1h, 0e8h, 010h, 050h ; 0x0890
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x089b 9a +st3 -> IMPORT#2:17 EMITTED
        DB 0ebh, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 076h, 008h, 076h, 008h, 076h ; 0x08a0
        DB 008h, 076h, 008h, 092h, 008h                ; 0x08b0
FN08b5:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x08b5
        DB 0c0h                                        ; 0x08c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08c1 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 006h, 08bh, 07eh, 008h, 057h, 056h ; 0x08c6
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x08d0 9a ff ff 00 00 - st3 -> (2,0x1347) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 004h, 00bh, 0c0h, 075h, 00dh, 057h, 068h, 0e1h, 003h ; 0x08d5
        DB 056h, 066h, 06ah, 000h                      ; 0x08e0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x08e4 9a +st3 -> IMPORT#3:110 EMITTED
        DB 057h, 056h                                  ; 0x08e9
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x08eb 9a ff ff 00 00 - st3 -> (2,0x13ec) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 004h, 056h                      ; 0x08f0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x08f4 9a ff ff 00 00 - st3 -> (2,0x13a3) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 002h, 00bh, 0c0h, 075h, 006h    ; 0x08f9
        DB 056h                                        ; 0x0900
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0901 9a +st3 -> IMPORT#3:53 EMITTED
        DB 033h, 0f6h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh, 05fh, 05eh ; 0x0906
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0910
FN0914:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0914
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0920 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00eh, 08bh, 07eh, 00ah, 08bh, 046h, 00ch ; 0x0925
        DB 03dh, 0e4h, 003h, 074h, 015h, 077h, 00ch, 03dh, 013h, 001h, 074h, 029h, 03dh, 0e1h, 003h, 074h ; 0x0930
        DB 058h, 0ebh, 06bh, 03dh, 0e5h, 003h, 074h, 037h, 0ebh, 064h, 06ah, 000h, 066h, 0ffh, 076h, 006h ; 0x0940
        DB 057h, 056h, 00eh, 0e8h, 02ah, 0feh, 083h, 0c4h, 00ah, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 01fh ; 0x0950; e8 -> 0x0780 intra-cell
        DB 05dh, 04dh, 0cah, 00ah, 000h, 06ah, 001h, 066h, 06ah, 000h, 057h, 056h, 00eh, 0e8h, 010h, 0feh ; 0x0960; e8 -> 0x0780 intra-cell
        DB 083h, 0c4h, 00ah, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cah, 00ah, 000h, 066h ; 0x0970
        DB 0ffh, 076h, 006h, 057h, 056h                ; 0x0980
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0985 9a ff ff 00 00 - st3 -> (2,0x0b97) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 008h, 033h, 0d2h, 033h          ; 0x098a
        DB 0c0h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cah, 00ah, 000h, 057h, 056h, 00eh, 0e8h, 016h, 0ffh, 083h ; 0x0990; e8 -> 0x08b5 intra-cell
        DB 0c4h, 004h, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cah, 00ah, 000h, 056h, 0ffh ; 0x09a0
        DB 076h, 00ch, 057h, 066h, 0ffh, 076h, 006h    ; 0x09b0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x09b7 9a +st3 -> IMPORT#3:107 EMITTED
        DB 05fh, 05eh, 01fh, 05dh                      ; 0x09bc
        DB 04dh, 0cah, 00ah, 000h                      ; 0x09c0
FN09c4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h ; 0x09c4
        DB 000h                                        ; 0x09d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09d1 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00eh, 00bh, 0f6h, 075h, 039h, 01eh ; 0x09d6
        DB 068h, 04ch, 007h, 01eh, 068h, 060h, 007h, 066h, 068h, 000h, 000h, 000h, 040h, 06ah, 000h, 06ah ; 0x09e0
        DB 000h, 06ah, 000h, 06ah, 000h, 0ffh, 036h, 0b8h, 04eh, 06ah, 000h, 0ffh, 036h, 0b6h, 04eh, 066h ; 0x09f0
        DB 06ah, 000h                                  ; 0x0a00
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0a02 9a +st3 -> IMPORT#3:41 EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 00bh, 033h, 0c0h, 05fh ; 0x0a07
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h, 080h, 03fh, 000h, 075h ; 0x0a10
        DB 004h, 033h, 0c0h, 0ebh, 00bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0a20
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0a2b 9a +st3 -> IMPORT#3:268 EMITTED
        DB 08bh, 0f8h, 0c4h, 05eh, 00ah, 026h, 080h, 03fh, 000h, 075h, 004h, 033h, 0c0h, 0ebh, 00bh, 0ffh ; 0x0a30
        DB 076h, 00ch, 0ffh, 076h, 00ah                ; 0x0a40
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0a45 9a +st3 -> IMPORT#3:268 EMITTED
        DB 089h, 046h, 0fch, 0c7h, 006h, 0f8h          ; 0x0a4a
        DB 006h, 001h, 000h, 06ah, 0ffh, 068h, 0e0h, 003h, 056h, 066h, 00fh, 0b7h, 0c7h, 066h, 00fh, 0b7h ; 0x0a50
        DB 056h, 0fch, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 066h, 050h ; 0x0a60
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0a6b 9a +st3 -> IMPORT#3:111 EMITTED
        DB 089h, 056h, 0fah, 089h, 046h, 0f8h, 0c7h, 006h, 0f8h, 006h, 000h, 000h, 00bh, 0ffh, 074h, 006h ; 0x0a70
        DB 057h                                        ; 0x0a80
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0a81 9a +st3 -> IMPORT#3:269 EMITTED
        DB 083h, 07eh, 0fch, 000h, 074h, 008h, 0ffh, 076h, 0fch ; 0x0a86
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0a8f 9a +st3 -> IMPORT#3:269 EMITTED
        DB 08bh, 0c6h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0a94
FN0a9f:
        DB 08ch                                        ; 0x0a9f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0aa0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0aab 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 006h, 08bh, 07eh, 008h, 057h, 056h ; 0x0ab0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0aba 9a ff ff 00 00 - st3 -> (2,0x14a1) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h                                        ; 0x0abf
        DB 0c4h, 004h, 057h, 068h, 0e1h, 003h, 056h, 066h, 06ah, 000h ; 0x0ac0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0aca 9a +st3 -> IMPORT#3:110 EMITTED
        DB 05fh                                        ; 0x0acf
        DB 05eh, 01fh, 05dh, 04dh, 0cbh, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0ad0

SEG02C  ENDS
        END
