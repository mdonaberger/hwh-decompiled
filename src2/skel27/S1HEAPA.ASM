; S1HEAPA.ASM - MAIN16.DLL ord-1 cell [0x3cc8,0x446d) (1957 B of 24,581;
; seg-1 spine manifest lane 10 (s1-farheap) "far heap/new-handler/GlobalAlloc wrappers", ticket 004-s1-ctype-heap,
; org run 20261023-1236). DB-verbatim from the target image (the T00E8A2D
; law: 0FFh literal form; law comments on every non-obvious row). The far-new family + farfree wrappers + new-handler + stack/heap engine
; heads. CWL members vnewf/new/newf/h_chkstk/asmmem carry small vintage skew
; (1-29 B, skew map in the readout) so the whole region is DB-verbatim.
;
; FIXUPS (target cell = 3 records):
;   st3 internal (55,0x3cb6) @0x3cdc -> REAL CALL FAR PTR @Op55_3cb6$qnv (cand-proven: internal POINTER image = ff ff 00 00).
;   DEBT st5 (KERNEL,0x0071 import __AHSHIFT) @0x3efe G2 (image-verbatim literal; record parity on the G2 ledger).
;   st3 internal (55,0x3cb6) @0x3f2a -> REAL CALL FAR PTR @Op55_3cb6$qnv (cand-proven: internal POINTER image = ff ff 00 00).
; LAWS: L8 (the 0e e8 near-call rows are the SHIPPED image's own resolved
; rewrites; verbatim, rel16 self-resolves at the final layout); L9 (image
; parity outranks record parity: non-st3 sites are image-verbatim literals,
; records file on the G2 ledger as DEBT rows); R5 n/a.
; SEGDEF BYTE (lane-9 seam even 0x3cc8; the TLINK pad law: BYTE never aligns up).
;
; Gate: obj_gate ASM-mode GATED 0 vs iso_extract/MAIN16.DLL ord-1
; [0x3cc8,0x446d).  Compile: TASM /ml /t (S27CUT.BAT lane line).
; WIRING (CEO applies): lane-10 head: 0x3cc8 after lane 9's island cell (ends 0x3cc8 even),
; before WINMEM.OBJ (lands 0x446d odd). Segdef BYTE.
; MINTS 004-st3-mint (fn=0, data=1, record-demand asserted):
;   @Op1_3fbe$qnv@0x3fbe
; MINTS 092-mintall16 (fn=3, data=5; the 114-name carrier-vacate mint, iso-true):
;   @Op1_3cc8$qnv@0x0 (iso-true 0001:3cc8)
;   @FarFree$qnv@0x2c2 (iso-true 0001:3f8a)
;   @FarFree$qnvt1@0x2c2 (iso-true 0001:3f8a)
;   @Op1_3fa4$qnv@0x2dc (iso-true 0001:3fa4)
;   @FarAlloc$qus@0x362 (iso-true 0001:402a)
;   @MenuEntry@0$bnew$qui@0x362 (iso-true 0001:402a)
;   @FarAllocW$qus@0x3b8 (iso-true 0001:4080)
;   @Op1_4080$qnv@0x3b8 (iso-true 0001:4080)


        .286

        EXTRN   @Op55_3cb6$qnv:FAR
        PUBLIC  @Op1_3fec$qnv
        PUBLIC  @Op1_4000$qnv
        PUBLIC  @Op1_3f8a$qnv
        PUBLIC  @Op1_402a$qnv
        PUBLIC  @Op1_4106$qnv
        PUBLIC  _O1_3f8a
        PUBLIC  _O1_402a
        PUBLIC  F_CHKSTK@
_TEXT   SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

        PUBLIC  @Op1_3fbe$qnv
        PUBLIC  @Op1_3cc8$qnv
        PUBLIC  @FarFree$qnv
        PUBLIC  @FarFree$qnvt1
        PUBLIC  @Op1_3fa4$qnv
        PUBLIC  @FarAlloc$qus
        PUBLIC  @MenuEntry@0$bnew$qui
        PUBLIC  @FarAllocW$qus
        PUBLIC  @Op1_4080$qnv


F3CC8_FARHEAP:
@Op1_3cc8$qnv:
        DB 045h,055h,08bh,0ech,083h,0ech,01ch,056h,057h,0c7h,046h,0f4h,001h,000h,0c7h,046h ; 0x3cc8
        DB 0f2h,000h,000h ; 0x3cd8
        CALL    FAR PTR @Op55_3cb6$qnv
; 0x3cdc 9a +st3 internal (55,0x3cb6) EMITTED (9a at 0x3cdb; EXTRN FAR; linker operand = target ff ff 00 00)
        DB 08bh,0d8h,08eh,0c2h,026h,08bh,057h,002h,026h,08bh,007h,089h,056h,0f0h,089h,046h ; 0x3ce0
        DB 0eeh,08dh,046h,012h,08ch,056h,0feh,089h,046h,0fch,0f6h,046h,010h,001h,074h,01ch ; 0x3cf0
        DB 083h,046h,0fch,004h,0c4h,05eh,0fch,026h,08bh,057h,0feh,026h,08bh,047h,0fch,089h ; 0x3d00
        DB 056h,0f8h,089h,046h,0f6h,00bh,046h,0f8h,075h,01bh,0ebh,014h,083h,046h,0fch,002h ; 0x3d10
        DB 0c4h,05eh,0fch,026h,08bh,047h,0feh,089h,046h,0fah,083h,07eh,0fah,000h,075h,005h ; 0x3d20
        DB 0c7h,046h,0f4h,000h,000h,0f6h,046h,010h,010h,074h,005h,0c7h,046h,0f2h,004h,000h ; 0x3d30
        DB 08bh,046h,006h,00bh,046h,008h,074h,003h,0e9h,0c4h,000h,0f6h,046h,010h,040h,074h ; 0x3d40
        DB 079h,083h,046h,0f2h,002h,08bh,05eh,00ah,033h,0c9h,08bh,056h,00eh,08bh,046h,00ch ; 0x3d50
        DB 0e8h,0ceh,0f5h ; 0x3d60  ; e8 -> 0x3331 rel16 (self-resolves at final layout; L8)
        DB 003h,046h,0f2h,083h,0d2h,000h,003h,046h,00ah,083h,0d2h,000h,052h,050h,090h,00eh ; 0x3d63
        DB 0e8h,074h,003h ; 0x3d73  ; e8 -> 0x40ea rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,004h,089h,056h,008h,089h,046h,006h,00bh,046h,008h,075h,003h,0e9h,081h ; 0x3d76
        DB 000h,06ah,000h,0ffh,076h,00ah,06ah,001h,06ah,000h,0e8h,0ffh,0f4h ; 0x3d86  ; e8 -> 0x3292 rel16 (self-resolves at final layout; L8)
        DB 089h,046h,0e8h,08bh,046h ; 0x3d93  ; e8 -> 0x8423 rel16 (self-resolves at final layout; L8)
        DB 006h,089h,046h,0eah,0ebh,006h,08bh,046h,00ah,001h,046h,0e8h,08bh,046h ; 0x3d98  ; e8 -> 0x8431 rel16 (self-resolves at final layout; L8)
        DB 0f2h,003h,046h,0eah,03bh,046h,0e8h,077h,0efh ; 0x3da6  ; e8 -> 0x2d26 rel16 (self-resolves at final layout; L8)
        DB 08bh,046h,0e8h,02bh,046h ; 0x3daf  ; e8 -> 0x83df rel16 (self-resolves at final layout; L8)
        DB 0eah,02bh,046h,0f2h,001h,046h,006h,0c4h,05eh,006h,08bh,046h,0eah,026h,089h,007h ; 0x3db4
        DB 083h,046h,006h,002h,0ebh,045h,08bh,05eh,00ah,033h,0c9h,08bh,056h,00eh,08bh,046h ; 0x3dc4
        DB 00ch,0e8h,059h,0f5h ; 0x3dd4  ; e8 -> 0x3331 rel16 (self-resolves at final layout; L8)
        DB 003h,046h,0f2h,083h,0d2h,000h,089h,056h,0e6h,089h,046h,0e4h,083h,07eh,0e6h,000h ; 0x3dd8
        DB 072h,00ah,077h,01ch,083h,07eh,0e4h,0ffh,076h,002h,0ebh,014h,0ffh,076h,0e4h,090h ; 0x3de8
        DB 00eh,0e8h,084h,002h ; 0x3df8  ; e8 -> 0x4080 rel16 (self-resolves at final layout; L8)
        DB 059h,089h,056h,008h,089h,046h,006h,00bh,046h,008h,075h,007h,033h,0d2h,033h,0c0h ; 0x3dfc
        DB 0e9h,035h,001h,0f6h,046h,010h,010h,074h,014h,0c4h,05eh,006h,08bh,056h,00eh,08bh ; 0x3e0c
        DB 046h,00ch,026h,089h,057h,002h,026h,089h,007h,083h,046h,006h,004h,083h,07eh,0f4h ; 0x3e1c
        DB 000h,075h,003h,0e9h,0f1h,000h,08bh,046h,010h,025h,0a7h,001h,089h,046h,0eah,0f6h ; 0x3e2c
        DB 046h,010h,080h,074h,005h,081h,066h,0eah,0ffh,0feh,08bh,056h,008h,08bh,046h,006h ; 0x3e3c
        DB 089h,056h,0e8h,089h,046h ; 0x3e4c  ; e8 -> 0x84da rel16 (self-resolves at final layout; L8)
        DB 0e6h,0e9h,0b0h,000h,08bh,046h,0eah,089h,046h,0ech,0b9h,010h,000h,0bbh,049h,03fh ; 0x3e51
        DB 02eh,08bh,007h,03bh,046h,0ech,074h,007h,083h,0c3h,002h,0e2h,0f3h,0ebh,07dh,02eh ; 0x3e61
        DB 0ffh,067h,020h,0ffh,076h,0e8h,0ffh,076h ; 0x3e71  ; e8 -> 0xb578 rel16 (self-resolves at final layout; L8)
        DB 0e6h,0ffh,056h,0fah,0ebh,009h,0ffh,076h,0e8h,0ffh,076h ; 0x3e79  ; e8 -> 0xb583 rel16 (self-resolves at final layout; L8)
        DB 0e6h,0ffh,05eh,0f6h,083h,0c4h,004h,0ebh,065h,0ffh,076h,0e8h,0ffh,076h ; 0x3e84  ; e8 -> 0xb591 rel16 (self-resolves at final layout; L8)
        DB 0e6h,0ffh,056h,0fah,0ebh,009h,0ffh,076h,0e8h,0ffh,076h ; 0x3e92  ; e8 -> 0xb59c rel16 (self-resolves at final layout; L8)
        DB 0e6h,0ffh,05eh,0f6h,0ebh,04fh,01eh,056h,0c5h,076h,0e6h,0ffh,056h,0fah,05eh,01fh ; 0x3e9d
        DB 0ebh,043h,01eh,056h,0c5h,076h,0e6h,0ffh,05eh,0f6h,05eh,01fh,0ebh,037h,01eh,056h ; 0x3ead
        DB 0c5h,076h,0e6h,0ffh,056h,0fah,05eh,01fh,0ebh,02bh,01eh,056h,0c5h,076h,0e6h,0ffh ; 0x3ebd
        DB 05eh,0f6h,05eh,01fh,0ebh,01fh,01eh,056h,0c5h,076h,0e6h,0ffh,056h,0fah,05eh,01fh ; 0x3ecd
        DB 0ebh,013h,01eh,056h,0c5h,076h,0e6h,053h,05bh,0ffh,05eh,0f6h,05eh,01fh,0ebh,005h ; 0x3edd
        DB 090h,00eh,0e8h,0b4h,009h ; 0x3eed  ; e8 -> 0x48a6 rel16 (self-resolves at final layout; L8)
        DB 08bh,046h,00ah,033h,0d2h,001h,046h,0e6h,083h,0d2h,000h,0b9h ; 0x3ef2
        DB 0ffh,0ffh ; 0x3efe  [DEBT st5 (KERNEL,0x0071 import __AHSHIFT) G2]
        DB 0d3h,0e2h,001h,056h,0e8h,08bh,046h ; 0x3f00  ; e8 -> 0x8592 rel16 (self-resolves at final layout; L8)
        DB 00eh,08bh,056h,00ch,083h,06eh,00ch,001h,083h,05eh,00eh,000h,00bh,0c0h,076h,003h ; 0x3f07
        DB 0e9h,03bh,0ffh,075h,007h,00bh,0d2h,076h,003h,0e9h,032h,0ffh,0f6h,046h,011h,002h ; 0x3f17
        DB 074h,015h ; 0x3f27
        CALL    FAR PTR @Op55_3cb6$qnv
; 0x3f2a 9a +st3 internal (55,0x3cb6) EMITTED (9a at 0x3f29; EXTRN FAR; linker operand = target ff ff 00 00)
        DB 08bh,05eh,0f0h,08bh,04eh,0eeh,08eh,0c2h,093h,026h,089h,047h,002h,026h,089h,00fh ; 0x3f2e
        DB 08bh,056h,008h,08bh,046h,006h,05fh,05eh,0c9h,04dh,0cbh,004h,000h,005h,000h,006h ; 0x3f3e
        DB 000h,007h,000h,024h,000h,025h,000h,084h,000h,085h,000h,086h,000h,087h,000h,0a4h ; 0x3f4e
        DB 000h,0a5h,000h,006h,001h,007h,001h,024h,001h,025h,001h,074h,03eh,07fh,03eh,08dh ; 0x3f5e
        DB 03eh,098h,03eh,08dh,03eh,098h,03eh,0a3h,03eh,0afh,03eh,0bbh,03eh,0c7h,03eh,0d3h ; 0x3f6e
        DB 03eh,0dfh,03eh,08dh,03eh,098h,03eh,08dh,03eh,098h,03eh,000h ; 0x3f7e

F3F8A_FARFREE1:
@Op1_3f8a$qnv:
_O1_3f8a:
@FarFree$qnvt1:
@FarFree$qnv:
        DB      045h, 055h, 08Bh, 0ECh, 056h, 057h, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 090h, 00Eh, 0E8h, 016h  ; 0x3f8a | 0x3f8a | 0x3f8a
        DB 006h ; 0x3f9a  ; e8 -> 0x45b1 rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,004h,05fh,05eh,05dh,04dh,0cbh,000h ; 0x3f9b

F3FA4_FARFREE2:
@Op1_3fa4$qnv:
        DB 045h,055h,08bh,0ech,056h,057h,0ffh,076h,008h,0ffh,076h,006h,090h,00eh,0e8h,0d5h ; 0x3fa4
        DB 0ffh ; 0x3fb4  ; e8 -> 0x3f8a rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,004h,05fh,05eh,05dh,04dh,0cbh,000h ; 0x3fb5

F3FBE_SETNEWH:
@Op1_3fbe$qnv:
        DB 045h,055h,08bh,0ech,083h,0ech,004h,056h,057h,08bh,016h,0bah,050h,0a1h,0b8h,050h ; 0x3fbe
        DB 089h,056h,0feh,089h,046h,0fch,08bh,056h,008h,08bh,046h,006h,089h,016h,0bah,050h ; 0x3fce
        DB      0A3h, 0B8h, 050h, 08Bh, 056h, 0FEh, 08Bh, 046h, 0FCh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh  ; 0x3fde | 0x3fde
@Op1_3fec$qnv:
        DB      056h, 057h  ; 0x3fec
        DB 06ah,040h,090h,00eh,0e8h,05dh,005h ; 0x3fee  ; e8 -> 0x4552 rel16 (self-resolves at final layout; L8)
        DB 059h,089h,016h,0beh,050h,0a3h,0bch,050h,05fh,05eh,0cbh ; 0x3ff5

F4000_NEWRELSE:
@Op1_4000$qnv:
        DB      056h, 057h, 0A1h, 0BCh, 050h, 00Bh, 006h, 0BEh, 050h, 074h, 01Ch, 0FFh, 036h, 0BEh, 050h, 0FFh  ; 0x4000 | 0x4000
        DB 036h,0bch,050h,090h,00eh,0e8h,099h,005h ; 0x4010  ; e8 -> 0x45b1 rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,004h,0c7h,006h,0beh,050h,000h,000h,0c7h,006h,0bch,050h,000h,000h,05fh ; 0x4018
        DB 05eh,0cbh ; 0x4028

F402A_MALLOCRT:
@Op1_402a$qnv:
_O1_402a:
@MenuEntry@0$bnew$qui:
@FarAlloc$qus:
        DB      045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 004h, 056h, 057h, 0C7h, 046h, 0FEh, 000h, 000h, 0C7h, 046h  ; 0x402a | 0x402a | 0x402a
        DB 0fch,000h,000h,083h,07eh,006h,000h,074h,005h,08bh,046h,006h,0ebh,003h,0b8h,001h ; 0x403a
        DB 000h,089h,046h,006h,0ebh,008h,00eh,0e8h,0ach,0ffh ; 0x404a  ; e8 -> 0x4000 rel16 (self-resolves at final layout; L8)
        DB 0ffh,01eh,0b8h,050h,0ffh,076h,006h,090h,00eh,0e8h,0f2h,004h ; 0x4054  ; e8 -> 0x4552 rel16 (self-resolves at final layout; L8)
        DB 059h,089h,056h,0feh,089h,046h,0fch,00bh,0c2h,075h,009h,0a1h,0b8h,050h,00bh,006h ; 0x4060
        DB 0bah,050h,075h,0dch,08bh,056h,0feh,08bh,046h,0fch,05fh,05eh,0c9h,04dh,0cbh,000h ; 0x4070

F4080_MALLOCW:
@Op1_4080$qnv:
@FarAllocW$qus:
        DB 045h,055h,08bh,0ech,056h,057h,0ffh,076h,006h,090h,00eh,0e8h,09ch,0ffh ; 0x4080  ; e8 -> 0x402a rel16 (self-resolves at final layout; L8)
        DB 059h,05fh,05eh,05dh,04dh,0cbh ; 0x408e

F4094_REALLOCRT:
        DB 045h,055h,08bh,0ech,083h,0ech,004h,056h,057h,08bh,046h,006h,00bh,046h,008h,074h ; 0x4094
        DB 008h,08bh,056h,008h,08bh,046h,006h,0ebh,005h,033h,0d2h,0b8h,001h,000h,089h,056h ; 0x40a4
        DB 008h,089h,046h,006h,0ebh,004h,0ffh,01eh,0b8h,050h,0ffh,076h,008h,0ffh,076h,006h ; 0x40b4
        DB 090h,00eh,0e8h,009h,004h ; 0x40c4  ; e8 -> 0x44d2 rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,004h,089h,056h,0feh,089h,046h,0fch,00bh,0c2h,075h,009h,0a1h,0b8h,050h ; 0x40c9
        DB 00bh,006h,0bah,050h,075h,0dbh,08bh,056h,0feh,08bh,046h,0fch,05fh,05eh,0c9h,04dh ; 0x40d9
        DB 0cbh ; 0x40e9

F40EA_REALLOCW:
        DB 045h,055h,08bh,0ech,056h,057h,0ffh,076h,008h,0ffh,076h,006h,090h,00eh,0e8h,099h ; 0x40ea
        DB 0ffh ; 0x40fa  ; e8 -> 0x4094 rel16 (self-resolves at final layout; L8)
        DB 083h,0c4h,004h,05fh,05eh,05dh,04dh,0cbh,05bh,00eh,053h ; 0x40fb

F4106_STKCHK:
@Op1_4106$qnv:
F_CHKSTK@:
        DB      05Bh, 05Ah, 02Bh, 0C4h, 073h, 014h, 0F7h, 0D8h, 036h, 08Bh, 00Eh, 00Ah, 000h, 081h, 0C1h, 040h  ; 0x4106 | 0x4106 | 0x4106
        DB 004h,03bh,0c1h,076h,005h,08bh,0e0h,052h,053h,0cbh,0b8h,003h,000h,050h,01eh,0b8h ; 0x4116
        DB 014h,04ah,050h,090h,00eh,0e8h,002h,00fh ; 0x4126  ; e8 -> 0x5030 rel16 (self-resolves at final layout; L8)

F412E_STKLOW:
        DB 056h,057h,08ch,0dah,0b8h,0c0h,050h,05fh,05eh,0cbh ; 0x412e

F4138_STKLIM:
        DB 052h,050h,090h,00eh,0e8h,0efh,0ffh ; 0x4138  ; e8 -> 0x412e rel16 (self-resolves at final layout; L8)
        DB 08eh,0c2h,08bh,0f8h,058h,05ah,0c3h,006h,057h,0e8h,0edh,0ffh ; 0x413f  ; e8 -> 0x4138 rel16 (self-resolves at final layout; L8)
        DB 033h,0c0h,026h,089h,005h,026h,089h,045h,002h,026h,089h,045h,004h,05fh,007h,0cbh ; 0x414b
        DB 045h,055h,08bh,0ech,083h,0ech,004h,056h,057h,006h,057h,0e8h,0cfh,0ffh ; 0x415b  ; e8 -> 0x4138 rel16 (self-resolves at final layout; L8)
        DB 08ch,046h,0feh,089h,07eh,0fch,026h,0c4h,03dh,0ebh,00eh,026h,0ffh,035h,026h,0ffh ; 0x4169
        DB 075h,002h,090h,00eh,0e8h,027h,003h ; 0x4179  ; e8 -> 0x44a7 rel16 (self-resolves at final layout; L8)
        DB 007h,05fh,08ch,0c0h,00bh,0c7h,075h,0ech,0c4h,07eh,0fch,026h,089h,005h,026h,089h ; 0x4180
        DB 045h,002h,026h,089h,045h,004h,05fh,05eh,08bh,0e5h,05dh,04dh,0cbh ; 0x4190

F419D_HEAPALC:
        DB 045h,055h,08bh,0ech,083h,0ech,018h,089h,056h,0f6h,089h,046h,0f4h,08bh,00eh,03dh ; 0x419d
        DB 000h,081h,0e1h,0bfh,0dfh,075h,02bh,005h,007h,000h,083h,0d2h,000h,024h,0fch,083h ; 0x41ad
        DB 0fah,000h,075h,01eh,089h,046h,0feh,0e8h,071h,0ffh ; 0x41bd  ; e8 -> 0x4138 rel16 (self-resolves at final layout; L8)
        DB 08ch,046h,0fah,089h,07eh,0f8h,08ch,0c0h,00bh,0c7h,074h,00ch,08bh,046h,0feh,0c4h ; 0x41c7
        DB 07eh,0f8h,026h,0c4h,03dh,0e9h,0a3h,000h,0e9h,02ah,001h,01eh,08ch,046h,0f2h,089h ; 0x41d7
        DB 07eh,0f0h,083h,0efh,004h,026h,08bh,07dh,002h,08ch,046h,0eeh,089h,07eh,0ech,0c5h ; 0x41e7
        DB 076h,0f8h,08bh,04ch,002h,08bh,01ch,08ch,0c0h,03bh,0c1h,075h,004h,03bh,0fbh,074h ; 0x41f7
        DB 05fh,026h,08bh,04dh,002h,026h,08bh,01dh,089h,04eh,0eah,089h,05eh,0e8h,08bh,0c1h ; 0x4207  ; e8 -> 0x03a2 rel16 (self-resolves at final layout; L8)
        DB 00bh,0c3h,074h,012h,08eh,0d9h,08bh,0f3h,026h,08bh,055h,006h,026h,08bh,045h,004h ; 0x4217
        DB 089h,054h,006h,089h,044h,004h,026h,08bh,055h,006h,026h,08bh,075h,004h,08eh,0dah ; 0x4227
        DB 089h,04ch,002h,089h,01ch,026h,0c7h,045h,006h,000h,000h,026h,0c7h,045h,004h,000h ; 0x4237
        DB 000h,0c5h,076h,0f8h,08bh,04ch,002h,08bh,01ch,026h,089h,04dh,002h,026h,089h,01dh ; 0x4247
        DB 08eh,0d9h,08ch,047h,006h,089h,07fh,004h,08eh,05eh,0fah,08ch,044h,002h,089h,03ch ; 0x4257
        DB 08eh,046h,0f2h,08bh,07eh,0f0h,01fh,0e9h,0aeh,000h,026h,039h,045h,00ch,072h,008h ; 0x4267
        DB 0e8h,0b5h,000h ; 0x4277  ; e8 -> 0x432f rel16 (self-resolves at final layout; L8)
        DB 073h,003h,0e9h,063h,0ffh,026h,0c4h,03dh,08ch,0c2h,00bh,0d7h,075h,0e9h,08bh,046h ; 0x427a
        DB 0feh,03dh,0f0h,00fh,077h,069h,0b8h,000h,010h,050h,033h,0d2h,090h,00eh,0e8h,0d2h ; 0x428a
        DB 001h ; 0x429a  ; e8 -> 0x446d rel16 (self-resolves at final layout; L8)
        DB 08eh,0c2h,08bh,0f8h,05bh,08ch,0c0h,00bh,0c7h,074h,064h,01eh,0c5h,076h,0f8h,0c5h ; 0x429b
        DB 034h,026h,089h,035h,026h,08ch,05dh,002h,08ch,0d8h,00bh,0c6h,074h,006h,089h,07ch ; 0x42ab
        DB 004h,08ch,044h,006h,0c5h,076h,0f8h,0ffh,044h,004h,089h,03ch,08ch,044h,002h,01fh ; 0x42bb
        DB 033h,0c0h,026h,089h,045h,004h,026h,089h,045h,006h,026h,089h,041h,0feh,026h,089h ; 0x42cb
        DB 05dh,008h,083h,0ebh,010h,026h,089h,05dh,00ch,08dh,075h,00eh,026h,089h,075h,00ah ; 0x42db
        DB 043h,026h,089h,01ch,026h,089h,044h,002h,08bh,046h,0feh,0e9h,0ddh,0feh,033h,0d2h ; 0x42eb
        DB 005h,00fh,001h,083h,0d2h,000h,083h,0fah,000h,075h,006h,032h,0c0h,0ebh,089h,0ebh ; 0x42fb
        DB 00fh,08bh,056h,0f6h,08bh,046h,0f4h,090h,00eh,0e8h,056h,001h ; 0x430b  ; e8 -> 0x446d rel16 (self-resolves at final layout; L8)
        DB 00bh,0c0h,075h,009h,08eh,0c2h,08bh,0f8h,08bh,0e5h,05dh,04dh,0cbh,090h,00eh,0e8h ; 0x4317
        DB 07eh,001h ; 0x4327  ; e8 -> 0x44a7 rel16 (self-resolves at final layout; L8)
        DB 033h,0d2h,033h,0c0h,0ebh,0ech ; 0x4329

F432F_HEAPSPLT:
        DB 026h,08bh,05dh,00ah,08dh,055h,00ah,026h,08bh,037h,04eh,03bh,0c6h,076h,022h,026h ; 0x432f
        DB 08bh,008h,0f6h,0c1h,001h,074h,00eh,049h,026h,001h,00fh,026h,08bh,048h,002h,026h ; 0x433f
        DB 089h,04fh,002h,0ebh,0e2h,08dh,057h,002h,026h,08bh,05fh,002h,00bh,0dbh,075h,0d7h ; 0x434f
        DB 0c3h,026h,029h,045h,00ch,026h,08bh,00fh,049h,02bh,0c8h,074h,016h,08bh,0d7h,08bh ; 0x435f
        DB 0fbh,003h,0f9h,026h,089h,005h,026h,089h,055h,002h,041h,026h,089h,00fh,083h,0c7h ; 0x436f
        DB 004h,0f9h,0c3h,026h,0ffh,00fh,026h,08bh,04fh,002h,026h,089h,07fh,002h,08bh,0fah ; 0x437f
        DB 026h,089h,00dh,08dh,07fh,004h,0f9h,0c3h ; 0x438f

F4397_HEAPMSZ:
        DB 00bh,0ffh,074h,00ch,083h,0efh,004h,033h,0d2h,026h,08bh,005h,02dh,004h,000h,0cbh ; 0x4397
        DB 090h,00eh,0e8h,012h,001h ; 0x43a7  ; e8 -> 0x44be rel16 (self-resolves at final layout; L8)
        DB 0cbh ; 0x43ac

F43AD_HEAPFRE:
        DB 045h,055h,08bh,0ech,083h,0ech,004h,00bh,0ffh,074h,034h,006h,057h,0e8h,07bh,0fdh ; 0x43ad  ; e8 -> 0x4138 rel16 (self-resolves at final layout; L8)
        DB 08ch,046h,0feh,089h,07eh,0fch,05fh,007h,083h,0efh,004h,026h,08bh,05dh,002h,026h ; 0x43bd
        DB 08bh,005h,026h,001h,047h,00ch,026h,08bh,047h,008h,02dh,010h,000h,026h,03bh,047h ; 0x43cd
        DB 00ch,074h,028h,026h,0ffh,005h,08dh,057h,00ah,026h,08bh,077h,00ah,0ebh,00dh,0ebh ; 0x43dd
        DB 075h,03bh,0f7h,077h,00bh,08dh,054h,002h,026h,08bh,074h,002h,00bh,0f6h,075h,0f1h ; 0x43ed
        DB 026h,089h,075h,002h,08bh,0f2h,026h,089h,03ch,0ebh,060h,006h,057h,0c4h,07eh,0fch ; 0x43fd
        DB 026h,083h,07dh,004h,001h,05fh,007h,076h,0cah,01eh,026h,0c5h,037h,08ch,0d8h,026h ; 0x440d
        DB 08bh,07fh,004h,026h,08bh,057h,006h,00bh,0c6h,074h,006h,089h,07ch,004h,089h,054h ; 0x441d
        DB 006h,08ch,0d9h,08eh,0dah,00bh,0d7h,074h,01ah,089h,035h,089h,04dh,002h,01fh,08bh ; 0x442d
        DB 0fbh,090h,00eh,0e8h,064h,000h ; 0x443d  ; e8 -> 0x44a7 rel16 (self-resolves at final layout; L8)
        DB 006h,057h,0c4h,07eh,0fch,026h,0ffh,04dh,004h,05fh,007h,0ebh,018h,01fh,006h,057h ; 0x4443
        DB 0c4h,07eh,0fch,026h,089h,035h,026h,089h,04dh,002h,05fh,007h,0ebh,0dbh,0ebh,005h ; 0x4453
        DB 090h,00eh,0e8h,03fh,000h ; 0x4463  ; e8 -> 0x44a7 rel16 (self-resolves at final layout; L8)
        DB 08bh,0e5h,05dh,04dh,0cbh ; 0x4468

_TEXT   ENDS
        END
