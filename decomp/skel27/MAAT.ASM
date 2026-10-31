; MAAT.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 273 B vs the authored
; span 271 B (+2), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 3 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 3 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   1x span2 grp->grp1 @+0x0025 | 1x span2 ext->__ZUMEND @+0x0037
; The mnemonic original is archived at asm-mnemonic-20261022/MAAT.ASM.
;
; MAAT.ASM - TASM ladder cell 15: MenuAppendAll + its EH tables
; [0x17a3,0x18b2) 271 B of MAIN16.DLL seg 27 (org run 20261022-1320,
; ticket 002 PSD/MAA lane). Replaces the BCC MAA17C7.OBJ (244 B; the
; -27 = body 199 vs the cand's 172 render: the cand merges the EH
; park tail into the 13-B lcall+pointer-chase form where the target
; keeps the 7-B `sub dword ss:[0x10],4` inline, pushes [bp-0x30]
; dwords where the cand spills to eax, and runs pop-cx; the EH head
; and tail tables are byte-identical 36+36).
;
; PHYSICAL FORM: the target contribution STARTS ODD (0x17a3, the
; PSD/MAA seam is UNPADDED - PSDT ends odd at 0x17a3 and this cell
; follows immediately). Declared BYTE-aligned (no __WINDOWS__) per
; the alignment law (seg1's wintrans/ftol/winmem/setjmp precedent) -
; kills the cand's seam pad byte.
;
; STRUCTURE (target spans, zone base 0x17a3):
;   EH head table      @0x17a3  36 B  (db block, records ride in it)
;   MenuAppendAll      @0x17c7 199 B  (public rel 0x24; prologue->
;                            EH trio @0x17d9 -> loop -> ss exit)
;   EH tail table      @0x188e  36 B  (db block; second scope set)
;
; RECORDS (13 in zone): EMITTED 5 - st2 DGROUP @0x17c8 (t1=57),
; chkstk @0x17d5 (seg1:0x4106), st2 SELF @0x17da (t2=0x1338 =
; OFFSET __ZUMEND - the shared EH context, real record; retires the
; cand's additive row), ___InitExceptBlocks @0x17e0 (the trio lcall;
; EXT27A scaffold today, seg55 at T3 - the MEI1380T disposition),
; FarAlloc @0x17f2 (seg1:0x402a, @FarAlloc$qus - GA025CT spelling).
; LITERAL-DEBT 8 (G2 ledger): st5 PTR32 @0x17dd (bb operand -> the
; 0x17b1 table cell - the MEI1380T "st5 not emittable" class),
; RefArrayFetchAt @0x181b (t1=24 t2=0x0f0e), RefArrayAppend @0x182b
; (t1=34 t2=0x0fa8), the seg5 list-append @0x1865 (t1=5 t2=0x095b),
; the st5 PTR32 @0x17c5 riding the DGROUP load, and the in-table far
; ptrs @0x17a3/@0x188e (t1=4 t2=0x294a, the EH type descriptors) +
; st5 PTR32 @0x18b0 - all emitted as the target's own image bytes
; (seg08-annex class; records land at G2).
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @MenuAppendAll$qnvusus@0x24 (iso-true 001b:17c7)

        .386

; G2 t2-DEBT PAID 2026-10-22 (ticket 004-task-grammar-debt): 1 prologue
; selector site(s) converted to `DW SEG <sym>` masked-operand refs - the st2
; DGROUP records re-emit at the link; bytes unchanged outside the masked
; operand pairs (gate-asserted); only the fixup ledger moves.
        EXTRN   F_CHKSTK@:FAR
        EXTRN   __ZUMEND:NEAR           ; was :BYTE - grammar law   2026-10-22
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @Op24_0f0e$qnv:FAR   ; fixpar2 demand

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG27   SEGMENT BYTE USE16 PUBLIC 'CODE'
        PUBLIC  @MenuAppendAll$qn8PoseNodenv
        PUBLIC  @MenuAppendAll$qnvusus
        ASSUME  cs:SEG27

        DB      0FFh,0FFh,000h,000h,087h,020h,0FAh,0FFh,000h,000h,000h,000h,000h,000h,000h,000h; 0x17a3 |..... ..........|
        DB      000h,000h,0DCh,0FFh,000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h; 0x17b3 |................|
        DB      000h,000h,0FFh,0FFh                             ; 0x17c3 |....|
        ; ; 0x17c7 b8 +st2@0x17c8
@MenuAppendAll$qn8PoseNodenv:
@MenuAppendAll$qnvusus:
        DB      0B8h                                    ; 0x17c7 b8
        DB      0FFh,0FFh                          ; 0x17c8 +st2 -> (57,0x1fb4) sEmpty1FB4 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,032h,000h; 0x17ca |EU......2.|
        call    FAR PTR F_CHKSTK@                      ; 0x17d4 9a +st3 (emitted fixup)
        ; ; 0x17d9 b8 +st2@0x17da (EH ctx 0x1338)
        DB      0B8h,0FFh,0FFh                                  ; 0x17d9 |...|
        ; ; 0x17dc bb (st5 debt - MEI1380T class)
        DB      0BBh,0FFh,0FFh                                  ; 0x17dc |...|
        call    FAR PTR ___InitExceptBlocks            ; 0x17df 9a +st3 (emitted fixup)
        DB      066h,0C7h,046h,0D8h,000h,000h,000h,000h,0E9h,081h,000h; 0x17e4 |f.F........|
MAAENT:
        DB      06Ah,010h                                       ; 0x17ef |j.|
        call    FAR PTR @FarAlloc$qus                  ; 0x17f1 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,0FCh,089h,046h,0FAh,00Bh,0C2h,074h,03Dh,0C7h,046h,0E8h; 0x17f6 |....V..F...t=.F.|
        DB      00Eh,000h,066h,08Bh,046h,0D8h,066h,089h,046h,0D0h,066h,0FFh,076h,0D0h,0FFh,076h; 0x1806 |..f.F.f.F.f.v..v|
        DB      00Ch,0FFh,076h,00Ah                             ; 0x1816 |..v.|
        ; ; 0x181a lcall st3@0x181b (24:0x0f0e) - CONVERTED fixpar2 (cross-seg CALL form)
        CALL    FAR PTR @Op24_0f0e$qnv                  ; 0x181b 9a +st3 -> (24,0x0f0e) EMITTED (fixpar2; cross-seg)
        DB      083h,0C4h,008h,052h,050h,0FFh,076h,0FCh,0FFh,076h,0FAh ; 0x1820 |........RP.v..v.|
        ; ; 0x182a lcall st3@0x182b (34:0x0fa8 - G2 debt)
        DB      09Ah,0FFh,0FFh,000h,000h,083h,0C4h,008h,066h,036h,083h,02Eh,010h,000h,004h,0C7h; 0x182a |........f6......|
        DB      046h,0E8h,006h,000h,0EBh,000h                   ; 0x183a |F.....|
MAAOK:
        DB      08Bh,056h,0FCh,08Bh,046h,0FAh,089h,056h,0D6h,089h,046h,0D4h,066h,08Bh,046h,0D4h; 0x1840 |.V..F..V..F.f.F.|
        DB      066h,089h,046h,0CCh,0FFh,076h,0CEh,0FFh,076h,0CCh,08Bh,046h,006h,005h,005h,000h; 0x1850 |f.F..v..v..F....|
        DB      0FFh,076h,008h,050h                             ; 0x1860 |.v.P|
        ; ; 0x1864 lcall st3@0x1865 (5:0x095b - G2 debt)
        DB      09Ah,0FFh,0FFh,000h,000h,083h,0C4h,008h,066h,0FFh,046h,0D8h; 0x1864 |........f.F.|
MAALOOP:
        DB      0C4h,05Eh,00Ah,066h,026h,08Bh,047h,004h,066h,03Bh,046h,0D8h,00Fh,087h,06Fh,0FFh; 0x1870 |.^.f&.G.f;F...o.|
        DB      08Bh,046h,0DCh,036h,0A3h,014h,000h,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh,0FFh,0FFh; 0x1880 |.F.6....f..]M...|
        DB      000h,000h,087h,020h,0FAh,0FFh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h; 0x1890 |... ............|
        DB      0DCh,0FFh,000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h,005h,000h; 0x18a0 |..............|
        ; ; 0x18ae (st5@0x18b0 rides the tail)
        DB      000h,000h,0FFh,0FFh                             ; 0x18ae |....|

        SEG27   ENDS
        END
