; O20_1170.ASM - MAIN16.DLL ord-20 cell [0x1170,0x12c9) (345 B of 7893; seg 20 gid 0x1098, fn [0x1170,0x1229) + run [0x1229,0x12c9)).
; Segment md5 2572cb20e4eecb9a41a88fbb48292181. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 22: st2 x1, st3 x20, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG20C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG20C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1170 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=0, data=1, record-demand asserted):
;   @Op20_1229$qnv@0x1229


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op20_133a$qnv:FAR
        EXTRN   @Op20_134e$qnv:FAR
        EXTRN   @Op20_1360$qnv:FAR
        EXTRN   @Op20_1372$qnv:FAR
        EXTRN   @Op20_1384$qnv:FAR
        EXTRN   @Op20_13a8$qnv:FAR
        EXTRN   @Op20_13ba$qnv:FAR
        EXTRN   @Op20_1c6b$qnv:FAR
        EXTRN   @Op20_1c80$qnv:FAR
        EXTRN   @Op20_1c96$qnv:FAR
        EXTRN   @Op20_1ca8$qnv:FAR
        EXTRN   @Op20_1cba$qnv:FAR
        EXTRN   @Op20_1cd0$qnv:FAR
        EXTRN   @Op6_0fdd$qnv:FAR
        EXTRN   @Op6_132c$qnv:FAR
        EXTRN   @Op6_14fa$qnv:FAR

SEG20C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG20C

        PUBLIC  @Op20_1229$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 002h      ; 0x1170 | st2@ (57,0x139e) park @0x1171
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x117d st3@ (1,0x4106) EMITTED
        DB 0c6h, 046h, 0fdh, 001h, 066h, 083h, 03eh, 048h, 04fh, 000h, 00fh, 084h, 08fh, 000h; 0x1182
        DB 016h, 08dh, 086h, 0f6h, 0feh, 050h, 00eh, 0e8h, 0b9h, 0f3h, 083h, 0c4h, 004h, 088h; 0x1190
        DB 046h, 0fdh, 080h, 07eh, 0fdh, 000h, 074h, 079h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x119e
        DB 09fh, 094h, 002h, 016h, 08dh, 086h, 0f6h, 0feh, 050h, 0ffh, 036h, 04ah, 04fh, 0ffh; 0x11ac
        DB 036h, 048h, 04fh                                                                  ; 0x11ba
        CALL   FAR PTR @Op6_132c$qnv                                                         ; 0x11bd st3@ (6,0x132c) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh                  ; 0x11c2
        CALL   FAR PTR @Op6_0fdd$qnv                                                         ; 0x11cd st3@ (6,0xfdd) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh; 0x11d2 | st3@ (40,0x111d) park @0x11de
        DB 000h, 000h, 083h, 0c4h, 004h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh      ; 0x11e0
        CALL   FAR PTR @Op6_14fa$qnv                                                         ; 0x11ed st3@ (6,0x14fa) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 086h, 0f6h, 0fdh, 050h, 016h, 08dh, 086h, 0fch, 0feh; 0x11f2
        DB 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 060h, 005h, 083h, 0c4h, 008h, 052h; 0x1200
        DB 050h, 00eh, 0e8h, 06fh, 0f0h, 083h, 0c4h, 004h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x120e
        DB 09fh, 090h, 002h, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh      ; 0x121c
@Op20_1229$qnv:
        DB 0fah, 0ffh, 004h, 000h                                                            ; 0x1229
        DD     FAR PTR @Op20_133a$qnv                                                        ; 0x122d st3@ (20,0x133a) EMITTED
        DD     FAR PTR @Op20_1c6b$qnv                                                        ; 0x1231 st3@ (20,0x1c6b) EMITTED
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h                                    ; 0x1235
        DD     FAR PTR @Op20_134e$qnv                                                        ; 0x123d st3@ (20,0x134e) EMITTED
        DD     FAR PTR @Op20_1c80$qnv                                                        ; 0x1241 st3@ (20,0x1c80) EMITTED
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h                                    ; 0x1245
        DD     FAR PTR @Op20_1360$qnv                                                        ; 0x124d st3@ (20,0x1360) EMITTED
        DD     FAR PTR @Op20_1c96$qnv                                                        ; 0x1251 st3@ (20,0x1c96) EMITTED
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h                                    ; 0x1255
        DD     FAR PTR @Op20_1372$qnv                                                        ; 0x125d st3@ (20,0x1372) EMITTED
        DD     FAR PTR @Op20_1ca8$qnv                                                        ; 0x1261 st3@ (20,0x1ca8) EMITTED
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h                                    ; 0x1265
        DD     FAR PTR @Op20_1384$qnv                                                        ; 0x126d st3@ (20,0x1384) EMITTED
        DD     FAR PTR @Op20_1cba$qnv                                                        ; 0x1271 st3@ (20,0x1cba) EMITTED
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h                                    ; 0x1275
        DD     FAR PTR @Op20_13a8$qnv                                                        ; 0x127d st3@ (20,0x13a8) EMITTED
        DD     FAR PTR @Op20_1cd0$qnv                                                        ; 0x1281 st3@ (20,0x1cd0) EMITTED
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h                                    ; 0x1285
        DD     FAR PTR @Op20_13ba$qnv                                                        ; 0x128d st3@ (20,0x13ba) EMITTED
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1291
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eah, 0ffh, 000h, 000h, 000h, 000h; 0x129f | st3@ (4,0x2908) park @0x12a1
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0cch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h; 0x12ad
        DB 0ffh, 0ffh, 000h, 000h, 003h, 000h                                                ; 0x12bb | st5@ (20,0x12a1) park @0x12bb
        DD     FAR PTR @Op20_1229$qnv                                                        ; 0x12c1 st3@ (20,0x1229) EMITTED
        DB 000h, 000h, 004h, 000h                                                            ; 0x12c5

SEG20C  ENDS
        END
