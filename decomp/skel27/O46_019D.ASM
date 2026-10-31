; O46_019D.ASM - MAIN16.DLL ord-46 cell [0x019d,0x03b0) (531 B of 3371; seg 46 gid 0x1168, run [0x019d,0x01d9) + fns 2-4 (fn2 = the shared [0x01d9,0x025c) twin start)).
; Segment md5 813aa914f98f79b2db281aedc46130de. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 28: st2 x4, st2+add x4, st3 x17, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG46C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG46C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x019d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op46_0334$qnv@0x0334


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op21_1884$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR

SEG46C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG46C

        PUBLIC  @Op46_0334$qnv

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x019d | st3@ (4,0x294a) park @0x01a7; st3@ (4,0x2908) park @0x019d
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x01ab | st3@ (4,0x294a) park @0x01b5
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x01b9
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x01c7 | st5@ (46,0x019d) park @0x01cf
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x01d5 | st2@ (57,0x2c66) park @0x01da; st5@ (46,0x01b5) park @0x01d7
        DB 0b8h, 02eh, 000h                                                                  ; 0x01e3 | st5@ (46,0x01c3) park @0x01ef; st2@ (46,0x0000) park @0x01ec
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x01e6 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x01eb | st5@ (46,0x01c3) park @0x01ef; st2@ (46,0x0000) park @0x01ec
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x01f1 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x01f6
        DB 0eeh, 050h                                                                        ; 0x0204
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0206 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x020b
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0219
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0227
        DB 0eeh, 050h                                                                        ; 0x0235
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0237 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x023c
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x024a
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0258 | st2@ (57,0x2c66) park @0x025d
        DB 0b8h, 008h, 000h                                                                  ; 0x0266
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0269 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 056h                              ; 0x026e
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0277 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 096h; 0x027c
        DB 000h, 090h, 00eh, 0e8h, 07bh, 004h, 066h, 098h, 066h, 050h, 06ah, 005h, 0ffh, 076h; 0x028a
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x0298
        CALL   FAR PTR @Op21_1884$qnv                                                        ; 0x029c st3@ (21,0x1884) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x02a1 | st2@ (46,0x088c) park @0x02ab
        DB 007h, 094h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x02af | st2@ (46,0x088c) park @0x02b9
        DB 047h, 018h, 0f0h, 008h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 046h, 000h, 0ffh; 0x02bd
        DB 076h, 008h, 050h                                                                  ; 0x02cb
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x02ce st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 044h, 0c4h; 0x02d3
        DB 05eh, 006h, 026h, 0ffh, 077h, 044h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h; 0x02e1 | st3@ (46,0x0cb3) park @0x02e8
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh, 046h, 0fch, 08bh, 056h, 0fah, 083h, 0c2h; 0x02ef
        DB 00eh, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 00ah; 0x02fd
        DB 026h, 0ffh, 077h, 008h, 08bh, 046h, 006h, 005h, 046h, 000h, 0ffh, 076h, 008h, 050h; 0x030b
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x0319 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x031e
        DB 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x032c
@Op46_0334$qnv:
        DB 0b8h                                                                             ; 0x0334
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x0335 | st2@ (57,0x2c66) park @0x0335
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0340 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0345
        DB 000h, 074h, 055h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0353 | st2@ (46,0x088c) park @0x035d
        DB 007h, 094h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x0361 | st2@ (46,0x088c) park @0x036b
        DB 047h, 018h, 0f0h, 008h, 06ah, 002h, 08bh, 046h, 006h, 005h, 046h, 000h, 0ffh, 076h; 0x036f
        DB 008h, 050h                                                                        ; 0x037d
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x037f st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x0384 | st3@ (21,0x18fa) park @0x0390
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x0392
        DB 0ffh, 076h, 006h                                                                  ; 0x03a0
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x03a3 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x03a8

SEG46C  ENDS
        END
