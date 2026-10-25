; GA04C4T.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 1968 B vs the authored
; span 1948 B (+20), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 42 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 42 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   10x span2 grp->grp1 @+0x0049 +0x011b +0x01da +0x025d +0x02e3 +0x0372 +4 more | 6x span2 seg->seg2 @+0x005b +0x012d +0x01ec +0x0414 +0x052b +0x06a3
; The mnemonic original is archived at asm-mnemonic-20261022/GA04C4T.ASM.
;
; GA04C4T.ASM - the GA04C4-family ladder cell: the WHOLE family zone
; [0x047c,0x0c18) = 1,948 B of MAIN16.DLL seg 27 (gid 0x10d0), authored as
; period TASM (ticket 001-slow-ga04c4-family, 2026-10-22). ONE contribution
; replacing FOUR old OBJ slots: GA04C4.OBJ (1,587) + G27B06D8.OBJ (128) +
; GB07E5T.OBJ (104) + GB0BE1T.OBJ (55) = 1,874 -> 1,948 (+74 = the family
; -72 + G27B -2 exactly; one odd start absorbed inside - see the doc).
;
; WHY ONE CELL: the target's own near-call edges (build -> init2 x3 /
; initkey2, dup -> fromitem, initlist2 -> init2) resolve at ASSEMBLY time
; in the target (no fixup records at those sites) - they can only be
; intra-module. The 1994 family was one physical module stream; we render
; it as one TASM module (the GA48T 'whole zone, ONE module' law).
;
; STRUCTURE (all offsets = target seg27):
;   [0x047c,0x04c4)  72 B  module block: 3 x 14-B TD cells + 12-B tail +
;                          3 selector chains (GA48T's own block shape)
;   [0x04c4,0x055a) 150 B  MenuEntryInit2   (armed; GA48T fn1 byte-twin)
;   [0x055a,0x0596)  60 B  mid-block (10+14+14+12 cells + 2 chains)
;   [0x0596,0x0619) 131 B  MenuEntryInitList2 (armed; fn2 byte-twin)
;   [0x0619,0x0655)  60 B  mid-block
;   [0x0655,0x06d8) 131 B  MenuEntryInitKey2 (armed; fn3 byte-twin)
;   [0x06d8,0x075a) 130 B  MenuEntryCtor    (unarmed; the pop-cx class
;                          closed: add sp,2 + or-test + ss-forms)
;   [0x075a,0x07e5) 139 B  MenuEntryFromItem (unarmed; lcall entrymatches
;                          form + single-les chaining + ss-inc)
;   [0x07e5,0x084d) 104 B  MenuEntryDtor    (GB07E5T verbatim)
;   [0x084d,0x0871)  36 B  TU-D head block (seg8 ptr cell + 2 TD cells +
;                          tail + chain)
;   [0x0871,0x091c) 171 B  MenuEntryDup    (armed; the [bp-0x24] park)
;   [0x091c,0x0982) 102 B  TU-D mid-block (4x10 + 3x14 cells + tail +
;                          3 chains)
;   [0x0982,0x0ab2) 304 B  MenuEntryBuild  (armed; the [bp+X]+const push
;                          marshaling)
;   [0x0ab2,0x0afa)  72 B  module block (3 TD cells + tail + chains)
;   [0x0afa,0x0be1) 231 B  MenuEntryFormat (armed; the catch-lookup fn)
;   [0x0be1,0x0c18)  55 B  MenuEntryUnlink (GB0BE1T verbatim)
;
; RECORDS (111 in target): EMITTED 60 = st2 DGROUP x10 (every prologue) +
;   [001-r1: the 10 st2 DGROUP rows restored to literal b8 ff ff (image
;   law L9) + the 2 @ColorIndex lcall rows reverted (L8) -> EMITTED 48;
;   12 records re-filed to the G2 ledger] +
;   st2 SELF x6 (the armed trios' SEG cells) + st3 chkstk x10 + st3
;   ___InitExceptBlocks x6 (EXT27A scaffold today, seg55 at the T3
;   cutover) + st3 seg34 x16 (EntryInit10/EntryQuery/EntryRelease/
;   TextListInit stubs) + st3 @FarAlloc x3 + st3 seg9 x4 (EntryBaseCtor,
;   MenuAssign9, MenuCleanup9) + st3 @EntryBoundedGet (12) x1 +
;   st3 PARKED @ColorIndex x2 (session-15: the 0x0704/0x0786 lcalls are
;   same-seg PTR32 27:0x0cc2 @ColorIndex$qv — NOT @EntryMatches as first
;   authored: the target records' datum is 0x0cc2, no-arg call feeding
;   cwde/eax into EntryBaseCtor's long; a BOUND lcall gets TLINK-rewritten
;   to 90 0e e8 = session-14's first-div 0x0704 — both sites now park as
;   literals, records -> G2 literal-debt) + st3 @PopupRemove45 (45) x1 +
;   st3 @FarFree x1.
;   DEBT 51 = st3 seg4 TD cells x18 (the TDPSTUB/G2 cutover, DT27 law) +
;   st5 self chains/trio-bx x20 (BCC-codegen-only loc class) + st2
;   (27,0x0dd4) method-store selectors x6 (GB07E5T precedent) + st3/st2
;   seg8 x4 + st3 (54,0x0f2e) x1 + st3 (55,0x18c9) x1 + st3 (1,0x2bdf) x1
;   (the sprintf-class RTL call; no cand public - G2).
;
; PUBLICS: the seven old PUBDEF spellings + the ctor/dtor/unlink (the old
; G27B06D8/GB07E5T/GB0BE1T publics; DT27's DD slots resolve here).
; EXTRNs: the stub-farm names below (all resolve: EXT27/EXT27A/MTC0C6AT).
;
; SEGMENT: SEG27 WORD USE16 PUBLIC 'CODE' (1,948 B even -> no parity pad;
; GA025CT ends odd 0x47b -> this lands 0x47c exactly as the target).
;        .386 + USE16 (the 66-prefix dword forms).

        .386

; G2 t2-DEBT PAID 2026-10-22 (ticket 004-task-grammar-debt): 10 prologue
; selector site(s) converted to `DW SEG <sym>` masked-operand refs - the st2
; DGROUP records re-emit at the link; bytes unchanged outside the masked
; operand pairs (gate-asserted); only the fixup ledger moves.
        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @EntryInit10$qnvt1:FAR
        EXTRN   @EntryQuery$qnvt1:FAR
        EXTRN   @EntryRelease$qnvus:FAR
        EXTRN   @TextListInit$qnvt1:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @FarFree$qnv:FAR
        EXTRN   @EntryBaseCtor$qusususususl:FAR
        EXTRN   @EntryBoundedGet$qlus:FAR
        EXTRN   @MenuAssign9$qnvt1:FAR
        EXTRN   @MenuCleanup9$qnvus:FAR
        EXTRN   @PopupRemove45$qnvlus:FAR
        EXTRN   @Op55_18c9$qnv:FAR   ; fixpar2 demand

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @MenuEntryInit2$qnvt1t1
        PUBLIC  @MenuEntryInitList2$qnvt1t1
        PUBLIC  @MenuEntryInitKey2$qnvt1t1
        PUBLIC  @MenuEntryCtor$qn13MenuEntryNodeususus
        PUBLIC  @MenuEntryFromItem$qn13MenuEntryNodet1
        PUBLIC  @MenuEntryDtor$qnvus
        PUBLIC  @MenuEntryDup$qnvt1
        PUBLIC  @MenuEntryBuild$qnvt1us
        PUBLIC  @MenuEntryFormat$qnvt1
        PUBLIC  @MenuEntryUnlink$qn13MENUENTRYNODE
        ASSUME  cs:SEG27

        ; ; 0x047c [st3 t1=4 t2=0x2908 DEBT]
G4BLK:
        DB      0FFh,0FFh,000h,000h,004h,000h,0EEh,0FFh,000h,000h,000h,000h; 0x047c |............|
        ; ; 0x0488 [st3 t1=4 t2=0x294a DEBT]
        DB      000h,000h,0FFh,0FFh,000h,000h,094h,000h,006h,000h,000h,000h; 0x0488 |............|
        ; ; 0x0494 [st3 t1=4 t2=0x294a DEBT]
        DB      000h,000h,000h,000h,0FFh,0FFh,000h,000h,0B4h,000h,006h,000h,000h,000h,000h,000h; 0x0494 |................|
        DB      000h,000h,000h,000h,000h,000h,0D0h,0FFh,000h,000h,005h,000h,000h,000h; 0x04a4 |..............|
        ; ; 0x04b2 [st5 t1=27 t2=0x047c DEBT]
G4B2:
        DB      0FFh                                            ; 0x04b2 |.|
G4B3:
        DB      0FFh                                            ; 0x04b3 |.|
G4B4:
        DB      006h                                            ; 0x04b4 |.|
G4B5:
        DB      000h                                            ; 0x04b5 |.|
G4B6:
        DB      005h,000h                                       ; 0x04b6 |..|
        ; ; 0x04b8 [st5 t1=27 t2=0x048a DEBT]
        DB      004h,000h,0FFh,0FFh,00Eh,000h                   ; 0x04b8 |......|
        ; ; 0x04be [st5 t1=27 t2=0x0498 DEBT]
        DB      005h,000h,004h,000h,0FFh,0FFh                   ; 0x04be |......|
        ; ; 0x04c4 +st2 DGROUP
@MenuEntryInit2$qnvt1t1:
        DB      0B8h                                    ; 0x04c4 b8
        DB      0FFh,0FFh                           ; 0x04c5 +st2 -> (57,0x1f74) sPoseFmt3 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,02Eh,000h; 0x04c7 |EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x04d1 9a +st3 (emitted fixup)
        ; ; 0x04d6 +st2 SELF ->0x047c
        DB      0B8h,0FFh,0FFh                                  ; 0x04d6 |...|
        ; ; 0x04d9 [st5 t1=27 t2=0x04a6 DEBT]
        DB      0BBh,0FFh,0FFh                                  ; 0x04d9 |...|
        call    FAR PTR ___InitExceptBlocks            ; 0x04dc 9a +st3 (emitted fixup)
        DB      0C7h,046h,0DCh,006h,000h,0FFh,076h,00Ch,0FFh,076h,00Ah,016h,08Dh,046h,0EEh,050h; 0x04e1 |.F....v..v...F.P|
        call    FAR PTR @EntryInit10$qnvt1             ; 0x04f1 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0C7h,046h,0DCh,00Eh,000h,0FFh,076h,010h,0FFh,076h,00Eh,016h,08Dh; 0x04f6 |....F....v..v...|
        DB      046h,0EEh,050h                                  ; 0x0506 |F.P|
        call    FAR PTR @EntryQuery$qnvt1              ; 0x0509 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,052h,050h,0FFh,076h,008h,0FFh,076h,006h; 0x050e |...RP.v..v.|
        call    FAR PTR @EntryInit10$qnvt1             ; 0x0519 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,08Bh,056h,008h,08Bh,046h,006h,0C7h,046h,0DCh,016h,000h,052h,050h; 0x051e |....V..F..F...RP|
        DB      06Ah,002h,016h,08Dh,046h,0EEh,050h              ; 0x052e |j...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x0535 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,0C7h,046h,0DCh,00Eh,000h,083h,046h,0EAh,004h,083h,056h,0ECh,000h; 0x053a |....F....F...V..|
        DB      08Bh,046h,0D0h,036h,0A3h,014h,000h,058h,05Ah,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x054a |.F.6...XZ.f..]M.|
        ; ; 0x055a [st3 t1=4 t2=0x2908 DEBT]
        DB      0FFh,0FFh,000h,000h,004h,000h                   ; 0x055a |......|
        ; ; 0x0560 [st3 t1=4 t2=0x294a DEBT]
        DB      0EEh,0FFh,000h,000h,0FFh,0FFh,000h,000h,094h,000h,006h,000h,000h,000h,000h,000h; 0x0560 |................|
        DB      000h,000h                                       ; 0x0570 |..|
        ; ; 0x0572 [st3 t1=4 t2=0x294a DEBT]
        DB      0FFh,0FFh,000h,000h,0B4h,000h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h; 0x0572 |................|
        DB      000h,000h,0D0h,0FFh,000h,000h,005h,000h         ; 0x0582 |........|
        ; ; 0x058a [st5 t1=27 t2=0x055a DEBT]
        DB      000h,000h,0FFh,0FFh,006h,000h                   ; 0x058a |......|
        ; ; 0x0590 [st5 t1=27 t2=0x0572 DEBT]
        DB      005h,000h,004h,000h,0FFh,0FFh                   ; 0x0590 |......|
        ; ; 0x0596 +st2 DGROUP
@MenuEntryInitList2$qnvt1t1:
        DB      0B8h                                    ; 0x0596 b8
        DB      0FFh,0FFh                           ; 0x0597 +st2 -> (57,0x1f74) sPoseFmt3 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,02Eh,000h; 0x0599 |EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x05a3 9a +st3 (emitted fixup)
        ; ; 0x05a8 +st2 SELF ->0x047c
        DB      0B8h,0FFh,0FFh                                  ; 0x05a8 |...|
        ; ; 0x05ab [st5 t1=27 t2=0x0580 DEBT]
        DB      0BBh,0FFh,0FFh                                  ; 0x05ab |...|
        call    FAR PTR ___InitExceptBlocks            ; 0x05ae 9a +st3 (emitted fixup)
        DB      0C7h,046h,0DCh,006h,000h,0FFh,076h,010h,0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h; 0x05b3 |.F....v..v..v..v|
        DB      00Ah,016h,08Dh,046h,0EEh,050h                   ; 0x05c3 |...F.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x05c9 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,052h,050h,0FFh,076h,008h,0FFh,076h,006h,00Eh,0E8h,0E7h,0FEh,083h; 0x05ce |...RP.v..v......|
        DB      0C4h,00Ch,08Bh,056h,008h,08Bh,046h,006h,0C7h,046h,0DCh,00Eh,000h,052h,050h,06Ah; 0x05de |...V..F..F...RPj|
        DB      002h,016h,08Dh,046h,0EEh,050h                   ; 0x05ee |...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x05f4 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,0C7h,046h,0DCh,006h,000h,083h,046h,0EAh,004h,083h,056h,0ECh,000h; 0x05f9 |....F....F...V..|
        DB      08Bh,046h,0D0h,036h,0A3h,014h,000h,058h,05Ah,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x0609 |.F.6...XZ.f..]M.|
        ; ; 0x0619 [st3 t1=4 t2=0x2908 DEBT]
        DB      0FFh,0FFh,000h,000h,004h,000h                   ; 0x0619 |......|
        ; ; 0x061f [st3 t1=4 t2=0x294a DEBT]
        DB      0EEh,0FFh,000h,000h,0FFh,0FFh,000h,000h,094h,000h,006h,000h,000h,000h,000h,000h; 0x061f |................|
        DB      000h,000h                                       ; 0x062f |..|
        ; ; 0x0631 [st3 t1=4 t2=0x294a DEBT]
        DB      0FFh,0FFh,000h,000h,0B4h,000h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h; 0x0631 |................|
        DB      000h,000h,0D0h,0FFh,000h,000h,005h,000h         ; 0x0641 |........|
        ; ; 0x0649 [st5 t1=27 t2=0x0619 DEBT]
        DB      000h,000h,0FFh,0FFh,006h,000h                   ; 0x0649 |......|
        ; ; 0x064f [st5 t1=27 t2=0x0631 DEBT]
        DB      005h,000h,004h,000h,0FFh,0FFh                   ; 0x064f |......|
        ; ; 0x0655 +st2 DGROUP
@MenuEntryInitKey2$qnvt1t1:
        DB      0B8h                                    ; 0x0655 b8
        DB      0FFh,0FFh                           ; 0x0656 +st2 -> (57,0x1f74) sPoseFmt3 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,02Eh,000h; 0x0658 |EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x0662 9a +st3 (emitted fixup)
        ; ; 0x0667 +st2 SELF ->0x047c
        DB      0B8h,0FFh,0FFh                                  ; 0x0667 |...|
        ; ; 0x066a [st5 t1=27 t2=0x063f DEBT]
        DB      0BBh,0FFh,0FFh                                  ; 0x066a |...|
        call    FAR PTR ___InitExceptBlocks            ; 0x066d 9a +st3 (emitted fixup)
        DB      0C7h,046h,0DCh,006h,000h,0FFh,076h,010h,0FFh,076h,00Eh,016h,08Dh,046h,0EEh,050h; 0x0672 |.F....v..v...F.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x0682 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,052h,050h,0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h; 0x0687 |...RP.v..v..v..v|
        DB      006h,00Eh,0E8h,028h,0FEh,083h,0C4h,00Ch,08Bh,056h,008h,08Bh,046h,006h,0C7h,046h; 0x0697 |...(.....V..F..F|
        DB      0DCh,00Eh,000h,052h,050h,06Ah,002h,016h,08Dh,046h,0EEh,050h; 0x06a7 |...RPj...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x06b3 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,0C7h,046h,0DCh,006h,000h,083h,046h,0EAh,004h,083h,056h,0ECh,000h; 0x06b8 |....F....F...V..|
        DB      08Bh,046h,0D0h,036h,0A3h,014h,000h,058h,05Ah,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x06c8 |.F.6...XZ.f..]M.|
        ; ; 0x06d8 +st2 DGROUP
@MenuEntryCtor$qn13MenuEntryNodeususus:
        DB      0B8h                                    ; 0x06d8 b8
        DB      0FFh,0FFh                           ; 0x06d9 +st2 -> (57,0x1f74) sPoseFmt3 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x06db |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x06e4 9a +st3 (emitted fixup)
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,04Ah    ; 0x06e9 |f.~..u.jJ|
        call    FAR PTR @FarAlloc$qus                  ; 0x06f2 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,046h; 0x06f7 |....V..F...tF|
        ; ; 0x0704 lcall 27:0x0cc2 @ColorIndex - REVERTED 001-r1 (frame-0 negative, law L8)
L704:
        DB      09Ah,0FFh,0FFh,000h,000h                ; 0x0705 st3 -> (27,0x0cc2) re-filed to the G2 ledger
        DB      066h,098h,066h,050h,06Ah,004h,0FFh,076h,00Ch,0FFh,076h ; 0x070f |.....f.fPj..v..v|
        DB      00Ah,0FFh,076h,008h,0FFh,076h,006h              ; 0x0714 |..v..v.|
        call    FAR PTR @EntryBaseCtor$qusususususl    ; 0x071b 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Eh,0C4h,05Eh,006h                   ; 0x0720 |....^.|
        ; ; 0x0726 [st2 t1=27 t2=0x0dd4 DEBT]
        DB      026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0DCh,00Dh,0C4h,05Eh,006h; 0x0726 |&.G...&.....^.|
        ; ; 0x0734 [st2 t1=27 t2=0x0dd4 DEBT]
        DB      026h,0C7h,047h,01Ah,000h,000h,026h,0C7h,047h,018h,038h,00Eh,0C4h,05Eh,006h,08Bh; 0x0734 |&.G...&.G.8..^..|
        DB      046h,00Eh,026h,089h,047h,048h                   ; 0x0744 |F.&.GH|
L74A:
        DB      066h,036h,0FFh,006h,010h,000h,08Bh,056h,008h,08Bh,046h,006h,01Fh,05Dh,04Dh,0CBh; 0x074a |f6.....V..F..]M.|
        ; ; 0x075a +st2 DGROUP
@MenuEntryFromItem$qn13MenuEntryNodet1:
        DB      0B8h                                    ; 0x075a b8
        DB      0FFh,0FFh                           ; 0x075b +st2 -> (57,0x1f74) sPoseFmt3 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x075d |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x0766 9a +st3 (emitted fixup)
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,04Ah    ; 0x076b |f.~..u.jJ|
        call    FAR PTR @FarAlloc$qus                  ; 0x0774 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,04Fh; 0x0779 |....V..F...tO|
        ; ; 0x0786 lcall 27:0x0cc2 @ColorIndex - REVERTED 001-r1 (frame-0 negative, law L8)
L786:
        DB      09Ah,0FFh,0FFh,000h,000h                ; 0x0787 st3 -> (27,0x0cc2) re-filed to the G2 ledger
        DB      066h,098h,066h,050h,06Ah,004h,0C4h,05Eh,00Ah,026h,0FFh ; 0x0791 |.....f.fPj..^.&.|
        DB      077h,046h,026h,0FFh,077h,044h,0FFh,076h,008h,0FFh,076h,006h; 0x0796 |wF&.wD.v..v.|
        call    FAR PTR @EntryBaseCtor$qusususususl    ; 0x07a2 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Eh,0C4h,05Eh,006h                   ; 0x07a7 |....^.|
        ; ; 0x07ad [st2 t1=27 t2=0x0dd4 DEBT]
        DB      026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0DCh,00Dh,0C4h,05Eh,006h; 0x07ad |&.G...&.....^.|
        ; ; 0x07bb [st2 t1=27 t2=0x0dd4 DEBT]
        DB      026h,0C7h,047h,01Ah,000h,000h,026h,0C7h,047h,018h,038h,00Eh,0C4h,05Eh,00Ah,026h; 0x07bb |&.G...&.G.8..^.&|
        DB      08Bh,047h,048h,0C4h,05Eh,006h,026h,089h,047h,048h; 0x07cb |.GH.^.&.GH|
L7D5:
        DB      066h,036h,0FFh,006h,010h,000h,08Bh,056h,008h,08Bh,046h,006h,01Fh,05Dh,04Dh,0CBh; 0x07d5 |f6.....V..F..]M.|
        ; ; 0x07e5 +st2 DGROUP
@MenuEntryDtor$qnvus:
        DB      0B8h                                    ; 0x07e5 b8
        DB      0FFh,0FFh                           ; 0x07e6 +st2 -> (57,0x1f74) sPoseFmt3 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x07e8 |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x07f1 9a +st3 (emitted fixup)
        DB      056h,08Bh,076h,00Ah,066h,036h,0FFh,00Eh,010h,000h,066h,083h,07Eh,006h,000h,074h; 0x07f6 |V.v.f6....f.~..t|
        DB      041h,0C4h,05Eh,006h                             ; 0x0806 |A.^.|
        ; ; 0x080a [st2 t1=27 t2=0x0dd4 DEBT]
        DB      026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,0DCh,00Dh,0C4h,05Eh,006h; 0x080a |&.G...&.....^.|
        ; ; 0x0818 [st2 t1=27 t2=0x0dd4 DEBT]
        DB      026h,0C7h,047h,01Ah,000h,000h,026h,0C7h,047h,018h,038h,00Eh,06Ah,000h,0FFh,076h; 0x0818 |&.G...&.G.8.j..v|
        DB      008h,0FFh,076h,006h                             ; 0x0828 |..v.|
        call    FAR PTR @MenuCleanup9$qnvus            ; 0x082c 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,0F7h,0C6h,001h,000h,074h,00Eh,0FFh,076h,008h,0FFh,076h,006h; 0x0831 |.......t..v..v.|
        call    FAR PTR @FarFree$qnv                   ; 0x0840 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h                                  ; 0x0845 |...|
L848:
        DB      05Eh,01Fh,05Dh,04Dh,0CBh                        ; 0x0848 |^.]M.|
        ; ; 0x084d [st3 t1=8 t2=0x1aad DEBT]
        DB      0FFh,0FFh,000h,000h,087h,020h,0FAh,0FFh,000h,000h,000h,000h,000h,000h,000h,000h; 0x084d |..... ..........|
        DB      000h,000h,0DCh,0FFh,000h,000h,005h,000h,000h,000h,0FFh,0FFh,006h,000h; 0x085d |..............|
        ; ; 0x086b [st5 t1=27 t2=0x084d DEBT]
        DB      005h,000h,000h,000h,0FFh,0FFh                   ; 0x086b |......|
        ; ; 0x0871 +st2 DGROUP
@MenuEntryDup$qnvt1:
        DB      0B8h                                    ; 0x0871 b8
        DB      0FFh,0FFh                           ; 0x0872 +st2 -> (57,0x1f74) sPoseFmt3 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,026h,000h; 0x0874 |EU......&.|
        call    FAR PTR F_CHKSTK@                      ; 0x087e 9a +st3 (emitted fixup)
        ; ; 0x0883 +st2 SELF ->0x047c
        DB      0B8h,0FFh,0FFh                                  ; 0x0883 |...|
        ; ; 0x0886 [st5 t1=27 t2=0x085b DEBT]
        DB      0BBh,0FFh,0FFh                                  ; 0x0886 |...|
        call    FAR PTR ___InitExceptBlocks            ; 0x0889 9a +st3 (emitted fixup)
        DB      066h,083h,07Eh,00Ah,000h,075h,048h,06Ah,04Ah    ; 0x088e |f.~..uHjJ|
        call    FAR PTR @FarAlloc$qus                  ; 0x0897 9a +st3 (emitted fixup)
        DB      083h,0C4h,002h,089h,056h,0FCh,089h,046h,0FAh,00Bh,0C2h,074h,026h,0C7h,046h,0E8h; 0x089c |....V..F...t&.F.|
        DB      00Eh,000h,0FFh,076h,008h,0FFh,076h,006h,0FFh,076h,0FCh,0FFh,076h,0FAh,00Eh,0E8h; 0x08ac |...v..v..v..v...|
        DB      09Ch,0FEh,083h,0C4h,008h,066h,036h,083h,02Eh,010h,000h,00Eh,0C7h,046h,0E8h,006h; 0x08bc |.....f6......F..|
        DB      000h,0EBh,000h                                  ; 0x08cc |...|
L8CF:
        DB      08Bh,056h,0FCh,08Bh,046h,0FAh,089h,056h,0DAh,089h,046h,0D8h,0EBh,008h; 0x08cf |.V..F..V..F...|
L8DD:
        DB      066h,08Bh,046h,00Ah,066h,089h,046h,0D8h         ; 0x08dd |f.F.f.F.|
L8E5:
        DB      0FFh,076h,0DAh,0FFh,076h,0D8h,0FFh,076h,008h,0FFh,076h,006h; 0x08e5 |.v..v..v..v.|
        call    FAR PTR @MenuAssign9$qnvt1             ; 0x08f1 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0C4h,05Eh,006h,026h,08Bh,047h,048h,0C4h,05Eh,0D8h,026h,089h,047h; 0x08f6 |....^.&.GH.^.&.G|
        DB      048h,08Bh,056h,0DAh,08Bh,046h,0D8h,08Bh,05Eh,0DCh,036h,089h,01Eh,014h,000h,08Dh; 0x0906 |H.V..F..^.6.....|
        DB      066h,0FEh,01Fh,05Dh,04Dh,0CBh                   ; 0x0916 |f..]M.|
        ; ; 0x091c [st3 t1=4 t2=0x2908 DEBT]
        DB      0FFh,0FFh,000h,000h,004h,000h                   ; 0x091c |......|
        ; ; 0x0922 [st3 t1=4 t2=0x2908 DEBT]
        DB      0EEh,0FFh,000h,000h,0FFh,0FFh,000h,000h,004h,000h,0DEh,0FFh; 0x0922 |............|
        ; ; 0x092e [st3 t1=4 t2=0x2908 DEBT]
        DB      000h,000h,0FFh,0FFh,000h,000h,004h,000h,0CEh,0FFh,000h,000h; 0x092e |............|
        ; ; 0x093a [st3 t1=4 t2=0x2908 DEBT]
        DB      0FFh,0FFh,000h,000h,004h,000h,0BEh,0FFh,000h,000h,000h,000h; 0x093a |............|
        ; ; 0x0946 [st3 t1=4 t2=0x294a DEBT]
        DB      000h,000h,0FFh,0FFh,000h,000h,094h,000h,006h,000h,000h,000h; 0x0946 |............|
        ; ; 0x0952 [st3 t1=4 t2=0x294a DEBT]
        DB      000h,000h,000h,000h,0FFh,0FFh,000h,000h,0B4h,000h,006h,000h,000h,000h,000h,000h; 0x0952 |................|
        DB      000h,000h,000h,000h,000h,000h,0A0h,0FFh,000h,000h,005h,000h,000h,000h; 0x0962 |..............|
        ; ; 0x0970 [st5 t1=27 t2=0x091c DEBT]
        DB      0FFh,0FFh,006h,000h,005h,000h                   ; 0x0970 |......|
        ; ; 0x0976 [st5 t1=27 t2=0x0948 DEBT]
        DB      010h,000h,0FFh,0FFh,00Eh,000h                   ; 0x0976 |......|
        ; ; 0x097c [st5 t1=27 t2=0x0956 DEBT]
        DB      005h,000h,010h,000h,0FFh,0FFh                   ; 0x097c |......|
        ; ; 0x0982 +st2 DGROUP
@MenuEntryBuild$qnvt1us:
        DB      0B8h                                    ; 0x0982 b8
        DB      0FFh,0FFh                           ; 0x0983 +st2 -> (57,0x1f74) sPoseFmt3 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,062h,000h; 0x0985 |EU......b.|
        call    FAR PTR F_CHKSTK@                      ; 0x098f 9a +st3 (emitted fixup)
        ; ; 0x0994 +st2 SELF ->0x047c
        DB      0B8h,0FFh,0FFh                                  ; 0x0994 |...|
        ; ; 0x0997 [st5 t1=27 t2=0x0964 DEBT]
        DB      0BBh,0FFh,0FFh                                  ; 0x0997 |...|
        call    FAR PTR ___InitExceptBlocks            ; 0x099a 9a +st3 (emitted fixup)
        DB      0C4h,05Eh,00Ah,026h,0FFh,077h,048h,0C4h,05Eh,00Ah,026h,0FFh,077h,046h,026h,0FFh; 0x099f |.^.&.wH.^.&.wF&.|
        DB      077h,044h                                       ; 0x09af |wD|
        call    FAR PTR @EntryBoundedGet$qlus          ; 0x09b1 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,089h,056h,09Eh,089h,046h,09Ch,0C7h,046h,0ACh,006h,000h,08Bh,046h; 0x09b6 |....V..F..F....F|
        DB      00Ah,005h,02Ch,000h,0FFh,076h,00Ch,050h,016h,08Bh,046h,09Ch,005h,00Eh,000h,0FFh; 0x09c6 |..,..v.P..F.....|
        DB      076h,09Eh,050h,016h,01Eh,068h,074h,01Fh,016h,0C4h,05Eh,00Ah,026h,08Bh,047h,044h; 0x09d6 |v.P..ht...^.&.GD|
        DB      005h,019h,000h,026h,0FFh,077h,046h,050h,08Bh,046h,00Ah,005h,01Ch,000h,0FFh,076h; 0x09e6 |...&.wFP.F.....v|
        DB      00Ch,050h,016h,08Dh,046h,0EEh,050h,00Eh,0E8h,0C3h,0FAh,083h,0C4h,00Ch,08Dh,046h; 0x09f6 |.P..F.P........F|
        DB      0EEh,050h,016h,08Dh,046h,0DEh,050h,00Eh,0E8h,044h,0FCh,083h,0C4h,00Ch,08Dh,046h; 0x0a06 |.P..F.P..D.....F|
        DB      0DEh,050h,016h,08Dh,046h,0CEh,050h,00Eh,0E8h,0A3h,0FAh,083h,0C4h,00Ch,08Dh,046h; 0x0a16 |.P..F.P........F|
        DB      0CEh,050h,016h,08Dh,046h,0BEh,050h,00Eh,0E8h,093h,0FAh,083h,0C4h,00Ch,06Ah,002h; 0x0a26 |.P..F.P.......j.|
        DB      016h,08Dh,046h,0CEh,050h                        ; 0x0a36 |..F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x0a3b 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,06Ah,002h,016h,08Dh,046h,0DEh,050h; 0x0a40 |...j...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x0a4a 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,06Ah,002h,016h,08Dh,046h,0EEh,050h; 0x0a4f |...j...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x0a59 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,0C7h,046h,0ACh,00Eh,000h,016h,08Dh,046h,0BEh,050h,0FFh,076h,008h; 0x0a5e |....F.....F.P.v.|
        DB      0FFh,076h,006h                                  ; 0x0a6e |.v.|
        call    FAR PTR @EntryInit10$qnvt1             ; 0x0a71 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,08Bh,056h,008h,08Bh,046h,006h,0C7h,046h,0ACh,016h,000h,052h,050h; 0x0a76 |....V..F..F...RP|
        DB      06Ah,002h,016h,08Dh,046h,0BEh,050h              ; 0x0a86 |j...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x0a8d 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,0C7h,046h,0ACh,00Eh,000h,083h,046h,0BAh,004h,083h,056h,0BCh,000h; 0x0a92 |....F....F...V..|
        DB      08Bh,046h,0A0h,036h,0A3h,014h,000h,058h,05Ah,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x0aa2 |.F.6...XZ.f..]M.|
        ; ; 0x0ab2 [st3 t1=4 t2=0x2908 DEBT]
        DB      0FFh,0FFh,000h,000h,004h,000h,0EEh,0FFh,000h,000h,000h,000h; 0x0ab2 |............|
        ; ; 0x0abe [st3 t1=4 t2=0x294a DEBT]
        DB      000h,000h,0FFh,0FFh,000h,000h,094h,000h,006h,000h,000h,000h; 0x0abe |............|
        ; ; 0x0aca [st3 t1=4 t2=0x294a DEBT]
        DB      000h,000h,000h,000h,0FFh,0FFh,000h,000h,0B4h,000h,006h,000h,000h,000h,000h,000h; 0x0aca |................|
        DB      000h,000h,000h,000h,000h,000h,0D0h,0FFh,000h,000h,005h,000h,000h,000h; 0x0ada |..............|
        ; ; 0x0ae8 [st5 t1=27 t2=0x0ab2 DEBT]
        DB      0FFh,0FFh,006h,000h,005h,000h                   ; 0x0ae8 |......|
        ; ; 0x0aee [st5 t1=27 t2=0x0ac0 DEBT]
        DB      004h,000h,0FFh,0FFh,00Eh,000h                   ; 0x0aee |......|
        ; ; 0x0af4 [st5 t1=27 t2=0x0ace DEBT]
        DB      005h,000h,004h,000h,0FFh,0FFh                   ; 0x0af4 |......|
        ; ; 0x0afa +st2 DGROUP
@MenuEntryFormat$qnvt1:
        DB      0B8h                                    ; 0x0afa b8
        DB      0FFh,0FFh                           ; 0x0afb +st2 -> (57,0x1f74) sPoseFmt3 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,0B2h,000h; 0x0afd |EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x0b07 9a +st3 (emitted fixup)
        ; ; 0x0b0c +st2 SELF ->0x047c
        DB      0B8h,0FFh,0FFh                                  ; 0x0b0c |...|
        ; ; 0x0b0f [st5 t1=27 t2=0x0adc DEBT]
        DB      0BBh,0FFh,0FFh                                  ; 0x0b0f |...|
        call    FAR PTR ___InitExceptBlocks            ; 0x0b12 9a +st3 (emitted fixup)
        DB      0C4h,05Eh,00Ah,026h,0FFh,077h,048h,0C4h,05Eh,00Ah,026h,0C4h,05Fh,044h,026h,0FFh; 0x0b17 |.^.&.wH.^.&._D&.|
        DB      077h,015h,06Ah,004h,01Eh,068h,076h,01Fh,016h,08Dh,086h,04Ch,0FFh,050h; 0x0b27 |w.j..hv....L.P|
        ; ; 0x0b35 [st3 t1=1 t2=0x2bdf DEBT]
        DB      09Ah,0FFh,0FFh,000h,000h,083h,0C4h,00Eh,089h,046h,0CEh,083h,07Eh,0CEh,0FFh,075h; 0x0b35 |.........F..~..u|
        DB      032h,066h,06Ah,000h,06Ah,000h,06Ah,000h,06Ah,005h; 0x0b45 |2fj.j.j.j.|
        ; ; 0x0b4f [st2 t1=8 t2=0x1bf3 DEBT]
        DB      068h,000h,000h                                  ; 0x0b4f |h..|
        ; ; 0x0b52 [st5 t1=8 t2=0x1bf3 DEBT]
        DB      068h,0FFh,0FFh,066h,06Ah,000h,016h,08Dh,046h,0CCh,050h; 0x0b52 |h..fj...F.P|
        ; ; 0x0b5d [st3 t1=54 t2=0x0f2e DEBT]
        DB      09Ah,0FFh,0FFh,000h,000h,083h,0C4h,004h,08Dh,046h,0CCh,016h,050h; 0x0b5d |.........F..P|
        ; ; 0x0b6a [st2 t1=8 t2=0x1bbf DEBT]
        DB      068h,000h,000h,068h,0BFh,01Bh                   ; 0x0b6a |h..h..|
        ; ; 0x0b70 [st3 t1=55 t2=0x18c9] - CONVERTED fixpar2 (cross-seg CALL form)
        CALL    FAR PTR @Op55_18c9$qnv                  ; 0x0b71 9a +st3 -> (55,0x18c9) EMITTED (fixpar2; cross-seg)
        DB      083h,0C4h,01Ah                          ; 0x0b76 |........|
LB78:
        DB      0C7h,046h,0DCh,006h,000h,016h,08Dh,086h,04Ch,0FFh,050h,016h,08Dh,046h,0EEh,050h; 0x0b78 |.F......L.P..F.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x0b88 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0C7h,046h,0DCh,00Eh,000h,016h,08Dh,046h,0EEh,050h,0FFh,076h,008h; 0x0b8d |....F.....F.P.v.|
        DB      0FFh,076h,006h                                  ; 0x0b9d |.v.|
        call    FAR PTR @EntryInit10$qnvt1             ; 0x0ba0 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,08Bh,056h,008h,08Bh,046h,006h,0C7h,046h,0DCh,016h,000h,052h,050h; 0x0ba5 |....V..F..F...RP|
        DB      06Ah,002h,016h,08Dh,046h,0EEh,050h              ; 0x0bb5 |j...F.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x0bbc 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,0C7h,046h,0DCh,00Eh,000h,083h,046h,0EAh,004h,083h,056h,0ECh,000h; 0x0bc1 |....F....F...V..|
        DB      08Bh,046h,0D0h,036h,0A3h,014h,000h,058h,05Ah,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh; 0x0bd1 |.F.6...XZ.f..]M.|
        ; ; 0x0be1 +st2 DGROUP
@MenuEntryUnlink$qn13MENUENTRYNODE:
        DB      0B8h                                    ; 0x0be1 b8
        DB      0FFh,0FFh                           ; 0x0be2 +st2 -> (57,0x1f74) sPoseFmt3 REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0be4 |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x0bed 9a +st3 (emitted fixup)
        DB      0C4h,05Eh,006h,026h,0FFh,077h,048h,0C4h,05Eh,006h,026h,0FFh,077h,046h,026h,0FFh; 0x0bf2 |.^.&.wH.^.&.wF&.|
        DB      077h,044h,0FFh,036h,052h,04Fh,0FFh,036h,050h,04Fh; 0x0c02 |wD.6RO.6PO|
        call    FAR PTR @PopupRemove45$qnvlus          ; 0x0c0c 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ah,01Fh,05Dh,04Dh,0CBh              ; 0x0c11 |....]M.|

        SEG27   ENDS
        END
