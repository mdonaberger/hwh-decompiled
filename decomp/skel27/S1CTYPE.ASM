; S1CTYPE.ASM - MAIN16.DLL ord-1 cell [0x364d,0x36d4) (135 B of 24,581;
; seg-1 spine manifest lane 8 (s1-ctype-math-scan) "the USER!1 MESSAGEBOX x6 band", ticket 004-s1-ctype-heap,
; org run 20261023-1236). DB-verbatim from the target image (the T00E8A2D
; law: 0FFh literal form; law comments on every non-obvious row). The atol tail: runtime-error init + the USER MessageBox prompt family + the
; LOADLIBRARY/FREELIBRARY re-bind; the far-ptr thunk pair stores MESSAGEBOX's
; offset/selector halves to DGROUP 0x4e9e/0x4ea0 (the manifest's 'DGROUP
; far-pointer thunk pair'). The two imm sites + the mov dx/mov ax far-ptr build
; for the F366B callback are image-verbatim DEBT rows (L9).
;
; FIXUPS (target cell = 10 records):
;   st3 import USER!1=MESSAGEBOX @0x3680 -> REAL CALL FAR PTR row (S1DYNBND pattern: linker writes ff ff 00 00 = target).
;   st3 import USER!1=MESSAGEBOX @0x3689 -> REAL CALL FAR PTR row (S1DYNBND pattern: linker writes ff ff 00 00 = target).
;   st3 import KERNEL!96=FREELIBRARY @0x3699 -> REAL CALL FAR PTR row (S1DYNBND pattern: linker writes ff ff 00 00 = target).
;   st3 import KERNEL!95=LOADLIBRARY @0x36ab -> REAL CALL FAR PTR row (S1DYNBND pattern: linker writes ff ff 00 00 = target).
;   DEBT st5 (USER,0x0001 import MESSAGEBOX) @0x36b6 G2 (image-verbatim literal; record parity on the G2 ledger).
;   DEBT st2 (USER,0x0001 import MESSAGEBOX) @0x36bc G2 (image-verbatim literal; record parity on the G2 ledger).
;   st3 import USER!1=MESSAGEBOX @0x36c1 -> REAL CALL FAR PTR row (S1DYNBND pattern: linker writes ff ff 00 00 = target).
;   DEBT st2-add (1,0x366b) @0x36c9 G2 (image-verbatim literal; record parity on the G2 ledger).
;   DEBT st5 (1,0x366b) @0x36cc G2 (image-verbatim literal; record parity on the G2 ledger).
;   st3 import USER!1=MESSAGEBOX @0x36cf -> REAL CALL FAR PTR row (S1DYNBND pattern: linker writes ff ff 00 00 = target).
; LAWS: L8 (the 0e e8 near-call rows are the SHIPPED image's own resolved
; rewrites; verbatim, rel16 self-resolves at the final layout); L9 (image
; parity outranks record parity: non-st3 sites are image-verbatim literals,
; records file on the G2 ledger as DEBT rows); R5 n/a.
; SEGDEF BYTE (atol seam odd 0x364d; the TLINK pad law: BYTE never aligns up).
;
; Gate: obj_gate ASM-mode GATED 0 vs iso_extract/MAIN16.DLL ord-1
; [0x364d,0x36d4).  Compile: TASM /ml /t (S27CUT.BAT lane line).
; WIRING (CEO applies): lane-8 tail: after ATOL.OBJ (0x35be+143 = 0x364d odd), before lane 9's
; island cell (0x36d4). Segdef BYTE.

        .286

        EXTRN   FREELIBRARY:FAR
        EXTRN   LOADLIBRARY:FAR
        EXTRN   MESSAGEBOX:FAR
_TEXT   SEGMENT BYTE PUBLIC 'CODE'
; MINTS T9 (boot-33 tranche, lane Tq9): @Op1_366b$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op1_366b$qnv
        ASSUME  cs:_TEXT


F364D_ATOLINIT:
        DB 0beh,0c6h,049h,0bfh,0cbh,049h,01eh,007h,0b9h,005h,000h,0f2h,0a4h,0bfh,0cbh,049h ; 0x364d
        DB 0b8h,003h,000h,050h,057h,090h,00eh,0e8h,0c9h,019h ; 0x365d  ; e8 -> 0x5030 rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,004h,0c3h ; 0x3667

F366B_ERRCB:
@Op1_366b$qnv  LABEL   BYTE
        DB 01eh,050h,090h,00eh,0e8h,0a1h,0cah ; 0x366b  ; e8 -> 0x0113 rel16 (self-resolves at final layout; L8)
        DB 08eh,0d8h,090h,00eh,0e8h,078h,017h ; 0x3672  ; e8 -> 0x4df1 rel16 (self-resolves at final layout; L8)
        DB 058h,01fh,0cbh ; 0x3679

F367C_MSGBOX1:
        DB 0bbh,001h,000h ; 0x367c
        CALL    FAR PTR MESSAGEBOX
; 0x3680 9a +st3 import USER!1=MESSAGEBOX EMITTED (9a at 0x367f; IMPORT.LIB; linker operand = target image)
        DB 0cbh ; 0x3684

F3685_MSGBOX2:
        DB 0bbh,002h,000h ; 0x3685
        CALL    FAR PTR MESSAGEBOX
; 0x3689 9a +st3 import USER!1=MESSAGEBOX EMITTED (9a at 0x3688; IMPORT.LIB; linker operand = target image)
        DB 083h,03eh,03fh,000h,000h,074h,009h,0a1h,0feh,049h,050h ; 0x368d
        CALL    FAR PTR FREELIBRARY
; 0x3699 9a +st3 import KERNEL!96=FREELIBRARY EMITTED (9a at 0x3698; IMPORT.LIB; linker operand = target image)
        DB 0c3h ; 0x369d

F369E_LOADLIB:
        DB 083h,03eh,03fh,000h,000h,074h,00dh,01eh,0b8h,0f6h,049h,050h ; 0x369e
        CALL    FAR PTR LOADLIBRARY
; 0x36ab 9a +st3 import KERNEL!95=LOADLIBRARY EMITTED (9a at 0x36aa; IMPORT.LIB; linker operand = target image)
        DB 0a3h,0feh,049h,0c7h,006h,09eh,04eh ; 0x36af
        DB 0ffh,0ffh ; 0x36b6  [DEBT st5 (USER,0x0001 import MESSAGEBOX) G2]
        DB 0c7h,006h,0a0h,04eh ; 0x36b8
        DB 0ffh,0ffh ; 0x36bc  [DEBT st2 (USER,0x0001 import MESSAGEBOX) G2]
        DB 033h,0dbh ; 0x36be
        CALL    FAR PTR MESSAGEBOX
; 0x36c1 9a +st3 import USER!1=MESSAGEBOX EMITTED (9a at 0x36c0; IMPORT.LIB; linker operand = target image)
        DB 0bbh,003h,000h,0bah ; 0x36c5
        DB 000h,000h ; 0x36c9  [DEBT st2-add (1,0x366b) G2]
        DB 0b8h ; 0x36cb
        DB 0ffh,0ffh ; 0x36cc  [DEBT st5 (1,0x366b) G2]
        CALL    FAR PTR MESSAGEBOX
; 0x36cf 9a +st3 import USER!1=MESSAGEBOX EMITTED (9a at 0x36ce; IMPORT.LIB; linker operand = target image)
        DB 0c3h ; 0x36d3

_TEXT   ENDS
        END
