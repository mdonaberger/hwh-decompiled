; H55E.ASM - HH16 ord-40 (SEG40C) variant of src2/skel27/T55E.ASM
; [0xefd,0x1ada) 3037 B. Ticket 003-task-skel43-widen (org 20261022-2100,
; lane Skel43Widen). Bytes = the M16 cell with the twin DGROUP immediates
; bound to HH16's values (0 sites, re-measured this session; class
; law A: HH=M16+0x1AE/UN=M16-0x640, B: HH=M16+0x3D74/UN=M16+0x345C);
; every other byte identical. Provider publics ACTIVE and re-pinned
; to EXE coordinates (the @Op40_045d-class names answer SEG41C's
; EXTRNs from the REAL SEG40C code; the pinning law checks them in
; the gate). Gate:
;   python3 src2/skel43/../skel27/obj_gate.py --target iso_extract/HH16.EXE --ordinal 40 \
;       --asm src2/skel43/H55E.ASM=0xefd-0x1ada
; T0EFD1ADA.ASM - MAIN16 ord-55 cell [0x0efd,0x1ada) (3037 B of 15,716; seg 55 gid 0x11b0). TRUE TRIPLE:
; one cell set serves MAIN16-55 + HH16-40 + UNLOCK-40
; (47,148 B per pass; pairwise 99.76%, the only deltas the
; 19 x 2-B DGROUP-immediate runs - literal-debt rows).
; Session-19 LAW: DB-verbatim + far-call mnemonics only;
; gated by src2/skel27/obj_gate.py --asm. Ticket 002, run
; 20261022-1903, lane Ord55Triple. WIRED 20261022 (ticket 006-task-megawire).

        .286

; PROVIDERS (EXTRN demanded by this cell's far calls):
        EXTRN   @Op1_0e00$qnv:FAR
        EXTRN   @Op1_14db$qnv:FAR
        EXTRN   @Op1_1b2b$qnv:FAR
        EXTRN   @Op40_0994$qnv:FAR
        EXTRN   @Op1_13c2$qnv:FAR
        EXTRN   @Op40_0da8$qnv:FAR

; wiring 20261022 (ticket 006-task-megawire): the parked ord-56 cells'
; 3 far records (sites 042d/04e5/059a) bind this public at the link;
; zero bytes (label only). RESTORED 2026-10-22 (ticket 004-task-grammar-
; debt): the gate's ASM grammar now parses mangled names and pins
; @Op40_<off>$qnv labels to their offsets.
        PUBLIC  @Op40_18c9$qnv
        PUBLIC  @Op40_1802$qnv
        PUBLIC  @Op40_185f$qnv
        PUBLIC  @Op40_14ca$qnv
        PUBLIC  @Op40_14e2$qnv
        PUBLIC  @Op40_14fa$qnv
        PUBLIC  @Op40_1a93$qnv

SEG40C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG40C

Z0EFD:
        DB 055h, 08Bh, 0ECh, 083h, 0ECh, 004h, 056h, 057h, 016h ; 0x0efd
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x000a 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 047h, 006h ; 0x0f0b
        DB 089h, 046h, 0FEh, 01Eh, 08Eh, 05Eh, 0FEh, 08Bh, 046h, 010h, 025h, 001h, 000h, 089h, 046h, 0FCh ; 0x0f1b
        DB 0F6h, 046h, 010h, 004h, 074h, 004h, 083h, 04Eh, 0FCh, 002h, 0F6h, 046h, 010h, 002h, 074h, 00Eh ; 0x0f2b
        DB 083h, 04Eh, 0FCh, 004h, 0F6h, 046h, 011h, 001h, 075h, 004h, 083h, 04Eh, 0FCh, 020h, 0F6h, 046h ; 0x0f3b
        DB 010h, 020h, 074h, 004h, 083h, 04Eh, 0FCh, 008h, 0F6h, 046h, 010h, 080h, 074h, 004h, 083h, 04Eh ; 0x0f4b
        DB 0FCh, 010h, 0F6h, 046h, 011h, 010h, 075h, 003h, 0E9h, 058h, 001h, 08Bh, 05Eh, 0FCh, 083h, 0FBh ; 0x0f5b
        DB 017h, 076h, 003h, 0E9h, 076h, 002h, 003h, 0DBh, 02Eh, 0FFh, 0A7h, 01Ch, 012h, 0FFh, 076h, 008h ; 0x0f6b
        DB 06Ah, 000h, 0FFh, 076h, 004h, 0FFh, 056h, 00Ch, 083h, 0C4h, 006h, 0E9h, 05Eh, 002h, 0FFh, 076h ; 0x0f7b
        DB 008h, 06Ah, 000h, 0FFh, 076h, 004h, 0FFh, 05Eh, 00Ch, 083h, 0C4h, 006h, 0E9h, 04Dh, 002h, 0FFh ; 0x0f8b
        DB 076h, 00Ah, 0FFh, 076h, 008h, 06Ah, 000h, 0FFh, 076h, 006h, 0FFh, 076h, 004h, 0FFh, 056h, 00Ch ; 0x0f9b
        DB 0EBh, 011h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 06Ah, 000h, 0FFh, 076h, 006h, 0FFh, 076h, 004h ; 0x0fab
        DB 0FFh, 05Eh, 00Ch, 083h, 0C4h, 00Ah, 0E9h, 023h, 002h, 06Ah, 000h, 0FFh, 076h, 008h, 0FFh, 076h ; 0x0fbb
        DB 004h, 0FFh, 056h, 00Ch, 0E9h, 015h, 002h, 06Ah, 000h, 0FFh, 076h, 008h, 0FFh, 076h, 004h, 0FFh ; 0x0fcb
        DB 05Eh, 00Ch, 0E9h, 007h, 002h, 06Ah, 000h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 006h ; 0x0fdb
        DB 0FFh, 076h, 004h, 0FFh, 056h, 00Ch, 0EBh, 011h, 06Ah, 000h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h ; 0x0feb
        DB 0FFh, 076h, 006h, 0FFh, 076h, 004h, 0FFh, 05Eh, 00Ch, 0E9h, 0E0h, 001h, 08Bh, 056h, 004h, 08Bh ; 0x0ffb
        DB 05Eh, 008h, 033h, 0C0h, 053h, 05Bh, 0FFh, 056h, 00Ch, 0E9h, 0D0h, 001h, 0FFh, 076h, 00Ah, 0FFh ; 0x100b
        DB 076h, 008h, 0FFh, 076h, 006h, 0FFh, 076h, 004h, 033h, 0C0h, 0FFh, 056h, 00Ch, 0E9h, 0BCh, 001h ; 0x101b
        DB 08Bh, 076h, 004h, 0FFh, 076h, 008h, 06Ah, 000h, 0FFh, 056h, 00Ch, 083h, 0C4h, 004h, 0E9h, 0ABh ; 0x102b
        DB 001h, 08Bh, 076h, 004h, 0FFh, 076h, 008h, 06Ah, 000h, 0FFh, 05Eh, 00Ch, 083h, 0C4h, 004h, 0E9h ; 0x103b
        DB 09Ah, 001h, 01Eh, 0C5h, 076h, 004h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 06Ah, 000h, 0FFh, 056h ; 0x104b
        DB 00Ch, 083h, 0C4h, 006h, 01Fh, 0E9h, 084h, 001h, 01Eh, 0C5h, 076h, 004h, 0FFh, 076h, 00Ah, 0FFh ; 0x105b
        DB 076h, 008h, 06Ah, 000h, 0FFh, 05Eh, 00Ch, 083h, 0C4h, 006h, 01Fh, 0E9h, 06Eh, 001h, 08Bh, 076h ; 0x106b
        DB 004h, 06Ah, 000h, 0FFh, 076h, 008h, 0FFh, 056h, 00Ch, 0E9h, 060h, 001h, 08Bh, 076h, 004h, 06Ah ; 0x107b
        DB 000h, 0FFh, 076h, 008h, 0FFh, 05Eh, 00Ch, 0E9h, 052h, 001h, 01Eh, 0C5h, 076h, 004h, 06Ah, 000h ; 0x108b
        DB 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 056h, 00Ch, 01Fh, 0E9h, 03Fh, 001h, 01Eh, 0C5h, 076h ; 0x109b
        DB 004h, 06Ah, 000h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 05Eh, 00Ch, 01Fh, 0E9h, 02Ch, 001h ; 0x10ab
        DB 0E9h, 029h, 001h, 08Bh, 05Eh, 0FCh, 083h, 0FBh, 017h, 076h, 003h, 0E9h, 01Eh, 001h, 003h, 0DBh ; 0x10bb
        DB 02Eh, 0FFh, 0A7h, 0ECh, 011h, 0FFh, 076h, 008h, 0FFh, 076h, 004h, 0FFh, 056h, 00Ch, 083h, 0C4h ; 0x10cb
        DB 004h, 0E9h, 008h, 001h, 0FFh, 076h, 008h, 0FFh, 076h, 004h, 0FFh, 05Eh, 00Ch, 083h, 0C4h, 004h ; 0x10db
        DB 0E9h, 0F9h, 000h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 0FFh, 076h, 004h, 0FFh ; 0x10eb
        DB 056h, 00Ch, 083h, 0C4h, 008h, 0E9h, 0E4h, 000h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h ; 0x10fb
        DB 006h, 0FFh, 076h, 004h, 0FFh, 05Eh, 00Ch, 083h, 0C4h, 008h, 0E9h, 0CFh, 000h, 0FFh, 076h, 008h ; 0x110b
        DB 0FFh, 076h, 004h, 0FFh, 056h, 00Ch, 0E9h, 0C3h, 000h, 0FFh, 076h, 008h, 0FFh, 076h, 004h, 0FFh ; 0x111b
        DB 05Eh, 00Ch, 0E9h, 0B7h, 000h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 0FFh, 076h ; 0x112b
        DB 004h, 0FFh, 056h, 00Ch, 0E9h, 0A5h, 000h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 006h ; 0x113b
        DB 0FFh, 076h, 004h, 0FFh, 05Eh, 00Ch, 0E9h, 093h, 000h, 08Bh, 046h, 004h, 08Bh, 05Eh, 008h, 053h ; 0x114b
        DB 05Bh, 0FFh, 056h, 00Ch, 0E9h, 085h, 000h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 006h ; 0x115b
        DB 0FFh, 076h, 004h, 0FFh, 056h, 00Ch, 0EBh, 074h, 08Bh, 076h, 004h, 0FFh, 076h, 008h, 0FFh, 056h ; 0x116b
        DB 00Ch, 059h, 0EBh, 068h, 08Bh, 076h, 004h, 0FFh, 076h, 008h, 0FFh, 05Eh, 00Ch, 059h, 0EBh, 05Ch ; 0x117b
        DB 01Eh, 0C5h, 076h, 004h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 056h, 00Ch, 083h, 0C4h, 004h ; 0x118b
        DB 01Fh, 0EBh, 049h, 01Eh, 0C5h, 076h, 004h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 05Eh, 00Ch ; 0x119b
        DB 083h, 0C4h, 004h, 01Fh, 0EBh, 036h, 08Bh, 076h, 004h, 0FFh, 076h, 008h, 0FFh, 056h, 00Ch, 0EBh ; 0x11ab
        DB 02Bh, 08Bh, 076h, 004h, 0FFh, 076h, 008h, 0FFh, 05Eh, 00Ch, 0EBh, 020h, 01Eh, 0C5h, 076h, 004h ; 0x11bb
        DB 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 056h, 00Ch, 01Fh, 0EBh, 010h, 01Eh, 0C5h, 076h, 004h ; 0x11cb
        DB 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 05Eh, 00Ch, 01Fh, 0EBh, 000h, 01Fh, 05Fh, 05Eh, 0C9h ; 0x11db
        DB 0C3h, 0D0h, 010h, 0DFh, 010h, 0EEh, 010h, 003h, 011h, 018h, 011h, 024h, 011h, 030h, 011h, 042h ; 0x11eb
        DB 011h, 054h, 011h, 0E7h, 011h, 062h, 011h, 0E7h, 011h, 0E7h, 011h, 0E7h, 011h, 0E7h, 011h, 0E7h ; 0x11fb
        DB 011h, 073h, 011h, 07Fh, 011h, 08Bh, 011h, 09Eh, 011h, 0B1h, 011h, 0BCh, 011h, 0C7h, 011h, 0D7h ; 0x120b
        DB 011h, 078h, 00Fh, 089h, 00Fh, 09Ah, 00Fh, 0ADh, 00Fh, 0C4h, 00Fh, 0D2h, 00Fh, 0E0h, 00Fh, 0F3h ; 0x121b
        DB 00Fh, 007h, 010h, 0BBh, 010h, 017h, 010h, 0BBh, 010h, 0BBh, 010h, 0BBh, 010h, 0BBh, 010h, 0BBh ; 0x122b
        DB 010h, 02Bh, 010h, 03Ch, 010h, 04Dh, 010h, 063h, 010h, 079h, 010h, 087h, 010h, 095h, 010h, 0A8h ; 0x123b
        DB 010h                                ; 0x124b
FN124C:
        DB 055h, 08Bh, 0ECh, 083h, 0ECh, 006h, 056h, 057h, 083h, 07Eh, 012h, 000h, 074h, 005h, 0B8h, 002h ; 0x124c
        DB 000h, 0EBh, 002h, 033h, 0C0h, 089h, 046h, 0FEh, 016h ; 0x125c
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0369 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 047h, 006h ; 0x126a
        DB 089h, 046h, 0FCh, 01Eh, 08Eh, 05Eh, 0FCh, 08Bh, 046h, 010h, 025h, 001h, 000h, 089h, 046h, 0FAh ; 0x127a
        DB 0F6h, 046h, 010h, 004h, 074h, 004h, 083h, 04Eh, 0FAh, 002h, 0F6h, 046h, 010h, 002h, 074h, 00Eh ; 0x128a
        DB 083h, 04Eh, 0FAh, 004h, 0F6h, 046h, 011h, 001h, 075h, 004h, 083h, 04Eh, 0FAh, 020h, 0F6h, 046h ; 0x129a
        DB 010h, 020h, 074h, 004h, 083h, 04Eh, 0FAh, 008h, 0F6h, 046h, 010h, 080h, 074h, 004h, 083h, 04Eh ; 0x12aa
        DB 0FAh, 010h, 08Bh, 05Eh, 0FAh, 083h, 0FBh, 017h, 076h, 003h, 0E9h, 0FDh, 000h, 003h, 0DBh, 02Eh ; 0x12ba
        DB 0FFh, 0A7h, 0C9h, 013h, 0FFh, 076h, 0FEh, 0FFh, 076h, 004h, 0FFh, 056h, 00Ch, 083h, 0C4h, 004h ; 0x12ca
        DB 0E9h, 0E7h, 000h, 0FFh, 076h, 0FEh, 0FFh, 076h, 004h, 0FFh, 05Eh, 00Ch, 083h, 0C4h, 004h, 0E9h ; 0x12da
        DB 0D8h, 000h, 0FFh, 076h, 0FEh, 0FFh, 076h, 006h, 0FFh, 076h, 004h, 0FFh, 056h, 00Ch, 083h, 0C4h ; 0x12ea
        DB 006h, 0E9h, 0C6h, 000h, 0FFh, 076h, 0FEh, 0FFh, 076h, 006h, 0FFh, 076h, 004h, 0FFh, 05Eh, 00Ch ; 0x12fa
        DB 083h, 0C4h, 006h, 0E9h, 0B4h, 000h, 0FFh, 076h, 0FEh, 0FFh, 076h, 004h, 0FFh, 056h, 00Ch, 0E9h ; 0x130a
        DB 0A8h, 000h, 0FFh, 076h, 0FEh, 0FFh, 076h, 004h, 0FFh, 05Eh, 00Ch, 0E9h, 09Ch, 000h, 0FFh, 076h ; 0x131a
        DB 0FEh, 0FFh, 076h, 006h, 0FFh, 076h, 004h, 0FFh, 056h, 00Ch, 0EBh, 00Ch, 0FFh, 076h, 0FEh, 0FFh ; 0x132a
        DB 076h, 006h, 0FFh, 076h, 004h, 0FFh, 05Eh, 00Ch, 0E9h, 07Fh, 000h, 08Bh, 05Eh, 004h, 08Bh, 046h ; 0x133a
        DB 0FEh, 053h, 05Bh, 0FFh, 056h, 00Ch, 0EBh, 072h, 0FFh, 076h, 006h, 0FFh, 076h, 004h, 08Bh, 046h ; 0x134a
        DB 0FEh, 0FFh, 056h, 00Ch, 0EBh, 064h, 08Bh, 076h, 004h, 0FFh, 076h, 0FEh, 0FFh, 056h, 00Ch, 059h ; 0x135a
        DB 0EBh, 058h, 08Bh, 076h, 004h, 0FFh, 076h, 0FEh, 0FFh, 05Eh, 00Ch, 059h, 0EBh, 04Ch, 01Eh, 0C5h ; 0x136a
        DB 076h, 004h, 0FFh, 076h, 0FEh, 0FFh, 056h, 00Ch, 059h, 01Fh, 0EBh, 03Eh, 01Eh, 0C5h, 076h, 004h ; 0x137a
        DB 0FFh, 076h, 0FEh, 0FFh, 05Eh, 00Ch, 059h, 01Fh, 0EBh, 030h, 08Bh, 076h, 004h, 0FFh, 076h, 0FEh ; 0x138a
        DB 0FFh, 056h, 00Ch, 0EBh, 025h, 08Bh, 076h, 004h, 0FFh, 076h, 0FEh, 0FFh, 05Eh, 00Ch, 0EBh, 01Ah ; 0x139a
        DB 01Eh, 0C5h, 076h, 004h, 0FFh, 076h, 0FEh, 0FFh, 056h, 00Ch, 01Fh, 0EBh, 00Dh, 01Eh, 0C5h, 076h ; 0x13aa
        DB 004h, 0FFh, 076h, 0FEh, 0FFh, 05Eh, 00Ch, 01Fh, 0EBh, 000h, 01Fh, 05Fh, 05Eh, 0C9h, 0C3h, 0CEh ; 0x13ba
        DB 012h, 0DDh, 012h, 0ECh, 012h, 0FEh, 012h, 010h, 013h, 01Ch, 013h, 028h, 013h, 036h, 013h, 045h ; 0x13ca
        DB 013h, 0C4h, 013h, 052h, 013h, 0C4h, 013h, 0C4h, 013h, 0C4h, 013h, 0C4h, 013h, 0C4h, 013h, 060h ; 0x13da
        DB 013h, 06Ch, 013h, 078h, 013h, 086h, 013h, 094h, 013h, 09Fh, 013h, 0AAh, 013h, 0B7h, 013h ; 0x13ea
FN13F9:
        DB 055h, 08Bh, 0ECh, 083h, 0ECh, 004h, 056h, 057h, 016h ; 0x13f9
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0506 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 047h, 006h ; 0x1407
        DB 089h, 046h, 0FEh, 01Eh, 08Eh, 05Eh, 0FEh, 08Bh, 046h, 00Ch, 025h, 001h, 000h, 089h, 046h, 0FCh ; 0x1417
        DB 0F6h, 046h, 00Ch, 004h, 074h, 004h, 083h, 04Eh, 0FCh, 002h, 0F6h, 046h, 00Ch, 002h, 074h, 004h ; 0x1427
        DB 083h, 04Eh, 0FCh, 004h, 0F6h, 046h, 00Ch, 020h, 074h, 004h, 083h, 04Eh, 0FCh, 008h, 08Bh, 05Eh ; 0x1437
        DB 0FCh, 083h, 0FBh, 00Ah, 077h, 062h, 003h, 0DBh, 02Eh, 0FFh, 0A7h, 0B4h, 014h, 0FFh, 076h, 004h ; 0x1447
        DB 0FFh, 056h, 008h, 059h, 0EBh, 052h, 0FFh, 076h, 004h, 0FFh, 05Eh, 008h, 059h, 0EBh, 049h, 0FFh ; 0x1457
        DB 076h, 006h, 0FFh, 076h, 004h, 0FFh, 056h, 008h, 0EBh, 009h, 0FFh, 076h, 006h, 0FFh, 076h, 004h ; 0x1467
        DB 0FFh, 05Eh, 008h, 083h, 0C4h, 004h, 0EBh, 030h, 0FFh, 076h, 004h, 0FFh, 056h, 008h, 0EBh, 006h ; 0x1477
        DB 0FFh, 076h, 004h, 0FFh, 05Eh, 008h, 0EBh, 020h, 0FFh, 076h, 006h, 0FFh, 076h, 004h, 0FFh, 05Eh ; 0x1487
        DB 008h, 0EBh, 015h, 08Bh, 05Eh, 004h, 053h, 05Bh, 0FFh, 056h, 008h, 0EBh, 00Bh, 0FFh, 076h, 006h ; 0x1497
        DB 0FFh, 076h, 004h, 0FFh, 056h, 008h, 0EBh, 0E9h, 01Fh, 05Fh, 05Eh, 0C9h, 0C3h, 054h, 014h, 05Dh ; 0x14a7
        DB 014h, 066h, 014h, 071h, 014h, 07Fh, 014h, 087h, 014h, 0A4h, 014h, 08Fh, 014h, 09Ah, 014h, 0AFh ; 0x14b7
        DB 014h, 0a4h, 014h                       ; 0x14c7
@Op40_14ca$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x14ca)
        DB 000h, 000h, 000h, 000h                 ; 0x14ca
        DD      FAR PTR @Op40_1802$qnv            ; 0x05d1 dd +st3 -> (40,0x1802) X2942
        DB 000h, 000h, 000h, 000h, 000h           ; 0x14d2
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x14d7
@Op40_14e2$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x14e2)
        DB 000h, 000h, 000h, 000h                 ; 0x14e2
        DD      FAR PTR @Op40_185f$qnv            ; 0x05e9 dd +st3 -> (40,0x185f) X2942
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x14ea
        DB 000h, 000h, 000h, 000h                 ; 0x14f6
@Op40_14fa$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x14fa)
        DB 000h, 000h, 000h, 000h                 ; 0x14fa
        DB 0e2h, 0ffh, 000h, 000h, 003h, 000h     ; 0x14fe
        DD      FAR PTR @Op40_14ca$qnv            ; 0x0607 dd +st3 -> (40,0x14ca) X2942
        DB 000h, 000h, 004h, 000h, 000h, 000h     ; 0x1508
        DB 003h, 000h                             ; 0x150e
        DD      FAR PTR @Op40_14e2$qnv            ; 0x0613 dd +st3 -> (40,0x14e2) X2942
        DB 000h, 000h, 004h, 000h                 ; 0x1514
FN1518:
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 048h, 056h, 057h, 0b8h  ; 0x1518
        DB      0ffh, 0ffh              ; 0x0625 +st2 -> (40,0x0994) X2942 (BandDrift43-117: was DW OFFSET @Op40_0994$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x1524
        DW      SEG     @Op40_14fa$qnv            ; 0x0628 +st5 -> (40,0x14fa) X2942
        DB 090h                                   ; 0x1527
        DB 00Eh, 0E8h, 0B1h, 027h, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 089h, 056h, 0E0h, 089h, 046h, 0DEh ; 0x1528  ; e8 -> 0x3cdd cross-cell
        DB 016h                                ; 0x1538
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x063d 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Ch, 05Fh, 006h ; 0x153e
        DB 016h                                ; 0x154e
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0653 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h ; 0x1554
        DB 005h, 028h, 000h, 052h, 050h, 016h  ; 0x1564
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x066e 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 058h, 05Ah, 026h, 089h ; 0x156f
        DB 057h, 01Eh, 026h, 089h, 047h, 01Ch, 0C4h, 05Eh, 0DEh, 08Bh, 056h, 0E0h, 08Bh, 046h, 0DEh, 026h ; 0x157f
        DB 003h, 047h, 004h, 089h, 056h, 0CEh, 089h, 046h, 0CCh, 016h ; 0x158f
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x069d 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 01Eh ; 0x159e
        DB 026h, 08Bh, 047h, 01Ch, 089h, 056h, 0CAh, 089h, 046h, 0C8h, 0EBh, 030h, 016h ; 0x15ae
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x06bf 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 047h, 01Ch ; 0x15c0
        DB 005h, 07Fh, 000h, 03Bh, 046h, 0C8h, 076h, 00Fh, 0C4h, 05Eh, 0CCh, 026h, 08Ah, 007h, 0C4h, 05Eh ; 0x15d0
        DB 0C8h, 026h, 088h, 007h, 0FFh, 046h, 0C8h, 0FFh, 046h, 0CCh, 0C4h, 05Eh, 0CCh, 026h, 080h, 03Fh ; 0x15e0
        DB 000h, 075h, 0C7h, 0C4h, 05Eh, 0C8h, 026h, 0C6h, 007h, 000h, 016h ; 0x15f0
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x06ff 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 08Bh, 046h, 01Ah, 026h ; 0x1600
        DB 089h, 047h, 01Ah, 016h              ; 0x1610
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0718 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 08Bh, 056h, 01Eh, 08Bh ; 0x1619
        DB 046h, 01Ch, 026h, 089h, 057h, 018h, 026h, 089h, 047h, 016h, 08Bh, 056h, 0E0h, 08Bh, 046h, 0DEh ; 0x1629
        DB 089h, 056h, 0DCh, 089h, 046h, 0DAh, 0C4h, 05Eh, 0DEh, 026h, 08Bh, 007h, 089h, 046h, 0D8h, 0C4h ; 0x1639
        DB 05Eh, 0DEh, 026h, 08Bh, 047h, 002h, 089h, 046h, 0D6h, 0F6h, 046h, 0D6h, 002h, 074h, 009h, 0C4h ; 0x1649
        DB 05Eh, 0DEh, 026h, 08Bh, 047h, 008h, 0EBh, 002h, 033h, 0C0h, 089h, 046h, 0D4h, 0F6h, 046h, 0D6h ; 0x1659
        DB 030h, 074h, 011h, 0C4h, 05Eh, 0DAh, 026h, 08Bh, 057h, 008h, 026h, 08Bh, 047h, 006h, 089h, 056h ; 0x1669
        DB 0DCh, 089h, 046h, 0DAh, 08Bh, 046h, 0D8h, 005h, 03Ah, 000h, 050h, 00Eh, 0E8h, 09Dh, 0F6h, 059h ; 0x1679  ; e8 -> 0x0d25 cross-cell
        DB 089h, 056h, 0D2h, 089h, 046h, 0D0h, 016h ; 0x1689
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0794 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 002h ; 0x1695
        DB 026h, 08Bh, 007h, 0C4h, 05Eh, 0D0h, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 016h ; 0x16a5
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x07b7 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 08Bh, 056h, 0D2h, 08Bh ; 0x16b8
        DB 046h, 0D0h, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 0C4h, 05Eh, 0D0h, 08Bh, 056h, 0E0h, 08Bh ; 0x16c8
        DB 046h, 0DEh, 026h, 089h, 057h, 006h, 026h, 089h, 047h, 004h, 0C4h, 05Eh, 0D0h, 08Bh, 046h, 018h ; 0x16d8
        DB 026h, 089h, 047h, 00Ch, 0C4h, 05Eh, 0D0h, 08Bh, 046h, 0D8h, 026h, 089h, 047h, 00Eh, 0C4h, 05Eh ; 0x16e8
        DB 0D0h, 08Bh, 046h, 0D6h, 026h, 089h, 047h, 014h, 0C4h, 05Eh, 0D0h, 08Bh, 046h, 0D4h, 026h, 089h ; 0x16f8
        DB 047h, 016h, 0C4h, 05Eh, 0D0h, 08Bh, 056h, 0DCh, 08Bh, 046h, 0DAh, 026h, 089h, 057h, 012h, 026h ; 0x1708
        DB 089h, 047h, 010h, 0C4h, 05Eh, 0D0h, 08Bh, 056h, 010h, 08Bh, 046h, 00Eh, 026h, 089h, 057h, 00Ah ; 0x1718
        DB 026h, 089h, 047h, 008h, 0C4h, 05Eh, 0D0h, 026h, 0C7h, 047h, 024h, 000h, 000h, 0C4h, 05Eh, 0D0h ; 0x1728
        DB 026h, 0C7h, 047h, 028h, 000h, 000h, 026h, 0C7h, 047h, 026h, 000h, 000h, 0C4h, 05Eh, 0D0h, 026h ; 0x1738
        DB 08ch, 05fh, 018h, 0c4h, 05eh, 0d0h, 026h, 0c7h, 047h, 01ch  ; 0x1748
        DB      0ffh, 0ffh              ; 0x0855 +st2 -> (40,0x0994) X2942 (BandDrift43-117: was DW OFFSET @Op40_0994$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 01ah                 ; 0x1754
        DB      0ffh, 0ffh                     ; 0x085b +st5 -> (40,0x0da8) X2942 (XSegRevert-113: was DW SEG @Op40_0da8$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0d0h, 08bh, 046h, 01ah, 026h, 089h, 047h, 02ch, 0c4h, 05eh, 0d0h, 08bh  ; 0x175a
        DB 056h, 01Eh, 08Bh, 046h, 01Ch, 026h, 089h, 057h, 030h, 026h, 089h, 047h, 02Eh, 0C4h, 05Eh, 0D0h ; 0x1768
        DB 08Bh, 056h, 014h, 08Bh, 046h, 012h, 026h, 089h, 057h, 020h, 026h, 089h, 047h, 01Eh, 0C4h, 05Eh ; 0x1778
        DB 0D0h, 08Bh, 046h, 016h, 026h, 089h, 047h, 022h, 0C4h, 05Eh, 0D0h, 026h, 0C6h, 047h, 039h, 000h ; 0x1788
        DB 0C4h, 05Eh, 0D0h, 026h, 0C6h, 047h, 038h, 001h, 0FFh, 076h, 0D8h, 0FFh, 076h, 00Ch, 0FFh, 076h ; 0x1798
        DB 00Ah, 08Bh, 046h, 0D0h, 005h, 03Ah, 000h, 0FFh, 076h, 0D2h, 050h ; 0x17a8
        CALL    FAR PTR @Op1_13c2$qnv             ; 0x08b7 9a +st3 -> (1,0x13c2) X2942
        DB 083h, 0C4h, 00Ah, 0F6h, 046h, 0D4h, 001h, 074h, 060h, 090h, 00Eh, 0E8h, 0F0h, 024h, 08Bh, 0D8h ; 0x17b8  ; e8 -> 0x3cb6 cross-cell
        DB 08Eh, 0C2h, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 089h, 056h, 0C6h, 089h, 046h, 0C4h, 0C7h ; 0x17c8
        DB 046h, 0EEh, 006h, 000h, 0FFh, 076h, 016h, 0FFh, 076h, 014h, 0FFh, 076h, 012h, 0FFh, 076h, 00Ch ; 0x17d8
        DB 0FFh, 076h, 00Ah, 08Bh, 046h, 0D0h, 005h, 03Ah, 000h, 0FFh, 076h, 0D2h, 050h, 0E8h, 005h, 0F7h ; 0x17e8  ; e8 -> 0x0efd intra-cell
        DB 083h, 0c4h, 00eh, 0c7h, 046h, 0eeh, 000h, 000h, 0ebh, 00ah  ; 0x17f8
@Op40_1802$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x1802)
        DB 090h, 00eh, 0e8h, 0ffh, 0e8h, 090h     ; 0x1802
        DB 00Eh, 0E8h, 0A6h, 008h, 090h, 00Eh, 0E8h, 0A5h, 024h, 08Bh, 05Eh, 0C6h, 08Bh, 04Eh, 0C4h, 08Eh ; 0x1808  ; e8 -> 0x20b2 cross-cell; e8 -> 0x3cb6 cross-cell
        DB 0C2h, 093h, 026h, 089h, 047h, 002h, 026h, 089h, 00Fh, 083h, 07Eh, 024h, 000h, 075h, 042h, 0F6h ; 0x1818
        DB 046h, 0D4h, 002h, 074h, 03Ch, 0C7h, 046h, 0EEh, 012h, 000h, 06Ah, 001h, 0C4h, 05Eh, 0DEh, 026h ; 0x1828
        DB 0FFh, 077h, 022h, 0C4h, 05Eh, 0DEh, 026h, 0FFh, 077h, 020h, 026h, 0FFh, 077h, 01Eh, 0FFh, 076h ; 0x1838
        DB 0E0h, 0FFh, 076h, 0DEh, 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 0E8h, 0F7h, 0F9h, 083h, 0C4h, 010h ; 0x1848  ; e8 -> 0x124c intra-cell
        DB 0c7h, 046h, 0eeh, 000h, 000h, 0ebh, 00ah  ; 0x1858
@Op40_185f$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x185f)
        DB 090h, 00eh, 0e8h, 0a2h, 0e8h, 090h, 00eh, 0e8h, 049h  ; 0x185f
        DB 008h, 016h                          ; 0x1868
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x096e 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 01Eh ; 0x186f
        DB 026h, 08Bh, 047h, 01Ch, 089h, 056h, 0BAh, 089h, 046h, 0B8h, 08Bh, 056h, 022h, 08Bh, 046h, 020h ; 0x187f
        DB 089h, 056h, 0BEh, 089h, 046h, 0BCh, 08Bh, 056h, 0D2h, 08Bh, 046h, 0D0h, 089h, 056h, 0C2h, 089h ; 0x188f
        DB 046h, 0C0h, 016h, 08Dh, 046h, 0B8h, 050h, 06Ah, 000h, 06Ah, 003h, 06Ah, 000h, 06Ah, 001h, 068h ; 0x189f
        DB 0EFh, 00Eh, 068h, 0CEh, 0FAh, 090h, 00Eh, 0E8h, 026h, 002h, 083h, 0C4h, 010h, 0FFh, 076h, 0E2h ; 0x18af  ; e8 -> 0x1adf cross-cell
        DB 090h, 00Eh, 0E8h, 08Ah, 024h, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x18bf  ; e8 -> 0x3d4e cross-cell
FN18C9:
@Op40_18c9$qnv:                         ; = FN18C9 (the ord-56 wiring public)
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 006h, 056h, 057h, 089h, 06Eh, 0FAh, 08Bh, 05Eh, 0FAh, 036h ; 0x18c9
        DB 08Bh, 057h, 004h, 036h, 08Bh, 047h, 002h, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 06Ah, 000h, 0FFh ; 0x18d9
        DB 076h, 0FEh, 0FFh, 076h, 0FCh, 0FFh, 076h, 01Eh, 0FFh, 076h, 01Ch, 0FFh, 076h, 01Ah, 0FFh, 076h ; 0x18e9
        DB 018h, 0FFh, 076h, 016h, 0FFh, 076h  ; 0x18f9
FN18FF:
        DB 014h, 0FFh, 076h, 012h, 0FFh, 076h, 010h, 0FFh, 076h, 00Eh, 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah ; 0x18ff
        DB 0FFh, 076h, 008h, 0FFh, 076h, 006h, 00Eh, 0E8h, 0FFh, 0FBh, 083h, 0C4h, 020h, 05Fh, 05Eh, 0C9h ; 0x190f  ; e8 -> 0x1518 intra-cell
        DB 04Dh, 0CBh, 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 00Ah, 056h, 057h, 089h, 06Eh, 0F6h, 08Bh, 05Eh ; 0x191f
        DB 0F6h, 036h, 08Bh, 057h, 004h, 036h, 08Bh, 047h, 002h, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 016h ; 0x192f
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0a43 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 002h ; 0x1944
        DB 026h, 08Bh, 007h, 089h, 056h, 0FAh, 089h, 046h, 0F8h, 08Bh, 046h, 0F8h, 00Bh, 046h, 0FAh, 075h ; 0x1954
        DB 005h, 090h, 00Eh, 0E8h, 09Ch, 0E7h, 06Ah, 001h, 0FFh, 076h, 0FEh, 0FFh, 076h, 0FCh, 0FFh, 076h ; 0x1964  ; e8 -> 0x0106 cross-cell
        DB 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 0C4h, 05Eh, 0F8h, 026h, 0FFh, 077h, 00Ch, 0C4h, 05Eh ; 0x1974
        DB 0F8h, 026h, 0FFh, 077h, 022h, 0C4h, 05Eh, 0F8h, 026h, 0FFh, 077h, 020h, 026h, 0FFh, 077h, 01Eh ; 0x1984
        DB 0C4h, 05Eh, 0F8h, 026h, 0FFh, 077h, 00Ah, 026h, 0FFh, 077h, 008h, 0C4h, 05Eh, 0F8h, 026h, 080h ; 0x1994
        DB 07Fh, 038h, 000h, 074h, 00Bh, 08Bh, 056h, 0FAh, 08Bh, 046h, 0F8h, 005h, 03Ah, 000h, 0EBh, 009h ; 0x19a4
        DB 0C4h, 05Eh, 0F8h, 026h, 08Bh, 047h, 036h, 08Ch, 0D2h, 052h, 050h, 0C4h, 05Eh, 0F8h, 026h, 0FFh ; 0x19b4
        DB 077h, 006h, 026h, 0FFh, 077h, 004h, 00Eh, 0E8h, 04Ah, 0FBh, 083h, 0C4h, 020h, 05Fh, 05Eh, 0C9h ; 0x19c4  ; e8 -> 0x1518 intra-cell
        DB 04Dh, 0CBh                          ; 0x19d4
FN19D6:
        DB 056h, 057h, 05Fh, 05Eh, 0CBh        ; 0x19d6
FN19DB:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 006h, 056h, 057h, 0C7h, 046h, 0FCh, 000h, 000h, 08Bh, 05Eh ; 0x19db
        DB 006h, 036h, 0F6h, 047h, 004h, 006h, 074h, 003h, 0FFh, 046h, 0FCh, 016h ; 0x19eb
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0afb 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 004h, 026h, 08Bh, 007h, 089h, 046h, 0FEh, 00Eh ; 0x19fc
        DB 0E8h, 0C7h, 0FFh, 0EBh, 051h, 08Bh, 046h, 0FEh, 089h, 046h, 0FAh, 08Ch, 0D0h, 06Ah, 000h, 06Ah ; 0x1a0c  ; e8 -> 0x19d6 intra-cell
        DB 000h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 0FEh, 016h, 0FFh, 076h, 006h, 08Bh, 05Eh ; 0x1a1c
        DB 0FAh, 036h, 0FFh, 05Fh, 002h, 083h, 0C4h, 00Eh, 08Bh, 0D0h, 00Bh, 0D2h, 075h, 004h, 08Bh, 0C2h ; 0x1a2c
        DB 0EBh, 050h, 083h, 07Eh, 0FCh, 000h, 074h, 015h, 016h ; 0x1a3c
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0b49 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 004h, 08Bh, 046h, 0FEh, 026h, 089h, 007h, 08Bh ; 0x1a4a
        DB 05Eh, 0FEh, 036h, 08Bh, 007h, 089h, 046h, 0FEh, 083h, 07Eh, 0FEh, 0FFh, 074h, 008h, 08Bh, 046h ; 0x1a5a
        DB 0FEh, 03Bh, 046h, 00Ch, 075h, 0A1h, 083h, 07Eh, 0FCh, 000h, 074h, 015h, 016h ; 0x1a6a
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0b7b 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 004h, 08Bh, 046h, 0FEh, 026h, 089h, 007h, 0B8h ; 0x1a7c
        DB 001h, 000h, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x1a8c
FN1A93:
@Op40_1a93$qnv:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 04Ch, 056h, 057h, 08Bh, 056h, 008h, 00Bh, 0D2h, 075h, 01Ch ; 0x1a93
        DB 0C7h, 046h, 0B6h, 000h, 000h, 0C7h, 046h, 0B4h, 026h, 000h, 0C7h, 046h, 0BAh, 000h, 000h, 0C7h ; 0x1aa3
        DB 046h, 0B8h, 002h, 000h, 0C7h, 046h, 0C2h, 000h, 000h, 08Dh, 056h, 0B4h, 08Bh, 0DAh, 036h, 083h ; 0x1ab3
        DB 04Fh, 004h, 002h, 0FFh, 076h, 006h, 06Ah, 000h, 06Ah, 000h, 052h, 00Eh, 0E8h, 009h, 0FFh, 083h ; 0x1ac3  ; e8 -> 0x19db intra-cell
        DB 0C4h, 008h, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x1ad3

SEG40C  ENDS
        END
