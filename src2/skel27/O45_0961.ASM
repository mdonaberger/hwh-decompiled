; O45_0961.ASM - MAIN16.DLL ord-45 cell [0x0961,0x09a8) (71 B of 6788; seg 45 gid 0x1160, fns [0x0961,0x0982)/[0x0982,0x09a8)).
; Segment md5 0fd5d0b936a6d5a409c951390d4a2cfa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 5: st2 x2, st3 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG45C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG45C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0961 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op45_0961$qnv@0x0961, @Op45_0982$qnv@0x0982


        .286

        EXTRN   @Op1_4106$qnv:FAR

SEG45C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG45C

        PUBLIC  @Op45_0961$qnv, @Op45_0982$qnv

@Op45_0961$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0961 | st2@ (57,0x2c3a) park @0x0962
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x096d st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 028h, 01fh, 05dh; 0x0972
        DB 04dh, 0cbh                                                                       ; 0x0980
@Op45_0982$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0982 | st2@ (57,0x2c3a) park @0x0983
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x098e st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h; 0x0993 | st3@ (12,0x0a2e) park @0x099d
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh                                          ; 0x09a1

SEG45C  ENDS
        END
