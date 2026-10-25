; O38_068F.ASM - MAIN16.DLL ord-38 cell [0x068f,0x088f) (512 B of 6947; seg 38 gid 0x1128, fn [0x06cb,0x074e) + fn [0x0772,0x088f) + head run [0x068f,0x06cb) + run [0x074e,0x0772) - BYTE at the odd seam).
; Segment md5 ff3d367806f36c7f49224855847bdc6c. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x4, st2+add x1, st3 x17, st5 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG38C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x068f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op5_095b$qnv:FAR
        EXTRN   @Op25_1819$qnv:FAR

SEG38C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG38C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x068f | st3@ (4,0x294a) park @0x0699; st3@ (4,0x2908) park @0x068f
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x069d | st3@ (4,0x294a) park @0x06a7
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x06ab
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x06b9 | st5@ (38,0x068f) park @0x06c1
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x06c7 | st2@ (57,0x28ee) park @0x06cc; st5@ (38,0x06a7) park @0x06c9
        DB 0b8h, 02eh, 000h                                                                  ; 0x06d5 | st5@ (38,0x06b5) park @0x06e1; st2@ (38,0x04f2) park @0x06de
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x06d8 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x06dd | st5@ (38,0x06b5) park @0x06e1; st2@ (38,0x04f2) park @0x06de
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x06e3 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x06e8
        DB 0eeh, 050h                                                                        ; 0x06f6
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x06f8 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x06fd
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x070b
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0719
        DB 0eeh, 050h                                                                        ; 0x0727
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0729 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x072e
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x073c
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x074a
        DD     FAR PTR @Op25_1819$qnv                                                       ; 0x074e st3@ (25,0x1819) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0752
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0760
        DB 007h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x076e | st2@ (57,0x28ee) park @0x0773; st5@ (38,0x074e) park @0x0770
        DB 0b8h, 02ah, 000h                                                                 ; 0x077c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x077f st3@ (1,0x4106) EMITTED
        DB 056h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                          ; 0x0784 | st5@ (38,0x075c) park @0x0789; st2@ (38,0x04f2) park @0x0786
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x078b st3@ (55,0x0) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 016h                              ; 0x0790
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0799 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0c7h; 0x079e
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x07ac | st3@ (29,0x18d0) park @0x07b4
        DB 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 040h; 0x07ba | st2@ (38,0x0a38) park @0x07c2
        DB 00ah, 08bh, 046h, 006h, 005h, 006h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh; 0x07c8 | st3@ (38,0x0da1) park @0x07d4
        DB 000h, 000h, 083h, 0c4h, 004h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h; 0x07d6 | st3@ (38,0x1552) park @0x07dc
        DB 089h, 047h, 004h, 033h, 0f6h, 0ebh, 07eh, 06ah, 040h                              ; 0x07e4
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x07ed st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 021h, 0c7h; 0x07f2
        DB 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h; 0x0800 | st3@ (38,0x120c) park @0x080b
        DB 000h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 013h, 0c7h, 046h, 0e8h; 0x080e
        DB 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0dah, 089h; 0x081c
        DB 046h, 0d8h, 06ah, 000h, 066h, 068h, 073h, 06eh, 064h, 046h, 056h, 0ffh, 076h, 0dah; 0x082a
        DB 0ffh, 076h, 0d8h, 0c4h, 05eh, 0d8h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h; 0x0838
        DB 0c4h, 00ch, 066h, 08bh, 046h, 0d8h, 066h, 089h, 046h, 0d4h, 0ffh, 076h, 0d6h, 0ffh; 0x0846
        DB 076h, 0d4h, 08bh, 046h, 006h, 005h, 006h, 000h, 0ffh, 076h, 008h, 050h            ; 0x0854
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x0860 st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 046h, 0c4h, 05eh, 006h, 026h, 039h, 077h, 004h, 00fh, 08fh, 077h; 0x0865
        DB 0ffh, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h; 0x0873
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x0881

SEG38C  ENDS
        END
