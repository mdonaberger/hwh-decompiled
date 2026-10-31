; U2214852.ASM - UNLOCK.EXE ord-1 _TEXT band cell [0x4221,0x4852) (1585 B
;         of 21366; band [0x09f7,0x5376) after the 2551-B C0W head; the
;         U-side chain, correspondence by chain index).
; ; BAND TWIN (re-measured this round, the exe_twin.py law + gt_f3b.py):
;         len 21,366 / 21,366 (delta +0, NO staircase - span and fixup
;         SITE tables equal per side); band fixups 355/355 sites EQUAL;
;         754 B differ in-band (737 outside fixup windows, in 199 small
;         in-place clusters) - PER-SIDE CELLS; the single fixup TARGET
;         diff: site 0x3f1c -> (43,0x4bb2) H / (43,0x43b4) U (DGROUP debt,
;         rides RAW).
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells,
;         DB-verbatim from each binary's own iso window; EMITTED
;         cross-segment rows carry that side's targets - the EXT43 union
;         covers H u U).
; Band census: band fn starts 148/148 EQUAL (seg total 157/157, 9
;         head-region); band fixups 355 H / 355 U; by-stype H st2 11 / st3
;         105 / st5 239; U st2 11 / st3 105 / st5 239. THE BAND LAW:
;         per-side cells + the zone gate (head + band = [0,21366) exact).
; zone md5 15bd8be05abf0adf73db01d4a3cfc296 fixups 11 span 1585 B
; DEBT CLASSES (UNL side, band window): st3 -> (40,*) x31, (41,*) x2
;         (neighbor providers = the wired SEG40C/SEG41C cells + the
;         new-scaffold list in the demand JSON); IMP:x251 -> @OpIMP
;         umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB
;         rows); st2 x11 + st5 x239 imm/base lits ride RAW (target-true,
;         EXE DGROUP cutover rebind); ; ZERO self 9a far-calls in the band
;         (no fold sites)
; WIRING (CEO round, ticket 007-exe-f3-1): TASM /ml /t; the cell FOLDS
;         into _TEXT (directive identical to C0W's RULES.ASI law and
;         EXT43's; no inter-module pad, EXT43 proved at the odd 0x09f7
;         boundary); RSP graft in the cell-run before EXT43.OBJ; mints 13
;         (the band mint law: every walked fn start of this side in-band;
;         shadowed @Op1_* scaffolds retire per the demand JSON).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only;
;         gated by obj_gate.py --asm (TASM-truth). Ticket 007-exe-f3-1,
;         org run 20261027-1100, lane ExeF3. THE BAND LAW: per-side
;         cells folding into the C0W-head _TEXT segment (the EXT43
;         fold precedent, no inter-module pad); the head zone
;         [0,0x09f7) is C0W/DGMAIN/DGD scope, probe-closed. NO
;         wiring, NO BOOT (CEO round applies the RSP graft).

        .286


        EXTRN   GLOBALALLOC:FAR
        EXTRN   GLOBALFREE:FAR
        EXTRN   GLOBALHANDLE:FAR
        EXTRN   GLOBALLOCK:FAR
        EXTRN   GLOBALREALLOC:FAR
        EXTRN   GLOBALSIZE:FAR
        EXTRN   GLOBALUNLOCK:FAR

        PUBLIC  @Op1_4221$qnv
        PUBLIC  @Op1_4263$qnv
        PUBLIC  @Op1_4473$qnv
        PUBLIC  @Op1_4533$qnv
        PUBLIC  @Op1_4552$qnv
        PUBLIC  @Op1_4598$qnv
        PUBLIC  @Op1_456e$qnv
        PUBLIC  @Op1_45b4$qnv
        PUBLIC  @Op1_45b1$qnv
        PUBLIC  @Op1_45d6$qnv
        PUBLIC  @Op1_4831$qnv
        PUBLIC  @Op1_45f7$qnv
        PUBLIC  @Op1_4614$qnv
        PUBLIC  @Op1_465b$qnv
        PUBLIC  @Op1_46e0$qnv
        PUBLIC  @Op1_4712$qnv
        PUBLIC  @Op1_480f$qnv

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN4221:
@Op1_4221$qnv:                          ; = FN4221 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 004h, 056h, 057h, 006h, 057h, 0e8h, 0cfh, 0ffh, 08ch ; 0x4221
        DB 046h, 0feh, 089h, 07eh, 0fch, 026h, 0c4h, 03dh, 0ebh, 00eh, 026h, 0ffh, 035h, 026h, 0ffh, 075h ; 0x4230
; e8 -> 0x456d intra-cell (from 0x4240)
        DB 002h, 090h, 00eh, 0e8h, 027h, 003h, 007h, 05fh, 08ch, 0c0h, 00bh, 0c7h, 075h, 0ech, 0c4h, 07eh ; 0x4240
        DB 0fch, 026h, 089h, 005h, 026h, 089h, 045h, 002h, 026h, 089h, 045h, 004h, 05fh, 05eh, 08bh, 0e5h ; 0x4250
        DB 05dh, 04dh, 0cbh                            ; 0x4260
FN4263:
@Op1_4263$qnv:                          ; = FN4263 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 018h, 089h, 056h, 0f6h, 089h, 046h, 0f4h ; 0x4263
        DB 08bh, 00eh, 045h, 000h, 081h, 0e1h, 0bfh, 0dfh, 075h, 02bh, 005h, 007h, 000h, 083h, 0d2h, 000h ; 0x4270
        DB 024h, 0fch, 083h, 0fah, 000h, 075h, 01eh, 089h, 046h, 0feh, 0e8h, 071h, 0ffh, 08ch, 046h, 0fah ; 0x4280
        DB 089h, 07eh, 0f8h, 08ch, 0c0h, 00bh, 0c7h, 074h, 00ch, 08bh, 046h, 0feh, 0c4h, 07eh, 0f8h, 026h ; 0x4290
        DB 0c4h, 03dh, 0e9h, 0a3h, 000h, 0e9h, 02ah, 001h, 01eh, 08ch, 046h, 0f2h, 089h, 07eh, 0f0h, 083h ; 0x42a0
        DB 0efh, 004h, 026h, 08bh, 07dh, 002h, 08ch, 046h, 0eeh, 089h, 07eh, 0ech, 0c5h, 076h, 0f8h, 08bh ; 0x42b0
        DB 04ch, 002h, 08bh, 01ch, 08ch, 0c0h, 03bh, 0c1h, 075h, 004h, 03bh, 0fbh, 074h, 05fh, 026h, 08bh ; 0x42c0
        DB 04dh, 002h, 026h, 08bh, 01dh, 089h, 04eh, 0eah, 089h, 05eh, 0e8h, 08bh, 0c1h, 00bh, 0c3h, 074h ; 0x42d0
        DB 012h, 08eh, 0d9h, 08bh, 0f3h, 026h, 08bh, 055h, 006h, 026h, 08bh, 045h, 004h, 089h, 054h, 006h ; 0x42e0
        DB 089h, 044h, 004h, 026h, 08bh, 055h, 006h, 026h, 08bh, 075h, 004h, 08eh, 0dah, 089h, 04ch, 002h ; 0x42f0
        DB 089h, 01ch, 026h, 0c7h, 045h, 006h, 000h, 000h, 026h, 0c7h, 045h, 004h, 000h, 000h, 0c5h, 076h ; 0x4300
        DB 0f8h, 08bh, 04ch, 002h, 08bh, 01ch, 026h, 089h, 04dh, 002h, 026h, 089h, 01dh, 08eh, 0d9h, 08ch ; 0x4310
        DB 047h, 006h, 089h, 07fh, 004h, 08eh, 05eh, 0fah, 08ch, 044h, 002h, 089h, 03ch, 08eh, 046h, 0f2h ; 0x4320
; e8 -> 0x43f5 intra-cell (from 0x4330)
        DB 08bh, 07eh, 0f0h, 01fh, 0e9h, 0aeh, 000h, 026h, 039h, 045h, 00ch, 072h, 008h, 0e8h, 0b5h, 000h ; 0x4330
        DB 073h, 003h, 0e9h, 063h, 0ffh, 026h, 0c4h, 03dh, 08ch, 0c2h, 00bh, 0d7h, 075h, 0e9h, 08bh, 046h ; 0x4340
; e8 -> 0x4533 intra-cell (from 0x4350)
        DB 0feh, 03dh, 0f0h, 00fh, 077h, 069h, 0b8h, 000h, 010h, 050h, 033h, 0d2h, 090h, 00eh, 0e8h, 0d2h ; 0x4350
        DB 001h, 08eh, 0c2h, 08bh, 0f8h, 05bh, 08ch, 0c0h, 00bh, 0c7h, 074h, 064h, 01eh, 0c5h, 076h, 0f8h ; 0x4360
        DB 0c5h, 034h, 026h, 089h, 035h, 026h, 08ch, 05dh, 002h, 08ch, 0d8h, 00bh, 0c6h, 074h, 006h, 089h ; 0x4370
        DB 07ch, 004h, 08ch, 044h, 006h, 0c5h, 076h, 0f8h, 0ffh, 044h, 004h, 089h, 03ch, 08ch, 044h, 002h ; 0x4380
        DB 01fh, 033h, 0c0h, 026h, 089h, 045h, 004h, 026h, 089h, 045h, 006h, 026h, 089h, 041h, 0feh, 026h ; 0x4390
        DB 089h, 05dh, 008h, 083h, 0ebh, 010h, 026h, 089h, 05dh, 00ch, 08dh, 075h, 00eh, 026h, 089h, 075h ; 0x43a0
        DB 00ah, 043h, 026h, 089h, 01ch, 026h, 089h, 044h, 002h, 08bh, 046h, 0feh, 0e9h, 0ddh, 0feh, 033h ; 0x43b0
        DB 0d2h, 005h, 00fh, 001h, 083h, 0d2h, 000h, 083h, 0fah, 000h, 075h, 006h, 032h, 0c0h, 0ebh, 089h ; 0x43c0
; e8 -> 0x4533 intra-cell (from 0x43d0)
        DB 0ebh, 00fh, 08bh, 056h, 0f6h, 08bh, 046h, 0f4h, 090h, 00eh, 0e8h, 056h, 001h, 00bh, 0c0h, 075h ; 0x43d0
; e8 -> 0x456d intra-cell (from 0x43e0)
        DB 009h, 08eh, 0c2h, 08bh, 0f8h, 08bh, 0e5h, 05dh, 04dh, 0cbh, 090h, 00eh, 0e8h, 07eh, 001h, 033h ; 0x43e0
        DB 0d2h, 033h, 0c0h, 0ebh, 0ech, 026h, 08bh, 05dh, 00ah, 08dh, 055h, 00ah, 026h, 08bh, 037h, 04eh ; 0x43f0
        DB 03bh, 0c6h, 076h, 022h, 026h, 08bh, 008h, 0f6h, 0c1h, 001h, 074h, 00eh, 049h, 026h, 001h, 00fh ; 0x4400
        DB 026h, 08bh, 048h, 002h, 026h, 089h, 04fh, 002h, 0ebh, 0e2h, 08dh, 057h, 002h, 026h, 08bh, 05fh ; 0x4410
        DB 002h, 00bh, 0dbh, 075h, 0d7h, 0c3h, 026h, 029h, 045h, 00ch, 026h, 08bh, 00fh, 049h, 02bh, 0c8h ; 0x4420
        DB 074h, 016h, 08bh, 0d7h, 08bh, 0fbh, 003h, 0f9h, 026h, 089h, 005h, 026h, 089h, 055h, 002h, 041h ; 0x4430
        DB 026h, 089h, 00fh, 083h, 0c7h, 004h, 0f9h, 0c3h, 026h, 0ffh, 00fh, 026h, 08bh, 04fh, 002h, 026h ; 0x4440
        DB 089h, 07fh, 002h, 08bh, 0fah, 026h, 089h, 00dh, 08dh, 07fh, 004h, 0f9h, 0c3h, 00bh, 0ffh, 074h ; 0x4450
; e8 -> 0x4584 intra-cell (from 0x4460)
        DB 00ch, 083h, 0efh, 004h, 033h, 0d2h, 026h, 08bh, 005h, 02dh, 004h, 000h, 0cbh, 090h, 00eh, 0e8h ; 0x4460
        DB 012h, 001h, 0cbh                            ; 0x4470
FN4473:
@Op1_4473$qnv:                          ; = FN4473 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 004h, 00bh, 0ffh, 074h, 034h, 006h, 057h ; 0x4473
        DB 0e8h, 07bh, 0fdh, 08ch, 046h, 0feh, 089h, 07eh, 0fch, 05fh, 007h, 083h, 0efh, 004h, 026h, 08bh ; 0x4480
        DB 05dh, 002h, 026h, 08bh, 005h, 026h, 001h, 047h, 00ch, 026h, 08bh, 047h, 008h, 02dh, 010h, 000h ; 0x4490
        DB 026h, 03bh, 047h, 00ch, 074h, 028h, 026h, 0ffh, 005h, 08dh, 057h, 00ah, 026h, 08bh, 077h, 00ah ; 0x44a0
        DB 0ebh, 00dh, 0ebh, 075h, 03bh, 0f7h, 077h, 00bh, 08dh, 054h, 002h, 026h, 08bh, 074h, 002h, 00bh ; 0x44b0
        DB 0f6h, 075h, 0f1h, 026h, 089h, 075h, 002h, 08bh, 0f2h, 026h, 089h, 03ch, 0ebh, 060h, 006h, 057h ; 0x44c0
        DB 0c4h, 07eh, 0fch, 026h, 083h, 07dh, 004h, 001h, 05fh, 007h, 076h, 0cah, 01eh, 026h, 0c5h, 037h ; 0x44d0
        DB 08ch, 0d8h, 026h, 08bh, 07fh, 004h, 026h, 08bh, 057h, 006h, 00bh, 0c6h, 074h, 006h, 089h, 07ch ; 0x44e0
        DB 004h, 089h, 054h, 006h, 08ch, 0d9h, 08eh, 0dah, 00bh, 0d7h, 074h, 01ah, 089h, 035h, 089h, 04dh ; 0x44f0
; e8 -> 0x456d intra-cell (from 0x4500)
        DB 002h, 01fh, 08bh, 0fbh, 090h, 00eh, 0e8h, 064h, 000h, 006h, 057h, 0c4h, 07eh, 0fch, 026h, 0ffh ; 0x4500
        DB 04dh, 004h, 05fh, 007h, 0ebh, 018h, 01fh, 006h, 057h, 0c4h, 07eh, 0fch, 026h, 089h, 035h, 026h ; 0x4510
; e8 -> 0x456d intra-cell (from 0x4520)
        DB 089h, 04dh, 002h, 05fh, 007h, 0ebh, 0dbh, 0ebh, 005h, 090h, 00eh, 0e8h, 03fh, 000h, 08bh, 0e5h ; 0x4520
        DB 05dh, 04dh, 0cbh                            ; 0x4530
FN4533:
@Op1_4533$qnv:                          ; = FN4533 (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 083h, 0ech, 002h, 089h, 046h, 0feh, 08ch, 0d0h, 053h, 08ch ; 0x4533
        DB 0dbh, 03bh, 0c3h, 05bh, 0b8h, 002h, 000h, 074h, 003h, 00dh, 000h, 020h, 050h, 08bh, 046h, 0feh ; 0x4540
        DB 052h, 050h                                  ; 0x4550
@Op1_4552$qnv:                           ; = iso 0x4552 (the 017 §2.2 label-round Tier B public)
        CALL    FAR PTR GLOBALALLOC              ; 0x4552 9a +st3 -> KERNEL.f RELIT (step 2b; was REVERT2LIT)
        DB 00bh, 0c0h, 074h, 00eh, 050h                ; 0x4557
        CALL    FAR PTR GLOBALLOCK               ; 0x455c 9a +st3 -> KERNEL.12 RELIT (step 2b; was REVERT2LIT)
        DB 00bh, 0c0h, 075h, 004h, 08bh, 0e5h, 05dh, 0cbh, 033h, 0d2h, 0ebh, 0f8h, 006h ; 0x4561
@Op1_456e$qnv:                           ; = iso 0x456e (the 017 §2.2 label-round Tier B public)
        CALL    FAR PTR GLOBALHANDLE             ; 0x456e 9a +st3 -> KERNEL.15 RELIT (step 2b; was REVERT2LIT)
        DB 00bh, 0c0h, 074h, 00ch, 050h, 050h          ; 0x4573
        CALL    FAR PTR GLOBALUNLOCK             ; 0x4579 9a +st3 -> KERNEL.13 RELIT (step 2b; was REVERT2LIT)
        CALL    FAR PTR GLOBALFREE               ; 0x457e 9a +st3 -> KERNEL.11 RELIT (step 2b; was REVERT2LIT)
        DB 0cbh, 006h                                  ; 0x4583
        CALL    FAR PTR GLOBALHANDLE             ; 0x4585 9a +st3 -> KERNEL.15 RELIT (step 2b; was REVERT2LIT)
        DB 00bh, 0c0h, 074h, 007h, 050h                ; 0x458a
        CALL    FAR PTR GLOBALSIZE               ; 0x458f 9a +st3 -> KERNEL.14 RELIT (step 2b; was REVERT2LIT)
        DB 0cbh, 033h, 0d2h, 0cbh                      ; 0x4594
FN4598:
@Op1_4598$qnv:                          ; = FN4598 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0ffh, 036h ; 0x4598
; e8 -> 0x4614 intra-cell (from 0x45a0)
        DB 045h, 000h, 06ah, 000h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 068h, 000h, 083h, 0c4h, 006h, 05fh ; 0x45a0
        DB 05eh ; 0x45b0
@Op1_45b1$qnv:                           ; = iso 0x45b1 (the 017 §2.2 label-round Tier B public)
        DB 05dh, 04dh, 0cbh ; 0x45b1
FN45b4:
@Op1_45b4$qnv:                          ; = FN45B4 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0ffh, 036h, 045h, 000h, 06ah, 000h ; 0x45b4
; e8 -> 0x4712 intra-cell (from 0x45c0)
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 044h, 001h, 083h, 0c4h ; 0x45c0
        DB 00ah, 05fh, 05eh, 05dh, 04dh, 0cbh          ; 0x45d0
FN45d6:
@Op1_45d6$qnv:                          ; = FN45D6 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0ffh, 036h, 045h, 000h ; 0x45d6
; e8 -> 0x465b intra-cell (from 0x45e0)
        DB 06ah, 000h, 0ffh, 076h, 008h, 06ah, 000h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 06ch, 000h, 083h ; 0x45e0
        DB 0c4h, 00ah, 05fh, 05eh, 05dh, 04dh, 0cbh    ; 0x45f0
FN45f7:
@Op1_45f7$qnv:                          ; = FN45F7 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0ffh, 036h, 045h ; 0x45f7
; e8 -> 0x46e0 intra-cell (from 0x4600)
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0d4h, 000h, 083h, 0c4h, 006h, 05fh ; 0x4600
        DB 05eh, 05dh, 04dh, 0cbh                      ; 0x4610
FN4614:
@Op1_4614$qnv:                          ; = FN4614 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 006h, 056h, 057h, 08bh, 046h, 006h ; 0x4614
        DB 00bh, 046h, 008h, 075h, 006h, 033h, 0d2h, 033h, 0c0h, 0ebh, 02bh, 0a1h, 045h, 000h, 089h, 046h ; 0x4620
        DB 0feh, 08bh, 046h, 00ah, 0a3h, 045h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 056h, 090h, 00eh ; 0x4630
; e8 -> 0x4263 intra-cell (from 0x4640)
        DB 0e8h, 020h, 0fch, 05eh, 08ch, 046h, 0fch, 089h, 07eh, 0fah, 08bh, 046h, 0feh, 0a3h, 045h, 000h ; 0x4640
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x4650
FN465b:
@Op1_465b$qnv:                          ; = FN465B (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h                ; 0x465b
        DB 0ech, 00ah, 056h, 057h, 08bh, 04eh, 00ch, 08bh, 05eh, 00ah, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x4660
        DB 0e8h, 0cfh, 0f3h, 089h, 056h, 0feh, 089h, 046h, 0fch, 00bh, 046h, 0feh, 075h, 006h, 033h, 0d2h ; 0x4670
        DB 033h, 0c0h, 0ebh, 057h, 0a1h, 045h, 000h, 089h, 046h, 0fah, 08bh, 046h, 00eh, 00dh, 040h, 000h ; 0x4680
; e8 -> 0x4263 intra-cell (from 0x4690)
        DB 0a3h, 045h, 000h, 08bh, 056h, 0feh, 08bh, 046h, 0fch, 056h, 090h, 00eh, 0e8h, 0c4h, 0fbh, 05eh ; 0x4690
        DB 08ch, 046h, 0f8h, 089h, 07eh, 0f6h, 083h, 07eh, 0feh, 000h, 077h, 023h, 072h, 006h, 083h, 07eh ; 0x46a0
        DB 0fch, 0ffh, 073h, 01bh, 08bh, 046h, 0f6h, 00bh, 046h, 0f8h, 074h, 013h, 0ffh, 076h, 0fch, 06ah ; 0x46b0
        DB 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 090h, 00eh, 0e8h, 08ch, 0cbh, 083h, 0c4h, 008h, 08bh ; 0x46c0
        DB 046h, 0fah, 0a3h, 045h, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x46d0
FN46e0:
@Op1_46e0$qnv:                          ; = FN46E0 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 002h, 056h, 057h, 08bh, 046h, 006h, 00bh, 046h, 008h, 074h ; 0x46e0
        DB 01ch, 0a1h, 045h, 000h, 089h, 046h, 0feh, 08bh, 046h, 00ah, 0a3h, 045h, 000h, 0c4h, 07eh, 006h ; 0x46f0
; e8 -> 0x4473 intra-cell (from 0x4700)
        DB 056h, 090h, 00eh, 0e8h, 06dh, 0fdh, 05eh, 08bh, 046h, 0feh, 0a3h, 045h, 000h, 05fh, 05eh, 0c9h ; 0x4700
        DB 04dh, 0cbh                                  ; 0x4710
FN4712:
@Op1_4712$qnv:                          ; = FN4712 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 008h, 056h, 057h, 08bh, 046h, 006h, 00bh, 046h ; 0x4712
; e8 -> 0x4614 intra-cell (from 0x4720)
        DB 008h, 075h, 013h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 0e4h, 0feh ; 0x4720
        DB 083h, 0c4h, 006h, 0e9h, 0d4h, 000h, 08bh, 046h, 00ah, 00bh, 046h, 00ch, 075h, 013h, 0ffh, 076h ; 0x4730
; e8 -> 0x46e0 intra-cell (from 0x4740)
        DB 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 095h, 0ffh, 083h, 0c4h, 006h, 0e9h, 0b5h ; 0x4740
        DB 000h, 083h, 07eh, 006h, 000h, 075h, 03dh, 0ffh, 076h, 008h ; 0x4750
        CALL    FAR PTR GLOBALHANDLE             ; 0x475a 9a +st3 -> KERNEL.15 RELIT (step 2b; was REVERT2LIT)
        DB 089h                                        ; 0x475f
        DB 046h, 0feh, 00bh, 0c0h, 075h, 003h, 0e9h, 09dh, 000h, 050h ; 0x4760
        CALL    FAR PTR GLOBALUNLOCK             ; 0x476a 9a +st3 -> KERNEL.13 RELIT (step 2b; was REVERT2LIT)
        DB 0ffh                                        ; 0x476f
        DB 076h, 0feh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b8h, 002h, 000h, 00bh, 006h, 045h, 000h, 050h ; 0x4770
        CALL    FAR PTR GLOBALREALLOC            ; 0x4780 9a +st3 -> KERNEL.10 RELIT (step 2b; was REVERT2LIT)
        DB 089h, 046h, 0feh, 00bh, 0c0h, 074h, 07ah, 050h ; 0x4785
        CALL    FAR PTR GLOBALLOCK               ; 0x478d 9a +st3 -> KERNEL.12 RELIT (step 2b; was REVERT2LIT)
; e8 -> 0x4614 intra-cell (from 0x4792)
        DB 0ebh, 076h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 073h ; 0x4792
        DB 0feh, 083h, 0c4h, 006h, 089h, 056h, 0feh, 089h, 046h, 0fch, 00bh, 046h, 0feh, 074h, 057h, 0c4h ; 0x47a0
; e8 -> 0x445d intra-cell (from 0x47b0)
        DB 07eh, 006h, 056h, 090h, 00eh, 0e8h, 0a5h, 0fch, 05eh, 089h, 056h, 0fah, 089h, 046h, 0f8h, 08bh ; 0x47b0
        DB 056h, 00ch, 08bh, 046h, 00ah, 03bh, 056h, 0fah, 072h, 00ch, 077h, 005h, 03bh, 046h, 0f8h, 076h ; 0x47c0
        DB 005h, 08bh, 046h, 0f8h, 0ebh, 003h, 08bh, 046h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x47d0
        DB 0ffh, 076h, 0feh, 0ffh, 076h, 0fch, 090h, 00eh, 0e8h, 01fh, 0cah, 083h, 0c4h, 00ah, 0ffh, 076h ; 0x47e0
; e8 -> 0x46e0 intra-cell (from 0x47f0)
        DB 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e5h, 0feh, 083h, 0c4h, 006h, 08bh, 056h ; 0x47f0
        DB 0feh, 08bh, 046h, 0fch, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x4800
FN480f:
@Op1_480f$qnv:                          ; = FN480F (the ord-1 band wiring public, the band mint law)
        DB 055h                                        ; 0x480f
        DB 08bh, 0ech, 056h, 057h, 01eh, 0c5h, 076h, 006h, 0c4h, 07eh, 00ah, 0fch, 0d1h, 0e9h, 0f3h, 0a5h ; 0x4810
        DB 013h, 0c9h, 0f3h, 0a4h, 01fh, 05fh, 05eh, 05dh, 0cah, 008h, 000h, 05bh, 02bh, 0e1h, 00eh, 0ebh ; 0x4820
        DB 005h ; 0x4830
@Op1_4831$qnv:                           ; = iso 0x4831 (the 017 §2.2 label-round Tier B public)
        DB 05bh, 007h, 02bh, 0e1h, 006h, 053h, 057h, 01eh, 08bh, 0fch, 083h, 0c7h, 008h, 08ch, 0d3h ; 0x4831
        DB 08eh, 0c3h, 08eh, 0dah, 096h, 0fch, 0d1h, 0e9h, 0f3h, 0a5h, 013h, 0c9h, 0f3h, 0a4h, 096h, 01fh ; 0x4840
        DB 05fh, 0cbh                                  ; 0x4850

_TEXT  ENDS
        END
