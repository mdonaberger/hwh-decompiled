; O49_0A4D.ASM - MAIN16.DLL ord-49 cell [0x0a4d,0x0f6c) (1311 B of 6810; seg 49 gid 0x1180, the 1311-B fn [0x0a4d,0x0f6c) - the segment's biggest body).
; Segment md5 47b33d019e64e39dc07f58979fa3143f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 44: st2 x1, st3 x43; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG49C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG49C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0a4d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op49_0a4d$qnv@0x0a4d


        .286

        EXTRN   @Op1_0f26$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op7_0da3$qnv:FAR
        EXTRN   @Op7_0dcf$qnv:FAR
        EXTRN   @Op7_0e5e$qnv:FAR
        EXTRN   @Op7_0ea1$qnv:FAR
        EXTRN   @Op7_0f37$qnv:FAR

SEG49C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG49C

        PUBLIC  @Op49_0a4d$qnv

@Op49_0a4d$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h     ; 0x0a4d | st2@ (57,0x2e48) park @0x0a4e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a5a st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 089h, 077h, 008h, 06ah, 000h, 066h; 0x0a5f
        DB 0ffh, 076h, 00ch, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                       ; 0x0a6d
        CALL   FAR PTR @Op7_0dcf$qnv                                                        ; 0x0a77 st3@ (7,0xdcf) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x0a7c
        CALL   FAR PTR @Op7_0f37$qnv                                                        ; 0x0a85 st3@ (7,0xf37) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 08bh, 046h, 006h, 005h, 00eh, 000h, 0ffh, 076h, 008h; 0x0a8a
        DB 050h                                                                             ; 0x0a98
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x0a99 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x0a9e
        CALL   FAR PTR @Op7_0f37$qnv                                                        ; 0x0aa7 st3@ (7,0xf37) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 08bh, 046h, 006h, 005h, 022h, 000h, 0ffh, 076h, 008h; 0x0aac
        DB 050h                                                                             ; 0x0aba
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x0abb st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x0ac0
        CALL   FAR PTR @Op7_0e5e$qnv                                                        ; 0x0ac9 st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 032h, 0ffh, 076h, 008h, 0ffh; 0x0ace
        DB 076h, 006h                                                                       ; 0x0adc
        CALL   FAR PTR @Op7_0e5e$qnv                                                        ; 0x0ade st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 034h, 0ffh, 076h, 008h, 0ffh; 0x0ae3
        DB 076h, 006h                                                                       ; 0x0af1
        CALL   FAR PTR @Op7_0e5e$qnv                                                        ; 0x0af3 st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 036h, 0ffh, 076h, 008h, 0ffh; 0x0af8
        DB 076h, 006h                                                                       ; 0x0b06
        CALL   FAR PTR @Op7_0e5e$qnv                                                        ; 0x0b08 st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 038h, 0ffh, 076h, 008h, 0ffh; 0x0b0d
        DB 076h, 006h                                                                       ; 0x0b1b
        CALL   FAR PTR @Op7_0e5e$qnv                                                        ; 0x0b1d st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 03ah, 0ffh, 076h, 008h, 0ffh; 0x0b22
        DB 076h, 006h                                                                       ; 0x0b30
        CALL   FAR PTR @Op7_0e5e$qnv                                                        ; 0x0b32 st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 03ch, 0ffh, 076h, 008h, 0ffh; 0x0b37
        DB 076h, 006h                                                                       ; 0x0b45
        CALL   FAR PTR @Op7_0f37$qnv                                                        ; 0x0b47 st3@ (7,0xf37) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 08bh, 046h, 006h, 005h, 046h, 000h, 0ffh, 076h, 008h; 0x0b4c
        DB 050h                                                                             ; 0x0b5a
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x0b5b st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x0b60
        CALL   FAR PTR @Op7_0ea1$qnv                                                        ; 0x0b69 st3@ (7,0xea1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 058h, 026h, 089h, 047h, 056h; 0x0b6e
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                               ; 0x0b7c
        CALL   FAR PTR @Op7_0ea1$qnv                                                        ; 0x0b82 st3@ (7,0xea1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 05ch, 026h, 089h, 047h, 05ah; 0x0b87
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                               ; 0x0b95
        CALL   FAR PTR @Op7_0ea1$qnv                                                        ; 0x0b9b st3@ (7,0xea1) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 0c4h, 05eh; 0x0ba0
        DB 006h, 066h, 026h, 089h, 047h, 05eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h           ; 0x0bae
        CALL   FAR PTR @Op7_0ea1$qnv                                                        ; 0x0bba st3@ (7,0xea1) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 0c4h, 05eh; 0x0bbf
        DB 006h, 066h, 026h, 089h, 047h, 062h, 0ffh, 076h, 008h, 0ffh, 076h, 006h           ; 0x0bcd
        CALL   FAR PTR @Op7_0ea1$qnv                                                        ; 0x0bd9 st3@ (7,0xea1) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 0c4h, 05eh; 0x0bde
        DB 006h, 066h, 026h, 089h, 047h, 066h, 0ffh, 076h, 008h, 0ffh, 076h, 006h           ; 0x0bec
        CALL   FAR PTR @Op7_0f37$qnv                                                        ; 0x0bf8 st3@ (7,0xf37) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 08bh, 046h, 006h, 005h, 06ah, 000h, 0ffh, 076h, 008h; 0x0bfd
        DB 050h                                                                             ; 0x0c0b
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x0c0c st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x0c11
        CALL   FAR PTR @Op7_0ea1$qnv                                                        ; 0x0c1a st3@ (7,0xea1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 07ch, 026h, 089h, 047h, 07ah; 0x0c1f
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                               ; 0x0c2d
        CALL   FAR PTR @Op7_0ea1$qnv                                                        ; 0x0c33 st3@ (7,0xea1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 097h, 080h, 000h, 026h, 089h, 047h; 0x0c38
        DB 07eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                         ; 0x0c46
        CALL   FAR PTR @Op7_0ea1$qnv                                                        ; 0x0c4d st3@ (7,0xea1) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 0c4h, 05eh; 0x0c52
        DB 006h, 066h, 026h, 089h, 087h, 082h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h     ; 0x0c60
        CALL   FAR PTR @Op7_0ea1$qnv                                                        ; 0x0c6d st3@ (7,0xea1) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 0c4h, 05eh; 0x0c72
        DB 006h, 066h, 026h, 089h, 087h, 086h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h     ; 0x0c80
        CALL   FAR PTR @Op7_0ea1$qnv                                                        ; 0x0c8d st3@ (7,0xea1) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 0c4h, 05eh; 0x0c92
        DB 006h, 066h, 026h, 089h, 087h, 08ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h     ; 0x0ca0
        CALL   FAR PTR @Op7_0f37$qnv                                                        ; 0x0cad st3@ (7,0xf37) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 08bh, 046h, 006h, 005h, 08eh, 000h, 0ffh, 076h, 008h; 0x0cb2
        DB 050h                                                                             ; 0x0cc0
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x0cc1 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x0cc6
        CALL   FAR PTR @Op7_0ea1$qnv                                                        ; 0x0ccf st3@ (7,0xea1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 097h, 0a0h, 000h, 026h, 089h, 087h; 0x0cd4
        DB 09eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                   ; 0x0ce2
        CALL   FAR PTR @Op7_0ea1$qnv                                                        ; 0x0cea st3@ (7,0xea1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 097h, 0a4h, 000h, 026h, 089h, 087h; 0x0cef
        DB 0a2h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                   ; 0x0cfd
        CALL   FAR PTR @Op7_0ea1$qnv                                                        ; 0x0d05 st3@ (7,0xea1) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 0c4h, 05eh; 0x0d0a
        DB 006h, 066h, 026h, 089h, 087h, 0a6h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h     ; 0x0d18
        CALL   FAR PTR @Op7_0ea1$qnv                                                        ; 0x0d25 st3@ (7,0xea1) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 0c4h, 05eh; 0x0d2a
        DB 006h, 066h, 026h, 089h, 087h, 0aah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h     ; 0x0d38
        CALL   FAR PTR @Op7_0ea1$qnv                                                        ; 0x0d45 st3@ (7,0xea1) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 0c4h, 05eh; 0x0d4a
        DB 006h, 066h, 026h, 089h, 087h, 0aeh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h     ; 0x0d58
        CALL   FAR PTR @Op7_0e5e$qnv                                                        ; 0x0d65 st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 03eh, 0ffh, 076h, 008h, 0ffh; 0x0d6a
        DB 076h, 006h                                                                       ; 0x0d78
        CALL   FAR PTR @Op7_0e5e$qnv                                                        ; 0x0d7a st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 040h, 0ffh, 076h, 008h, 0ffh; 0x0d7f
        DB 076h, 006h                                                                       ; 0x0d8d
        CALL   FAR PTR @Op7_0e5e$qnv                                                        ; 0x0d8f st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 042h, 0ffh, 076h, 008h, 0ffh; 0x0d94
        DB 076h, 006h                                                                       ; 0x0da2
        CALL   FAR PTR @Op7_0e5e$qnv                                                        ; 0x0da4 st3@ (7,0xe5e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 044h, 06ah, 02eh           ; 0x0da9
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0db5 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 020h, 026h, 089h, 047h, 01eh; 0x0dba
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 012h, 066h, 089h, 046h, 0fah, 08bh, 046h; 0x0dc8
        DB 0fah, 040h, 050h                                                                  ; 0x0dd6
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x0dd9 st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01eh, 026h, 089h, 057h, 002h; 0x0dde
        DB 026h, 089h, 007h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 018h, 026h, 0ffh, 077h, 016h; 0x0dec
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01eh, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h; 0x0dfa
        CALL   FAR PTR @Op1_0f26$qnv                                                         ; 0x0e08 st3@ (1,0xf26) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 026h, 066h, 089h, 046h; 0x0e0d
        DB 0fah, 08bh, 046h, 0fah, 040h, 050h                                                ; 0x0e1b
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x0e21 st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01eh, 026h, 089h, 057h, 006h; 0x0e26
        DB 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ch, 026h, 0ffh, 077h; 0x0e34
        DB 02ah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01eh, 026h, 0ffh, 077h, 006h, 026h, 0ffh; 0x0e42
        DB 077h, 004h                                                                        ; 0x0e50
        CALL   FAR PTR @Op1_0f26$qnv                                                         ; 0x0e52 st3@ (1,0xf26) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01eh, 066h, 026h, 0c7h, 047h; 0x0e57
        DB 008h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01eh, 066h, 026h; 0x0e65
        DB 0c7h, 047h, 00ch, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01eh; 0x0e73
        DB 066h, 026h, 0c7h, 047h, 018h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h; 0x0e81
        DB 00fh, 0bfh, 047h, 032h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01eh, 066h, 026h, 089h; 0x0e8f
        DB 047h, 014h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 034h, 0c4h, 05eh, 006h, 026h, 0c4h; 0x0e9d
        DB 05fh, 01eh, 026h, 089h, 047h, 01ch, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 036h, 0c4h; 0x0eab
        DB 05eh, 006h, 026h, 0c4h, 05fh, 01eh, 026h, 089h, 047h, 01eh, 0c4h, 05eh, 006h, 026h; 0x0eb9
        DB 08bh, 047h, 038h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01eh, 026h, 089h, 047h, 020h; 0x0ec7
        DB 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0bfh, 047h, 03ah, 0c4h, 05eh, 006h, 026h, 0c4h; 0x0ed5
        DB 05fh, 01eh, 066h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 03ch; 0x0ee3
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01eh, 026h, 089h, 047h, 022h, 0c4h, 05eh, 006h; 0x0ef1
        DB 026h, 08bh, 047h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01eh, 026h, 089h, 047h; 0x0eff
        DB 024h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 03eh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh; 0x0f0d
        DB 01eh, 026h, 089h, 047h, 026h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 040h, 0c4h, 05eh; 0x0f1b
        DB 006h, 026h, 0c4h, 05fh, 01eh, 026h, 089h, 047h, 028h, 0c4h, 05eh, 006h, 026h, 08bh; 0x0f29
        DB 047h, 042h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01eh, 026h, 089h, 047h, 02ah, 0c4h; 0x0f37
        DB 05eh, 006h, 026h, 08bh, 047h, 044h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 01eh, 026h; 0x0f45
        DB 089h, 047h, 02ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x0f53
        CALL   FAR PTR @Op7_0da3$qnv                                                        ; 0x0f5c st3@ (7,0xda3) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                 ; 0x0f61

SEG49C  ENDS
        END
