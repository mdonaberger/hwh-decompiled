; O16_0552.ASM - MAIN16.DLL ord-16 cell [0x0552,0x0698) (326 B of 3503; seg 16 gid 0x1078, fns 7-11 (0x5fd/0x63d odd starts inside)).
; Segment md5 415b63988e4571d15bf77133385af2f9. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 21: st2 x6, st2+add x1, st3 x14; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG16C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG16C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0552 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.
; MINTS 004-st3-mint (fn=4, data=0, record-demand asserted):
;   @Op16_0552$qnv@0x0552, @Op16_05fd$qnv@0x05fd, @Op16_0654$qnv@0x0654
;   @Op16_0681$qnv@0x0681


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR

SEG16C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG16C

        PUBLIC  @Op16_0552$qnv, @Op16_05fd$qnv, @Op16_0654$qnv, @Op16_0681$qnv

@Op16_0552$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0552 | st2@ (57,0x087e) park @0x0553
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x055e st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0563
        DB 000h, 00fh, 084h, 082h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h; 0x0571 | st2@ (16,0x0926) park @0x057d
        DB 026h, 0c7h, 007h, 02eh, 009h, 06ah, 002h, 08bh, 046h, 006h, 005h, 05dh, 000h, 0ffh; 0x057f
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh; 0x058d | st3@ (12,0x1d01) park @0x0591
        DB 046h, 006h, 005h, 04eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x059b | st3@ (12,0x1d01) park @0x05a5
        DB 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 03fh, 000h, 0ffh, 076h, 008h; 0x05a9
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h; 0x05b7 | st3@ (12,0x1d01) park @0x05b9
        DB 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x05c5 | st3@ (21,0x06a2) park @0x05cd
        DB 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x05d3 | st3@ (48,0x1cd0) park @0x05dd
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x05e1
        DB 006h                                                                              ; 0x05ef
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x05f0 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x05f5
@Op16_05fd$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x05fd | st2@ (57,0x087e) park @0x05fe
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x0603
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0609 st3@ (1,0x4106) EMITTED
        DB 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h; 0x060e | st3@ (21,0x035f) park @0x0619
        DB 000h, 083h, 0c4h, 004h, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x061c | st2@ (57,0x087e) park @0x0627
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x062a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0632 st3@ (1,0x4106) EMITTED
        DB 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x0637 | st2@ (57,0x087e) park @0x063e
        DB 08eh, 0d8h, 033h, 0c0h                                                            ; 0x0645
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0649 st3@ (1,0x4106) EMITTED
        DB 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh                                               ; 0x064e
@Op16_0654$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh                                   ; 0x0654 | st2@ (57,0x087e) park @0x0655
        DB 08eh, 0d8h, 033h, 0c0h                                                            ; 0x065c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0660 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 03eh, 000h, 075h, 00eh, 0ffh, 076h, 00ch, 0ffh; 0x0665
        DB 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh; 0x0673 | st3@ (21,0x035f) park @0x0676
@Op16_0681$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0681 | st2@ (57,0x087e) park @0x0682
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x068d st3@ (1,0x4106) EMITTED
        DB 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh                                                ; 0x0692

SEG16C  ENDS
        END
