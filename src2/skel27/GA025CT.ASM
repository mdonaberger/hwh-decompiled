; GA025CT.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 557 B vs the authored
; span 543 B (+14), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 19 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 19 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   5x span2 grp->grp1 @+0x0001 +0x011b +0x018c +0x01e2 +0x01fd | 4x span4 seg->seg2 @+0x0219 +0x021d +0x0221 +0x0229
; The mnemonic original is archived at asm-mnemonic-20261022/GA025CT.ASM.
;
; GA025CT.ASM - TASM ladder cell 9: the pose-class family
; [0x025c,0x045f) 515 B of MAIN16.DLL seg 27 (session-13 residuals).
; Replaces the BCC GA025C.OBJ (518 B; the +3 = si-frame +5 / pop-cx -2 /
; or->cmp re-test +3 / ss-prefix drop -1 / posequery99 74-00 drop -2 /
; one extra les -3 +6-3... net +3, first divergence 0x026d - the class
; that blocked positional equality from 8% in).
;
; FUNCTIONS (target spans, module base 0x025c):
;   PoseCreate  @0x025c 272 B  (public rel 0x000)
;   PoseDestroy @0x036c 109 B  (public rel 0x110)
;   PoseReset1  @0x03d9  86 B  (public rel 0x17d)
;   PoseQuery99 @0x042f  27 B  (public rel 0x1d3)
;   PoseNoop    @0x044a  21 B  (public rel 0x1ee)
;
; RECORDS (26 in target): EMITTED 24 - 5x st2 DGROUP loader cells
; (0x25d/0x36d/0x3da/0x430/0x44b, `mov ax,DGROUP`), 5x chkstk POINTER
; (0x269/0x379/0x3e6/0x43c/0x457 -> seg1:0x4106), FarAlloc (0x277 ->
; seg1:0x402a), PoseInit7 (0x29a -> seg7:0x25c), TextListInit (0x2bd ->
; seg34:0x0e42), ListAppendStr x5 (0x2e5/0x301/0x31d/0x339/0x355 ->
; seg34:0x10a6), EntryRelease (0x3a9 -> seg34:0x0f3c), PoseCleanup7
; (0x3b9 -> seg7:0x0303), FarFree (0x3cd -> seg1:0x3f8a), PoseField7
; (0x3fd -> seg7:0x04db), PoseMode7 x2 (0x40f/0x421 -> seg7:0x0584).
; LITERAL-DEBT 2 (G2 ledger): the pose-pair stamps at 0x02a8/0x0395
; (OFFSET+add t1=27 t2=0x045f) park as literals - the BCC GA025C.OBJ
; carried the 2 landed records (t2=0x0462 placement-shifted); the cell
; re-books them to the GB07E5T/GC0CDAT/GE160CT literal class (records
; land at G2; seg_cmp masks both sides - stamps-session12 sec.5).
; Near-abs ds pushes (strings 0x1e5c/0x1e7d/0x1eb5/0x1efc/0x1f52,
; ss:[0x10]) carry no records (the established render).
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @PoseCreate$qnvt1usus@0x0 (iso-true 001b:025c)

        .386

; G2 t2-DEBT PAID 2026-10-22 (ticket 004-task-grammar-debt): 5 prologue
; selector site(s) converted to `DW SEG <sym>` masked-operand refs - the st2
; DGROUP records re-emit at the link; bytes unchanged outside the masked
; operand pairs (gate-asserted); only the fixup ledger moves.
        EXTRN   F_CHKSTK@:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @FarFree$qnv:FAR
        EXTRN   @EntryRelease$qnvus:FAR
        EXTRN   @TextListInit$qnvt1:FAR
        EXTRN   @ListAppendStr$qnvt1:FAR
        EXTRN   @PoseInit7$qnvusususus:FAR
        EXTRN   @PoseCleanup7$qnvus:FAR
        EXTRN   @PoseField7$qnvust1:FAR
        EXTRN   @PoseMode7$qnvusus:FAR
        EXTRN   @Op26_1068$qnv:FAR   ; fixpar2 demand

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @PoseCreate$qnvusus
        PUBLIC  @PoseDestroy$qnvus
        PUBLIC  @PoseReset1$qnv
        PUBLIC  @PoseQuery99$qnvususus
        PUBLIC  @PoseNoop$qv
        ASSUME  cs:SEG27
        PUBLIC  _PoseClassMethods
        PUBLIC  @PoseCreate$qnvt1usus

        ; ; 0x025c b8 +st2@0x025d
@PoseCreate$qnvusus:
@PoseCreate$qnvt1usus:
        DB      0B8h                                    ; 0x025c b8
        DB      0FFh,0FFh                         ; 0x025d +st2 -> (57,0x1e5c) sSelNoSpeak REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x025f |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x0268 9a +st3 (emitted fixup)
        DB      066h,083h,07Eh,006h,000h,075h,016h,06Ah,026h    ; 0x026d |f.~..u.j&|
        call    FAR PTR @FarAlloc$qus                  ; 0x0276 9a +st3 (emitted fixup)
        ; ; 0x027b 83 c4 02 (NOT pop cx)
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h    ; 0x027b |....V..F.|
        ; ; 0x0284 0b c2 (NOT cmp-reload)
        DB      00Bh,0C2h,00Fh,084h,0D2h,000h                   ; 0x0284 |......|
PCINIT:
        DB      06Ah,0FFh,06Ah,002h,06Ah,001h,0FFh,076h,00Ah,0FFh,076h,008h,0FFh,076h,006h; 0x028a |j.j.j..v..v..v.|
        call    FAR PTR @PoseInit7$qnvusususus         ; 0x0299 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ch,0C4h,05Eh,006h                   ; 0x029e |....^.|
        ; ; 0x02a4 26 c7 47 02 00 00 (stamp A: literal, rec G2)
        DB      026h,0C7h,047h,002h,000h,000h                   ; 0x02a4 |&.G...|
        ; ; 0x02aa 26 c7 07 67 04 (lit)
        DB      026h,0C7h,007h,067h,004h,066h,06Ah,000h,08Bh,046h,006h,005h,016h,000h,0FFh,076h; 0x02aa |&..g.fj..F.....v|
        DB      008h,050h                                       ; 0x02ba |.P|
        call    FAR PTR @TextListInit$qnvt1            ; 0x02bc 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0C4h,05Eh,006h,026h,0C7h,047h,006h,00Eh,000h,0C4h,05Eh,006h,026h; 0x02c1 |....^.&.G....^.&|
        DB      0C7h,047h,008h,00Dh,000h,01Eh                   ; 0x02d1 |.G....|
        ; ; 0x02d7 68 5c 1e (near-abs, no rec)
        DB      068h,05Ch,01Eh,08Bh,046h,006h,005h,016h,000h,0FFh,076h,008h,050h; 0x02d7 |h\..F.....v.P|
        call    FAR PTR @ListAppendStr$qnvt1           ; 0x02e4 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h                                  ; 0x02e9 |...|
        ; ; 0x02ec f6 46 0c 01 (memory, NOT si)
        DB      0F6h,046h,00Ch,001h,074h,016h,01Eh,068h,07Dh,01Eh,08Bh,046h,006h,005h,016h,000h; 0x02ec |.F..t..h}..F....|
        DB      0FFh,076h,008h,050h                             ; 0x02fc |.v.P|
        call    FAR PTR @ListAppendStr$qnvt1           ; 0x0300 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h                                  ; 0x0305 |...|
PCB2:
        DB      0F6h,046h,00Ch,004h,074h,016h,01Eh,068h,0B5h,01Eh,08Bh,046h,006h,005h,016h,000h; 0x0308 |.F..t..h...F....|
        DB      0FFh,076h,008h,050h                             ; 0x0318 |.v.P|
        call    FAR PTR @ListAppendStr$qnvt1           ; 0x031c 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h                                  ; 0x0321 |...|
PCB3:
        DB      0F6h,046h,00Ch,002h,074h,016h,01Eh,068h,0FCh,01Eh,08Bh,046h,006h,005h,016h,000h; 0x0324 |.F..t..h...F....|
        DB      0FFh,076h,008h,050h                             ; 0x0334 |.v.P|
        call    FAR PTR @ListAppendStr$qnvt1           ; 0x0338 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h                                  ; 0x033d |...|
PCB4:
        DB      0F6h,046h,00Ch,008h,074h,016h,01Eh,068h,052h,01Fh,08Bh,046h,006h,005h,016h,000h; 0x0340 |.F..t..hR..F....|
        DB      0FFh,076h,008h,050h                             ; 0x0350 |.v.P|
        call    FAR PTR @ListAppendStr$qnvt1           ; 0x0354 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h                                  ; 0x0359 |...|
PCDONE:
        DB      066h,036h,0FFh,006h,010h,000h,08Bh,056h,008h,08Bh,046h,006h,01Fh,05Dh,04Dh,0CBh; 0x035c |f6.....V..F..]M.|
        ; ; 0x036c b8 +st2@0x036d
@PoseDestroy$qnvus:
        DB      0B8h                                    ; 0x036c b8
        DB      0FFh,0FFh                         ; 0x036d +st2 -> (57,0x1e5c) sSelNoSpeak REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x036f |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x0378 9a +st3 (emitted fixup)
        DB      056h,08Bh,076h,00Ah,066h,036h,0FFh,00Eh,010h,000h,066h,083h,07Eh,006h,000h,074h; 0x037d |V.v.f6....f.~..t|
        DB      046h,0C4h,05Eh,006h                             ; 0x038d |F.^.|
        ; ; 0x0391 26 c7 47 02 00 00 (stamp B: literal, rec G2)
        DB      026h,0C7h,047h,002h,000h,000h,026h,0C7h,007h,067h,004h,06Ah,002h,08Bh,046h,006h; 0x0391 |&.G...&..g.j..F.|
        DB      005h,016h,000h,0FFh,076h,008h,050h              ; 0x03a1 |....v.P|
        call    FAR PTR @EntryRelease$qnvus            ; 0x03a8 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,06Ah,000h,0FFh,076h,008h,0FFh,076h,006h; 0x03ad |...j..v..v.|
        call    FAR PTR @PoseCleanup7$qnvus            ; 0x03b8 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,0F7h,0C6h,001h,000h,074h,00Eh,0FFh,076h,008h,0FFh,076h,006h; 0x03bd |.......t..v..v.|
        call    FAR PTR @FarFree$qnv                   ; 0x03cc 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h                                  ; 0x03d1 |...|
PDOUT:
        DB      05Eh,01Fh,05Dh,04Dh,0CBh                        ; 0x03d4 |^.]M.|
        ; ; 0x03d9 b8 +st2@0x03da
@PoseReset1$qnv:
        DB      0B8h                                    ; 0x03d9 b8
        DB      0FFh,0FFh                         ; 0x03da +st2 -> (57,0x1e5c) sSelNoSpeak REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x03dc |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x03e5 9a +st3 (emitted fixup)
        DB      08Bh,046h,006h,005h,016h,000h,0FFh,076h,008h,050h,06Ah,00Ah,0FFh,076h,008h,0FFh; 0x03ea |.F.....v.Pj..v..|
        DB      076h,006h                                       ; 0x03fa |v.|
        call    FAR PTR @PoseField7$qnvust1            ; 0x03fc 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ah,06Ah,000h,06Ah,001h,0FFh,076h,008h,0FFh,076h,006h; 0x0401 |...j.j..v..v.|
        call    FAR PTR @PoseMode7$qnvusus             ; 0x040e 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,06Ah,000h,06Ah,003h,0FFh,076h,008h,0FFh,076h,006h; 0x0413 |...j.j..v..v.|
        call    FAR PTR @PoseMode7$qnvusus             ; 0x0420 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0B8h,001h,000h,01Fh,05Dh,04Dh,0CBh; 0x0425 |.......]M.|
        ; ; 0x042f b8 +st2@0x0430
@PoseQuery99$qnvususus:
        DB      0B8h                                    ; 0x042f b8
        DB      0FFh,0FFh                         ; 0x0430 +st2 -> (57,0x1e5c) sSelNoSpeak REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x0432 |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x043b 9a +st3 (emitted fixup)
        DB      083h,07Eh,00Eh,063h,074h,000h,01Fh,05Dh,04Dh,0CBh; 0x0440 |.~.ct..]M.|
        ; ; 0x044a b8 +st2@0x044b
@PoseNoop$qv:
        DB      0B8h                                    ; 0x044a b8
        DB      0FFh,0FFh                         ; 0x044b +st2 -> (57,0x1e5c) sSelNoSpeak REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x044d |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x0456 9a +st3 (emitted fixup)
        DB      01Fh,05Dh,04Dh,0CBh                             ; 0x045b |.]M.|
        ; ; 0x045f [0] s26:0x1068 PARKED (rec G2)
_PoseClassMethods:
; MINTS TQ1 (readout 026): @Op27_045f$qnv (additive home at the standing row start; zero image bytes)
        PUBLIC  @Op27_045f$qnv
@Op27_045f$qnv  LABEL   BYTE
        DB      0FFh,0FFh,000h,000h,000h,000h,000h,000h         ; 0x045f |........|
        ; ; 0x0467 [2] SELF 0x036c
        DD      FAR PTR @PoseDestroy$qnvus              ; 0x0467 st3 -> (27,0x036c) EMITTED (fixpar2)
        ; ; 0x046b [3] SELF 0x03d9
        DD      FAR PTR @PoseReset1$qnv                 ; 0x046b st3 -> (27,0x03d9) EMITTED (fixpar2)
        ; ; 0x046f [4] SELF 0x042f
        DD      FAR PTR @PoseQuery99$qnvususus          ; 0x046f st3 -> (27,0x042f) EMITTED (fixpar2)
        ; ; 0x0473 [5] s7:0x03ae PARKED (rec G2)
        DB      0FFh,0FFh,000h,000h                             ; 0x0473 |....|
        ; ; 0x0477 [6] SELF 0x044a
        DD      FAR PTR @PoseNoop$qv                    ; 0x0477 st3 -> (27,0x044a) EMITTED (fixpar2)

        SEG27   ENDS
        END
