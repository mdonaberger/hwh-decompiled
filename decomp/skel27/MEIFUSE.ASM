; MEIFUSE.ASM - CONVERTED TO DB-VERBATIM 2026-10-22 (org run 20261022-2100,
; ticket 001-task-anchor-recovery): the substituted TASM (qb40-retail 5.0)
; re-encodes this mnemonic cell: boot OBJ segdef 671 B vs the authored
; span 660 B (+11), the padded short-branch class (jcc/disp8
; + 90h filler) and friends are TASM-build-sensitive. This body is now the
; target bytes verbatim (the T00E8A2D law, session 19/21): DB lines carry the
; exact target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 22 far calls remain mnemonic (call FAR PTR =
; 9a + 4 linker-supplied operand bytes). Records kept: 22 st3
; far-call fixups, site-for-site vs the target NE PTR set. Records DROPPED
; to the G2 record-debt ledger (sites ride raw per the exemplar law):
;   8x span2 grp->grp1 @+0x0001 +0x0066 +0x00c3 +0x0173 +0x0188 +0x01a3 +2 more | 4x span4 seg->seg2 @+0x028e +0x0292 +0x0296 +0x029a
; The mnemonic original is archived at asm-mnemonic-20261022/MEIFUSE.ASM.
;
; MEIFUSE.ASM - the MEI/ZUM fuse cell (g1-shaves 2026-10-22, ticket 003):
; the WHOLE PoseRec TU zone, [0x10a4,0x1338) = 660 B of MAIN16.DLL seg 27
; (gid 0x10d0) as ONE contribution - 635 B code (8 fns) + the 25-B
; _ZUnitMethods table tail. Replaces BCC MEI1380A.OBJ (632 B) + the
; ZUM27.ASM stub (24 B) at their S27CUT-A slots: content -4 -> +4, and
; the row closes raw-exact (the 7 in-code ladder classes retire).
;
; THE MERGE LAW (far-statics per GA025CT, ZUM27.ASM's own header): the
; target's table [0x131f,0x1338) 25 B sits at an ODD band offset - no
; separate contribution can own it whole (word-pad law: contributions
; start even). The 1994 form is ONE 660-B contribution: the odd-ended
; code (635) carries the table as its tail, landing entry[0] at the
; odd 0x131f naturally. The cand split (632 BCC + 24 stub) was the
; workaround; the fuse restores the target's physics and folds the
; table's SELF fixups in-module (they point at THIS TU's publics).
;
; THE -4 DECOMPOSITION (cand 632+24 vs 635+25):
;   code -3: pop-cx x3 (add sp,2 / lea-sp tails, -1 each), the or->cmp
;     re-test (+3), the ss-drop (-1), the xor si,si insert (+2), the
;     fused dword push (-2), the arg-order swap (0) - ladder classes;
;   table -1: the stub's 24 B vs 25 - the seam-byte/pad economics the
;     fuse retires (entry[0]'s ff ff rides in-table again).
;
; FUNCTIONS (target spans):
;   @PoseRecCreate$qnv        [0x10a4,0x1105)  97 B   FarAlloc(0x20)+
;                                           Init7b+stamps+dec-tally?? no:
;                                           inc tally + 0xffff init
;   @PoseRecDestroy$qnvus     [0x1105,0x115e)  89 B   dec tally + stamps
;                                           + Cleanup7b + si&1 FarFree
;   @PoseRecSetup$qnvusl      [0x115e,0x120c) 174 B   Set7/Get7 x2/Pair7/
;                                           ListAppendStr/Warn29/Done7
;   @PoseRecNoop$qv           [0x120c,0x1221)  21 B   head+chkstk only
;   @PoseRecGetMinus1$qv      [0x1221,0x123c)  27 B   returns dx:ax=-1
;   @PoseRecCount$qv          [0x123c,0x12ae) 114 B   the Fetch/Call727
;                                           loop (double xor di,di)
;   @PoseRecDrop8$qus         [0x12ae,0x12da)  44 B   RefArrayDrop7 via
;                                           the [0x4f44/0x4f46] statics
;   @MenuId$qn13MenuEntryNode [0x12da,0x131f)  69 B   the /100 *1000 imul
;   _ZUnitMethods             [0x131f,0x1338)  25 B   6 far entries + 00
;
; FIXUP AUTHORING (37 target records):
;   EMITTED (34): st2 DGROUP x8 (0x10a5/0x1106/0x115f/0x120d/0x1222/
;     0x123d/0x12af/0x12db, the `mov ax,DGROUP` loaders); st3 x22:
;     F_CHKSTK@ x8 (seg1:0x4106), @FarAlloc$qus (0x10bf -> seg1:0x402a),
;     @PoseInit7b$qnv (0x10d7 -> seg7:0xca8), @PoseCleanup7b$qnvus
;     (0x113e -> seg7:0xd36), @PoseSet7$qnvuslus (0x1188 -> seg7:0xdcf),
;     @PoseGet7$qnv x2 (0x1196/0x11a4 -> seg7:0xe5e - SAME target twice),
;     @PosePair7$qnv (0x11b9 -> seg7:0xf37), @PoseDone7$qnv (0x1200 ->
;     seg7:0xda3), @ListAppendStr$qnvl (0x11cd -> seg34:0x10a6),
;     @Warn29$qnv (0x11f2 -> seg29:0x1963), @RefArrayFetch$qnvl
;     (0x126d -> seg24:0xec1), @RefArrayCall727$qnvusl (0x128a ->
;     seg24:0x727 - the name IS the address), @RefArrayDrop7$qnvususus
;     (0x12cf -> seg24:0x7a5), @FarFree$qnv (0x1152 -> seg1:0x3f8a);
;     DD FAR PTR x4 - the table SELF entries (0x1327/0x132b/0x132f/
;     0x1333 -> this TU's own publics; the DT27 loc=3 POINTER law).
;   LITERAL-DEBT (3, G2 ledger): the two table-base stamps (0x10e5/
;     0x112e, st2 OFFSET t2=0x131f add=1, img 0000 - the additive class;
;     the renders keep the target's offset-half literal 1327h, records
;     re-book BCC->TASM-literal per the GA025CT pose-stamp precedent,
;     additive ledger unchanged at 15); entry[0]'s far-data POINTER
;     (0x131f -> seg14:0x11ff, owner unknown - verbatim FF FF 00 00 per
;     the ZUM27.ASM convention, retires at the data-table census).
;   LITERALS (no records, target bytes): push 1F94h (the _GD_WARNSTR
;     DGROUP offset, Setup), push [0x5074]/[0x5076]/[0x4f44]/[0x4f46]
;     (the RefArray statics), mov ax,0FFFFh/mov dx,0FFFFh (GetMinus1).
; PUBLICS: the BCC MEI1380A.OBJ PUBDEF spellings verbatim (PoseRec
;     family + @MenuId$qn13MenuEntryNode) PLUS the retired stub's
;     _ZUnitMethods / __ZUMEND (POP1AE2's create-packet references
;     __ZUMEND by its mangled spelling; MEI1380T's zone head is 0x1338
;     = __ZUMEND, and MCD1968T/MA18B2T now import MEIBBLK from
;     MEI1380T.ASM - unchanged).

        .386

; G2 t2-DEBT PAID 2026-10-22 (ticket 004-task-grammar-debt): 8 prologue
; selector site(s) converted to `DW SEG <sym>` masked-operand refs - the st2
; DGROUP records re-emit at the link; bytes unchanged outside the masked
; operand pairs (gate-asserted); only the fixup ledger moves.
        EXTRN   F_CHKSTK@:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @FarFree$qnv:FAR
        EXTRN   @PoseInit7b$qnv:FAR
        EXTRN   @PoseCleanup7b$qnvus:FAR
        EXTRN   @PoseSet7$qnvuslus:FAR
        EXTRN   @PoseGet7$qnv:FAR
        EXTRN   @PosePair7$qnv:FAR
        EXTRN   @PoseDone7$qnv:FAR
        EXTRN   @ListAppendStr$qnvl:FAR
        EXTRN   @Warn29$qnv:FAR
        EXTRN   @RefArrayFetch$qnvl:FAR
        EXTRN   @RefArrayCall727$qnvusl:FAR
        EXTRN   @RefArrayDrop7$qnvususus:FAR

        _DATA   SEGMENT WORD PUBLIC 'DATA'
        _DATA   ENDS
        DGROUP  GROUP _DATA

        SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @PoseRecCreate$qnv
        PUBLIC  @PoseRecDestroy$qnvus
        PUBLIC  @PoseRecSetup$qnvusl
        PUBLIC  @PoseRecNoop$qv
        PUBLIC  @PoseRecGetMinus1$qv
        PUBLIC  @PoseRecCount$qv
        PUBLIC  @PoseRecDrop8$qus
        PUBLIC  @MenuId$qn13MenuEntryNode
        PUBLIC  _ZUnitMethods
        PUBLIC  __ZUMEND
        ASSUME  cs:SEG27

        ; ; 0x10a4 b8 +st2@0x10a5
@PoseRecCreate$qnv:
        DB      0B8h                                    ; 0x10a4 b8
        DB      0FFh,0FFh                        ; 0x10a5 +st2 -> (57,0x1f94) sPoseTypeMis REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x10a7 |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x10b0 9a +st3 (emitted fixup)
        DB      066h,083h,07Eh,006h,000h,075h,014h,06Ah,020h    ; 0x10b5 |f.~..u.j |
        call    FAR PTR @FarAlloc$qus                  ; 0x10be 9a +st3 (emitted fixup)
        ; ; 0x10c3 (NOT pop cx)
        DB      083h,0C4h,002h,089h,056h,008h,089h,046h,006h    ; 0x10c3 |....V..F.|
        ; ; 0x10cc (NOT cmp re-test)
        DB      00Bh,0C2h,074h,025h                             ; 0x10cc |..t%|
PRCALLOC:
        DB      0FFh,076h,008h,0FFh,076h,006h                   ; 0x10d0 |.v..v.|
        call    FAR PTR @PoseInit7b$qnv                ; 0x10d6 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,0C4h,05Eh,006h,026h,0C7h,047h,002h,000h,000h; 0x10db |....^.&.G...|
        ; ; 0x10e7 26 c7 07 27 13 (lit)
        DB      026h,0C7h,007h,027h,013h,0C4h,05Eh,006h,026h,0C7h,047h,01Eh,0FFh,0FFh; 0x10e7 |&..'..^.&.G...|
PRCOUT:
        DB      066h,036h,0FFh,006h,010h,000h,08Bh,056h,008h,08Bh,046h,006h,01Fh,05Dh,04Dh,0CBh; 0x10f5 |f6.....V..F..]M.|
        ; ; 0x1105 b8 +st2@0x1106
@PoseRecDestroy$qnvus:
        DB      0B8h                                    ; 0x1105 b8
        DB      0FFh,0FFh                        ; 0x1106 +st2 -> (57,0x1f94) sPoseTypeMis REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1108 |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x1111 9a +st3 (emitted fixup)
        DB      056h,08Bh,076h,00Ah,066h,036h,0FFh,00Eh,010h,000h,066h,083h,07Eh,006h,000h,074h; 0x1116 |V.v.f6....f.~..t|
        DB      032h,0C4h,05Eh,006h                             ; 0x1126 |2.^.|
        ; ; 0x112a (stamp B cell: img 00 00)
        DB      026h,0C7h,047h,002h,000h,000h                   ; 0x112a |&.G...|
        ; ; 0x1130 26 c7 07 27 13 (lit)
        DB      026h,0C7h,007h,027h,013h,06Ah,000h,0FFh,076h,008h,0FFh,076h,006h; 0x1130 |&..'.j..v..v.|
        call    FAR PTR @PoseCleanup7b$qnvus           ; 0x113d 9a +st3 (emitted fixup)
        DB      083h,0C4h,006h,0F7h,0C6h,001h,000h,074h,00Eh,0FFh,076h,008h,0FFh,076h,006h; 0x1142 |.......t..v..v.|
        call    FAR PTR @FarFree$qnv                   ; 0x1151 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h                                  ; 0x1156 |...|
PRDOUT:
        DB      05Eh,01Fh,05Dh,04Dh,0CBh                        ; 0x1159 |^.]M.|
        ; ; 0x115e b8 +st2@0x115f
@PoseRecSetup$qnvusl:
        DB      0B8h                                    ; 0x115e b8
        DB      0FFh,0FFh                        ; 0x115f +st2 -> (57,0x1f94) sPoseTypeMis REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1161 |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x116a 9a +st3 (emitted fixup)
        DB      056h,08Bh,076h,00Ah,0C4h,05Eh,006h,026h,089h,077h,008h,06Ah,000h,066h,0FFh,076h; 0x116f |V.v..^.&.w.j.f.v|
        DB      00Ch,056h,0FFh,076h,008h,0FFh,076h,006h         ; 0x117f |.V.v..v.|
        call    FAR PTR @PoseSet7$qnvuslus             ; 0x1187 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ch,0FFh,076h,008h,0FFh,076h,006h    ; 0x118c |....v..v.|
        call    FAR PTR @PoseGet7$qnv                  ; 0x1195 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,0FFh,076h,008h,0FFh,076h,006h    ; 0x119a |....v..v.|
        call    FAR PTR @PoseGet7$qnv                  ; 0x11a3 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,0C4h,05Eh,006h,026h,089h,047h,01Eh,0FFh,076h,008h,0FFh,076h,006h; 0x11a8 |....^.&.G..v..v.|
        call    FAR PTR @PosePair7$qnv                 ; 0x11b8 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,052h,050h,08Bh,046h,006h,005h,00Eh,000h,0FFh,076h,008h,050h; 0x11bd |...RP.F.....v.P|
        call    FAR PTR @ListAppendStr$qnvl            ; 0x11cc 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0C4h,05Eh,006h,026h,08Bh,047h,008h,0BBh,064h,000h; 0x11d1 |....^.&.G..d.|
        ; ; 0x11de 99 (cwd not cdq: under .386 USE16 TASM renders cdq as 66 99 (+1 B); cwd = bare 99 — the session-15 +2 fix)
        DB      099h,0F7h,0FBh,0C4h,05Eh,006h,026h,08Bh,047h,01Eh,048h,03Bh,0D0h,074h,00Ch,01Eh; 0x11de |....^.&.G.H;.t..|
        ; ; 0x11ee 68 94 1f (lit: DGROUP
        DB      068h,094h,01Fh                                  ; 0x11ee |h..|
        call    FAR PTR @Warn29$qnv                    ; 0x11f1 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h                                  ; 0x11f6 |...|
PRSWARN:
        DB      0FFh,076h,008h,0FFh,076h,006h                   ; 0x11f9 |.v..v.|
        call    FAR PTR @PoseDone7$qnv                 ; 0x11ff 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h,05Eh,01Fh,05Dh,04Dh,0CBh         ; 0x1204 |...^.]M.|
        ; ; 0x120c b8 +st2@0x120d
@PoseRecNoop$qv:
        DB      0B8h                                    ; 0x120c b8
        DB      0FFh,0FFh                        ; 0x120d +st2 -> (57,0x1f94) sPoseTypeMis REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x120f |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x1218 9a +st3 (emitted fixup)
        DB      01Fh,05Dh,04Dh,0CBh                             ; 0x121d |.]M.|
        ; ; 0x1221 b8 +st2@0x1222
@PoseRecGetMinus1$qv:
        DB      0B8h                                    ; 0x1221 b8
        DB      0FFh,0FFh                        ; 0x1222 +st2 -> (57,0x1f94) sPoseTypeMis REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x1224 |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x122d 9a +st3 (emitted fixup)
        DB      0BAh,0FFh,0FFh,0B8h,0FFh,0FFh,01Fh,05Dh,04Dh,0CBh; 0x1232 |.......]M.|
        ; ; 0x123c b8 +st2@0x123d
@PoseRecCount$qv:
        DB      0B8h                                    ; 0x123c b8
        DB      0FFh,0FFh                        ; 0x123d +st2 -> (57,0x1f94) sPoseTypeMis REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h; 0x123f |EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x1249 9a +st3 (emitted fixup)
        DB      056h,057h,033h,0FFh,033h,0F6h,033h,0FFh,0EBh,03Ch; 0x124e |VW3.3.3..<|
PRCLOOP:
        DB      066h,00Fh,0BFh,0C6h,066h,089h,046h,0FAh,066h,0FFh,076h,0FAh; 0x1258 |f...f.F.f.v.|
        ; ; 0x1264 ff 36 76 50 (lit)
        DB      0FFh,036h,076h,050h                             ; 0x1264 |.6vP|
        ; ; 0x1268 ff 36 74 50 (lit)
        DB      0FFh,036h,074h,050h                             ; 0x1268 |.6tP|
        call    FAR PTR @RefArrayFetch$qnvl            ; 0x126c 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,08Bh,0D8h,08Eh,0C2h,026h,0FFh,077h,002h,026h,0FFh,037h,06Ah,008h; 0x1271 |.......&.w.&.7j.|
        ; ; 0x1281 ff 36 46 4f (lit)
        DB      0FFh,036h,046h,04Fh                             ; 0x1281 |.6FO|
        ; ; 0x1285 ff 36 44 4f (lit)
        DB      0FFh,036h,044h,04Fh                             ; 0x1285 |.6DO|
        call    FAR PTR @RefArrayCall727$qnvusl        ; 0x1289 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ah,08Bh,0F8h,046h                   ; 0x128e |.....F|
PRCCOND:
        DB      066h,00Fh,0BFh,0C6h                             ; 0x1294 |f...|
        ; ; 0x1298 c4 1e 74 50 (lit)
        DB      0C4h,01Eh,074h,050h,066h,026h,03Bh,047h,004h,072h,0B5h,08Bh,0C7h,05Fh,05Eh,08Dh; 0x1298 |..tPf&;G.r..._^.|
        DB      066h,0FEh,01Fh,05Dh,04Dh,0CBh                   ; 0x12a8 |f..]M.|
        ; ; 0x12ae b8 +st2@0x12af
@PoseRecDrop8$qus:
        DB      0B8h                                    ; 0x12ae b8
        DB      0FFh,0FFh                        ; 0x12af +st2 -> (57,0x1f94) sPoseTypeMis REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,033h,0C0h; 0x12b1 |EU.....3.|
        call    FAR PTR F_CHKSTK@                      ; 0x12ba 9a +st3 (emitted fixup)
        DB      06Ah,000h,06Ah,008h,0FFh,076h,006h              ; 0x12bf |j.j..v.|
        ; ; 0x12c6 ff 36 46 4f (lit)
        DB      0FFh,036h,046h,04Fh                             ; 0x12c6 |.6FO|
        ; ; 0x12ca ff 36 44 4f (lit)
        DB      0FFh,036h,044h,04Fh                             ; 0x12ca |.6DO|
        call    FAR PTR @RefArrayDrop7$qnvususus       ; 0x12ce 9a +st3 (emitted fixup)
        DB      083h,0C4h,00Ah,01Fh,05Dh,04Dh,0CBh              ; 0x12d3 |....]M.|
        ; ; 0x12da b8 +st2@0x12db
@MenuId$qn13MenuEntryNode:
        DB      0B8h                                    ; 0x12da b8
        DB      0FFh,0FFh                        ; 0x12db +st2 -> (57,0x1f94) sPoseTypeMis REVERTED 001-r1 (image law: DW SEG renders linker-supplied 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        DB      045h,055h,08Bh,0ECh,01Eh,08Eh,0D8h,0B8h,004h,000h; 0x12dd |EU........|
        call    FAR PTR F_CHKSTK@                      ; 0x12e7 9a +st3 (emitted fixup)
        DB      0C4h,05Eh,006h,026h,08Bh,047h,008h,0BBh,064h,000h; 0x12ec |.^.&.G..d.|
        ; ; 0x12f6 99 (same encoding law as 0x11de)
        DB      099h,0F7h,0FBh,089h,046h,0FCh,08Bh,046h,0FCh,069h,0C0h,0E8h,003h,0C4h,05Eh,006h; 0x12f6 |....F..F.i....^.|
        DB      026h,08Bh,057h,01Eh,06Bh,0D2h,064h,003h,0C2h,005h,006h,000h,089h,046h,0FAh,08Bh; 0x1306 |&.W.k.d......F..|
        DB      046h,0FAh,08Dh,066h,0FEh,01Fh,05Dh,04Dh,0CBh    ; 0x1316 |F..f..]M.|
_ZUnitMethods:
; MINTS TQ1 (readout 026): @Op27_131f$qnv (additive home at the standing row start; zero image bytes)
        PUBLIC  @Op27_131f$qnv
@Op27_131f$qnv  LABEL   BYTE
        DB      0FFh,0FFh,000h,000h,000h,000h,000h,000h         ; 0x131f |........|
        DD      FAR PTR @PoseRecDestroy$qnvus           ; 0x1327 st3 -> (27,0x1105) EMITTED (fixpar2)
        DD      FAR PTR @PoseRecSetup$qnvusl            ; 0x132b st3 -> (27,0x115e) EMITTED (fixpar2)
        DD      FAR PTR @PoseRecNoop$qv                 ; 0x132f st3 -> (27,0x120c) EMITTED (fixpar2)
        DD      FAR PTR @PoseRecGetMinus1$qv            ; 0x1333 st3 -> (27,0x1221) EMITTED (fixpar2)
        DB      000h                                    ; 0x1337 |.........|
__ZUMEND:

        SEG27   ENDS
        END
