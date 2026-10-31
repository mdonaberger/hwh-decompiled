; O19_0B01.ASM - MAIN16.DLL ord-19 cell [0x0b01,0x0c6e) (365 B of 6169; seg 19 gid 0x1090, the 3-fn chain [0x0b01..0x0c6e) (0b01/0b84/0c06)).
; Segment md5 42857ce4f08669c7e2bd4d4cc360fb36. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 20: st2 x4, st2+add x4, st3 x11, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG19C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0b01 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op19_0c06$qnv@0x0c06


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op9_09ac$qnv:FAR
        EXTRN   @Op9_0a50$qnv:FAR

SEG19C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG19C

        PUBLIC  @Op19_0c06$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x0b01 | st2@ (57,0x12fe) park @0x0b02
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b0e st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0b13 | st5@ (19,0x0aeb) park @0x0b17; st2@ (19,0x0928) park @0x0b14
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0b19 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0b1e
        DB 0eeh, 050h                                                                        ; 0x0b2c
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0b2e st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x0b33
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0b41
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0b4f
        DB 0eeh, 050h                                                                        ; 0x0b5d
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0b5f st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0b64
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0b72
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0b80 | st2@ (57,0x12fe) park @0x0b85
        DB 033h, 0c0h                                                                        ; 0x0b8e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b90 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 04ah                              ; 0x0b95
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0b9e st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 046h, 09ah; 0x0ba3
        DB 0ffh, 0ffh, 000h, 000h, 066h, 098h, 066h, 050h, 06ah, 013h, 0ffh, 076h, 00ch, 0ffh; 0x0bb1 | st3@ (19,0x1102) park @0x0bb1
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                   ; 0x0bbf
        CALL   FAR PTR @Op9_09ac$qnv                                                        ; 0x0bc7 st3@ (9,0x9ac) EMITTED
        DB 083h, 0c4h, 00eh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0bcc | st2@ (19,0x1247) park @0x0bd6
        DB 007h, 04fh, 012h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x0bda | st2@ (19,0x1247) park @0x0be4
        DB 047h, 018h, 0abh, 012h, 0c4h, 05eh, 006h, 08bh, 046h, 00eh, 026h, 089h, 047h, 048h; 0x0be8
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh; 0x0bf6
        DB 04dh, 0cbh                                                                       ; 0x0c04
@Op19_0c06$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0c06 | st2@ (57,0x12fe) park @0x0c07
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c12 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0c17
        DB 000h, 074h, 041h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0c25 | st2@ (19,0x1247) park @0x0c2f
        DB 007h, 04fh, 012h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x0c33 | st2@ (19,0x1247) park @0x0c3d
        DB 047h, 018h, 0abh, 012h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h           ; 0x0c41
        CALL   FAR PTR @Op9_0a50$qnv                                                        ; 0x0c4d st3@ (9,0xa50) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0c52
        DB 006h                                                                             ; 0x0c60
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0c61 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0c66

SEG19C  ENDS
        END
