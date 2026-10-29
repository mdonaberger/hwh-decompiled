; H55G.ASM - HH16 ord-40 (SEG40C) variant of src2/skel27/T55G.ASM
; [0x2296,0x2acd) 2103 B. Ticket 003-task-skel43-widen (org 20261022-2100,
; lane Skel43Widen). Bytes = the M16 cell with the twin DGROUP immediates
; bound to HH16's values (3 sites, re-measured this session; class
; law A: HH=M16+0x1AE/UN=M16-0x640, B: HH=M16+0x3D74/UN=M16+0x345C);
; every other byte identical. Gate:
;   python3 src2/skel43/../skel27/obj_gate.py --target iso_extract/HH16.EXE --ordinal 40 \
;       --asm src2/skel43/H55G.ASM=0x2296-0x2acd
; T22962ACD.ASM - MAIN16 ord-55 cell [0x2296,0x2acd) (2103 B of 15,716; seg 55 gid 0x11b0). TRUE TRIPLE:
; one cell set serves MAIN16-55 + HH16-40 + UNLOCK-40
; (47,148 B per pass; pairwise 99.76%, the only deltas the
; 19 x 2-B DGROUP-immediate runs - literal-debt rows).
; Session-19 LAW: DB-verbatim + far-call mnemonics only;
; gated by src2/skel27/obj_gate.py --asm. Ticket 002, run
; 20261022-1903, lane Ord55Triple. WIRED 20261022 (ticket 006-task-megawire).

        .286

; PROVIDERS (EXTRN demanded by this cell's far calls):
        EXTRN   @Op1_0e00$qnv:FAR
        EXTRN   @Op1_0e4e$qnv:FAR
        EXTRN   @Op1_14db$qnv:FAR
        EXTRN   @Op1_1b2b$qnv:FAR
        EXTRN   @Op1_13c2$qnv:FAR
        EXTRN   @Op1_1410$qnv:FAR

        PUBLIC  @Op40_2839$qnv
        PUBLIC  @Op40_273b$qnv
SEG40C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG40C

Z2296:
        DB 055h, 08Bh, 0ECh, 083h, 0ECh, 018h, 056h, 057h, 0C4h, 05Eh, 004h, 026h, 08Bh, 057h, 006h, 026h ; 0x2296
        DB 08Bh, 047h, 004h, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 0C4h, 05Eh, 00Ah, 026h, 089h, 057h, 034h ; 0x22a6
        DB 026h, 089h, 047h, 032h, 08Bh, 046h, 0FCh, 00Bh, 046h, 0FEh, 075h, 003h, 0E9h, 077h, 002h, 0C4h ; 0x22b6
        DB 05Eh, 004h, 026h, 0F6h, 047h, 008h, 080h, 074h, 003h, 0E9h, 06Ah, 002h, 0C4h, 05Eh, 004h, 026h ; 0x22c6
        DB 0F6h, 047h, 008h, 001h, 075h, 005h, 0B8h, 001h, 000h, 0EBh, 002h, 033h, 0C0h, 089h, 046h, 0ECh ; 0x22d6
        DB 08Bh, 056h, 00Ch, 08Bh, 046h, 00Ah, 005h, 03Ah, 000h, 089h, 056h, 0F4h, 089h, 046h, 0F2h, 0C4h ; 0x22e6
        DB 05Eh, 00Ah, 026h, 0C6h, 047h, 039h, 001h, 0C4h, 05Eh, 00Eh, 026h, 08Bh, 007h, 003h, 046h, 012h ; 0x22f6
        DB 0C4h, 05Eh, 00Ah, 026h, 089h, 047h, 036h, 08Bh, 056h, 0FEh, 08Bh, 046h, 0FCh, 089h, 056h, 0FAh ; 0x2306
        DB 089h, 046h, 0F8h, 0C4h, 05Eh, 0F8h, 026h, 08Bh, 007h, 089h, 046h, 0F6h, 0C4h, 05Eh, 0F8h, 026h ; 0x2316
        DB 08Bh, 04Fh, 002h, 08Bh, 0D1h, 0F6h, 0C1h, 030h, 074h, 018h, 0C4h, 05Eh, 0F8h, 026h, 08Bh, 057h ; 0x2326
        DB 008h, 026h, 08Bh, 047h, 006h, 089h, 056h, 0FAh, 089h, 046h, 0F8h, 0C4h, 05Eh, 0F8h, 026h, 08Bh ; 0x2336
        DB 057h, 002h, 0F6h, 0C1h, 010h, 074h, 022h, 0C4h, 05Eh, 00Ah, 026h, 0F6h, 047h, 00Ch, 001h, 074h ; 0x2346
        DB 018h, 0FFh, 076h, 0F6h, 06Ah, 000h, 016h, 0C4h, 05Eh, 00Ah, 026h, 0FFh, 077h, 036h ; 0x2356
        CALL    FAR PTR @Op1_1410$qnv             ; 0x00cf 9a +st3 -> (1,0x1410) X2942
        DB 083h, 0C4h, 008h, 0E9h, 02Ch, 001h, 0F6h, 0C2h, 001h, 075h, 003h, 0E9h, 0A5h, 000h, 0F6h, 0C1h ; 0x2369
        DB 030h, 075h, 003h, 0E9h, 09Dh, 000h, 0F6h, 0C1h, 020h, 074h, 002h, 0EBh, 023h, 0C4h, 05Eh, 0F2h ; 0x2379
        DB 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 089h, 056h, 0F4h, 089h, 046h, 0F2h, 0C4h, 05Eh, 00Ah ; 0x2389
        DB 026h, 0F6h, 047h, 015h, 010h, 074h, 010h, 08Bh, 046h, 0F2h, 08Ch, 05Eh, 0F4h, 089h, 046h, 0F2h ; 0x2399
        DB 0C7h, 046h, 0ECh, 001h, 000h, 0EBh, 000h, 0FFh, 076h, 0FAh, 0FFh, 076h, 0F8h, 0C4h, 05Eh, 00Ah ; 0x23a9
        DB 026h, 0FFh, 077h, 012h, 026h, 0FFh, 077h, 010h, 00Eh, 0E8h, 002h, 0E6h, 083h, 0C4h, 008h, 00Bh ; 0x23b9  ; e8 -> 0x09c7 cross-cell
        DB 0C0h, 075h, 045h, 08Bh, 056h, 0F4h, 08Bh, 046h, 0F2h, 089h, 056h, 0EAh, 089h, 046h, 0E8h, 0FFh ; 0x23c9
        DB 076h, 0FAh, 0FFh, 076h, 0F8h, 0C4h, 05Eh, 00Ah, 026h, 0FFh, 077h, 012h, 026h, 0FFh, 077h, 010h ; 0x23d9
        DB 0FFh, 076h, 0F4h, 0FFh, 076h, 0F2h, 00Eh, 0E8h, 023h, 0FEh, 083h, 0C4h, 00Ch, 089h, 056h, 0F4h ; 0x23e9  ; e8 -> 0x2216 cross-cell
        DB 089h, 046h, 0F2h, 08Bh, 056h, 0F4h, 08Bh, 046h, 0F2h, 03Bh, 056h, 0EAh, 075h, 005h, 03Bh, 046h ; 0x23f9
        DB 0E8h, 074h, 005h, 0C7h, 046h, 0ECh, 001h, 000h, 0FFh, 076h, 0F6h, 016h, 08Dh, 046h, 0F2h, 050h ; 0x2409  ; e8 -> 0x2980 intra-cell
        DB 0E9h, 0D4h, 000h, 0C4h, 05Eh, 00Ah, 026h, 0F6h, 047h, 014h, 001h, 074h, 07Ch, 0FFh, 076h, 0FAh ; 0x2419
        DB 0FFh, 076h, 0F8h, 0C4h, 05Eh, 00Ah, 026h, 0FFh, 077h, 012h, 026h, 0FFh, 077h, 010h, 00Eh, 0E8h ; 0x2429  ; e8 -> 0x09c7 cross-cell
        DB 08Ch, 0E5h, 083h, 0C4h, 008h, 00Bh, 0C0h, 075h, 029h, 0FFh, 076h, 0FAh, 0FFh, 076h, 0F8h, 0C4h ; 0x2439
        DB 05Eh, 00Ah, 026h, 0FFh, 077h, 012h, 026h, 0FFh, 077h, 010h, 0FFh, 076h, 0F4h, 0FFh, 076h, 0F2h ; 0x2449
        DB 00Eh, 0E8h, 0B9h, 0FDh, 083h, 0C4h, 00Ch, 089h, 056h, 0F4h, 089h, 046h, 0F2h, 0C7h, 046h, 0ECh ; 0x2459  ; e8 -> 0x2216 cross-cell
        DB 001h, 000h, 0C4h, 05Eh, 0F8h, 026h, 0F6h, 047h, 008h, 001h, 074h, 072h, 0C4h, 05Eh, 004h, 026h ; 0x2469
        DB 0FFh, 077h, 00Eh, 0C4h, 05Eh, 004h, 026h, 0FFh, 077h, 00Ch, 026h, 0FFh, 077h, 00Ah, 0FFh, 076h ; 0x2479
        DB 0F4h, 0FFh, 076h, 0F2h, 016h, 0C4h, 05Eh, 00Ah, 026h, 0FFh, 077h, 036h, 0E8h, 065h, 0EAh, 083h ; 0x2489  ; e8 -> 0x0efd cross-cell
        DB 0C4h, 00Eh, 0C7h, 046h, 0ECh, 001h, 000h, 0EBh, 05Eh, 0F6h, 0C1h, 020h, 074h, 01Ah, 0FFh, 076h ; 0x2499
        DB 0F6h, 016h, 08Dh, 046h, 0F2h, 050h, 016h, 0C4h, 05Eh, 00Ah, 026h, 0FFh, 077h, 036h ; 0x24a9
        CALL    FAR PTR @Op1_13c2$qnv             ; 0x0222 9a +st3 -> (1,0x13c2) X2942
        DB 083h, 0C4h, 00Ah, 0EBh, 0DAh, 0F6h, 0C1h, 010h, 074h, 021h, 0C4h, 05Eh, 00Ah, 026h, 08Bh, 047h ; 0x24bc
        DB 00Eh, 03Bh, 046h, 0F6h, 074h, 015h, 0C4h, 05Eh, 0F2h, 026h, 08Bh, 007h, 08Ch, 05Eh, 0F0h, 089h ; 0x24cc
        DB 046h, 0EEh, 06Ah, 004h, 016h, 08Dh, 046h, 0EEh, 050h, 0EBh, 009h, 0FFh, 076h, 0F6h, 0FFh, 076h ; 0x24dc
        DB 0F4h, 0FFh, 076h, 0F2h, 016h, 0C4h, 05Eh, 00Ah, 026h, 0FFh, 077h, 036h ; 0x24ec
        CALL    FAR PTR @Op1_13c2$qnv             ; 0x0263 9a +st3 -> (1,0x13c2) X2942
        DB 083h, 0C4h, 00Ah, 083h, 07Eh, 0ECh, 000h, 075h, 036h, 0C4h, 05Eh, 0F8h, 026h, 0F6h, 047h, 008h ; 0x24fd
        DB 002h, 074h, 024h, 0C4h, 05Eh, 0F8h, 026h, 0FFh, 077h, 022h, 0C4h, 05Eh, 0F8h, 026h, 0FFh, 077h ; 0x250d
        DB 020h, 026h, 0FFh, 077h, 01Eh, 0FFh, 076h, 0FAh, 0FFh, 076h, 0F8h, 0FFh, 076h, 0F4h, 0FFh, 076h ; 0x251d
        DB 0F2h, 0E8h, 04Dh, 0FAh, 083h, 0C4h, 00Eh, 0C4h, 05Eh, 00Ah, 026h, 0C6h, 047h, 038h, 000h, 05Fh ; 0x252d  ; e8 -> 0x1f7e cross-cell
        DB 05Eh, 0C9h, 0C3h                    ; 0x253d
FN2540:
        DB 055h, 08Bh, 0ECh, 083h, 0ECh, 020h, 056h, 057h, 0C7h, 046h, 0F2h, 000h, 000h, 016h ; 0x2540
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x02b9 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 08Bh, 076h, 004h, 036h ; 0x2553
        DB 08Bh, 044h, 00Eh, 026h, 089h, 047h, 006h, 089h, 046h, 0F4h, 016h ; 0x2563
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x02d9 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 08Bh, 076h, 004h, 036h ; 0x2573
        DB 08Bh, 044h, 010h, 026h, 089h, 047h, 008h, 08Bh, 05Eh, 004h, 036h, 08Bh, 057h, 008h, 036h, 08Bh ; 0x2583
        DB 047h, 006h, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 0C4h, 05Eh, 0FCh, 08Bh, 046h, 004h, 026h, 02Bh ; 0x2593
        DB 047h, 004h, 089h, 046h, 0F6h, 08Bh, 05Eh, 004h, 036h, 08Bh, 047h, 00Ch, 089h, 046h, 0FAh, 0E9h ; 0x25a3
        DB 065h, 001h, 08Bh, 046h, 0FAh, 089h, 046h, 0EEh, 0C4h, 05Eh, 0FCh, 003h, 05Eh, 0EEh, 026h, 08Bh ; 0x25b3
        DB 007h, 089h, 046h, 0F8h, 083h, 046h, 0EEh, 002h, 0C4h, 05Eh, 0FCh, 003h, 05Eh, 0EEh, 026h, 08Bh ; 0x25c3
        DB 007h, 089h, 046h, 0F0h, 083h, 046h, 0EEh, 002h, 08Bh, 05Eh, 004h, 08Bh, 046h, 0F8h, 036h, 089h ; 0x25d3
        DB 047h, 00Ch, 08Bh, 05Eh, 0F0h, 083h, 0FBh, 005h, 076h, 003h, 0E9h, 024h, 001h, 003h, 0DBh, 02Eh ; 0x25e3
        DB 0FFh, 0A7h, 02Fh, 027h, 0C4h, 05Eh, 0FCh, 003h, 05Eh, 0EEh, 026h, 08Bh, 057h, 006h, 026h, 08Bh ; 0x25f3
        DB 047h, 004h, 089h, 016h, 00Eh, 08Eh, 0A3h, 00Ch, 08Eh, 08Bh, 05Eh, 004h, 036h, 0C7h, 047h, 012h ; 0x2603  ; TWIN class B M16 0x509A HH16 0x8E0E bound; TWIN class B M16 0x5098 HH16 0x8E0C bound
        DB 001h, 000h, 01Eh, 007h, 01Eh, 08Eh, 05Eh, 0F4h, 055h, 08Bh, 06Eh, 0F6h, 026h, 0FFh, 01Eh, 00Ch ; 0x2613  ; TWIN class B M16 0x5098 HH16 0x8E0C bound
        DB 08Eh, 05Dh, 01Fh, 08Bh, 05Eh, 004h, 036h, 0C7h, 047h, 012h, 000h, 000h, 0E9h, 0E2h, 000h, 083h ; 0x2623
        DB 046h, 0EEh, 004h, 016h              ; 0x2633
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x03a2 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h ; 0x263c
        DB 089h, 056h, 0E8h, 089h, 046h, 0E6h, 0EBh, 026h, 0C4h, 05Eh, 0EAh, 026h, 08Bh, 047h, 024h, 03Bh ; 0x264c
        DB 046h, 004h, 075h, 00Eh, 0C4h, 05Eh, 0EAh, 026h, 08Bh, 047h, 02Ah, 03Bh, 046h, 0FAh, 075h, 002h ; 0x265c
        DB 0EBh, 020h, 08Bh, 056h, 0ECh, 08Bh, 046h, 0EAh, 089h, 056h, 0E8h, 089h, 046h, 0E6h, 0C4h, 05Eh ; 0x266c
        DB 0E6h, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 089h, 056h, 0ECh, 089h, 046h, 0EAh, 00Bh, 0C2h ; 0x267c
        DB 075h, 0C6h, 0C4h, 05Eh, 0EAh, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 0C4h ; 0x268c
FN2699:
        DB 05Eh, 0E6h, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 0FFh, 076h, 0ECh, 0FFh, 076h, 0EAh, 0E8h ; 0x2699  ; e8 -> 0x1fd0 cross-cell
        DB 025h, 0F9h, 083h, 0C4h, 004h, 01Eh, 0C4h, 05Eh, 0EAh, 026h, 08Eh, 05Fh, 018h, 0FFh, 076h, 0ECh ; 0x26a9
        DB 0FFh, 076h, 0EAh, 0C4h, 05Eh, 0EAh, 026h, 0FFh, 05Fh, 01Ah, 083h, 0C4h, 004h, 01Fh, 0EBh, 04Bh ; 0x26b9
        DB 0C4h, 05Eh, 0FCh, 003h, 05Eh, 0EEh, 026h, 08Bh, 007h, 089h, 046h, 0E4h, 083h, 046h, 0EEh, 002h ; 0x26c9
        DB 0C4h, 05Eh, 0FCh, 003h, 05Eh, 0EEh, 026h, 08Bh, 007h, 08Ch, 05Eh, 0E2h, 089h, 046h, 0E0h, 08Bh ; 0x26d9
        DB 046h, 0FEh, 08Bh, 056h, 0E0h, 089h, 046h, 0E2h, 089h, 056h, 0E0h, 0FFh, 076h ; 0x26e9
FN26F6:
        DB 0F6h, 0FFh, 076h, 004h, 08Bh, 046h, 0E4h, 003h, 046h, 0F2h, 099h, 052h, 050h, 0FFh, 076h, 0E2h ; 0x26f6
        DB 0FFh, 076h, 0E0h, 0E8h, 0ABh, 00Ah, 083h, 0C4h, 00Ch, 089h, 046h, 0F2h, 0EBh, 000h, 08Bh, 046h ; 0x2706  ; e8 -> 0x31b7 cross-cell
        DB 0F8h, 089h, 046h, 0FAh, 083h, 07Eh, 0FAh, 000h, 074h, 00Bh, 08Bh, 046h, 0FAh, 03Bh, 046h, 006h ; 0x2716
        DB 074h, 003h, 0E9h, 08Ah, 0FEh, 05Fh, 05Eh, 0C9h, 0C3h, 0F7h, 025h, 014h, 027h, 014h, 027h, 014h ; 0x2726
        DB 027h, 032h, 026h, 0C9h, 026h                    ; 0x2736
@Op40_273b$qnv:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 002h, 056h, 057h, 016h                    ; 0x273b
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x04b0 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 004h, 026h, 08Bh, 007h, 089h, 046h, 0FEh, 0FFh ; 0x274a
        DB 076h, 006h, 0FFh, 076h, 0FEh, 0E8h, 0DEh, 0FDh, 083h, 0C4h, 004h, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x275a  ; e8 -> 0x2540 intra-cell
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 002h, 056h, 057h, 016h ; 0x276a
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x04df 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 004h, 026h, 08Bh, 007h, 089h, 046h, 0FEh, 06Ah ; 0x2779
        DB 000h, 0FFh, 076h, 0FEh, 0E8h, 0B0h, 0FDh, 083h, 0C4h, 004h, 016h ; 0x2789  ; e8 -> 0x2540 intra-cell
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x04ff 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 004h, 08Bh, 076h, 0FEh, 036h, 08Bh, 004h, 026h ; 0x2799
        DB 089h, 007h, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh ; 0x27a9
FN27B0:
        DB 055h, 08Bh, 0ECh, 083h, 0ECh, 008h, 056h, 057h, 08Bh, 056h, 006h, 08Bh, 046h, 004h, 005h, 004h ; 0x27b0
        DB 000h, 089h, 056h, 0FEh, 089h, 046h, 0FCh, 0EBh, 054h, 0C4h, 05Eh, 0FCh, 026h, 08Bh, 057h, 006h ; 0x27c0
        DB 026h, 08Bh, 047h, 004h, 089h, 056h, 0FAh, 089h, 046h, 0F8h, 08Bh, 046h, 0F8h, 00Bh, 046h, 0FAh ; 0x27d0
        DB 074h, 02Fh, 06Ah, 000h, 0C4h, 05Eh, 008h, 026h, 0FFh, 077h, 00Ch, 0FFh, 076h, 0FAh, 0FFh, 076h ; 0x27e0
        DB 0F8h, 0C4h, 05Eh, 008h, 026h, 0FFh, 077h, 00Ah, 026h, 0FFh, 077h, 008h, 0C4h, 05Eh, 008h, 026h ; 0x27f0
        DB 0FFh, 077h, 006h, 026h, 0FFh, 077h, 004h, 0E8h, 0F4h, 0E5h, 083h, 0C4h, 010h, 00Bh, 0C0h, 074h ; 0x2800  ; e8 -> 0x0dfe cross-cell
        DB 008h, 08Bh, 056h, 0FEh, 08Bh, 046h, 0FCh, 0EBh, 014h, 083h, 046h, 0FCh, 010h, 0C4h, 05Eh, 0FCh ; 0x2810
        DB 026h, 08Bh, 007h, 026h, 00Bh, 047h, 002h, 075h, 0A0h, 033h, 0D2h, 033h, 0C0h, 05Fh, 05Eh, 0C9h ; 0x2820
        DB 0C3h, 02Ah, 02Ah, 042h, 043h, 043h, 078h, 068h, 031h ; 0x2830
@Op40_2839$qnv:                         ; = the X2942 provider mint (seg 40 offset 0x2839)
FN2839:
        DB 045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 038h, 056h, 057h, 08Bh, 046h, 006h, 089h, 046h, 0FEh, 08Bh ; 0x2839
        DB 046h, 00Ah, 089h, 046h, 0FCh, 08Bh, 056h, 00Eh, 08Bh, 046h, 00Ch, 089h, 056h, 0FAh, 089h, 046h ; 0x2849
        DB 0F8h, 08Bh, 05Eh, 0FEh, 036h, 08Bh, 057h, 01Ah, 036h, 08Bh, 047h, 018h, 089h, 056h, 0F6h, 089h ; 0x2859
        DB 046h, 0F4h, 08Bh, 05Eh, 0FCh, 036h, 08Bh, 057h, 008h, 036h, 08Bh, 047h, 006h, 089h, 056h, 0F2h ; 0x2869
        DB 089h, 046h, 0F0h, 0C4h, 05Eh, 0F0h, 08Bh, 046h, 0FCh, 026h, 02Bh, 047h, 004h, 089h, 046h, 0EAh ; 0x2879
        DB 08Bh, 05Eh, 0FCh, 036h, 08Bh, 047h, 00Ah, 089h, 046h, 0E8h, 016h ; 0x2889
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x05ff 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 08Bh, 076h, 0FCh, 036h ; 0x2899
        DB 08Bh, 044h, 00Eh, 026h, 089h, 047h, 006h, 089h, 046h, 0E6h, 016h ; 0x28a9
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x061f 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 008h, 026h, 0C4h, 01Fh, 08Bh, 076h, 0FCh, 036h ; 0x28b9
        DB 08Bh, 044h, 010h, 026h, 089h, 047h, 008h, 089h, 046h, 0E4h, 08Bh, 05Eh, 0FEh, 036h, 0F6h, 047h ; 0x28c9
        DB 004h, 006h, 075h, 003h, 0E9h, 0D0h, 000h, 06Ah, 000h, 0FFh, 076h, 0FCh, 0E8h, 058h, 0FCh, 083h ; 0x28d9  ; e8 -> 0x2540 intra-cell
        DB 0C4h, 004h, 08Bh, 05Eh, 0FEh, 036h, 081h, 07Fh, 002h, 0EFh, 00Eh, 074h, 003h, 0E9h, 0F6h, 002h ; 0x28e9
        DB 036h, 081h, 03Fh, 0CEh, 0FAh, 074h, 003h, 0E9h, 0ECh, 002h, 0C4h, 05Eh, 0F0h, 026h, 08Bh, 057h ; 0x28f9
        DB 002h, 026h, 08Bh, 007h, 089h, 056h, 0E2h, 089h, 046h, 0E0h, 08Bh, 046h, 0E0h, 00Bh, 046h, 0E2h ; 0x2909
        DB 075h, 003h, 0E9h, 0D1h, 002h, 0EBh, 03Ah, 06Ah, 001h, 0C4h, 05Eh, 0F4h, 026h, 0FFh, 077h, 00Ch ; 0x2919
        DB 0C4h, 05Eh, 0E0h, 026h, 0FFh, 077h, 002h, 026h, 0FFh, 037h, 0C4h, 05Eh, 0F4h, 026h, 0FFh, 077h ; 0x2929
        DB 00Ah, 026h, 0FFh, 077h, 008h, 0C4h, 05Eh, 0F4h, 026h, 0FFh, 077h, 006h, 026h, 0FFh, 077h, 004h ; 0x2939
        DB 0E8h, 0B2h, 0E4h, 083h, 0C4h, 010h, 00Bh, 0C0h, 074h, 003h, 0E9h, 099h, 002h, 083h, 046h, 0E0h ; 0x2949  ; e8 -> 0x0dfe cross-cell
        DB 004h, 0C4h, 05Eh, 0E0h, 026h, 08Bh, 007h, 026h, 00Bh, 047h, 002h, 075h, 0BAh, 016h ; 0x2959
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x06d2 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 004h, 026h, 08Bh, 007h, 089h, 046h, 0DEh, 016h ; 0x296c
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x06e7 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 004h, 08Bh, 076h, 0FCh, 036h, 08Bh, 004h, 026h ; 0x2981
        DB 089h, 007h, 090h, 00Eh, 0E8h, 09Ch, 0D8h, 016h ; 0x2991  ; e8 -> 0x0234 cross-cell
        CALL    FAR PTR @Op1_1b2b$qnv             ; 0x0704 9a +st3 -> (1,0x1b2b) X2942
        DB 059h, 08Bh, 0D8h, 08Eh, 0C2h, 026h, 0C4h, 05Fh, 004h, 08Bh, 046h, 0DEh, 026h, 089h, 007h, 0E9h ; 0x299e
        DB 03Fh, 002h, 08Bh, 05Eh, 0FCh, 036h, 08Bh, 047h, 00Ch, 089h, 046h, 0EEh, 0E9h, 029h, 002h, 08Bh ; 0x29ae
        DB 046h, 0EEh, 089h, 046h, 0E0h, 0C4h, 05Eh, 0F0h, 003h, 05Eh, 0E0h, 026h, 08Bh, 007h, 089h, 046h ; 0x29be
        DB 0ECh, 083h, 046h, 0E0h, 002h, 0C4h, 05Eh, 0F0h, 003h, 05Eh, 0E0h, 026h, 08Bh, 007h, 089h, 046h ; 0x29ce
        DB 0E2h, 083h, 046h, 0E0h, 002h, 08Bh, 05Eh, 0E2h, 083h, 0FBh, 005h, 076h, 003h, 0E9h, 0F2h, 001h ; 0x29de
        DB 003h, 0DBh, 02Eh, 0FFh, 0A7h, 0F7h, 02Bh, 08Bh, 05Eh, 0FEh, 036h, 081h, 07Fh, 002h, 0EFh, 00Eh ; 0x29ee
        DB 074h, 003h, 0E9h, 0DDh, 001h, 036h, 081h, 03Fh, 0CEh, 0FAh, 074h, 003h, 0E9h, 0D3h, 001h, 0C4h ; 0x29fe
        DB 05Eh, 0F0h, 003h, 05Eh, 0E0h, 026h, 08Bh, 057h, 002h, 026h, 08Bh, 007h, 089h, 056h, 0DAh, 089h ; 0x2a0e
        DB 046h, 0D8h, 083h, 046h, 0E0h, 004h, 0FFh, 076h, 0F6h, 0FFh, 076h, 0F4h, 0FFh, 076h, 0DAh, 0FFh ; 0x2a1e
        DB 076h, 0D8h, 0E8h, 07Dh, 0FDh, 083h, 0C4h, 008h, 089h, 056h, 0DEh, 089h, 046h, 0DCh, 08Bh, 046h ; 0x2a2e  ; e8 -> 0x27b0 intra-cell
        DB 0DCh, 00Bh, 046h, 0DEh, 075h, 003h, 0E9h, 099h, 001h, 0C4h, 05Eh, 0F4h, 08Bh, 046h, 0FCh, 026h ; 0x2a3e
        DB 089h, 047h, 024h, 0C4h, 05Eh, 0F4h, 08Bh, 056h, 0DEh, 08Bh, 046h, 0DCh, 026h, 089h, 057h, 028h ; 0x2a4e
        DB 026h, 089h, 047h, 026h, 0C4h, 05Eh, 0F4h, 08Bh, 046h, 0E0h, 026h, 089h, 047h, 02Ah, 08Bh, 046h ; 0x2a5e
        DB 0EEh, 089h, 046h, 0D0h, 08Bh, 046h, 0E0h, 089h, 046h, 0D2h, 0C4h, 05Eh, 0DCh, 026h, 08Bh, 057h ; 0x2a6e
        DB 002h, 026h, 08Bh, 007h, 089h, 056h, 0D6h, 089h, 046h, 0D4h, 0FFh, 076h, 0FEh, 0FFh, 076h, 0FCh ; 0x2a7e
        DB 00Eh, 0E8h, 001h, 0F0h, 083h, 0C4h, 004h, 0FFh, 076h, 0D0h, 0FFh, 076h, 0FCh, 0E8h, 0A2h, 0FAh ; 0x2a8e  ; e8 -> 0x1a93 cross-cell; e8 -> 0x2540 intra-cell
        DB 083h, 0C4h, 004h, 08Bh, 05Eh, 0FCh, 08Bh, 046h, 0D2h, 036h, 089h, 047h, 00Ch, 083h, 07Eh, 0E2h ; 0x2a9e
        DB 003h, 075h, 01Eh, 0FFh, 076h, 0EAh, 0FFh, 076h, 0DAh, 0FFh, 076h, 0D8h, 0FFh, 076h, 0F6h, 0FFh ; 0x2aae
        DB 076h, 0F4h, 0FFh, 076h, 0FCh, 0FFh, 076h, 0DEh, 0FFh, 076h, 0DCh, 0E8h, 0CAh, 0F7h, 083h ; 0x2abe  ; e8 -> 0x2296 intra-cell

SEG40C  ENDS
        END
