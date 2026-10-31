; O45_05E8.ASM - MAIN16.DLL ord-45 cell [0x05e8,0x080f) (551 B of 6788; seg 45 gid 0x1160, the 551-B run [0x05e8,0x080f)).
; Segment md5 0fd5d0b936a6d5a409c951390d4a2cfa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 15: st3 x15; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG45C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG45C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x05e8 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.

        .286

        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op29_1963$qnv:FAR

SEG45C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG45C

        DB 000h, 000h, 06ah, 003h, 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x05e8
        DB 0deh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x05f6 | st3@ (42,0x0d8b) park @0x05ff
        DB 0c4h, 010h, 089h, 056h, 0d4h, 089h, 046h, 0d2h, 06ah, 00fh, 056h, 0ffh, 076h, 00ch; 0x0604
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0dah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x0612
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 089h, 056h, 0d0h, 089h, 046h, 0ceh; 0x0620 | st3@ (42,0x0d8b) park @0x0621
        DB 06ah, 010h, 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0d6h, 050h; 0x062e
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h; 0x063c | st3@ (42,0x0d8b) park @0x0643
        DB 089h, 056h, 0cch, 089h, 046h, 0cah, 066h, 083h, 07eh, 0d2h, 000h, 075h, 00eh, 066h; 0x064a
        DB 083h, 07eh, 0ceh, 000h, 075h, 007h, 066h, 083h, 07eh, 0cah, 000h, 074h, 04ah, 066h; 0x0658
        DB 08bh, 046h, 0deh, 066h, 03bh, 046h, 0dah, 07eh, 012h, 066h, 08bh, 046h, 0d2h, 066h; 0x0666
        DB 089h, 046h, 0f6h, 066h, 08bh, 046h, 0deh, 066h, 089h, 046h, 0fah, 0ebh, 02ch, 066h; 0x0674
        DB 08bh, 046h, 0dah, 066h, 03bh, 046h, 0d6h, 07eh, 012h, 066h, 08bh, 046h, 0ceh, 066h; 0x0682
        DB 089h, 046h, 0f6h, 066h, 08bh, 046h, 0dah, 066h, 089h, 046h, 0fah, 0ebh, 010h, 066h; 0x0690
        DB 08bh, 046h, 0cah, 066h, 089h, 046h, 0f6h, 066h, 08bh, 046h, 0d6h, 066h, 089h, 046h; 0x069e
        DB 0fah, 0ebh, 010h, 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h; 0x06ac
        DB 0fah, 0ffh, 0ffh, 0ffh, 0ffh, 0ebh, 021h, 057h, 056h, 0ffh, 076h, 00ch, 0ffh, 076h; 0x06ba
        DB 00ah, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh; 0x06c8 | st3@ (42,0x0d8b) park @0x06d5
        DB 0ffh, 000h, 000h, 083h, 0c4h, 010h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 08bh, 0dfh; 0x06d6
        DB 083h, 0ebh, 002h, 083h, 0fbh, 011h, 00fh, 087h, 0e6h, 000h, 003h, 0dbh, 02eh, 0ffh; 0x06e4
        DB 0a7h, 0ebh, 007h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h; 0x06f2
        DB 0f2h, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h                  ; 0x0700
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x070b st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0e9h; 0x0710 | st3@ (12,0x0942) park @0x0716
        DB 0c2h, 000h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0eeh, 066h, 0ffh, 076h, 0eeh; 0x071e
        DB 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h                        ; 0x072c
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0736 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0e9h; 0x073b | st3@ (12,0x09b8) park @0x0741
        DB 097h, 000h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0eah, 066h, 0ffh, 076h, 0eah; 0x0749
        DB 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h                        ; 0x0757
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0761 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 04ah, 026h, 0ffh; 0x0766
        DB 077h, 048h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ebh, 062h, 066h, 00fh; 0x0774 | st3@ (35,0x1536) park @0x0777
        DB 0bfh, 0c6h, 066h, 089h, 046h, 0e6h, 066h, 0ffh, 076h, 0e6h, 08bh, 046h, 006h, 005h; 0x0782
        DB 008h, 000h, 0ffh, 076h, 008h, 050h                                                ; 0x0790
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0796 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ebh; 0x079b | st3@ (12,0x0b78) park @0x07a1
        DB 038h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0e2h, 066h, 0ffh, 076h, 0e2h, 08bh; 0x07a9
        DB 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h                              ; 0x07b7
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x07c0 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ebh; 0x07c5 | st3@ (12,0x091f) park @0x07cb
        DB 00eh, 01eh, 068h, 03ah, 02ch                                                      ; 0x07d3
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x07d8 st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x07dd
        DB 0f5h, 006h, 04bh, 007h, 020h, 007h, 0d4h, 007h, 0d4h, 007h, 0d4h, 007h, 0d4h, 007h; 0x07eb
        DB 0d4h, 007h, 0d4h, 007h, 0d4h, 007h, 0d4h, 007h, 0d4h, 007h, 080h, 007h, 04bh, 007h; 0x07f9
        DB 04bh, 007h, 0d4h, 007h, 0d4h, 007h, 0aah, 007h                                    ; 0x0807

SEG45C  ENDS
        END
