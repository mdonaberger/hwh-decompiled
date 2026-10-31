; TUEB26B.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 1391 B vs the authored
; span 1391 B (+0), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 29 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 29 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   none (cell emitted only its far-call records)
; The mnemonic original is archived at asm-mnemonic-20261022/TUEB26B.ASM.
;
; TUEB26B.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 1391 B vs the authored
; span 1391 B (+0), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 29 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 29 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   none (cell emitted only its far-call records)
; The mnemonic original is archived at asm-mnemonic-20261022/TUEB26B.ASM.
;
; TUEB26B.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 1428 B vs the authored
; span 1391 B (+37), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 29 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 29 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   1x span2 grp->grp1 @+0x00ad | 1x span2 seg->seg2 @+0x00c1
; The mnemonic original is archived at asm-mnemonic-20261022/TUEB26B.ASM.
;
; TUEB26B.ASM - split from TUEB26.ASM (session-17 fix-forward: the
; target interleave needs T349A64 between the spans - one OBJ cannot
; express it; span B = fn09 cluster + body [0x0a64,0x0xfd3) 1,391 B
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
;                    stubs; THEIR PUBLICS must be added to CASTTU.ASM at
;                    the wiring window (L19EE/L1A0E labels go PUBLIC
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
; PUBLICS: @CacheLoad$qnvt1ul (fn09 - ord 29's far consumer at 14a8
; binds it; the draft-derived PUBDEF spelling, no prior render exists,
; G2 binding name). fn@0x25c/trio/TUd fns: no far consumers anywhere in
; the binary (record scan 2026-10-22) - their publics wait on their
; drafts (the CASTTU fnB/fnC/fnD law).
;
; SEGMENT: SEG26C WORD USE16 PUBLIC 'CODE' (merges with EC1354's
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
        EXTRN   @Op26_0fd3$qnv:FAR
        EXTRN   @Op26_0ff6$qnv:FAR   ; fixpar2 demand

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG26C  SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @CacheLoad$qnvt1ul
        ASSUME  cs:SEG26C

EB0BLK:
        DB      0FFh,0FFh,000h,000h,004h,000h,0EEh,0FFh,000h,000h,0FFh,0FFh,000h,000h,004h,000h; 0x0a64 |................|
        DB      0DEh,0FFh,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h,004h,000h,0CEh,0FFh; 0x0a74 |................|
        DB      000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h,004h,000h,0BEh,0FFh,000h,000h; 0x0a84 |................|
        DB      000h,000h,000h,000h                     ; 0x0a94 |......... ......|
        DD      FAR PTR @Op26_0fd3$qnv                  ; 0x0a98 st3 -> (26,0x0fd3) EMITTED (fixpar2)
        DB      087h,020h,0BAh,0FFh,000h,000h,000h,000h ; 0x0a9c |......... ......|
        DB      000h,000h                               ; 0x0aa4 |....... ........|
        DD      FAR PTR @Op26_0ff6$qnv                  ; 0x0aa6 st3 -> (26,0x0ff6) EMITTED (fixpar2)
        DB      087h,020h,0B6h,0FFh,000h,000h,000h,000h,000h,000h ; 0x0aa8 |....... ........|
        DB      0FFh,0FFh,000h,000h,08Fh,040h,0B2h,0FFh,000h,000h,000h,000h,000h,000h,000h,000h; 0x0ab4 |.....@..........|
        DB      000h,000h,094h,0FFh,000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h; 0x0ac4 |................|
        DB      008h,000h,0FFh,0FFh,006h,000h,005h,000h,008h,000h,0FFh,0FFh,006h,000h,005h,000h; 0x0ad4 |................|
        DB      000h,000h,0FFh,0FFh,01Eh,000h,005h,000h,008h,000h,0FFh,0FFh,006h,000h,005h,000h; 0x0ae4 |................|
        DB      000h,000h,0FFh,0FFh,02Eh,000h,005h,000h,008h,000h,0FFh,0FFh,006h,000h,005h,000h; 0x0af4 |................|
        DB      000h,000h,0FFh,0FFh,03Eh,000h,005h,000h,008h,000h,0FFh,0FFh; 0x0b04 |....>.......|
@CacheLoad$qnvt1ul:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,0D4h,000h; 0x0b10 |...EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x0b1d 9a +st3 (emitted fixup)
        DB      056h,057h,0B8h,0FFh,0FFh,0BBh,0FFh,0FFh         ; 0x0b22 |VW......|
        call    FAR PTR ___InitExceptBlocks            ; 0x0b2a 9a +st3 (emitted fixup)
        DB      0C7h,046h,0A0h,006h,000h,066h,06Ah,000h,016h,08Dh,046h,0EEh,050h; 0x0b2f |.F...fj...F.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x0b3c 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,066h,06Ah,000h,016h,08Dh,046h,0DEh,050h; 0x0b41 |...fj...F.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x0b4c 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0C6h,046h,093h,000h,066h,0C7h,046h,08Eh,000h,000h,000h,000h,0C4h; 0x0b51 |....F..f.F......|
        DB      01Eh,050h,04Fh,066h,026h,08Bh,047h,066h,066h,089h,086h,07Eh,0FFh,066h,0C7h,086h; 0x0b61 |.POf&.Gff..~.f..|
        DB      07Ah,0FFh,000h,000h,000h,000h,016h,08Dh,046h,086h,050h,016h,08Dh,046h,08Ah,050h; 0x0b71 |z.......F.P..F.P|
        DB      0FFh,076h,080h,0FFh,0B6h,07Eh,0FFh              ; 0x0b81 |.v...~.|
        call    FAR PTR @RecSeek$qnvt1t1usus           ; 0x0b88 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ch,066h,08Bh,046h,08Ah,066h,03Bh,046h,086h,075h,006h,066h,083h,08Eh; 0x0b8d |...f.F.f;F.u.f..|
        DB      07Ah,0FFh,002h                                  ; 0x0b9d |z..|
EBBA0:
        DB      066h,08Bh,046h,08Ah,066h,083h,0C0h,01Eh,066h,03Bh,046h,086h,07Fh,016h,0C6h,046h; 0x0ba0 |f.F.f...f;F....F|
        DB      093h,001h,066h,083h,08Eh,07Ah,0FFh,001h,066h,08Bh,046h,08Ah,066h,083h,0C0h,01Dh; 0x0bb0 |..f..z..f.F.f...|
        DB      066h,089h,046h,086h                             ; 0x0bc0 |f.F.|
EBBC4:
        DB      066h,06Ah,000h,066h,06Ah,000h,066h,06Ah,000h,066h,0FFh,076h,086h,066h,0FFh,076h; 0x0bc4 |fj.fj.fj.f.v.f.v|
        DB      08Ah,016h,08Dh,086h,04Ch,0FFh,050h,0FFh,076h,080h,0FFh,0B6h,07Eh,0FFh; 0x0bd4 |....L.P.v...~.|
        call    FAR PTR @RecRead$qnusust1ululululul    ; 0x0be2 9a +st3 (emitted fixup)
        DB      083h,0C4h,01Ch,033h,0F6h,0C6h,046h,092h,000h,0E9h,069h,002h; 0x0be7 |...3..F...i.|
EBBF3:
        DB      08Ah,082h,04Ch,0FFh,098h,03Dh,0FAh,0FFh,00Fh,085h,038h,002h,066h,06Ah,000h,066h; 0x0bf3 |..L..=....8.fj.f|
        DB      06Ah,0FFh,066h,00Fh,0BFh,0C6h,066h,003h,046h,08Ah,066h,050h,0FFh,076h,080h,0FFh; 0x0c03 |j.f...f.F.fP.v..|
        DB      0B6h,07Eh,0FFh                                  ; 0x0c13 |.~.|
        call    FAR PTR @RecFind$qnususululul          ; 0x0c16 9a +st3 (emitted fixup)
        DB      083h,0C4h,010h,089h,056h,090h,089h,046h,08Eh,066h,083h,07Eh,08Eh,000h,00Fh,084h; 0x0c1b |....V..F.f.~....|
        DB      0FCh,001h,0C4h,05Eh,08Eh,066h,026h,083h,07Fh,004h,011h,00Fh,085h,0E3h,001h,0FFh; 0x0c2b |...^.f&.........|
        DB      076h,090h,0FFh,076h,08Eh,0C4h,05Eh,08Eh,026h,0C4h,01Fh,026h,0FFh,05Fh,010h,083h; 0x0c3b |v..v..^.&..&._..|
        DB      0C4h,004h,08Bh,0F8h,08Dh,045h,001h,050h         ; 0x0c4b |.....E.P|
        call    FAR PTR @FarAllocW$qus                 ; 0x0c53 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,084h,089h,046h,082h,066h,083h,07Eh,082h,000h,00Fh,084h; 0x0c58 |....V..F.f.~....|
        DB      0E5h,000h,0C7h,086h,02Ah,0FFh,000h,000h,0C7h,086h,02Ch,0FFh,000h,000h,0C7h,086h; 0x0c68 |....*.....,.....|
        DB      02Eh,0FFh,000h,000h,0C7h,086h,030h,0FFh,0FFh,0FFh,0C7h,086h,032h,0FFh,0FFh,0FFh; 0x0c78 |......0.....2...|
        DB      0C7h,086h,034h,0FFh,0FFh,0FFh,0C7h,086h,036h,0FFh,000h,000h,0C7h,086h,038h,0FFh; 0x0c88 |..4.....6.....8.|
        DB      009h,000h,0C7h,086h,03Ah,0FFh,000h,000h,0C7h,086h,03Ch,0FFh,000h,000h,0C7h,086h; 0x0c98 |....:.....<.....|
        DB      03Eh,0FFh,000h,000h,0C7h,086h,040h,0FFh,000h,000h,0C7h,086h,046h,0FFh,0FFh,0FFh; 0x0ca8 |>.....@.....F...|
        DB      0C7h,086h,04Ah,0FFh,001h,000h,0C7h,086h,044h,0FFh,0FFh,0FFh,0C7h,086h,048h,0FFh; 0x0cb8 |..J.....D.....H.|
        DB      001h,000h,0C7h,086h,042h,0FFh,000h,000h,066h,06Ah,000h,066h,06Ah,000h,066h,06Ah; 0x0cc8 |....B...fj.fj.fj|
        DB      000h,0FFh,076h,084h,0FFh,076h,082h,08Dh,086h,02Ah,0FFh,08Ch,0D2h,0B9h,022h,000h; 0x0cd8 |..v..v...*....".|
        call    FAR PTR @RecCtor$qnvt1ululult1         ; 0x0ce8 9a +st3 (emitted fixup)
        DB      0FFh,076h,090h,0FFh,076h,08Eh,0C4h,05Eh,08Eh,026h,0C4h,01Fh,026h,0FFh,05Fh,014h; 0x0ced |.v..v..^.&..&._.|
        DB      083h,0C4h,036h,066h,08Bh,046h,082h,066h,089h,086h,06Eh,0FFh,0C7h,046h,0A0h,00Eh; 0x0cfd |..6f.F.f..n..F..|
        DB      000h,0FFh,0B6h,070h,0FFh,0FFh,0B6h,06Eh,0FFh,016h,08Dh,046h,0CEh,050h; 0x0d0d |...p...n...F.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x0d1b 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,089h,096h,06Ch,0FFh,089h,086h,06Ah,0FFh,0FFh,0B6h,06Ch,0FFh,0FFh; 0x0d20 |.....l...j...l..|
        DB      0B6h,06Ah,0FFh,016h,08Dh,046h,0EEh,050h         ; 0x0d30 |.j...F.P|
        call    FAR PTR @EntryQuery$qnvt1              ; 0x0d38 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,06Ah,002h,016h,08Dh,046h,0CEh,050h; 0x0d3d |...j...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x0d47 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h                                  ; 0x0d4c |...|
EBD4F:
        DB      066h,083h,07Eh,082h,000h,074h,016h,0FFh,076h,084h,0FFh,076h,082h; 0x0d4f |f.~..t..v..v.|
        call    FAR PTR @FarFree$qnvt1                 ; 0x0d5c 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,066h,0C7h,046h,082h,000h,000h,000h,000h; 0x0d61 |...f.F.....|
EBD6C:
        DB      0FFh,076h,090h,0FFh,076h,08Eh           ; 0x0d6c |.v..v...........|
        DB      09Ah,0FFh,0FFh,000h,000h                ; 0x0d73 st3 -> (26,0x19ee) REVERTED 001-r1 (frame-0 negative, law L8; record re-filed to the G2 ledger)
        DB      083h,0C4h,004h,08Bh,0F8h                ; 0x0d78 |.v..v...........|
        DB      08Dh,045h,001h,050h                             ; 0x0d7c |.E.P|
        call    FAR PTR @FarAllocW$qus                 ; 0x0d80 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,084h,089h,046h,082h,066h,083h,07Eh,082h,000h,074h,069h; 0x0d85 |....V..F.f.~..ti|
        DB      066h,00Fh,0BFh,0C7h,066h,050h,0FFh,076h,084h,0FFh,076h,082h,0FFh,076h,090h,0FFh; 0x0d95 |f...fP.v..v..v..|
        DB      076h,08Eh                               ; 0x0da5 |v.........f.F.f.|
        DB      09Ah,0FFh,0FFh,000h,000h                ; 0x0da8 st3 -> (26,0x1a0e) REVERTED 001-r1 (frame-0 negative, law L8; record re-filed to the G2 ledger)
        DB      083h,0C4h,00Ch,066h,08Bh,046h,082h,066h,089h ; 0x0dae |v.........f.F.f.|
        DB      086h,076h,0FFh,0C7h,046h,0A0h,016h,000h,0FFh,0B6h,078h,0FFh,0FFh,0B6h,076h,0FFh; 0x0db5 |.v..F.....x...v.|
        DB      016h,08Dh,046h,0BEh,050h                        ; 0x0dc5 |..F.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x0dca 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,089h,096h,074h,0FFh,089h,086h,072h,0FFh,0FFh,0B6h,074h,0FFh,0FFh; 0x0dcf |.....t...r...t..|
        DB      0B6h,072h,0FFh,016h,08Dh,046h,0DEh,050h         ; 0x0ddf |.r...F.P|
        call    FAR PTR @EntryQuery$qnvt1              ; 0x0de7 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,06Ah,002h,016h,08Dh,046h,0BEh,050h; 0x0dec |...j...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x0df6 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h                                  ; 0x0dfb |...|
EBDFE:
        DB      066h,083h,07Eh,082h,000h,074h,016h,0FFh,076h,084h,0FFh,076h,082h; 0x0dfe |f.~..t..v..v.|
        call    FAR PTR @FarFree$qnvt1                 ; 0x0e0b 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,066h,0C7h,046h,082h,000h,000h,000h,000h; 0x0e10 |...f.F.....|
EBE1B:
        DB      0EBh,00Ah                                       ; 0x0e1b |..|
EBE1D:
        DB      066h,083h,08Eh,07Ah,0FFh,004h,0C6h,046h,092h,001h; 0x0e1d |f..z...F..|
EBE27:
        DB      0EBh,00Ch                                       ; 0x0e27 |..|
EBE29:
        DB      01Eh,068h,0ECh,01Dh                             ; 0x0e29 |.h..|
        call    FAR PTR @Warn29$qnvt1                  ; 0x0e2d 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h                                  ; 0x0e32 |...|
EBE35:
        DB      0EBh,024h                                       ; 0x0e35 |.$|
EBE37:
        DB      08Ah,082h,04Ch,0FFh,050h,016h,08Dh,046h,0DEh,050h; 0x0e37 |..L.P..F.P|
        call    FAR PTR @EntryAddCh$qnvt1us            ; 0x0e41 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,08Ah,082h,04Ch,0FFh,050h,016h,08Dh,046h,0EEh,050h; 0x0e46 |.....L.P..F.P|
        call    FAR PTR @EntryAddCh$qnvt1us            ; 0x0e53 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h                                  ; 0x0e58 |...|
EBE5B:
        DB      046h                                            ; 0x0e5b |F|
EBE5C:
        DB      080h,07Eh,092h,000h,075h,022h,083h,0FEh,01Eh,07Dh,01Dh,080h,0BAh,04Ch,0FFh,000h; 0x0e5c |.~..u"...}...L..|
        DB      074h,016h,08Ah,082h,04Ch,0FFh,098h,03Dh,00Dh,000h,074h,00Ch,08Ah,082h,04Ch,0FFh; 0x0e6c |t...L..=..t...L.|
        DB      098h,03Dh,00Ah,000h,00Fh,085h,06Fh,0FDh         ; 0x0e7c |.=....o.|
EBE84:
        DB      016h,08Dh,046h,0DEh,050h                        ; 0x0e84 |..F.P|
        call    FAR PTR @RecIsEmpty$qnvt1              ; 0x0e89 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,00Ah,0C0h,075h,006h,066h,083h,08Eh,07Ah,0FFh,008h; 0x0e8e |.....u.f..z..|
EBE9B:
        DB      066h,083h,0BEh,07Ah,0FFh,000h,074h,045h,06Ah,026h; 0x0e9b |f..z..tEj&|
        call    FAR PTR @FarAlloc$qus                  ; 0x0ea5 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,0BCh,089h,046h,0BAh,00Bh,0C2h,074h,029h,0C7h,046h,0A0h; 0x0eaa |....V..F...t).F.|
        DB      026h,000h,066h,0FFh,0B6h,07Ah,0FFh,068h,0D2h,000h,0FFh,076h,0BCh,0FFh,076h,0BAh; 0x0eba |&.f..z.h...v..v.|
        call    FAR PTR @PoseCreate$qnvt1usus          ; 0x0eca 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ah,066h,036h,083h,02Eh,010h,000h,007h,0C7h,046h,0A0h,01Eh,000h,0EBh; 0x0ecf |...f6......F....|
        DB      000h                                            ; 0x0edf |.|
EBEE0:
        DB      08Bh,056h,0BCh,08Bh,046h,0BAh,0EBh,04Ch         ; 0x0ee0 |.V..F..L|
EBEE8:
        DB      06Ah,036h                                       ; 0x0ee8 |j6|
        call    FAR PTR @FarAlloc$qus                  ; 0x0eea 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,0B8h,089h,046h,0B6h,00Bh,0C2h,074h,032h,0C7h,046h,0A0h; 0x0eef |....V..F...t2.F.|
        DB      036h,000h,066h,0FFh,0B6h,07Ah,0FFh,016h,08Dh,046h,0DEh,050h,016h,08Dh,046h,0EEh; 0x0eff |6.f..z...F.P..F.|
        DB      050h,068h,0D1h,000h,0FFh,076h,0B8h,0FFh,076h,0B6h,00Eh,0E8h,03Fh,0F3h,083h,0C4h; 0x0f0f |Ph...v..v...?...|
        DB      012h,066h,036h,083h,02Eh,010h,000h,00Bh,0C7h,046h,0A0h,02Eh,000h,0EBh,000h; 0x0f1f |.f6......F.....|
EBF2E:
        DB      08Bh,056h,0B8h,08Bh,046h,0B6h                   ; 0x0f2e |.V..F.|
EBF34:
        DB      089h,016h,05Ah,04Fh,0A3h,058h,04Fh,0FFh,036h,05Ah,04Fh,0FFh,036h,058h,04Fh; 0x0f34 |..ZO.XO.6ZO.6XO|
        call    FAR PTR @CachePut$qnvt1                ; 0x0f43 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,066h,083h,03Eh,058h,04Fh,000h,074h,052h,066h,0A1h,058h,04Fh,066h; 0x0f48 |...f.>XO.tRf.XOf|
        DB      089h,046h,0B2h,066h,083h,07Eh,0B2h,000h,074h,03Ah,06Ah,000h,0FFh,076h,0B4h,0FFh; 0x0f58 |.F.f.~..t:j..v..|
        DB      076h,0B2h                                       ; 0x0f68 |v.|
        call    FAR PTR @ObjDrop$qnvus                 ; 0x0f6a 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,066h,00Fh,0B7h,0C0h,066h,036h,001h,006h,010h,000h,0C7h,046h,0A0h; 0x0f6f |...f...f6.....F.|
        DB      046h,000h,06Ah,003h,0FFh,076h,0B4h,0FFh,076h,0B2h,0C4h,05Eh,0B2h,026h,0C4h,01Fh; 0x0f7f |F.j..v..v..^.&..|
        DB      026h,0FFh,01Fh,083h,0C4h,006h,0C7h,046h,0A0h,03Eh,000h,0EBh,000h; 0x0f8f |&......F.>...|
EBF9C:
        DB      066h,0C7h,006h,058h,04Fh,000h,000h,000h,000h    ; 0x0f9c |f..XO....|
EBFA5:
        DB      06Ah,002h,016h,08Dh,046h,0DEh,050h              ; 0x0fa5 |j...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x0fac 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,06Ah,002h,016h,08Dh,046h,0EEh,050h; 0x0fb1 |...j...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x0fbb 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,08Bh,046h,094h,036h,0A3h,014h,000h,05Fh,05Eh,08Dh,066h,0FEh,01Fh; 0x0fc0 |....F.6..._^.f..|
        DB      05Dh,04Dh,0CBh                                  ; 0x0fd0 |]M.|

        SEG26C  ENDS
        END
