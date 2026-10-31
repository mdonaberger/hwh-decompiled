; U00E8A2D.ASM - UNLOCK ord-41 (SEG41C) variant of src2/skel27/T00E8A2D.ASM
; [0xe8,0xa2d) 2373 B. Ticket 002-task-unlock41 (org 20261022-2300,
; lane Unlock41). Bytes = the M16 cell with the 11 cluster twin DGROUP
; immediates bound to UNLOCK's values (UN ord-43 law:
; M16-0x634, re-measured); every other byte identical
; (DB-verbatim source; 59 far-call mnemonics and the 15
; EXTRN preserved). Gate:
;   python3 src2/skel27/obj_gate.py --target iso_extract/UNLOCK.EXE --ordinal 41 \
;       --asm src2/skel43/U00E8A2D.ASM=0xe8-0xa2d
.286

; T00E8A2D.ASM - the MAIN16 ord-56 CLUSTER TU cell: the 12-fn near-call
; cluster fn1+A..K PLUS the type-descriptor island that physically sits
; between them, [0x00e8,0x0a2d) = 2,373 B of MAIN16.DLL seg 56 (gid 0x11b8,
; 3,128 B). WIRED 20261022-1753 (ticket 001-task-twin-wiring). Serves
; MAIN16-56 = HH16-41 = UNLOCK-41 (the 98.40% triple byte-twin).
;
; CONVERTED TO DB-VERBATIM 20261022 (ticket 001-r1-task-ord56-tasm-truth):
; the 18:22 boot showed this cell's mnemonic form re-encoded by TASM's
; legal encoder choices - push imm16 rendered 6a ff where the target has
; 68 ff ff (10 sites = the 10-B under-emission that shifted TA2DE8/TAE8C38
; and left seg56 at 3,118), plus modrm/jcc/displacement variants: 1,392 B
; drift in 87 runs vs target. LAW (g2-next addendum, 2026-10-22): a cell
; is not "gated" until its TASM-emitted OBJ bytes equal the target slice;
; the python encoder emulator is dead - gate on OMF truth (obj_gate.py).
; This body is now the target bytes verbatim: DB lines carry the exact
; target bytes (0FFh literal law), labels sit at their exact target
; offsets, and ONLY the 59 far calls remain mnemonic (`call FAR PTR`
; = 9a + 4 linker-supplied operand bytes, the T0000E8-boot-proven form;
; EXTDEF/FIXUPP records reproduce the 18:22 boot's set exactly).
; Near branches (e8/e9/7x/eb) are verbatim target bytes - self-relative
; within SEG41C, valid wherever the segment lands; TLINK never touches
; DB bytes. DGROUP-IMM / st2-imm / st5-debt sites ride as raw bytes and
; re-bind at the G2 cutover (p3-census SS4.4 law).
;
; STRUCTURE: fn1 [0x00e8,0x01b0); island2 [0x01b0,0x0304); A..K
; [0x0304,0x0a2d) - banners inline. FIXUPS: 59 emitted st3 far calls
; (the boot OBJ's EXTDEF/fixup set, verified provider-for-provider
; against the target's own NE fixup table) + raw debt bytes as tagged
; inline. PUBLICS: none (unchanged from the wired boot).
;
; PROVIDERS (15 EXTRN; unchanged from the 18:22 wired boot):
        EXTRN   @Op1_0e00$qnv:FAR
        EXTRN   @Op1_0e4e$qnv:FAR
        EXTRN   @Op1_0ecd$qnv:FAR
        EXTRN   @Op1_0f52$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4552$qnv:FAR
        EXTRN   @Op1_456e$qnv:FAR
        EXTRN   @Op1_45b1$qnv:FAR
        EXTRN   @Op40_045d$qnv:FAR
        EXTRN   @Op40_060a$qnv:FAR
        EXTRN   @Op40_18c9$qnv:FAR
        EXTRN   @Op40_3cb6$qnv:FAR
        EXTRN   @Op40_3cdd$qnv:FAR
        EXTRN   @Op40_3d4e$qnv:FAR
        EXTRN   @Op40_0778$qnv:FAR
        EXTRN   @Op1_50a0$qnv:FAR
        EXTRN   @Op1_5051$qnv:FAR
        EXTRN   @Op1_15dc$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_45f7$qnv:FAR
        EXTRN   @Op1_13c2$qnv:FAR
        EXTRN   @Op1_4598$qnv:FAR
        EXTRN   @Op1_521f$qnv:FAR
        EXTRN   @Op1_1410$qnv:FAR
        EXTRN   @Op1_148f$qnv:FAR
        EXTRN   @Op1_45b4$qnv:FAR

; zero-length DGROUP member + group def (the BCC-TU form)
        PUBLIC  @Op41_01b0$qnv
        PUBLIC  @Op41_028f$qnv
        PUBLIC  @Op41_0257$qnv
        PUBLIC  @Op41_0697$qnv
        PUBLIC  @Op41_02d5$qnv
        PUBLIC  @Op41_01c7$qnv
        PUBLIC  @Op41_0215$qnv
        PUBLIC  @Op41_00e8$qnv
        PUBLIC  @Op41_0304$qnv
        PUBLIC  @Op56_0304$qnv
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG41C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG41C

; ===== [0x00e8,...) fn1 - the xalloc-string build/throw (200 B, 9 rec) =====
L00E8:
@Op41_00e8$qnv:
        DB      045h,055h,08Bh,0ECh,083h,0ECh,022h,056h,057h,0B8h,0FFh,0FFh,0BBh,0FFh,0FFh; 0x00e8 |EU...."VW......|
        call    FAR PTR @Op40_3cdd$qnv          ; 0x00f7 9a +st3 (emitted fixup)
        DB      08Bh,046h,006h,00Bh,046h,008h,075h,012h,06Ah,004h; 0x00fc |.F..F.u.j.|
        CALL    FAR PTR @Op1_415e$qnv             ; 0x001f 9a +st3 -> (1,0x415e) X2942
        DB      059h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,074h,075h; 0x010b |Y.V..F...tu|
L0116:
        DB      06Ah,00Ch                                       ; 0x0116 |j.|
        CALL    FAR PTR @Op1_415e$qnv             ; 0x0031 9a +st3 -> (1,0x415e) X2942
        DB      059h,089h,056h,0FEh,089h,046h,0FCh,00Bh,0C2h,074h,053h,0C7h,046h,0EAh,00Eh,000h; 0x011d |Y.V..F...tS.F...|
        DB      06Ah,000h,06Ah,000h,06Ah,000h,06Ah,000h,08Bh,046h,00Ah,00Bh,046h,00Ch,074h,010h; 0x012d |j.j.j.j..F..F.t.|
        DB      0FFh,076h,00Ch,0FFh,076h,00Ah                   ; 0x013d |.v..v.|
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x005c 9a +st3 -> (1,0x15dc) X2942
        DB      083h,0C4h,004h,0EBh,002h                        ; 0x0148 |.....|
L014D:
        DB      033h,0C0h                                       ; 0x014d |3.|
L014F:
        DB      050h,0FFh,076h,00Ch,0FFh,076h,00Ah,0FFh,076h,0FEh,0FFh,076h,0FCh,090h,00Eh,0E8h; 0x014f |P.v..v..v..v....|
        DB      04Dh,004h,083h,0C4h,012h                        ; 0x015f |M....|
        call    FAR PTR @Op40_3cb6$qnv          ; 0x0164 9a +st3 (emitted fixup)
        DB      08Bh,0D8h,08Eh,0C2h,026h,083h,02Fh,001h,026h,083h,05Fh,002h,000h,0C7h,046h,0EAh; 0x0169 |....&./.&._...F.|
        DB      006h,000h                                       ; 0x0179 |..|
L017B:
        DB      08Bh,056h,0FEh,08Bh,046h,0FCh,0C4h,05Eh,006h,026h,089h,057h,002h,026h,089h,007h; 0x017b |.V..F..^.&.W.&..|
L018B:
        call    FAR PTR @Op40_3cb6$qnv          ; 0x018b 9a +st3 (emitted fixup)
        DB      08Bh,0D8h,08Eh,0C2h,026h,083h,007h,001h,026h,083h,057h,002h,000h,0FFh,076h,0DEh; 0x0190 |....&...&.W...v.|
        call    FAR PTR @Op40_3d4e$qnv          ; 0x01a0 9a +st3 (emitted fixup)
        DB      08Bh,056h,008h,08Bh,046h,006h,05Fh,05Eh,0C9h,04Dh,0CBh; 0x01a5 |.V..F._^.M.|
; ===== [0x01b0,...) island2 - raw TD tables (340 B, 8 rec) =====
@Op41_01b0$qnv:                          ; = iso 0x01b0 (the step-2b record-program public)
        DB 004h, 000h, 090h, 020h, 00ah, 000h     ; 0x01b0
        DD      FAR PTR @Op41_028f$qnv            ; 0x00ce dd +st3 -> (41,0x028f) X2942
        DB 054h, 053h, 074h, 072h, 069h, 06eh     ; 0x01ba
        DB 067h, 052h, 065h, 066h, 020h, 02Ah, 000h ; 0x01c0
@Op41_01c7$qnv:                          ; = iso 0x01c7 (the step-2b record-program public)
        DB 004h, 000h, 003h, 000h, 026h, 000h, 0FFh, 0FFh, 007h ; 0x01c7
        DB      000h,03Ah,000h,046h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h; 0x01d0 |.:.F............|
        DB 000h, 002h, 000h, 002h, 000h           ; 0x01e0
        DD      FAR PTR @Op1_5051$qnv             ; 0x00fd dd +st3 -> (1,0x5051) X2942
        DB 005h, 000h, 04ah, 000h, 073h, 074h, 072h  ; 0x01e9
        DB      069h,06Eh,067h,03Ah,03Ah,06Ch,065h,06Eh,067h,074h,068h,065h,072h,072h,06Fh,072h; 0x01f0 |ing::lengtherror|
        DB 000h                                   ; 0x0200
        DD      FAR PTR @Op41_0257$qnv            ; 0x0119 dd +st3 -> (41,0x0257) X2942
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0205
        DB 000h, 000h, 000h, 000h, 000h ; 0x0210
@Op41_0215$qnv:                          ; = iso 0x0215 (the step-2b record-program public)
        DB 006h, 000h, 003h, 000h, 026h, 000h, 0FFh, 0FFh, 007h, 000h, 02Eh ; 0x0215
        DB      000h,03Ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h; 0x0220 |.:..............|
        DB 000h, 002h, 000h                       ; 0x0230
        DD      FAR PTR @Op1_50a0$qnv             ; 0x014b dd +st3 -> (1,0x50a0) X2942
        DB 005h, 000h, 03eh, 000h, 078h, 061h, 06ch, 06ch, 06fh  ; 0x0237
        DB 063h, 000h, 000h                       ; 0x0240
        DD      FAR PTR @Op41_0257$qnv            ; 0x015b dd +st3 -> (41,0x0257) X2942
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0247
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0250
@Op41_0257$qnv:                         ; = the X2942 provider mint (seg 41 offset 0x0257)
        DB 004h, 000h, 003h, 000h, 026h, 000h, 0ffh, 0ffh, 003h  ; 0x0257
        DB      000h,02Ch,000h,030h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h; 0x0260 |.,.0............|
        DB 000h, 001h, 000h, 001h, 000h           ; 0x0270
        DD      FAR PTR @Op40_0778$qnv            ; 0x018d dd +st3 -> (40,0x0778) X2942
        DB 005h, 000h, 034h, 000h, 078h, 06dh, 073h  ; 0x0279
        DB 067h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0280
@Op41_028f$qnv:                         ; = the X2942 provider mint (seg 41 offset 0x028f)
        DB 00ch                                   ; 0x028f
        DB      000h,003h,000h,026h,000h,0FFh,0FFh,007h,000h,032h,000h,03Eh,000h,000h,000h,000h; 0x0290 |...&.....2.>....|
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 001h, 000h, 001h, 000h  ; 0x02a0
        DD      FAR PTR @Op41_0697$qnv            ; 0x01c5 dd +st3 -> (41,0x0697) X2942
        DB 005h, 000h, 042h, 000h, 054h, 053h, 074h, 072h, 069h, 06eh, 067h, 052h, 065h, 066h, 000h  ; 0x02b1
        DB 000h                                   ; 0x02c0
        DD      FAR PTR @Op41_02d5$qnv            ; 0x01d9 dd +st3 -> (41,0x02d5) X2942
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x02c5
        DB 000h, 000h, 000h, 000h, 000h           ; 0x02d0
@Op41_02d5$qnv:                         ; = the X2942 provider mint (seg 41 offset 0x02d5)
        DB 002h, 000h, 003h, 000h, 01ah, 000h, 0ffh, 0ffh, 001h, 000h, 026h  ; 0x02d5
        DB      000h,02Ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,054h; 0x02e0 |.*.............T|
        DB      052h,065h,066h,065h,072h,065h,06Eh,063h,065h,000h,000h,000h,000h,000h,000h,000h; 0x02f0 |Reference.......|
        DB      000h,000h,000h,000h                             ; 0x0300 |....|
; ===== [0x0304,...) A (133 B, 7 rec) =====
L0304:
@Op56_0304$qnv:
@Op41_0304$qnv:
        DB      045h,055h,08Bh,0ECh,083h,0ECh,01Eh,056h,057h,0B8h,0FFh,0FFh,0BBh,0FFh,0FFh; 0x0304 |EU.....VW......|
        call    FAR PTR @Op40_3cdd$qnv          ; 0x0313 9a +st3 (emitted fixup)
        call    FAR PTR @Op40_3cb6$qnv          ; 0x0318 9a +st3 (emitted fixup)
        DB      08Bh,0D8h,08Eh,0C2h,026h,083h,02Fh,001h,026h,083h,05Fh,002h,000h,08Bh,046h,006h; 0x031d |....&./.&._...F.|
        DB      00Bh,046h,008h,074h,04Ah,0C4h,05Eh,006h,026h,0C4h,01Fh,026h,0FFh,00Fh,026h,08Bh; 0x032d |.F.tJ.^.&..&..&.|
        DB      007h,00Bh,0C0h,075h,026h                        ; 0x033d |...u&|
        call    FAR PTR @Op40_3cb6$qnv          ; 0x0342 9a +st3 (emitted fixup)
        DB      08Bh,0D8h,08Eh,0C2h,026h,083h,007h,001h,026h,083h,057h,002h,000h,06Ah,003h,0C4h; 0x0347 |....&...&.W..j..|
        DB      05Eh,006h,026h,0FFh,077h,002h,026h,0FFh,037h,090h,00Eh,0E8h,032h,003h,083h,0C4h; 0x0357 |^.&.w.&.7...2...|
        DB      006h                                            ; 0x0367 |.|
L0368:
        DB      0F6h,046h,00Ah,001h,074h,00Eh,0FFh,076h,008h,0FFh,076h,006h; 0x0368 |.F..t..v..v.|
        CALL    FAR PTR @Op1_40be$qnv             ; 0x028d 9a +st3 -> (1,0x40be) X2942
        DB      083h,0C4h,004h                                  ; 0x0379 |...|
L037C:
        DB      0FFh,076h,0E2h                                  ; 0x037c |.v.|
        call    FAR PTR @Op40_3d4e$qnv          ; 0x037f 9a +st3 (emitted fixup)
        DB      05Fh,05Eh,0C9h,04Dh,0CBh                        ; 0x0384 |_^.M.|
; ===== [0x0389,...) B (184 B, 9 rec) =====
        DB      045h,055h,08Bh,0ECh,083h,0ECh,028h,056h,057h,0B8h,0FFh,0FFh,0BBh,0FFh,0FFh; 0x0389 |EU....(VW......|
        call    FAR PTR @Op40_3cdd$qnv          ; 0x0398 9a +st3 (emitted fixup)
        DB      08Bh,046h,00Ah,089h,046h,0D8h,0C4h,05Eh,006h,026h,0C4h,01Fh,026h,08Bh,047h,006h; 0x039d |.F..F..^.&..&.G.|
        DB      03Bh,046h,0D8h,076h,005h,0B8h,001h,000h,0EBh,002h; 0x03ad |.F.v......|
L03B7:
        DB      033h,0C0h                                       ; 0x03b7 |3.|
L03B9:
        DB      00Bh,0C0h,075h,077h,06Ah,000h,06Ah,000h,06Ah,000h,06Ah,000h,06Ah,005h,068h,0FFh; 0x03b9 |..uwj.j.j.j.j.h.|
        DB 0ffh, 068h                             ; 0x03c9
        DB      0ffh, 0ffh                     ; 0x02e3 +st5 -> (1,0x521f) X2942 (XSegRevert-113: was DW SEG @Op1_521f$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 06ah, 000h, 06ah, 000h, 0c7h, 046h, 0e6h, 006h, 000h, 01eh, 068h, 00ch  ; 0x03cd
        DB      046h,016h,08Dh,046h,0FCh,050h,090h,00Eh,0E8h,004h,0FDh,083h,0C4h,008h,08Dh,046h; 0x03d9 |L..F.P.........F|
        DB      0FCh,016h,050h,016h,08Dh,046h,0F8h,050h         ; 0x03e9 |..P..F.P|
        call    FAR PTR @Op40_060a$qnv          ; 0x03f1 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0C7h,046h,0E6h,00Eh,000h,06Ah,002h,016h,08Dh,046h,0FCh,050h,00Eh; 0x03f6 |....F...j...F.P.|
        DB      0E8h,0FBh,0FEh,083h,0C4h,006h,0C7h,046h,0E6h,006h,000h; 0x0406 |.......F...|; in-segment branch (self-relative, no rec)
        call    FAR PTR @Op40_3cb6$qnv          ; 0x0411 9a +st3 (emitted fixup)
        DB      08Bh,0D8h,08Eh,0C2h,026h,083h,007h,001h,026h,083h,057h,002h,000h,08Dh,046h,0F8h; 0x0416 |....&...&.W...F.|
        DB      016h,050h,00Eh,068h,0EAh,00Bh                   ; 0x0426 |.P.h..|
        call    FAR PTR @Op40_18c9$qnv          ; 0x042c 9a +st3 (emitted fixup)
        DB      083h,0C4h,01Ah                                  ; 0x0431 |...|
L0434:
        DB      0FFh,076h,0DAh                                  ; 0x0434 |.v.|
        call    FAR PTR @Op40_3d4e$qnv          ; 0x0437 9a +st3 (emitted fixup)
        DB      05Fh,05Eh,0C9h,04Dh,0CBh                        ; 0x043c |_^.M.|
; ===== [0x0441,...) C (184 B, 9 rec) =====
        DB      045h,055h,08Bh,0ECh,083h,0ECh,028h,056h,057h,0B8h,0FFh,0FFh,0BBh,0FFh,0FFh; 0x0441 |EU....(VW......|
        call    FAR PTR @Op40_3cdd$qnv          ; 0x0450 9a +st3 (emitted fixup)
        DB      08Bh,046h,00Ah,089h,046h,0D8h,0C4h,05Eh,006h,026h,0C4h,01Fh,026h,08Bh,047h,006h; 0x0455 |.F..F..^.&..&.G.|
        DB      03Bh,046h,0D8h,072h,005h,0B8h,001h,000h,0EBh,002h; 0x0465 |.F.r......|
L046F:
        DB      033h,0C0h                                       ; 0x046f |3.|
L0471:
        DB      00Bh,0C0h,075h,077h,06Ah,000h,06Ah,000h,06Ah,000h,06Ah,000h,06Ah,005h,068h,0FFh; 0x0471 |..uwj.j.j.j.j.h.|
        DB 0ffh, 068h                             ; 0x0481
        DB      0ffh, 0ffh                     ; 0x039b +st5 -> (1,0x521f) X2942 (XSegRevert-113: was DW SEG @Op1_521f$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 06ah, 000h, 06ah, 000h, 0c7h, 046h, 0e6h, 006h, 000h, 01eh, 068h, 02ah  ; 0x0485
        DB      046h,016h,08Dh,046h,0FCh,050h,090h,00Eh,0E8h,04Ch,0FCh,083h,0C4h,008h,08Dh,046h; 0x0491 |L..F.P...L.....F|
        DB      0FCh,016h,050h,016h,08Dh,046h,0F8h,050h         ; 0x04a1 |..P..F.P|
        call    FAR PTR @Op40_060a$qnv          ; 0x04a9 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0C7h,046h,0E6h,00Eh,000h,06Ah,002h,016h,08Dh,046h,0FCh,050h,00Eh; 0x04ae |....F...j...F.P.|
        DB      0E8h,043h,0FEh,083h,0C4h,006h,0C7h,046h,0E6h,006h,000h; 0x04be |.C.....F...|; in-segment branch (self-relative, no rec)
        call    FAR PTR @Op40_3cb6$qnv          ; 0x04c9 9a +st3 (emitted fixup)
        DB      08Bh,0D8h,08Eh,0C2h,026h,083h,007h,001h,026h,083h,057h,002h,000h,08Dh,046h,0F8h; 0x04ce |....&...&.W...F.|
        DB      016h,050h,00Eh,068h,0EAh,00Bh                   ; 0x04de |.P.h..|
        call    FAR PTR @Op40_18c9$qnv          ; 0x04e4 9a +st3 (emitted fixup)
        DB      083h,0C4h,01Ah                                  ; 0x04e9 |...|
L04EC:
        DB      0FFh,076h,0DAh                                  ; 0x04ec |.v.|
        call    FAR PTR @Op40_3d4e$qnv          ; 0x04ef 9a +st3 (emitted fixup)
        DB      05Fh,05Eh,0C9h,04Dh,0CBh                        ; 0x04f4 |_^.M.|
; ===== [0x04f9,...) D (181 B, 9 rec) =====
        DB      045h,055h,08Bh,0ECh,083h,0ECh,028h,056h,057h,0B8h,0FFh,0FFh,0BBh,0FFh,0FFh; 0x04f9 |EU....(VW......|
        call    FAR PTR @Op40_3cdd$qnv          ; 0x0508 9a +st3 (emitted fixup)
        DB      08Bh,046h,00Ah,089h,046h,0D8h,0C4h,05Eh,006h,026h,08Bh,047h,006h,03Bh,046h,0D8h; 0x050d |.F..F..^.&.G..F.|
        DB      076h,005h,0B8h,001h,000h,0EBh,002h              ; 0x051d |v......|
L0524:
        DB      033h,0C0h                                       ; 0x0524 |3.|
L0526:
        DB      00Bh,0C0h,075h,077h,06Ah,000h,06Ah,000h,06Ah,000h,06Ah,000h,06Ah,005h,068h,0FFh; 0x0526 |..uwj.j.j.j.j.h.|
        DB 0ffh, 068h                             ; 0x0536
        DB      0ffh, 0ffh                     ; 0x0450 +st5 -> (1,0x521f) X2942 (XSegRevert-113: was DW SEG @Op1_521f$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 06ah, 000h, 06ah, 000h, 0c7h, 046h, 0e6h, 006h, 000h, 01eh, 068h, 048h  ; 0x053a
        DB      046h,016h,08Dh,046h,0FCh,050h,090h,00Eh,0E8h,097h,0FBh,083h,0C4h,008h,08Dh,046h; 0x0546 |L..F.P.........F|
        DB      0FCh,016h,050h,016h,08Dh,046h,0F8h,050h         ; 0x0556 |..P..F.P|
        call    FAR PTR @Op40_060a$qnv          ; 0x055e 9a +st3 (emitted fixup)
        DB      083h,0C4h,008h,0C7h,046h,0E6h,00Eh,000h,06Ah,002h,016h,08Dh,046h,0FCh,050h,00Eh; 0x0563 |....F...j...F.P.|
        DB      0E8h,08Eh,0FDh,083h,0C4h,006h,0C7h,046h,0E6h,006h,000h; 0x0573 |.......F...|; in-segment branch (self-relative, no rec)
        call    FAR PTR @Op40_3cb6$qnv          ; 0x057e 9a +st3 (emitted fixup)
        DB      08Bh,0D8h,08Eh,0C2h,026h,083h,007h,001h,026h,083h,057h,002h,000h,08Dh,046h,0F8h; 0x0583 |....&...&.W...F.|
        DB      016h,050h,00Eh,068h,0EAh,00Bh                   ; 0x0593 |.P.h..|
        call    FAR PTR @Op40_18c9$qnv          ; 0x0599 9a +st3 (emitted fixup)
        DB      083h,0C4h,01Ah                                  ; 0x059e |...|
L05A1:
        DB      0FFh,076h,0DAh                                  ; 0x05a1 |.v.|
        call    FAR PTR @Op40_3d4e$qnv          ; 0x05a4 9a +st3 (emitted fixup)
        DB      05Fh,05Eh,0C9h,04Dh,0CBh                        ; 0x05a9 |_^.M.|
; ===== [0x05ae,...) E (233 B, 6 rec) =====
L05AE:
        DB      045h,055h,08Bh,0ECh,056h,057h,08Bh,046h,006h,00Bh,046h,008h,075h,015h,06Ah,00Ch; 0x05ae |EU..VW.F..F.u.j.|
        CALL    FAR PTR @Op1_415e$qnv             ; 0x04d7 9a +st3 -> (1,0x415e) X2942
        DB      059h,089h,056h,008h,089h,046h,006h,00Bh,0C2h,075h,003h,0E9h,0A9h,000h; 0x05c3 |Y.V..F...u....|
L05D1:
        DB      0C4h,05Eh,006h,026h,0C7h,007h,001h,000h,026h,0C7h,047h,00Ah,000h,000h,08Bh,046h; 0x05d1 |.^.&....&.G....F|
        DB      00Eh,003h,046h,014h,026h,089h,047h,006h,026h,08Bh,047h,006h,003h,046h,016h,050h; 0x05e1 |..F.&.G.&.G..F.P|
        DB      090h,00Eh,0E8h,03Bh,002h,059h,0C4h,05Eh,006h,026h,089h,047h,008h,026h,08Bh,047h; 0x05f1 |.....Y.^.&.G.&.G|
        DB      008h,040h,050h                                  ; 0x0601 |.@P|
        CALL    FAR PTR @Op1_4598$qnv             ; 0x051d 9a +st3 -> (1,0x4598) X2942
        DB      059h,0C4h,05Eh,006h,026h,089h,057h,004h,026h,089h,047h,002h,026h,08Bh,047h,002h; 0x0609 |Y.^.&.W.&.G.&.G.|
        DB      026h,00Bh,047h,004h,075h,00Ch,01Eh,068h,0C4h,043h; 0x0619 |&.G.u..h.J| ; TWIN UN 0x43C4 bound (M16 0x4A00)
        call    FAR PTR @Op40_045d$qnv          ; 0x0623 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h                                  ; 0x0628 |...|
L062B:
        DB      0FFh,076h,00Eh,0FFh,076h,00Ch,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,004h; 0x062b |.v..v..v..^.&.w.|
        DB      026h,0FFh,077h,002h                             ; 0x063b |&.w.|
        CALL    FAR PTR @Op1_13c2$qnv             ; 0x0558 9a +st3 -> (1,0x13c2) X2942
        DB      083h,0C4h,00Ah,0FFh,076h,014h,0FFh,076h,012h,0FFh,076h,010h,0C4h,05Eh,006h,026h; 0x0644 |....v..v..v..^.&|
        DB      08Bh,047h,002h,003h,046h,00Eh,026h,0FFh,077h,004h,050h; 0x0654 |.G..F.&.w.P|
        CALL    FAR PTR @Op1_13c2$qnv             ; 0x0578 9a +st3 -> (1,0x13c2) X2942
        DB      083h,0C4h,00Ah,0C4h,05Eh,006h,026h,0C4h,05Fh,002h,08Bh,046h,00Eh,003h,046h,014h; 0x0664 |....^.&._..F..F.|
        DB      003h,0D8h,026h,0C6h,007h,000h                   ; 0x0674 |..&...|
L067A:
        call    FAR PTR @Op40_3cb6$qnv          ; 0x067a 9a +st3 (emitted fixup)
        DB      08Bh,0D8h,08Eh,0C2h,026h,083h,007h,001h,026h,083h,057h,002h,000h,08Bh,056h,008h; 0x067f |....&...&.W...V.|
        DB      08Bh,046h,006h,05Fh,05Eh,05Dh,04Dh,0CBh         ; 0x068f |.F._^]M.|
; ===== [0x0697,...) F (98 B, 7 rec) =====
@Op41_0697$qnv:                         ; = the X2942 provider mint (seg 41 offset 0x0697)
L0697:
        DB      045h,055h,08Bh,0ECh,083h,0ECh,01Eh,056h,057h,0B8h,0FFh,0FFh,0BBh,0FFh,0FFh; 0x0697 |EU.....VW......|
        call    FAR PTR @Op40_3cdd$qnv          ; 0x06a6 9a +st3 (emitted fixup)
        call    FAR PTR @Op40_3cb6$qnv          ; 0x06ab 9a +st3 (emitted fixup)
        DB      08Bh,0D8h,08Eh,0C2h,026h,083h,02Fh,001h,026h,083h,05Fh,002h,000h,08Bh,046h,006h; 0x06b0 |....&./.&._...F.|
        DB      00Bh,046h,008h,074h,027h,0C4h,05Eh,006h,026h,0FFh,077h,004h,026h,0FFh,077h,002h; 0x06c0 |.F.t..^.&.w.&.w.|
        CALL    FAR PTR @Op1_45f7$qnv             ; 0x05e9 9a +st3 -> (1,0x45f7) X2942
        DB      083h,0C4h,004h,0F6h,046h,00Ah,001h,074h,00Eh,0FFh,076h,008h,0FFh,076h,006h; 0x06d5 |....F..t..v..v.|
        CALL    FAR PTR @Op1_40be$qnv             ; 0x05fd 9a +st3 -> (1,0x40be) X2942
        DB      083h,0C4h,004h                                  ; 0x06e9 |...|
L06EC:
        DB      0FFh,076h,0E2h                                  ; 0x06ec |.v.|
        call    FAR PTR @Op40_3d4e$qnv          ; 0x06ef 9a +st3 (emitted fixup)
        DB      05Fh,05Eh,0C9h,04Dh,0CBh                        ; 0x06f4 |_^.M.|
; ===== [0x06f9,...) G (110 B, 5 rec) =====
        DB      045h,055h,08Bh,0ECh,083h,0ECh,020h,056h,057h,0B8h,0FFh,0FFh,0BBh,0FFh,0FFh; 0x06f9 |EU.... VW......|
        call    FAR PTR @Op40_3cdd$qnv          ; 0x0708 9a +st3 (emitted fixup)
        DB      0C4h,05Eh,006h,026h,083h,04Fh,00Ah,001h,08Bh,046h,00Ah,040h,050h,090h,00Eh,0E8h; 0x070d |.^.&.O...F.@P...|
        DB      012h,001h,059h,089h,046h,0E0h,0C4h,05Eh,006h,026h,08Bh,047h,008h,02Bh,046h,0E0h; 0x071d |..Y.F..^.&.G.+F.|
        DB      03Bh,006h,00Ah,046h,076h,027h,08Bh,046h,0E0h,040h,050h,026h,0FFh,077h,004h,026h; 0x072d |..>Lv..F.@P&.w.&| ; TWIN UN 0x460A bound (M16 0x4C3E)
        DB      0FFh,077h,002h                                  ; 0x073d |.w.|
        CALL    FAR PTR @Op1_45b4$qnv             ; 0x0659 9a +st3 -> (1,0x45b4) X2942
        DB      083h,0C4h,006h,0C4h,05Eh,006h,026h,089h,057h,004h,026h,089h,047h,002h,08Bh,046h; 0x0745 |....^.&.W.&.G..F|
        DB      0E0h,026h,089h,047h,008h                        ; 0x0755 |.&.G.|
L075A:
        DB      0FFh,076h,0E2h                                  ; 0x075a |.v.|
        call    FAR PTR @Op40_3d4e$qnv          ; 0x075d 9a +st3 (emitted fixup)
        DB      05Fh,05Eh,0C9h,04Dh,0CBh                        ; 0x0762 |_^.M.|
; ===== [0x0767,...) H (104 B, 5 rec) =====
        DB      045h,055h,08Bh,0ECh,083h,0ECh,020h,056h,057h,0B8h,0FFh,0FFh,0BBh,0FFh,0FFh; 0x0767 |EU.... VW......|
        call    FAR PTR @Op40_3cdd$qnv          ; 0x0776 9a +st3 (emitted fixup)
        DB      0C4h,05Eh,006h,026h,0FFh,077h,006h,090h,00Eh,0E8h,0AAh,000h,059h,089h,046h,0E0h; 0x077b |.^.&.w......Y.F.|
        DB      0C4h,05Eh,006h,026h,08Bh,047h,008h,02Bh,046h,0E0h,03Bh,006h,00Ah,046h,076h,027h; 0x078b |.^.&.G.+F...>Lv.| ; TWIN UN 0x460A bound (M16 0x4C3E)
        DB      08Bh,046h,0E0h,040h,050h,026h,0FFh,077h,004h,026h,0FFh,077h,002h; 0x079b |.F.@P&.w.&.w.|
        CALL    FAR PTR @Op1_45b4$qnv             ; 0x06c1 9a +st3 -> (1,0x45b4) X2942
        DB      083h,0C4h,006h,0C4h,05Eh,006h,026h,089h,057h,004h,026h,089h,047h,002h,08Bh,046h; 0x07ad |....^.&.W.&.G..F|
        DB      0E0h,026h,089h,047h,008h                        ; 0x07bd |.&.G.|
L07C2:
        DB      0FFh,076h,0E2h                                  ; 0x07c2 |.v.|
        call    FAR PTR @Op40_3d4e$qnv          ; 0x07c5 9a +st3 (emitted fixup)
        DB      05Fh,05Eh,0C9h,04Dh,0CBh                        ; 0x07ca |_^.M.|
; ===== [0x07cf,...) I (98 B, 6 rec) =====
L07CF:
        DB      045h,055h,08Bh,0ECh,083h,0ECh,01Eh,056h,057h,0B8h,0FFh,0FFh,0BBh,0FFh,0FFh; 0x07cf |EU.....VW......|
        call    FAR PTR @Op40_3cdd$qnv          ; 0x07de 9a +st3 (emitted fixup)
        DB      0C4h,05Eh,006h,08Bh,046h,00Ah,026h,089h,047h,008h,026h,08Bh,047h,008h,040h,050h; 0x07e3 |.^..F.&.G.&.G.@P|
        DB      026h,0FFh,077h,004h,026h,0FFh,077h,002h         ; 0x07f3 |&.w.&.w.|
        CALL    FAR PTR @Op1_45b4$qnv             ; 0x0714 9a +st3 -> (1,0x45b4) X2942
        DB      083h,0C4h,006h,0C4h,05Eh,006h,026h,089h,057h,004h,026h,089h,047h,002h,026h,08Bh; 0x0800 |....^.&.W.&.G.&.|
        DB      047h,002h,026h,00Bh,047h,004h,075h,00Ch,01Eh,068h,0C4h,043h; 0x0810 |G.&.G.u..h.J| ; TWIN UN 0x43C4 bound (M16 0x4A00)
        call    FAR PTR @Op40_045d$qnv          ; 0x081c 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h                                  ; 0x0821 |...|
L0824:
        DB      0FFh,076h,0E2h                                  ; 0x0824 |.v.|
        call    FAR PTR @Op40_3d4e$qnv          ; 0x0827 9a +st3 (emitted fixup)
        DB      05Fh,05Eh,0C9h,04Dh,0CBh                        ; 0x082c |_^.M.|
; ===== [0x0831,...) J (63 B, 4 rec) =====
L0831:
        DB      045h,055h,08Bh,0ECh,083h,0ECh,020h,056h,057h,0B8h,0FFh,0FFh,0BBh,0FFh,0FFh; 0x0831 |EU.... VW......|
        call    FAR PTR @Op40_3cdd$qnv          ; 0x0840 9a +st3 (emitted fixup)
        DB      0A1h,006h,046h,089h,046h,0E0h,08Bh,00Eh,008h,046h,08Bh,046h,006h,02Bh,046h,0E0h; 0x0845 |.:L.F...<L.F.+F.|; DGROUP-IMM debt (0x4c0a) ; TWIN UN 0x4606 bound (M16 0x4C3A) ; TWIN UN 0x4608 bound (M16 0x4C3C)
        DB      003h,0C1h,048h,033h,0D2h,0F7h,0F1h,0F7h,0E9h,003h,046h,0E0h,050h,0FFh,076h,0E2h; 0x0855 |..H3......F.P.v.|
        call    FAR PTR @Op40_3d4e$qnv          ; 0x0865 9a +st3 (emitted fixup)
        DB      058h,05Fh,05Eh,0C9h,04Dh,0CBh                   ; 0x086a |X_^.M.|
; ===== [0x0870,...) K (445 B, 11 rec) =====
        DB      045h,055h,08Bh,0ECh,083h,0ECh,026h,056h,057h,0B8h,0FFh,0FFh,0BBh,0FFh,0FFh; 0x0870 |EU....&VW......|
        call    FAR PTR @Op40_3cdd$qnv          ; 0x087f 9a +st3 (emitted fixup)
        DB      0C4h,05Eh,006h,026h,08Bh,047h,006h,003h,046h,012h,02Bh,046h,00Ch,089h,046h,0DCh; 0x0884 |.^.&.G..F.+F..F.|
        DB      050h,00Eh,0E8h,098h,0FFh,059h,089h,046h,0DAh,0C4h,05Eh,006h,026h,08Bh,047h,008h; 0x0894 |P....Y.F..^.&.G.|
        DB      03Bh,046h,0DAh,073h,010h,0FFh,076h,0DAh,0FFh,076h,008h,053h,00Eh,0E8h,01Bh,0FFh; 0x08a4 |.F.s..v..v.S....|
        DB      083h,0C4h,006h,0EBh,06Fh                        ; 0x08b4 |....o|
L08B9:
        DB      0C4h,05Eh,006h,026h,08Bh,047h,008h,02Bh,046h,0DAh,03Bh,006h,00Ah,046h,076h,05Fh; 0x08b9 |.^.&.G.+F...>Lv_| ; TWIN UN 0x460A bound (M16 0x4C3E)
        DB      026h,0F6h,047h,00Ah,001h,075h,058h,08Bh,046h,0DAh,040h,050h; 0x08c9 |&.G..uX.F.@P|
        CALL    FAR PTR @Op1_4598$qnv             ; 0x07ee 9a +st3 -> (1,0x4598) X2942
        DB      059h,089h,056h,0E0h,089h,046h,0DEh,0C4h,05Eh,006h,026h,08Bh,047h,002h,026h,00Bh; 0x08da |Y.V..F..^.&.G.&.|
        DB      047h,004h,075h,00Ch,01Eh,068h,0C4h,043h         ; 0x08ea |G.u..h.J| ; TWIN UN 0x43C4 bound (M16 0x4A00)
        call    FAR PTR @Op40_045d$qnv          ; 0x08f2 9a +st3 (emitted fixup)
        DB      083h,0C4h,004h                                  ; 0x08f7 |...|
L08FA:
        DB      083h,07Eh,00Ah,000h,074h,01Ch,0FFh,076h,00Ah,0C4h,05Eh,006h,026h,0FFh,077h,004h; 0x08fa |.~..t..v..^.&.w.|
        DB      026h,0FFh,077h,002h,0FFh,076h,0E0h,0FFh,076h,0DEh; 0x090a |&.w..v..v.|
        CALL    FAR PTR @Op1_13c2$qnv             ; 0x082d 9a +st3 -> (1,0x13c2) X2942
        DB      083h,0C4h,00Ah                                  ; 0x0919 |...|
L091C:
        DB      0C4h,05Eh,006h,08Bh,046h,0DAh,026h,089h,047h,008h,0EBh,011h; 0x091c |.^..F.&.G...|
L0928:
        DB      0C4h,05Eh,006h,026h,08Bh,057h,004h,026h,08Bh,047h,002h,089h,056h,0E0h,089h,046h; 0x0928 |.^.&.W.&.G..V..F|
        DB      0DEh                                            ; 0x0938 |.|
L0939:
        DB      0C4h,05Eh,006h,026h,08Bh,057h,004h,026h,08Bh,047h,002h,03Bh,056h,0E0h,075h,00Dh; 0x0939 |.^.&.W.&.G..V.u.|
        DB      03Bh,046h,0DEh,075h,008h,08Bh,046h,012h,03Bh,046h,00Ch,074h,032h; 0x0949 |.F.u..F..F.t2|
L0956:
        DB      0C4h,05Eh,006h,026h,08Bh,047h,006h,02Bh,046h,00Ah,02Bh,046h,00Ch,050h,026h,08Bh; 0x0956 |.^.&.G.+F.+F.P&.|
        DB      047h,002h,003h,046h,00Ah,003h,046h,00Ch,026h,0FFh,077h,004h,050h,08Bh,046h,0DEh; 0x0966 |G..F..F.&.w.P.F.|
        DB      003h,046h,00Ah,003h,046h,012h,0FFh,076h,0E0h,050h; 0x0976 |.F..F..v.P|
        CALL    FAR PTR @Op1_148f$qnv             ; 0x0899 9a +st3 -> (1,0x148f) X2942
        DB      083h,0C4h,00Ah                                  ; 0x0985 |...|
L0988:
        DB      083h,07Eh,012h,000h,074h,03Ch,08Bh,046h,00Eh,00Bh,046h,010h,074h,01Dh,0FFh,076h; 0x0988 |.~..t<.F..F.t..v|
        DB      012h,0FFh,076h,010h,0FFh,076h,00Eh,08Bh,046h,0DEh,003h,046h,00Ah,0FFh,076h,0E0h; 0x0998 |..v..v..F..F..v.|
        DB      050h                                            ; 0x09a8 |P|
        CALL    FAR PTR @Op1_148f$qnv             ; 0x08c2 9a +st3 -> (1,0x148f) X2942
        DB      083h,0C4h,00Ah,0EBh,017h                        ; 0x09ae |.....|
L09B3:
        DB      0FFh,076h,012h,06Ah,020h,08Bh,046h,0DEh,003h,046h,00Ah,0FFh,076h,0E0h,050h; 0x09b3 |.v.j .F..F..v.P|
        CALL    FAR PTR @Op1_1410$qnv             ; 0x08db 9a +st3 -> (1,0x1410) X2942
        DB      083h,0C4h,008h                                  ; 0x09c7 |...|
L09CA:
        DB      0C4h,05Eh,006h,08Bh,046h,0DCh,026h,089h,047h,006h,006h,0C4h,046h,0DEh,08Ch,0C2h; 0x09ca |.^..F.&.G...F...|
        DB      007h,026h,003h,047h,006h,08Bh,0D8h,08Eh,0C2h,026h,0C6h,007h,000h,0C4h,05Eh,006h; 0x09da |.&.G.....&....^.|
        DB      026h,08Bh,057h,004h,026h,08Bh,047h,002h,03Bh,056h,0E0h,075h,005h,03Bh,046h,0DEh; 0x09ea |&.W.&.G..V.u..F.|
        DB      074h,024h                                       ; 0x09fa |t$|
L09FC:
        DB      0C4h,05Eh,006h,026h,0FFh,077h,004h,026h,0FFh,077h,002h; 0x09fc |.^.&.w.&.w.|
        CALL    FAR PTR @Op1_45f7$qnv             ; 0x0920 9a +st3 -> (1,0x45f7) X2942
        DB      083h,0C4h,004h,0C4h,05Eh,006h,08Bh,056h,0E0h,08Bh,046h,0DEh,026h,089h,057h,004h; 0x0a0c |....^..V..F.&.W.|
        DB      026h,089h,047h,002h                             ; 0x0a1c |&.G.|
L0A20:
        DB      0FFh,076h,0E2h                                  ; 0x0a20 |.v.|
        call    FAR PTR @Op40_3d4e$qnv          ; 0x0a23 9a +st3 (emitted fixup)
        DB      05Fh,05Eh,0C9h,04Dh,0CBh                        ; 0x0a28 |_^.M.|

SEG41C  ENDS

; UA2 PROVIDER STUB (175 Ruling 3, readout 004-exe-ua2): zero-length
; _TEXT stub - the IN-MODULE SEGDEF whose index datum the 14 seat rows'
; fd50 forms bind (the injected fd50 restamp: ua2_fix.py / ua2_sites.json).
; TLINK name-merges it into the existing _TEXT physical (ord 1, created
; by C0WH at the RSP head, long before this cell) base-0 and renders
; (2,0,0,1,disp-1) = iso.  NOT a DGROUP member.  No bytes, no publics.
_TEXT   SEGMENT BYTE PUBLIC 'CODE'
_TEXT   ENDS
        END
