; H55F.ASM - HH16 ord-40 (SEG40C) variant of src2/skel27/T55F.ASM
; [0x1ada,0x2296) 1980 B. Ticket 003-task-skel43-widen (org 20261022-2100,
; lane Skel43Widen). Bytes = the M16 cell with the twin DGROUP immediates
; bound to HH16's values (0 sites, re-measured this session; class
; law A: HH=M16+0x1AE/UN=M16-0x640, B: HH=M16+0x3D74/UN=M16+0x345C);
; every other byte identical. Gate:
;   python3 src2/skel43/../skel27/obj_gate.py --target iso_extract/HH16.EXE --ordinal 40 \
;       --asm src2/skel43/H55F.ASM=0x1ada-0x2296
; T1ADA2296.ASM - MAIN16 ord-55 cell [0x1ada,0x2296) (1980 B of 15,716; seg 55 gid 0x11b0). TRUE TRIPLE:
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
        EXTRN   @Op1_13c2$qnv:FAR
        EXTRN   @Op1_1b2b$qnv:FAR
        EXTRN   @Op40_0994$qnv:FAR

        PUBLIC  @Op40_1f6c$qnv
        PUBLIC  @Op40_1fba$qnv
        PUBLIC  @Op40_1f54$qnv
SEG40C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG40C

Z1ADA:
        DB 056h, 057h, 05Fh, 05Eh, 0CBh        ; 0x1ada
FN1ADF:
        DB 050h, 051h, 052h, 053h, 054h, 055h, 056h, 057h, 01Eh, 006h, 08Bh, 0ECh, 081h, 0ECh, 086h, 001h ; 0x1adf
        DB 08Dh, 086h, 07Ah, 0FFh, 050h, 00Eh, 0E8h, 0E2h, 0FFh, 059h, 09Ch, 058h, 089h, 046h, 0F8h, 080h ; 0x1aef  ; e8 -> 0x1ada intra-cell
        DB 03Eh, 034h, 000h, 003h, 073h, 003h, 0E9h, 0B4h, 000h, 066h, 060h, 089h, 066h, 0F6h, 06Ah, 020h ; 0x1aff
        DB 016h, 0FFh, 076h, 0F6h, 016h, 08Dh, 086h, 07Ah, 0FEh, 050h ; 0x1b0f
        CALL    FAR PTR @Op1_13c2$qnv             ; 0x0040 9a +st3 -> (1,0x13c2) X2942
        DB 083h, 0C4h, 00Ah, 066h, 061h, 08Bh, 096h, 07Ch, 0FEh, 08Bh, 086h, 07Ah, 0FEh, 089h, 096h, 04Ch ; 0x1b1e
        DB 0FFh, 089h, 086h, 04Ah, 0FFh, 08Bh, 096h, 080h, 0FEh, 08Bh, 086h, 07Eh, 0FEh, 089h, 096h, 050h ; 0x1b2e
        DB 0FFh, 089h, 086h, 04Eh, 0FFh, 08Bh, 096h, 08Ch, 0FEh, 08Bh, 086h, 08Ah, 0FEh, 089h, 096h, 054h ; 0x1b3e
        DB 0FFh, 089h, 086h, 052h, 0FFh, 08Bh, 096h, 090h, 0FEh, 08Bh, 086h, 08Eh, 0FEh, 089h, 096h, 058h ; 0x1b4e
        DB 0FFh, 089h, 086h, 056h, 0FFh, 08Bh, 096h, 094h, 0FEh, 08Bh, 086h, 092h, 0FEh, 089h, 096h, 05Ch ; 0x1b5e
        DB 0FFh, 089h, 086h, 05Ah, 0FFh, 08Bh, 096h, 098h, 0FEh, 08Bh, 086h, 096h, 0FEh, 089h, 096h, 060h ; 0x1b6e
        DB 0FFh, 089h, 086h, 05Eh, 0FFh, 08Bh, 096h, 084h, 0FEh, 08Bh, 086h, 082h, 0FEh, 089h, 096h, 064h ; 0x1b7e
        DB 0FFh, 089h, 086h, 062h, 0FFh, 066h, 09Ch, 066h, 058h, 066h, 0C1h, 0E8h, 010h, 089h, 086h, 070h ; 0x1b8e
        DB 0FFh, 08Bh, 046h, 0F8h, 089h, 086h, 06Eh, 0FFh, 0C7h, 086h, 040h, 0FFh, 000h, 000h, 08Ch, 0A6h ; 0x1b9e
        DB 03Eh, 0FFh, 0C7h, 086h, 03Ch, 0FFh, 000h, 000h, 08Ch, 0AEh, 03Ah, 0FFh, 0EBh, 049h, 033h, 0C0h ; 0x1bae
        DB 033h, 0D2h, 089h, 086h, 064h, 0FFh, 089h, 096h, 062h, 0FFh, 089h, 086h, 060h, 0FFh, 089h, 096h ; 0x1bbe
        DB 05Eh, 0FFh, 089h, 086h, 05Ch, 0FFh, 089h, 096h, 05Ah, 0FFh, 089h, 086h, 058h, 0FFh, 089h, 096h ; 0x1bce
        DB 056h, 0FFh, 089h, 086h, 054h, 0FFh, 089h, 096h, 052h, 0FFh, 089h, 086h, 050h, 0FFh, 089h, 096h ; 0x1bde
        DB 04Eh, 0FFh, 089h, 086h, 04Ch, 0FFh, 089h, 096h, 04Ah, 0FFh, 08Bh, 046h, 0F8h, 0C7h, 086h, 070h ; 0x1bee
        DB 0FFh, 000h, 000h, 089h, 086h, 06Eh, 0FFh, 08Bh, 096h, 064h, 0FFh, 08Bh, 086h, 062h, 0FFh, 005h ; 0x1bfe
        DB 018h, 000h, 083h, 0D2h, 000h, 089h, 096h, 074h, 0FFh, 089h, 086h, 072h, 0FFh, 081h, 07Eh, 01Ah ; 0x1c0e
        DB 0EFh, 00Eh, 075h, 014h, 081h, 07Eh, 018h, 0CEh, 0FAh, 075h, 00Dh, 0C4h, 05Eh, 024h, 026h, 08Bh ; 0x1c1e
        DB 057h, 006h, 026h, 08Bh, 047h, 004h, 0EBh, 00Eh, 089h, 06Eh, 0F6h, 08Bh, 05Eh, 0F6h, 036h, 08Bh ; 0x1c2e
        DB 057h, 016h, 036h, 08Bh, 047h, 014h, 089h, 056h, 0FCh, 089h, 046h, 0FAh, 08Bh, 046h, 0FAh, 0C7h ; 0x1c3e
        DB 086h, 068h, 0FFh, 000h, 000h, 089h, 086h, 066h, 0FFh, 08Bh, 046h, 0FCh, 0C7h, 086h, 06Ch, 0FFh ; 0x1c4e
        DB 000h, 000h, 089h, 086h, 06Ah, 0FFh, 06Ah, 014h, 016h, 055h, 016h, 08Dh, 086h, 09Ah, 0FEh, 050h ; 0x1c5e
        CALL    FAR PTR @Op1_13c2$qnv             ; 0x0195 9a +st3 -> (1,0x13c2) X2942
        DB 083h, 0C4h, 00Ah, 08Bh, 086h, 09Ch, 0FEh, 0C7h, 086h, 048h, 0FFh, 000h, 000h, 089h, 086h, 046h ; 0x1c73
        DB 0FFh, 08Bh, 086h, 09Ah, 0FEh, 0C7h, 086h, 044h, 0FFh, 000h, 000h, 089h, 086h, 042h, 0FFh, 0C7h ; 0x1c83
        DB 086h, 078h, 0FFh, 000h, 000h, 08Ch, 096h, 076h, 0FFh, 08Bh, 086h, 0ACh, 0FEh, 089h, 086h, 05Eh ; 0x1c93
        DB 0FFh, 08Bh, 086h, 0A6h, 0FEh, 089h, 086h, 052h, 0FFh, 08Bh, 086h, 0AAh, 0FEh, 089h, 086h, 05Ah ; 0x1ca3
        DB 0FFh, 08Bh, 086h, 0A8h              ; 0x1cb3
FN1CB7:
        DB 0FEh, 089h, 086h, 056h, 0FFh, 08Bh, 086h, 0A0h, 0FEh, 089h, 086h, 04Eh, 0FFh, 08Bh, 086h, 09Eh ; 0x1cb7
        DB 0FEh, 089h, 086h, 04Ah, 0FFh, 08Bh, 086h, 0A2h, 0FEh, 089h, 086h, 062h, 0FFh, 08Bh, 056h, 01Ah ; 0x1cc7
        DB 08Bh, 046h, 018h, 081h, 0E2h, 0FFh, 0EFh, 089h, 056h, 0ACh, 089h, 046h, 0AAh, 08Bh, 056h, 01Eh ; 0x1cd7
        DB 08Bh, 046h                          ; 0x1ce7
FN1CE9:
        DB 01Ch, 089h, 056h, 0B0h, 089h, 046h, 0AEh, 08Bh, 056h, 0FCh, 08Bh, 046h, 0FAh, 089h, 056h, 0B6h ; 0x1ce9
        DB 089h, 046h, 0B4h, 0C7h, 046h, 0B2h, 000h, 000h, 08Bh, 046h, 024h, 00Bh, 046h, 026h, 075h, 00Ah ; 0x1cf9
FN1D09:
        DB 0C7h, 046h, 022h, 000h, 000h, 0C7h, 046h, 020h, 000h, 000h, 083h, 07Eh, 022h, 000h, 072h, 012h ; 0x1d09
        DB 077h, 006h, 083h, 07Eh, 020h, 00Fh, 076h, 00Ah, 0C7h, 046h, 022h, 000h, 000h, 0C7h, 046h, 020h ; 0x1d19
        DB 00Fh, 000h, 08Bh, 046h, 020h, 089h, 046h, 0B8h, 0C7h, 046h, 0FEh, 000h, 000h, 0EBh, 027h, 08Bh ; 0x1d29
        DB 05Eh, 0FEh, 0C1h, 0E3h, 002h, 08Dh, 046h, 0BAh, 003h, 0D8h, 08Bh, 046h, 0FEh, 0C1h, 0E0h, 002h ; 0x1d39
        DB 0C4h, 076h, 024h, 003h, 0F0h, 026h, 08Bh, 054h, 002h, 026h, 08Bh, 004h, 036h, 089h, 057h, 002h ; 0x1d49
        DB 036h, 089h, 007h, 0FFh, 046h, 0FEh, 08Bh, 046h, 0FEh, 033h, 0D2h, 03Bh, 056h, 022h, 072h, 0CFh ; 0x1d59
        DB 075h, 005h, 03Bh, 046h, 020h, 072h, 0C8h, 06Ah, 0FFh, 016h, 08Dh, 086h, 0AEh, 0FEh, 050h, 08Dh ; 0x1d69
        DB 046h, 0AAh, 050h, 00Eh, 0E8h, 05Bh, 0FCh, 083h, 0C4h, 008h, 00Bh, 0C0h, 075h, 032h, 0F6h, 046h ; 0x1d79  ; e8 -> 0x19db cross-cell
        DB 01Ch, 001h, 074h, 04Ah, 0C7h, 046h, 0ACh, 000h, 0C0h, 0C7h, 046h, 0AAh, 025h, 000h, 08Bh, 056h ; 0x1d89
        DB 01Eh, 08Bh, 046h, 01Ch, 089h, 056h, 0B0h, 089h, 046h, 0AEh, 0C7h, 046h, 0B6h, 000h, 000h, 0C7h ; 0x1d99
        DB 046h, 0B4h, 000h, 000h, 0C7h, 046h, 0B2h, 000h, 000h, 0C7h, 046h, 0B8h, 000h, 000h, 0EBh, 0B7h ; 0x1da9
        DB 083h, 04Eh, 0AEh, 002h, 06Ah, 0FFh, 016h, 08Dh, 086h, 0AEh, 0FEh, 050h, 08Dh, 046h, 0AAh, 050h ; 0x1db9
        DB 00Eh, 0E8h, 00Eh, 0FCh, 083h, 0C4h, 008h, 00Bh, 0C0h, 074h, 003h, 0E9h, 06Bh, 001h, 080h, 03Eh ; 0x1dc9  ; e8 -> 0x19db cross-cell
        DB 034h, 000h, 003h, 073h, 003h, 0E9h, 0E0h, 000h, 08Bh, 08Eh, 072h, 0FFh, 083h, 0E9h, 030h, 08Eh ; 0x1dd9
        DB 086h, 076h, 0FFh, 08Bh, 0D9h, 08Bh, 086h, 03Ah, 0FFh, 026h, 089h, 007h, 08Bh, 086h, 03Eh, 0FFh ; 0x1de9
        DB 026h, 089h, 047h, 002h, 08Bh, 086h, 042h, 0FFh, 026h, 089h, 047h, 004h, 08Bh, 086h, 046h, 0FFh ; 0x1df9
        DB 026h, 089h, 047h, 006h, 08Bh, 096h, 04Ch, 0FFh, 08Bh, 086h, 04Ah, 0FFh, 026h, 089h, 057h, 00Ah ; 0x1e09
        DB 026h, 089h, 047h, 008h, 08Bh, 096h, 050h, 0FFh, 08Bh, 086h, 04Eh, 0FFh, 026h, 089h, 057h, 00Eh ; 0x1e19
        DB 026h, 089h, 047h, 00Ch, 08Bh, 096h, 064h, 0FFh, 08Bh, 086h, 062h, 0FFh, 026h, 089h, 057h, 012h ; 0x1e29
        DB 026h, 089h, 047h, 010h, 08Bh, 096h, 074h, 0FFh, 08Bh, 086h, 072h, 0FFh, 026h, 089h, 057h, 016h ; 0x1e39
        DB 026h, 089h, 047h, 014h, 08Bh, 096h, 054h, 0FFh, 08Bh, 086h, 052h, 0FFh, 026h, 089h, 057h, 01Ah ; 0x1e49
        DB 026h, 089h, 047h, 018h, 08Bh, 096h, 058h, 0FFh, 08Bh, 086h, 056h, 0FFh, 026h, 089h, 057h, 01Eh ; 0x1e59
        DB 026h, 089h, 047h, 01Ch, 08Bh, 096h, 05Ch, 0FFh, 08Bh, 086h, 05Ah, 0FFh, 026h, 089h, 057h, 022h ; 0x1e69
        DB 026h, 089h, 047h, 020h, 08Bh, 096h, 060h, 0FFh, 08Bh, 086h, 05Eh, 0FFh, 026h, 089h, 057h, 026h ; 0x1e79
        DB 026h, 089h, 047h, 024h, 08Bh, 096h, 070h, 0FFh, 08Bh, 086h, 06Eh, 0FFh, 026h, 089h, 057h, 02Ah ; 0x1e89
        DB 026h, 089h, 047h, 028h, 08Bh, 086h, 066h, 0FFh, 026h, 089h, 047h, 02Ch, 08Bh, 086h, 06Ah, 0FFh ; 0x1e99
        DB 026h, 089h, 047h, 02Eh, 08Eh, 096h, 076h, 0FFh, 08Bh, 0E3h, 00Fh, 0A9h, 00Fh, 0A1h, 007h, 01Fh ; 0x1ea9
        DB 066h, 061h, 066h, 09Dh, 0CBh, 0E9h, 086h, 000h, 08Bh, 08Eh, 072h, 0FFh, 083h, 0E9h, 01Ah, 08Eh ; 0x1eb9
        DB 086h, 076h, 0FFh, 08Bh, 0D9h, 08Bh, 086h, 042h, 0FFh, 026h, 089h, 007h, 08Bh, 086h, 046h, 0FFh ; 0x1ec9
        DB 026h, 089h, 047h, 002h, 08Bh, 086h, 04Ah, 0FFh, 026h, 089h, 047h, 004h, 08Bh, 086h, 04Eh, 0FFh ; 0x1ed9
        DB 026h, 089h, 047h, 006h, 08Bh, 086h, 062h, 0FFh, 026h, 089h, 047h, 008h, 08Bh, 086h, 072h, 0FFh ; 0x1ee9
        DB 026h, 089h, 047h, 00Ah, 08Bh, 086h, 052h, 0FFh, 026h, 089h, 047h, 00Ch, 08Bh, 086h, 056h, 0FFh ; 0x1ef9
        DB 026h, 089h, 047h, 00Eh, 08Bh, 086h, 05Ah, 0FFh, 026h, 089h, 047h, 010h, 08Bh, 086h, 05Eh, 0FFh ; 0x1f09
        DB 026h, 089h, 047h, 012h, 08Bh, 086h, 06Eh, 0FFh, 026h, 089h, 047h, 014h, 08Bh, 086h, 066h, 0FFh ; 0x1f19
        DB 026h, 089h, 047h, 016h, 08Bh, 086h, 06Ah, 0FFh, 026h, 089h, 047h, 018h, 08Eh, 096h, 076h, 0FFh ; 0x1f29
        DB 08Bh, 0E3h, 007h, 01Fh, 061h, 09Dh, 0CBh, 0EBh, 005h, 090h, 00Eh, 0E8h, 0BFh, 0E1h, 08Bh, 0E5h ; 0x1f39  ; e8 -> 0x0106 cross-cell
        DB 007h, 01fh, 05fh, 05eh, 05dh, 05bh, 05bh, 05ah, 059h, 058h, 0cbh  ; 0x1f49
@Op40_1f54$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x1f54)
        DB 000h, 000h, 000h, 000h                 ; 0x1f54
        DD      FAR PTR @Op40_1fba$qnv            ; 0x047e dd +st3 -> (40,0x1fba) X2942
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x1f5c
        DB 000h, 000h, 000h                       ; 0x1f69
@Op40_1f6c$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x1f6c)
        DB 000h, 000h, 000h, 000h                 ; 0x1f6c
        DB 0e2h, 0ffh, 000h, 000h, 003h, 000h     ; 0x1f70
        DD      FAR PTR @Op40_1f54$qnv            ; 0x049c dd +st3 -> (40,0x1f54) X2942
        DB 000h, 000h, 004h, 000h                 ; 0x1f7a
FN1F7E:
        DB 055h, 08bh, 0ech, 083h, 0ech, 01eh, 056h, 057h, 0b8h  ; 0x1f7e
        DB      0ffh, 0ffh              ; 0x04ad +st2 -> (40,0x0994) X2942 (BandDrift43-117: was DW OFFSET @Op40_0994$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x1f89
        DW      SEG     @Op40_1f6c$qnv            ; 0x04b0 +st5 -> (40,0x1f6c) X2942
        DB 090h, 00eh                             ; 0x1f8c
        DB 0E8h, 04Ch, 01Dh, 0C7h, 046h, 0EEh, 006h, 000h, 06Ah, 001h, 0FFh, 076h, 010h, 0FFh, 076h, 00Eh ; 0x1f8e  ; e8 -> 0x3cdd cross-cell
        DB 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 0FFh, 076h, 004h, 0E8h ; 0x1f9e  ; e8 -> 0x124c cross-cell
        DB 09ch, 0f2h, 083h, 0c4h, 010h, 0c7h, 046h, 0eeh, 000h, 000h, 0ebh, 00ah  ; 0x1fae
@Op40_1fba$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x1fba)
        DB 090h, 00eh, 0e8h, 047h                 ; 0x1fba
        DB 0E1h, 090h, 00Eh, 0E8h, 0EEh, 000h, 0FFh, 076h, 0E2h, 090h, 00Eh, 0E8h, 082h, 01Dh, 05Fh, 05Eh ; 0x1fbe  ; e8 -> 0x20b2 intra-cell; e8 -> 0x3d4e cross-cell
        DB 0C9h, 0C3h                          ; 0x1fce
FN1FD0:
        DB 055h, 08Bh, 0ECh, 083h, 0ECh, 008h, 056h, 057h, 0C4h, 05Eh, 004h, 026h, 080h, 07Fh, 038h, 000h ; 0x1fd0
        DB 074h, 06Fh, 0C4h, 05Eh, 004h, 026h, 0F6h, 047h, 016h, 002h, 074h, 05Dh, 090h, 00Eh, 0E8h, 0C5h ; 0x1fe0  ; e8 -> 0x3cb6 cross-cell
        DB 01Ch, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 089h, 056h, 0FAh, 089h ; 0x1ff0
        DB 046h, 0F8h, 0C4h, 05Eh, 004h, 026h, 0C4h, 05Fh, 004h, 08Ch, 046h, 0FEh, 089h, 05Eh, 0FCh, 026h ; 0x2000
        DB 0FFh, 077h, 022h, 0C4h, 05Eh, 0FCh, 026h, 0FFh, 077h, 020h, 026h, 0FFh, 077h, 01Eh, 0FFh, 076h ; 0x2010
        DB 006h, 0FFh, 076h, 004h, 08Bh, 046h, 004h, 005h, 03Ah, 000h, 0FFh, 076h, 006h, 050h, 0E8h, 04Dh ; 0x2020  ; e8 -> 0x1f7e intra-cell
        DB 0FFh, 083h, 0C4h, 00Eh, 090h, 00Eh, 0E8h, 07Dh, 01Ch, 08Bh, 05Eh, 0FAh, 08Bh, 04Eh, 0F8h, 08Eh ; 0x2030  ; e8 -> 0x3cb6 cross-cell
        DB 0C2h, 093h, 026h, 089h, 047h, 002h, 026h, 089h, 00Fh, 0C4h, 05Eh, 004h, 026h, 0C6h, 047h, 038h ; 0x2040
        DB 000h, 0C4h, 05Eh, 004h, 026h, 080h, 07Fh, 039h, 000h, 074h, 053h, 0C4h, 05Eh, 004h, 026h, 08Bh ; 0x2050
        DB 057h, 034h, 026h, 08Bh, 047h, 032h, 089h, 056h, 0FAh, 089h, 046h, 0F8h, 0C4h, 05Eh, 0F8h, 026h ; 0x2060
        DB 0F6h, 047h, 002h, 002h, 074h, 030h, 0C4h, 05Eh, 0F8h, 026h, 0F6h, 047h, 008h, 002h, 074h, 026h ; 0x2070
        DB 0C4h, 05Eh, 0F8h, 026h, 0FFh, 077h, 022h, 0C4h, 05Eh, 0F8h, 026h, 0FFh, 077h, 020h, 026h, 0FFh ; 0x2080
        DB 077h, 01Eh, 0FFh, 076h, 0FAh, 0FFh, 076h, 0F8h, 016h, 0C4h, 05Eh, 004h, 026h, 0FFh, 077h, 036h ; 0x2090
        DB 0E8h, 0DBh, 0FEh, 083h, 0C4h, 00Eh, 0C4h, 05Eh, 004h, 026h, 0C6h, 047h, 039h, 000h, 05Fh, 05Eh ; 0x20a0  ; e8 -> 0x1f7e intra-cell
        DB 0C9h, 0C3h                          ; 0x20b0
FN20B2:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 006h, 056h, 057h, 016h ; 0x20b2
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x05e3 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 026h, 08Bh, 057h, 002h ; 0x20c1
        DB 026h, 08Bh, 007h, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 016h ; 0x20d1
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0602 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 006h, 0C4h, 076h, 0FCh ; 0x20e0
        DB 026h, 08Bh, 054h, 002h, 026h, 08Bh, 004h, 007h, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 0C4h ; 0x20f0
        DB 05Eh, 0FCh, 026h, 08Bh, 047h, 024h, 089h, 046h, 0FAh, 08Bh, 05Eh, 0FAh, 036h, 0C4h, 047h, 006h ; 0x2100
        DB 08Bh, 05Eh, 0FAh, 036h, 003h, 047h, 00Ch, 08Bh, 0D8h, 026h, 08Bh, 007h, 08Bh, 05Eh, 0FAh, 036h ; 0x2110
        DB 089h, 047h, 00Ch, 0FFh, 076h, 0FEh, 0FFh, 076h, 0FCh, 0E8h, 0A4h, 0FEh, 083h, 0C4h, 004h, 01Eh ; 0x2120  ; e8 -> 0x1fd0 intra-cell
        DB 0C4h, 05Eh, 0FCh, 026h, 08Eh, 05Fh, 018h, 0FFh, 076h, 0FEh, 0FFh, 076h, 0FCh, 0C4h, 05Eh, 0FCh ; 0x2130
        DB 026h, 0FFh, 05Fh, 01Ah, 083h, 0C4h, 004h, 01Fh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x2140
FN214D:
        DB 055h, 08Bh, 0ECh, 083h, 0ECh, 00Ch, 056h, 057h, 0C4h, 05Eh, 004h, 026h, 08Bh, 057h, 002h, 026h ; 0x214d
        DB 08Bh, 007h, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 08Bh, 046h, 0FCh, 00Bh, 046h, 0FEh, 075h, 005h ; 0x215d
        DB 033h, 0C0h, 0E9h, 0A0h, 000h, 08Bh, 05Eh, 00Eh, 036h, 08Bh, 057h, 002h, 036h, 08Bh, 007h, 0C4h ; 0x216d
        DB 05Eh, 004h, 026h, 003h, 047h, 004h, 089h, 056h, 0FAh, 089h, 046h, 0F8h, 083h, 07Eh, 008h, 000h ; 0x217d
        DB 074h, 00Fh, 0C4h, 05Eh, 0F8h, 026h, 08Bh, 007h, 08Bh, 056h, 0FAh, 089h, 056h, 0FAh, 089h, 046h ; 0x218d
        DB 0F8h, 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 0FFh, 076h, 0FEh, 0FFh, 076h, 0FCh, 00Eh, 0E8h, 019h ; 0x219d  ; e8 -> 0x09c7 cross-cell
        DB 0E8h, 083h, 0C4h, 008h, 00Bh, 0C0h, 075h, 041h, 0C4h, 05Eh, 0FCh, 026h, 0F6h, 047h, 002h, 002h ; 0x21ad
        DB 074h, 04Ch, 0C4h, 05Eh, 0FCh, 08Bh, 056h, 0FEh, 08Bh, 046h, 0FCh, 026h, 003h, 047h, 00Ah, 089h ; 0x21bd
        DB 056h, 0F6h, 089h, 046h, 0F4h, 08Bh, 046h, 0F4h, 00Bh, 046h, 0F6h, 074h, 031h, 08Dh, 046h, 0F8h ; 0x21cd
        DB 050h, 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 06Ah, 000h, 0FFh, 076h, 0F6h, 0FFh, 076h, 0F4h, 0E8h ; 0x21dd  ; e8 -> 0x214d intra-cell
        DB 05Eh, 0FFh, 083h, 0C4h, 00Ch, 00Bh, 0C0h, 074h, 015h, 08Bh, 05Eh, 00Eh, 08Bh, 056h, 0FAh, 08Bh ; 0x21ed
        DB 046h, 0F8h, 036h, 089h, 057h, 002h, 036h, 089h, 007h, 0B8h, 001h, 000h, 0EBh, 007h, 083h, 046h ; 0x21fd
        DB 004h, 008h, 0E9h, 043h, 0FFh, 05Fh, 05Eh, 0C9h, 0C3h ; 0x220d
FN2216:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 004h, 056h, 057h, 08Bh, 046h, 006h, 00Bh, 046h, 008h, 074h ; 0x2216
        DB 05Eh, 0C4h, 05Eh, 00Ah, 08Bh, 056h, 00Ch, 08Bh, 046h, 00Ah, 026h, 003h, 047h, 00Ah, 089h, 056h ; 0x2226
        DB 0FEh, 089h, 046h, 0FCh, 08Dh, 046h, 006h, 050h, 0FFh, 076h, 010h, 0FFh, 076h, 00Eh, 06Ah, 000h ; 0x2236
        DB 0FFh, 076h, 0FEh, 0FFh, 076h, 0FCh, 0E8h, 0FEh, 0FEh, 083h, 0C4h, 00Ch, 00Bh, 0C0h, 075h, 02Fh ; 0x2246  ; e8 -> 0x214d intra-cell
        DB 0C4h, 05Eh, 00Ah, 08Bh, 056h, 00Ch, 08Bh, 046h, 00Ah, 026h, 003h, 047h, 00Ch, 089h, 056h, 0FEh ; 0x2256
        DB 089h, 046h, 0FCh, 08Dh, 046h, 006h, 050h, 0FFh, 076h, 010h, 0FFh, 076h, 00Eh, 06Ah, 001h, 0FFh ; 0x2266
        DB 076h, 0FEh, 0FFh, 076h, 0FCh, 0E8h, 0CFh, 0FEh, 083h, 0C4h, 00Ch, 00Bh, 0C0h, 074h, 008h, 08Bh ; 0x2276  ; e8 -> 0x214d intra-cell
        DB 056h, 008h, 08Bh, 046h, 006h, 0EBh, 004h, 033h, 0D2h, 033h, 0C0h, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x2286

SEG40C  ENDS
        END
