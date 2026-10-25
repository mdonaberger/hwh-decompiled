; O54_0A20.ASM - MAIN16.DLL ord-54 cell [0x0a20,0x0ccf) (687 B of 3953; seg 54 gid 0x11a8, fns 14-24 (the 11-fn mid-band)).
; Segment md5 cbe3357550aa33e9e0d55de1fbb574c9. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 37: st2 x12, st2+add x1, st3 x23, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG54C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG54C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0a20 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op54_0aa4$qnv@0x0aa4


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op13_0563$qnv:FAR
        EXTRN   @Op34_043f$qnv:FAR

SEG54C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG54C

        PUBLIC  @Op54_0aa4$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0a20 | st2@ (57,0x3cfc) park @0x0a21
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a2c st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h, 006h; 0x0a31
        DB 005h, 072h, 000h, 0ffh, 076h, 008h, 050h                                         ; 0x0a3f
        CALL   FAR PTR @Op34_043f$qnv                                                       ; 0x0a46 st3@ (34,0x43f) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh; 0x0a4b
        DB 0e8h, 00ah, 000h, 083h, 0c4h, 006h, 0b8h, 001h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h; 0x0a59
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h           ; 0x0a67 | st2@ (57,0x3cfc) park @0x0a67
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a73 st3@ (1,0x4106) EMITTED
        DB 08bh, 046h, 00ah, 089h, 046h, 0fch, 0ffh, 076h, 0fch, 068h, 000h, 000h, 068h, 0ffh; 0x0a78 | st5@ (12,0x1dab) park @0x0a85; st2@ (12,0x1dab) park @0x0a82
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h, 0c4h, 01eh; 0x0a86
        DB 00ch, 04fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh; 0x0a94
        DB 04dh, 0cbh                                                                       ; 0x0aa2
@Op54_0aa4$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0aa4 | st2@ (57,0x3cfc) park @0x0aa5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ab0 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0ab5 | st2@ (57,0x3cfc) park @0x0aba
        DB 033h, 0c0h                                                                        ; 0x0ac3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ac5 st3@ (1,0x4106) EMITTED
        DB 080h, 07eh, 00ah, 000h, 075h, 02ah, 01eh, 068h, 003h, 03dh, 08bh, 046h, 006h, 005h; 0x0aca
        DB 072h, 000h, 0ffh, 076h, 008h, 050h                                               ; 0x0ad8
        CALL   FAR PTR @Op34_043f$qnv                                                       ; 0x0ade st3@ (34,0x43f) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 000h, 08bh, 046h, 006h, 005h, 09ah, 000h, 0ffh, 076h, 008h; 0x0ae3
        DB 050h                                                                             ; 0x0af1
        CALL   FAR PTR @Op13_0563$qnv                                                       ; 0x0af2 st3@ (13,0x563) EMITTED
        DB 083h, 0c4h, 006h, 0ffh, 076h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h; 0x0af7
        DB 05fh, 0ffh, 083h, 0c4h, 006h, 0b8h, 001h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh; 0x0b05 | st2@ (57,0x3cfc) park @0x0b12
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                       ; 0x0b13
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b1d st3@ (1,0x4106) EMITTED
        DB 0ffh, 036h, 092h, 050h, 0ffh, 036h, 090h, 050h, 090h, 00eh, 0e8h, 007h, 000h, 083h; 0x0b22
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x0b30 | st2@ (57,0x3cfc) park @0x0b37
        DB 08eh, 0d8h, 033h, 0c0h                                                            ; 0x0b3e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b42 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh; 0x0b47 | st3@ (44,0x2a1c) park @0x0b53
        DB 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 017h, 0c4h, 05eh, 006h, 026h, 0ffh; 0x0b55
        DB 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h; 0x0b63 | st3@ (44,0x2072) park @0x0b6a
        DB 06ah, 000h, 0ebh, 015h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h; 0x0b71
        DB 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 06ah, 001h, 08bh, 046h, 006h; 0x0b7f | st3@ (44,0x0de6) park @0x0b81
        DB 005h, 09ah, 000h, 0ffh, 076h, 008h, 050h                                         ; 0x0b8d
        CALL   FAR PTR @Op13_0563$qnv                                                       ; 0x0b94 st3@ (13,0x563) EMITTED
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0b99 | st2@ (57,0x3cfc) park @0x0ba1
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                     ; 0x0ba7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0bac st3@ (1,0x4106) EMITTED
        DB 0ffh, 036h, 092h, 050h, 0ffh, 036h, 090h, 050h, 090h, 00eh, 0e8h, 007h, 000h, 083h; 0x0bb1
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x0bbf | st2@ (57,0x3cfc) park @0x0bc6
        DB 08eh, 0d8h, 0b8h, 004h, 000h                                                      ; 0x0bcd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0bd2 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0fah, 0c4h, 05eh; 0x0bd7
        DB 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x0be5 | st3@ (44,0x2046) park @0x0bef
        DB 083h, 0c4h, 004h, 06ah, 002h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh; 0x0bf3 | st3@ (50,0x0e6e) park @0x0bff
        DB 000h, 000h, 083h, 0c4h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh; 0x0c01 | st2@ (57,0x3cfc) park @0x0c0e
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                        ; 0x0c0f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c19 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h, 0c4h, 01eh, 00ch; 0x0c1e
        DB 04fh, 026h, 0ffh, 05fh, 070h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh; 0x0c2c | st2@ (57,0x3cfc) park @0x0c39
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                        ; 0x0c3a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c44 st3@ (1,0x4106) EMITTED
        DB 083h, 07eh, 00ah, 003h, 074h, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h; 0x0c49
        DB 05fh, 0fbh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h; 0x0c57 | st2@ (57,0x3cfc) park @0x0c61
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                          ; 0x0c65
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c6c st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x0c71 | st3@ (48,0x1d80) park @0x0c7b
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h, 003h, 075h, 00dh, 0ffh; 0x0c7f
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c7h, 0fbh, 083h, 0c4h, 004h, 01fh, 05dh; 0x0c8d
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h; 0x0c9b | st2@ (57,0x3cfc) park @0x0c9e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ca9 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h, 006h; 0x0cae
        DB 005h, 072h, 000h, 0ffh, 076h, 008h, 050h                                         ; 0x0cbc
        CALL   FAR PTR @Op34_043f$qnv                                                       ; 0x0cc3 st3@ (34,0x43f) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x0cc8

SEG54C  ENDS
        END
