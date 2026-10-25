; EC1354L.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 874 B vs the authored
; span 874 B (+0), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 23 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 23 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   none (cell emitted only its far-call records)
; The mnemonic original is archived at asm-mnemonic-20261022/EC1354L.ASM.
;
; EC1354L.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 874 B vs the authored
; span 874 B (+0), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 23 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 23 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   none (cell emitted only its far-call records)
; The mnemonic original is archived at asm-mnemonic-20261022/EC1354L.ASM.
;
; EC1354L.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 890 B vs the authored
; span 874 B (+16), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 23 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 23 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   2x span2 seg->seg2 @+0x0013 +0x0284
; The mnemonic original is archived at asm-mnemonic-20261022/EC1354L.ASM.
;
; EC1354L.ASM - the ord-26 EC1354 reladder cell: MAIN16.DLL seg 26
; (gid 0x10c8) [0x1354,0x16be) = 874 B, authored as period TASM (ticket
; 001-task-ec1354-reladder, org run 20261022-1613, session 17; the CEO's
; disposition (b) on src2/target/ec1354-straddle-2026-10-22.md). Retires
; EC1354.OBJ + SEG26PAD (the app-band pad exception dies with them).
;
; THE TU TRUTH (straddle packet §2, near-call closure): TU-EC1354 =
; {fn@0x1354 = @CastNew, fn@0x1507 = @CastFree, fn@0x15bb = @CastDup}
; - the weld 0x1613 `e8 3e fd` (fn@0x15bb -> fn@0x1354, no relocation
; record) binds fns 1+3 same-TU; fn@0x1507 sits strictly interleaved
; (retf 0x1506 / body [0x1507,0x1597) / block A [0x1597,0x15bb) / body)
; so it rides the same contribution. fn@0x1706 + ED1814 are call-graph
; isolates (packet §2) and live in TU1724.ASM. fn@0x1354's head block
; [0x1338,0x1354) stays in TU11F6's cell per the span law (the cell
; split keeps the uncovered span; the block-weld law packet §3 rows
; fn@0x1354 anchor (26,0x1346) = 0x1338+14).
; ERRATUM (packet §2 restated record-exact here): the two "intra-fn
; near calls" 0x15f5->0x1606 / 0x1622->0x162b in the packet's
; segment-wide scan are PHANTOMS - the e8 bytes sit inside the imm16
; halves of `mov word ptr [bp-18h], 0eh/06h` (0x15f3/0x1620). Capstone
; instruction walk 2026-10-22: the zone's only real near call is the
; 0x1613 weld. The ruling is unaffected (the phantoms are intra-zone).
;
; CONTENT (capstone + record walk 2026-10-22, predictor-gated):
;   [0x1354,0x1507) 435 B  fn@0x1354 @CastNew$qululul (armed trio @
;                          0x1366-0x136c: head-2 sel + anchor (26,0x1346)
;                          + ___InitExceptBlocks; far-calls @CastCount
;                          (26,0x19c1) = CASTTU's public at 0x138e; the
;                          (21,0x1884) @CastInit 10-B-frame site; two
;                          (26,0x1f8b)+ADD vt stamps (the GC0CDAT/CASTTU
;                          literal law); @TextListInit x2, @EntryAdopt x2,
;                          @EntryQuery, @EntryRelease, @DynListPurge
;                          surfaces; the 66 6a dword-ext pushes are DB
;                          runs - TASM renders `push dword ptr` as 66 68
;                          imm32, the TU1724 law)
;   [0x1507,0x1597) 144 B  fn@0x1507 @CastFree$qnvus (UNARMED - no trio;
;                          the tally DEC site; two (26,0x1f8b)+ADD vt
;                          stamps; @EntryRelease x2, @CastDrop, @FarFree)
;   [0x1597,0x15bb)  36 B  block A = fn@0x15bb's 1-cell EH block (TD ->
;                          seg8:0x1b47 DEFER-RAW; tail + chain runout
;                          2-B cut at fn@0x15bb's prologue; the trio
;                          anchor (26,0x15a5) = 0x1597+14, packet §3)
;   [0x15bb,0x16be) 259 B  fn@0x15bb @CastDup$qnvul (armed trio @
;                          0x15cd-0x15d3; THE WELD: push cs / `call
;                          NEAR PTR E1354` @0x1613 - in-module
;                          resolvable, assembler-resolved by TLINK
;                          exactly as the target's record-less e8;
;                          tally -= 0x15; @CastBind, @EntryAdopt x2)
;
; FIXUP AUTHORING (target zone = 37 records, re-derived - the spec
; ticket's "44 per the walk" was high):
;   EMITTED (26):
;     st3 x24 - F_CHKSTK@ (1,0x4106) x3 @0x1362/0x1514/0x15c9,
;       ___InitExceptBlocks (55,0) x2 @0x136d/0x15d4, @FarAlloc$qus
;       (1,0x402a) x2 @0x137b/0x15e2, @CastCount$qv (26,0x19c1) x1
;       @0x138f [CASTTU.OBJ's live public - the EC1354.OBJ EXTDEF
;       consumer law, now in-cell], @CastInit$qnvusul (21,0x1884)
;       @0x13a0 [staged spellings, CASTTU's EXTRN surface],
;       @TextListInit$qnvt1 (34,0xe42) x3 @0x13d2/0x13e7/0x1453,
;       @EntryAdopt$qnvt1 (34,0x10a6) x4 @0x140c/0x149e/0x1676/0x16a2,
;       @EntryQuery$qnvt1t1 (34,0x1486) @0x146a [draft-derived,
;       EC1354.CPP:72 + the b3 mangle calibration 8/8],
;       @EntryRelease$qnvus (34,0xf3c) x3 @0x1479/0x1553/0x1567,
;       @DynListPurge$qnvt1 (34,0x1668) @0x14de [EC1354.CPP:76 - the
;       4-B one-arg lcall, NOT a vcall], @CastDrop$qnvus (21,0x18fa)
;       @0x1577 [EC1354.CPP:85], @CastBind$qnvt1t1 (21,0x1962) @0x164a
;       [EC1354.CPP:87], @FarFree$qnvt1 (1,0x3f8a) @0x158b [staged].
;     st2 SELF x2 - `mov ax, SEG BLKA` @0x1367/0x15ce -> target
;       (26,0x10dc) = H26HEAD's head 2 (the TU1724/CASTTU st2-SELF law:
;       any SEG26C label fixes to the segment base; the datum delta
;       rides the G2 ledger).
;   IMM-LITERAL (3) - the armed-trio DGROUP probes `mov ax, 1E00h`
;       @0x1355/0x1508/0x15bc -> target OFFSET (57,0x1e00): the record
;       parks the DGROUP offset, the imm half rides the G2 ledger (the
;       CASTTU vt-literal law shape; st2-at-imm-site census class).
;   LITERAL-DEBT (4) - the (26,0x1f8b)+ADD vt-stamp selector halves
;       `mov word ptr es:[bx+2], 0` @0x13ae/0x13bc/0x1530/0x153e (the
;       GC0CDAT law verbatim: the bytes render, the record retires at
;       the G2 cutover; the offset halves 0x1F93h/0x1FEFh are REAL
;       literals - no record in the target).
;   ST5 (2) - the trio `mov bx, 0FFFFh` anchors @0x136a -> (26,0x1346)
;       (TU11F6's head block) and @0x15d1 -> (26,0x15a5) (block A tail;
;       the block-weld law anchors; M3 law: no TASM directive emits st5).
;   DEFER-RAW (2) - block A's TD (8,0x1b47) @0x1597 + its chain runout
;       PTR32 (26,0x1597) @0x15b9 (the TDPSTUB parked law; DB runs).
;
; PUBLICS: @CastNew$qululul @0x1354 + @CastFree$qnvus @0x1507 +
; @CastDup$qnvul @0x15bb - the EC1354.OBJ PUBDEF truth re-homed (the
; render's fn2/fn3 prologue offsets 0x201/0x296 were render-local; the
; target publics sit at the REAL prologues 0x1507/0x15bb - the vt-tail
; (26,0x1507)x2/(26,0x15bb) slots + the thunk's jmp-far bind them).
; @CastNew is LOAD-BEARING AT WIRING: T349A64's st3 demand binds it
; in-cell (26,0x1354) - the A-only link-B deviation dies, T349A64 joins
; S27CUT-B.RSP. @CastFieldSet$qnvulul (the render's 4th public) is NOT
; published: fn@0x1706 is TU1724's module now (the ruling's G2
; obligation publishes it there at the far-vtable conversion).
;
; SEGMENT: SEG26C WORD USE16 PUBLIC 'CODE' (merges into the ord-26
; physical). 874 B even -> no parity pad. TASM cell: /ml /t.

        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @FarFree$qnvt1:FAR
        EXTRN   @CastInit$qnvusul:FAR
        EXTRN   @CastDrop$qnvus:FAR
        EXTRN   @CastBind$qnvt1t1:FAR
        EXTRN   @EntryQuery$qnvt1t1:FAR
        EXTRN   @EntryAdopt$qnvt1:FAR
        EXTRN   @EntryRelease$qnvus:FAR
        EXTRN   @TextListInit$qnvt1:FAR
        EXTRN   @DynListPurge$qnvt1:FAR

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG26C  SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @CastNew$qululul
        PUBLIC  @CastFree$qnvus
        PUBLIC  @CastDup$qnvul
        ASSUME  cs:SEG26C

@CastNew$qululul:
E1354:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,036h,000h; 0x1354 |...EU......6.|
        call    FAR PTR F_CHKSTK@                      ; 0x1361 9a +st3 (emitted fixup)
        DB      0B8h,0FFh,0FFh,0BBh,0FFh,0FFh                   ; 0x1366 |......|
        call    FAR PTR ___InitExceptBlocks            ; 0x136c 9a +st3 (emitted fixup)
        DB      066h,083h,07Eh,006h,000h,075h,016h,06Ah,064h    ; 0x1371 |f.~..u.jd|
        call    FAR PTR @FarAlloc$qus                  ; 0x137a 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,00Fh,084h,05Fh,001h; 0x137f |....V..F....._.|
L138E:
        DB      09Ah,0FFh,0FFh,000h,000h                ; 0x138f st3 -> (26,0x19c1) REVERTED 001-r1 (frame-0 negative, law L8; record re-filed to the G2 ledger)
        DB      066h,098h,066h,050h,06Ah,011h,0FFh,076h,008h,0FFh,076h ; 0x1395 |.....f.fPj..v..v|
        DB      006h                                            ; 0x139e |.|
        call    FAR PTR @CastInit$qnvusul              ; 0x139f 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ah,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,093h; 0x13a4 |....^.&.G...&...|
        DB      01Fh,0C4h,05Eh,006h,026h,0C7h,047h,01Ah,000h,000h,026h,0C7h,047h,018h,0EFh,01Fh; 0x13b4 |..^.&.G...&.G...|
        DB      066h,06Ah,000h,08Bh,046h,006h,005h,044h,000h,0FFh,076h,008h,050h; 0x13c4 |fj..F..D..v.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x13d1 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,066h,06Ah,000h,08Bh,046h,006h,005h,054h,000h,0FFh,076h,008h,050h; 0x13d6 |...fj..F..T..v.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x13e6 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,066h,08Bh,046h,00Ah,066h,089h,046h,0CCh,0C4h,05Eh,0CCh,026h,0FFh; 0x13eb |...f.F.f.F..^.&.|
        DB      077h,00Ah,026h,0FFh,077h,008h,08Bh,046h,006h,005h,044h,000h,0FFh,076h,008h,050h; 0x13fb |w.&.w..F..D..v.P|
        call    FAR PTR @EntryAdopt$qnvt1              ; 0x140b 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0C4h,05Eh,006h,066h,026h,08Bh,047h,048h,066h,048h,066h,050h,08Bh; 0x1410 |....^.f&.GHfHfP.|
        DB      046h,006h,005h,044h,000h,0FFh,076h,008h,050h,0C4h,05Eh,006h,026h,0C4h,05Fh,044h; 0x1420 |F..D..v.P.^.&._D|
        DB      026h,0FFh,05Fh,004h,083h,0C4h,008h,08Bh,0D8h,08Eh,0C2h,026h,08Ah,007h,098h,03Dh; 0x1430 |&._........&...=|
        DB      020h,000h,074h,03Ch,0C7h,046h,0DCh,006h,000h,01Eh,068h,040h,01Eh,016h,08Dh,046h; 0x1440 | .t<.F....h@...F|
        DB      0EEh,050h                                       ; 0x1450 |.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x1452 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,016h,08Dh,046h,0EEh,050h,08Bh,046h,006h,005h,044h,000h,0FFh,076h; 0x1457 |.....F.P.F..D..v|
        DB      008h,050h                                       ; 0x1467 |.P|
        call    FAR PTR @EntryQuery$qnvt1t1            ; 0x1469 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,06Ah,002h,016h,08Dh,046h,0EEh,050h; 0x146e |...j...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x1478 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h                                  ; 0x147d |...|
L1480:
        DB      066h,08Bh,046h,00Eh,066h,089h,046h,0C8h,0C4h,05Eh,0C8h,026h,0FFh,077h,00Ah,026h; 0x1480 |f.F.f.F..^.&.w.&|
        DB      0FFh,077h,008h,08Bh,046h,006h,005h,054h,000h,0FFh,076h,008h,050h; 0x1490 |.w..F..T..v.P|
        call    FAR PTR @EntryAdopt$qnvt1              ; 0x149d 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0C4h,05Eh,006h,066h,026h,083h,07Fh,058h,01Eh,076h,035h,066h,06Ah; 0x14a2 |....^.f&..X.v5fj|
        DB      01Eh,08Bh,046h,006h,005h,054h,000h,0FFh,076h,008h,050h,0C4h,05Eh,006h,026h,0C4h; 0x14b2 |..F..T..v.P.^.&.|
        DB      05Fh,054h,026h,0FFh,05Fh,004h,083h,0C4h,008h,08Bh,0D8h,08Eh,0C2h,026h,0C6h,007h; 0x14c2 |_T&._........&..|
        DB      000h,08Bh,046h,006h,005h,054h,000h,0FFh,076h,008h,050h; 0x14d2 |..F..T..v.P|
        call    FAR PTR @DynListPurge$qnvt1            ; 0x14dd 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h                                  ; 0x14e2 |...|
L14E5:
        DB      0C4h,05Eh,006h,026h,0C6h,047h,041h,000h         ; 0x14e5 |.^.&.GA.|
L14ED:
        DB      066h,036h,0FFh,006h,010h,000h,08Bh,046h,0D0h,036h,0A3h,014h,000h,08Bh,056h,008h; 0x14ed |f6.....F.6....V.|
        DB      08Bh,046h,006h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x14fd |.F..f..]M.|
@CastFree$qnvus:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1507 |...EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x1513 9a +st3 (emitted fixup)
        DB      056h,08Bh,076h,00Ah,066h,036h,0FFh,00Eh,010h,000h,066h,083h,07Eh,006h,000h,074h; 0x1518 |V.v.f6....f.~..t|
        DB      069h,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,093h,01Fh,0C4h; 0x1528 |i.^.&.G...&.....|
        DB      05Eh,006h,026h,0C7h,047h,01Ah,000h,000h,026h,0C7h,047h,018h,0EFh,01Fh,06Ah,002h; 0x1538 |^.&.G...&.G...j.|
        DB      08Bh,046h,006h,005h,054h,000h,0FFh,076h,008h,050h; 0x1548 |.F..T..v.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x1552 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,06Ah,002h,08Bh,046h,006h,005h,044h,000h,0FFh,076h,008h,050h; 0x1557 |...j..F..D..v.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x1566 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,06Ah,000h,0FFh,076h,008h,0FFh,076h,006h; 0x156b |...j..v..v.|
        call    FAR PTR @CastDrop$qnvus                ; 0x1576 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,0F7h,0C6h,001h,000h,074h,00Eh,0FFh,076h,008h,0FFh,076h,006h; 0x157b |.......t..v..v.|
        call    FAR PTR @FarFree$qnvt1                 ; 0x158a 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h                                  ; 0x158f |...|
L1592:
        DB      05Eh,01Fh,05Dh,04Dh,0CBh                        ; 0x1592 |^.]M.|
BLKA:
        DB      0FFh,0FFh,000h,000h,087h,020h,0FAh,0FFh,000h,000h,000h,000h,000h,000h,000h,000h; 0x1597 |..... ..........|
        DB      000h,000h,0DCh,0FFh,000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h; 0x15a7 |................|
        DB      000h,000h,0FFh,0FFh                             ; 0x15b7 |....|
@CastDup$qnvul:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,02Eh,000h; 0x15bb |...EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x15c8 9a +st3 (emitted fixup)
        DB      0B8h,0FFh,0FFh,0BBh,0FFh,0FFh                   ; 0x15cd |......|
        call    FAR PTR ___InitExceptBlocks            ; 0x15d3 9a +st3 (emitted fixup)
        DB      066h,083h,07Eh,00Ah,000h,075h,056h,06Ah,064h    ; 0x15d8 |f.~..uVjd|
        call    FAR PTR @FarAlloc$qus                  ; 0x15e1 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,0FCh,089h,046h,0FAh,00Bh,0C2h,074h,034h,0C7h,046h,0E8h; 0x15e6 |....V..F...t4.F.|
        DB      00Eh,000h,08Bh,046h,006h,005h,054h,000h,0FFh,076h,008h,050h,08Bh,046h,006h,005h; 0x15f6 |...F..T..v.P.F..|
        DB      044h,000h,0FFh,076h,008h,050h,0FFh,076h,0FCh,0FFh,076h,0FAh,00Eh,0E8h,03Eh,0FDh; 0x1606 |D..v.P.v..v...>.|
        DB      083h,0C4h,00Ch,066h,036h,083h,02Eh,010h,000h,015h,0C7h,046h,0E8h,006h,000h,0EBh; 0x1616 |...f6......F....|
        DB      000h                                            ; 0x1626 |.|
L1627:
        DB      08Bh,056h,0FCh,08Bh,046h,0FAh,089h,056h,0DAh,089h,046h,0D8h,0EBh,008h; 0x1627 |.V..F..V..F...|
L1635:
        DB      066h,08Bh,046h,00Ah,066h,089h,046h,0D8h         ; 0x1635 |f.F.f.F.|
L163D:
        DB      0FFh,076h,0DAh,0FFh,076h,0D8h,0FFh,076h,008h,0FFh,076h,006h; 0x163d |.v..v..v..v.|
        call    FAR PTR @CastBind$qnvt1t1              ; 0x1649 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,08Bh,046h,008h,08Bh,056h,006h,083h,0C2h,044h,089h,046h,0D6h,089h; 0x164e |....F..V...D.F..|
        DB      056h,0D4h,0C4h,05Eh,0D4h,026h,0FFh,077h,00Ah,026h,0FFh,077h,008h,08Bh,046h,0D8h; 0x165e |V..^.&.w.&.w..F.|
        DB      005h,044h,000h,0FFh,076h,0DAh,050h              ; 0x166e |.D..v.P|
        call    FAR PTR @EntryAdopt$qnvt1              ; 0x1675 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,08Bh,046h,008h,08Bh,056h,006h,083h,0C2h,054h,089h,046h,0D2h,089h; 0x167a |....F..V...T.F..|
        DB      056h,0D0h,0C4h,05Eh,0D0h,026h,0FFh,077h,00Ah,026h,0FFh,077h,008h,08Bh,046h,0D8h; 0x168a |V..^.&.w.&.w..F.|
        DB      005h,054h,000h,0FFh,076h,0DAh,050h              ; 0x169a |.T..v.P|
        call    FAR PTR @EntryAdopt$qnvt1              ; 0x16a1 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,08Bh,056h,0DAh,08Bh,046h,0D8h,08Bh,05Eh,0DCh,036h,089h,01Eh,014h; 0x16a6 |....V..F..^.6...|
        DB      000h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh         ; 0x16b6 |..f..]M.|

        SEG26C  ENDS
        END
