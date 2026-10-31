; U8EC6BE5.ASM - UNLOCK.EXE ord-13 cell [0x68ec,0x6be5) (761 B of 27621; seg 13 gid 0x1060, actor_manager (records)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 27,621; fixup TABLES DIFFER (541/541 records, identical soffset sets; 20 far-call targets shifted per binary: H -> 0x18e5, 0x447d, 0x18e5, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x478d, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x46ef, 0x18e5, 0x1938, 0x18e5, 0x18e5, 0x1938, 0x24b9, 0x4557, U -> 0x189d, 0x438d, 0x189d, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x469d, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x45ff, 0x189d, 0x18f0, 0x189d, 0x189d, 0x18f0, 0x2475, 0x4467); data differs at 18 B in 9 clusters of the per-binary DGROUP-immediate class (
;         [0x07cc,0x07ce) [0x40fe,0x4100) [0x4129,0x412b) [0x4192,0x4194)
;         [0x457c,0x457e) [0x4d2e,0x4d30) [0x4d88,0x4d8a) [0x4df2,0x4df4)
;         [0x4e43,0x4e45)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 93 fns (1E-class) 19,282 B + 34 runs 8,339 B = 27,621 checksum-true (both binaries, identical span tables); 541 fixups by-tgt 1:131 10:2 11:1 13:76 14:205 15:17 19:7 20:2 22:1 3:1 31:13 35:7 37:11 40:24 7:39 8:4; by-stype st2 16 / st3 495 / st5 30; 453 far-call sites.
; zone md5 3f8977747ef050034e5000837741c0f6 fixups 31 span 761 B
; DEBT CLASSES: st3 -> (1,*) CRT x125, (10,*) x2, (11,*) x1, (14,*) x203, (15,*) x16, (19,*) x7, (20,*) x2, (22,*) x1, (3,*) x1, (31,*) x13, (35,*) x7, (37,*) x11, (40,*) x24, (7,*) x36, (8,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; standing @Op13_* scaffolds (x4, mid-fn) STAY - landed-provider debt (the W-6 @Op36_*/@Op37_* class)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x30 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG13C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PA4A pad (now SEG12C only) and before the SEG14C cells; DEF ordinal 13 by first appearance); WORD SEGDEF at the 0x68ec start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_1ac5$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op13_0535$qnv:FAR
        EXTRN   @Op14_0120$qnv:FAR
        EXTRN   @Op14_5f4d$qnv:FAR
        EXTRN   @Op15_0229$qnv:FAR
        EXTRN   @Op1_488c$qnv:FAR
        EXTRN   @Op7_1fd9$qnv:FAR

        PUBLIC  @Op13_690f$qnv
        PUBLIC  @Op13_6929$qnv
        PUBLIC  @Op13_6944$qnv
        PUBLIC  @Op13_6962$qnv
        PUBLIC  @Op13_697f$qnv
        PUBLIC  @Op13_69cb$qnv
        PUBLIC  @Op13_6a17$qnv
        PUBLIC  @Op13_6a59$qnv
        PUBLIC  @Op13_6aa1$qnv
        PUBLIC  @Op13_6aad$qnv
        PUBLIC  @Op13_6ae7$qnv
        PUBLIC  @Op13_6b30$qnv
        PUBLIC  @Op13_6b7a$qnv
        PUBLIC  @Op13_6b9e$qnv
SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG13C

FN68ec:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x68ec
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x68f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x68f8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h                            ; 0x68fd
        DB 0ffh, 076h, 006h                            ; 0x6900
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x6903 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x6908
@Op13_690f$qnv LABEL BYTE                        ; = 0x690f (XL0715 mint)
        DB 004h ; 0x690f
        DB 000h, 090h, 020h, 00ah, 000h ; 0x6910
        DD      FAR PTR @Op13_6a59$qnv                  ; 0x6915 +st3 -> (13,0x6a59) EMITTED
        DB 045h, 064h, 054h, 065h, 078h, 074h, 053h ; 0x6919
        DB 065h, 067h, 06dh, 065h, 06eh, 074h, 020h, 02ah, 000h ; 0x6920
@Op13_6929$qnv LABEL BYTE                        ; = 0x6929 (XL0715 mint)
        DB 004h, 000h, 010h, 020h, 00ah, 000h ; 0x6929
        DD      FAR PTR @Op13_6a17$qnv                  ; 0x692f +st3 -> (13,0x6a17) EMITTED
        DB 054h, 065h, 078h, 074h, 045h, 06eh, 075h, 06dh, 065h, 072h, 061h, 074h, 06fh ; 0x6933
        DB 072h, 020h, 02ah, 000h ; 0x6940
@Op13_6944$qnv LABEL BYTE                        ; = 0x6944 (XL0715 mint)
        DB 004h, 000h, 090h, 020h, 00ah, 000h ; 0x6944
        DD      FAR PTR @Op13_69cb$qnv                  ; 0x694a +st3 -> (13,0x69cb) EMITTED
        DB 053h, 065h ; 0x694e
        DB 067h, 06dh, 065h, 06eh, 074h, 045h, 06eh, 075h, 06dh, 065h, 072h, 061h, 074h, 06fh, 072h, 020h ; 0x6950
        DB 02ah, 000h ; 0x6960
@Op13_6962$qnv LABEL BYTE                        ; = 0x6962 (XL0715 mint)
        DB 004h, 000h, 090h, 020h, 00ah, 000h ; 0x6962
        DD      FAR PTR @Op13_697f$qnv                  ; 0x6968 +st3 -> (13,0x697f) EMITTED
        DB 045h, 073h, 063h, 061h ; 0x696c
        DB 070h, 065h, 045h, 06eh, 075h, 06dh, 065h, 072h, 061h, 074h, 06fh, 072h, 020h, 02ah, 000h ; 0x6970
@Op13_697f$qnv LABEL BYTE                        ; = 0x697f (XL0715 mint)
        DB 027h ; 0x697f
        DB 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 038h, 000h, 044h, 000h, 000h, 000h, 000h ; 0x6980
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h, 003h, 000h ; 0x6990
        DD      FAR PTR @Op15_0229$qnv                  ; 0x699d +st3 -> (15,0x0229) EMITTED
        DB 005h, 000h, 048h, 000h, 045h, 073h, 063h, 061h, 070h, 065h, 045h, 06eh, 075h, 06dh, 065h ; 0x69a1
        DB 072h, 061h, 074h, 06fh, 072h, 000h, 000h ; 0x69b0
        DD      FAR PTR @Op13_6b30$qnv                  ; 0x69b7 +st3 -> (13,0x6b30) EMITTED
        DB 000h, 000h, 003h, 000h, 000h ; 0x69bb
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x69c0
@Op13_69cb$qnv LABEL BYTE                        ; = 0x69cb (XL0715 mint)
        DB 025h, 000h, 003h, 000h, 026h ; 0x69cb
        DB 000h, 000h, 000h, 077h, 010h, 038h, 000h, 044h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x69d0
        DB 000h, 000h, 000h, 000h, 000h, 003h, 000h, 003h, 000h ; 0x69e0
        DD      FAR PTR @Op14_5f4d$qnv                  ; 0x69e9 +st3 -> (14,0x5f4d) EMITTED
        DB 005h, 000h, 048h ; 0x69ed
        DB 000h, 053h, 065h, 067h, 06dh, 065h, 06eh, 074h, 045h, 06eh, 075h, 06dh, 065h, 072h, 061h, 074h ; 0x69f0
        DB 06fh, 072h, 000h ; 0x6a00
        DD      FAR PTR @Op13_6b30$qnv                  ; 0x6a03 +st3 -> (13,0x6b30) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x6a07
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x6a10
@Op13_6a17$qnv LABEL BYTE                        ; = 0x6a17 (XL0715 mint)
        DB 004h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 073h ; 0x6a17
        DB 010h, 036h, 000h, 03ah, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x6a20
        DB 000h, 001h, 000h, 001h, 000h ; 0x6a30
        DD      FAR PTR @Op13_6ae7$qnv                  ; 0x6a35 +st3 -> (13,0x6ae7) EMITTED
        DB 005h, 000h, 03eh, 000h, 054h, 065h, 078h ; 0x6a39
        DB 074h, 045h, 06eh, 075h, 06dh, 065h, 072h, 061h, 074h, 06fh, 072h, 000h, 000h, 000h, 000h, 000h ; 0x6a40
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x6a50
@Op13_6a59$qnv LABEL BYTE                        ; = 0x6a59 (XL0715 mint)
        DB 047h, 000h, 003h, 000h, 026h, 000h, 000h ; 0x6a59
        DB 000h, 077h, 010h, 034h, 000h, 040h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x6a60
        DB 000h, 000h, 000h, 002h, 000h, 002h, 000h ; 0x6a70
        DD      FAR PTR @Op14_0120$qnv                  ; 0x6a77 +st3 -> (14,0x0120) EMITTED
        DB 005h, 000h, 044h, 000h, 045h ; 0x6a7b
        DB 064h, 054h, 065h, 078h, 074h, 053h, 065h, 067h, 06dh, 065h, 06eh, 074h, 000h ; 0x6a80
        DD      FAR PTR @Op7_1fd9$qnv                  ; 0x6a8d +st3 -> (7,0x1fd9) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x6a91
        DB 000h ; 0x6aa0
@Op13_6aa1$qnv LABEL BYTE                        ; = 0x6aa1 (XL0715 mint)
        DD      FAR PTR @Op13_6aad$qnv                  ; 0x6aa1 +st3 -> (13,0x6aad) EMITTED
        DB 000h, 000h, 000h, 000h ; 0x6aa5
        DD      FAR PTR @Op13_0535$qnv                  ; 0x6aa9 +st3 -> (13,0x0535) EMITTED
@Op13_6aad$qnv LABEL BYTE                        ; = 0x6aad (XL0715 mint)
        DB 093h, 000h, 003h ; 0x6aad
        DB 000h, 026h, 000h, 000h, 000h, 073h, 010h, 02eh, 000h, 032h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x6ab0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 001h, 000h, 001h, 000h ; 0x6ac0
        DD      FAR PTR @Op13_0535$qnv                  ; 0x6acb +st3 -> (13,0x0535) EMITTED
        DB 005h ; 0x6acf
        DB 000h, 036h, 000h, 045h, 064h, 054h, 065h, 078h, 074h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x6ad0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h    ; 0x6ae0
FN6ae7:
@Op13_6ae7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x6ae7
        DB 0d8h, 033h, 0c0h                            ; 0x6af0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6af3 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh ; 0x6af8
        DB 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 022h, 0c4h, 05eh, 006h ; 0x6b00
        DB      026h, 0c7h, 047h, 002h, 000h, 000h ; 0x6b10 +st2a1 -> (13,0x6b7a) EMITTED (BandDrift43-117: was MOV WORD PTR ES:[BX+2], SEG @Op13_6b7a$qnv; iso placeholder + st2_sites.json loc2 fd52 disp0 row)
        DB 026h, 0c7h, 007h, 082h, 06bh, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h ; 0x6b12
        DB 0ffh, 076h, 006h                            ; 0x6b20
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x6b23 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x6b28
@Op13_6b30$qnv LABEL BYTE                        ; = 0x6b30 (XL0715 mint)
        DB 01fh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 036h, 000h, 042h, 000h, 000h, 000h ; 0x6b30
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 002h, 000h, 002h, 000h ; 0x6b40
        DD      FAR PTR @Op13_6b9e$qnv                  ; 0x6b4e +st3 -> (13,0x6b9e) EMITTED
        DB 005h, 000h, 046h, 000h, 042h, 061h, 073h, 065h, 045h, 06eh, 075h, 06dh, 065h, 072h ; 0x6b52
        DB 061h, 074h, 06fh, 072h, 000h, 000h ; 0x6b60
        DD      FAR PTR @Op13_6a17$qnv                  ; 0x6b66 +st3 -> (13,0x6a17) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h ; 0x6b6a
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x6b70
@Op13_6b7a$qnv LABEL BYTE                        ; = 0x6b7a (XL0715 mint)
        DD      FAR PTR @Op13_6a17$qnv                  ; 0x6b7a +st3 -> (13,0x6a17) EMITTED
        DB 000h, 000h ; 0x6b7e
        DB 000h, 000h ; 0x6b80
        DD      FAR PTR @Op13_6ae7$qnv                  ; 0x6b82 +st3 -> (13,0x6ae7) EMITTED
        DD      FAR PTR @Op1_488c$qnv                  ; 0x6b86 +st3 -> (1,0x488c) EMITTED
        DD      FAR PTR @Op1_488c$qnv                  ; 0x6b8a +st3 -> (1,0x488c) EMITTED
        DD      FAR PTR @Op1_488c$qnv                  ; 0x6b8e +st3 -> (1,0x488c) EMITTED
        DD      FAR PTR @Op1_488c$qnv                  ; 0x6b92 +st3 -> (1,0x488c) EMITTED
        DD      FAR PTR @Op1_488c$qnv                  ; 0x6b96 +st3 -> (1,0x488c) EMITTED
        DD      FAR PTR @Op1_488c$qnv                  ; 0x6b9a +st3 -> (1,0x488c) EMITTED
FN6b9e:
@Op13_6b9e$qnv:
        DB 08ch, 0d0h                                  ; 0x6b9e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x6ba0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6baa 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x6baf
        DB 08bh, 076h, 00ah, 066h, 083h, 07eh, 006h, 000h, 074h, 024h, 066h, 036h, 0ffh, 00eh, 010h, 000h ; 0x6bb0
        DB 066h, 036h, 0ffh, 00eh, 010h, 000h, 0f7h, 0c6h, 001h, 000h, 074h, 010h, 0ffh, 076h, 008h, 0ffh ; 0x6bc0
        DB 076h, 006h                                  ; 0x6bd0
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x6bd2 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 000h, 0ebh, 002h, 033h, 0c0h ; 0x6bd7
        DB 05eh, 01fh, 05dh, 04dh, 0cbh                ; 0x6be0

; DEBT rows:
;   0x6915 st3 -> (13,0x6a59)
;   0x692f st3 -> (13,0x6a17)
;   0x694a st3 -> (13,0x69cb)
;   0x6968 st3 -> (13,0x697f)
;   0x699d st3 -> (15,0x0229)
;   0x69b7 st3 -> (13,0x6b30)
;   0x69e9 st3 -> (14,0x5f4d)
;   0x6a03 st3 -> (13,0x6b30)
;   0x6a35 st3 -> (13,0x6ae7)
;   0x6a77 st3 -> (14,0x0120)
;   0x6a8d st3 -> (7,0x1fd9)
;   0x6aa1 st3 -> (13,0x6aad)
;   0x6aa9 st3 -> (13,0x0535)
;   0x6acb st3 -> (13,0x0535)
;   0x6b10 st2 -> (13,0x6b7a)
;   0x6b4e st3 -> (13,0x6b9e)
;   0x6b66 st3 -> (13,0x6a17)
;   0x6b7a st3 -> (13,0x6a17)
;   0x6b82 st3 -> (13,0x6ae7)
;   0x6b86 st3 -> (1,0x488c)
;   0x6b8a st3 -> (1,0x488c)
;   0x6b8e st3 -> (1,0x488c)
;   0x6b92 st3 -> (1,0x488c)
;   0x6b96 st3 -> (1,0x488c)
;   0x6b9a st3 -> (1,0x488c)

SEG13C  ENDS
        END
