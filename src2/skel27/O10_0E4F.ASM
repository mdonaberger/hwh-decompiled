; O10_0E4F.ASM - MAIN16.DLL ord-10 cell [0x0e4f,0x115f) (784 B of 5666; seg 10 gid 0x1048, the 7-fn chain [0x0e4f..0x115f) (784 B, zero runs)).
; Segment md5 56a9c9d3bca5e6f91792603be698a177. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x7, st3 x11; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG10C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG10C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0e4f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.

        .286

        EXTRN   @Op1_0f52$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR

SEG10C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG10C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0e4f | st2@ (57,0x05ea) park @0x0e50
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e5b st3@ (1,0x4106) EMITTED
        DB 0b2h, 000h, 08ah, 046h, 006h, 098h, 03dh, 03ah, 000h, 074h, 01fh, 07fh, 011h, 03dh; 0x0e60
        DB 021h, 000h, 074h, 018h, 03dh, 02ch, 000h, 074h, 013h, 03dh, 02eh, 000h, 074h, 00eh; 0x0e6e
        DB 0ebh, 010h, 03dh, 03bh, 000h, 074h, 007h, 03dh, 03fh, 000h, 074h, 002h, 0ebh, 004h; 0x0e7c
        DB 0b2h, 001h, 0ebh, 004h, 0b2h, 000h, 0ebh, 000h, 08ah, 0c2h, 01fh, 05dh, 04dh, 0cbh; 0x0e8a
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0e98 | st2@ (57,0x05ea) park @0x0e99
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ea4 st3@ (1,0x4106) EMITTED
        DB 0b2h, 000h, 08ah, 046h, 006h, 098h, 03dh, 00ah, 000h, 074h, 00ch, 03dh, 00dh, 000h; 0x0ea9
        DB 074h, 007h, 03dh, 020h, 000h, 074h, 002h, 0ebh, 004h, 0b2h, 001h, 0ebh, 004h, 0b2h; 0x0eb7
        DB 000h, 0ebh, 000h, 08ah, 0c2h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h; 0x0ec5 | st2@ (57,0x05ea) park @0x0ecf
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h                                    ; 0x0ed3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0edb st3@ (1,0x4106) EMITTED
        DB 056h, 0c6h, 046h, 0fdh, 001h, 0c6h, 046h, 0fch, 000h, 033h, 0f6h, 0ebh, 050h, 080h; 0x0ee0
        DB 07eh, 0fdh, 000h, 074h, 019h, 0c4h, 05eh, 006h, 003h, 0deh, 026h, 08ah, 007h, 050h; 0x0eee
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 003h, 0deh, 026h; 0x0efc | st3@ (10,0x1294) park @0x0efd
        DB 088h, 007h, 00bh, 0f6h, 07eh, 00ch, 0c4h, 05eh, 006h, 026h, 08ah, 040h, 0ffh, 088h; 0x0f0a
        DB 046h, 0fch, 0ebh, 004h, 0c6h, 046h, 0fch, 000h, 08ah, 046h, 0fdh, 050h, 08ah, 046h; 0x0f18
        DB 0fch, 050h, 0c4h, 05eh, 006h, 003h, 0deh, 026h, 08ah, 007h, 050h, 09ah, 0ffh, 0ffh; 0x0f26 | st3@ (10,0x108f) park @0x0f32
        DB 000h, 000h, 083h, 0c4h, 006h, 088h, 046h, 0fdh, 046h, 0c4h, 05eh, 006h, 003h, 0deh; 0x0f34
        DB 026h, 080h, 03fh, 000h, 075h, 0a5h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x0f42
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h      ; 0x0f50 | st2@ (57,0x05ea) park @0x0f51
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f5d st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0c6h, 046h, 0fdh, 001h, 0c7h, 046h, 0fah, 000h, 000h, 0ebh, 05ah, 0c4h; 0x0f62
        DB 05eh, 006h, 003h, 05eh, 0fah, 026h, 08ah, 007h, 050h, 00eh, 0e8h, 0d2h, 0feh, 083h; 0x0f70
        DB 0c4h, 002h, 00ah, 0c0h, 074h, 042h, 0bfh, 001h, 000h, 0ebh, 025h, 08bh, 046h, 0fah; 0x0f7e
        DB 02bh, 0c7h, 08bh, 0f0h, 0ebh, 010h, 0c4h, 05eh, 006h, 026h, 08ah, 040h, 001h, 0c4h; 0x0f8c
        DB 05eh, 006h, 003h, 0deh, 026h, 088h, 007h, 046h, 0c4h, 05eh, 006h, 003h, 0deh, 026h; 0x0f9a
        DB 080h, 03fh, 000h, 075h, 0e5h, 047h, 03bh, 07eh, 0fah, 07fh, 013h, 08bh, 046h, 0fah; 0x0fa8
        DB 02bh, 0c7h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08ah, 007h, 098h, 03dh, 020h, 000h; 0x0fb6
        DB 074h, 0c3h, 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 003h, 05eh, 0fah, 026h, 080h, 03fh; 0x0fc4
        DB 000h, 075h, 09ah, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh; 0x0fd2 | st2@ (57,0x05ea) park @0x0fdf
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h                  ; 0x0fe0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0feb st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0c7h, 046h, 0fch, 000h, 000h, 033h, 0ffh, 0ebh, 07eh, 00bh, 0ffh, 074h; 0x0ff0
        DB 00dh, 0c4h, 05eh, 006h, 026h, 08ah, 041h, 0ffh, 098h, 03dh, 020h, 000h, 075h, 06ch; 0x0ffe
        DB 0c4h, 05eh, 006h, 026h, 08ah, 041h, 0ffh, 098h, 03dh, 061h, 000h, 074h, 00dh, 0c4h; 0x100c
        DB 05eh, 006h, 026h, 08ah, 041h, 0ffh, 098h, 03dh, 041h, 000h, 075h, 052h, 0c4h, 05eh; 0x101a
        DB 006h, 026h, 08ah, 041h, 001h, 098h, 03dh, 020h, 000h, 075h, 045h, 0c4h, 05eh, 006h; 0x1028
        DB 026h, 08ah, 041h, 002h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 00ah; 0x1036 | st3@ (10,0x10fc) park @0x103c
        DB 0c0h, 074h, 031h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x1044
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x104d st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f0h, 0ebh, 010h, 0c4h, 05eh, 006h, 003h, 0deh, 026h, 08ah; 0x1052
        DB 007h, 0c4h, 05eh, 006h, 026h, 088h, 040h, 001h, 04eh, 03bh, 0f7h, 07ch, 0ech, 0c4h; 0x1060
        DB 05eh, 006h, 026h, 0c6h, 041h, 001h, 06eh, 0ffh, 046h, 0fch, 047h, 0c4h, 05eh, 006h; 0x106e
        DB 003h, 0dfh, 026h, 080h, 03fh, 000h, 00fh, 085h, 075h, 0ffh, 05fh, 05eh, 08dh, 066h; 0x107c
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x108a | st2@ (57,0x05ea) park @0x1090
        DB 0d8h, 033h, 0c0h                                                                  ; 0x1098
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x109b st3@ (1,0x4106) EMITTED
        DB 0b2h, 001h, 08ah, 046h, 006h, 098h, 03dh, 022h, 000h, 074h, 042h, 07fh, 01ah, 03dh; 0x10a0
        DB 020h, 000h, 074h, 03bh, 07fh, 00ch, 03dh, 0d2h, 0ffh, 074h, 034h, 03dh, 0d3h, 0ffh; 0x10ae
        DB 074h, 02fh, 0ebh, 032h, 03dh, 021h, 000h, 074h, 024h, 0ebh, 02bh, 03dh, 02eh, 000h; 0x10bc
        DB 074h, 00ch, 03dh, 03ah, 000h, 074h, 018h, 03dh, 03fh, 000h, 074h, 013h, 0ebh, 01ah; 0x10ca
        DB 08ah, 046h, 008h, 098h, 03dh, 02eh, 000h, 075h, 004h, 0b2h, 000h, 0ebh, 002h, 0b2h; 0x10d8
        DB 001h, 0ebh, 00dh, 0b2h, 001h, 0ebh, 009h, 08ah, 056h, 00ah, 0ebh, 004h, 0b2h, 000h; 0x10e6
        DB 0ebh, 000h, 08ah, 0c2h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x10f4 | st2@ (57,0x05ea) park @0x10fd
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x1102
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1108 st3@ (1,0x4106) EMITTED
        DB 08ah, 046h, 006h, 098h, 03dh, 061h, 000h, 074h, 03bh, 07fh, 01fh, 03dh, 049h, 000h; 0x110d
        DB 074h, 034h, 07fh, 00ch, 03dh, 041h, 000h, 074h, 02dh, 03dh, 045h, 000h, 074h, 028h; 0x111b
        DB 0ebh, 02ah, 03dh, 04fh, 000h, 074h, 021h, 03dh, 055h, 000h, 074h, 01ch, 0ebh, 01eh; 0x1129
        DB 03dh, 06fh, 000h, 074h, 015h, 07fh, 00ch, 03dh, 065h, 000h, 074h, 00eh, 03dh, 069h; 0x1137
        DB 000h, 074h, 009h, 0ebh, 00bh, 03dh, 075h, 000h, 074h, 002h, 0ebh, 004h, 0b2h, 001h; 0x1145
        DB 0ebh, 004h, 0b2h, 000h, 0ebh, 000h, 08ah, 0c2h, 01fh, 05dh, 04dh, 0cbh            ; 0x1153

SEG10C  ENDS
        END
