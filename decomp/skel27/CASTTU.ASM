; CASTTU.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 1482 B vs the authored
; span 1482 B (+0), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 32 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 32 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   none (cell emitted only its far-call records)
; The mnemonic original is archived at asm-mnemonic-20261022/CASTTU.ASM.
;
; CASTTU.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 1482 B vs the authored
; span 1482 B (+0), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 32 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 32 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   none (cell emitted only its far-call records)
; The mnemonic original is archived at asm-mnemonic-20261022/CASTTU.ASM.
;
; CASTTU.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 1515 B vs the authored
; span 1482 B (+33), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 32 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 32 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   8x span2 grp->grp1 @+0x0001 +0x0019 +0x002e +0x004e +0x00fa +0x0151 +2 more | 2x span2 seg->seg2 @+0x010c +0x030d
; The mnemonic original is archived at asm-mnemonic-20261022/CASTTU.ASM.
;
; CASTTU.ASM - the ord-26 TU-EG ladder cell: [0x19c1,0x1f8b) = 1482 B of
; MAIN16.DLL seg 26 (gid 0x10c8), authored as period TASM (ticket
; 003-task-ord26-ladder, org run 20261022-1030, session 12). G2-side:
; ord-26 has no positional correctness yet; this cell stages for the
; post-G1 window. TU-EG = {fn18, fn25} by the near-call closure
; (ladder-batch2 §6 errata): 0x1cdf `push cs; call 0x19c1` (CastCount)
; + 0x1ba7/0x1bf3 `push cs; call 0x1b0e` (KeyClass) are the same-TU
; near-call edges; EC1354 [0x1354,0x1724) calls fn18 FAR (extern form)
; and stays BCC.
;
; STRUCTURE (bytes = the zone hex, capstone + record walk 2026-10-22;
; drafts = the derivation records):
;   [0x19c1,0x19d9)  24 B  @CastCount$qv        (returns 1; EC1354.OBJ +
;                          EG1CA2.OBJ EXTDEF `@CastCount$qv` = the
;                          consumer law; near target of 0x1cdf)
;   [0x19d9,0x19ee)  21 B  L19D9 stub   (xor ax,ax; frame 0)
;   [0x19ee,0x1a0e)  32 B  L19EE stub   (reads [bx+0x5a]/[bx+0x58])
;   [0x1a0e,0x1a9b) 141 B  L1A0E        (the vtable-slot-caller loop,
;                          frame 4; `call dword ptr es:[bx+4]` x2)
;   [0x1a9b,0x1ab7)  28 B  block 1      (fnE's 2-cell head: cell 1 TD ->
;                          seg4:0x294a, cell 2 inert; tail e0ff form +
;                          one 2-B chain runout)
;   [0x1ab7,0x1b0e)  87 B  @FieldCopy$qnvul    (fn22; armed trio: head
;                          (26,0x10dc) = H26HEAD's head 2, anchor
;                          (26,0x1aa9) = block 1 cell 2, seg55:0 =
;                          ___InitExceptBlocks; the draft EF1AB7.CPP)
;   [0x1b0e,0x1b66)  88 B  L1B0E KeyClass (fn23; @IsAlpha/@IsDigit)
;   [0x1b66,0x1c34) 206 B  L1B66 KeyScan  (fn24 incl. its 0x1bd8 jne
;                          continuation - the draft's "DATA [0x1bd8,
;                          0x1ca2)" row was a walk artifact: 0x1bd8 is
;                          fn24's bad-path jne target, retf 0x1c33)
;   [0x1c34,0x1ca2) 110 B  block 2      (fn25's FOUR-cell head: TDs ->
;                          seg4 0x2908/0x294a/0x2908/0x294a, anchor
;                          0x1c6c, tail b8ff form, 4 armed chains +
;                          2 inert slots + 2-B runout; the draft's
;                          "EH ladders 6/0xe/0x16/0x1e/0x26/0x2e")
;   [0x1ca2,0x1f8b) 745 B  @CastImport$qnvul   (fn25; the priced render
;                          EG1CA2.OBJ PUBDEF spelling verbatim; draft
;                          EG1CA2.CPP)
;
; FIXUP AUTHORING (target zone = 59 records: 37 span4 + 22 span2):
;   EMITTED (42): st2 DGROUP x8 (`mov ax, DGROUP`: 0x19c2/0x19da/0x19ef/
;     0x1a0f/0x1ab8/0x1b0f/0x1b67/0x1ca3 - the 8-cell loader-residual
;     class, GA48T law); st2 SELF x2 (`mov ax, SEG CASTBLK`: 0x1aca/
;     0x1cb7 -> the (26,0x10dc) head-2 selector; any SEG26C label fixes
;     to the segment base - the record's t2 parks our label offset, not
;     the target's 0x10dc: same loader write, G2 record-debt line); st3
;     x32: F_CHKSTK@ x8 (1,0x4106), ___InitExceptBlocks x2 (55,0 - the
;     EXT27A inert scaffold, T3 law), @EntryInit10$qnvt1 (34,0xfa8),
;     @FarAlloc$qus (1,0x402a), @CastInit$qnvusul (21,0x1884),
;     @TextListInit$qnvt1 x4 (34,0xe42), @ScanFields$qulnvt2t2t2
;     (1,0x2c65), @errFmt1$qnv (54,0xeeb), @RecFail10$qnvususulusususus
;     usul (55,0x18c9), @EntryAdopt$qnvt1 x4 (34,0x10a6),
;     @EntryRelease$qnvus x2 (34,0xf3c), @DynListFetch$qnv x2
;     (34,0x1c0f), @ObjDrop$qnvus x2 (55,0x30b), @IsAlpha$quc
;     (10,0x11a9) + @IsDigit$quc (10,0x11e8) - the draft-derived
;     spellings (EF1AB7.CPP externs; no prior render exists, G2
;     binding names).
;   DEFER-RAW (5 records, verbatim FF FF 00 00): the 5 TD-pool cells
;     (block 1 cell 1 @0x1a9b + block 2 cells 0x1c34/0x1c42/0x1c50/
;     0x1c5e) -> seg4:0x2908/0x294a; TDPSTUB parked - the GA48T DEFER
;     law, `DD FAR PTR @$xt$...` at full-link cutover.
;   ST5/LITERAL-DEBT (12 records, raw placeholders = target image):
;     chains 0x1ab5/0x1c78/0x1c88/0x1c90/0x1ca0 + the trio `mov bx`
;     anchors 0x1acd/0x1cba (M3 law: no TASM directive emits st5);
;     the vt-literal selector halves 0x1cfd/0x1d0b ((26,0x1f8b) - the
;     GC0CDAT literal law: `mov word ptr es:[bx+2], 0` renders the
;     bytes, the record retires at the G2 cutover) + the seg-8 imm16
;     push forms 0x1d9f/0x1da2 (8,0x1a05) / 0x1dba (8,0x19d1) as DB
;     runs (TASM would shorten 68-Forms to 6a - the GC0CDAT law).
;
; ENCODING LAWS (the .386 module-first, GC0CDAT class): USE16 explicit;
; the 66-prefix forms (dword [bp+d8] mov/cmp/inc, movzx, push dword
; ptr 0, ss:[0010h] tallies) + the 0f-84 long je render exactly under
; .386+USE16; cbw (98) vs cwde (66 98) spelled per byte; `push 1E52h`/
; `push 19D1h` real (68 iw), the seg-8 68-Forms DB runs.
;
; PUBLICS: @CastCount$qv (the EC1354.OBJ/EG1CA2.OBJ EXTDEF spelling -
; the band build's live consumer), @CastImport$qnvul (the priced
; EG1CA2.OBJ PUBDEF spelling verbatim), @FieldCopy$qnvul (draft
; EF1AB7.CPP; ord 44's far consumer binds it at G2). WIRING STEP 0b
; (ladder-ord26-session13): fnC/fnD = L19EE/L1A0E go PUBLIC under the
; TUEB26 binding spellings @ThingRefAdd$qnvt1 / @ThingStrCopy$qnvt1t1ul
; (TUEB26's st3 demands bind them in-seg; PUBLIC adds symbols only -
; bytes unaffected, predictor stays 0-diff). fnB (0x19d9) still waits
; on its draft (G2 note).
;
; SEGMENT: SEG26C WORD USE16 PUBLIC 'CODE' (merges with EC1354's -zCSEG26C
; physical). 1482 B even -> no parity pad. TASM cell: /ml /t.

        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @EntryInit10$qnvt1:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @CastInit$qnvusul:FAR
        EXTRN   @TextListInit$qnvt1:FAR
        EXTRN   @ScanFields$qulnvt2t2t2:FAR
        EXTRN   @errFmt1$qnv:FAR
        EXTRN   @RecFail10$qnvususulusususususul:FAR
        EXTRN   @EntryAdopt$qnvt1:FAR
        EXTRN   @EntryRelease$qnvus:FAR
        EXTRN   @DynListFetch$qnv:FAR
        EXTRN   @ObjDrop$qnvus:FAR
        EXTRN   @IsAlpha$quc:FAR
        EXTRN   @IsDigit$quc:FAR

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG26C  SEGMENT BYTE USE16 PUBLIC 'CODE'
        PUBLIC  @CastCount$qv
        PUBLIC  @CastImport$qnvul
        PUBLIC  @FieldCopy$qnvul
        PUBLIC  @ThingRefAdd$qnvt1
        PUBLIC  @ThingStrCopy$qnvt1t1ul
        PUBLIC  L19D9   ; fixpar2 provider pin (26,0x19d9)
        ASSUME  cs:SEG26C

CASTBLK:
@CastCount$qv:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x19c1 |...EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x19cd 9a +st3 (emitted fixup)
        DB      0B8h,001h,000h,01Fh,05Dh,04Dh,0CBh              ; 0x19d2 |....]M.|
L19D9:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x19d9 |...EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x19e5 9a +st3 (emitted fixup)
        DB      01Fh,05Dh,04Dh,0CBh                             ; 0x19ea |.]M.|
L19EE:
@ThingRefAdd$qnvt1:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x19ee |...EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x19fa 9a +st3 (emitted fixup)
        DB      0C4h,05Eh,006h,026h,08Bh,057h,05Ah,026h,08Bh,047h,058h,01Fh,05Dh,04Dh,0CBh; 0x19ff |.^.&.WZ&.GX.]M.|
L1A0E:
@ThingStrCopy$qnvt1t1ul:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h; 0x1a0e |...EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x1a1b 9a +st3 (emitted fixup)
        DB      066h,0C7h,046h,0FAh,000h,000h,000h,000h,0EBh,030h; 0x1a20 |f.F......0|
L1A2A:
        DB      066h,0FFh,076h,0FAh,08Bh,046h,006h,005h,054h,000h,0FFh,076h,008h,050h,0C4h,05Eh; 0x1a2a |f.v..F..T..v.P.^|
        DB      006h,026h,0C4h,05Fh,054h,026h,0FFh,05Fh,004h,083h,0C4h,008h,08Bh,0D8h,08Eh,0C2h; 0x1a3a |.&._T&._........|
        DB      026h,08Ah,007h,0C4h,05Eh,00Ah,003h,05Eh,0FAh,026h,088h,007h,066h,0FFh,046h,0FAh; 0x1a4a |&...^..^.&..f.F.|
L1A5A:
        DB      066h,08Bh,046h,0FAh,066h,03Bh,046h,00Eh,07Dh,026h,066h,0FFh,076h,0FAh,08Bh,046h; 0x1a5a |f.F.f;F.}&f.v..F|
        DB      006h,005h,054h,000h,0FFh,076h,008h,050h,0C4h,05Eh,006h,026h,0C4h,05Fh,054h,026h; 0x1a6a |..T..v.P.^.&._T&|
        DB      0FFh,05Fh,004h,083h,0C4h,008h,08Bh,0D8h,08Eh,0C2h,026h,080h,03Fh,000h,075h,0A0h; 0x1a7a |._........&.?.u.|
L1A8A:
        DB      0C4h,05Eh,00Ah,003h,05Eh,0FAh,026h,0C6h,007h,000h,08Dh,066h,0FEh,01Fh,05Dh,04Dh; 0x1a8a |.^..^.&....f..]M|
        DB      0CBh,0FFh,0FFh,000h,000h,094h,000h,006h,000h,000h,000h,000h,000h,000h,000h,000h; 0x1a9a |................|
        DB      000h,000h,000h,0E0h,0FFh,000h,000h,005h,000h,000h,000h,0FFh,0FFh; 0x1aaa |.............|
@FieldCopy$qnvul:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,01Eh,000h; 0x1ab7 |...EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x1ac4 9a +st3 (emitted fixup)
        DB      0B8h,0FFh,0FFh,0BBh,0FFh,0FFh                   ; 0x1ac9 |......|
        call    FAR PTR ___InitExceptBlocks            ; 0x1acf 9a +st3 (emitted fixup)
        DB      0C7h,046h,0ECh,006h,000h,08Bh,046h,00Ah,005h,054h,000h,0FFh,076h,00Ch,050h,0FFh; 0x1ad4 |.F....F..T..v.P.|
        DB      076h,008h,0FFh,076h,006h                        ; 0x1ae4 |v..v.|
        call    FAR PTR @EntryInit10$qnvt1             ; 0x1ae9 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,08Bh,056h,008h,08Bh,046h,006h,083h,046h,0FAh,004h,083h,056h,0FCh; 0x1aee |....V..F..F...V.|
        DB      000h,08Bh,05Eh,0E0h,036h,089h,01Eh,014h,000h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x1afe |..^.6.....f..]M.|
L1B0E:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,002h,000h; 0x1b0e |...EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x1b1b 9a +st3 (emitted fixup)
        DB      0C6h,046h,0FDh,001h,08Ah,046h,006h,050h         ; 0x1b20 |.F...F.P|
        call    FAR PTR @IsAlpha$quc                   ; 0x1b28 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,00Ah,0C0h,075h,022h,08Ah,046h,006h,050h; 0x1b2d |.....u".F.P|
        call    FAR PTR @IsDigit$quc                   ; 0x1b38 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,00Ah,0C0h,075h,012h,08Ah,046h,006h,098h,03Dh,02Eh,000h,074h,009h; 0x1b3d |.....u..F..=..t.|
        DB      08Ah,046h,006h,098h,03Dh,02Dh,000h,075h,004h    ; 0x1b4d |.F..=-.u.|
L1B56:
        DB      0C6h,046h,0FDh,000h                             ; 0x1b56 |.F..|
L1B5A:
        DB      08Ah,046h,0FDh,0B4h,000h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x1b5a |.F....f..]M.|
L1B66:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,00Ah,000h; 0x1b66 |...EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x1b73 9a +st3 (emitted fixup)
        DB      0C4h,05Eh,006h,066h,026h,0C7h,007h,0FFh,0FFh,0FFh,0FFh,0C4h,05Eh,00Ah,066h,026h; 0x1b78 |.^.f&.......^.f&|
        DB      0C7h,007h,0FFh,0FFh,0FFh,0FFh,066h,0C7h,046h,0FAh,000h,000h,000h,000h,0C6h,046h; 0x1b88 |......f.F......F|
        DB      0F5h,000h,0EBh,01Dh                             ; 0x1b98 |....|
L1B9C:
        DB      0C4h,05Eh,00Eh,003h,05Eh,0FAh,026h,08Ah,007h,050h,00Eh,0E8h,064h,0FFh,083h,0C4h; 0x1b9c |.^..^.&..P..d...|
        DB      002h,00Bh,0C0h,075h,004h,0C6h,046h,0F5h,001h    ; 0x1bac |...u..F..|
L1BB5:
        DB      066h,0FFh,046h,0FAh                             ; 0x1bb5 |f.F.|
L1BB9:
        DB      0C4h,05Eh,00Eh,003h,05Eh,0FAh,026h,080h,03Fh,000h,074h,006h,080h,07Eh,0F5h,000h; 0x1bb9 |.^..^.&.?.t..~..|
        DB      074h,0D1h                                       ; 0x1bc9 |t.|
L1BCB:
        DB      080h,07Eh,0F5h,000h,075h,007h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x1bcb |.~..u..f..]M.|
L1BD8:
        DB      066h,08Bh,046h,0FAh,066h,040h,066h,089h,046h,0F6h,0C6h,046h,0F5h,000h,0EBh,01Dh; 0x1bd8 |f.F.f@f.F..F....|
L1BE8:
        DB      0C4h,05Eh,00Eh,003h,05Eh,0F6h,026h,08Ah,007h,050h,00Eh,0E8h,018h,0FFh,083h,0C4h; 0x1be8 |.^..^.&..P......|
        DB      002h,00Bh,0C0h,074h,004h,0C6h,046h,0F5h,001h    ; 0x1bf8 |...t..F..|
L1C01:
        DB      066h,0FFh,046h,0F6h                             ; 0x1c01 |f.F.|
L1C05:
        DB      0C4h,05Eh,00Eh,003h,05Eh,0F6h,026h,080h,03Fh,000h,074h,006h,080h,07Eh,0F5h,000h; 0x1c05 |.^..^.&.?.t..~..|
        DB      074h,0D1h                                       ; 0x1c15 |t.|
L1C17:
        DB      0C4h,05Eh,006h,066h,08Bh,046h,0FAh,066h,026h,089h,007h,0C4h,05Eh,00Ah,066h,08Bh; 0x1c17 |.^.f.F.f&...^.f.|
        DB      046h,0F6h,066h,026h,089h,007h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh,0FFh,0FFh,000h; 0x1c27 |F.f&...f..]M....|
        DB      000h,004h,000h,0EEh,0FFh,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h,08Fh; 0x1c37 |................|
        DB      040h,0EAh,0FFh,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h,004h,000h,0DAh; 0x1c47 |@...............|
        DB      0FFh,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h,08Fh,040h,0D6h,0FFh,000h; 0x1c57 |............@...|
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,0B8h,0FFh,000h,000h,005h,000h,014h; 0x1c67 |................|
        DB      000h,0FFh,0FFh,000h,000h,005h,000h,000h,000h,0FFh,0FFh,00Eh,000h,005h,000h,014h; 0x1c77 |................|
        DB      000h,0FFh,0FFh,000h,000h,005h,000h,014h,000h,0FFh,0FFh,000h,000h,005h,000h,000h; 0x1c87 |................|
        DB      000h,0FFh,0FFh,026h,000h,005h,000h,014h,000h,0FFh,0FFh; 0x1c97 |...&.......|
@CastImport$qnvul:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,0A4h,000h; 0x1ca2 |...EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x1caf 9a +st3 (emitted fixup)
        DB      056h,057h,0B8h,0FFh,0FFh,0BBh,0FFh,0FFh         ; 0x1cb4 |VW......|
        call    FAR PTR ___InitExceptBlocks            ; 0x1cbc 9a +st3 (emitted fixup)
        DB      066h,083h,07Eh,006h,000h,075h,016h,06Ah,064h    ; 0x1cc1 |f.~..u.jd|
        call    FAR PTR @FarAlloc$qus                  ; 0x1cca 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,00Fh,084h,091h,002h; 0x1ccf |....V..F.......|
CINULL:
        DB      00Eh,0E8h,0DFh,0FCh,066h,098h,066h,050h,06Ah,011h,0FFh,076h,008h,0FFh,076h,006h; 0x1cde |....f.fPj..v..v.|
        call    FAR PTR @CastInit$qnvusul              ; 0x1cee 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ah,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,093h; 0x1cf3 |....^.&.G...&...|
        DB      01Fh,0C4h,05Eh,006h,026h,0C7h,047h,01Ah,000h,000h,026h,0C7h,047h,018h,0EFh,01Fh; 0x1d03 |..^.&.G...&.G...|
        DB      066h,06Ah,000h,08Bh,046h,006h,005h,044h,000h,0FFh,076h,008h,050h; 0x1d13 |fj..F..D..v.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x1d20 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,066h,06Ah,000h,08Bh,046h,006h,005h,054h,000h,0FFh,076h,008h,050h; 0x1d25 |...fj..F..T..v.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x1d35 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0BEh,000h,01Eh,08Dh,0BEh,07Ah,0FFh,016h,007h,0FCh,0B9h,00Fh,000h; 0x1d3a |........z.......|
        DB      0F3h,0A5h,0A4h,0BEh,020h,01Eh,08Dh,0BEh,05Ah,0FFh,016h,007h,0FCh,0B9h,00Fh,000h; 0x1d4a |.... ...Z.......|
        DB      0F3h,0A5h,0A4h,0C4h,05Eh,00Ah,066h,026h,08Bh,047h,008h,066h,089h,046h,0ACh,016h; 0x1d5a |....^.f&.G.f.F..|
        DB      08Dh,086h,05Ah,0FFh,050h,016h,08Dh,086h,07Ah,0FFh,050h,016h,08Dh,046h,0B4h,050h; 0x1d6a |..Z.P...z.P..F.P|
        DB      01Eh,068h,052h,01Eh,0FFh,076h,0AEh,0FFh,076h,0ACh; 0x1d7a |.hR..v..v.|
        call    FAR PTR @ScanFields$qulnvt2t2t2        ; 0x1d84 9a +st3 (emitted fixup)
        DB      083h,0C4h,014h,089h,046h,0B6h,083h,07Eh,0B6h,003h,074h,032h,066h,06Ah,000h,06Ah; 0x1d89 |....F..~..t2fj.j|
        DB      000h,06Ah,000h,06Ah,005h,068h,000h,000h,068h,0FFh,0FFh,066h,06Ah,000h,016h,08Dh; 0x1d99 |.j.j.h..h..fj...|
        DB      046h,0AAh,050h                                  ; 0x1da9 |F.P|
        call    FAR PTR @errFmt1$qnv                   ; 0x1dac 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,08Dh,046h,0AAh,016h,050h,068h,000h,000h,068h,0D1h,019h; 0x1db1 |....F..Ph..h..|
        call    FAR PTR @RecFail10$qnvususulusususususul ; 0x1dbf 9a +st3 (emitted fixup)
        DB      083h,0C4h,01Ah                                  ; 0x1dc4 |...|
CIOK:
        DB      0C7h,046h,0C4h,006h,000h,016h,08Dh,086h,07Ah,0FFh,050h,016h,08Dh,046h,0EEh,050h; 0x1dc7 |.F......z.P..F.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x1dd7 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,089h,056h,0A8h,089h,046h,0A6h,0C4h,05Eh,0A6h,026h,0FFh,077h,00Ah; 0x1ddc |....V..F..^.&.w.|
        DB      026h,0FFh,077h,008h,08Bh,046h,006h,005h,044h,000h,0FFh,076h,008h,050h; 0x1dec |&.w..F..D..v.P|
        call    FAR PTR @EntryAdopt$qnvt1              ; 0x1dfa 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,06Ah,002h,016h,08Dh,046h,0EEh,050h; 0x1dff |...j...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x1e09 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,08Bh,046h,006h,005h,044h,000h,0FFh,076h,008h,050h; 0x1e0e |....F..D..v.P|
        call    FAR PTR @DynListFetch$qnv              ; 0x1e1b 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,089h,056h,0B2h,089h,046h,0B0h,066h,08Bh,046h,0B0h,066h,089h,046h; 0x1e20 |....V..F.f.F.f.F|
        DB      0A2h,0C4h,05Eh,0A2h,026h,0FFh,077h,00Ah,026h,0FFh,077h,008h,08Bh,046h,006h,005h; 0x1e30 |..^.&.w.&.w..F..|
        DB      044h,000h,0FFh,076h,008h,050h                   ; 0x1e40 |D..v.P|
        call    FAR PTR @EntryAdopt$qnvt1              ; 0x1e46 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,066h,08Bh,046h,0B0h,066h,089h,046h,0EAh,066h,083h,07Eh,0EAh,000h; 0x1e4b |...f.F.f.F.f.~..|
        DB      074h,03Ah,06Ah,000h,0FFh,076h,0ECh,0FFh,076h,0EAh; 0x1e5b |t:j..v..v.|
        call    FAR PTR @ObjDrop$qnvus                 ; 0x1e65 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,066h,00Fh,0B7h,0C0h,066h,036h,001h,006h,010h,000h,0C7h,046h,0C4h; 0x1e6a |...f...f6.....F.|
        DB      016h,000h,06Ah,003h,0FFh,076h,0ECh,0FFh,076h,0EAh,0C4h,05Eh,0EAh,026h,0C4h,01Fh; 0x1e7a |..j..v..v..^.&..|
        DB      026h,0FFh,01Fh,083h,0C4h,006h,0C7h,046h,0C4h,00Eh,000h,0EBh,000h; 0x1e8a |&......F.....|
CID1:
        DB      0C7h,046h,0C4h,01Eh,000h,016h,08Dh,086h,05Ah,0FFh,050h,016h,08Dh,046h,0DAh,050h; 0x1e97 |.F......Z.P..F.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x1ea7 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,089h,056h,0A0h,089h,046h,09Eh,0C4h,05Eh,09Eh,026h,0FFh,077h,00Ah; 0x1eac |....V..F..^.&.w.|
        DB      026h,0FFh,077h,008h,08Bh,046h,006h,005h,054h,000h,0FFh,076h,008h,050h; 0x1ebc |&.w..F..T..v.P|
        call    FAR PTR @EntryAdopt$qnvt1              ; 0x1eca 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,06Ah,002h,016h,08Dh,046h,0DAh,050h; 0x1ecf |...j...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x1ed9 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,08Bh,046h,006h,005h,054h,000h,0FFh,076h,008h,050h; 0x1ede |....F..T..v.P|
        call    FAR PTR @DynListFetch$qnv              ; 0x1eeb 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,089h,056h,0B2h,089h,046h,0B0h,066h,08Bh,046h,0B0h,066h,089h,046h; 0x1ef0 |....V..F.f.F.f.F|
        DB      09Ah,0C4h,05Eh,09Ah,026h,0FFh,077h,00Ah,026h,0FFh,077h,008h,08Bh,046h,006h,005h; 0x1f00 |..^.&.w.&.w..F..|
        DB      054h,000h,0FFh,076h,008h,050h                   ; 0x1f10 |T..v.P|
        call    FAR PTR @EntryAdopt$qnvt1              ; 0x1f16 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,066h,08Bh,046h,0B0h,066h,089h,046h,0D6h,066h,083h,07Eh,0D6h,000h; 0x1f1b |...f.F.f.F.f.~..|
        DB      074h,03Ah,06Ah,000h,0FFh,076h,0D8h,0FFh,076h,0D6h; 0x1f2b |t:j..v..v.|
        call    FAR PTR @ObjDrop$qnvus                 ; 0x1f35 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,066h,00Fh,0B7h,0C0h,066h,036h,001h,006h,010h,000h,0C7h,046h,0C4h; 0x1f3a |...f...f6.....F.|
        DB      02Eh,000h,06Ah,003h,0FFh,076h,0D8h,0FFh,076h,0D6h,0C4h,05Eh,0D6h,026h,0C4h,01Fh; 0x1f4a |..j..v..v..^.&..|
        DB      026h,0FFh,01Fh,083h,0C4h,006h,0C7h,046h,0C4h,026h,000h,0EBh,000h; 0x1f5a |&......F.&...|
CIRET:
        DB      0C4h,05Eh,006h,026h,0C6h,047h,041h,000h         ; 0x1f67 |.^.&.GA.|
CITAL:
        DB      066h,036h,0FFh,006h,010h,000h,08Bh,046h,0B8h,036h,0A3h,014h,000h,08Bh,056h,008h; 0x1f6f |f6.....F.6....V.|
        DB      08Bh,046h,006h,05Fh,05Eh,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x1f7f |.F._^.f..]M.|

        SEG26C  ENDS
        END
