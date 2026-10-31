; O41_0000.ASM - MAIN16.DLL ord-41 cell [0x0000,0x0106) (262 B of 5595; seg 41 gid 0x1140, fn [0x0000,0x0015) + run [0x0015,0x0039) + fns [0x0039,0x0092)/[0x0092,0x00dd) + run [0x00dd,0x0106)).
; Segment md5 e0f850b1988be2ea0e1375c36cf59af1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x4, st2+add x1, st3 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG41C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG41C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0000 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op41_0039$qnv@0x0039


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op5_07e8$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR

SEG41C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG41C

        PUBLIC  @Op41_0039$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0000 | st2@ (57,0x2958) park @0x0001
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x000c st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h; 0x0011 | st3@ (40,0x2648) park @0x0015
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h; 0x001f
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 015h, 000h           ; 0x002d
@Op41_0039$qnv:
        DB 0b8h, 0ffh                                                                       ; 0x0039 | st2@ (57,0x2958) park @0x003a
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                        ; 0x003b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0045 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x004a
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0058 | st2@ (40,0x26b3) park @0x0062
        DB 007h, 0bbh, 026h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0066
        CALL   FAR PTR @Op5_07e8$qnv                                                         ; 0x0071 st3@ (5,0x7e8) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0076
        DB 006h                                                                              ; 0x0084
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0085 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x008a | st2@ (57,0x2958) park @0x0093
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                          ; 0x0098
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x009f st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x00a4
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x00b2
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x00b8 st3@ (5,0xb5b) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h; 0x00bd
        DB 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh; 0x00cb
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x00d9 | st2@ (57,0x2958) park @0x00de
        DB 033h, 0c0h                                                                        ; 0x00e7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x00e9 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x00ee
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x00fa st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh                                          ; 0x00ff

SEG41C  ENDS
        END
