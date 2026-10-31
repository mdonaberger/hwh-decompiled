; H55H.ASM - HH16 ord-40 (SEG40C) variant of src2/skel27/T55H.ASM
; [0x2acd,0x35cc) 2815 B. Ticket 003-task-skel43-widen (org 20261022-2100,
; lane Skel43Widen). Bytes = the M16 cell with the twin DGROUP immediates
; bound to HH16's values (3 sites, re-measured this session; class
; law A: HH=M16+0x1AE/UN=M16-0x640, B: HH=M16+0x3D74/UN=M16+0x345C);
; every other byte identical. Gate:
;   python3 src2/skel43/../skel27/obj_gate.py --target iso_extract/HH16.EXE --ordinal 40 \
;       --asm src2/skel43/H55H.ASM=0x2acd-0x35cc
; T2ACD35CC.ASM - MAIN16 ord-55 cell [0x2acd,0x35cc) (2815 B of 15,716; seg 55 gid 0x11b0). TRUE TRIPLE:
; one cell set serves MAIN16-55 + HH16-40 + UNLOCK-40
; (47,148 B per pass; pairwise 99.76%, the only deltas the
; 19 x 2-B DGROUP-immediate runs - literal-debt rows).
; Session-19 LAW: DB-verbatim + far-call mnemonics only;
; gated by src2/skel27/obj_gate.py --asm. Ticket 002, run
; 20261022-1903, lane Ord55Triple. WIRED 20261022 (ticket 006-task-megawire).

        .286

; PROVIDERS (EXTRN demanded by this cell's far calls):
        EXTRN   @Op1_326c$qnv:FAR
        EXTRN   @Op1_328d$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_3fa4$qnv:FAR
        EXTRN   @Op40_0994$qnv:FAR
        EXTRN   @Op1_395c$qnv:FAR
        EXTRN   @Op1_40d8$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR

        PUBLIC  @Op40_2c33$qnv
        PUBLIC  @Op40_2c9d$qnv
        PUBLIC  @Op40_2cad$qnv
        PUBLIC  @Op40_2c1b$qnv
        PUBLIC  @Op40_2c03$qnv
SEG40C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG40C

Z2ACD:
        DB 0C4h, 010h, 08Bh, 056h, 0D6h, 08Bh, 046h, 0D4h, 08Bh, 076h, 0E4h, 08Eh, 05Eh, 0E6h, 08Bh, 05Eh ; 0x2acd
        DB 0E8h, 08Bh, 04Eh, 0EAh, 00Eh, 0E8h, 0AFh, 0DEh, 0E9h, 0F8h, 000h, 08Bh, 05Eh, 0FEh, 036h, 081h ; 0x2add  ; e8 -> 0x0994 cross-cell
        DB 07Fh, 002h, 0EFh, 00Eh, 075h, 00Ah, 036h, 081h, 03Fh, 0CEh, 0FAh, 075h, 003h, 0E9h, 0E3h, 000h ; 0x2aed
        DB 08Bh, 046h, 0FEh, 089h, 046h, 0CAh, 08Bh, 056h, 0FAh, 08Bh, 046h, 0F8h, 089h, 056h, 0CEh, 089h ; 0x2afd
        DB 046h, 0CCh, 08Bh, 05Eh, 0FEh, 036h, 08Bh, 057h, 002h, 036h, 08Bh, 007h, 08Bh, 05Eh, 0FCh, 036h ; 0x2b0d
        DB 089h, 057h, 016h, 036h, 089h, 047h, 014h, 08Dh, 046h, 0CAh, 08Bh, 05Eh, 0FCh, 036h, 089h, 047h ; 0x2b1d
        DB 018h, 0C4h, 05Eh, 0F0h, 003h, 05Eh, 0E0h, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 089h, 016h ; 0x2b2d
        DB 012h, 08Eh, 0A3h, 010h, 08Eh, 08Ch, 0D8h, 08Eh, 0C0h, 056h, 08Bh, 076h, 0E4h, 01Eh, 08Eh, 05Eh ; 0x2b3d  ; TWIN class B M16 0x509E HH16 0x8E12 bound; TWIN class B M16 0x509C HH16 0x8E10 bound
        DB 0E6h, 055h, 08Bh, 06Eh, 0EAh, 026h, 0FFh, 01Eh, 010h, 08Eh, 05Dh, 01Fh, 05Eh, 089h, 046h, 0C8h ; 0x2b4d  ; TWIN class B M16 0x509C HH16 0x8E10 bound
        DB 0EBh, 035h, 08Bh, 05Eh, 0FEh, 036h, 081h, 07Fh, 002h, 0EFh, 00Eh, 075h, 009h, 036h, 081h, 03Fh ; 0x2b5d
        DB 0CEh, 0FAh, 075h, 002h, 0EBh, 06Dh, 08Bh, 05Eh, 0FEh, 036h, 08Bh, 057h, 002h, 036h, 08Bh, 007h ; 0x2b6d
        DB 08Bh, 05Eh, 0FCh, 036h, 089h, 057h, 016h, 036h, 089h, 047h, 014h, 0C4h, 05Eh, 0F0h, 003h, 05Eh ; 0x2b7d
        DB 0E0h, 026h, 08Bh, 007h, 089h, 046h, 0C8h, 083h, 07Eh, 0C8h, 000h, 07Dh, 018h, 08Bh, 05Eh, 0FEh ; 0x2b8d
        DB 036h, 0F6h, 047h, 004h, 001h, 074h, 00Ah, 08Bh, 05Eh, 0FCh, 08Bh, 046h, 0ECh, 036h, 089h, 047h ; 0x2b9d
        DB 00Ch, 033h, 0C0h, 0EBh, 040h, 083h, 07Eh, 0C8h, 000h, 075h, 002h, 0EBh, 026h, 08Bh, 05Eh, 0FCh ; 0x2bad
        DB 036h, 0C7h, 047h, 018h, 000h, 000h, 083h, 046h, 0E0h, 004h, 08Bh, 046h, 0ECh, 089h, 046h, 0D2h ; 0x2bbd
        DB 089h, 046h, 0D0h, 0C4h, 05Eh, 0F0h, 003h, 05Eh, 0E0h, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h ; 0x2bcd
        DB 0E9h, 0A2h, 0FEh, 08Bh, 046h, 0ECh, 089h, 046h, 0EEh, 083h, 07Eh, 0EEh, 000h, 074h, 003h, 0E9h ; 0x2bdd
        DB 0CEh, 0FDh, 0B8h, 001h, 000h, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh, 0E0h, 02Bh, 0E8h, 02Ah, 05Fh, 02Bh ; 0x2bed
        DB 0f5h, 029h, 0e0h, 02bh, 0e0h, 02bh     ; 0x2bfd
@Op40_2c03$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x2c03)
        DB 000h, 000h, 000h, 000h                 ; 0x2c03
        DD      FAR PTR @Op40_2c9d$qnv            ; 0x013a dd +st3 -> (40,0x2c9d) X2942
        DB 000h, 000h                             ; 0x2c0b
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x2c0d
@Op40_2c1b$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x2c1b)
        DB 000h, 000h                             ; 0x2c1b
        DB 000h, 000h                             ; 0x2c1d
        DD      FAR PTR @Op40_2cad$qnv            ; 0x0152 dd +st3 -> (40,0x2cad) X2942
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x2c23
        DB 000h, 000h, 000h, 000h, 000h, 000h     ; 0x2c2d
@Op40_2c33$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x2c33)
        DB 000h, 000h, 000h, 000h                 ; 0x2c33
        DB 0e2h, 0ffh, 000h, 000h, 003h, 000h     ; 0x2c37
        DD      FAR PTR @Op40_2c1b$qnv            ; 0x0170 dd +st3 -> (40,0x2c1b) X2942
        DB 000h, 000h, 004h, 000h, 006h, 000h     ; 0x2c41
        DB 003h, 000h                             ; 0x2c47
        DD      FAR PTR @Op40_2c03$qnv            ; 0x017c dd +st3 -> (40,0x2c03) X2942
        DB 006h, 000h, 004h, 000h                 ; 0x2c4d
FN2C51:
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 01eh, 056h, 057h, 0b8h  ; 0x2c51
        DB      0ffh, 0ffh              ; 0x018e +st2 -> (40,0x0994) X2942 (BandDrift43-117: was DW OFFSET @Op40_0994$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x2c5d
        DW      SEG     @Op40_2c33$qnv            ; 0x0191 +st5 -> (40,0x2c33) X2942
        DB 090h                                   ; 0x2c60
        DB 00Eh, 0E8h, 078h, 010h, 0C7h, 046h, 0EEh, 006h, 000h, 0C7h, 046h, 0EEh, 012h, 000h, 0FFh, 076h ; 0x2c61  ; e8 -> 0x3cdd cross-cell
        DB 00Eh, 0C4h, 05Eh, 00Ah, 026h, 0FFh, 077h, 022h, 0C4h, 05Eh, 00Ah, 026h, 0FFh, 077h, 020h, 026h ; 0x2c71
        DB 0FFh, 077h, 01Eh, 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 0E8h ; 0x2c81  ; e8 -> 0x124c cross-cell
        DB 0b9h, 0e5h, 083h, 0c4h, 010h, 0c7h, 046h, 0eeh, 006h, 000h, 0ebh, 009h  ; 0x2c91
@Op40_2c9d$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x2c9d)
        DB 090h, 00eh, 0e8h, 064h                 ; 0x2c9d
        DB 0d4h, 00eh, 0e8h, 00ch, 0f4h, 0c7h, 046h, 0eeh, 000h, 000h, 0ebh, 009h  ; 0x2ca1
@Op40_2cad$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x2cad)
        DB 090h, 00eh, 0e8h, 054h                 ; 0x2cad
        DB 0D4h, 00Eh, 0E8h, 0FCh, 0F3h, 0FFh, 076h, 0E2h, 090h, 00Eh, 0E8h, 090h, 010h, 05Fh, 05Eh, 0C9h ; 0x2cb1  ; e8 -> 0x20b2 cross-cell; e8 -> 0x3d4e cross-cell
        DB 04Dh, 0CBh                          ; 0x2cc1
FN2CC3:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 008h, 056h, 057h, 08Bh, 04Eh, 012h, 0EBh, 060h, 0C4h, 05Eh ; 0x2cc3
        DB 00Ah, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 026h, 003h, 047h, 004h, 089h, 056h, 0FEh, 089h, 046h ; 0x2cd3
        DB 0FCh, 083h, 07Eh, 014h, 000h, 074h, 00Fh, 0C4h, 05Eh, 0FCh, 026h, 08Bh, 007h, 08Bh, 056h, 0FEh ; 0x2ce3
        DB 089h, 056h, 0FEh, 089h, 046h, 0FCh, 0C4h, 05Eh, 00Ah, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h ; 0x2cf3
        DB 089h, 056h, 0FAh, 089h, 046h, 0F8h, 0C4h, 05Eh, 0F8h, 026h, 0F6h, 047h, 008h, 002h, 074h, 01Eh ; 0x2d03
        DB 0FFh, 076h, 016h, 06Ah, 000h, 06Ah, 000h, 051h, 0FFh, 076h, 0FAh, 0FFh, 076h, 0F8h, 0FFh, 076h ; 0x2d13
        DB 0FEh, 0FFh, 076h, 0FCh, 090h, 00Eh, 0E8h, 016h, 000h, 083h, 0C4h, 010h, 033h, 0C9h, 083h, 06Eh ; 0x2d23  ; e8 -> 0x2d42 intra-cell
        DB 00Ah, 008h, 08Bh, 046h, 00Ah, 03Bh, 046h, 00Eh, 073h, 094h, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x2d33
FN2D42:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 02Ah, 056h, 057h, 083h, 07Eh, 012h, 000h, 074h, 009h, 0C4h ; 0x2d42
        DB 05Eh, 00Ah, 026h, 08Bh, 047h, 01Ah, 0EBh, 007h, 0C4h, 05Eh, 00Ah, 026h, 08Bh, 047h, 01Ch, 0C7h ; 0x2d52
        DB 046h, 0E6h, 000h, 000h, 089h, 046h, 0E4h, 08Bh, 046h, 00Eh, 00Bh, 046h, 010h, 074h, 012h, 08Bh ; 0x2d62
        DB 056h, 010h, 08Bh, 046h, 00Eh, 03Bh, 056h, 0E6h, 072h, 020h, 075h, 005h, 03Bh, 046h, 0E4h, 072h ; 0x2d72
        DB 019h, 0FFh, 076h, 012h, 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 0FFh, 076h, 008h, 0FFh, 076h, 006h ; 0x2d82
        DB 00Eh, 0E8h, 0BBh, 0FEh, 083h, 0C4h, 00Ah, 0E9h, 05Fh, 002h, 08Bh, 056h, 010h, 08Bh, 046h, 00Eh ; 0x2d92  ; e8 -> 0x2c51 intra-cell
        DB 089h, 056h, 0E6h, 089h, 046h, 0E4h, 0C4h, 05Eh, 00Ah, 08Bh, 056h, 00Ch, 08Bh, 046h, 00Ah, 026h ; 0x2da2
        DB 003h, 047h, 00Ch, 089h, 056h, 0F2h, 089h, 046h, 0F0h, 089h, 056h, 0F6h, 089h, 046h, 0F4h, 083h ; 0x2db2
        DB 07Eh, 012h, 000h, 074h, 06Ch, 0C4h, 05Eh, 0F0h, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 089h ; 0x2dc2
        DB 056h, 0E2h, 089h, 046h, 0E0h, 08Bh, 046h, 0E0h, 00Bh, 046h, 0E2h, 074h, 054h, 0C4h, 05Eh, 0E0h ; 0x2dd2
        DB 026h, 0F6h, 047h, 008h, 002h, 074h, 044h, 0C4h, 05Eh, 0E0h, 026h, 08Bh, 05Fh, 01Ch, 033h, 0C0h ; 0x2de2
        DB 03Bh, 046h, 0E6h, 072h, 02Fh, 075h, 005h, 03Bh, 05Eh, 0E4h, 072h, 028h, 0FFh, 076h, 014h, 06Ah ; 0x2df2
        DB 001h, 0FFh, 076h, 0E4h, 0FFh, 076h, 0F6h, 0FFh, 076h, 0F4h, 08Bh, 046h, 0F0h, 005h, 008h, 000h ; 0x2e02
        DB 0FFh, 076h, 0F2h, 050h, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 00Eh, 0E8h, 0A3h, 0FEh, 083h, 0C4h ; 0x2e12  ; e8 -> 0x2cc3 intra-cell
        DB 012h, 0E9h, 0D5h, 001h, 029h, 05Eh, 0E4h, 083h, 05Eh, 0E6h, 000h, 083h, 046h, 0F0h, 008h, 0EBh ; 0x2e22
        DB 094h, 0C4h, 05Eh, 00Ah, 08Bh, 056h, 00Ch, 08Bh, 046h, 00Ah, 026h, 003h, 047h, 00Ah, 089h, 056h ; 0x2e32
        DB 0FAh, 089h, 046h, 0F8h, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 0C4h, 05Eh, 0F8h, 026h, 08Bh, 057h ; 0x2e42
        DB 002h, 026h, 08Bh, 007h, 089h, 056h, 0E2h, 089h, 046h, 0E0h, 08Bh, 046h, 0E0h, 00Bh, 046h, 0E2h ; 0x2e52
        DB 074h, 05Dh, 0C4h, 05Eh, 0E0h, 026h, 0F6h, 047h, 008h, 002h, 074h, 04Dh, 0C4h, 05Eh, 0E0h, 026h ; 0x2e62
        DB 08Bh, 05Fh, 01Ch, 033h, 0C0h, 03Bh, 046h, 0E6h, 072h, 038h, 075h, 005h, 03Bh, 05Eh, 0E4h, 072h ; 0x2e72
        DB 031h, 0FFh, 076h, 014h, 06Ah, 000h, 0FFh, 076h, 0E4h, 0FFh, 076h, 0FEh, 0FFh, 076h, 0FCh, 08Bh ; 0x2e82
        DB 046h, 0F8h, 005h                    ; 0x2e92
FN2E95:
        DB 008h, 000h, 0FFh, 076h, 0FAh, 050h, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 00Eh, 0E8h, 01Eh, 0FEh ; 0x2e95  ; e8 -> 0x2cc3 intra-cell
        DB 083h, 0C4h, 012h, 083h, 07Eh, 012h, 000h, 075h, 003h, 0E9h, 04Ah, 001h, 0E9h, 02Ah, 001h, 029h ; 0x2ea5
        DB 05Eh, 0E4h, 083h, 05Eh, 0E6h, 000h, 083h, 046h, 0F8h, 008h, 0EBh, 08Bh, 0C4h, 05Eh, 00Ah, 08Bh ; 0x2eb5
        DB 056h, 00Ch, 08Bh, 046h, 00Ah, 026h, 003h, 047h, 024h, 089h, 056h, 0EAh, 089h, 046h, 0E8h, 089h ; 0x2ec5
        DB 056h, 0EEh, 089h, 046h, 0ECh, 0C4h, 05Eh, 0E8h, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 089h ; 0x2ed5
        DB 056h, 0E0h, 089h, 046h, 0DEh, 0C7h, 046h, 0E2h, 001h, 000h, 0C4h, 05Eh, 0DEh, 026h, 0F6h, 047h ; 0x2ee5
        DB 003h, 004h, 074h, 01Bh, 0C4h, 05Eh, 0DEh, 026h, 08Bh, 047h, 00Ah, 089h, 046h, 0E2h, 0C4h, 05Eh ; 0x2ef5
        DB 0DEh, 026h, 08Bh, 057h, 008h, 026h, 08Bh, 047h, 006h, 089h, 056h, 0E0h, 089h, 046h, 0DEh, 0C4h ; 0x2f05
        DB 05Eh, 0DEh, 026h, 08Bh, 047h, 01Ah, 0F7h, 06Eh, 0E2h, 08Bh, 0D8h, 033h, 0C0h, 03Bh, 046h, 0E6h ; 0x2f15
        DB 077h, 011h, 072h, 005h, 03Bh, 05Eh, 0E4h, 073h, 00Ah, 029h, 05Eh, 0E4h, 083h, 05Eh, 0E6h, 000h ; 0x2f25
        DB 0E9h, 0BCh, 000h, 0C4h, 05Eh, 0E8h, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 026h, 003h, 047h, 004h ; 0x2f35
        DB 089h, 056h, 0DCh, 089h, 046h, 0DAh, 0C4h, 05Eh, 0E8h, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h ; 0x2f45
        DB 089h, 056h, 0D8h, 089h, 046h, 0D6h, 083h, 07Eh, 0E2h, 001h, 076h, 023h, 0FFh, 076h, 014h, 0FFh ; 0x2f55
        DB 076h, 0E6h, 0FFh, 076h, 0E4h, 0C4h, 05Eh, 0E8h, 026h, 0FFh, 077h, 002h, 026h, 0FFh, 037h, 0FFh ; 0x2f65  ; e8 -> 0x2e95 intra-cell
        DB 076h, 0DCh, 0FFh, 076h, 0DAh, 090h, 00Eh, 0E8h, 081h, 000h, 083h, 0C4h, 00Eh, 0EBh, 01Eh, 0FFh ; 0x2f75  ; e8 -> 0x3000 intra-cell
        DB 076h, 014h, 06Ah, 001h, 0FFh, 076h, 0E6h, 0FFh, 076h, 0E4h, 0FFh, 076h, 0D8h, 0FFh, 076h, 0D6h ; 0x2f85
        DB 0FFh, 076h, 0DCh, 0FFh, 076h, 0DAh, 00Eh, 0E8h, 0A3h, 0FDh, 083h, 0C4h, 010h, 0C7h, 046h, 0E6h ; 0x2f95  ; e8 -> 0x2d42 intra-cell
        DB 000h, 000h, 0C7h, 046h, 0E4h, 000h, 000h, 083h, 06Eh, 0E8h, 006h, 08Bh, 046h, 0E8h, 03Bh, 046h ; 0x2fa5
        DB 0ECh, 073h, 080h, 0FFh, 076h, 014h, 06Ah, 000h, 06Ah, 000h, 0FFh, 076h, 0FEh, 0FFh, 076h, 0FCh ; 0x2fb5
        DB 0FFh, 076h, 0FAh, 0FFh, 076h, 0F8h, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 00Eh, 0E8h, 0EEh, 0FCh ; 0x2fc5  ; e8 -> 0x2cc3 intra-cell
        DB 083h, 0C4h, 012h, 083h, 07Eh, 012h, 000h, 074h, 01Dh, 0FFh, 076h, 014h, 06Ah, 001h, 06Ah, 000h ; 0x2fd5
        DB 0FFh, 076h, 0F6h, 0FFh, 076h, 0F4h, 0FFh, 076h, 0F2h, 0FFh, 076h, 0F0h, 0E9h, 022h, 0FEh, 083h ; 0x2fe5
        DB 046h, 0E8h, 006h, 0E9h, 0DFh, 0FEh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x2ff5  ; e8 -> 0x18ff cross-cell
FN3000:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 00Eh, 056h, 057h, 08Bh, 056h, 00Ch, 08Bh, 046h, 00Ah, 089h ; 0x3000
        DB 056h, 0FEh, 089h, 046h, 0FCh, 0C4h, 05Eh, 0FCh, 026h, 08Bh, 047h, 00Ah, 089h, 046h, 0FAh, 0C4h ; 0x3010
        DB 05Eh, 0FCh, 026h, 08Bh, 057h, 008h, 026h, 08Bh, 047h, 006h, 089h, 056h, 0FEh, 089h, 046h, 0FCh ; 0x3020
        DB 0C4h, 05Eh, 0FCh, 026h, 08Bh, 047h, 01Ah, 0C7h, 046h, 0F8h, 000h, 000h, 089h, 046h, 0F6h, 08Bh ; 0x3030
        DB 046h, 00Eh, 00Bh, 046h, 010h, 075h, 016h, 08Bh, 05Eh, 0FAh, 033h, 0C9h, 08Bh, 056h, 0F8h, 08Bh ; 0x3040
        DB 046h, 0F6h                          ; 0x3050
        CALL    FAR PTR @Op1_395c$qnv             ; 0x0586 9a +st3 -> (1,0x395c) X2942
        DB 089h, 056h, 010h, 089h, 046h, 00Eh, 0FFh, 076h, 0F8h, 0FFh, 076h, 0F6h, 0FFh, 076h, 010h, 0FFh ; 0x3057
        DB 076h, 00Eh                          ; 0x3067
        call    FAR PTR @Op1_328d$qnv   ; 0x3069 9a +st3 -> (1,0x328d) EMITTED
        DB 089h, 056h, 0F4h, 089h, 046h, 0F2h, 08Bh, 04Eh, 0F4h, 08Bh, 05Eh, 0F2h, 08Bh, 056h, 0F8h, 08Bh ; 0x306e
        DB 046h, 0F6h                          ; 0x307e
        CALL    FAR PTR @Op1_395c$qnv             ; 0x05b4 9a +st3 -> (1,0x395c) X2942
        DB 029h, 046h, 00Eh, 019h, 056h, 010h, 0C4h, 05Eh, 0FCh, 026h, 08Bh, 01Fh, 033h, 0C9h, 08Bh, 056h ; 0x3085
        DB 0F4h, 08Bh, 046h, 0F2h              ; 0x3095
        CALL    FAR PTR @Op1_395c$qnv             ; 0x05cd 9a +st3 -> (1,0x395c) X2942
        DB 08Bh, 056h, 008h, 003h, 046h, 006h, 089h, 056h, 008h, 089h, 046h, 006h, 08Bh, 046h, 00Eh, 00Bh ; 0x309e
        DB 046h, 010h, 074h, 03Dh, 0FFh, 076h, 012h, 06Ah, 001h, 0FFh, 076h, 010h, 0FFh, 076h, 00Eh, 0EBh ; 0x30ae
        DB 01Dh, 0C4h, 05Eh, 0FCh, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 026h, 02Bh, 007h, 089h, 056h, 008h ; 0x30be
        DB 089h, 046h, 006h, 0FFh, 076h, 012h, 06Ah, 001h, 0FFh, 076h, 0F8h, 0FFh, 076h, 0F6h, 0FFh, 076h ; 0x30ce
        DB 0FEh, 0FFh, 076h, 0FCh, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 00Eh, 0E8h, 056h, 0FCh, 083h, 0C4h ; 0x30de  ; e8 -> 0x2d42 intra-cell
        DB 010h, 08Bh, 046h, 0F4h, 08Bh, 056h, 0F2h, 083h, 06Eh, 0F2h, 001h, 083h, 05Eh, 0F4h, 000h, 00Bh ; 0x30ee
        DB 0D0h, 075h, 0BEh, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x30fe
FN3106:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 008h, 056h, 057h, 08Bh, 04Eh, 00Ah, 08Bh, 0D9h, 036h, 08Bh ; 0x3106
        DB 057h, 002h, 036h, 08Bh, 007h, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 0C4h, 05Eh, 0FCh, 026h, 08Bh ; 0x3116
        DB 047h, 008h, 025h, 050h, 000h, 03Dh, 050h, 000h, 075h, 07Ch, 0C4h, 05Eh, 0FCh, 026h, 083h, 07Fh ; 0x3126
        DB 006h, 0FFh, 074h, 072h, 0C4h, 05Eh, 0FCh, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 026h, 003h, 047h ; 0x3136
        DB 006h, 089h, 056h, 0FAh, 089h, 046h, 0F8h, 0C4h, 05Eh, 0FCh, 026h, 0F6h, 047h, 009h, 010h, 074h ; 0x3146
        DB 00Fh, 0C4h, 05Eh, 0F8h, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 089h, 056h, 0FAh, 0EBh, 009h ; 0x3156
        DB 0C4h, 05Eh, 0F8h, 026h, 08Bh, 007h, 08Ch, 05Eh, 0FAh, 089h, 046h, 0F8h, 0C4h, 05Eh, 0F8h, 08Bh ; 0x3166
        DB 056h, 008h, 08Bh, 046h, 006h, 026h, 02Bh, 047h, 0FCh, 089h, 056h, 008h, 089h, 046h, 006h, 0C4h ; 0x3176
        DB 05Eh, 0F8h, 08Bh, 056h, 0FAh, 08Bh, 046h, 0F8h, 026h, 02Bh, 047h, 0FEh, 089h, 056h, 0FAh, 089h ; 0x3186
        DB 046h, 0F8h, 0C4h, 05Eh, 0F8h, 026h, 08Bh, 057h, 0FAh, 026h, 08Bh, 047h, 0F8h, 08Bh, 0D9h, 036h ; 0x3196
        DB 089h, 057h, 002h, 036h, 089h, 007h, 08Bh, 056h, 008h, 08Bh, 046h, 006h, 05Fh, 05Eh, 0C9h, 04Dh ; 0x31a6
        DB 0CBh                                ; 0x31b6
FN31B7:
        DB 055h, 08Bh, 0ECh, 083h, 0ECh, 020h, 056h, 057h, 0C7h, 046h, 0F2h, 000h, 000h, 083h, 07Eh, 004h ; 0x31b7
        DB 0FFh, 075h, 003h, 0E9h, 0F9h, 003h, 08Bh, 05Eh, 00Ch, 036h, 08Bh, 057h, 01Ch, 036h, 08Bh, 047h ; 0x31c7
        DB 01Ah, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 090h, 00Eh, 0E8h, 0D3h, 00Ah, 08Bh, 0D8h, 08Eh, 0C2h ; 0x31d7  ; e8 -> 0x3cb6 cross-cell
        DB 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 02Bh, 046h, 0FCh, 01Bh, 056h, 0FEh, 089h, 056h, 0FAh ; 0x31e7
        DB 089h, 046h, 0F8h, 08Bh, 056h, 00Ah, 08Bh, 046h, 008h, 029h, 046h, 0F8h, 019h, 056h, 0FAh, 0C4h ; 0x31f7
        DB 05Eh, 004h, 026h, 0F6h, 047h, 004h, 020h, 074h, 016h, 0C4h, 05Eh, 004h, 026h, 0C4h, 01Fh, 026h ; 0x3207
        DB 0C4h, 05Fh, 006h, 026h, 08Bh, 047h, 01Ah, 0C7h, 046h, 0FAh, 000h, 000h, 089h, 046h, 0F8h, 0C4h ; 0x3217
        DB 05Eh, 004h, 026h, 0F6h, 047h, 005h, 001h, 074h, 00Dh, 0C4h, 05Eh, 004h, 026h, 0C4h, 01Fh, 026h ; 0x3227
        DB 08Bh, 047h, 01Ch, 0E9h, 08Bh, 003h, 083h, 07Eh, 0FAh, 000h, 07Fh, 02Ch, 075h, 006h, 083h, 07Eh ; 0x3237
        DB 0F8h, 000h, 077h, 024h, 0C4h, 05Eh, 004h, 026h, 08Bh, 047h, 004h, 025h, 003h, 000h, 03Dh, 003h ; 0x3247
        DB 000h, 074h, 003h, 0E9h, 069h, 003h, 08Bh, 056h, 006h, 08Bh, 046h, 004h, 089h, 056h, 0F6h, 089h ; 0x3257
        DB 046h, 0F4h, 0FFh, 046h, 0F2h, 0E9h, 065h, 001h, 08Bh, 056h, 006h, 08Bh, 046h, 004h, 089h, 056h ; 0x3267
        DB 0F6h, 089h, 046h, 0F4h, 0C4h, 05Eh, 0F4h, 026h, 08Bh, 007h, 026h, 00Bh, 047h, 002h, 075h, 007h ; 0x3277
        DB 083h, 06Eh, 0F4h, 00Ah, 0E9h, 046h, 001h, 0C4h, 05Eh, 0F4h, 026h, 08Bh, 057h, 002h, 026h, 08Bh ; 0x3287
        DB 007h, 089h, 056h, 0ECh, 089h, 046h, 0EAh, 089h, 056h, 0F0h, 089h, 046h, 0EEh, 0C7h, 046h, 0E8h ; 0x3297  ; e8 -> 0x32aa intra-cell
        DB 001h, 000h, 0C4h                    ; 0x32a7
FN32AA:
        DB 05Eh, 0EEh, 026h, 0F6h, 047h, 002h, 010h, 075h, 003h, 0E9h, 0CAh, 000h, 0C4h, 05Eh, 0EEh, 026h ; 0x32aa
        DB 08Bh, 057h, 008h, 026h, 08Bh, 047h, 006h, 089h, 056h, 0ECh, 089h, 046h, 0EAh, 089h, 056h, 0F0h ; 0x32ba
        DB 089h, 046h, 0EEh, 0C4h, 05Eh, 0EEh, 026h, 0F6h, 047h, 002h, 002h, 075h, 003h, 0E9h, 0A6h, 000h ; 0x32ca
        DB 0C4h, 05Eh, 0EEh, 026h, 0F6h, 047h, 008h, 020h, 075h, 003h, 0E9h, 099h, 000h, 0C4h, 05Eh, 0F4h ; 0x32da
        DB 026h, 0F6h, 047h, 004h, 008h, 075h, 003h, 0E9h, 08Ch, 000h, 0C4h, 05Eh, 0F4h, 026h, 0F6h, 047h ; 0x32ea
        DB 004h, 004h, 074h, 00Fh, 0C4h, 05Eh, 0F4h, 026h, 08Bh, 047h, 006h, 003h, 046h, 00Eh, 08Ch, 056h ; 0x32fa
        DB 0E6h, 0EBh, 00Eh, 0C4h, 05Eh, 0F4h, 026h, 08Bh, 057h, 008h, 026h, 08Bh, 047h, 006h, 089h, 056h ; 0x330a
        DB 0E6h, 089h, 046h, 0E4h, 08Bh, 056h, 0E6h, 08Bh, 046h, 0E4h, 089h, 056h, 0E2h, 089h, 046h, 0E0h ; 0x331a
        DB 0C4h, 05Eh, 0F4h, 026h, 0F6h, 047h, 004h, 080h, 074h, 00Fh, 0C4h, 05Eh, 0E0h, 026h, 08Bh, 057h ; 0x332a
        DB 002h, 026h, 08Bh, 007h, 089h, 056h, 0E6h, 0EBh, 009h, 0C4h, 05Eh, 0E0h, 026h, 08Bh, 007h, 08Ch ; 0x333a
        DB 05Eh, 0E6h, 089h, 046h, 0E4h, 0C4h, 05Eh, 0F4h, 026h, 0F6h, 047h, 004h, 040h, 074h, 004h, 083h ; 0x334a
        DB 046h, 0E4h, 004h, 08Dh, 046h, 0EEh, 050h, 0FFh, 076h, 0E6h, 0FFh, 076h, 0E4h, 00Eh, 0E8h, 09Bh ; 0x335a  ; e8 -> 0x3106 intra-cell
        DB 0FDh, 083h, 0C4h, 006h, 089h, 056h, 0E6h, 089h, 046h, 0E4h, 08Bh, 056h, 0F0h, 08Bh, 046h, 0EEh ; 0x336a
        DB 089h, 056h, 0ECh, 089h, 046h, 0EAh, 0C4h, 05Eh, 0EEh, 026h, 0F6h, 047h, 003h, 004h, 074h, 01Bh ; 0x337a
        DB 0C4h, 05Eh, 0EAh, 026h, 08Bh, 047h, 00Ah, 089h, 046h, 0E8h, 0C4h, 05Eh, 0EAh, 026h, 08Bh, 057h ; 0x338a
        DB 008h, 026h, 08Bh, 047h, 006h, 089h, 056h, 0ECh, 089h, 046h, 0EAh, 0C4h, 05Eh, 0EAh, 026h, 08Bh ; 0x339a
        DB 047h, 01Ah, 0F7h, 06Eh, 0E8h, 089h, 046h, 0E8h, 08Bh, 046h, 0E8h, 033h, 0D2h, 03Bh, 056h, 0FAh ; 0x33aa  ; e8 -> 0x05ea cross-cell
        DB 072h, 007h, 075h, 016h, 03Bh, 046h, 0F8h, 073h, 011h, 08Bh, 046h, 0E8h, 029h, 046h, 0F8h, 083h ; 0x33ba
        DB 05Eh, 0FAh, 000h, 083h, 046h, 0F4h, 00Ah, 0E9h, 0A7h, 0FEh, 0C4h, 05Eh, 0F4h, 026h, 08Bh, 057h ; 0x33ca
        DB 002h, 026h, 08Bh, 007h, 089h, 056h, 0F0h, 089h, 046h, 0EEh, 0C4h, 05Eh, 0F4h, 026h, 08Bh, 047h ; 0x33da
        DB 004h, 089h, 046h, 0ECh, 0F6h, 046h, 0ECh, 004h, 074h, 00Fh, 0C4h, 05Eh, 0F4h, 026h, 08Bh, 047h ; 0x33ea
        DB 006h, 003h, 046h, 00Eh, 08Ch, 056h, 0EAh, 0EBh, 00Eh, 0C4h, 05Eh, 0F4h, 026h, 08Bh, 057h, 008h ; 0x33fa
        DB 026h, 08Bh, 047h, 006h, 089h, 056h, 0EAh, 089h, 046h, 0E8h, 0F6h, 046h, 0ECh, 011h, 075h, 003h ; 0x340a
        DB 0E9h, 097h, 000h, 0C4h, 05Eh, 0EEh, 026h, 08Bh, 057h, 008h, 026h, 08Bh, 047h, 006h, 089h, 056h ; 0x341a
        DB 0F0h, 089h, 046h, 0EEh, 08Bh, 056h, 0EAh, 08Bh, 046h, 0E8h, 089h, 056h, 0E6h, 089h, 046h, 0E4h ; 0x342a
        DB 0F6h, 046h, 0ECh, 080h, 074h, 00Fh, 0C4h, 05Eh, 0E4h, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h ; 0x343a
        DB 089h, 056h, 0EAh, 0EBh, 009h, 0C4h, 05Eh, 0E4h, 026h, 08Bh, 007h, 08Ch, 05Eh, 0EAh, 089h, 046h ; 0x344a
        DB 0E8h, 08Bh, 056h, 0EAh, 08Bh, 046h, 0E8h, 089h, 056h, 0E2h, 089h, 046h, 0E0h, 08Bh, 046h, 0ECh ; 0x345a
        DB 025h, 048h, 000h, 03Dh, 040h, 000h, 075h, 011h, 0F6h, 046h, 0ECh, 080h, 074h, 005h, 0B8h, 004h ; 0x346a
        DB 000h, 0EBh, 003h, 0B8h, 002h, 000h, 001h, 046h, 0E8h, 0C4h, 05Eh, 0EEh, 026h, 0F6h, 047h, 002h ; 0x347a
        DB 002h, 074h, 027h, 0C4h, 05Eh, 0EEh, 026h, 0F6h, 047h, 008h, 020h, 074h, 01Dh, 0F6h, 046h, 0ECh ; 0x348a
        DB 008h, 074h, 017h, 08Dh, 046h, 0EEh, 050h, 0FFh, 076h, 0EAh, 0FFh, 076h, 0E8h, 00Eh, 0E8h, 05Bh ; 0x349a  ; e8 -> 0x1cb7 cross-cell; e8 -> 0x3106 intra-cell
        DB 0FCh, 083h, 0C4h, 006h, 089h, 056h, 0EAh, 089h, 046h, 0E8h, 083h, 07Eh, 0F2h, 000h, 075h, 046h ; 0x34aa
        DB 0C4h, 05Eh, 0EEh, 026h, 0F6h, 047h, 003h, 004h, 074h, 01Eh, 0FFh, 076h, 00Eh, 0FFh, 076h, 0FAh ; 0x34ba
        DB 0FFh, 076h, 0F8h, 0FFh, 076h, 0F0h, 0FFh, 076h, 0EEh, 0FFh, 076h, 0EAh, 0FFh, 076h, 0E8h, 00Eh ; 0x34ca  ; e8 -> 0x1ce9 cross-cell
        DB 0E8h, 023h, 0FBh, 083h, 0C4h, 00Eh, 0EBh, 01Eh, 0FFh, 076h, 00Eh, 06Ah, 001h, 0FFh, 076h, 0FAh ; 0x34da  ; e8 -> 0x3000 intra-cell
        DB 0FFh, 076h, 0F8h, 0FFh, 076h, 0F0h, 0FFh, 076h, 0EEh, 0FFh, 076h, 0EAh, 0FFh, 076h, 0E8h, 00Eh ; 0x34ea  ; e8 -> 0x1d09 cross-cell
        DB 0E8h, 045h, 0F8h, 083h, 0C4h, 010h, 08Bh, 046h, 0ECh, 025h, 003h, 000h, 03Dh, 003h, 000h, 074h ; 0x34fa  ; e8 -> 0x2d42 intra-cell
        DB 003h, 0E9h, 09Fh, 000h, 08Bh, 046h, 0ECh, 025h, 048h, 000h, 03Dh, 048h, 000h, 075h, 004h, 083h ; 0x350a
        DB 06Eh, 0E0h, 004h, 0C4h, 05Eh, 0EEh, 026h, 0F6h, 047h, 003h, 004h, 074h, 045h, 0C4h, 05Eh, 0EEh ; 0x351a
        DB 026h, 08Bh, 057h, 008h, 026h, 08Bh, 047h, 006h, 089h, 056h, 0F0h, 089h, 046h, 0EEh, 0C4h, 05Eh ; 0x352a
        DB 0EEh, 026h, 08Bh, 047h, 016h, 026h, 00Bh, 047h, 018h, 074h, 014h, 0C4h, 05Eh, 0EEh, 026h, 0FFh ; 0x353a
        DB 077h, 014h, 0C4h, 05Eh, 0EEh, 026h, 0FFh, 077h, 018h, 026h, 0FFh, 077h, 016h, 0EBh, 032h, 0F6h ; 0x354a
        DB 046h, 0ECh, 080h, 074h, 04Eh, 0FFh, 076h, 0E2h, 0FFh, 076h, 0E0h ; 0x355a
        CALL    FAR PTR @Op1_40d8$qnv             ; 0x0a99 9a +st3 -> (1,0x40d8) X2942
        DB 0EBh, 03Eh, 0C4h, 05Eh, 0EEh, 026h, 08Bh, 047h, 00Eh, 026h, 00Bh, 047h, 010h, 074h, 020h, 0C4h ; 0x356a
        DB 05Eh, 0EEh, 026h, 0FFh, 077h, 012h, 0C4h, 05Eh, 0EEh, 026h, 0FFh, 077h, 010h, 026h, 0FFh, 077h ; 0x357a
        DB 00Eh, 0FFh, 076h, 0E2h, 0FFh, 076h, 0E0h, 0E8h, 065h, 0DEh, 083h, 0C4h, 00Ah, 0EBh, 014h, 0F6h ; 0x358a  ; e8 -> 0x13f9 cross-cell
        DB 046h, 0ECh, 080h, 074h, 00Eh, 0FFh, 076h, 0E2h, 0FFh, 076h, 0E0h ; 0x359a
        CALL    FAR PTR @Op1_40be$qnv             ; 0x0ad9 9a +st3 -> (1,0x40be) X2942
        DB 083h, 0C4h, 004h, 0C7h, 046h, 0FAh, 000h, 000h, 0C7h, 046h, 0F8h, 000h, 000h, 08Bh, 046h, 0F4h ; 0x35aa
        DB 083h, 06Eh, 0F4h, 00Ah, 03Bh, 046h, 004h, 076h, 003h, 0E9h, 00Eh, 0FEh, 033h, 0C0h, 05Fh, 05Eh ; 0x35ba
        DB 0C9h, 0C3h                          ; 0x35ca

SEG40C  ENDS
        END
