; O21_04F4.ASM - MAIN16.DLL ord-21 cell [0x04f4,0x0748) (596 B of 7044; seg 21 gid 0x10a0, the 7-fn chain [0x04f4..0x0748) (04f4/0536/0587/060a/0628/06a2/0709)).
; Segment md5 7d2b556a3c592d1a538cb05751481ec6. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x7, st2+add x4, st3 x14; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG21C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG21C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x04f4 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=2, data=0, record-demand asserted):
;   @Op21_0587$qnv@0x0587, @Op21_06a2$qnv@0x06a2


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op21_0748$qnv:FAR
        EXTRN   @Op2_0d71$qnv:FAR
        EXTRN   @Op2_0f5e$qnv:FAR
        EXTRN   @Op2_11d5$qnv:FAR
        EXTRN   @Op34_05fe$qnv:FAR
        EXTRN   @Op34_07a9$qnv:FAR

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG21C

        PUBLIC  @Op21_0587$qnv, @Op21_06a2$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x04f4 | st2@ (57,0x1ace) park @0x04f5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0500 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 01dh, 000h, 074h, 023h, 0ffh, 076h, 008h, 0ffh; 0x0505
        DB 076h, 006h                                                                        ; 0x0513
        CALL   FAR PTR @Op34_05fe$qnv                                                        ; 0x0515 st3@ (34,0x5fe) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 038h, 0feh, 083h; 0x051a
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 01dh, 000h, 01fh, 05dh, 04dh, 0cbh; 0x0528
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0536 | st2@ (57,0x1ace) park @0x0537
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0542 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0547
        CALL   FAR PTR @Op34_07a9$qnv                                                        ; 0x0553 st3@ (34,0x7a9) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 022h, 000h, 07ch, 01dh; 0x0558
        DB 08bh, 046h, 006h, 005h, 01eh, 000h, 0ffh, 076h, 008h, 050h, 0c4h, 05eh, 006h, 026h; 0x0566
        DB 0ffh, 077h, 01bh, 026h, 0ffh, 077h, 019h                                          ; 0x0574
        CALL   FAR PTR @Op2_11d5$qnv                                                         ; 0x057b st3@ (2,0x11d5) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh                                          ; 0x0580
@Op21_0587$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0587 | st2@ (57,0x1ace) park @0x0588
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0593 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 022h, 000h, 07eh, 063h, 06ah, 004h, 0c4h; 0x0598
        DB 05eh, 006h, 026h, 0ffh, 077h, 01bh, 026h, 0ffh, 077h, 019h                        ; 0x05a6
        CALL   FAR PTR @Op2_0f5e$qnv                                                         ; 0x05b0 st3@ (2,0xf5e) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 006h, 0c4h, 05eh; 0x05b5
        DB 006h, 066h, 026h, 03bh, 047h, 022h, 07eh, 03bh, 066h, 06ah, 000h, 066h, 06ah, 000h; 0x05c3
        DB 066h, 06ah, 000h, 066h, 08bh, 046h, 00ah, 066h, 003h, 046h, 00eh, 066h, 050h, 066h; 0x05d1
        DB 0ffh, 076h, 00ah, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01bh, 026h; 0x05df
        DB 0ffh, 077h, 019h                                                                  ; 0x05ed
        CALL   FAR PTR @Op2_0d71$qnv                                                         ; 0x05f0 st3@ (2,0xd71) EMITTED
        DB 083h, 0c4h, 01ch, 06ah, 005h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 090h, 005h; 0x05f5
        DB 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0603 | st2@ (57,0x1ace) park @0x060b
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0611
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0616 st3@ (1,0x4106) EMITTED
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0a0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0b8h; 0x061b
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x0629 | st2@ (57,0x1ace) park @0x0629
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0634 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 026h                              ; 0x0639
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0642 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 03eh, 06ah; 0x0647
        DB 000h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh; 0x0655
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0eah; 0x0663
        DB 0fbh, 083h, 0c4h, 012h, 0c4h, 05eh, 006h                                          ; 0x0671
        MOV    WORD PTR ES:[BX+2], SEG @Op21_0748$qnv                                        ; 0x0678 st2@ (21,0x748) EMITTED
        DB 026h                                                                              ; 0x067e
        DB 0c7h, 007h, 050h, 007h, 0c4h, 05eh, 006h                                          ; 0x067f
        MOV    WORD PTR ES:[BX+20h], SEG @Op21_0748$qnv                                      ; 0x0686 st2@ (21,0x748) EMITTED
        DB 026h                                                                              ; 0x068c
        DB 0c7h, 047h, 01eh, 05ch, 007h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h; 0x068d
        DB 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                                          ; 0x069b
@Op21_06a2$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x06a2 | st2@ (57,0x1ace) park @0x06a3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x06ae st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x06b3
        DB 000h, 074h, 040h, 0c4h, 05eh, 006h                                                ; 0x06c1
        MOV    WORD PTR ES:[BX+2], SEG @Op21_0748$qnv                                        ; 0x06c7 st2@ (21,0x748) EMITTED
        DB 026h, 0c7h                                                                        ; 0x06cd
        DB 007h, 050h, 007h, 0c4h, 05eh, 006h                                                ; 0x06cf
        MOV    WORD PTR ES:[BX+20h], SEG @Op21_0748$qnv                                      ; 0x06d5 st2@ (21,0x748) EMITTED
        DB 026h, 0c7h                                                                        ; 0x06db
        DB 047h, 01eh, 05ch, 007h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h; 0x06dd
        DB 00ah, 0fch, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x06eb
        DB 0ffh, 076h, 006h                                                                  ; 0x06f9
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x06fc st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0701 | st2@ (57,0x1ace) park @0x070a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x070f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0715 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h; 0x071a
        DB 00ch, 0feh, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 01dh, 000h, 075h; 0x0728
        DB 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 01eh, 0fch, 083h, 0c4h, 004h; 0x0736
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0744

SEG21C  ENDS
        END
