; U8524E0C.ASM - UNLOCK.EXE ord-1 _TEXT band cell [0x4852,0x4e0c) (1466 B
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
; zone md5 90242162d13d00d728b067e0da6fe480 fixups 8 span 1466 B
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
;         boundary); RSP graft in the cell-run before EXT43.OBJ; mints 15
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

        EXTRN   @Op40_1a93$qnv:FAR
        EXTRN   @Op40_273b$qnv:FAR
        EXTRN   @Op40_35cc$qnv:FAR
        EXTRN   CATCH:FAR
        EXTRN   GETMODULEFILENAME:FAR
        EXTRN   GETMODULEUSAGE:FAR
        EXTRN   THROW:FAR

        PUBLIC  @Op1_4852$qnv
        PUBLIC  @Op1_488c$qnv
        PUBLIC  @Op1_48a6$qnv
        PUBLIC  @Op1_48ac$qnv
        PUBLIC  @Op1_4986$qnv
        PUBLIC  @Op1_4954$qnv
        PUBLIC  @Op1_4a6b$qnv
        PUBLIC  @Op1_498b$qnv
        PUBLIC  @Op1_4aee$qnv
        PUBLIC  @Op1_4a0c$qnv
        PUBLIC  @Op1_4b29$qnv
        PUBLIC  @Op1_4a21$qnv
        PUBLIC  @Op1_4a8f$qnv
        PUBLIC  @Op1_4aa2$qnv
        PUBLIC  @Op1_4b48$qnv
        PUBLIC  @Op1_4b6f$qnv
        PUBLIC  @Op1_4bc6$qnv
        PUBLIC  @Op1_4c50$qnv
        PUBLIC  @Op1_4ccf$qnv
        PUBLIC  @Op1_4d53$qnv
        PUBLIC  @Op1_4daa$qnv

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN4852:
@Op1_4852$qnv:                          ; = FN4852 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x4852
        DB 0e8h, 096h, 006h, 083h, 0c4h, 004h, 05fh, 05eh, 05dh, 04dh, 0cbh, 000h, 056h, 057h, 090h, 00eh ; 0x4860
; e8 -> 0x4852 intra-cell (from 0x4870)
        DB 0e8h, 0a8h, 0b8h, 08eh, 0d8h, 01eh, 068h, 0f6h, 043h, 090h, 00eh, 0e8h, 0d4h, 0ffh, 083h, 0c4h ; 0x4870
; e8 -> 0x4a0c intra-cell (from 0x4880)
        DB 004h, 06ah, 001h, 090h, 00eh, 0e8h, 084h, 001h, 059h, 05fh, 05eh, 0c3h ; 0x4880
@Op1_488c$qnv:                          ; = 0x488c (the F3 mint: the seg-13/15 DD-seat target, 089 SS7.4 ledger; retires the EXT43 park)
        DB 056h, 057h, 090h, 00eh ; 0x488c
; e8 -> 0x4852 intra-cell (from 0x4890)
        DB 0e8h, 088h, 0b8h, 08eh, 0d8h, 01eh, 068h, 013h, 044h, 090h, 00eh, 0e8h, 0b4h, 0ffh, 083h, 0c4h ; 0x4890
; e8 -> 0x4a0c intra-cell (from 0x48a0)
        DB 004h, 06ah, 001h, 090h, 00eh, 0e8h ; 0x48a0
@Op1_48a6$qnv:                           ; = iso 0x48a6 (the 017 §2.2 label-round Tier B public)
        DB 064h, 001h, 059h, 05fh, 05eh, 0cbh ; 0x48a6
FN48ac:
@Op1_48ac$qnv:                          ; = FN48AC (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech                      ; 0x48ac
        DB 083h, 0ech, 004h, 056h, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 01ch, 0cdh ; 0x48b0
        DB 083h, 0c4h, 004h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 090h, 00eh, 0e8h, 00dh, 0cdh, 083h ; 0x48c0
        DB 0c4h, 004h, 05ah, 003h, 0d0h, 052h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 090h, 00eh, 0e8h, 0fbh ; 0x48d0
        DB 0cch, 083h, 0c4h, 004h, 05ah, 003h, 0d0h, 083h, 0c2h, 006h, 052h, 090h, 00eh, 0e8h, 0a8h, 0fch ; 0x48e0
        DB 059h, 089h, 056h, 0feh, 089h, 046h, 0fch, 00bh, 046h, 0feh, 075h, 00ah, 08ch, 05eh, 0feh, 0c7h ; 0x48f0
        DB 046h, 0fch, 030h, 044h, 0ebh, 023h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh ; 0x4900
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 0feh, 0ffh, 076h ; 0x4910
        DB 0fch, 090h, 00eh, 0e8h, 0d1h, 0e9h, 083h, 0c4h, 012h, 0ffh, 076h, 0feh, 0ffh, 076h, 0fch, 090h ; 0x4920
; e8 -> 0x4942 intra-cell (from 0x4930)
        DB 00eh, 0e8h, 0c5h, 005h, 083h, 0c4h, 004h, 090h, 00eh, 0e8h, 006h, 000h, 05fh, 05eh, 0c9h, 04dh ; 0x4930
; e8 -> 0x4ccf intra-cell; e8 -> 0x4a52 intra-cell (from 0x4940)
        DB 0cbh, 000h, 056h, 057h, 06ah, 016h, 090h, 00eh, 0e8h, 084h, 003h, 059h, 090h, 00eh, 0e8h, 001h ; 0x4940
        DB 001h, 05fh, 05eh, 0cbh                      ; 0x4950
FN4954:
@Op1_4954$qnv:                          ; = FN4954 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 083h, 03eh, 042h, 044h, 020h, 075h ; 0x4954
        DB 005h, 0b8h, 001h, 000h, 0ebh, 01bh, 08bh, 01eh, 042h, 044h, 0c1h, 0e3h, 002h, 08bh, 056h, 008h ; 0x4960
        DB 08bh, 046h, 006h, 089h, 097h, 024h, 085h, 089h, 087h, 022h, 085h, 0ffh, 006h, 042h, 044h, 033h ; 0x4970
        DB 0c0h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x4980
@Op1_4986$qnv:                           ; = iso 0x4986 (the 017 §2.2 label-round Tier B public)
        DB 056h, 057h, 05fh, 05eh, 0cbh ; 0x4986
FN498b:
@Op1_498b$qnv:                          ; = FN498B (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 056h, 057h                ; 0x498b
        DB 090h, 00eh, 0e8h, 01fh, 006h, 083h, 07eh, 008h, 000h, 075h, 044h, 08ch, 0d8h, 08ch, 0d2h, 03bh ; 0x4990
        DB 0c2h, 074h, 015h, 0ffh, 036h, 03ah, 000h    ; 0x49a0
        CALL    FAR PTR GETMODULEUSAGE           ; 0x49a7 9a +st3 -> KERNEL.30 RELIT (step 2b; was REVERT2LIT)
        DB 03dh, 001h, 000h, 07fh                      ; 0x49ac
        DB 02eh, 083h, 03eh, 050h, 044h, 000h, 075h, 027h, 0c7h, 006h, 050h, 044h, 001h, 000h, 0ebh, 00fh ; 0x49b0
        DB 0ffh, 00eh, 042h, 044h, 08bh, 01eh, 042h, 044h, 0c1h, 0e3h, 002h, 0ffh, 09fh, 022h, 085h, 083h ; 0x49c0
        DB 03eh, 042h, 044h, 000h, 075h, 0eah, 090h, 00eh, 0e8h, 017h, 0b7h, 0ffh, 01eh, 044h, 044h, 090h ; 0x49d0
        DB 00eh, 0e8h, 021h, 0b7h, 090h, 00eh, 0e8h, 01bh, 0b7h, 083h, 07eh, 006h, 000h, 075h, 017h, 083h ; 0x49e0
        DB 07eh, 008h, 000h, 075h, 008h, 0ffh, 01eh, 048h, 044h, 0ffh, 01eh, 04ch, 044h, 0ffh, 076h, 004h ; 0x49f0
        DB 090h, 00eh, 0e8h, 001h, 0b7h, 059h, 05fh, 05eh, 05dh, 0c2h, 006h, 000h ; 0x4a00
FN4a0c:
@Op1_4a0c$qnv:                          ; = FN4A0C (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech                      ; 0x4a0c
; e8 -> 0x498b intra-cell (from 0x4a10)
        DB 056h, 057h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 006h, 0e8h, 06fh, 0ffh, 05fh, 05eh, 05dh, 04dh ; 0x4a10
        DB 0cbh                                        ; 0x4a20
FN4a21:
@Op1_4a21$qnv:                          ; = FN4A21 (the ord-1 band wiring public, the band mint law)
; e8 -> 0x498b intra-cell (from 0x4a21)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 06ah, 001h, 06ah, 000h, 0ffh, 076h, 006h, 0e8h, 05ah ; 0x4a21
; e8 -> 0x498b intra-cell (from 0x4a30)
        DB 0ffh, 05fh, 05eh, 05dh, 04dh, 0cbh, 056h, 057h, 06ah, 000h, 06ah, 001h, 06ah, 000h, 0e8h, 04ah ; 0x4a30
; e8 -> 0x498b intra-cell (from 0x4a40)
        DB 0ffh, 05fh, 05eh, 0cbh, 056h, 057h, 06ah, 001h, 06ah, 001h, 06ah, 000h, 0e8h, 03ch, 0ffh, 05fh ; 0x4a40
; e8 -> 0x4852 intra-cell (from 0x4a50)
        DB 05eh, 0cbh, 056h, 057h, 01eh, 068h, 052h, 044h, 090h, 00eh, 0e8h, 0f5h, 0fdh, 083h, 0c4h, 004h ; 0x4a50
; e8 -> 0x4a21 intra-cell (from 0x4a60)
        DB 06ah, 003h, 090h, 00eh, 0e8h, 0bah, 0ffh, 059h, 05fh, 05eh, 0cbh ; 0x4a60
@Op1_4a6b$qnv:                           ; = iso 0x4a6b (the 017 §2.2 label-round Tier B public)
        DB 08bh, 0dch, 057h, 036h, 0c4h ; 0x4a6b
        DB 07fh, 004h, 036h, 0a1h, 014h, 000h, 026h, 089h, 045h, 014h, 006h, 050h ; 0x4a70
        CALL    FAR PTR @Op40_35cc$qnv           ; 0x4a7c 9a +st3 -> (40,0x35cc) RELIT (step 2b; was REVERT2LIT)
        DB 059h, 007h, 026h, 0c7h, 045h, 016h, 000h, 000h, 05fh, 0eah ; 0x4a81
        DD      FAR PTR CATCH                    ; 0x4a8b st3 -> KERNEL.37 EMITTED (step 2b)
FN4a8f:
@Op1_4a8f$qnv:                          ; = FN4A8F (the ord-1 band wiring public, the band mint law)
        DB 055h                                        ; 0x4a8f
        DB 08bh, 0ech, 0c4h, 07eh, 008h, 026h, 08bh, 045h, 014h, 036h, 039h, 006h, 014h, 000h, 074h, 01ch ; 0x4a90
        DB 006h, 050h                                  ; 0x4aa0
FN4aa2:
@Op1_4aa2$qnv:                          ; = FN4AA2 (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 0c7h, 046h, 002h, 000h, 000h, 05dh, 050h ; 0x4aa2
        CALL    FAR PTR @Op40_1a93$qnv           ; 0x4aac 9a +st3 -> (40,0x1a93) RELIT (step 2b; was REVERT2LIT)
        DB 059h, 059h, 007h, 026h, 08bh, 045h, 014h, 036h, 0a3h, 014h, 000h, 006h, 050h ; 0x4ab1
        CALL    FAR PTR @Op40_35cc$qnv           ; 0x4abe 9a +st3 -> (40,0x35cc) RELIT (step 2b; was REVERT2LIT)
        DB 059h, 007h, 03dh, 0ffh, 0ffh, 074h, 012h, 026h, 03bh, 045h, 016h, 074h, 00ch ; 0x4ac3
        DB 026h, 0ffh, 075h, 016h, 006h                ; 0x4ad0
        CALL    FAR PTR @Op40_273b$qnv           ; 0x4ad5 9a +st3 -> (40,0x273b) RELIT (step 2b; was REVERT2LIT)
        DB 059h, 007h, 09ch, 083h, 07eh, 006h          ; 0x4ada
        DB 001h, 083h, 056h, 006h, 000h, 09dh, 08bh, 0e5h, 05dh, 0eah ; 0x4ae0
        DD      FAR PTR THROW                    ; 0x4aea st3 -> KERNEL.38 EMITTED (step 2b)
@Op1_4aee$qnv:                           ; = iso 0x4aee (the 017 §2.2 label-round Tier B public)
        DB 056h, 057h ; 0x4aee
        DB 06ah, 051h, 090h, 00eh, 0e8h, 0a1h, 0fah, 059h, 089h, 016h, 074h, 044h, 0a3h, 072h, 044h, 00bh ; 0x4af0
        DB 006h, 074h, 044h, 075h, 00eh, 06ah, 003h, 01eh, 068h, 076h, 044h, 090h, 00eh, 0e8h, 082h, 004h ; 0x4b00
        DB 083h, 0c4h, 006h, 0ffh, 036h, 03ah, 000h, 0ffh, 036h, 074h, 044h, 0ffh, 036h, 072h, 044h, 06ah ; 0x4b10
        DB 050h                                        ; 0x4b20
        CALL    FAR PTR GETMODULEFILENAME        ; 0x4b21 9a +st3 -> KERNEL.31 RELIT (step 2b; was REVERT2LIT)
        DB 05fh, 05eh, 0cbh ; 0x4b26
@Op1_4b29$qnv:                           ; = iso 0x4b29 (the 017 §2.2 label-round Tier B public)
        DB 056h, 057h, 0a1h, 072h, 044h, 00bh, 006h ; 0x4b29
        DB 074h, 044h, 074h, 010h, 0ffh, 036h, 074h, 044h, 0ffh, 036h, 072h, 044h, 090h, 00eh, 0e8h, 0b6h ; 0x4b30
        DB 0fah, 083h, 0c4h, 004h, 05fh, 05eh, 0cbh, 000h ; 0x4b40
FN4b48:
@Op1_4b48$qnv:                          ; = FN4B48 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 033h, 0d2h ; 0x4b48
        DB 08bh, 0dah, 08ah, 087h, 0aah, 044h, 0b4h, 000h, 03bh, 046h, 006h, 075h, 004h, 08bh, 0c2h, 0ebh ; 0x4b50
        DB 009h, 042h, 083h, 0fah, 006h, 07ch, 0e9h, 0b8h, 0ffh, 0ffh, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x4b60
FN4b6f:
@Op1_4b6f$qnv:                          ; = FN4B6F (the ord-1 band wiring public, the band mint law)
        DB 045h                                        ; 0x4b6f
; e8 -> 0x4b48 intra-cell (from 0x4b70)
        DB 055h, 08bh, 0ech, 083h, 0ech, 004h, 056h, 057h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c9h, 0ffh, 059h ; 0x4b70
        DB 08bh, 0c8h, 03dh, 0ffh, 0ffh, 075h, 00eh, 0c7h, 006h, 030h, 000h, 013h, 000h, 0bah, 0ffh, 0ffh ; 0x4b80
        DB 0b8h, 0ffh, 0ffh, 0ebh, 02ch, 08bh, 0d9h, 0c1h, 0e3h, 002h, 08bh, 097h, 094h, 044h, 08bh, 087h ; 0x4b90
        DB 092h, 044h, 089h, 056h, 0feh, 089h, 046h, 0fch, 08bh, 0d9h, 0c1h, 0e3h, 002h, 08bh, 056h, 00ah ; 0x4ba0
        DB 08bh, 046h, 008h, 089h, 097h, 094h, 044h, 089h, 087h, 092h, 044h, 08bh, 056h, 0feh, 08bh, 046h ; 0x4bb0
        DB 0fch, 05fh, 05eh, 0c9h, 04dh, 0cbh          ; 0x4bc0
FN4bc6:
@Op1_4bc6$qnv:                          ; = FN4BC6 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08bh, 05eh, 006h, 081h ; 0x4bc6
        DB 0ebh, 081h, 000h, 083h, 0fbh, 00bh, 077h, 04dh, 003h, 0dbh, 02eh, 0ffh, 0a7h, 038h, 04ch, 01eh ; 0x4bd0
        DB 068h, 0e5h, 044h, 0ebh, 034h, 01eh, 068h, 0edh, 044h, 0ebh, 02eh, 01eh, 068h, 0f6h, 044h, 0ebh ; 0x4be0
        DB 028h, 01eh, 068h, 005h, 045h, 0ebh, 022h, 01eh, 068h, 00eh, 045h, 0ebh, 01ch, 01eh, 068h, 018h ; 0x4bf0
        DB 045h, 0ebh, 016h, 01eh, 068h, 020h, 045h, 0ebh, 010h, 01eh, 068h, 02bh, 045h, 0ebh, 00ah, 01eh ; 0x4c00
        DB 068h, 03ah, 045h, 0ebh, 004h, 01eh, 068h, 04ah, 045h, 01eh, 068h, 0c6h, 044h, 090h, 00eh, 0e8h ; 0x4c10
        DB 04ah, 0c9h, 083h, 0c4h, 008h, 06ah, 003h, 01eh, 068h, 0b6h, 044h, 090h, 00eh, 0e8h, 062h, 003h ; 0x4c20
        DB 083h, 0c4h, 006h, 05fh, 05eh, 05dh, 04dh, 0cbh, 0dfh, 04bh, 0e5h, 04bh, 0ebh, 04bh, 0f1h, 04bh ; 0x4c30
        DB 0f7h, 04bh, 0fdh, 04bh, 003h, 04ch, 025h, 04ch, 025h, 04ch, 009h, 04ch, 00fh, 04ch, 015h, 04ch ; 0x4c40
FN4c50:
@Op1_4c50$qnv:                          ; = FN4C50 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 002h, 056h, 057h, 08bh, 046h, 006h, 089h, 046h, 0feh, 0b9h ; 0x4c50
        DB 006h, 000h, 0bbh, 0b7h, 04ch, 02eh, 08bh, 007h, 03bh, 046h, 0feh, 074h, 007h, 083h, 0c3h, 002h ; 0x4c60
        DB 0e2h, 0f3h, 0ebh, 030h, 02eh, 0ffh, 067h, 00ch, 06ah, 003h, 01eh, 068h, 05bh, 045h, 0ebh, 02ah ; 0x4c70
        DB 0cdh, 023h, 0ebh, 02eh, 06ah, 001h, 01eh, 068h, 06bh, 045h, 0ebh, 01eh, 06ah, 001h, 01eh, 068h ; 0x4c80
        DB 07fh, 045h, 0ebh, 016h, 06ah, 001h, 01eh, 068h, 091h, 045h, 0ebh, 00eh, 06ah, 001h, 01eh, 068h ; 0x4c90
        DB 0a5h, 045h, 0ebh, 006h, 06ah, 001h, 01eh, 068h, 0b8h, 045h, 090h, 00eh, 0e8h, 0e3h, 002h, 083h ; 0x4ca0
        DB 0c4h, 006h, 05fh, 05eh, 0c9h, 04dh, 0cbh, 002h, 000h, 004h, 000h, 008h, 000h, 00bh, 000h, 00fh ; 0x4cb0
        DB 000h, 016h, 000h, 080h, 04ch, 084h, 04ch, 094h, 04ch, 08ch, 04ch, 09ch, 04ch, 078h, 04ch ; 0x4cc0
FN4ccf:
@Op1_4ccf$qnv:                          ; = FN4CCF (the ord-1 band wiring public, the band mint law)
        DB 045h                                        ; 0x4ccf
; e8 -> 0x4b48 intra-cell (from 0x4cd0)
        DB 055h, 08bh, 0ech, 083h, 0ech, 004h, 056h, 057h, 0ffh, 076h, 006h, 00eh, 0e8h, 069h, 0feh, 059h ; 0x4cd0
        DB 08bh, 0c8h, 03dh, 0ffh, 0ffh, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 062h, 08bh, 0d9h, 0c1h, 0e3h ; 0x4ce0
        DB 002h, 08bh, 097h, 094h, 044h, 08bh, 087h, 092h, 044h, 089h, 056h, 0feh, 089h, 046h, 0fch, 00bh ; 0x4cf0
        DB 0d2h, 075h, 005h, 03dh, 001h, 000h, 074h, 044h, 08bh, 046h, 0fch, 00bh, 046h, 0feh, 075h, 019h ; 0x4d00
; e8 -> 0x4bc6 intra-cell (from 0x4d10)
        DB 083h, 07eh, 006h, 008h, 075h, 009h, 068h, 08ch, 000h, 00eh, 0e8h, 0a9h, 0feh, 0ebh, 007h, 0ffh ; 0x4d10
; e8 -> 0x4c50 intra-cell (from 0x4d20)
        DB 076h, 006h, 00eh, 0e8h, 02ah, 0ffh, 059h, 0ebh, 023h, 08bh, 0d9h, 0c1h, 0e3h, 002h, 0c7h, 087h ; 0x4d20
        DB 094h, 044h, 000h, 000h, 0c7h, 087h, 092h, 044h, 000h, 000h, 08bh, 0d9h, 08ah, 087h, 0b0h, 044h ; 0x4d30
        DB 0b4h, 000h, 050h, 0ffh, 076h, 006h, 0ffh, 05eh, 0fch, 083h, 0c4h, 004h, 033h, 0c0h, 05fh, 05eh ; 0x4d40
        DB 0c9h, 04dh, 0cbh                            ; 0x4d50
FN4d53:
@Op1_4d53$qnv:                          ; = FN4D53 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 004h, 056h, 057h, 08bh, 016h, 09ch, 044h ; 0x4d53
        DB 0a1h, 09ah, 044h, 089h, 056h, 0feh, 089h, 046h, 0fch, 00bh, 0d2h, 075h, 005h, 03dh, 001h, 000h ; 0x4d60
        DB 074h, 033h, 08bh, 046h, 0fch, 00bh, 046h, 0feh, 074h, 00ch, 083h, 07eh, 0feh, 0ffh, 075h, 00eh ; 0x4d70
; e8 -> 0x4bc6 intra-cell (from 0x4d80)
        DB 083h, 07eh, 0fch, 0ffh, 075h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 039h, 0feh, 059h, 0c7h, 006h ; 0x4d80
        DB 09ch, 044h, 000h, 000h, 0c7h, 006h, 09ah, 044h, 000h, 000h, 0ffh, 076h, 006h, 06ah, 008h, 0ffh ; 0x4d90
        DB 05eh, 0fch, 083h, 0c4h, 004h, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x4da0
FN4daa:
@Op1_4daa$qnv:                          ; = FN4DAA (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech          ; 0x4daa
        DB 008h, 056h, 057h, 016h, 08dh, 046h, 0f8h, 050h, 090h, 00eh, 0e8h, 087h, 005h, 083h, 0c4h, 004h ; 0x4db0
        DB 016h, 08dh, 046h, 0fch, 050h, 090h, 00eh, 0e8h, 093h, 005h, 083h, 0c4h, 004h, 08ah, 046h, 0feh ; 0x4dc0
        DB 0b4h, 000h, 050h, 08ah, 046h, 0ffh, 0b4h, 000h, 050h, 08ah, 046h, 0fch, 0b4h, 000h, 050h, 08ah ; 0x4dd0
        DB 046h, 0fdh, 0b4h, 000h, 050h, 0ffh, 076h, 0f8h, 08ah, 046h, 0fah, 098h, 050h, 08ah, 046h, 0fbh ; 0x4de0
        DB 098h, 050h, 01eh, 068h, 0dah, 045h, 01eh, 068h, 0a2h, 085h, 090h, 00eh, 0e8h, 0f8h, 0e4h, 083h ; 0x4df0
        DB 0c4h, 016h, 08ch, 0dah, 0b8h, 0a2h, 085h, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x4e00

; DEBT rows:
;   0x4a8b st3 -> IMPORT#2:55 EMITTED (step 2b record program)
;   0x4aea st3 -> IMPORT#2:56 EMITTED (step 2b record program)

_TEXT  ENDS
        END
