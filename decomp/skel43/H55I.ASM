; H55I.ASM - HH16 ord-40 (SEG40C) variant of src2/skel27/T55I.ASM
; [0x35cc,0x3c2f) 1635 B. Ticket 003-task-skel43-widen (org 20261022-2100,
; lane Skel43Widen). Bytes = the M16 cell with the twin DGROUP immediates
; bound to HH16's values (3 sites, re-measured this session; class
; law A: HH=M16+0x1AE/UN=M16-0x640, B: HH=M16+0x3D74/UN=M16+0x345C);
; every other byte identical. Gate:
;   python3 src2/skel43/../skel27/obj_gate.py --target iso_extract/HH16.EXE --ordinal 40 \
;       --asm src2/skel43/H55I.ASM=0x35cc-0x3c2f
; T35CC3C2F.ASM - MAIN16 ord-55 cell [0x35cc,0x3c2f) (1635 B of 15,716; seg 55 gid 0x11b0). TRUE TRIPLE:
; one cell set serves MAIN16-55 + HH16-40 + UNLOCK-40
; (47,148 B per pass; pairwise 99.76%, the only deltas the
; 19 x 2-B DGROUP-immediate runs - literal-debt rows).
; Session-19 LAW: DB-verbatim + far-call mnemonics only;
; gated by src2/skel27/obj_gate.py --asm. Ticket 002, run
; 20261022-1903, lane Ord55Triple. WIRED 20261022 (ticket 006-task-megawire).

        .286

; PROVIDERS (EXTRN demanded by this cell's far calls):
        EXTRN   @Op1_0dd6$qnv:FAR
        EXTRN   @Op1_0ef4$qnv:FAR
        EXTRN   @Op1_14db$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_153a$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op40_3c76$qnv:FAR
        EXTRN   @Op40_0994$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_1b2b$qnv:FAR
        EXTRN   @Op1_1398$qnv:FAR

        PUBLIC  @Op40_36f0$qnv
        PUBLIC  @Op40_35cc$qnv
SEG40C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG40C

Z35CC:
@Op40_35cc$qnv:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 006h, 056h, 057h, 08Bh, 046h, 006h, 089h, 046h, 0FEh, 083h ; 0x35cc
        DB 07Eh, 0FEh, 0FFh, 074h, 02Ch, 08Bh, 05Eh, 0FEh, 036h, 08Bh, 057h, 004h, 036h, 08Bh, 047h, 002h ; 0x35dc
        DB 005h, 0F8h, 0FFh, 089h, 056h, 0FCh, 089h, 046h, 0FAh, 06Ah, 008h, 01Eh, 068h, 0FFh, 040h, 0FFh ; 0x35ec  ; TWIN class A M16 0x3F51 HH16 0x40FF bound
        DB 076h, 0FCh, 0FFh, 076h, 0FAh        ; 0x35fc
        CALL    FAR PTR @Op1_1398$qnv             ; 0x0036 9a +st3 -> (1,0x1398) X2942
        DB 083h, 0C4h, 00Ah, 00Bh, 0C0h, 074h, 005h, 0B8h, 0FFh, 0FFh, 0EBh, 007h, 08Bh, 05Eh, 0FEh, 036h ; 0x3606
        DB 08Bh, 047h, 00Ch, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh, 056h, 057h, 016h ; 0x3616
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0056 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 018h ; 0x3626
        DB 026h, 08Bh, 047h, 016h, 05Fh, 05Eh, 0CBh, 056h, 057h, 016h ; 0x3636
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0075 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 047h, 01Ah ; 0x3645
        DB 05Fh, 05Eh, 0CBh, 056h, 057h, 016h  ; 0x3655
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0090 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 01Eh ; 0x3660
        DB 026h, 08Bh, 047h, 01Ch, 05Fh, 05Eh, 0CBh, 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 004h, 056h, 057h ; 0x3670
        DB 08Bh, 046h, 006h, 00Bh, 046h, 008h, 075h, 012h, 06Ah, 008h ; 0x3680
        CALL    FAR PTR @Op1_415e$qnv             ; 0x00bf 9a +st3 -> (1,0x415e) X2942
        DB 059h, 089h, 056h, 008h, 089h, 046h, 006h, 00Bh, 0C2h, 074h, 03Ah, 0C4h, 05Eh, 006h, 026h, 0C7h ; 0x368f
        DB 047h, 002h                             ; 0x369f
        DB      0ffh, 0ffh              ; 0x00d5 +st2 -> (40,0x0994) X2942 (BandDrift43-117: was DW OFFSET @Op40_0994$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 007h                       ; 0x36a3
        DB      0ffh, 0ffh                     ; 0x00da +st5 -> (40,0x3c76) X2942 (XSegRevert-113: was DW SEG @Op40_3c76$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah  ; 0x36a8
        DB 000h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 016h, 0C7h, 046h, 0FEh, 000h ; 0x36af
        DB 000h, 0C7h, 046h, 0FCh, 000h, 000h, 08Dh, 046h, 0FCh, 050h, 00Eh, 068h, 059h, 03Ch, 00Eh, 0E8h ; 0x36bf  ; e8 -> 0x18c9 cross-cell
        DB 0F8h, 0E1h, 083h, 0C4h, 01Ah, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x36cf
        DB 045h, 055h, 08Bh, 0ECh, 056h, 057h, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 05Fh, 05Eh, 05Dh, 04Dh ; 0x36df
        DB 0cbh                                   ; 0x36ef
@Op40_36f0$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x36f0)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08bh, 056h, 00ah, 08bh, 046h, 006h, 00bh, 046h, 008h  ; 0x36f0
        DB 074h, 021h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h  ; 0x36ff
        DB      0ffh, 0ffh              ; 0x013c +st2 -> (40,0x0994) X2942 (BandDrift43-117: was DW OFFSET @Op40_0994$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 007h                       ; 0x370a
        DB      0ffh, 0ffh                     ; 0x0141 +st5 -> (40,0x3c76) X2942 (XSegRevert-113: was DW SEG @Op40_3c76$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0F6h, 0C2h, 001h, 074h, 00Eh, 0FFh, 076h, 008h, 0FFh, 076h, 006h ; 0x370f
        CALL    FAR PTR @Op1_40be$qnv             ; 0x014f 9a +st3 -> (1,0x40be) X2942
        DB 083h, 0C4h, 004h, 05Fh, 05Eh, 05Dh, 04Dh, 0CBh ; 0x371f
FN3727:
        DB 045h, 055h, 08Bh, 0ECh, 056h, 057h, 0C4h, 05Eh, 00Ah, 026h, 0FFh, 077h, 006h, 026h, 0FFh, 077h ; 0x3727
        DB 004h, 0C4h, 05Eh, 006h, 026h, 0FFh, 077h, 006h, 026h, 0FFh, 077h, 004h, 00Eh, 0E8h, 080h, 0D2h ; 0x3737  ; e8 -> 0x09c7 cross-cell
        DB 083h, 0C4h, 008h, 00Bh, 0C0h, 074h, 005h, 0B8h, 001h, 000h, 0EBh, 002h, 033h, 0C0h, 05Fh, 05Eh ; 0x3747
        DB 05Dh, 04Dh, 0CBh, 045h, 055h, 08Bh, 0ECh, 056h, 057h, 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 0FFh ; 0x3757
        DB 076h, 008h, 0FFh, 076h, 006h, 00Eh, 0E8h, 0B7h, 0FFh, 083h, 0C4h, 008h, 098h, 0F7h, 0D8h, 01Bh ; 0x3767  ; e8 -> 0x3727 intra-cell
        DB 0C0h, 040h, 05Fh, 05Eh, 05Dh, 04Dh, 0CBh, 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 008h, 056h, 057h ; 0x3777
        DB 0C4h, 05Eh, 006h, 026h, 08Bh, 047h, 004h, 026h, 00Bh, 047h, 006h, 075h, 004h, 0B0h, 000h, 0EBh ; 0x3787
        DB 058h, 0C4h, 05Eh, 00Ah, 026h, 08Bh, 047h, 004h, 026h, 00Bh, 047h, 006h, 075h, 004h, 0B0h, 001h ; 0x3797
        DB 0EBh, 047h, 0C4h, 05Eh, 00Ah, 026h, 08Bh, 057h, 006h, 089h, 056h, 0FEh, 026h, 08Bh, 047h, 004h ; 0x37a7
        DB 089h, 046h, 0FCh, 0C4h, 05Eh, 0FCh, 026h, 003h, 047h, 004h, 052h, 050h, 0C4h, 05Eh, 006h, 026h ; 0x37b7
        DB 08Bh, 057h, 006h, 089h, 056h, 0FAh, 026h, 08Bh, 047h, 004h, 089h, 046h, 0F8h, 0C4h, 05Eh, 0F8h ; 0x37c7
        DB 026h, 003h, 047h, 004h, 052h, 050h  ; 0x37d7
        CALL    FAR PTR @Op1_153a$qnv             ; 0x0212 9a +st3 -> (1,0x153a) X2942
        DB 083h, 0C4h, 008h, 00Bh, 0C0h, 07Dh, 005h, 0B8h, 001h, 000h, 0EBh, 002h, 033h, 0C0h, 05Fh, 05Eh ; 0x37e2
        DB 0C9h, 04Dh, 0CBh, 045h, 055h, 08Bh, 0ECh, 056h, 057h, 0C4h, 05Eh, 006h, 026h, 0FFh, 077h, 006h ; 0x37f2
        DB 026h, 0FFh, 077h, 004h, 00Eh, 0E8h, 096h, 0D1h, 083h, 0C4h, 004h, 05Fh, 05Eh, 05Dh, 04Dh, 0CBh ; 0x3802  ; e8 -> 0x09a0 cross-cell
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 008h, 056h, 057h, 08Bh, 056h, 014h, 08Bh, 046h, 012h, 089h ; 0x3812
        DB 056h, 0FAh, 089h, 046h, 0F8h, 08Bh, 046h, 006h, 00Bh, 046h, 008h, 075h, 021h, 06Ah, 000h, 06Ah ; 0x3822
        DB 000h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 01Eh ; 0x3832
        DB 068h, 014h, 08Eh, 00Eh, 068h, 043h, 03Ch, 00Eh, 0E8h, 07Ch, 0E0h, 083h, 0C4h, 01Ah, 0C4h, 05Eh ; 0x3842  ; e8 -> 0x18c9 cross-cell; TWIN class B M16 0x50A0 HH16 0x8E14 bound
        DB 00Ah, 08Bh, 056h, 00Ch, 08Bh, 046h, 00Ah, 026h, 02Bh, 047h, 0FEh, 089h, 056h, 00Ch, 089h, 046h ; 0x3852
        DB 00Ah, 0C4h, 05Eh, 00Ah, 026h, 08Bh, 057h, 0FAh, 026h, 08Bh, 047h, 0F8h, 089h, 056h, 0FEh, 089h ; 0x3862
        DB 046h, 0FCh, 0C4h, 05Eh, 0F8h, 08Bh, 056h, 0FEh, 08Bh, 046h, 0FCh, 026h, 089h, 057h, 006h, 026h ; 0x3872
        DB 089h, 047h, 004h, 08Bh, 056h, 0FAh, 08Bh, 046h, 0F8h, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x3882
FN3890:
        DB 055h, 08Bh, 0ECh, 083h, 0ECh, 020h, 056h, 057h, 0C7h, 046h, 0F8h, 000h, 000h, 0C7h, 046h, 0F6h ; 0x3890
        DB 000h, 000h, 0C7h, 046h, 0F4h, 000h, 000h, 0C7h, 046h, 0F2h, 000h, 000h, 08Bh, 046h, 018h, 00Bh ; 0x38a0
        DB 046h, 01Ah, 074h, 017h, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 01Ah, 0FFh, 076h, 018h ; 0x38b0
        DB 00Eh, 0E8h, 003h, 0D1h, 083h, 0C4h, 008h, 00Bh, 0C0h, 075h, 00Ah, 0C4h, 05Eh, 008h, 026h, 0F6h ; 0x38c0  ; e8 -> 0x09c7 cross-cell
        DB 047h, 008h, 004h, 075h, 007h, 033h, 0D2h, 033h, 0C0h, 0E9h, 0F3h, 001h, 0C7h, 046h, 0FAh, 000h ; 0x38d0
        DB 000h, 0C4h, 05Eh, 008h, 08Bh, 056h, 00Ah, 08Bh, 046h, 008h, 026h, 003h, 047h, 00Ch, 089h, 056h ; 0x38e0
        DB 0FEh, 089h, 046h, 0FCh, 0C4h, 05Eh, 0FCh, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 089h, 056h ; 0x38f0
        DB 0E6h, 089h, 046h, 0E4h, 08Bh, 046h, 0E4h, 00Bh, 046h, 0E6h, 075h, 003h, 0E9h, 088h, 001h, 0C4h ; 0x3900
        DB 05Eh, 0FCh, 026h, 0F6h, 047h, 006h, 008h, 074h, 003h, 0E9h, 074h, 001h, 083h, 07Eh, 01Eh, 000h ; 0x3910
        DB 074h, 014h, 0C4h, 05Eh, 0FCh, 026h, 08Bh, 047h, 006h, 025h, 003h, 000h, 03Dh, 003h, 000h, 075h ; 0x3920
        DB 005h, 0B8h, 001h, 000h, 0EBh, 002h, 033h, 0C0h, 089h, 046h, 0F0h, 0C4h, 05Eh, 0FCh, 08Bh, 056h ; 0x3930
        DB 006h, 08Bh, 046h, 004h, 026h, 003h, 047h, 004h, 089h, 056h, 0EEh, 089h, 046h, 0ECh, 08Bh, 056h ; 0x3940
        DB 022h, 08Bh, 046h, 020h, 089h, 056h, 0EAh, 089h, 046h, 0E8h, 0C4h, 05Eh, 0FCh, 026h, 0F6h, 047h ; 0x3950
        DB 006h, 004h, 074h, 01Bh, 0C4h, 05Eh, 0ECh, 026h, 08Bh, 007h, 08Bh, 056h, 0EEh, 089h, 056h, 0EEh ; 0x3960
        DB 089h, 046h, 0ECh, 08Bh, 056h, 0E6h, 08Bh, 046h, 0E4h, 089h, 056h, 0EAh, 089h, 046h, 0E8h, 0FFh ; 0x3970
        DB 076h, 0E6h, 0FFh, 076h, 0E4h, 0FFh, 076h, 012h, 0FFh, 076h, 010h, 00Eh, 0E8h, 038h, 0D0h, 083h ; 0x3980  ; e8 -> 0x09c7 cross-cell
        DB 0C4h, 008h, 00Bh, 0C0h, 075h, 06Bh, 0C4h, 05Eh, 0E4h, 026h, 0F6h, 047h, 008h, 004h, 075h, 003h ; 0x3990
        DB 0E9h, 0EDh, 000h, 0FFh, 076h, 0EAh, 0FFh, 076h, 0E8h, 0FFh, 076h, 0F0h, 0FFh, 076h, 01Ch, 0FFh ; 0x39a0
        DB 076h, 01Ah, 0FFh, 076h, 018h, 0FFh, 076h, 016h, 0FFh, 076h, 014h, 0FFh, 076h, 012h, 0FFh, 076h ; 0x39b0
        DB 010h, 0FFh, 076h, 00Eh, 0FFh, 076h, 00Ch, 0FFh, 076h, 0E6h, 0FFh, 076h, 0E4h, 0FFh, 076h, 0EEh ; 0x39c0
        DB 0FFh, 076h, 0ECh, 0E8h, 0BAh, 0FEh, 083h, 0C4h, 020h, 089h, 056h, 0E2h, 089h, 046h, 0E0h, 08Bh ; 0x39d0  ; e8 -> 0x3890 intra-cell
        DB 046h, 0E0h, 00Bh, 046h, 0E2h, 075h, 003h, 0E9h, 0A6h, 000h, 08Bh, 056h, 0E2h, 08Bh, 046h, 0E0h ; 0x39e0
        DB 089h, 056h, 0EEh, 089h, 046h, 0ECh, 08Bh, 05Eh, 01Ch, 036h, 08Bh, 007h, 089h, 046h, 0F0h, 0EBh ; 0x39f0
        DB 05Ch, 08Bh, 046h, 00Ch, 00Bh, 046h, 00Eh, 074h, 019h, 08Bh, 056h, 00Eh, 08Bh, 046h, 00Ch, 03Bh ; 0x3a00
        DB 056h, 0EEh, 075h, 07Ch, 03Bh, 046h, 0ECh, 075h, 077h, 08Bh, 056h, 0EEh, 08Bh, 046h, 0ECh, 0E9h ; 0x3a10
        DB 0ADh, 000h, 08Bh, 046h, 014h, 00Bh, 046h, 016h, 074h, 033h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h ; 0x3a20
        DB 0FFh, 076h, 01Ch, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 0FFh, 076h, 01Ah, 0FFh, 076h ; 0x3a30
        DB 018h, 0FFh, 076h, 016h, 0FFh, 076h, 014h, 0FFh, 076h, 0E6h, 0FFh, 076h, 0E4h, 0FFh, 076h, 0EEh ; 0x3a40
        DB 0FFh, 076h, 0ECh, 0E8h, 03Ah, 0FEh, 083h, 0C4h, 020h, 00Bh, 0C2h, 074h, 033h, 083h, 07Eh, 0F2h ; 0x3a50  ; e8 -> 0x3890 intra-cell
        DB 000h, 074h, 018h, 08Bh, 056h, 0EEh, 08Bh, 046h, 0ECh, 03Bh, 056h, 0F6h, 075h, 00Dh, 03Bh, 046h ; 0x3a60
        DB 0F4h, 075h, 008h, 08Bh, 046h, 0F0h, 009h, 046h, 0F8h, 0EBh, 015h, 0FFh, 046h, 0F2h, 08Bh, 056h ; 0x3a70
        DB 0EEh, 08Bh, 046h, 0ECh, 089h, 056h, 0F6h, 089h, 046h, 0F4h, 08Bh, 046h, 0F0h, 089h, 046h, 0F8h ; 0x3a80
        DB 083h, 046h, 0FCh, 008h, 0E9h, 05Dh, 0FEh, 083h, 07Eh, 0FAh, 000h, 075h, 013h, 0FFh, 046h, 0FAh ; 0x3a90
        DB 0C4h, 05Eh, 008h, 08Bh, 056h, 00Ah, 08Bh, 046h, 008h, 026h, 003h, 047h, 00Ah, 0E9h, 03Eh, 0FEh ; 0x3aa0
        DB 08Bh, 05Eh, 01Ch, 08Bh, 046h, 0F8h, 036h, 089h, 007h, 083h, 07Eh, 0F2h, 001h, 074h, 00Ah, 0C7h ; 0x3ab0
        DB 046h, 0F6h, 000h, 000h, 0C7h, 046h, 0F4h, 000h, 000h, 08Bh, 056h, 0F6h, 08Bh, 046h, 0F4h, 05Fh ; 0x3ac0
        DB 05Eh, 0C9h, 0C3h, 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 016h, 056h, 057h, 08Bh, 056h, 010h, 08Bh ; 0x3ad0
        DB 046h, 00Eh, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 08Bh, 056h, 014h, 08Bh, 046h, 012h, 089h, 056h ; 0x3ae0
        DB 0FAh, 089h, 046h, 0F8h, 08Bh, 046h, 006h, 00Bh, 046h, 008h, 075h, 003h, 0E9h, 000h, 001h, 0C4h ; 0x3af0
        DB 05Eh, 00Ah, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 026h, 02Bh, 047h, 0FCh, 089h, 056h, 0F2h, 089h ; 0x3b00
        DB 046h, 0F0h, 0C4h, 05Eh, 00Ah, 08Bh, 056h, 00Ch, 08Bh, 046h, 00Ah, 026h, 02Bh, 047h, 0FEh, 089h ; 0x3b10
        DB 056h, 00Ch, 089h, 046h, 00Ah, 0C4h, 05Eh, 00Ah, 026h, 08Bh, 057h, 0FAh, 026h, 08Bh, 047h, 0F8h ; 0x3b20
        DB 089h, 056h, 0F6h, 089h, 046h, 0F4h, 08Bh, 046h, 012h, 00Bh, 046h, 014h, 074h, 017h, 0FFh, 076h ; 0x3b30
        DB 0F6h, 0FFh, 076h, 0F4h, 0FFh, 076h, 0FAh, 0FFh, 076h, 0F8h, 00Eh, 0E8h, 079h, 0CEh, 083h, 0C4h ; 0x3b40  ; e8 -> 0x09c7 cross-cell
        DB 008h, 00Bh, 0C0h, 074h, 009h, 08Bh, 056h, 0F2h, 08Bh, 046h, 0F0h, 0E9h, 0CCh, 000h, 0FFh, 076h ; 0x3b50
        DB 0F6h, 0FFh, 076h, 0F4h, 0FFh, 076h, 0FEh, 0FFh, 076h, 0FCh, 00Eh, 0E8h, 059h, 0CEh, 083h, 0C4h ; 0x3b60  ; e8 -> 0x09c7 cross-cell
        DB 008h, 00Bh, 0C0h, 075h, 040h, 06Ah, 000h, 06Ah, 000h, 06Ah, 001h, 08Dh, 046h, 0EAh, 050h, 0FFh ; 0x3b70
        DB 076h, 0FEh, 0FFh, 076h, 0FCh, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 0FFh, 076h, 0FAh, 0FFh, 076h ; 0x3b80
        DB 0F8h, 06Ah, 000h, 06Ah, 000h, 0FFh, 076h, 0F6h, 0FFh, 076h, 0F4h, 0FFh, 076h, 0F2h, 0FFh, 076h ; 0x3b90
        DB 0F0h, 0E8h, 0ECh, 0FCh, 083h, 0C4h, 020h, 089h, 056h, 0EEh, 089h, 046h, 0ECh, 08Bh, 046h, 0ECh ; 0x3ba0  ; e8 -> 0x3890 intra-cell
        DB 00Bh, 046h, 0EEh, 075h, 042h, 06Ah, 000h, 06Ah, 000h, 06Ah, 001h, 08Dh, 046h, 0EAh, 050h, 06Ah ; 0x3bb0
        DB 000h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 0FFh, 076h, 0FAh, 0FFh, 076h, 0F8h, 06Ah, 000h, 06Ah ; 0x3bc0
        DB 000h, 0FFh, 076h, 0F6h, 0FFh, 076h, 0F4h, 0FFh, 076h, 0F2h, 0FFh, 076h, 0F0h, 0E8h, 0B0h, 0FCh ; 0x3bd0  ; e8 -> 0x3890 intra-cell
        DB 083h, 0C4h, 020h, 089h, 056h, 0EEh, 089h, 046h, 0ECh, 08Bh, 046h, 0ECh, 00Bh, 046h, 0EEh, 074h ; 0x3be0
        DB 00Eh, 083h, 07Eh, 0EAh, 000h, 074h, 008h, 08Bh, 056h, 0EEh, 08Bh, 046h, 0ECh, 0EBh, 02Bh, 083h ; 0x3bf0
        DB 07Eh, 016h, 000h, 074h, 021h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 06Ah ; 0x3c00
        DB 000h, 06Ah, 000h, 06Ah, 000h, 06Ah, 000h, 01Eh, 068h, 015h, 08Eh, 00Eh, 068h, 02Fh, 03Ch, 00Eh ; 0x3c10  ; TWIN class B M16 0x50A1 HH16 0x8E15 bound
        DB 0E8h, 0A6h, 0DCh, 083h, 0C4h, 01Ah, 033h, 0D2h, 033h, 0C0h, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x3c20  ; e8 -> 0x18c9 cross-cell

SEG40C  ENDS
        END
