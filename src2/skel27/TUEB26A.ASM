; TUEB26A.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 237 B vs the authored
; span 237 B (+0), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 7 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 7 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   none (cell emitted only its far-call records)
; The mnemonic original is archived at asm-mnemonic-20261022/TUEB26A.ASM.
;
; TUEB26A.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 237 B vs the authored
; span 237 B (+0), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 7 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 7 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   none (cell emitted only its far-call records)
; The mnemonic original is archived at asm-mnemonic-20261022/TUEB26A.ASM.
;
; TUEB26A.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 239 B vs the authored
; span 237 B (+2), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 7 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 7 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   1x span2 grp->grp1 @+0x0001
; The mnemonic original is archived at asm-mnemonic-20261022/TUEB26A.ASM.
;
; TUEB26A.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 239 B vs the authored
; span 237 B (+2), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 7 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 7 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   1x span2 grp->grp1 @+0x0001
; The mnemonic original is archived at asm-mnemonic-20261022/TUEB26A.ASM.
;
; TUEB26A.ASM - split from TUEB26.ASM (session-17 fix-forward):
; span A = fn03/ThingRefNew4 [0x025c,0x0349) 237 B. T349A64.OBJ now
; interleaves between this and TUEB26B (the target zone order).
; cluster + fn09 = MAIN16.DLL seg 26 (gid 0x10c8) spans [0x025c,0x0349)
; and [0x0a64,0x0fd3), authored as period TASM (ticket 003-task-ord26-tus,
; org run 20261022-1217, session 13). G2-side: ord-26 has no positional
; correctness yet (cand SEG26C is parked content at offset 0); this cell
; parks beside H26HEAD/CASTTU, UNWIRED (lane 002 owns the wiring window).
;
; TU-EB = {fn@0x25c, fn09} by the near-call closure (ladder-batch2 §6
; errata): 0x0f1a `push cs; call 0x025c` (fn09 -> fn03/ThingRefNew4) is
; the same-TU near-call edge. The two spans are DISJOINT in the target
; (the fns at 0x349/0x3ca/0x432/0x5c4/0x6c5 + the unarmed run between
; are NOT in the closure) - this ONE module authors both spans
; back-to-back; the cutover interleave is the link-order problem, not
; this file's. NOTE for the next TU-1 window: the fn at 0x349 registers
; head 1 (sel site 0x372 -> (26,0x10c0), flags 0x0402) like fn@0x25c;
; whether it joins TU-EB or stands alone is UNPROVEN (no near-call
; edge) - left out per the errata, flagged in the readout.
;
; STRUCTURE (bytes = the zone hex, capstone + record walk 2026-10-22;
; draft = src2/skel27/probe/EB0B10V3.CPP + src2/app/EB0B10.CPP):
;   [0x025c,0x0349) 237 B  fn03 (the draft's ThingRefNew4 - the creator
;                          fn09's DynRefArray arm calls near): frame 8,
;                          FarAlloc(0x36), PoseInit7 head-1 vt stamp,
;                          2x TextListInit + 2x EntryAdopt, tally inc.
;                          Registers head 1 (0x10c0) via the vt-sel
;                          RECORD @0x2a9 - see DEBT-LITERAL below.
;   [0x0a64,0x0b10) 172 B  fn09's SEVEN-cell block cluster (the draft's
;                          "EH ladder 6 of the draft header + 1"): cells
;                          0xa64(10B)/0xa6e/0xa7c/0xa8a -> seg4:0x2908,
;                          0xa98 -> (26,0xfd3), 0xaa6 -> (26,0xff6) (the
;                          unarmed-gap class TDs, IN-SEG), 0xab4 ->
;                          seg4:0x298c; 4-B anchor 0xac2; tail; NINE
;                          chain slots (6 armed -> cells 1/3/4/5/6/7 +
;                          3 inert 0x1e/0x2e/0x3e deltas) with the 9th
;                          armed chain CUT to its 2-B offset half at
;                          0xb0e (the GA48T chain-3 law).
;   [0x0b10,0x0fd3) 1219 B fn09 @CacheLoad (the segment's biggest fn):
;                          armed trio (head = THIS module's block, bx =
;                          0xac2), EH ladder 6 {6,0xe,0x16,0x26,0x36,
;                          0x46,0x2e,0x1e,0x3e}, the resource-reader
;                          loop, the two new-expression arms (fn03 near
;                          + GA025C far), the gCache tail
;                          ([0x4f58]/[0x4f5a] DGROUP literals).
;
; FIXUP AUTHORING (target zone = 56 records: EB-a 9 + cluster 13 + fn09
; 34; batch2 §1 rows re-walked 2026-10-22):
;   EMITTED (41):
;     st2 DGROUP x2  `mov ax, DGROUP` @0x25d/@0xb11 (the C0DG
;                    loader-residual class, GA48T law).
;     st2 SELF   x1  `mov ax, SEG EB0BLK` @0xb25 -> target (26,0x0000).
;                    THE TARGET DATUM SAYS OFFSET 0 = the unit-1 head,
;                    NOT this cluster: fn09's trio registers the module
;                    head at s26:0x0000 (the trio TU's head) while its
;                    block cluster lives at 0xa64 - head registration
;                    crosses module files by class (batch2 §0). The
;                    emitted record parks EB0BLK's offset; the datum
;                    delta rides the G2 record-debt ledger (the CASTTU
;                    st2-SELF law).
;     st3 CRT   x38  fn09's far surface + EB-a's: F_CHKSTK@ x2
;                    (1,0x4106), ___InitExceptBlocks x1 (55,0), seg34
;                    x16: @TextListInit$qnvt1 x6 (0xe42), @EntryAdopt$
;                    qnvt1 x2 (0x10a6), @EntryQuery$qnvt1 x2 (0x1486),
;                    @EntryRelease$qnvus x4 (0xf3c), @EntryAddCh$qnvt1us
;                    x2 (0x11fd - NEW binding name, no prior render);
;                    seg1 x8 (beyond F_CHKSTK@ x2 above):
;                    @FarAlloc$qus x3 (0x402a), @FarAllocW$qus x2
;                    (0x4080 - NEW), @FarFree$qnvt1 x2 (0x3f8a),
;                    @RecCtor$qnvt1ululult1 x1 (0x47eb - NEW, the
;                    EB0B10V1 free-fn spelling); seg2: @RecSeek$
;                    qnvt1t1usus (0xec1), @RecRead$qnusust1ululululul
;                    (0xbde), @RecFind$qnususululul (0x1165) - NEW (the
;                    resource-file reader family); seg7:
;                    @PoseInit7$qnvt1ususus (0x25c - LIVE EXT27 public),
;                    @CachePut$qnvt1 (0x35c - NEW); seg29: @Warn29$qnvt1
;                    (0x1963 - LIVE EXT27 public; the EB0B10 draft's
;                    MsgSend29 is the same target, the GD10A4 spelling
;                    stands); seg51: @RecIsEmpty$qnvt1 (0x442 - NEW);
;                    seg27: @PoseCreate$qnvt1usus (0x25c - LIVE band
;                    public, GA025C.OBJ); seg55: @ObjDrop$qnvus (0x30b -
;                    the CASTTU spelling, stub rides the wiring window);
;                    seg26 in-seg: @ThingRefAdd$qnvt1 (0x19ee) +
;                    @ThingStrCopy$qnvt1t1ul (0x1a0e) - CASTTU's fnB/fnC
;                    under these spellings) - documented wiring step 0b,
;                    readout.
;   DEBT (15):
;     DEFER-RAW x7  cluster TDs: 4x seg4:0x2908 + seg4:0x298c (TDPSTUB
;                   parked, GA48T law) + 2x (26,0xfd3)/(26,0xff6) in-seg
;                   TD data living in the UNAUTHORED unarmed gap - the
;                   same `DD FAR PTR @$xt$...` cutover class, verbatim
;                   FF FF 00 00.
;     ST5-RAW   x6  cluster chains 0xace/0xad6/0xade/0xaee/0xafe/0xb0e
;                   (M3 law: no TASM directive emits st5; raw DB, target
;                   file bytes are the placeholder values).
;     ST5-IMM   x1  the trio `mov bx, 0AC2h`... rendered as the raw
;                   imm16 form `DB 0BBh,0FFh,0FFh` @0xb27 -> (26,0xac2)
;                   (the GA48T 0x5d law: the record site is the
;                   instruction's immediate half; the bytes are the
;                   target's own).
;     LITERAL   x1  EB-a's vt-sel half @0x2a9 -> (26,0x10c0) flags
;                   0x0402 (additive): the `mov word ptr es:[bx+2], 0`
;                   instruction renders the exact bytes, the record
;                   retires at the G2 cutover (the GC0CDAT vt-selector
;                   law). The offset half is the literal 0x10c8 @0x2ab.
;
; ENCODING LAWS (.386 module, the CASTTU/GC0CDAT class): USE16 explicit;
; 66-prefix forms + 0f-8x long jcc render exactly; cbw (98) vs cwde
; (66 98) spelled per byte; push imm16 real (68 iw) only where BCC used
; it (0x1dec/0xd2/0xd1 - all >7Fh, TASM-native); the near call
; `push cs; call NEAR PTR EB25C` = the intra-TU law.
;
; binds it; the draft-derived PUBDEF spelling, no prior render exists,
; G2 binding name). fn@0x25c/trio/TUd fns: no far consumers anywhere in
; the binary (record scan 2026-10-22) - their publics wait on their
; drafts (the CASTTU fnB/fnC/fnD law).
;
; -zCSEG26C physical, head-first, beside H26HEAD/CASTTU). 237 + 1219 =
; 1456 B even -> no parity pad. TASM cell: /ml /t.

        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @FarAllocW$qus:FAR
        EXTRN   @FarFree$qnvt1:FAR
        EXTRN   @PoseInit7$qnvt1ususus:FAR
        EXTRN   @PoseCreate$qnvt1usus:FAR
        EXTRN   @TextListInit$qnvt1:FAR
        EXTRN   @EntryAdopt$qnvt1:FAR
        EXTRN   @EntryQuery$qnvt1:FAR
        EXTRN   @EntryRelease$qnvus:FAR
        EXTRN   @EntryAddCh$qnvt1us:FAR
        EXTRN   @RecSeek$qnvt1t1usus:FAR
        EXTRN   @RecRead$qnusust1ululululul:FAR
        EXTRN   @RecFind$qnususululul:FAR
        EXTRN   @RecCtor$qnvt1ululult1:FAR
        EXTRN   @RecIsEmpty$qnvt1:FAR
        EXTRN   @CachePut$qnvt1:FAR
        EXTRN   @Warn29$qnvt1:FAR
        EXTRN   @ObjDrop$qnvus:FAR
        EXTRN   @ThingRefAdd$qnvt1:FAR
        EXTRN   @ThingStrCopy$qnvt1t1ul:FAR

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG26C  SEGMENT WORD USE16 PUBLIC 'CODE'
        ASSUME  cs:SEG26C

EB25C:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,008h,000h; 0x025c |...EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x0269 9a +st3 (emitted fixup)
        DB      066h,083h,07Eh,006h,000h,075h,016h,06Ah,036h    ; 0x026e |f.~..u.j6|
        call    FAR PTR @FarAlloc$qus                  ; 0x0277 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,00Fh,084h,0ABh,000h; 0x027c |....V..F.......|
EB28B:
        DB      06Ah,0FFh,06Ah,002h,06Ah,001h,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h; 0x028b |j.j.j..v..v..v.|
        call    FAR PTR @PoseInit7$qnvt1ususus         ; 0x029a 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ch,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0C8h; 0x029f |....^.&.G...&...|
        DB      010h,066h,06Ah,000h,08Bh,046h,006h,005h,016h,000h,0FFh,076h,008h,050h; 0x02af |.fj..F.....v.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x02bd 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,066h,06Ah,000h,08Bh,046h,006h,005h,026h,000h,0FFh,076h,008h,050h; 0x02c2 |...fj..F..&..v.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x02d2 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0C4h,05Eh,006h,026h,0C7h,047h,006h,00Eh,000h,0C4h,05Eh,006h,026h; 0x02d7 |....^.&.G....^.&|
        DB      0C7h,047h,008h,00Dh,000h,066h,08Bh,046h,00Ch,066h,089h,046h,0FAh,0C4h,05Eh,0FAh; 0x02e7 |.G...f.F.f.F..^.|
        DB      026h,0FFh,077h,00Ah,026h,0FFh,077h,008h,08Bh,046h,006h,005h,016h,000h,0FFh,076h; 0x02f7 |&.w.&.w..F.....v|
        DB      008h,050h                                       ; 0x0307 |.P|
        call    FAR PTR @EntryAdopt$qnvt1              ; 0x0309 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,066h,08Bh,046h,010h,066h,089h,046h,0F6h,0C4h,05Eh,0F6h,026h,0FFh; 0x030e |...f.F.f.F..^.&.|
        DB      077h,00Ah,026h,0FFh,077h,008h,08Bh,046h,006h,005h,026h,000h,0FFh,076h,008h,050h; 0x031e |w.&.w..F..&..v.P|
        call    FAR PTR @EntryAdopt$qnvt1              ; 0x032e 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h                                  ; 0x0333 |...|
EB336:
        DB      066h,036h,0FFh,006h,010h,000h,08Bh,056h,008h,08Bh,046h,006h,08Dh,066h,0FEh,01Fh; 0x0336 |f6.....V..F..f..|
        DB      05Dh,04Dh,0CBh                                  ; 0x0346 |]M.|

        SEG26C  ENDS
        END
