; DGH0B6E.ASM - skel43 ord-43 (DGROUP) block 14 zone, [0x0b6e,0x0c96) = 296 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x0b6e -> (43,0x0c96)
;   site 0x0b76 -> (43,0x0ca5)
;   site 0x0b7e -> (43,0x0cb1)
;   site 0x0b86 -> (43,0x0cc0)
;   site 0x0b8e -> (43,0x0ccc)
;   site 0x0b96 -> (43,0x0cd9)
;   site 0x0b9e -> (43,0x0ced)
;   site 0x0ba6 -> (43,0x0d03)
;   site 0x0bae -> (43,0x0d19)
;   site 0x0bb6 -> (43,0x0d2f)
;   site 0x0bbe -> (43,0x0d47)
;   site 0x0bc6 -> (43,0x0d5b)
;   site 0x0bce -> (43,0x0d63)
;   site 0x0bd6 -> (43,0x0d7c)
;   site 0x0bde -> (43,0x0d8a)
;   site 0x0be6 -> (43,0x0d98)
;   site 0x0bee -> (43,0x0da6)
;   site 0x0bf6 -> (43,0x0db6)
;   site 0x0bfe -> (43,0x0dca)
;   site 0x0c06 -> (43,0x0de2)
;   site 0x0c0e -> (43,0x0def)
;   site 0x0c16 -> (43,0x0dfa)
;   site 0x0c1e -> (43,0x0e0d)
;   site 0x0c26 -> (43,0x0e1b)
;   site 0x0c2e -> (43,0x0e2d)
;   site 0x0c36 -> (43,0x0e3f)
;   site 0x0c3e -> (43,0x0e51)
;   site 0x0c46 -> (43,0x0e63)
;   site 0x0c4e -> (43,0x0e6c)
;   site 0x0c56 -> (43,0x0e7e)
;   site 0x0c5e -> (43,0x0e8e)
;   site 0x0c66 -> (43,0x0e9f)
;   site 0x0c6e -> (43,0x0eb1)
;   site 0x0c76 -> (43,0x0ec2)
;   site 0x0c7e -> (43,0x0ed5)
;   site 0x0c86 -> (43,0x0ee8)
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op43_0c96$qnv:FAR
        EXTRN   @Op43_0ca5$qnv:FAR
        EXTRN   @Op43_0cb1$qnv:FAR
        EXTRN   @Op43_0cc0$qnv:FAR
        EXTRN   @Op43_0ccc$qnv:FAR
        EXTRN   @Op43_0cd9$qnv:FAR
        EXTRN   @Op43_0ced$qnv:FAR
        EXTRN   @Op43_0d03$qnv:FAR
        EXTRN   @Op43_0d19$qnv:FAR
        EXTRN   @Op43_0d2f$qnv:FAR
        EXTRN   @Op43_0d47$qnv:FAR
        EXTRN   @Op43_0d5b$qnv:FAR
        EXTRN   @Op43_0d63$qnv:FAR
        EXTRN   @Op43_0d7c$qnv:FAR
        EXTRN   @Op43_0d8a$qnv:FAR
        EXTRN   @Op43_0d98$qnv:FAR
        EXTRN   @Op43_0da6$qnv:FAR
        EXTRN   @Op43_0db6$qnv:FAR
        EXTRN   @Op43_0dca$qnv:FAR
        EXTRN   @Op43_0de2$qnv:FAR
        EXTRN   @Op43_0def$qnv:FAR
        EXTRN   @Op43_0dfa$qnv:FAR
        EXTRN   @Op43_0e0d$qnv:FAR
        EXTRN   @Op43_0e1b$qnv:FAR
        EXTRN   @Op43_0e2d$qnv:FAR
        EXTRN   @Op43_0e3f$qnv:FAR
        EXTRN   @Op43_0e51$qnv:FAR
        EXTRN   @Op43_0e63$qnv:FAR
        EXTRN   @Op43_0e6c$qnv:FAR
        EXTRN   @Op43_0e7e$qnv:FAR
        EXTRN   @Op43_0e8e$qnv:FAR
        EXTRN   @Op43_0e9f$qnv:FAR
        EXTRN   @Op43_0eb1$qnv:FAR
        EXTRN   @Op43_0ec2$qnv:FAR
        EXTRN   @Op43_0ed5$qnv:FAR
        EXTRN   @Op43_0ee8$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DD      FAR PTR @Op43_0c96$qnv                 ; 0x0b6e -> (43,0x0c96) EMITTED
        DB 001h, 000h, 000h, 000h                      ; 0x0b72
        DD      FAR PTR @Op43_0ca5$qnv                 ; 0x0b76 -> (43,0x0ca5) EMITTED
        DB 002h, 000h, 000h, 000h                      ; 0x0b7a
        DD      FAR PTR @Op43_0cb1$qnv                 ; 0x0b7e -> (43,0x0cb1) EMITTED
        DB 003h, 000h, 000h, 000h                      ; 0x0b82
        DD      FAR PTR @Op43_0cc0$qnv                 ; 0x0b86 -> (43,0x0cc0) EMITTED
        DB 004h, 000h, 000h, 000h                      ; 0x0b8a
        DD      FAR PTR @Op43_0ccc$qnv                 ; 0x0b8e -> (43,0x0ccc) EMITTED
        DB 005h, 000h, 000h, 000h                      ; 0x0b92
        DD      FAR PTR @Op43_0cd9$qnv                 ; 0x0b96 -> (43,0x0cd9) EMITTED
        DB 006h, 000h, 000h, 000h                      ; 0x0b9a
        DD      FAR PTR @Op43_0ced$qnv                 ; 0x0b9e -> (43,0x0ced) EMITTED
        DB 007h, 000h, 000h, 000h                      ; 0x0ba2
        DD      FAR PTR @Op43_0d03$qnv                 ; 0x0ba6 -> (43,0x0d03) EMITTED
        DB 008h, 000h, 000h, 000h                      ; 0x0baa
        DD      FAR PTR @Op43_0d19$qnv                 ; 0x0bae -> (43,0x0d19) EMITTED
        DB 009h, 000h, 000h, 000h                      ; 0x0bb2
        DD      FAR PTR @Op43_0d2f$qnv                 ; 0x0bb6 -> (43,0x0d2f) EMITTED
        DB 00ah, 000h, 000h, 000h                      ; 0x0bba
        DD      FAR PTR @Op43_0d47$qnv                 ; 0x0bbe -> (43,0x0d47) EMITTED
        DB 00bh, 000h, 000h, 000h                      ; 0x0bc2
        DD      FAR PTR @Op43_0d5b$qnv                 ; 0x0bc6 -> (43,0x0d5b) EMITTED
        DB 00ch, 000h, 000h, 000h                      ; 0x0bca
        DD      FAR PTR @Op43_0d63$qnv                 ; 0x0bce -> (43,0x0d63) EMITTED
        DB 000h, 010h, 000h, 000h                      ; 0x0bd2
        DD      FAR PTR @Op43_0d7c$qnv                 ; 0x0bd6 -> (43,0x0d7c) EMITTED
        DB 001h, 010h, 000h, 000h                      ; 0x0bda
        DD      FAR PTR @Op43_0d8a$qnv                 ; 0x0bde -> (43,0x0d8a) EMITTED
        DB 002h, 010h, 000h, 000h                      ; 0x0be2
        DD      FAR PTR @Op43_0d98$qnv                 ; 0x0be6 -> (43,0x0d98) EMITTED
        DB 003h, 010h, 000h, 000h                      ; 0x0bea
        DD      FAR PTR @Op43_0da6$qnv                 ; 0x0bee -> (43,0x0da6) EMITTED
        DB 004h, 010h, 000h, 000h                      ; 0x0bf2
        DD      FAR PTR @Op43_0db6$qnv                 ; 0x0bf6 -> (43,0x0db6) EMITTED
        DB 005h, 010h, 000h, 000h                      ; 0x0bfa
        DD      FAR PTR @Op43_0dca$qnv                 ; 0x0bfe -> (43,0x0dca) EMITTED
        DB 006h, 010h, 000h, 000h                      ; 0x0c02
        DD      FAR PTR @Op43_0de2$qnv                 ; 0x0c06 -> (43,0x0de2) EMITTED
        DB 007h, 010h, 000h, 000h                      ; 0x0c0a
        DD      FAR PTR @Op43_0def$qnv                 ; 0x0c0e -> (43,0x0def) EMITTED
        DB 008h, 010h, 000h, 000h                      ; 0x0c12
        DD      FAR PTR @Op43_0dfa$qnv                 ; 0x0c16 -> (43,0x0dfa) EMITTED
        DB 009h, 010h, 000h, 000h                      ; 0x0c1a
        DD      FAR PTR @Op43_0e0d$qnv                 ; 0x0c1e -> (43,0x0e0d) EMITTED
        DB 00ah, 010h, 000h, 000h                      ; 0x0c22
        DD      FAR PTR @Op43_0e1b$qnv                 ; 0x0c26 -> (43,0x0e1b) EMITTED
        DB 00bh, 010h, 000h, 000h                      ; 0x0c2a
        DD      FAR PTR @Op43_0e2d$qnv                 ; 0x0c2e -> (43,0x0e2d) EMITTED
        DB 00ch, 010h, 000h, 000h                      ; 0x0c32
        DD      FAR PTR @Op43_0e3f$qnv                 ; 0x0c36 -> (43,0x0e3f) EMITTED
        DB 000h, 020h, 000h, 000h                      ; 0x0c3a
        DD      FAR PTR @Op43_0e51$qnv                 ; 0x0c3e -> (43,0x0e51) EMITTED
        DB 001h, 020h, 000h, 000h                      ; 0x0c42
        DD      FAR PTR @Op43_0e63$qnv                 ; 0x0c46 -> (43,0x0e63) EMITTED
        DB 002h, 020h, 000h, 000h                      ; 0x0c4a
        DD      FAR PTR @Op43_0e6c$qnv                 ; 0x0c4e -> (43,0x0e6c) EMITTED
        DB 000h, 030h, 000h, 000h                      ; 0x0c52
        DD      FAR PTR @Op43_0e7e$qnv                 ; 0x0c56 -> (43,0x0e7e) EMITTED
        DB 001h, 030h, 000h, 000h                      ; 0x0c5a
        DD      FAR PTR @Op43_0e8e$qnv                 ; 0x0c5e -> (43,0x0e8e) EMITTED
        DB 002h, 030h, 000h, 000h                      ; 0x0c62
        DD      FAR PTR @Op43_0e9f$qnv                 ; 0x0c66 -> (43,0x0e9f) EMITTED
        DB 003h, 030h, 000h, 000h                      ; 0x0c6a
        DD      FAR PTR @Op43_0eb1$qnv                 ; 0x0c6e -> (43,0x0eb1) EMITTED
        DB 000h, 040h, 000h, 000h                      ; 0x0c72
        DD      FAR PTR @Op43_0ec2$qnv                 ; 0x0c76 -> (43,0x0ec2) EMITTED
        DB 001h, 040h, 000h, 000h                      ; 0x0c7a
        DD      FAR PTR @Op43_0ed5$qnv                 ; 0x0c7e -> (43,0x0ed5) EMITTED
        DB 000h, 050h, 000h, 000h                      ; 0x0c82
        DD      FAR PTR @Op43_0ee8$qnv                 ; 0x0c86 -> (43,0x0ee8) EMITTED
        DB 000h, 000h, 000h, 000h, 000h, 000h          ; 0x0c8a
        DB 000h, 000h, 001h, 000h, 000h, 000h          ; 0x0c90
_DATA   ENDS
DGROUP  GROUP _DATA
        END
