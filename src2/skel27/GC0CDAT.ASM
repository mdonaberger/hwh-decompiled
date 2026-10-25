; GC0CDAT.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 278 B vs the authored
; span 274 B (+4), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 8 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 8 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   2x span2 grp->grp1 @+0x0001 +0x0019
; The mnemonic original is archived at asm-mnemonic-20261022/GC0CDAT.ASM.
;
; GC0CDAT.ASM - the TASM ladder cell 3: the creator TU's whole zone,
; [0x0cc2,0x0dd4) = 274 B of MAIN16.DLL seg 27 (gid 0x10d0), authored
; as period TASM (ticket 002, org run 20261022-0438, 2026-10-22).
; Replaces the BCC GC0CDA.OBJ (236 B, the -38) at its S27CUT slot;
; band 7,644 -> 7,682 (with MEI1380T). GC0CDA.CPP + its #include
; payload MCI0CC2.CPP retire from the compile tuple (the TU's two fns
; + the near-call edge are authored here; the drafts stay as the
; derivation records).
;
; STRUCTURE (GC0CDA.CPP = the derivation record; bytes = zone hex):
;   [0x0cc2,0x0cda)  24 B  @ColorIndex$qv (the 2-B index read)
;   [0x0cda,0x0dd4) 250 B  @MenuEntryCreate (the stamped creator)
;   EH: NONE. The 0xddc/0xe38 immediates = DT27's table-cell stamps
;   (the GB07E5 dtor-stamp class); the ds:0x1f88 string = DGROUP.
;
; FIXUP AUTHORING (target zone = 15 records):
;   EMITTED (10 records): st2 DGROUP x2 (0x0cc3/0x0cdb `mov ax,
;     DGROUP`); st3 ptr32 x8: F_CHKSTK@ x2 (ColorIndex frame 0,
;     creator frame 0xc), @FarAlloc (0x0cf6), @MenuInit9 (0x0d19),
;     @LookupFmt (0x0d68), @ErrBox54 (0x0d91), @ErrBox2 (0x0da4 -
;     seg55:0x18c9, EXT27A inert scaffold today per the T3 law),
;     @ThingFetch12 (0x0daf).
;   LITERAL-FILLED (5 records, the ZUM27 unresolvable-target law):
;     the four selector-patch immediates - (27,0x0dd4) x2 (0x0d28/
;     0x0d36: the method-pointer stores' selector halves; the 0xdd4
;     module has no public in our link yet) and (8,0x1a05)/(8,0x19d1)
;     (0x0d83/0x0d9e: far-literal selectors, seg 8 unlanded) - plus
;     the off16+ literal cell (8,0x1a05)@0x0d86. All five ride raw
;     bytes identical to the target's image; the records retire when
;     seg 8 / the 0xdd4 module land (G2 cutover).
;
; PUBLICS: the old OBJ's spellings verbatim (work/SKEL27/OBJ/
; GC0CDA.OBJ PUBDEFs): @MenuEntryCreate$qn13MENUENTRYNODEnv +
; @ColorIndex$qv. EXTRNs: the old EXTDEF surface + @ErrBox2$qnvt1t1
; (the -38 the old render could not emit: its ErrBox2 path + stamps).
;
; ENCODING LAWS (the .386 module-first): USE16 segment explicit (a
; bare .386 defaults USE32); the 66-prefixed forms (cwde/push eax/
; cmp dword [bp+6],0/mov eax,es:[bx+8]/inc dword ss:[10h]) render
; exactly under .386+USE16; the two imm16 push forms BCC chose
; (68 00 00 / 68 ff ff at 0x0d82/0x0d85) are DB runs - TASM would
; shorten them to 6a; the je long (0f 84 b8 00) auto-renders .386.
;
; SEGMENT: SEG27 WORD USE16 PUBLIC 'CODE'. 274 B even -> no parity
; pad. TASM cell: /ml /t (the DT27 line form).

        .386

; G2 t2-DEBT PAID 2026-10-22 (ticket 004-task-grammar-debt): 2 prologue
; selector site(s) converted to `DW SEG <sym>` masked-operand refs - the st2
; DGROUP records re-emit at the link; bytes unchanged outside the masked
; operand pairs (gate-asserted); only the fixup ledger moves.
        EXTRN   F_CHKSTK@:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @MenuInit9$qnvusl:FAR
        EXTRN   @LookupFmt$qnvlnust3t1:FAR
        EXTRN   @ErrBox54$qnvt1:FAR
        EXTRN   @ErrBox2$qnvt1t1:FAR
        EXTRN   @ThingFetch12$qus:FAR

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @ColorIndex$qv
        PUBLIC  @MenuEntryCreate$qn13MENUENTRYNODEnv
        ASSUME  cs:SEG27

        ; ; 0x0cc2 b8 +st2@0x0cc3
@ColorIndex$qv:
        DB      0B8h                                    ; 0x0cc2 b8
        DB      0FFh,0FFh                           ; 0x0cc3 +st2 -> (57,0x1f74) sPoseFmt3 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0cc5 |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x0cce 9a +st3 (emitted fixup)
        DB      0B8h,002h,000h,01Fh,05Dh,04Dh,0CBh              ; 0x0cd3 |....]M.|
        ; ; 0x0cda b8 +st2@0x0cdb
@MenuEntryCreate$qn13MENUENTRYNODEnv:
        DB      0B8h                                    ; 0x0cda b8
        DB      0FFh,0FFh                           ; 0x0cdb +st2 -> (57,0x1f74) sPoseFmt3 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,00Ch,000h; 0x0cdd |EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x0ce7 9a +st3 (emitted fixup)
        DB      066h,083h,07Eh,006h,000h,075h,016h,06Ah,04Ah    ; 0x0cec |f.~..u.jJ|
        call    FAR PTR @FarAlloc$qus                  ; 0x0cf5 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,00Fh,084h,0B8h,000h; 0x0cfa |....V..F.......|
GCLLOOK:
        DB      00Eh,0E8h,0B5h,0FFh,066h,098h,066h,050h,06Ah,004h,0FFh,076h,008h,0FFh,076h,006h; 0x0d09 |....f.fPj..v..v.|
        call    FAR PTR @MenuInit9$qnvusl              ; 0x0d19 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ah,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0DCh; 0x0d1e |....^.&.G...&...|
        DB      00Dh,0C4h,05Eh,006h,026h,0C7h,047h,01Ah,000h,000h,026h,0C7h,047h,018h,038h,00Eh; 0x0d2e |..^.&.G...&.G.8.|
        DB      0C4h,05Eh,00Ah,066h,026h,08Bh,047h,008h,066h,089h,046h,0F4h,08Bh,046h,006h,005h; 0x0d3e |.^.f&.G.f.F..F..|
        DB      048h,000h,0FFh,076h,008h,050h,016h,08Dh,046h,0F8h,050h,016h,08Dh,046h,0FAh,050h; 0x0d4e |H..v.P..F.P..F.P|
        DB      01Eh,068h,088h,01Fh,0FFh,076h,0F6h,0FFh,076h,0F4h; 0x0d5e |.h...v..v.|
        call    FAR PTR @LookupFmt$qnvlnust3t1         ; 0x0d68 9a +st3 (emitted fixup)
        DB      083h,0C4h,014h,089h,046h,0FCh,083h,07Eh,0FCh,003h,074h,032h,066h,06Ah,000h,06Ah; 0x0d6d |....F..~..t2fj.j|
        DB      000h,06Ah,000h,06Ah,005h,068h,000h,000h,068h,0FFh,0FFh,066h,06Ah,000h,016h,08Dh; 0x0d7d |.j.j.h..h..fj...|
        DB      046h,0F2h,050h                                  ; 0x0d8d |F.P|
        call    FAR PTR @ErrBox54$qnvt1                ; 0x0d90 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,08Dh,046h,0F2h,016h,050h,068h,000h,000h,068h,0D1h,019h; 0x0d95 |....F..Ph..h..|
        call    FAR PTR @ErrBox2$qnvt1t1               ; 0x0da3 9a +st3 (emitted fixup)
        DB      083h,0C4h,01Ah                                  ; 0x0da8 |...|
GCLDONE:
        DB      0FFh,076h,0F8h                                  ; 0x0dab |.v.|
        call    FAR PTR @ThingFetch12$qus              ; 0x0dae 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,0C4h,05Eh,006h,026h,089h,057h,046h,026h,089h,047h,044h; 0x0db3 |....^.&.WF&.GD|
GCLRET:
        DB      066h,036h,0FFh,006h,010h,000h,08Bh,056h,008h,08Bh,046h,006h,08Dh,066h,0FEh,01Fh; 0x0dc1 |f6.....V..F..f..|
        DB      05Dh,04Dh,0CBh                                  ; 0x0dd1 |]M.|

        SEG27   ENDS
        END
