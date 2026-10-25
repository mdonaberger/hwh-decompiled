; T349A64.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 1819 B vs the authored
; span 1819 B (+0), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 47 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 47 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   none (cell emitted only its far-call records)
; The mnemonic original is archived at asm-mnemonic-20261022/T349A64.ASM.
;
; T349A64.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 1819 B vs the authored
; span 1819 B (+0), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 47 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 47 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   none (cell emitted only its far-call records)
; The mnemonic original is archived at asm-mnemonic-20261022/T349A64.ASM.
;
; T349A64.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 1846 B vs the authored
; span 1819 B (+27), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 47 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 47 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   5x span2 grp->grp1 @+0x0001 +0x0086 +0x00ee +0x0287 +0x038a | 3x span2 seg->seg2 @+0x0104 +0x0299 +0x039c
; The mnemonic original is archived at asm-mnemonic-20261022/T349A64.ASM.
;
; T349A64.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 1846 B vs the authored
; span 1819 B (+27), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 47 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 47 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   5x span2 grp->grp1 @+0x0001 +0x0086 +0x00ee +0x0287 +0x038a | 3x span2 seg->seg2 @+0x0104 +0x0299 +0x039c
; The mnemonic original is archived at asm-mnemonic-20261022/T349A64.ASM.
;
; T349A64.ASM - the ord-26 mid-fns ladder cell: MAIN16.DLL seg 26 (gid
; 0x10c8) [0x0349,0x0a64) = 1,819 B, authored as period TASM (ticket
; 002-task-ord26-gaps, org run 20261022-1431, session 15). G2-side:
; ord-26 has no positional correctness yet; parks beside TRIO26/TUEB26/
; H26HEAD/TU1137/CASTTU, UNWIRED.
;
; CONTENT (the biggest uncovered ord-26 span; fn map re-derived from the
; 2026-10-22 full-record census + capstone two-side walk; drafts =
; src2/app/{DX025C,DY0432,DZ05C4,EA06C5}.CPP - note EA06C5's "DATA
; [0x071e,0x0b10)" row is a walk artifact: the bytes are fn@0x6c5's
; body, code end-to-end):
;   [0x0349,0x03ca) 129 B  fn@0x349 (ThingRefFree/DynListDtor arm):
;                          registers head 1 (26,0x10c0) via the vt-sel
;                          stamp `mov word ptr es:[bx+2], 0` @0x0372
;                          (the TUEB26 span-A DEBT-LITERAL law), 2x
;                          EntryRelease, DynListDtor, FarFree tail.
;   [0x03ca,0x0416)  76 B  fn@0x3ca (ThingRefOp): UNARMED (no trio, no
;                          block), 2x DynListOp(lst, key, op), ret 1.
;   [0x0416,0x0432)  28 B  block A (2-cell head: TD -> seg4:0x2908,
;                          tail d0ff, 2-B chain runout cut at 0x0430)
;   [0x0432,0x05a8) 374 B  fn@0x432 (SndDispatch): armed trio (bx =
;                          0x424 anchor), the which 3/5/6 switch (the
;                          DY0432 draft's arms + arm C the draft's
;                          census window cut), SceneGet/SceneReset/
;                          SceneApply via the DGROUP pair, APIVTBL
;                          vcalls through [0x4f0c] (+0x3f8/+0x590/
;                          +0x400), strlen1, DynListFill/Add.
;   [0x05a8,0x05c4)  28 B  block B (block A's twin; TD -> seg4:0x2908)
;   [0x05c4,0x06a1) 221 B  fn@0x5c4 (ThingsBuild): armed trio (bx =
;                          0x5b6), DynListAdd + EntryAdopt + EntryRelease
;                          (the DZ05C4 ladder), ScenePair6, DynListOp,
;                          near call -> T6C5 (push cs; call 0x6c5 - the
;                          SAME-TU near-call edge, resolvable in-module).
;   [0x06a1,0x06c5)  36 B  block C (fn@0x6c5's: TD -> seg8:0x1b47 - a
;                          REAL TD, not the seg4 pool; 2-B chain runout
;                          cut at 0x06c3 into the fn's first opcode)
;   [0x06c5,0x0a64) 863 B  fn@0x6c5 (ThingStrBuild + the key loop): the
;                          segment's second-biggest fn - strlen2,
;                          FarAllocW x2, RecSeek/RecRead/RecFind, the
;                          RecCtor staging (cx=0x22 register cells), the
;                          per-key vcalls (es:[bx+slot]), CastNew far
;                          (26,0x1354 = EC1354's live public), Op2/Op10/
;                          Op42/Op51 surface, tally -= 0x15.
;
; FIXUP AUTHORING (target zone = 66 records; census walk 2026-10-22):
;   EMITTED (56):
;     st2 DGROUP x5  `mov ax, DGROUP` @0x034a/@0x03cb/@0x0433/@0x05c5/
;                    @0x06c6 (the C0DG loader-residual class).
;     st2 SELF   x3  `mov ax, SEG T349BLK` @0x0449/@0x05d7/@0x06d8 ->
;                    target (26,0x0000). THE TARGET DATUM SAYS OFFSET 0
;                    = the unit-1 head (the TRIO's module head), NOT
;                    this cell's block: head registration crosses module
;                    files by class (batch2 0). The emitted record parks
;                    T349BLK's offset; the datum delta rides the G2
;                    record-debt ledger (the TUEB26 fn09 / CASTTU
;                    st2-SELF law).
;     st3        x48 the far surface (see EXTRNs; each name
;                    target-value-for-value): F_CHKSTK@ x5 (1,0x4106),
;                    ___InitExceptBlocks x3 (55,0), @EntryRelease$qnvus
;                    x4 (34,0xf3c), @EntryAdopt$qnvt1 x2 (34,0x10a6),
;                    @DynListDtor$qnvus (7,0x303), @DynListOp$qnvt1us
;                    x2 (7,0x4db), @DynListOp$qnvus x2 (7,0x82b),
;                    @DynListFill$qnvusus (7,0x520), @DynListAdd$
;                    qnvt1ususus x2 (7,0x635), @DynListSet$qnvusus
;                    (7,0x5e6), @SceneReset$qnv (40,0x2111), @SceneGet$
;                    qnv (40,0xcad), @SceneApply$qnvt1 (40,0x204a),
;                    @ScenePair6$qnvt1t2t3 (42,0x32e7), @Op42_3b4b$
;                    qnvt1ul (42,0x3b4b), @strlen1$qnuc (1,0xf52),
;                    @strlen2$qnc (2,0xb88), @FarAllocW$qus x2 (1,
;                    0x4080), @FarAlloc$qus (1,0x402a), @FarFree$qnvt1
;                    x2 (1,0x3f8a), @RecSeek$qnvt1t1usus (2,0xec1),
;                    @RecRead$qnusust1ululululul x2 (2,0xbde), @RecFind$
;                    qnususululul (2,0x1165), @RecCtor$qnvt1ululult1
;                    (1,0x47eb), @Op10_1599$quc (10,0x1599), @Op10_14df$
;                    qnvt1 (10,0x14df), @CastNew$qululul (26,0x1354 -
;                    LIVE band public of EC1354.OBJ, binds in-band),
;                    @Op2_0ef8$qnvulul x2 (2,0xef8), @Op2_10f9$qnvt1ul
;                    (2,0x10f9), @Op51_1be4$qulnv (51,0x1be4),
;                    @Op51_06a4$qnv (51,0x6a4).
;   NOT EMITTED (10):
;     DEFER-RAW  x3  block A/B/C TD cells -> seg4:0x2908 x2 + seg8:
;                    0x1b47 (TDPSTUB parked; `DD FAR PTR` at full link).
;     ST5-RAW    x3  the trio `mov bx, 0FFFFh` anchors @0x044c (-> block
;                    A cell 2 0x0424), @0x05da (-> 0x05b6), @0x06db (->
;                    0x06af) - M3 law, raw FF FF = the target's own.
;     ST5-RAW    x3  the block chain runouts @0x0430/0x05c2/0x06c3 (2-B
;                    offset halves cut by the following fn's opcode -
;                    the GA48T chain-3 overlap law, raw bytes).
;     LITERAL-DEBT x1 the vt-sel half @0x0372 -> (26,0x10c0) flags
;                    0x0402 (additive): the `mov word ptr es:[bx+2], 0`
;                    renders the exact bytes, the record retires at the
;                    G2 cutover (the GC0CDAT vt-selector law). The
;                    offset half is the literal 0x10c8 @0x0374.
;
; ENCODING LAWS (.386 module, the TUEB26 class): USE16 explicit; 66-prefix
; forms + 0f-8x long jcc render exactly; cbw (98) vs cwde (66 98) spelled
; per byte; push imm16 real (68 iw) only where BCC used it (0x0ff/0x7d00/
; 0x1dde - all >7Fh); `push cs; call NEAR PTR T6C5` = the intra-TU law
; (rel16 resolvable in-module, e8 35 00).
;
; PUBLICS: none - no far consumer targets ANY (26,0x349..0xa64) offset
; from any segment (full-binary record scan 2026-10-22; the only inbound
; edge is the near call from fn@0x5c4, in-module) and no draft exists to
; derive PUBDEF spellings from (the CASTTU fnB/fnC/fnD law). The DGROUP
; raw-literal class ([0x4f50]/[0x4f52]/[0x4f0c]) carries NO fixups - the
; ss:[0x10] law.
;
; SEGMENT: SEG26C WORD USE16 PUBLIC 'CODE' (merges with EC1354's
; -zCSEG26C physical, head-first, beside the other five cells). 1,819 B
; odd -> SEG26PAD resize NOTE: with this cell wired the pad derivation
; must be re-run (see ord26-gaps-2026-10-22.md). TASM cell: /ml /t.

        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @FarAllocW$qus:FAR
        EXTRN   @FarFree$qnvt1:FAR
        EXTRN   @RecSeek$qnvt1t1usus:FAR
        EXTRN   @RecRead$qnusust1ululululul:FAR
        EXTRN   @RecFind$qnususululul:FAR
        EXTRN   @RecCtor$qnvt1ululult1:FAR
        EXTRN   @EntryRelease$qnvus:FAR
        EXTRN   @EntryAdopt$qnvt1:FAR
        EXTRN   @DynListDtor$qnvus:FAR
        EXTRN   @DynListOp$qnvt1us:FAR
        EXTRN   @DynListOp$qnvus:FAR
        EXTRN   @DynListFill$qnvusus:FAR
        EXTRN   @DynListSet$qnvusus:FAR
        EXTRN   @DynListAdd$qnvt1ususus:FAR
        EXTRN   @SceneGet$qnv:FAR
        EXTRN   @SceneReset$qnv:FAR
        EXTRN   @SceneApply$qnvt1:FAR
        EXTRN   @ScenePair6$qnvt1t2t3:FAR
        EXTRN   @strlen1$qnuc:FAR
        EXTRN   @strlen2$qnc:FAR
        EXTRN   @Op51_1be4$qulnv:FAR
        EXTRN   @Op51_06a4$qnv:FAR
        EXTRN   @Op10_14df$qnvt1:FAR
        EXTRN   @Op10_1599$quc:FAR
        EXTRN   @Op2_0ef8$qnvulul:FAR
        EXTRN   @Op2_10f9$qnvt1ul:FAR
        EXTRN   @Op42_3b4b$qnvt1ul:FAR

        PUBLIC  T349
        PUBLIC  T3CA
        PUBLIC  T432
        PUBLIC  T5C4
        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG26C  SEGMENT BYTE USE16 PUBLIC 'CODE'
        ASSUME  cs:SEG26C

T349:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0349 |...EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x0355 9a +st3 (emitted fixup)
        DB      056h,08Bh,076h,00Ah,066h,036h,0FFh,00Eh,010h,000h,066h,083h,07Eh,006h,000h,074h; 0x035a |V.v.f6....f.~..t|
        DB      05Ah,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0C8h,010h,06Ah; 0x036a |Z.^.&.G...&....j|
        DB      002h,08Bh,046h,006h,005h,026h,000h,0FFh,076h,008h,050h; 0x037a |..F..&..v.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x0385 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,06Ah,002h,08Bh,046h,006h,005h,016h,000h,0FFh,076h,008h,050h; 0x038a |...j..F.....v.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x0399 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,06Ah,000h,0FFh,076h,008h,0FFh,076h,006h; 0x039e |...j..v..v.|
        call    FAR PTR @DynListDtor$qnvus             ; 0x03a9 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,0F7h,0C6h,001h,000h,074h,00Eh,0FFh,076h,008h,0FFh,076h,006h; 0x03ae |.......t..v..v.|
        call    FAR PTR @FarFree$qnvt1                 ; 0x03bd 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h                                  ; 0x03c2 |...|
T349X:
        DB      05Eh,01Fh,05Dh,04Dh,0CBh                        ; 0x03c5 |^.]M.|
T3CA:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x03ca |...EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x03d6 9a +st3 (emitted fixup)
        DB      08Bh,046h,006h,005h,016h,000h,0FFh,076h,008h,050h,06Ah,004h,0FFh,076h,008h,0FFh; 0x03db |.F.....v.Pj..v..|
        DB      076h,006h                                       ; 0x03eb |v.|
        call    FAR PTR @DynListOp$qnvt1us             ; 0x03ed 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ah,08Bh,046h,006h,005h,026h,000h,0FFh,076h,008h,050h,06Ah,005h,0FFh; 0x03f2 |....F..&..v.Pj..|
        DB      076h,008h,0FFh,076h,006h                        ; 0x0402 |v..v.|
        call    FAR PTR @DynListOp$qnvt1us             ; 0x0407 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ah,0B8h,001h,000h,01Fh,05Dh,04Dh,0CBh; 0x040c |.......]M.|
T349BLK:
        DB      0FFh,0FFh,000h,000h,004h,000h,0EEh,0FFh,000h,000h,000h,000h,000h,000h,000h,000h; 0x0416 |................|
        DB      000h,000h,0D0h,0FFh,000h,000h,005h,000h,000h,000h,0FFh,0FFh; 0x0426 |............|
T432:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,036h,001h; 0x0432 |...EU......6.|
        call    FAR PTR F_CHKSTK@                      ; 0x043f 9a +st3 (emitted fixup)
        DB      056h,08Bh,076h,00Eh,0B8h,0FFh,0FFh,0BBh,0FFh,0FFh; 0x0444 |V.v.......|
        call    FAR PTR ___InitExceptBlocks            ; 0x044e 9a +st3 (emitted fixup)
        DB      083h,0FEh,063h,00Fh,084h,03Fh,001h,0FFh,036h,052h,04Fh,0FFh,036h,050h,04Fh; 0x0453 |..c..?..6RO.6PO|
        call    FAR PTR @SceneReset$qnv                ; 0x0462 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,0FFh,036h,052h,04Fh,0FFh,036h,050h,04Fh; 0x0467 |....6RO.6PO|
        call    FAR PTR @SceneGet$qnv                  ; 0x0472 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,089h,056h,0CEh,089h,046h,0CCh,08Bh,0C6h,03Dh,003h,000h,00Fh,084h; 0x0477 |....V..F...=....|
        DB      082h,000h,03Dh,005h,000h,074h,00Ah,03Dh,006h,000h,00Fh,084h,0E1h,000h,0E9h,0FFh; 0x0487 |..=..t.=........|
        DB      000h                                            ; 0x0497 |.|
L498:
        DB      068h,0FFh,000h,016h,08Dh,086h,0C8h,0FEh,050h,06Ah,005h,0FFh,076h,00Ch,0FFh,076h; 0x0498 |h.......Pj..v..v|
        DB      00Ah,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh,0F8h,003h,083h,0C4h,00Ch,016h,08Dh,086h; 0x04a8 |....O&..........|
        DB      0C8h,0FEh,050h                                  ; 0x04b8 |..P|
        call    FAR PTR @strlen1$qnuc                  ; 0x04bb 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,03Dh,01Eh,000h,076h,040h,06Ah,002h,0C4h,01Eh,00Ch,04Fh,026h,0FFh; 0x04c0 |...=..v@j....O&.|
        DB      09Fh,090h,005h,083h,0C4h,002h,0C6h,086h,0E6h,0FEh,000h,016h,08Dh,086h,0C8h,0FEh; 0x04d0 |................|
        DB      050h,06Ah,005h,0FFh,076h,00Ch,0FFh,076h,00Ah,0C4h,01Eh,00Ch,04Fh,026h,0FFh,09Fh; 0x04e0 |Pj..v..v....O&..|
        DB      000h,004h,083h,0C4h,00Ah,068h,000h,07Dh,06Ah,005h,0FFh,076h,008h,0FFh,076h,006h; 0x04f0 |.....h.}j..v..v.|
        call    FAR PTR @DynListFill$qnvusus           ; 0x0500 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h                                  ; 0x0505 |...|
L508:
        DB      0E9h,08Eh,000h                                  ; 0x0508 |...|
L50B:
        DB      0C7h,046h,0DCh,006h,000h,06Ah,005h,0FFh,076h,008h,0FFh,076h,006h,016h,08Dh,046h; 0x050b |.F...j..v..v...F|
        DB      0EEh,050h                                       ; 0x051b |.P|
        call    FAR PTR @DynListAdd$qnvt1ususus        ; 0x051d 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ah,08Dh,046h,0EEh,08Ch,056h,0CAh,089h,046h,0C8h,0C4h,05Eh,0C8h,026h; 0x0522 |....F..V..F..^.&|
        DB      0FFh,077h,00Ah,026h,0FFh,077h,008h,08Bh,046h,006h,005h,026h,000h,0FFh,076h,008h; 0x0532 |.w.&.w..F..&..v.|
        DB      050h                                            ; 0x0542 |P|
        call    FAR PTR @EntryAdopt$qnvt1              ; 0x0543 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,06Ah,002h,016h,08Dh,046h,0EEh,050h; 0x0548 |...j...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x0552 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,08Bh,046h,006h,005h,026h,000h,0FFh,076h,008h,050h,0FFh,036h,052h; 0x0557 |....F..&..v.P.6R|
        DB      04Fh,0FFh,036h,050h,04Fh                        ; 0x0567 |O.6PO|
        call    FAR PTR @SceneApply$qnvt1              ; 0x056c 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0EBh,023h                        ; 0x0571 |....#|
L576:
        DB      056h,0FFh,076h,008h,0FFh,076h,006h              ; 0x0576 |V.v..v.|
        call    FAR PTR @DynListOp$qnvus               ; 0x057d 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,050h,056h,0FFh,076h,008h,0FFh,076h,006h; 0x0582 |...PV.v..v.|
        call    FAR PTR @DynListSet$qnvusus            ; 0x058d 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0EBh,002h                        ; 0x0592 |.....|
L597:
        DB      0EBh,000h                                       ; 0x0597 |..|
L599:
        DB      08Bh,046h,0D0h,036h,0A3h,014h,000h,05Eh,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x0599 |.F.6...^.f..]M.|
T5C4BLK:
        DB      0FFh,0FFh,000h,000h,004h,000h,0EEh,0FFh,000h,000h,000h,000h,000h,000h,000h,000h; 0x05a8 |................|
        DB      000h,000h,0D0h,0FFh,000h,000h,005h,000h,000h,000h,0FFh,0FFh; 0x05b8 |............|
T5C4:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,032h,000h; 0x05c4 |...EU......2.|
        call    FAR PTR F_CHKSTK@                      ; 0x05d1 9a +st3 (emitted fixup)
        DB      0B8h,0FFh,0FFh,0BBh,0FFh,0FFh                   ; 0x05d6 |......|
        call    FAR PTR ___InitExceptBlocks            ; 0x05dc 9a +st3 (emitted fixup)
        DB      0C7h,046h,0DCh,006h,000h,06Ah,005h,0FFh,076h,008h,0FFh,076h,006h,016h,08Dh,046h; 0x05e1 |.F...j..v..v...F|
        DB      0EEh,050h                                       ; 0x05f1 |.P|
        call    FAR PTR @DynListAdd$qnvt1ususus        ; 0x05f3 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ah,08Dh,046h,0EEh,08Ch,056h,0CEh,089h,046h,0CCh,0C4h,05Eh,0CCh,026h; 0x05f8 |....F..V..F..^.&|
        DB      0FFh,077h,00Ah,026h,0FFh,077h,008h,08Bh,046h,006h,005h,026h,000h,0FFh,076h,008h; 0x0608 |.w.&.w..F..&..v.|
        DB      050h                                            ; 0x0618 |P|
        call    FAR PTR @EntryAdopt$qnvt1              ; 0x0619 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,06Ah,002h,016h,08Dh,046h,0EEh,050h; 0x061e |...j...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x0628 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,08Bh,046h,006h,005h,026h,000h,0FFh,076h,008h,050h,08Bh,046h,006h; 0x062d |....F..&..v.P.F.|
        DB      005h,016h,000h,0FFh,076h,008h,050h,0FFh,036h,052h,04Fh,0FFh,036h,050h,04Fh; 0x063d |....v.P.6RO.6PO|
        call    FAR PTR @ScenePair6$qnvt1t2t3          ; 0x064c 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ch,06Ah,006h,0FFh,076h,008h,0FFh,076h,006h; 0x0651 |...j..v..v.|
        call    FAR PTR @DynListOp$qnvus               ; 0x065c 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,00Ah,0C0h,074h,02Bh,066h,06Ah,000h,08Bh,046h,006h,005h,026h,000h; 0x0661 |.....t+fj..F..&.|
        DB      0FFh,076h,008h,050h,08Bh,046h,006h,005h,016h,000h,0FFh,076h,008h,050h,0C4h,01Eh; 0x0671 |.v.P.F.....v.P..|
        DB      050h,04Fh,026h,0FFh,077h,068h,026h,0FFh,077h,066h,090h,00Eh,0E8h,035h,000h,083h; 0x0681 |PO&.wh&.wf...5..|
        DB      0C4h,010h                                       ; 0x0691 |..|
L693:
        DB      08Bh,046h,0D0h,036h,0A3h,014h,000h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x0693 |.F.6....f..]M.|
T6C5BLK:
        DB      0FFh,0FFh,000h,000h,087h,020h,0FAh,0FFh,000h,000h,000h,000h,000h,000h,000h,000h; 0x06a1 |..... ..........|
        DB      000h,000h,0DCh,0FFh,000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h; 0x06b1 |................|
        DB      000h,000h,0FFh,0FFh                             ; 0x06c1 |....|
T6C5:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,082h,000h; 0x06c5 |...EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x06d2 9a +st3 (emitted fixup)
        DB      0B8h,0FFh,0FFh,0BBh,0FFh,0FFh                   ; 0x06d7 |......|
        call    FAR PTR ___InitExceptBlocks            ; 0x06dd 9a +st3 (emitted fixup)
        DB      066h,0C7h,046h,0D4h,000h,000h,000h,000h,0FFh,076h,008h,0FFh,076h,006h; 0x06e2 |f.F......v..v.|
        call    FAR PTR @strlen2$qnc                   ; 0x06f0 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,089h,056h,0D2h,089h,046h,0D0h,066h,08Bh,046h,0D0h,066h,02Bh,046h; 0x06f5 |....V..F.f.F.f+F|
        DB      0D4h,066h,089h,046h,0CCh,08Bh,046h,0CCh,005h,00Ah,000h,050h; 0x0705 |.f.F..F....P|
        call    FAR PTR @FarAllocW$qus                 ; 0x0711 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,0CAh,089h,046h,0C8h,0C4h,05Eh,00Ah,066h,026h,08Bh,047h; 0x0716 |....V..F..^.f&.G|
        DB      004h,066h,089h,046h,0C4h,016h,08Dh,046h,0B4h,050h,016h,08Dh,046h,0B8h,050h,0FFh; 0x0726 |.f.F...F.P..F.P.|
        DB      076h,008h,0FFh,076h,006h                        ; 0x0736 |v..v.|
        call    FAR PTR @RecSeek$qnvt1t1usus           ; 0x073b 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ch,066h,083h,07Eh,0C8h,000h,00Fh,084h,0E8h,002h,066h,06Ah,000h,066h; 0x0740 |...f.~......fj.f|
        DB      06Ah,000h,066h,06Ah,000h,066h,0FFh,076h,0D0h,066h,0FFh,076h,0D4h,0FFh,076h,0CAh; 0x0750 |j.fj.f.v.f.v..v.|
        DB      0FFh,076h,0C8h,0FFh,076h,008h,0FFh,076h,006h    ; 0x0760 |.v..v..v.|
        call    FAR PTR @RecRead$qnusust1ululululul    ; 0x0769 9a +st3 (emitted fixup)
        DB      083h,0C4h,01Ch,066h,0C7h,046h,0D8h,000h,000h,000h,000h,0E9h,08Dh,002h; 0x076e |...f.F........|
L77C:
        DB      08Bh,046h,0CAh,08Bh,056h,0C8h,003h,056h,0D8h,089h,046h,0A8h,089h,056h,0A6h,066h; 0x077c |.F..V..V..F..V.f|
        DB      08Bh,046h,0C4h,066h,089h,046h,0C0h,0C6h,046h,0ABh,000h,0C4h,05Eh,0C8h,003h,05Eh; 0x078c |.F.f.F..F...^..^|
        DB      0D8h,026h,08Ah,007h,098h,03Dh,0FAh,0FFh,00Fh,085h,005h,001h,016h,08Dh,046h,0ACh; 0x079c |.&...=........F.|
        DB      050h,066h,06Ah,011h,066h,0FFh,076h,0D8h,0FFh,076h,008h,0FFh,076h,006h; 0x07ac |Pfj.f.v..v..v.|
        call    FAR PTR @RecFind$qnususululul          ; 0x07ba 9a +st3 (emitted fixup)
        DB      083h,0C4h,010h,089h,056h,0B2h,089h,046h,0B0h,066h,083h,07Eh,0B0h,000h,00Fh,084h; 0x07bf |....V..F.f.~....|
        DB      0DCh,000h,066h,08Bh,046h,0ACh,066h,03Bh,046h,0D8h,00Fh,085h,0D0h,000h,0FFh,076h; 0x07cf |..f.F.f;F......v|
        DB      0B2h,0FFh,076h,0B0h,0C4h,05Eh,0B0h,026h,0C4h,01Fh,026h,0FFh,05Fh,010h,083h,0C4h; 0x07df |..v..^.&..&._...|
        DB      004h,089h,056h,0A4h,089h,046h,0A2h,08Bh,046h,0A2h,040h,050h; 0x07ef |..V..F..F.@P|
        call    FAR PTR @FarAllocW$qus                 ; 0x07fb 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,0A0h,089h,046h,09Eh,066h,083h,07Eh,09Eh,000h,00Fh,084h; 0x0800 |....V..F.f.~....|
        DB      09Bh,000h,0C7h,086h,07Ch,0FFh,000h,000h,0C7h,086h,07Eh,0FFh,000h,000h,0C7h,046h; 0x0810 |....|.....~....F|
        DB      080h,000h,000h,0C7h,046h,082h,0FFh,0FFh,0C7h,046h,084h,0FFh,0FFh,0C7h,046h,086h; 0x0820 |....F....F....F.|
        DB      0FFh,0FFh,0C7h,046h,088h,000h,000h,0C7h,046h,08Ah,009h,000h,0C7h,046h,08Ch,000h; 0x0830 |...F....F....F..|
        DB      000h,0C7h,046h,08Eh,000h,000h,0C7h,046h,090h,000h,000h,0C7h,046h,092h,000h,000h; 0x0840 |..F....F....F...|
        DB      0C7h,046h,098h,0FFh,0FFh,0C7h,046h,09Ch,001h,000h,0C7h,046h,096h,0FFh,0FFh,0C7h; 0x0850 |.F....F....F....|
        DB      046h,09Ah,001h,000h,0C7h,046h,094h,000h,000h,066h,06Ah,000h,066h,06Ah,000h,066h; 0x0860 |F....F...fj.fj.f|
        DB      06Ah,000h,0FFh,076h,0A0h,0FFh,076h,09Eh,08Dh,086h,07Ch,0FFh,08Ch,0D2h,0B9h,022h; 0x0870 |j..v..v...|...."|
        DB      000h                                            ; 0x0880 |.|
        call    FAR PTR @RecCtor$qnvt1ululult1         ; 0x0881 9a +st3 (emitted fixup)
        DB      0FFh,076h,0B2h,0FFh,076h,0B0h,0C4h,05Eh,0B0h,026h,0C4h,01Fh,026h,0FFh,05Fh,014h; 0x0886 |.v..v..^.&..&._.|
        DB      083h,0C4h,036h,066h,08Bh,046h,09Eh,066h,089h,046h,0A6h,066h,0C7h,046h,0C0h,001h; 0x0896 |..6f.F.f.F.f.F..|
        DB      000h,000h,000h,0C6h,046h,0ABh,001h              ; 0x08a6 |....F..|
L8AD:
        DB      066h,083h,07Eh,0D8h,000h,07Eh,029h,08Bh,05Eh,0D8h,08Eh,046h,0CAh,003h,05Eh,0C8h; 0x08ad |f.~..~).^..F..^.|
        DB      026h,08Ah,047h,0FFh,050h                        ; 0x08bd |&.G.P|
        call    FAR PTR @Op10_1599$quc                 ; 0x08c2 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,00Ah,0C0h,075h,006h,080h,07Eh,0ABh,000h,074h,005h; 0x08c7 |.....u..~..t.|
L8D4:
        DB      0B8h,001h,000h,0EBh,002h                        ; 0x08d4 |.....|
L8D9:
        DB      033h,0C0h                                       ; 0x08d9 |3.|
L8DB:
        DB      0EBh,003h                                       ; 0x08db |..|
L8DD:
        DB      0B8h,001h,000h                                  ; 0x08dd |...|
L8E0:
        DB      00Bh,0C0h,00Fh,084h,01Fh,001h,0C4h,05Eh,00Ah,026h,0FFh,077h,00Ah,026h,0FFh,077h; 0x08e0 |.......^.&.w.&.w|
        DB      008h,0FFh,076h,0A8h,0FFh,076h,0A6h              ; 0x08f0 |..v..v.|
        call    FAR PTR @Op10_14df$qnvt1               ; 0x08f7 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,00Ah,0C0h,00Fh,084h,000h,001h,06Ah,064h; 0x08fc |.........jd|
        call    FAR PTR @FarAlloc$qus                  ; 0x0907 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,0FCh,089h,046h,0FAh,00Bh,0C2h,074h,02Dh,0C7h,046h,0E8h; 0x090c |....V..F...t-.F.|
        DB      00Eh,000h,0FFh,076h,010h,0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h; 0x091c |...v..v..v..v..v|
        DB      0FCh,0FFh,076h,0FAh                             ; 0x092c |..v.........f6..|
        DB      09Ah,0FFh,0FFh,000h,000h                ; 0x0931 st3 -> (26,0x1354) REVERTED 001-r1 (frame-0 negative, law L8: the rewrite keys on the 9a opcode; record re-filed to the G2 ledger)
        DB      083h,0C4h,00Ch,066h,036h,083h,02Eh      ; 0x0937 |..v.........f6..|
        DB      010h,000h,015h,0C7h,046h,0E8h,006h,000h,0EBh,000h; 0x093c |....F.....|
L946:
        DB      08Bh,056h,0FCh,08Bh,046h,0FAh,089h,056h,0BEh,089h,046h,0BCh,0FFh,076h,0BEh,0FFh; 0x0946 |.V..F..V..F..v..|
        DB      076h,0BCh,0C4h,05Eh,0BCh,026h,0C4h,01Fh,026h,0FFh,05Fh,034h,083h,0C4h,004h,066h; 0x0956 |v..^.&..&._4...f|
        DB      08Bh,046h,0D8h,066h,003h,046h,0C0h,066h,050h,066h,0FFh,076h,0D8h,0FFh,076h,008h; 0x0966 |.F.f.F.fPf.v..v.|
        DB      0FFh,076h,006h                                  ; 0x0976 |.v.|
        call    FAR PTR @Op2_0ef8$qnvulul              ; 0x0979 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ch,066h,06Ah,0FFh,0FFh,076h,0BEh,0FFh,076h,0BCh,0FFh,076h,008h,0FFh; 0x097e |...fj..v..v..v..|
        DB      076h,006h                                       ; 0x098e |v.|
        call    FAR PTR @Op2_10f9$qnvt1ul              ; 0x0990 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ch,066h,06Ah,0FFh,0FFh,076h,0BEh,0FFh,076h,0BCh; 0x0995 |...fj..v..v.|
        call    FAR PTR @Op51_1be4$qulnv               ; 0x09a1 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0FFh,076h,0BEh,0FFh,076h,0BCh,0C4h,05Eh,0BCh,026h,0C4h,01Fh,026h; 0x09a6 |....v..v..^.&..&|
        DB      0FFh,05Fh,034h,083h,0C4h,004h,066h,0FFh,076h,0D8h,0FFh,076h,0BEh,0FFh,076h,0BCh; 0x09b6 |._4...f.v..v..v.|
        DB      0FFh,036h,052h,04Fh,0FFh,036h,050h,04Fh         ; 0x09c6 |.6RO.6PO|
        call    FAR PTR @Op42_3b4b$qnvt1ul             ; 0x09ce 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ch,066h,06Ah,000h,066h,06Ah,000h,066h,06Ah,000h,066h,0FFh,076h,0D0h; 0x09d3 |...fj.fj.fj.f.v.|
        DB      066h,0FFh,076h,0D4h,0FFh,076h,0CAh,0FFh,076h,0C8h,0FFh,076h,008h,0FFh,076h,006h; 0x09e3 |f.v..v..v..v..v.|
        call    FAR PTR @RecRead$qnusust1ululululul    ; 0x09f3 9a +st3 (emitted fixup)
        DB      083h,0C4h,01Ch,066h,08Bh,046h,0C0h,066h,048h,066h,029h,046h,0D8h; 0x09f8 |...f.F.fHf)F.|
LA05:
        DB      066h,0FFh,046h,0D8h                             ; 0x0a05 |f.F.|
LA09:
        DB      066h,08Bh,046h,0D8h,066h,03Bh,046h,0CCh,00Fh,08Ch,067h,0FDh,066h,083h,07Eh,0C8h; 0x0a09 |f.F.f;F...g.f.~.|
        DB      000h,074h,016h,0FFh,076h,0CAh,0FFh,076h,0C8h    ; 0x0a19 |.t..v..v.|
        call    FAR PTR @FarFree$qnvt1                 ; 0x0a22 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,066h,0C7h,046h,0C8h,000h,000h,000h,000h; 0x0a27 |...f.F.....|
LA32:
        DB      0EBh,00Ch                                       ; 0x0a32 |..|
LA34:
        DB      01Eh,068h,0DEh,01Dh                             ; 0x0a34 |.h..|
        call    FAR PTR @Op51_06a4$qnv                 ; 0x0a38 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h                                  ; 0x0a3d |...|
LA40:
        DB      066h,0FFh,076h,0B4h,066h,0FFh,076h,0B8h,0FFh,076h,008h,0FFh,076h,006h; 0x0a40 |f.v.f.v..v..v.|
        call    FAR PTR @Op2_0ef8$qnvulul              ; 0x0a4e 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ch,08Bh,046h,0DCh,036h,0A3h,014h,000h,08Dh,066h,0FEh,01Fh,05Dh,04Dh; 0x0a53 |....F.6....f..]M|
        DB      0CBh                                            ; 0x0a63 |.|

        SEG26C  ENDS
        END
