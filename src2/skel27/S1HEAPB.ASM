; S1HEAPB.ASM - MAIN16.DLL ord-1 cell [0x44d2,0x47c9) (759 B of 24,581;
; seg-1 spine manifest lane 10 (s1-farheap) "far heap/new-handler/GlobalAlloc wrappers", ticket 004-s1-ctype-heap,
; org run 20261023-1236). DB-verbatim from the target image (the T00E8A2D
; law: 0FFh literal form; law comments on every non-obvious row). The farrealloc/malloc entry family + the GlobalReAlloc core. The shipped
; far heap is Global*-based; CWL's DOS fheap differs wholesale (348/496 B),
; and the farheap wrapper member carries a 4x1-B __export skew - verbatim.
;
; FIXUPS (target cell = 4 records):
;   st3 import KERNEL!21=GLOBALHANDLE @0x4715 -> REAL CALL FAR PTR row (S1DYNBND pattern: linker writes ff ff 00 00 = target).
;   st3 import KERNEL!19=GLOBALUNLOCK @0x4725 -> REAL CALL FAR PTR row (S1DYNBND pattern: linker writes ff ff 00 00 = target).
;   st3 import KERNEL!16=GLOBALREALLOC @0x473b -> REAL CALL FAR PTR row (S1DYNBND pattern: linker writes ff ff 00 00 = target).
;   st3 import KERNEL!18=GLOBALLOCK @0x4748 -> REAL CALL FAR PTR row (S1DYNBND pattern: linker writes ff ff 00 00 = target).
; LAWS: L8 (the 0e e8 near-call rows are the SHIPPED image's own resolved
; rewrites; verbatim, rel16 self-resolves at the final layout); L9 (image
; parity outranks record parity: non-st3 sites are image-verbatim literals,
; records file on the G2 ledger as DEBT rows); R5 n/a.
; SEGDEF BYTE (farheap seam even 0x44d2; the TLINK pad law: BYTE never aligns up).
;
; Gate: obj_gate ASM-mode GATED 0 vs iso_extract/MAIN16.DLL ord-1
; [0x44d2,0x47c9).  Compile: TASM /ml /t (S27CUT.BAT lane line).
; WIRING (CEO applies): 0x44d2 even after the heap/farheap member run (ends 0x446d+101 = 0x44d2),
; before F_SCOPY.OBJ (lands 0x47c9 odd). Segdef BYTE.
; MINTS 092-mintall16 (fn=3, data=0; the 114-name carrier-vacate mint, iso-true):
;   @Op1_4552$qnv@0x80 (iso-true 0001:4552)
;   @Op1_456e$qnv@0x9c (iso-true 0001:456e)
;   @Op1_45b1$qnv@0xdf (iso-true 0001:45b1)

        .286

        EXTRN   GLOBALHANDLE:FAR
        EXTRN   GLOBALLOCK:FAR
        EXTRN   GLOBALREALLOC:FAR
        EXTRN   GLOBALUNLOCK:FAR
_TEXT   SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

        PUBLIC  @Op1_47c9$qnv
        PUBLIC  @Op1_4552$qnv
        PUBLIC  @Op1_456e$qnv
        PUBLIC  @Op1_45b1$qnv


F44D2_FARREAL2:
        DB 045h,055h,08bh,0ech,056h,057h,0ffh,036h,03dh,000h,0ffh,076h,008h,0ffh,076h,006h ; 0x44d2
        DB 090h,00eh,0e8h,0e7h,000h ; 0x44e2  ; e8 -> 0x45ce rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,006h,05fh,05eh,05dh,04dh,0cbh,045h,055h,08bh,0ech,056h,057h,0ffh,036h ; 0x44e7
        DB 03dh,000h,0ffh,076h,00ch,0ffh,076h,00ah,0ffh,076h,008h,0ffh,076h,006h,090h,00eh ; 0x44f7
        DB 0e8h,00bh,001h ; 0x4507  ; e8 -> 0x4615 rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,00ah,05fh,05eh,05dh,04dh,0cbh,045h,055h,08bh,0ech,056h,057h,0ffh,036h ; 0x450a
        DB 03dh,000h,0ffh,076h,008h,0ffh,076h,006h,090h,00eh,0e8h,073h,001h ; 0x451a  ; e8 -> 0x469a rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,006h,05fh,05eh,05dh,04dh,0cbh,045h,055h,08bh,0ech,056h,057h,0ffh,036h ; 0x4527
        DB 03dh,000h,0ffh,076h,00ch,0ffh,076h,00ah,0ffh,076h,008h,0ffh,076h,006h,090h,00eh ; 0x4537
        DB 0e8h,082h,001h ; 0x4547  ; e8 -> 0x46cc rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,00ah,05fh,05eh,05dh,04dh,0cbh ; 0x454a

F4552_MALLOC:
@Op1_4552$qnv:
        DB 045h,055h,08bh,0ech,056h,057h,0ffh,036h,03dh,000h,06ah,000h,0ffh,076h,006h,090h ; 0x4552
        DB 00eh,0e8h,068h,000h ; 0x4562  ; e8 -> 0x45ce rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,006h,05fh,05eh,05dh,04dh,0cbh ; 0x4566

F456E_FARREALT:
@Op1_456e$qnv:
        DB 045h,055h,08bh,0ech,056h,057h,0ffh,036h,03dh,000h,06ah,000h,0ffh,076h,00ah,0ffh ; 0x456e
        DB 076h,008h,0ffh,076h,006h,090h,00eh,0e8h,044h,001h ; 0x457e  ; e8 -> 0x46cc rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,00ah,05fh,05eh,05dh,04dh,0cbh,045h,055h,08bh,0ech,056h,057h,0ffh,036h ; 0x4588
        DB 03dh,000h,06ah,000h,0ffh,076h,008h,06ah,000h,0ffh,076h,006h,090h,00eh,0e8h,06ch ; 0x4598
        DB 000h ; 0x45a8  ; e8 -> 0x4615 rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,00ah,05fh,05eh,05dh,04dh,0cbh ; 0x45a9

F45B1_FARFREE:
@Op1_45b1$qnv:
        DB 045h,055h,08bh,0ech,056h,057h,0ffh,036h,03dh,000h,0ffh,076h,008h,0ffh,076h,006h ; 0x45b1
        DB 090h,00eh,0e8h,0d4h,000h ; 0x45c1  ; e8 -> 0x469a rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,006h,05fh,05eh,05dh,04dh,0cbh ; 0x45c6

F45CE_ALLOCCOR:
        DB 045h,055h,08bh,0ech,083h,0ech,006h,056h,057h,08bh,046h,006h,00bh,046h,008h,075h ; 0x45ce
        DB 006h,033h,0d2h,033h,0c0h,0ebh,02bh,0a1h,03dh,000h,089h,046h,0feh,08bh,046h,00ah ; 0x45de
        DB 0a3h,03dh,000h,08bh,056h,008h,08bh,046h,006h,056h,090h,00eh,0e8h,0a0h,0fbh ; 0x45ee  ; e8 -> 0x419d rel16 (self-resolves at final layout; L8)
        DB 05eh,08ch,046h,0fch,089h,07eh,0fah,08bh,046h,0feh,0a3h,03dh,000h,08bh,056h,0fch ; 0x45fd
        DB 08bh,046h,0fah,05fh,05eh,0c9h,04dh,0cbh,045h,055h,08bh,0ech,083h,0ech,00ah,056h ; 0x460d
        DB 057h,08bh,04eh,00ch,08bh,05eh,00ah,08bh,056h,008h,08bh,046h,006h,0e8h,004h,0edh ; 0x461d  ; e8 -> 0x3331 rel16 (self-resolves at final layout; L8)
        DB 089h,056h,0feh,089h,046h,0fch,00bh,046h,0feh,075h,006h,033h,0d2h,033h,0c0h,0ebh ; 0x462d
        DB 057h,0a1h,03dh,000h,089h,046h,0fah,08bh,046h,00eh,00dh,040h,000h,0a3h,03dh,000h ; 0x463d
        DB 08bh,056h,0feh,08bh,046h,0fch,056h,090h,00eh,0e8h,044h,0fbh ; 0x464d  ; e8 -> 0x419d rel16 (self-resolves at final layout; L8)
        DB 05eh,08ch,046h,0f8h,089h,07eh,0f6h,083h,07eh,0feh,000h,077h,023h,072h,006h,083h ; 0x4659
        DB 07eh,0fch,0ffh,073h,01bh,08bh,046h,0f6h,00bh,046h,0f8h,074h,013h,0ffh,076h,0fch ; 0x4669
        DB 06ah,000h,0ffh,076h,0f8h,0ffh,076h,0f6h,090h,00eh,0e8h,0dch,0c6h ; 0x4679  ; e8 -> 0x0d62 rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,008h,08bh,046h,0fah,0a3h,03dh,000h,08bh,056h,0f8h,08bh,046h,0f6h,05fh ; 0x4686
        DB 05eh,0c9h,04dh,0cbh ; 0x4696

F469A_FREECOR:
        DB 045h,055h,08bh,0ech,083h,0ech,002h,056h,057h,08bh,046h,006h,00bh,046h,008h,074h ; 0x469a
        DB 01ch,0a1h,03dh,000h,089h,046h,0feh,08bh,046h,00ah,0a3h,03dh,000h,0c4h,07eh,006h ; 0x46aa
        DB 056h,090h,00eh,0e8h,0edh,0fch ; 0x46ba  ; e8 -> 0x43ad rel16 (self-resolves at final layout; L8)
        DB 05eh,08bh,046h,0feh,0a3h,03dh,000h,05fh,05eh,0c9h,04dh,0cbh ; 0x46c0

F46CC_FARREALC:
        DB 045h,055h,08bh,0ech,083h,0ech,008h,056h,057h,08bh,046h,006h,00bh,046h,008h,075h ; 0x46cc
        DB 013h,0ffh,076h,00eh,0ffh,076h,00ch,0ffh,076h,00ah,00eh,0e8h,0e4h,0feh ; 0x46dc  ; e8 -> 0x45ce rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,006h,0e9h,0d4h,000h,08bh,046h,00ah,00bh,046h,00ch,075h,013h,0ffh,076h ; 0x46ea
        DB 00eh,0ffh,076h,008h,0ffh,076h,006h,00eh,0e8h,095h,0ffh ; 0x46fa  ; e8 -> 0x469a rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,006h,0e9h,0b5h,000h,083h,07eh,006h,000h,075h,03dh,0ffh,076h,008h ; 0x4705
        CALL    FAR PTR GLOBALHANDLE
; 0x4715 9a +st3 import KERNEL!21=GLOBALHANDLE EMITTED (9a at 0x4714; IMPORT.LIB; linker operand = target image)
        DB 089h,046h,0feh,00bh,0c0h,075h,003h,0e9h,09dh,000h,050h ; 0x4719
        CALL    FAR PTR GLOBALUNLOCK
; 0x4725 9a +st3 import KERNEL!19=GLOBALUNLOCK EMITTED (9a at 0x4724; IMPORT.LIB; linker operand = target image)
        DB 0ffh,076h,0feh,0ffh,076h,00ch,0ffh,076h,00ah,0b8h,002h,000h,00bh,006h,03dh,000h ; 0x4729
        DB 050h ; 0x4739
        CALL    FAR PTR GLOBALREALLOC
; 0x473b 9a +st3 import KERNEL!16=GLOBALREALLOC EMITTED (9a at 0x473a; IMPORT.LIB; linker operand = target image)
        DB 089h,046h,0feh,00bh,0c0h,074h,07ah,050h ; 0x473f
        CALL    FAR PTR GLOBALLOCK
; 0x4748 9a +st3 import KERNEL!18=GLOBALLOCK EMITTED (9a at 0x4747; IMPORT.LIB; linker operand = target image)
        DB 0ebh,076h,0ffh,076h,00eh,0ffh,076h,00ch,0ffh,076h,00ah,00eh,0e8h,073h,0feh ; 0x474c  ; e8 -> 0x45ce rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,006h,089h,056h,0feh,089h,046h,0fch,00bh,046h,0feh,074h,057h,0c4h,07eh ; 0x475b
        DB 006h,056h,090h,00eh,0e8h,025h,0fch ; 0x476b  ; e8 -> 0x4397 rel16 (self-resolves at final layout; L8)
        DB 05eh,089h,056h,0fah,089h,046h,0f8h,08bh,056h,00ch,08bh,046h,00ah,03bh,056h,0fah ; 0x4772
        DB 072h,00ch,077h,005h,03bh,046h,0f8h,076h,005h,08bh,046h,0f8h,0ebh,003h,08bh,046h ; 0x4782
        DB 00ah,050h,0ffh,076h,008h,0ffh,076h,006h,0ffh,076h,0feh,0ffh,076h,0fch,090h,00eh ; 0x4792
        DB 0e8h,06fh,0c5h ; 0x47a2  ; e8 -> 0x0d14 rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,00ah,0ffh,076h,00eh,0ffh,076h,008h,0ffh,076h,006h,00eh,0e8h,0e5h,0feh ; 0x47a5  ; e8 -> 0x469a rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,006h,08bh,056h,0feh,08bh,046h,0fch,0ebh,004h,033h,0d2h,033h,0c0h,05fh ; 0x47b5
        DB 05eh,0c9h,04dh,0cbh ; 0x47c5
@Op1_47c9$qnv:
; 085-mint16 boundary mint: label at the piece end (offset 0x2f7 == span end
; 0x47c9) - the F_SCOPY@/SCOPY@ byte (FSCOPY.OBJ's first byte, the seg-2
; thunk demands' target). Zero image bytes; the EXT27AM carrier row
; (scaffold (1,0x47c9)) is retired atomic (duplicate-public law).

_TEXT   ENDS
        END
