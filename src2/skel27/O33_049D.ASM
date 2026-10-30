; O33_049D.ASM - MAIN16.DLL ord-33 cell [0x049d,0x06da) (573 B of 7496; seg 33 gid 0x1100, run [0x049d,0x049e) + the 3-fn chain [0x049e..0x063a) (049e/0504/055d) + run [0x063a,0x06da)).
; Segment md5 70c9bfd28c5d425107145d9e2e3cddb5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 23: st2 x3, st2+add x2, st3 x15, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG33C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG33C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x049d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=1, data=1, record-demand asserted):
;   @Op33_0504$qnv@0x0504, @Op33_0646$qnv@0x0646


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR

SEG33C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG33C

        PUBLIC  @Op33_0504$qnv, @Op33_0646$qnv, @Op33_063a$qnv

        DB 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h      ; 0x049d | st2@ (57,0x22bc) park @0x049f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04aa st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 036h                              ; 0x04af
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x04b8 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 02ah, 0ffh; 0x04bd
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x04cb | st3@ (29,0x18d0) park @0x04d1
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 042h, 006h, 0ffh; 0x04d9 | st2@ (33,0x063a) park @0x04df
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h; 0x04e7 | st3@ (33,0x055d) park @0x04ed
        DB 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh; 0x04f5
        DB 0cbh                                                                              ; 0x0503
@Op33_0504$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0504 | st2@ (57,0x22bc) park @0x0505
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0510 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0515
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0523 | st2@ (33,0x063a) park @0x052d
        DB 007h, 042h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x0531 | st3@ (29,0x191a) park @0x053d
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x053f
        DB 0ffh, 076h, 006h                                                                  ; 0x054d
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0550 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0555 | st2@ (57,0x22bc) park @0x055e
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x0563
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0569 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 004h, 000h, 000h, 000h, 000h, 0c4h, 05eh; 0x056e
        DB 006h, 066h, 026h, 0c7h, 047h, 008h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h; 0x057c
        DB 0c6h, 047h, 00ch, 001h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 00dh, 000h, 0c4h, 05eh; 0x058a
        DB 006h, 066h, 026h, 0c7h, 047h, 00eh, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h; 0x0598
        DB 026h, 0c7h, 047h, 012h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h; 0x05a6
        DB 016h, 001h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 017h, 000h, 0c4h, 05eh, 006h, 066h; 0x05b4
        DB 026h, 0c7h, 047h, 018h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h; 0x05c2
        DB 047h, 01ch, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 020h, 001h; 0x05d0
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 021h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h; 0x05de
        DB 047h, 022h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 026h; 0x05ec
        DB 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 02ah, 001h, 0c4h, 05eh; 0x05fa
        DB 006h, 026h, 0c6h, 047h, 02bh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 02ch; 0x0608
        DB 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 030h, 000h, 000h; 0x0616
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 034h, 001h, 0c4h, 05eh, 006h, 026h; 0x0624
        DB 0c6h, 047h, 035h, 000h, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0632
; MINTS TQ4Ledger16 (dev2 tail-of-queue, ord-33 additive home @0x063a - the
; run start, zero image bytes, the 104 sec-2 edit class):
@Op33_063a$qnv:
        DD     FAR PTR @Op33_0646$qnv                                                        ; 0x063a st3@ (33,0x646) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x063e
        DD     FAR PTR @Op33_0504$qnv                                                        ; 0x0642 st3@ (33,0x504) EMITTED
@Op33_0646$qnv:
        DB 036h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 038h, 000h, 044h, 000h; 0x0646
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 002h, 000h; 0x0654
        DB 002h, 000h                                                                        ; 0x0662
        DD     FAR PTR @Op33_0504$qnv                                                        ; 0x0664 st3@ (33,0x504) EMITTED
        DB 005h, 000h, 048h, 000h, 04dh, 061h, 069h, 06eh, 074h, 065h, 06eh, 061h, 06eh, 063h; 0x0668
        DB 065h, 052h, 065h, 063h, 06fh, 072h, 064h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h; 0x0676 | st3@ (4,0x2c69) park @0x067e
        DB 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0684
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x0692 | st3@ (4,0x2908) park @0x0692
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x06a0 | st3@ (4,0x294a) park @0x06a0
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x06ae | st3@ (4,0x294a) park @0x06ae
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x06bc | st5@ (33,0x0692) park @0x06c8
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h; 0x06ca | st5@ (33,0x06a0) park @0x06d0
        DB 0ffh, 0ffh                                                                        ; 0x06d8 | st5@ (33,0x06ae) park @0x06d8

SEG33C  ENDS
        END
