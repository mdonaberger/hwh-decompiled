; O19_17F5.ASM - MAIN16.DLL ord-19 cell [0x17f5,0x1819) (36 B of 6169; seg 19 gid 0x1090, the 36-B tail run [0x17f5,0x1819) - BYTE, no end pad (segment total 6169 odd)).
; Segment md5 42857ce4f08669c7e2bd4d4cc360fb36. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 8: st3 x8; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG19C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x17f5 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.

        .286

        EXTRN   @Op19_1596$qnv:FAR
        EXTRN   @Op19_162a$qnv:FAR
        EXTRN   @Op19_167c$qnv:FAR
        EXTRN   @Op19_1777$qnv:FAR
        EXTRN   @Op19_1795$qnv:FAR
        EXTRN   @Op19_17b3$qnv:FAR
        EXTRN   @Op19_17d4$qnv:FAR
        EXTRN   @Op6_1ab3$qnv:FAR

SEG19C  SEGMENT BYTE PUBLIC 'CODE'
; MINTS TQ1 (readout 026): @Op19_17f5$qnv (additive home at the standing row start; zero image bytes)
        PUBLIC  @Op19_17f5$qnv
@Op19_17f5$qnv  LABEL   BYTE
        ASSUME  cs:SEG19C

        DD     FAR PTR @Op6_1ab3$qnv                                                         ; 0x17f5 st3@ (6,0x1ab3) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x17f9
        DD     FAR PTR @Op19_1596$qnv                                                        ; 0x17fd st3@ (19,0x1596) EMITTED
        DD     FAR PTR @Op19_162a$qnv                                                        ; 0x1801 st3@ (19,0x162a) EMITTED
        DD     FAR PTR @Op19_167c$qnv                                                        ; 0x1805 st3@ (19,0x167c) EMITTED
        DD     FAR PTR @Op19_1777$qnv                                                        ; 0x1809 st3@ (19,0x1777) EMITTED
        DD     FAR PTR @Op19_1795$qnv                                                        ; 0x180d st3@ (19,0x1795) EMITTED
        DD     FAR PTR @Op19_17d4$qnv                                                        ; 0x1811 st3@ (19,0x17d4) EMITTED
        DD     FAR PTR @Op19_17b3$qnv                                                        ; 0x1815 st3@ (19,0x17b3) EMITTED

SEG19C  ENDS
        END
