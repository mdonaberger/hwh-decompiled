; O18_1E06.ASM - MAIN16.DLL ord-18 cell [0x1e06,0x1f1a) (276 B of 7962; seg 18 gid 0x1088, the 4-fn chain [0x1e06..0x1eb6) (1e06/1e24/1e42/1e60) + the 100-B tail run [0x1eb6,0x1f1a)).
; Segment md5 e4133980c8da009cce8bf5fd64226851. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 17: st2 x4, st3 x13; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG18C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG18C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1e06 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=1, data=1, record-demand asserted):
;   @Op18_1e42$qnv@0x1e42, @Op18_1ece$qnv@0x1ece


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op18_1bde$qnv:FAR
        EXTRN   @Op18_1c5f$qnv:FAR
        EXTRN   @Op18_1d33$qnv:FAR
        EXTRN   @Op18_1d48$qnv:FAR
        EXTRN   @Op7_1036$qnv:FAR

SEG18C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG18C

        PUBLIC  @Op18_1e42$qnv, @Op18_1ece$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x1e06 | st2@ (57,0x127c) park @0x1e07
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1e12 st3@ (1,0x4106) EMITTED
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 005h, 00eh, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h; 0x1e17
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x1e25 | st2@ (57,0x127c) park @0x1e25
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1e30 st3@ (1,0x4106) EMITTED
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 005h, 01eh, 000h, 01fh, 05dh, 04dh, 0cbh     ; 0x1e35
@Op18_1e42$qnv:
        DB 0b8h                                                                             ; 0x1e42
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x1e43 | st2@ (57,0x127c) park @0x1e43
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1e4e st3@ (1,0x4106) EMITTED
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 005h, 02eh, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h; 0x1e53
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h            ; 0x1e61 | st2@ (57,0x127c) park @0x1e61
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1e6d st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 033h, 0ffh, 00eh, 0e8h, 015h, 0ffh, 089h, 046h, 0fch, 0beh, 001h, 000h; 0x1e72
        DB 0ebh, 024h, 056h, 00eh, 0e8h, 0dch, 0feh, 083h, 0c4h, 002h, 089h, 056h, 0fah, 089h; 0x1e80
        DB 046h, 0f8h, 0c4h, 05eh, 0f8h, 026h, 08bh, 047h, 040h, 03bh, 046h, 006h, 075h, 009h; 0x1e8e
        DB 0c4h, 05eh, 0f8h, 026h, 08bh, 07fh, 008h, 0ebh, 006h, 046h, 03bh, 076h, 0fch, 07eh; 0x1e9c
        DB 0d7h, 08bh, 0c7h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh           ; 0x1eaa
; MINTS TQ2Ledger16 (readout 027): @Op18_1eb6$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op18_1eb6$qnv
@Op18_1eb6$qnv:
        DD     FAR PTR @Op18_1ece$qnv                                                       ; 0x1eb6 st3@ (18,0x1ece) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x1eba
        DD     FAR PTR @Op18_1bde$qnv                                                       ; 0x1ebe st3@ (18,0x1bde) EMITTED
        DD     FAR PTR @Op18_1c5f$qnv                                                       ; 0x1ec2 st3@ (18,0x1c5f) EMITTED
        DD     FAR PTR @Op18_1d33$qnv                                                       ; 0x1ec6 st3@ (18,0x1d33) EMITTED
        DD     FAR PTR @Op18_1d48$qnv                                                       ; 0x1eca st3@ (18,0x1d48) EMITTED
@Op18_1ece$qnv:
        DB 042h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ch, 000h, 038h, 000h; 0x1ece
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 00fh, 000h; 0x1edc
        DB 00fh, 000h                                                                       ; 0x1eea
        DD     FAR PTR @Op18_1bde$qnv                                                       ; 0x1eec st3@ (18,0x1bde) EMITTED
        DB 005h, 000h, 03ch, 000h, 048h, 06fh, 062h, 062h, 079h, 000h                       ; 0x1ef0
        DD     FAR PTR @Op7_1036$qnv                                                        ; 0x1efa st3@ (7,0x1036) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1efe | st3@ (4,0x2908) park @0x1f0a
        DB 000h, 000h, 01eh, 000h, 0ffh, 0ffh, 000h, 000h, 02eh, 000h, 000h, 000h, 000h, 000h; 0x1f0c | st3@ (4,0x2908) park @0x1f10

SEG18C  ENDS
        END
