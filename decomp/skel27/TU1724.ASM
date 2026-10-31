; TU1724.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 771 B vs the authored
; span 771 B (+0), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 17 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 17 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   none (cell emitted only its far-call records)
; The mnemonic original is archived at asm-mnemonic-20261022/TU1724.ASM.
;
; TU1724.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 771 B vs the authored
; span 771 B (+0), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 17 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 17 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   none (cell emitted only its far-call records)
; The mnemonic original is archived at asm-mnemonic-20261022/TU1724.ASM.
;
; TU1724.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 779 B vs the authored
; span 771 B (+8), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 17 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 17 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   2x span2 seg->seg2 @+0x005b +0x0169 | 1x span2 grp->grp1 @+0x0157
; The mnemonic original is archived at asm-mnemonic-20261022/TU1724.ASM.
;
; TU1724.ASM - the ord-26 TU1724 ladder cell: MAIN16.DLL seg 26
; (gid 0x10c8) [0x16be,0x19c1) = 771 B, authored as period TASM (ticket
; 002-slow-ec1354-straddle, org run 20261022-1540, session 16; RE-SLICED
; to the TU-true span by ticket 001-task-ec1354-reladder, org run
; 20261022-1613, session 17 - the CEO's disposition (b) re-slice rider).
; Wired beside T349A64/TU11F6/TU1137/TUEB26/TRIO26/H26HEAD/CASTTU/
; EC1354L in the ord-26 band kit.
;
; THE STRADDLE RULING INPUT (the packet = src2/target/
; ec1354-straddle-2026-10-22.md): fn@0x1706 = [0x1706,0x1790) 138 B
; STRADDLED the 0x1724 slice cut of EC1354's parked 976-B footprint.
; The near-call closure (packet §2) proves TU-EC1354 = {fn@0x1354,
; fn@0x1507, fn@0x15bb} ONLY (weld: 0x1613 `e8 3e fd` -> 0x1354, no
; record); fn@0x1706 and ED have ZERO call-graph edges to anything
; (no near calls in/out, no (26,x) far refs in/out) - unbound =>
; separate modules per the batch2-§6 precedent. The block-weld law
; (packet §3): each armed fn's EH block zone immediately precedes its
; prologue (anchor = block_start + 14*n_cells, 7-for-7 in this zone)
; => block B [0x16be,0x1706) is fn@0x1706's furniture. THIS CELL's
; TU-true span is [0x16be,0x19c1) 771 B and, since the ruling moved
; EC1354's parked footprint (EC1354L now holds [0x1354,0x16be)), the
; cell opens at 0x16be: the old 0x1724 seam DB and the [0x1706,0x1724)
; parking gap are GONE - fn@0x1706's prologue + armed trio + the full
; `mov word ptr [bp-24h], 6` are in-cell.
;
; CONTENT (capstone + record walk 2026-10-22):
;   [0x16be,0x1706)  72 B  block B = fn@0x1706's 3-cell per-fn block
;                          (cells 0x16be/0x16cc/0x16da at 14-B pitch;
;                          TDs -> seg4:0x2908 + 0x294a x2; tail 0x16e8 =
;                          the trio anchor (0x16be+42); chains 0x16f4/
;                          0x16fc/0x1704 -> 0x16be/0x16cc/0x16da, the
;                          last a 2-B runout cut at the prologue)
;   [0x1706,0x1790) 138 B  fn@0x1706: armed trio (head-2 sel + anchor
;                          (26,0x16e8) + ___InitExceptBlocks) + F_CHKSTK
;                          frame 0x2e, then the TU1137-shape EH ladder -
;                          states 6/0e/16/0e, @EntryInit10 x2 (first
;                          with the +0x44 field pushes), @EntryRelease,
;                          tally += 4, park [0x14], retf
;   [0x1790,0x1814) 132 B  cluster C = ED's 5-cell per-fn block (cells
;                          0x1790/0x179e/0x17ac/0x17ba/0x17c8 at 14-B
;                          pitch; TDs -> seg4:0x2908 + 0x294a x4; tail;
;                          chains 0x17ea/0x17fa/0x1802/0x180a/0x1812 ->
;                          0x179e/0x17ac/0x1790/0x17ba/0x17c8)
;   [0x1814,0x19c1) 429 B  ED1814's fn (batch2 §2's fn17 CastTextLoad):
;                          armed trio (head-2 sel + anchor 0x17d6 +
;                          InitExceptBlocks), two (34,0x1a28) field probes
;                          (+0x44/+0x54), the 4-word field interleave +
;                          RecFmt varargs frame, the two ObjDrop/virtual-
;                          dtor legs (les-method `call es:[bx]` pairs,
;                          ss:[0x10] refcount adds), the errFmt interleave
;                          (0xf2e 4-B frame + RecFail10), TextListInit,
;                          EntryInit10, EntryRelease, tally += 4, park,
;                          retf
;
; FIXUP AUTHORING (target zone = 42 records; re-derived for the new
; span = the old [0x1724,0x19c1) 31 + the 11 the re-slice gains):
;   EMITTED (20):
;     st3 x17 - @EntryInit10$qnvt1 x3 (34,0xfa8)@0x1738/0x1750/0x1981,
;       @EntryRelease$qnvus x2 (34,0xf3c)@0x176c/0x199d, F_CHKSTK@
;       (1,0x4106) x2 @0x1714/0x1822, ___InitExceptBlocks (55,0) x2
;       @0x171f/0x182d,
;       @Op34_1a28$qnvt1 x2 (34,0x1a28)@0x183c/0x1854 [NEW name, no
;       draft: far-ptr in / far-ptr out, per-site pushes cited],
;       @RecFmt$qnvt1usus (1,0x2bdf)@0x1884 [staged: EXT27.OBJ public],
;       @ObjDrop$qnvus x2 (55,0x30b)@0x18a6/0x18ef [staged: CASTTU's],
;       @Op54_0f2e$qnv (54,0x0f2e)@0x193e [NEW name: the errFmt1 4-B-
;       frame twin, CASTTU's (54,0xeeb) family; GA04C4T left its site
;       DB-debt - spelling adopted here], @RecFail10$qnvususulususus
;       usul (55,0x18c9)@0x1951 [staged: CASTTU's], @TextListInit$qnvt1
;       (34,0xe42)@0x1969.
;     st2 DGROUP x1 - `mov ax, DGROUP`@0x1815.
;     st2 SELF x2 - `mov ax, SEG BLKB`@0x1719 + `mov ax, SEG C1790`@
;       0x1827 -> target (26,0x10dc) = H26HEAD's head 2 (the TU11F6/
;       CASTTU st2-SELF law: the record parks the cell label's offset;
;       the datum delta rides the G2 ledger).
;   DEBT (22):
;     IMM-LITERAL x1 - the trio DGROUP probe `mov ax, 1E00h`@0x1707 ->
;       target OFFSET (57,0x1e00) (the EC1354L trio law: the record
;       parks the DGROUP offset, the imm half rides the G2 ledger).
;     ST5-IMM x2 - the trio `mov bx, 0FFFFh`@0x171b -> (26,0x16e8)
;       (block B tail) and @0x182a -> (26,0x17d6) (cluster C tail)
;       (M3 law: no TASM directive emits st5).
;     DEFER-RAW x8 - block B's TD cells (4,0x2908)@0x16be +
;       (4,0x294a)@0x16cc/0x16da + cluster C's TD cells (4,0x2908)@
;       0x1790 + (4,0x294a)@0x179e/0x17ac/0x17ba/0x17c8 (TDPSTUB
;       parked, the GA48T DEFER law).
;     ST5-RAW x8 - block B's chains @0x16f4/0x16fc/0x1704 + cluster C's
;       chains @0x17ea/0x17fa/0x1802/0x180a/0x1812 (M3 law, DB).
;     RAW x3 - the BCC imm16 push forms @0x192f/0x1932/0x194a: TASM
;       shortens `push 0`/`push 0FFFFh` to the 6a imm8 form; the target
;       carries the 68 imm16 forms (the CASTTU seg-8 law) -> DB
;       068h,xxx,xxx; the OFFSET+ADD records (8,0x1bf3)@0x1930/0x194b +
;       PTR32 (8,0x1bf3)@0x1933 ride the debt ledger (vt literals).
;   (the `push dword ptr 0` 66 6a 00 pairs @0x1926/0x1935 are DB runs:
;   TASM's .386 `push dword ptr <imm>` renders the imm32 form 66 68 -
;   the target is the imm8-ext form; no records at those sites.)
;
; PUBLICS: none at wiring - the ONLY far consumers of (26,0x1706)/
; (26,0x1814) in all three binaries are the parked vt-tail DATA slots
; 0x1fe7/0x1fe3 (full-binary record scan 2026-10-22; HH16/UNLOCK carry
; zero). G2 obligation: the far-vtable conversion publishes BOTH fns
; (draft-derived spellings then; the CASTTU fnB/fnC/fnD law).
;
; SEGMENT: SEG26C WORD USE16 PUBLIC 'CODE'. 771 B odd -> TLINK's
; physical-tail law emits the file pad itself (never hand-planted; the
; 7,169-B odd-physical precedent). SEG26PAD is RETIRED with this
; ruling - no pad slot remains in ord-26. TASM cell: /ml /t.

        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @EntryInit10$qnvt1:FAR
        EXTRN   @EntryRelease$qnvus:FAR
        EXTRN   @TextListInit$qnvt1:FAR
        EXTRN   @RecFmt$qnvt1usus:FAR
        EXTRN   @ObjDrop$qnvus:FAR
        EXTRN   @RecFail10$qnvususulusususususul:FAR
        EXTRN   @Op34_1a28$qnvt1:FAR
        EXTRN   @Op54_0f2e$qnv:FAR

        PUBLIC  F1706   ; fixpar2 provider pin (26,0x1706)
        PUBLIC  ED1814  ; fixpar2 provider pin (26,0x1814)
        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG26C  SEGMENT WORD USE16 PUBLIC 'CODE'
        ASSUME  cs:SEG26C

BLKB:
        DB      0FFh,0FFh,000h,000h,004h,000h,0EEh,0FFh,000h,000h,000h,000h,000h,000h,0FFh,0FFh; 0x16be |................|
        DB      000h,000h,094h,000h,006h,000h,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h; 0x16ce |................|
        DB      0B4h,000h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0D0h,0FFh; 0x16de |................|
        DB      000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h,004h,000h,0FFh,0FFh; 0x16ee |................|
        DB      00Eh,000h,005h,000h,004h,000h,0FFh,0FFh         ; 0x16fe |........|
F1706:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,02Eh,000h; 0x1706 |...EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x1713 9a +st3 (emitted fixup)
        DB      0B8h,0FFh,0FFh,0BBh,0FFh,0FFh                   ; 0x1718 |......|
        call    FAR PTR ___InitExceptBlocks            ; 0x171e 9a +st3 (emitted fixup)
        DB      0C7h,046h,0DCh,006h,000h,08Bh,046h,00Ah,005h,044h,000h,0FFh,076h,00Ch,050h,016h; 0x1723 |.F....F..D..v.P.|
        DB      08Dh,046h,0EEh,050h                             ; 0x1733 |.F.P|
        call    FAR PTR @EntryInit10$qnvt1             ; 0x1737 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0C7h,046h,0DCh,00Eh,000h,016h,08Dh,046h,0EEh,050h,0FFh,076h,008h; 0x173c |....F.....F.P.v.|
        DB      0FFh,076h,006h                                  ; 0x174c |.v.|
        call    FAR PTR @EntryInit10$qnvt1             ; 0x174f 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,08Bh,056h,008h,08Bh,046h,006h,0C7h,046h,0DCh,016h,000h,052h,050h; 0x1754 |....V..F..F...RP|
        DB      06Ah,002h,016h,08Dh,046h,0EEh,050h              ; 0x1764 |j...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x176b 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,0C7h,046h,0DCh,00Eh,000h,083h,046h,0EAh,004h,083h,056h,0ECh,000h; 0x1770 |....F....F...V..|
        DB      08Bh,046h,0D0h,036h,0A3h,014h,000h,058h,05Ah,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x1780 |.F.6...XZ.f..]M.|
C1790:
        DB      0FFh,0FFh,000h,000h,004h,000h,0EEh,0FFh,000h,000h,000h,000h,000h,000h,0FFh,0FFh; 0x1790 |................|
        DB      000h,000h,08Fh,040h,0EAh,0FFh,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h; 0x17a0 |...@............|
        DB      08Fh,040h,0E6h,0FFh,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h,094h,000h; 0x17b0 |.@..............|
        DB      006h,000h,000h,000h,000h,000h,000h,000h,0FFh,0FFh,000h,000h,0B4h,000h,006h,000h; 0x17c0 |................|
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0C8h,0FFh,000h,000h,005h,000h; 0x17d0 |................|
        DB      000h,000h,0FFh,0FFh,006h,000h,005h,000h,000h,000h,0FFh,0FFh,000h,000h,005h,000h; 0x17e0 |................|
        DB      000h,000h,0FFh,0FFh,016h,000h,005h,000h,000h,000h,0FFh,0FFh,000h,000h,005h,000h; 0x17f0 |................|
        DB      000h,000h,0FFh,0FFh,026h,000h,005h,000h,004h,000h,0FFh,0FFh,02Eh,000h,005h,000h; 0x1800 |....&...........|
        DB      004h,000h,0FFh,0FFh                             ; 0x1810 |....|
ED1814:
        DB      0B8h,0FFh,0FFh,045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,042h,004h; 0x1814 |...EU......B.|
        call    FAR PTR F_CHKSTK@                      ; 0x1821 9a +st3 (emitted fixup)
        DB      0B8h,0FFh,0FFh,0BBh,0FFh,0FFh                   ; 0x1826 |......|
        call    FAR PTR ___InitExceptBlocks            ; 0x182c 9a +st3 (emitted fixup)
        DB      08Bh,046h,00Ah,005h,044h,000h,0FFh,076h,00Ch,050h; 0x1831 |.F..D..v.P|
        call    FAR PTR @Op34_1a28$qnvt1               ; 0x183b 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,089h,056h,0C6h,089h,046h,0C4h,08Bh,046h,00Ah,005h,054h,000h,0FFh; 0x1840 |....V..F..F..T..|
        DB      076h,00Ch,050h                                  ; 0x1850 |v.P|
        call    FAR PTR @Op34_1a28$qnvt1               ; 0x1853 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,089h,056h,0C2h,089h,046h,0C0h,0C4h,05Eh,0C0h,026h,0FFh,077h,00Ah; 0x1858 |....V..F..^.&.w.|
        DB      026h,0FFh,077h,008h,0C4h,05Eh,0C4h,026h,0FFh,077h,00Ah,026h,0FFh,077h,008h,06Ah; 0x1868 |&.w..^.&.w.&.w.j|
        DB      011h,01Eh,068h,042h,01Eh,016h,08Dh,086h,0BCh,0FBh,050h; 0x1878 |..hB......P|
        call    FAR PTR @RecFmt$qnvt1usus              ; 0x1883 9a +st3 (emitted fixup)
        DB      083h,0C4h,012h,089h,046h,0BEh,066h,08Bh,046h,0C4h,066h,089h,046h,0EAh,066h,083h; 0x1888 |....F.f.F.f.F.f.|
        DB      07Eh,0EAh,000h,074h,03Ah,06Ah,000h,0FFh,076h,0ECh,0FFh,076h,0EAh; 0x1898 |~..t:j..v..v.|
        call    FAR PTR @ObjDrop$qnvus                 ; 0x18a5 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,066h,00Fh,0B7h,0C0h,066h,036h,001h,006h,010h,000h,0C7h,046h,0D4h; 0x18aa |...f...f6.....F.|
        DB      00Eh,000h,06Ah,003h,0FFh,076h,0ECh,0FFh,076h,0EAh,0C4h,05Eh,0EAh,026h,0C4h,01Fh; 0x18ba |..j..v..v..^.&..|
        DB      026h,0FFh,01Fh,083h,0C4h,006h,0C7h,046h,0D4h,006h,000h,0EBh,000h; 0x18ca |&......F.....|
L18D7:
        DB      066h,08Bh,046h,0C0h,066h,089h,046h,0E6h,066h,083h,07Eh,0E6h,000h,074h,03Ah,06Ah; 0x18d7 |f.F.f.F.f.~..t:j|
        DB      000h,0FFh,076h,0E8h,0FFh,076h,0E6h              ; 0x18e7 |..v..v.|
        call    FAR PTR @ObjDrop$qnvus                 ; 0x18ee 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,066h,00Fh,0B7h,0C0h,066h,036h,001h,006h,010h,000h,0C7h,046h,0D4h; 0x18f3 |...f...f6.....F.|
        DB      01Eh,000h,06Ah,003h,0FFh,076h,0E8h,0FFh,076h,0E6h,0C4h,05Eh,0E6h,026h,0C4h,01Fh; 0x1903 |..j..v..v..^.&..|
        DB      026h,0FFh,01Fh,083h,0C4h,006h,0C7h,046h,0D4h,016h,000h,0EBh,000h; 0x1913 |&......F.....|
L1920:
        DB      083h,07Eh,0BEh,0FFh,075h,032h,066h,06Ah,000h,06Ah,000h,06Ah,000h,06Ah,005h,068h; 0x1920 |.~..u2fj.j.j.j.h|
        DB      000h,000h,068h,0FFh,0FFh,066h,06Ah,000h,016h,08Dh,046h,0BCh,050h; 0x1930 |..h..fj...F.P|
        call    FAR PTR @Op54_0f2e$qnv                 ; 0x193d 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,08Dh,046h,0BCh,016h,050h,068h,000h,000h,068h,0BFh,01Bh; 0x1942 |....F..Ph..h..|
        call    FAR PTR @RecFail10$qnvususulusususususul ; 0x1950 9a +st3 (emitted fixup)
        DB      083h,0C4h,01Ah                                  ; 0x1955 |...|
L1958:
        DB      0C7h,046h,0D4h,026h,000h,016h,08Dh,086h,0BCh,0FBh,050h,016h,08Dh,046h,0EEh,050h; 0x1958 |.F.&......P..F.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x1968 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0C7h,046h,0D4h,02Eh,000h,016h,08Dh,046h,0EEh,050h,0FFh,076h,008h; 0x196d |....F.....F.P.v.|
        DB      0FFh,076h,006h                                  ; 0x197d |.v.|
        call    FAR PTR @EntryInit10$qnvt1             ; 0x1980 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,08Bh,056h,008h,08Bh,046h,006h,0C7h,046h,0D4h,036h,000h,052h,050h; 0x1985 |....V..F..F.6.RP|
        DB      06Ah,002h,016h,08Dh,046h,0EEh,050h              ; 0x1995 |j...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x199c 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,0C7h,046h,0D4h,02Eh,000h,083h,046h,0E2h,004h,083h,056h,0E4h,000h; 0x19a1 |....F....F...V..|
        DB      08Bh,046h,0C8h,036h,0A3h,014h,000h,058h,05Ah,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x19b1 |.F.6...XZ.f..]M.|

        SEG26C  ENDS
        END
