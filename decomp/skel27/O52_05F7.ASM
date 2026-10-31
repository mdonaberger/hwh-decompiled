; O52_05F7.ASM - MAIN16.DLL ord-52 cell [0x05f7,0x07db) (484 B of 6693; seg 52 gid 0x1198, the 5-fn chain [0x05f7..0x07db) (05f7/067a/0701/075a/0772) - BYTE at the odd seam).
; Segment md5 98cdf2aee0256818e57b678eceea9484. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 22: st2 x6, st2+add x3, st3 x12, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG52C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG52C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x05f7 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op52_0701$qnv@0x0701


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG52C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG52C

        PUBLIC  @Op52_0701$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x05f7 | st2@ (57,0x37fc) park @0x05f8
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0604 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0609 | st5@ (52,0x05e1) park @0x060d; st2@ (52,0x041e) park @0x060a
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x060f st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0614
        DB 0eeh, 050h                                                                        ; 0x0622
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0624 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x0629
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0637
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0645
        DB 0eeh, 050h                                                                        ; 0x0653
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0655 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x065a
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0668
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0676 | st2@ (57,0x37fc) park @0x067b
        DB 033h, 0c0h                                                                        ; 0x0684
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0686 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 01dh                              ; 0x068b
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0694 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 04bh, 066h; 0x0699
        DB 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 008h; 0x06a7
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 09fh, 0fbh, 083h, 0c4h, 014h, 0c4h, 05eh, 006h; 0x06b5
        DB 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 09ch, 00ch, 0c4h, 05eh, 006h; 0x06c3 | st2@ (52,0x0c94) park @0x06c7
        DB 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 019h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x06d1 | st3@ (52,0x075a) park @0x06db
        DB 066h, 098h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 006h, 026h; 0x06df
        DB 0c6h, 047h, 014h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh; 0x06ed
        DB 046h, 006h, 01fh, 05dh, 04dh, 0cbh                                               ; 0x06fb
@Op52_0701$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh                                   ; 0x0701 | st2@ (57,0x37fc) park @0x0702
        DB 08eh, 0d8h, 033h, 0c0h                                                            ; 0x0709
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x070d st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0712
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0720 | st2@ (52,0x0c94) park @0x072a
        DB 007h, 09ch, 00ch, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h; 0x072e
        DB 0e7h, 0fbh, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x073c
        DB 0ffh, 076h, 006h                                                                  ; 0x074a
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x074d st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0752 | st2@ (57,0x37fc) park @0x075b
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x0760
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0766 st3@ (1,0x4106) EMITTED
        DB 0b8h, 003h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x076b | st2@ (57,0x37fc) park @0x0773
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0779
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x077e st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 021h                              ; 0x0783
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x078c st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 02dh, 0ffh; 0x0791
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0cch; 0x079f
        DB 0feh, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h; 0x07ad | st2@ (52,0x0c84) park @0x07b8
        DB 0c7h, 007h, 08ch, 00ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00eh, 066h, 026h, 089h; 0x07bb
        DB 047h, 01dh, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h; 0x07c9
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x07d7

SEG52C  ENDS
        END
