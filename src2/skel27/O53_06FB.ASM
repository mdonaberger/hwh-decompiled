; O53_06FB.ASM - MAIN16.DLL ord-53 cell [0x06fb,0x0a00) (773 B of 7383; seg 53 gid 0x11a0, the 6-fn chain [0x06fb..0x08d7) (06fb/072f/074b/081b/0888/08bf) + run [0x08d7,0x0a00)).
; Segment md5 0cb2b4dc6133372d06c8371d52c77446. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 46: st2 x6, st2+add x2, st3 x35, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG53C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform
; cost-rank order; both after the W3A/W2 groups - all between the wave-W1B
; block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG53C
; stub byte retires AND THE SEG53C PARKING LOT VACATES (see w3c-manifest.md
; SS1: SKELD53C/EXT27AV/EXT27AM/EXIT/IOERROR/PERROR/PUTC/SETARGV0/SUBALLOC
; rows drop from the link; the five carrier publics join the documented
; unresolved set - see w3c-manifest.md SS1/SS3).
; BYTE SEGDEF (start 0x06fb ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=3, data=2, record-demand asserted):
;   @Op53_06fb$qnv@0x06fb, @Op53_081b$qnv@0x081b, @Op53_0888$qnv@0x0888
;   @Op53_08f7$qnv@0x08f7, @Op53_0957$qnv@0x0957


        .286

        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op52_025c$qnv:FAR
        EXTRN   @Op52_0325$qnv:FAR
        EXTRN   @Op53_02f0$qnv:FAR
        EXTRN   @Op53_0349$qnv:FAR
        EXTRN   @Op53_0572$qnv:FAR
        EXTRN   @Op53_05cb$qnv:FAR
        EXTRN   @Op53_06a2$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op35_226a$qnv:FAR
        EXTRN   @Op44_2a92$qnv:FAR
        EXTRN   @Op44_2c2b$qnv:FAR
        EXTRN   @Op44_4212$qnv:FAR
        EXTRN   @Op44_43ae$qnv:FAR
        EXTRN   @Op4_2908$qnv:FAR
        EXTRN   @Op4_294a$qnv:FAR
        EXTRN   SCOPY@:FAR

        PUBLIC  @Op53_09a7$qnv
        PUBLIC  @Op53_0947$qnv
SEG53C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG53C

        PUBLIC  @Op53_06fb$qnv, @Op53_081b$qnv, @Op53_0888$qnv, @Op53_08f7$qnv
        PUBLIC  @Op53_0957$qnv
        PUBLIC  @Op53_08e7$qnv ; 104-g2record53: the Q4 0x0669/0x06cb s2b SEG target
        PUBLIC  @Op53_09b8$qnv, @Op53_09c6$qnv, @Op53_09d4$qnv, @Op53_09e2$qnv ; 111-lc54: st5 sidecar target mints (readout 111)

@Op53_06fb$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x06fb | st2@ (57,0x38cc) park @0x06fc | 0x0709
        DD      FAR PTR @Op1_4106$qnv    ; 0x0708 EMITTED (m16tail) -> (1,0x4106)
        DB      0C4h, 05Eh, 006h, 066h, 026h, 0FFh, 077h, 010h, 0C4h, 05Eh, 006h  ; 0x070c
        DB      026h, 0FFh, 077h, 019h, 0FFh, 036h, 052h, 04Fh, 0FFh, 036h, 050h, 04Fh, 09Ah  ; 0x0717
        DD      FAR PTR @Op44_2c2b$qnv    ; 0x0724 EMITTED (m16tail) -> (44,0x2c2b)
        DB      083h, 0C4h, 00Ah, 01Fh, 05Dh, 04Dh, 0CBh, 0B8h, 0FFh, 0FFh, 045h  ; 0x0728 | 0x0725 | st2@ (57,0x38cc) park @0x0730
        DB      055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x0733
        DD      FAR PTR @Op1_4106$qnv    ; 0x073c EMITTED (m16tail) -> (1,0x4106)
        DB      0C4h  ; 0x0740
        DB 05eh, 006h, 026h, 08bh, 047h, 010h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x0741 | st2@ (57,0x38cc) park @0x074c
        DB      055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 004h, 000h, 09Ah  ; 0x074f
        DD      FAR PTR @Op1_4106$qnv    ; 0x0759 EMITTED (m16tail) -> (1,0x4106)
        DB      066h, 083h, 07Eh, 006h, 000h, 075h, 016h, 06Ah, 04Bh, 09Ah  ; 0x075d
        DD      FAR PTR @Op1_402a$qnv    ; 0x0767 EMITTED (m16tail) -> (1,0x402a)
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 08eh; 0x076b
        DB 000h, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h; 0x0779
        DB 00ah, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                        ; 0x0787
        CALL   FAR PTR @Op52_025c$qnv                                                        ; 0x0791 st3@ (52,0x25c) EMITTED
        DB 083h, 0c4h, 014h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0796 | st2@ (53,0x08d7) park @0x07a0 | L-A CLOSED 108: same-mod SEG renders fd14-T4 tgtB=0x06fb cell base (RECPRB errexit 0x16d6 -> tgt=1:16aa contrib base) != iso 08d7 -> form-mismatch
        DB 007h, 0dfh, 008h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 019h, 000h, 0ffh, 076h; 0x07a4
        DB 008h, 050h                                                                        ; 0x07b2
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x07b4 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 016h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah; 0x07b9
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h, 006h, 005h, 019h, 000h; 0x07c7
        DB 0ffh, 076h, 008h, 050h                                                            ; 0x07d5
        CALL   FAR PTR @Op34_10a6$qnv                                                        ; 0x07d9 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 046h, 006h, 005h, 029h, 000h, 0ffh, 076h, 008h, 050h, 0ffh; 0x07de
        DB      076h, 01Ch, 0FFh, 076h, 01Ah, 0B9h, 022h, 000h, 09Ah  ; 0x07ec
        DD      FAR PTR SCOPY@    ; 0x07f5 EMITTED (m16tail) -> (1,0x47c9)
        DB      090h  ; 0x07f9
        DB 00eh, 0e8h, 0c1h, 000h, 066h, 098h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 010h; 0x07fa
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h; 0x0808
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x0816
@Op53_081b$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x081b | 0x081b | st2@ (57,0x38cc) park @0x081c | 0x0829
        DD      FAR PTR @Op1_4106$qnv    ; 0x0828 EMITTED (m16tail) -> (1,0x4106)
        DB      056h, 08Bh, 076h, 00Ah, 066h, 036h, 0FFh, 00Eh, 010h, 000h, 066h  ; 0x082c
        DB 083h, 07eh, 006h, 000h, 074h, 046h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h; 0x0837 | st2@ (53,0x08d7) park @0x0844 | L-A CLOSED 108: same-mod SEG renders fd14-T4 tgtB=0x06fb cell base (RECPRB errexit 0x16d6 -> tgt=1:16aa contrib base) != iso 08d7 -> form-mismatch
        DB 000h, 026h, 0c7h, 007h, 0dfh, 008h, 06ah, 002h, 08bh, 046h, 006h, 005h, 019h, 000h; 0x0845
        DB 0ffh, 076h, 008h, 050h                                                            ; 0x0853
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0857 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x085c
        CALL   FAR PTR @Op52_0325$qnv                                                        ; 0x0867 st3@ (52,0x325) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x086c
        DB      006h, 09Ah  ; 0x087a
        DD      FAR PTR @Op1_3f8a$qnv    ; 0x087c EMITTED (m16tail) -> (1,0x3f8a)
        DB      083h, 0C4h, 004h, 05Eh, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x0880
@Op53_0888$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x0888 | 0x0888 | st2@ (57,0x38cc) park @0x0889 | 0x0896
        DD      FAR PTR @Op1_4106$qnv    ; 0x0895 EMITTED (m16tail) -> (1,0x4106)
        DB      0C4h, 05Eh, 006h, 066h, 026h, 0FFh, 077h, 010h, 08Bh, 046h, 006h  ; 0x0899
        DB 005h, 019h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h; 0x08a4
        DB      04Fh, 09Ah  ; 0x08b2
        DD      FAR PTR @Op44_2a92$qnv    ; 0x08b4 EMITTED (m16tail) -> (44,0x2a92)
        DB      083h, 0C4h, 00Ch, 01Fh, 05Dh, 04Dh, 0CBh, 0B8h  ; 0x08b8
        DB      0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x08c0 | 0x08c0 | st2@ (57,0x38cc) park @0x08c0
        DD      FAR PTR @Op1_4106$qnv    ; 0x08cc EMITTED (m16tail) -> (1,0x4106)
        DB      0B8h, 003h, 000h, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x08d0
        DD      FAR PTR @Op44_43ae$qnv    ; 0x08d7 EMITTED (m16tail) -> (44,0x43ae)
        DB      000h  ; 0x08db
        DB 000h, 000h, 000h                                                                  ; 0x08dc
        DD     FAR PTR @Op53_081b$qnv                                                        ; 0x08df st3@ (53,0x81b) EMITTED
        DD     FAR PTR @Op53_0888$qnv                                                        ; 0x08e3 st3@ (53,0x888) EMITTED
@Op53_08e7$qnv:
        DD     FAR PTR @Op53_08f7$qnv                                                        ; 0x08e7 st3@ (53,0x8f7) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x08eb
        DD     FAR PTR @Op53_06a2$qnv                                                        ; 0x08ef st3@ (53,0x6a2) EMITTED
        DD     FAR PTR @Op53_06fb$qnv                                                        ; 0x08f3 st3@ (53,0x6fb) EMITTED
@Op53_08f7$qnv:
        DB 01bh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03ch, 000h, 048h, 000h; 0x08f7
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h; 0x0905
        DB 003h, 000h                                                                        ; 0x0913
        DD     FAR PTR @Op53_06a2$qnv                                                        ; 0x0915 st3@ (53,0x6a2) EMITTED
        DB 005h, 000h, 04ch, 000h, 054h, 06fh, 06bh, 065h, 06eh, 050h, 061h, 075h, 073h, 065h; 0x0919
        DB      049h, 06Eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06Fh, 06Eh, 000h  ; 0x0927 | 0x0935
        DD      FAR PTR @Op35_226a$qnv    ; 0x0933 EMITTED (m16tail) -> (35,0x226a)
        DB      000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0937
        DB 000h, 000h, 000h, 000h                                                            ; 0x0943
@Op53_0947$qnv:
        DD     FAR PTR @Op53_0957$qnv                                                        ; 0x0947 st3@ (53,0x957) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x094b
        DD     FAR PTR @Op53_0572$qnv                                                        ; 0x094f st3@ (53,0x572) EMITTED
        DD     FAR PTR @Op53_05cb$qnv                                                        ; 0x0953 st3@ (53,0x5cb) EMITTED
@Op53_0957$qnv:
        DB 01bh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03ch, 000h, 048h, 000h; 0x0957
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h; 0x0965
        DB 003h, 000h                                                                        ; 0x0973
        DD     FAR PTR @Op53_0572$qnv                                                        ; 0x0975 st3@ (53,0x572) EMITTED
        DB 005h, 000h, 04ch, 000h, 054h, 06fh, 06bh, 065h, 06eh, 053h, 06fh, 075h, 06eh, 064h; 0x0979
        DB      049h, 06Eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06Fh, 06Eh, 000h  ; 0x0987 | 0x0995
        DD      FAR PTR @Op35_226a$qnv    ; 0x0993 EMITTED (m16tail) -> (35,0x226a)
        DB      000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0997
        DB      000h, 000h, 000h, 000h  ; 0x09a3
@Op53_09a7$qnv:
        DD      FAR PTR @Op44_4212$qnv    ; 0x09a7 EMITTED (m16tail) -> (44,0x4212)
        DB      000h, 000h, 000h, 000h  ; 0x09ab
        DD     FAR PTR @Op53_02f0$qnv                                                        ; 0x09af st3@ (53,0x2f0) EMITTED
        DD     FAR PTR @Op53_0349$qnv                                                        ; 0x09b3 st3@ (53,0x349) EMITTED
        DB      000h  ; 0x09b7
@Op53_09b8$qnv:
        DD      FAR PTR @Op4_2908$qnv    ; 0x09b8 EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0EEh, 0FFh, 000h, 000h, 000h, 000h, 000h  ; 0x09bc
        DB      000h  ; 0x09c5
@Op53_09c6$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x09c6 EMITTED (m16tail) -> (4,0x294a)
        DB      094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x09ca
        DB      000h  ; 0x09d3
@Op53_09d4$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x09d4 EMITTED (m16tail) -> (4,0x294a)
        DB      0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x09d8
        DB 000h; 0x09e1
@Op53_09e2$qnv:
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh; 0x09e2 | st5@ (53,0x09b8) park @0x09ee
        DB 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h; 0x09ef | st5@ (53,0x09c6) park @0x09f6
        DB 000h, 0ffh, 0ffh                                                                  ; 0x09fd | st5@ (53,0x09d4) park @0x09fe

SEG53C  ENDS
        END
