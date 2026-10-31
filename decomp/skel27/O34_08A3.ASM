; O34_08A3.ASM - MAIN16.DLL ord-34 cell [0x08a3,0x0acd) (554 B of 7659; seg 34 gid 0x1108, fn [0x08a3,0x0917) + fn [0x0917,0x0964) + fn [0x0964,0x0995) + fn [0x0995,0x09d9) + fn [0x09d9,0x0a18) + fn [0x0a60,0x0acd) + run [0x0a18,0x0a60) - BYTE at the odd seam).
; Segment md5 c0cfcdfd1814d7f22e10398efc2b0c8f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 24: st2 x7, st3 x13, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG34C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG34C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x08a3 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op34_0964$qnv@0x0964


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op2_0e2f$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG34C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG34C

        PUBLIC  @Op34_0964$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 018h, 000h      ; 0x08a3 | st2@ (57,0x2396) park @0x08a4
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x08b0 st3@ (1,0x4106) EMITTED
        DB 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h, 0eah, 066h, 089h, 046h, 0e6h; 0x08b5
        DB 066h, 0b8h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 089h, 046h, 0f2h, 066h, 089h, 046h, 0eeh; 0x08c3
        DB 066h, 0c7h, 046h, 0f6h, 0f0h, 0d8h, 0ffh, 0ffh, 066h, 0c7h, 046h, 0fah, 0f0h, 0d8h; 0x08d1
        DB 0ffh, 0ffh, 066h, 00fh, 0bfh, 046h, 00ah, 066h, 089h, 046h, 0eeh, 066h, 00fh, 0bfh; 0x08df
        DB 046h, 00ch, 066h, 089h, 046h, 0f2h, 016h, 08dh, 046h, 0e6h, 050h, 06ah, 001h, 066h; 0x08ed
        DB 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01bh, 026h, 0ffh, 077h, 019h      ; 0x08fb
        CALL   FAR PTR @Op2_0e2f$qnv                                                         ; 0x0908 st3@ (2,0xe2f) EMITTED
        DB 083h, 0c4h, 00eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x090d | st2@ (57,0x2396) park @0x0918
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h                              ; 0x091b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0924 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 016h, 08dh, 046h, 0dch, 050h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ch; 0x0929
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 068h, 001h, 083h, 0c4h, 006h, 08dh, 076h; 0x0937
        DB 0dch, 08ch, 0d0h, 0c4h, 07eh, 006h, 01eh, 08eh, 0d8h, 0fch, 0b9h, 011h, 000h, 0f3h; 0x0945
        DB 0a5h, 01fh, 08bh, 056h, 008h, 08bh, 046h, 006h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh; 0x0953
        DB 05dh, 04dh, 0cbh                                                                 ; 0x0961
@Op34_0964$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h                 ; 0x0964 | st2@ (57,0x2396) park @0x0965
        DB 0c0h                                                                              ; 0x096f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0970 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh; 0x0975
        DB 077h, 00ch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 050h, 001h, 083h, 0c4h, 008h; 0x0983
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x0991 | st2@ (57,0x2396) park @0x0996
        DB 0b8h, 022h, 000h                                                                  ; 0x099f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x09a2 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0dch, 050h, 0c4h, 01eh, 00ch; 0x09a7
        DB 04fh, 026h, 0ffh, 09fh, 038h, 001h, 083h, 0c4h, 008h, 06ah, 004h, 016h, 08dh, 046h; 0x09b5
        DB 0dch, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 095h, 0ffh, 083h, 0c4h; 0x09c3
        DB 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x09d1 | st2@ (57,0x2396) park @0x09da
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h                                          ; 0x09df
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x09e6 st3@ (1,0x4106) EMITTED
        DB 08bh, 046h, 00ah, 089h, 046h, 0dch, 08bh, 046h, 00ch, 089h, 046h, 0deh, 08bh, 046h; 0x09eb
        DB 00eh, 089h, 046h, 0e0h, 06ah, 001h, 016h, 08dh, 046h, 0dch, 050h, 0ffh, 076h, 008h; 0x09f9
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 056h, 0ffh, 083h, 0c4h, 00ah, 08dh, 066h, 0feh, 01fh; 0x0a07
        DB 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h; 0x0a15 | st3@ (4,0x2908) park @0x0a18
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h; 0x0a23 | st3@ (4,0x294a) park @0x0a26
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h; 0x0a31 | st3@ (4,0x294a) park @0x0a34
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h; 0x0a3f
        DB 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h; 0x0a4d | st5@ (34,0x0a18) park @0x0a4e; st5@ (34,0x0a26) park @0x0a56
        DB 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x0a5b | st2@ (57,0x2396) park @0x0a61; st5@ (34,0x0a34) park @0x0a5e
        DB 0d8h, 0b8h, 036h, 000h                                                            ; 0x0a69 | st5@ (34,0x0a42) park @0x0a76; st2@ (34,0x0000) park @0x0a73
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a6d st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0a72 | st5@ (34,0x0a42) park @0x0a76; st2@ (34,0x0000) park @0x0a73
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0a78 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 066h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h, 09ah; 0x0a7d
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ch; 0x0a8b | st3@ (34,0x0e42) park @0x0a8b
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 078h, 001h, 083h, 0c4h, 002h, 089h, 056h; 0x0a99
        DB 0ceh, 089h, 046h, 0cch, 066h, 0ffh, 076h, 0cch, 016h, 08dh, 046h, 0eeh, 050h, 09ah; 0x0aa7
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h; 0x0ab5 | st3@ (34,0x13e5) park @0x0ab5
        DB 0c8h, 066h, 0ffh, 076h, 0cch, 0ffh, 076h, 0cah, 0ffh, 076h                        ; 0x0ac3

SEG34C  ENDS
        END
