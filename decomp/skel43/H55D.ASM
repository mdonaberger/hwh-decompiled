; H55D.ASM - HH16 ord-40 (SEG40C) variant of src2/skel27/T55D.ASM
; [0x5ad,0xefd) 2384 B. Ticket 003-task-skel43-widen (org 20261022-2100,
; lane Skel43Widen). Bytes = the M16 cell with the twin DGROUP immediates
; bound to HH16's values (1 sites, re-measured this session; class
; law A: HH=M16+0x1AE/UN=M16-0x640, B: HH=M16+0x3D74/UN=M16+0x345C);
; every other byte identical. Provider publics ACTIVE and re-pinned
; to EXE coordinates (the @Op40_045d-class names answer SEG41C's
; EXTRNs from the REAL SEG40C code; the pinning law checks them in
; the gate). Gate:
;   python3 src2/skel43/../skel27/obj_gate.py --target iso_extract/HH16.EXE --ordinal 40 \
;       --asm src2/skel43/H55D.ASM=0x5ad-0xefd
; T05AD0EFD.ASM - MAIN16 ord-55 cell [0x05ad,0x0efd) (2384 B of 15,716; seg 55 gid 0x11b0). TRUE TRIPLE:
; one cell set serves MAIN16-55 + HH16-40 + UNLOCK-40
; (47,148 B per pass; pairwise 99.76%, the only deltas the
; 19 x 2-B DGROUP-immediate runs - literal-debt rows).
; Session-19 LAW: DB-verbatim + far-call mnemonics only;
; gated by src2/skel27/obj_gate.py --asm. Ticket 002, run
; 20261022-1903, lane Ord55Triple. WIRED 20261022 (ticket 006-task-megawire).

        .286

; PROVIDERS (EXTRN demanded by this cell's far calls):
        EXTRN   @Op1_14db$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4552$qnv:FAR
        EXTRN   @Op1_45b1$qnv:FAR
        EXTRN   @Op1_48a6$qnv:FAR
        EXTRN   @Op56_0000$qnv:FAR
        EXTRN   @Op56_0304$qnv:FAR
        EXTRN   @Op41_0304$qnv:FAR
        EXTRN   @Op41_0000$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_1b2b$qnv:FAR
        EXTRN   @Op1_4598$qnv:FAR
        EXTRN   @Op1_45f7$qnv:FAR

; wiring 20261022 (ticket 006-task-megawire): the parked ord-56 cells'
; 3 far records (sites 03f2/04aa/055f) bind this public at the link;
; zero bytes (label only). RESTORED 2026-10-22 (ticket 004-task-grammar-
; debt): the gate's ASM grammar now parses mangled names and pins
; @Op40_<off>$qnv labels to their offsets.
        PUBLIC  @Op40_060a$qnv
        PUBLIC  @Op40_0da8$qnv
        PUBLIC  @Op40_0994$qnv
        PUBLIC  @Op40_05f4$qnv
        PUBLIC  @Op40_06ad$qnv
        PUBLIC  @Op40_06bb$qnv
        PUBLIC  @Op40_090e$qnv
        PUBLIC  @Op40_07d7$qnv
        PUBLIC  @Op40_07df$qnv
        PUBLIC  @Op40_0946$qnv
        PUBLIC  @Op40_0835$qnv
        PUBLIC  @Op40_05e6$qnv
        PUBLIC  @Op40_0843$qnv
        PUBLIC  @Op40_0959$qnv
        PUBLIC  @Op40_05ad$qnv
        PUBLIC  @Op40_06d1$qnv
        PUBLIC  @Op40_0778$qnv

SEG40C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG40C

@Op40_05ad$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x05ad)
Z05AD:
        DB 004h, 000h, 003h, 000h, 026h, 000h, 0FFh, 0FFh, 003h, 000h, 02Ch, 000h, 030h, 000h, 000h, 000h ; 0x05ad
        DB 10 dup(000h)                        ; 0x05bd
        DB 001h, 000h, 001h, 000h                 ; 0x05c7
        DD      FAR PTR @Op40_0778$qnv            ; 0x001e dd +st3 -> (40,0x0778) X2942
        DB 005h, 000h, 034h, 000h, 078h, 06dh, 073h, 067h  ; 0x05cf
        DB 15 dup(000h)                        ; 0x05d7
@Op40_05e6$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x05e6)
        DD      FAR PTR @Op40_0946$qnv            ; 0x0039 dd +st3 -> (40,0x0946) X2942
FN05EA:
        DB 087h, 020h, 0fch, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x05ea
@Op40_05f4$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x05f4)
        DB 000h, 000h, 000h, 000h, 0deh, 0ffh     ; 0x05f4
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h  ; 0x05fa
        DW      SEG     @Op40_05e6$qnv            ; 0x005b +st5 -> (40,0x05e6) X2942
FN060A:
@Op40_060a$qnv:                         ; = FN060A (the ord-56 wiring public)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 022h, 056h, 057h, 0b8h  ; 0x060a
        DB      0ffh, 0ffh              ; 0x0067 +st2 -> (40,0x05e6) X2942 (BandDrift43-117: was DW OFFSET @Op40_05e6$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x0616
        DW      SEG     @Op40_05f4$qnv            ; 0x006a +st5 -> (40,0x05f4) X2942
        DB 090h                                   ; 0x0619
        DB 00Eh, 0E8h, 0BFh, 036h, 08Bh, 046h, 006h, 00Bh, 046h, 008h, 075h, 012h, 06Ah, 004h ; 0x061a  ; e8 -> 0x3cdd cross-cell
        CALL    FAR PTR @Op1_415e$qnv             ; 0x007c 9a +st3 -> (1,0x415e) X2942
        DB 059h, 089h, 056h, 008h, 089h, 046h, 006h, 00Bh, 0C2h, 074h, 050h, 06Ah, 004h ; 0x062d
        CALL    FAR PTR @Op1_415e$qnv             ; 0x008e 9a +st3 -> (1,0x415e) X2942
        DB 059h, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 00Bh, 0C2h, 074h, 02Eh, 0C7h, 046h, 0EAh, 00Eh, 000h ; 0x063f
        DB 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 052h, 0FFh, 076h, 0FCh ; 0x064f
        CALL    FAR PTR @Op41_0000$qnv            ; 0x00ad 9a +st3 -> (41,0x0000) X2942
        DB 083h, 0C4h, 008h, 090h, 00Eh, 0E8h, 050h, 036h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 083h, 02Fh, 001h ; 0x065e  ; e8 -> 0x3cb6 cross-cell
        DB 026h, 083h, 05Fh, 002h, 000h, 0C7h, 046h, 0EAh, 006h, 000h, 08Bh, 056h, 0FEh, 08Bh, 046h, 0FCh ; 0x066e
        DB 0C4h, 05Eh, 006h, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 090h, 00Eh, 0E8h, 029h, 036h, 08Bh ; 0x067e  ; e8 -> 0x3cb6 cross-cell
        DB 0D8h, 08Eh, 0C2h, 026h, 083h, 007h, 001h, 026h, 083h, 057h, 002h, 000h, 0FFh, 076h, 0DEh, 090h ; 0x068e
        DB 00eh, 0e8h, 0ach, 036h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05fh, 05eh, 0c9h, 04dh, 0cbh  ; 0x069e
@Op40_06ad$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x06ad)
        DD      FAR PTR @Op40_0946$qnv            ; 0x0100 dd +st3 -> (40,0x0946) X2942
        DB 087h, 020h, 0fch, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x06b1
@Op40_06bb$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x06bb)
        DB 000h, 000h, 000h                       ; 0x06bb
        DB 000h, 0DEh, 0FFh, 000h, 000h, 005h, 000h, 000h, 000h, 0FFh, 0FFh, 006h, 000h, 005h, 000h, 000h ; 0x06be
        DB 000h                                   ; 0x06ce
        DW      SEG     @Op40_06ad$qnv            ; 0x0122 +st5 -> (40,0x06ad) X2942
FN06D1:
@Op40_06d1$qnv:
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 022h, 056h, 057h, 0b8h  ; 0x06d1
        DB      0ffh, 0ffh              ; 0x012e +st2 -> (40,0x05e6) X2942 (BandDrift43-117: was DW OFFSET @Op40_05e6$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x06dd
        DW      SEG     @Op40_06bb$qnv            ; 0x0131 +st5 -> (40,0x06bb) X2942
        DB 090h                                   ; 0x06e0
        DB 00Eh, 0E8h, 0F8h, 035h, 08Bh, 046h, 006h, 00Bh, 046h, 008h, 075h, 012h, 06Ah, 004h ; 0x06e1  ; e8 -> 0x3cdd cross-cell
        CALL    FAR PTR @Op1_415e$qnv             ; 0x0143 9a +st3 -> (1,0x415e) X2942
        DB 059h, 089h, 056h, 008h, 089h, 046h, 006h, 00Bh, 0C2h, 074h, 054h, 06Ah, 004h ; 0x06f4
        CALL    FAR PTR @Op1_415e$qnv             ; 0x0155 9a +st3 -> (1,0x415e) X2942
        DB 059h, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 00Bh, 0C2h, 074h, 032h, 0C7h, 046h, 0EAh, 00Eh, 000h ; 0x0706
        DB 0C4h, 05Eh, 00Ah, 026h, 0FFh, 077h, 002h, 026h, 0FFh, 037h, 052h, 0FFh, 076h, 0FCh ; 0x0716
        CALL    FAR PTR @Op41_0000$qnv            ; 0x0178 9a +st3 -> (41,0x0000) X2942
        DB 083h, 0C4h, 008h, 090h, 00Eh, 0E8h, 085h, 035h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 083h, 02Fh, 001h ; 0x0729  ; e8 -> 0x3cb6 cross-cell
        DB 026h, 083h, 05Fh, 002h, 000h, 0C7h, 046h, 0EAh, 006h, 000h, 08Bh, 056h, 0FEh, 08Bh, 046h, 0FCh ; 0x0739
        DB 0C4h, 05Eh, 006h, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 090h, 00Eh, 0E8h, 05Eh, 035h, 08Bh ; 0x0749  ; e8 -> 0x3cb6 cross-cell
        DB 0D8h, 08Eh, 0C2h, 026h, 083h, 007h, 001h, 026h, 083h, 057h, 002h, 000h, 0FFh, 076h, 0DEh, 090h ; 0x0759
        DB 00Eh, 0E8h, 0E1h, 035h, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x0769  ; e8 -> 0x3d4e cross-cell
FN0778:
@Op40_0778$qnv:
        DB 045h, 055h, 08Bh, 0ECh, 056h, 057h, 090h, 00Eh, 0E8h, 033h, 035h, 08Bh, 0D8h, 08Eh, 0C2h, 026h ; 0x0778  ; e8 -> 0x3cb6 cross-cell
        DB 083h, 02Fh, 001h, 026h, 083h, 05Fh, 002h, 000h, 08Bh, 046h, 006h, 00Bh, 046h, 008h, 074h, 03Ah ; 0x0788
        DB 090h, 00Eh, 0E8h, 019h, 035h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 083h, 007h, 001h, 026h, 083h, 057h ; 0x0798  ; e8 -> 0x3cb6 cross-cell
        DB 002h, 000h, 06Ah, 003h, 0C4h, 05Eh, 006h, 026h, 0FFh, 077h, 002h, 026h, 0FFh, 037h ; 0x07a8
        CALL    FAR PTR @Op41_0304$qnv            ; 0x020a 9a +st3 -> (41,0x0304) X2942
        DB 083h, 0C4h, 006h, 0F6h, 046h, 00Ah, 001h, 074h, 00Eh, 0FFh, 076h, 008h, 0FFh, 076h, 006h ; 0x07bb
        CALL    FAR PTR @Op1_40be$qnv             ; 0x021e 9a +st3 -> (1,0x40be) X2942
        DB 083h, 0c4h, 004h, 05fh, 05eh, 05dh, 04dh, 0cbh  ; 0x07cf
@Op40_07d7$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x07d7)
        DD      FAR PTR @Op40_090e$qnv            ; 0x022a dd +st3 -> (40,0x090e) X2942
        DB 000h, 000h, 000h, 000h                 ; 0x07db
@Op40_07df$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x07df)
        DD      FAR PTR @Op40_07d7$qnv            ; 0x0232 dd +st3 -> (40,0x07d7) X2942
        DB 0e2h, 0ffh, 045h, 055h, 08bh, 0ech, 083h, 0ech, 022h, 056h, 057h, 0b8h  ; 0x07e3
        DB      0ffh, 0ffh              ; 0x0242 +st2 -> (40,0x05e6) X2942 (BandDrift43-117: was DW OFFSET @Op40_05e6$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x07f1
        DW      SEG     @Op40_07df$qnv            ; 0x0245 +st5 -> (40,0x07df) X2942
        DB 090h, 00eh, 0e8h, 0e4h, 034h, 06ah, 000h, 06ah, 000h, 06ah, 000h  ; 0x07f4
        DB 06ah, 000h, 06ah, 005h, 068h           ; 0x07ff
        DB      0ffh, 0ffh              ; 0x0257 +st2 -> (40,0x05e6) X2942 (BandDrift43-117: was DW OFFSET @Op40_05e6$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 068h                                   ; 0x0806
        DB      0ffh, 0ffh                     ; 0x025a +st5 -> (40,0x06d1) X2942 (XSegRevert-113: was DW SEG @Op40_06d1$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 06ah, 000h, 06ah, 000h, 0ffh, 076h     ; 0x0809
        DB 008h, 0FFh, 076h, 006h, 016h, 08Dh, 046h, 0DEh, 050h, 00Eh, 0E8h, 0B5h, 0FEh, 083h, 0C4h, 008h ; 0x080f  ; e8 -> 0x06d1 intra-cell
        DB 08Dh, 046h, 0DEh, 016h, 050h, 00Eh, 068h, 00Eh, 009h, 090h, 00Eh, 0E8h, 09Ch, 010h, 083h, 0C4h ; 0x081f  ; e8 -> 0x18c9 cross-cell
        DB 01ah, 05fh, 05eh, 0c9h, 04dh, 0cbh     ; 0x082f
@Op40_0835$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x0835)
        DD      FAR PTR @Op40_0946$qnv            ; 0x0288 dd +st3 -> (40,0x0946) X2942
        DB 087h, 020h, 0fch, 0ffh, 000h, 000h     ; 0x0839
        DB 000h, 000h, 000h, 000h                 ; 0x083f
@Op40_0843$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x0843)
        DB 000h, 000h, 000h, 000h                 ; 0x0843
        DB 0DEh, 0FFh, 000h, 000h, 005h, 000h, 000h, 000h, 0FFh, 0FFh, 006h, 000h, 005h, 000h, 000h, 000h ; 0x0847
        DW      SEG     @Op40_0835$qnv            ; 0x02aa +st5 -> (40,0x0835) X2942
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 022h, 056h, 057h, 0b8h  ; 0x0859
        DB      0ffh, 0ffh              ; 0x02b6 +st2 -> (40,0x05e6) X2942 (BandDrift43-117: was DW OFFSET @Op40_05e6$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x0865
        DW      SEG     @Op40_0843$qnv            ; 0x02b9 +st5 -> (40,0x0843) X2942
        DB 090h, 00eh, 0e8h, 070h, 034h, 08bh, 056h, 008h, 08bh, 046h, 006h, 03bh, 056h, 00ch, 075h  ; 0x0868
        DB 005h, 03Bh, 046h, 00Ah, 074h, 07Ah, 090h, 00Eh, 0E8h, 034h, 034h, 08Bh, 0D8h, 08Eh, 0C2h, 026h ; 0x0877  ; e8 -> 0x3cb6 cross-cell
        DB 083h, 007h, 001h, 026h, 083h, 057h, 002h, 000h, 06Ah, 003h, 0C4h, 05Eh, 006h, 026h, 0FFh, 077h ; 0x0887
        DB 002h, 026h, 0FFh, 037h              ; 0x0897
        CALL    FAR PTR @Op41_0304$qnv            ; 0x02ef 9a +st3 -> (41,0x0304) X2942
        DB 083h, 0C4h, 006h, 06Ah, 004h        ; 0x08a0
        CALL    FAR PTR @Op1_415e$qnv             ; 0x02f9 9a +st3 -> (1,0x415e) X2942
        DB 059h, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 00Bh, 0C2h, 074h, 032h, 0C7h, 046h, 0EAh, 00Eh, 000h ; 0x08aa
        DB 0C4h, 05Eh, 00Ah, 026h, 0FFh, 077h, 002h, 026h, 0FFh, 037h, 052h, 0FFh, 076h, 0FCh ; 0x08ba
        CALL    FAR PTR @Op41_0000$qnv            ; 0x031c 9a +st3 -> (41,0x0000) X2942
        DB 083h, 0C4h, 008h, 090h, 00Eh, 0E8h, 0E1h, 033h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 083h, 02Fh, 001h ; 0x08cd  ; e8 -> 0x3cb6 cross-cell
        DB 026h, 083h, 05Fh, 002h, 000h, 0C7h, 046h, 0EAh, 006h, 000h, 08Bh, 056h, 0FEh, 08Bh, 046h, 0FCh ; 0x08dd
        DB 0C4h, 05Eh, 006h, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 08Bh, 056h, 008h, 08Bh, 046h, 006h ; 0x08ed
        DB 052h, 050h, 0FFh, 076h, 0DEh, 090h, 00Eh, 0E8h, 047h, 034h, 058h, 05Ah, 05Fh, 05Eh, 0C9h, 04Dh ; 0x08fd  ; e8 -> 0x3d4e cross-cell
        DB 0cbh                                   ; 0x090d
@Op40_090e$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x090e)
        DB 004h, 000h, 003h, 000h, 026h, 000h, 0ffh, 0ffh, 003h, 000h, 02ch, 000h, 030h, 000h, 000h  ; 0x090e
        DB 11 dup(000h)                        ; 0x091d
        DB 001h, 000h, 001h, 000h                 ; 0x0928
        DD      FAR PTR @Op40_0778$qnv            ; 0x037f dd +st3 -> (40,0x0778) X2942
        DB 005h, 000h, 034h, 000h, 078h, 06dh, 073h, 067h  ; 0x0930
        DB 14 dup(000h)                        ; 0x0938
@Op40_0946$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x0946)
        DB 004h, 000h, 010h, 020h, 00ah, 000h     ; 0x0946
        DD      FAR PTR @Op40_0959$qnv            ; 0x039f dd +st3 -> (40,0x0959) X2942
        DB 073h, 074h, 072h, 069h, 06eh, 067h     ; 0x0950
        DB 020h, 02ah, 000h                       ; 0x0956
@Op40_0959$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x0959)
        DB 004h, 000h, 003h, 000h, 026h, 000h, 0ffh, 0ffh, 003h, 000h, 02eh, 000h, 032h  ; 0x0959
        DB 13 dup(000h)                        ; 0x0966
        DB 001h, 000h, 001h, 000h                 ; 0x0973
        DD      FAR PTR @Op41_0304$qnv            ; 0x03ca dd +st3 -> (41,0x0304) X2942
        DB 005h, 000h, 036h, 000h, 073h, 074h, 072h, 069h  ; 0x097b
        DB 06Eh, 067h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0983
        DB 000h                                ; 0x0993
@Op40_0994$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x0994)
FN0994:
        DB 056h, 057h, 089h, 0DCh, 089h, 0CDh, 052h, 050h, 0CBh, 05Fh, 05Eh, 0CBh ; 0x0994
FN09A0:
        DB 045h, 055h, 08Bh, 0ECh, 056h, 057h, 08Bh, 046h, 006h, 00Bh, 046h, 008h, 075h, 007h, 08Ch, 0DAh ; 0x09a0
        DB 0B8h, 0F6h, 040h, 0EBh, 00Dh, 0C4h, 05Eh, 006h, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 026h, 003h ; 0x09b0  ; TWIN class A M16 0x3F48 HH16 0x40F6 bound
        DB 047h, 004h, 05Fh, 05Eh, 05Dh, 04Dh, 0CBh ; 0x09c0
FN09C7:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 00Ah, 056h, 057h, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 03Bh ; 0x09c7
        DB 056h, 00Ch, 075h, 005h, 03Bh, 046h, 00Ah, 074h, 07Ch, 0C4h, 05Eh, 006h, 026h, 08Bh, 047h, 002h ; 0x09d7
        DB 0C4h, 05Eh, 00Ah, 026h, 03Bh, 047h, 002h, 075h, 064h, 0C4h, 05Eh, 006h, 026h, 08Bh, 007h, 0C4h ; 0x09e7
        DB 05Eh, 00Ah, 026h, 03Bh, 007h, 075h, 056h, 0C4h, 05Eh, 006h, 026h, 08Bh, 047h, 002h, 0C4h, 05Eh ; 0x09f7
        DB 00Ah, 026h, 00Bh, 047h, 002h, 0A8h, 080h, 075h, 044h, 0C4h, 05Eh, 006h, 08Bh, 056h, 008h, 08Bh ; 0x0a07
        DB 046h, 006h, 026h, 003h, 047h, 004h, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 0C4h, 05Eh, 00Ah, 08Bh ; 0x0a17
        DB 056h, 00Ch, 08Bh, 046h, 00Ah, 026h, 003h, 047h, 004h, 089h, 056h, 0FAh, 089h, 046h, 0F8h, 0C4h ; 0x0a27
        DB 05Eh, 0FCh, 026h, 08Ah, 007h, 098h, 08Bh, 0D0h, 0FFh, 046h, 0FCh, 0C4h, 05Eh, 0F8h, 026h, 08Ah ; 0x0a37
        DB 007h, 098h, 089h, 046h, 0F6h, 0FFh, 046h, 0F8h, 03Bh, 056h, 0F6h, 074h, 004h, 033h, 0C0h, 0EBh ; 0x0a47
        DB 007h, 00Bh, 0D2h, 075h, 0DAh, 0B8h, 001h, 000h, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x0a57
FN0A64:
        DB 055h, 08Bh, 0ECh, 083h, 0ECh, 00Ah, 056h, 057h, 0C4h, 05Eh, 004h, 08Bh, 056h, 006h, 08Bh, 046h ; 0x0a64
        DB 004h, 026h, 003h, 047h, 00Ch, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 0C4h, 05Eh, 0FCh, 026h, 08Bh ; 0x0a74
        DB 057h, 002h, 026h, 08Bh, 007h, 089h, 056h, 0F8h, 089h, 046h, 0F6h, 08Bh, 046h, 0F6h, 00Bh, 046h ; 0x0a84
        DB 0F8h, 074h, 07Ch, 0C4h, 05Eh, 0FCh, 026h, 0F6h, 047h, 006h, 008h, 075h, 06Bh, 083h, 07Eh, 010h ; 0x0a94
        DB 000h, 074h, 014h, 0C4h, 05Eh, 0FCh, 026h, 08Bh, 047h, 006h, 025h, 003h, 000h, 03Dh, 003h, 000h ; 0x0aa4
        DB 075h, 005h, 0B8h, 001h, 000h, 0EBh, 002h, 033h, 0C0h, 089h, 046h, 0FAh, 0FFh, 076h, 0F8h, 0FFh ; 0x0ab4
        DB 076h, 0F6h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 00Eh, 0E8h, 0F7h, 0FEh, 083h, 0C4h, 008h, 00Bh ; 0x0ac4  ; e8 -> 0x09c7 intra-cell
        DB 0C0h, 074h, 009h, 083h, 07Eh, 0FAh, 000h, 074h, 003h, 0E9h, 0C3h, 000h, 0C4h, 05Eh, 0F6h, 026h ; 0x0ad4
        DB 0F6h, 047h, 008h, 004h, 074h, 022h, 0FFh, 076h, 0FAh, 0FFh, 076h, 00Eh, 0FFh, 076h, 00Ch, 0FFh ; 0x0ae4
        DB 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 0F8h, 0FFh, 076h, 0F6h, 0E8h, 062h, 0FFh, 083h, 0C4h ; 0x0af4  ; e8 -> 0x0a64 intra-cell
        DB 00Eh, 00Bh, 0C0h, 074h, 003h, 0E9h, 097h, 000h, 083h, 046h, 0FCh, 008h, 0E9h, 06Ch, 0FFh, 0C4h ; 0x0b04
        DB 05Eh, 004h, 08Bh, 056h, 006h, 08Bh, 046h, 004h, 026h, 003h, 047h, 00Ah, 089h, 056h, 0FEh, 089h ; 0x0b14
        DB 046h, 0FCh, 0C4h, 05Eh, 0FCh, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 089h, 056h, 0F8h, 089h ; 0x0b24
        DB 046h, 0F6h, 08Bh, 046h, 0F6h, 00Bh, 046h, 0F8h, 074h, 071h, 083h, 07Eh, 010h, 000h, 074h, 014h ; 0x0b34
        DB 0C4h, 05Eh, 0FCh, 026h, 08Bh, 047h, 006h, 025h, 003h, 000h, 03Dh, 003h, 000h, 075h, 005h, 0B8h ; 0x0b44
        DB 001h, 000h, 0EBh, 002h, 033h, 0C0h, 089h, 046h, 0FAh, 0FFh, 076h, 0F8h, 0FFh, 076h, 0F6h, 0FFh ; 0x0b54
        DB 076h, 00Ah, 0FFh, 076h, 008h, 00Eh, 0E8h, 05Ah, 0FEh, 083h, 0C4h, 008h, 00Bh, 0C0h, 074h, 006h ; 0x0b64  ; e8 -> 0x09c7 intra-cell
        DB 083h, 07Eh, 0FAh, 000h, 075h, 029h, 0C4h, 05Eh, 0F6h, 026h, 0F6h, 047h, 008h, 004h, 074h, 024h ; 0x0b74
        DB 0FFh, 076h, 0FAh, 0FFh, 076h, 00Eh, 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh ; 0x0b84
        DB 076h, 0F8h, 0FFh, 076h, 0F6h, 0E8h, 0C8h, 0FEh, 083h, 0C4h, 00Eh, 00Bh, 0C0h, 074h, 005h, 0B8h ; 0x0b94  ; e8 -> 0x0a64 intra-cell
        DB 001h, 000h, 0EBh, 009h, 083h, 046h, 0FCh, 008h, 0E9h, 077h, 0FFh, 033h, 0C0h, 05Fh, 05Eh, 0C9h ; 0x0ba4
        DB 0C3h                                ; 0x0bb4
FN0BB5:
        DB 055h, 08Bh, 0ECh, 083h, 0ECh, 004h, 056h, 057h, 08Bh, 04Eh, 00Ch, 08Bh, 056h, 006h, 08Bh, 046h ; 0x0bb5
        DB 004h, 03Bh, 056h, 00Ah, 075h, 008h, 03Bh, 046h, 008h, 075h, 003h, 0E9h, 015h, 001h, 0C4h, 05Eh ; 0x0bc5
        DB 004h, 026h, 08Bh, 047h, 002h, 089h, 046h, 0FEh, 0C4h, 05Eh, 008h, 026h, 08Bh, 047h, 002h, 089h ; 0x0bd5
        DB 046h, 0FCh, 08Bh, 046h, 0FEh, 023h, 046h, 0FCh, 0A8h, 010h, 074h, 072h, 081h, 066h, 0FEh, 000h ; 0x0be5
        DB 033h, 081h, 066h, 0FCh, 000h, 033h, 08Bh, 046h, 0FEh, 03Bh, 046h, 0FCh, 075h, 003h, 0E9h, 0A3h ; 0x0bf5
        DB 000h, 00Bh, 0C9h, 074h, 003h, 0E9h, 012h, 001h, 08Bh, 046h, 0FEh, 025h, 000h, 003h, 08Bh, 056h ; 0x0c05
        DB 0FCh, 081h, 0E2h, 000h, 003h, 03Bh, 0C2h, 074h, 025h, 08Bh, 046h, 0FCh, 025h, 000h, 003h, 0F7h ; 0x0c15
        DB 0D0h, 023h, 046h, 0FEh, 0F6h, 0C4h, 003h, 074h, 003h, 0E9h, 0EEh, 000h, 081h, 04Eh, 0FEh, 000h ; 0x0c25
        DB 003h, 081h, 04Eh, 0FCh, 000h, 003h, 08Bh, 046h, 0FEh, 03Bh, 046h, 0FCh, 074h, 066h, 08Bh, 046h ; 0x0c35
        DB 0FEh, 00Dh, 000h, 030h, 08Bh, 056h, 0FCh, 081h, 0CAh, 000h, 030h, 03Bh, 0C2h, 074h, 003h, 0E9h ; 0x0c45
        DB 0C8h, 000h, 0F6h, 046h, 0FFh, 010h, 075h, 003h, 0E9h, 0BFh, 000h, 0E9h, 085h, 000h, 08Bh, 046h ; 0x0c55
        DB 0FEh, 023h, 046h, 0FCh, 0F6h, 0C4h, 004h, 074h, 063h, 0C4h, 05Eh, 004h, 026h, 08Bh, 057h, 00Ch ; 0x0c65
        DB 026h, 08Bh, 047h, 00Ah, 0C4h, 05Eh, 008h, 026h, 03Bh, 057h, 00Ch, 075h, 006h, 026h, 03Bh, 047h ; 0x0c75
        DB 00Ah, 074h, 021h, 00Bh, 0C9h, 074h, 003h, 0E9h, 090h, 000h, 0C4h, 05Eh, 004h, 026h, 08Bh, 057h ; 0x0c85
        DB 00Ch, 026h, 08Bh, 047h, 00Ah, 0C4h, 05Eh, 008h, 026h, 00Bh, 047h, 00Ah, 026h, 00Bh, 057h, 00Ch ; 0x0c95
        DB 00Bh, 0C2h, 075h, 076h, 0B9h, 001h, 000h, 0C4h, 05Eh, 004h, 026h, 08Bh, 057h, 008h, 026h, 08Bh ; 0x0ca5
        DB 047h, 006h, 089h, 056h, 006h, 089h, 046h, 004h, 0C4h, 05Eh, 008h, 026h, 08Bh, 057h, 008h, 026h ; 0x0cb5
        DB 08Bh, 047h, 006h, 089h, 056h, 00Ah, 089h, 046h, 008h, 0E9h, 0EFh, 0FEh, 0FFh, 076h, 00Ah, 0FFh ; 0x0cc5
        DB 076h, 008h, 0FFh, 076h, 006h, 0FFh, 076h, 004h, 00Eh, 0E8h, 0E6h, 0FCh, 083h, 0C4h, 008h, 00Bh ; 0x0cd5  ; e8 -> 0x09c7 intra-cell
        DB 0C0h, 074h, 005h, 0B8h, 001h, 000h, 0EBh, 034h, 0F6h, 046h, 0FEh, 002h, 074h, 02Ch, 0F6h, 046h ; 0x0ce5
        DB 0FCh, 001h, 074h, 026h, 0C4h, 05Eh, 004h, 026h, 0F6h, 047h, 008h, 004h, 074h, 01Ch, 06Ah, 001h ; 0x0cf5
        DB 0FFh, 076h, 010h, 0FFh, 076h, 00Eh, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 0FFh ; 0x0d05
        DB 076h, 004h, 0E8h, 04Ah, 0FDh, 083h, 0C4h, 00Eh, 0EBh, 002h, 033h, 0C0h, 05Fh, 05Eh, 0C9h, 0C3h ; 0x0d15  ; e8 -> 0x0a64 intra-cell
FN0D25:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 004h, 056h, 057h, 0FFh, 076h, 006h ; 0x0d25
        CALL    FAR PTR @Op1_4598$qnv             ; 0x0785 9a +st3 -> (1,0x4598) X2942
        DB 059h, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 08Bh, 046h, 0FCh, 00Bh, 046h, 0FEh, 075h, 058h, 081h ; 0x0d36
        DB 07Eh, 006h, 080h, 000h, 077h, 019h, 016h ; 0x0d46
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x07a1 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 0F6h, 047h, 004h ; 0x0d52
        DB 001h, 074h, 005h                    ; 0x0d62
        call    FAR PTR @Op1_48a6$qnv   ; 0x0d65 9a +st3 -> (1,0x48a6) EMITTED
        DB 016h                                ; 0x0d6a
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x07bf 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 083h, 04Fh, 004h ; 0x0d70
        DB 001h, 016h                          ; 0x0d80
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x07d6 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 022h ; 0x0d87
        DB 026h, 08Bh, 047h, 020h, 0EBh, 006h, 08Bh, 056h, 0FEh, 08Bh, 046h, 0FCh, 05Fh, 05Eh, 0C9h, 04Dh ; 0x0d97
        DB 0cbh                                   ; 0x0da7
@Op40_0da8$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x0da8)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 016h  ; 0x0da8
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0803 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 022h ; 0x0db4
        DB 026h, 08Bh, 047h, 020h, 03Bh, 056h, 008h, 075h, 01Eh, 03Bh, 046h, 006h, 075h, 019h, 016h ; 0x0dc4
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0827 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 083h, 067h, 004h ; 0x0dd8
        DB 0FEh, 0EBh, 00Eh, 0FFh, 076h, 008h, 0FFh, 076h, 006h ; 0x0de8
        CALL    FAR PTR @Op1_45f7$qnv             ; 0x0845 9a +st3 -> (1,0x45f7) X2942
        DB 083h, 0C4h, 004h, 05Fh, 05Eh, 05Dh, 04Dh, 0CBh ; 0x0df6
FN0DFE:
        DB 055h, 08Bh, 0ECh, 083h, 0ECh, 004h, 056h, 057h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 06Ah, 000h ; 0x0dfe
        DB 0FFh, 076h, 00Eh, 0FFh, 076h, 00Ch, 0FFh, 076h, 006h, 0FFh, 076h, 004h, 0E8h, 098h, 0FDh, 083h ; 0x0e0e  ; e8 -> 0x0bb5 intra-cell
        DB 0C4h, 00Eh, 00Bh, 0C0h, 074h, 003h, 0E9h, 099h, 000h, 0C4h, 05Eh, 004h, 026h, 08Bh, 047h, 002h ; 0x0e1e
        DB 089h, 046h, 0FEh, 0C4h, 05Eh, 00Ch, 026h, 08Bh, 047h, 002h, 089h, 046h, 0FCh, 0F6h, 046h, 0FCh ; 0x0e2e
        DB 020h, 074h, 073h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 06Ah, 001h, 0C4h, 05Eh, 00Ch, 026h, 0FFh ; 0x0e3e
        DB 077h, 008h, 026h, 0FFh, 077h, 006h, 0FFh, 076h, 006h, 0FFh, 076h, 004h, 0E8h, 058h, 0FDh, 083h ; 0x0e4e  ; e8 -> 0x0bb5 intra-cell
        DB 0C4h, 00Eh, 00Bh, 0C0h, 075h, 05Ch, 0C4h, 05Eh, 00Ch, 026h, 08Bh, 057h, 008h, 026h, 08Bh, 047h ; 0x0e5e
        DB 006h, 089h, 056h, 00Eh, 089h, 046h, 00Ch, 0C4h, 05Eh, 00Ch, 026h, 08Bh, 047h, 002h, 089h, 046h ; 0x0e6e
        DB 0FCh, 0F6h, 046h, 0FCh, 010h, 074h, 072h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 06Ah, 000h, 0FFh ; 0x0e7e
        DB 076h, 00Eh, 0FFh, 076h, 00Ch, 0FFh, 076h, 006h, 0FFh, 076h, 004h, 0E8h, 019h, 0FDh, 083h, 0C4h ; 0x0e8e  ; e8 -> 0x0bb5 intra-cell
        DB 00Eh, 00Bh, 0C0h, 075h, 01Dh, 08Bh, 046h, 0FEh, 025h, 000h, 030h, 08Bh, 056h, 0FCh, 081h, 0E2h ; 0x0e9e
        DB 000h, 030h, 03Bh, 0C2h, 075h, 043h, 0F6h, 046h, 0FCh, 010h, 074h, 03Dh, 0F6h, 046h, 010h, 001h ; 0x0eae
        DB 074h, 005h, 0B8h, 001h, 000h, 0EBh, 034h, 0F6h, 046h, 0FEh, 010h, 074h, 02Ch, 0F6h, 046h, 0FFh ; 0x0ebe
        DB 020h, 074h, 006h, 0F6h, 046h, 0FDh, 020h, 074h, 020h, 0F6h, 046h, 0FCh, 040h, 074h, 01Ah, 08Bh ; 0x0ece
        DB 046h, 0FEh, 025h, 000h, 003h, 08Bh, 056h, 0FCh, 081h, 0E2h, 000h, 003h, 03Bh, 0C2h, 075h, 005h ; 0x0ede
        DB 0B8h, 001h, 000h, 0EBh, 002h, 033h, 0C0h, 0EBh, 002h, 033h, 0C0h, 05Fh, 05Eh, 0C9h, 0C3h ; 0x0eee

SEG40C  ENDS
        END
