; O21_0748.ASM - MAIN16.DLL ord-21 cell [0x0748,0x08ca) (386 B of 7044; seg 21 gid 0x10a0, run [0x0748,0x07f8) + fn [0x07f8,0x088e) + run [0x088e,0x08ca)).
; Segment md5 7d2b556a3c592d1a538cb05751481ec6. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 36: st2 x2, st3 x28, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG21C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG21C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0748 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=0, data=2, record-demand asserted):
;   @Op21_0770$qnv@0x0770, @Op21_07a4$qnv@0x07a4
; MINTS 002-s2bconv (fn=0, data=2, record-demand asserted; probe s2b boot-3 EMITTABLE):
;   @Op21_0748$qnv@0x0748, @Op21_077c$qnv@0x077c

        .286

        EXTRN   @Op16_09b0$qnv:FAR
        EXTRN   @Op16_09f6$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op21_02f7$qnv:FAR
        EXTRN   @Op21_0587$qnv:FAR
        EXTRN   @Op21_06a2$qnv:FAR
        EXTRN   @Op2_1c00$qnv:FAR
        EXTRN   @Op2_1c15$qnv:FAR
        EXTRN   @Op2_1c2a$qnv:FAR
        EXTRN   @Op2_1c3f$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG21C

        PUBLIC  @Op21_0748$qnv, @Op21_0770$qnv, @Op21_077c$qnv, @Op21_07a4$qnv

@Op21_0748$qnv:
        DD     FAR PTR @Op16_09b0$qnv ; 0x0748 st3@ (16,0x09b0) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x074c
        DD     FAR PTR @Op21_06a2$qnv                                                        ; 0x0750 st3@ (21,0x6a2) EMITTED
        DD     FAR PTR @Op21_0587$qnv                                                        ; 0x0754 st3@ (21,0x587) EMITTED
        DB 01eh, 000h, 00ch, 000h                                                            ; 0x0758
        DD     FAR PTR @Op21_0770$qnv                                                        ; 0x075c st3@ (21,0x770) EMITTED
        DD     FAR PTR @Op2_1c00$qnv                                                         ; 0x0760 st3@ (2,0x1c00) EMITTED
        DD     FAR PTR @Op2_1c15$qnv                                                         ; 0x0764 st3@ (2,0x1c15) EMITTED
        DD     FAR PTR @Op2_1c2a$qnv                                                         ; 0x0768 st3@ (2,0x1c2a) EMITTED
        DD     FAR PTR @Op2_1c3f$qnv                                                         ; 0x076c st3@ (2,0x1c3f) EMITTED
@Op21_0770$qnv:
        DB 08bh, 0dch, 036h, 083h, 047h, 004h, 0e2h, 090h, 090h, 0e9h, 00bh, 0feh            ; 0x0770
@Op21_077c$qnv:
        DD     FAR PTR @Op16_09f6$qnv                                                        ; 0x077c st3@ (16,0x9f6) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x0780
        DD     FAR PTR @Op21_02f7$qnv                                                        ; 0x0784 st3@ (21,0x2f7) EMITTED
        DD     FAR PTR @Op21_0587$qnv                                                        ; 0x0788 st3@ (21,0x587) EMITTED
        DB 01eh, 000h, 00ch, 000h                                                            ; 0x078c
        DD     FAR PTR @Op21_07a4$qnv                                                        ; 0x0790 st3@ (21,0x7a4) EMITTED
        DD     FAR PTR @Op2_1c00$qnv                                                         ; 0x0794 st3@ (2,0x1c00) EMITTED
        DD     FAR PTR @Op2_1c15$qnv                                                         ; 0x0798 st3@ (2,0x1c15) EMITTED
        DD     FAR PTR @Op2_1c2a$qnv                                                         ; 0x079c st3@ (2,0x1c2a) EMITTED
        DD     FAR PTR @Op2_1c3f$qnv                                                         ; 0x07a0 st3@ (2,0x1c3f) EMITTED
@Op21_07a4$qnv:
        DB 08bh, 0dch, 036h, 083h, 047h, 004h, 0e2h, 090h, 090h, 0e9h, 0d7h, 0fdh, 0ffh, 0ffh; 0x07a4 | st3@ (4,0x2908) park @0x07b0
        DB 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x07b2 | st3@ (4,0x294a) park @0x07be
        DB 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x07c0 | st3@ (4,0x294a) park @0x07cc
        DB 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x07ce
        DB 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h; 0x07dc | st5@ (21,0x07b0) park @0x07e6
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh; 0x07ea | st5@ (21,0x07be) park @0x07ee; st5@ (21,0x07cc) park @0x07f6
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x07f8 | st2@ (57,0x1ace) park @0x07f9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0805 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x080a | st2@ (21,0x07b0) park @0x080b; st5@ (21,0x07da) park @0x080e
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0810 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0815
        DB 0eeh, 050h                                                                        ; 0x0823
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0825 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x082a
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x0838
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x083d st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0842
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x084d st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0852
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0860
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0869 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x086e
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x087c
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x088a | st3@ (4,0x2908) park @0x088e
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0898 | st3@ (4,0x294a) park @0x0898
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x08a6 | st3@ (4,0x294a) park @0x08a6
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x08b4 | st5@ (21,0x088e) park @0x08c0
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh                                    ; 0x08c2 | st5@ (21,0x08a6) park @0x08c8

SEG21C  ENDS
        END
