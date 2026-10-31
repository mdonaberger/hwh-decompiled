; O52_07DB.ASM - MAIN16.DLL ord-52 cell [0x07db,0x0857) (124 B of 6693; seg 52 gid 0x1198, fns [0x07db,0x0833)/[0x0833,0x0857)).
; Segment md5 98cdf2aee0256818e57b678eceea9484. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 6: st2 x2, st2+add x1, st3 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG52C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG52C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x07db ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op52_07db$qnv@0x07db, @Op52_0833$qnv@0x0833


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR

SEG52C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG52C

        PUBLIC  @Op52_07db$qnv, @Op52_0833$qnv

@Op52_07db$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x07db | st2@ (57,0x37fc) park @0x07dc
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x07e7 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x07ec
        DB 000h, 074h, 031h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x07fa | st2@ (52,0x0c84) park @0x0804
        DB 007h, 08ch, 00ch, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0eah; 0x0808
        DB 0feh, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh; 0x0816
        DB 076h, 006h                                                                        ; 0x0824
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0826 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x082b
@Op52_0833$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x0833 | st2@ (57,0x37fc) park @0x0834
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h                                          ; 0x0839
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0840 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 019h, 000h, 075h, 007h, 08dh, 066h, 0feh; 0x0845
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0853

SEG52C  ENDS
        END
